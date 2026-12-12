; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.Quat = type { float, float, float, float }

@sSatanBuuRushHit = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !0
@sCase07Committed = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !393
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [53 x i8] c"case06 airy release frame object technique height100\00", align 1, !dbg !381
@.str.1 = private unnamed_addr constant [11 x i8] c"beam clash\00", align 1, !dbg !388
@.str.2 = private unnamed_addr constant [80 x i8] c"rush sequence: fighter / goes on without the load of / that one's action / step\00", align 1, !dbg !396

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_RequestCut(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !409 {
    #dbg_value(ptr %0, !414, !DIExpression(), !417)
    #dbg_value(i32 %1, !415, !DIExpression(), !417)
    #dbg_value(i32 0, !416, !DIExpression(), !417)
  %3 = icmp eq i32 %1, 3, !dbg !418
  %4 = zext i1 %3 to i32, !dbg !418
  %5 = icmp eq i32 %1, 4, !dbg !418
  %6 = select i1 %5, i32 2, i32 %4, !dbg !418
    #dbg_value(i32 %6, !416, !DIExpression(), !417)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %6) #6, !dbg !419
  ret void, !dbg !420
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_SetStartFx(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !424 {
    #dbg_value(ptr %0, !426, !DIExpression(), !429)
    #dbg_value(i32 %1, !427, !DIExpression(), !429)
    #dbg_value(i32 0, !428, !DIExpression(), !429)
  %3 = add i32 %1, -2, !dbg !430
  %4 = icmp ult i32 %3, 3, !dbg !430
  %5 = add i32 %1, 60
  %6 = select i1 %4, i32 %5, i32 0, !dbg !430
    #dbg_value(i32 %6, !428, !DIExpression(), !429)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %6) #6, !dbg !431
  ret void, !dbg !432
}

; Function Attrs: noimplicitfloat
declare !dbg !433 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_SetClassFlag(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !434 {
    #dbg_value(ptr %0, !436, !DIExpression(), !440)
    #dbg_value(i32 %1, !437, !DIExpression(), !440)
    #dbg_value(i32 %2, !438, !DIExpression(), !440)
    #dbg_value(i32 0, !439, !DIExpression(), !440)
  %4 = icmp eq i32 %2, 0, !dbg !441
  %5 = icmp eq i32 %1, 4
  %6 = and i1 %5, %4, !dbg !443
  br i1 %6, label %12, label %7, !dbg !443

7:                                                ; preds = %3
  %8 = add i32 %1, -2, !dbg !444
  %9 = icmp ult i32 %8, 3, !dbg !444
  %10 = add i32 %1, 222
  %11 = select i1 %9, i32 %10, i32 0, !dbg !444
    #dbg_value(i32 %11, !439, !DIExpression(), !440)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %11) #6, !dbg !445
  br label %12, !dbg !446

12:                                               ; preds = %3, %7
  ret void, !dbg !447
}

; Function Attrs: noimplicitfloat
declare !dbg !448 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !449 {
    #dbg_value(ptr %0, !451, !DIExpression(), !453)
    #dbg_value(i32 %1, !452, !DIExpression(), !453)
  %3 = icmp eq i32 %1, 0, !dbg !454
  br i1 %3, label %4, label %5, !dbg !456

4:                                                ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !457
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !459
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !460
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !461
  br label %5

5:                                                ; preds = %2, %4
  %6 = phi i32 [ 70, %4 ], [ 68, %2 ]
  %7 = phi i32 [ 293, %4 ], [ 69, %2 ]
  %8 = phi i32 [ 298, %4 ], [ 294, %2 ]
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %6) #6, !dbg !462
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %7) #6, !dbg !462
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %8) #6, !dbg !462
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !463
  ret void, !dbg !464
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_SetFiringFlags(ptr noundef %0) local_unnamed_addr #0 !dbg !465 {
    #dbg_value(ptr %0, !469, !DIExpression(), !470)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #6, !dbg !471
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !472
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 295) #6, !dbg !473
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !474
  %3 = icmp eq i32 %2, 0, !dbg !476
  br i1 %3, label %4, label %8, !dbg !477

4:                                                ; preds = %1
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #6, !dbg !478
  %6 = icmp eq i32 %5, 0, !dbg !479
  br i1 %6, label %7, label %8, !dbg !480

7:                                                ; preds = %4
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !481
  br label %8, !dbg !483

8:                                                ; preds = %7, %4, %1
  ret void, !dbg !484
}

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlSuper_SetClass(ptr noundef writeonly captures(none) initializes((5524, 5528)) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !489 {
    #dbg_value(ptr %0, !491, !DIExpression(), !493)
    #dbg_value(i32 %1, !492, !DIExpression(), !493)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !494
  store i32 %1, ptr %3, align 4, !dbg !495
  ret void, !dbg !496
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_SetRushFlags(ptr noundef %0) local_unnamed_addr #0 !dbg !497 {
    #dbg_value(ptr %0, !499, !DIExpression(), !500)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #6, !dbg !501
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #6, !dbg !502
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #6, !dbg !503
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !504
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !505
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 24) #6, !dbg !506
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 301) #6, !dbg !507
  ret void, !dbg !508
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !509 {
    #dbg_value(ptr %0, !511, !DIExpression(), !594)
    #dbg_value(i32 %1, !512, !DIExpression(), !594)
    #dbg_value(i32 %2, !513, !DIExpression(), !594)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !595
    #dbg_value(ptr addrspace(271) poison, !514, !DIExpression(), !594)
  %5 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %1) #6, !dbg !596
    #dbg_value(i32 %5, !535, !DIExpression(), !594)
  switch i32 %2, label %48 [
    i32 0, label %6
    i32 1, label %38
  ], !dbg !597

6:                                                ; preds = %3
  %7 = and i32 %5, 67108864, !dbg !598
  %8 = icmp eq i32 %7, 0, !dbg !599
  br i1 %8, label %48, label %9, !dbg !600

9:                                                ; preds = %6
  %10 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef 1024, i32 noundef 0, i32 noundef 3) #6, !dbg !601
    #dbg_value(i32 %10, !536, !DIExpression(), !602)
  %11 = icmp eq i32 %10, 1, !dbg !603
  br i1 %11, label %12, label %26, !dbg !604

12:                                               ; preds = %9
  %13 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !605
    #dbg_value(i32 %13, !540, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !606)
  %14 = tail call i32 @llvm.smax.i32(i32 %13, i32 4), !dbg !607
  %15 = add nsw i32 %14, -4, !dbg !607
    #dbg_value(i32 %15, !540, !DIExpression(), !606)
  %16 = uitofp nneg i32 %15 to float, !dbg !609
  %17 = tail call i32 @BtlAnim_PassedFrame(ptr noundef %0, float noundef %16) #6, !dbg !610
  %18 = icmp eq i32 %17, 0, !dbg !611
  br i1 %18, label %48, label %19, !dbg !612

19:                                               ; preds = %12
  %20 = and i32 %5, 268435456, !dbg !613
  %21 = icmp eq i32 %20, 0, !dbg !614
  br i1 %21, label %25, label %22, !dbg !615

22:                                               ; preds = %19
    #dbg_value(float 0x3FC9999980000000, !543, !DIExpression(), !616)
    #dbg_value(float 1.000000e+01, !549, !DIExpression(), !616)
    #dbg_value(float 1.000000e+03, !550, !DIExpression(), !616)
    #dbg_value(float 1.000000e+02, !551, !DIExpression(), !616)
  %23 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !617
    #dbg_value(ptr %23, !552, !DIExpression(), !616)
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %23, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+01, float noundef 0x3FC9999980000000) #6, !dbg !618
    #dbg_value(float 0x3FD3333320000000, !554, !DIExpression(), !619)
    #dbg_value(float 1.000000e+00, !556, !DIExpression(), !619)
    #dbg_value(float 1.000000e+03, !557, !DIExpression(), !619)
    #dbg_value(float 1.000000e+02, !558, !DIExpression(), !619)
  %24 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !620
    #dbg_value(ptr %24, !559, !DIExpression(), !619)
  tail call void @BtlCharApi_RumbleNear(ptr noundef %24, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #6, !dbg !621
  br label %48, !dbg !622

25:                                               ; preds = %19
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 1.000000e+01, float noundef 0x3FC9999980000000) #6, !dbg !623
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #6, !dbg !625
  br label %48

26:                                               ; preds = %9
  %27 = icmp sgt i32 %10, 1, !dbg !626
  br i1 %27, label %28, label %48, !dbg !627

28:                                               ; preds = %26
  %29 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 1024) #6, !dbg !628
  %30 = icmp eq i32 %29, 0, !dbg !629
  br i1 %30, label %48, label %31, !dbg !630

31:                                               ; preds = %28
  %32 = and i32 %5, 268435456, !dbg !631
  %33 = icmp eq i32 %32, 0, !dbg !632
  br i1 %33, label %37, label %34, !dbg !633

34:                                               ; preds = %31
    #dbg_value(float 0x3FB9999980000000, !560, !DIExpression(), !634)
    #dbg_value(float 1.000000e+01, !568, !DIExpression(), !634)
    #dbg_value(float 1.000000e+03, !569, !DIExpression(), !634)
    #dbg_value(float 1.000000e+02, !570, !DIExpression(), !634)
  %35 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !635
    #dbg_value(ptr %35, !571, !DIExpression(), !634)
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %35, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+01, float noundef 0x3FB9999980000000) #6, !dbg !636
    #dbg_value(float 0x3FC9999980000000, !572, !DIExpression(), !637)
    #dbg_value(float 1.000000e+00, !574, !DIExpression(), !637)
    #dbg_value(float 1.000000e+03, !575, !DIExpression(), !637)
    #dbg_value(float 1.000000e+02, !576, !DIExpression(), !637)
  %36 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !638
    #dbg_value(ptr %36, !577, !DIExpression(), !637)
  tail call void @BtlCharApi_RumbleNear(ptr noundef %36, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+00, float noundef 0x3FC9999980000000) #6, !dbg !639
  br label %48, !dbg !640

37:                                               ; preds = %31
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 1.000000e+01, float noundef 0x3FB9999980000000) #6, !dbg !641
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FC9999980000000) #6, !dbg !643
  br label %48

38:                                               ; preds = %3
  %39 = and i32 %5, 134217728, !dbg !644
  %40 = icmp eq i32 %39, 0, !dbg !645
  br i1 %40, label %48, label %41, !dbg !646

41:                                               ; preds = %38
  %42 = and i32 %5, 268435456, !dbg !647
  %43 = icmp eq i32 %42, 0, !dbg !648
  br i1 %43, label %47, label %44, !dbg !649

44:                                               ; preds = %41
    #dbg_value(float 0x3FB9999980000000, !578, !DIExpression(), !650)
    #dbg_value(float 3.000000e+00, !584, !DIExpression(), !650)
    #dbg_value(float 1.000000e+03, !585, !DIExpression(), !650)
    #dbg_value(float 1.000000e+02, !586, !DIExpression(), !650)
  %45 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !651
    #dbg_value(ptr %45, !587, !DIExpression(), !650)
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %45, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 3.000000e+00, float noundef 0x3FB9999980000000) #6, !dbg !652
    #dbg_value(float 0x3FB9999980000000, !588, !DIExpression(), !653)
    #dbg_value(float 1.000000e+00, !590, !DIExpression(), !653)
    #dbg_value(float 1.000000e+03, !591, !DIExpression(), !653)
    #dbg_value(float 1.000000e+02, !592, !DIExpression(), !653)
  %46 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !654
    #dbg_value(ptr %46, !593, !DIExpression(), !653)
  tail call void @BtlCharApi_RumbleNear(ptr noundef %46, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #6, !dbg !655
  br label %48, !dbg !656

47:                                               ; preds = %41
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 3.000000e+00, float noundef 0x3FB9999980000000) #6, !dbg !657
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #6, !dbg !659
  br label %48

48:                                               ; preds = %28, %37, %34, %26, %22, %25, %12, %38, %47, %44, %6, %3
  ret void, !dbg !660
}

; Function Attrs: noimplicitfloat
declare !dbg !661 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !665 dso_local i32 @BtlSuper_GetFlagsA(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !669 dso_local i32 @BtlAnim_PassedFrame(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !672 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !688 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_FitAnimToEvent(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !695 {
    #dbg_value(ptr %0, !699, !DIExpression(), !709)
    #dbg_value(float %1, !700, !DIExpression(), !709)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !710
    #dbg_value(ptr %3, !702, !DIExpression(), !711)
  %4 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %3, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !712
  %5 = sitofp i32 %4 to float, !dbg !713
    #dbg_value(float %5, !701, !DIExpression(), !709)
  %6 = icmp slt i32 %4, 0, !dbg !714
  br i1 %6, label %7, label %8, !dbg !716

7:                                                ; preds = %2
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !717
  br label %22, !dbg !719

8:                                                ; preds = %2
  %9 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #6, !dbg !720
    #dbg_value(float %9, !704, !DIExpression(), !709)
  %10 = fadd float %5, -2.000000e+00, !dbg !721
  %11 = fcmp olt float %10, %9, !dbg !723
  br i1 %11, label %22, label %12, !dbg !724

12:                                               ; preds = %8
  %13 = fcmp olt float %1, 0x3FA1111100000000, !dbg !725
  %14 = fsub float %5, %9, !dbg !726
  br i1 %13, label %20, label %15, !dbg !727

15:                                               ; preds = %12
    #dbg_value(float %14, !706, !DIExpression(), !728)
  %16 = fmul float %1, 3.000000e+01, !dbg !729
  %17 = fdiv float %5, %16, !dbg !730
    #dbg_value(float %17, !705, !DIExpression(), !709)
  %18 = fcmp olt float %14, %17, !dbg !731
  %19 = select i1 %18, float %14, float %17, !dbg !733
    #dbg_value(float %19, !705, !DIExpression(), !709)
  br label %20

20:                                               ; preds = %12, %15
  %21 = phi float [ %19, %15 ], [ %14, %12 ], !dbg !726
    #dbg_value(float %21, !705, !DIExpression(), !709)
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef %21) #6, !dbg !734
  br label %22, !dbg !735

22:                                               ; preds = %8, %20, %7
  ret void, !dbg !736
}

; Function Attrs: noimplicitfloat
declare !dbg !737 dso_local void @BtlAnim_SetDuration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !738 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @BtlAnim_SetStep(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_SetObjUnk(ptr noundef %0) local_unnamed_addr #0 !dbg !742 {
    #dbg_value(ptr %0, !744, !DIExpression(), !745)
  tail call void @BtlAct_SetObjUnk(ptr noundef %0, float noundef 0x3FC9999980000000, float noundef 2.000000e+00) #6, !dbg !746
  ret void, !dbg !747
}

; Function Attrs: noimplicitfloat
declare !dbg !748 dso_local void @BtlAct_SetObjUnk(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_VibrateCharge(ptr noundef %0) local_unnamed_addr #0 !dbg !749 {
    #dbg_value(ptr %0, !751, !DIExpression(), !752)
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #6, !dbg !753
  ret void, !dbg !754
}

; Function Attrs: noimplicitfloat
declare !dbg !755 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_Recoil(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !756 {
    #dbg_value(ptr %0, !758, !DIExpression(), !769)
    #dbg_value(i32 %1, !759, !DIExpression(), !769)
    #dbg_value(i32 %2, !760, !DIExpression(), !769)
    #dbg_value(i32 0, !761, !DIExpression(), !769)
  %4 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %1) #6, !dbg !770
  switch i32 %4, label %13 [
    i32 0, label %7
    i32 9, label %7
    i32 1, label %5
    i32 2, label %5
    i32 3, label %5
    i32 4, label %5
    i32 6, label %5
    i32 8, label %5
  ], !dbg !771

5:                                                ; preds = %3, %3, %3, %3, %3, %3
  %6 = icmp eq i32 %2, 0, !dbg !772
    #dbg_value(i1 %6, !761, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !769)
    #dbg_value(i32 poison, !761, !DIExpression(), !769)
  br i1 %6, label %7, label %13, !dbg !774

7:                                                ; preds = %3, %3, %5
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !775)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !775)
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !776
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !777
  %10 = load float, ptr %9, align 4, !dbg !777
  %11 = fadd float %10, 0x400921FB40000000, !dbg !778
  %12 = tail call float @BtlUtil_WrapAngle(float noundef %11) #6, !dbg !779
    #dbg_value(float %12, !767, !DIExpression(), !775)
    #dbg_value(ptr %0, !768, !DIExpression(), !775)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %12, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !780
  br label %13, !dbg !781

13:                                               ; preds = %3, %7, %5
  ret void, !dbg !782
}

; Function Attrs: noimplicitfloat
declare !dbg !783 dso_local i32 @BtlSuper_GetHitDirKind(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !784 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !787 dso_local void @BtlAct_PushAngle(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_MeasureRushStep(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !790 {
    #dbg_value(ptr %0, !792, !DIExpression(), !797)
    #dbg_value(i32 %1, !793, !DIExpression(), !797)
    #dbg_value(i32 %2, !794, !DIExpression(), !797)
  %4 = tail call i32 @BtlSuper_GetStepCount(ptr noundef %0, i32 noundef %1) #6, !dbg !798
    #dbg_value(i32 %4, !795, !DIExpression(), !797)
  %5 = icmp slt i32 %2, %4, !dbg !799
  br i1 %5, label %6, label %88, !dbg !801

6:                                                ; preds = %3
  %7 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !802
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !804
    #dbg_value(ptr addrspace(271) %8, !796, !DIExpression(), !797)
  %9 = icmp eq i32 %2, 0, !dbg !805
  br i1 %9, label %10, label %17, !dbg !807

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3832, !dbg !808
  store i32 0, ptr %11, align 4, !dbg !810
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3860, !dbg !811
  store i32 0, ptr %12, align 4, !dbg !812
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3864, !dbg !813
  store i32 0, ptr %13, align 4, !dbg !814
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3868, !dbg !815
  store i32 -1, ptr %14, align 4, !dbg !816
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 3872, !dbg !817
  store i32 -1, ptr %15, align 4, !dbg !818
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3856, !dbg !819
  store i32 0, ptr %16, align 4, !dbg !820
  br label %17, !dbg !821

17:                                               ; preds = %10, %6
  %18 = mul nsw i32 %1, 34, !dbg !822
  %19 = add i32 %18, 216, !dbg !823
  %20 = add i32 %19, %2, !dbg !824
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %20) #6, !dbg !825
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 3032, !dbg !826
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !826
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !828
  br i1 %23, label %88, label %24, !dbg !829

24:                                               ; preds = %17
  %25 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %7, i64 noundef 8589934592, i32 noundef 1, i32 noundef 3) #6, !dbg !830
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3832, !dbg !832
  %27 = load i32, ptr %26, align 4, !dbg !833
  %28 = add nsw i32 %27, %25, !dbg !834
  store i32 %28, ptr %26, align 4, !dbg !835
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3868, !dbg !836
  %30 = load i32, ptr %29, align 4, !dbg !836
  %31 = icmp slt i32 %30, 0, !dbg !838
  br i1 %31, label %32, label %51, !dbg !839

32:                                               ; preds = %24
  %33 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %7, i64 noundef 131072, i32 noundef 1, i32 noundef 3) #6, !dbg !840
  %34 = icmp sgt i32 %33, 0, !dbg !843
  br i1 %34, label %35, label %40, !dbg !844

35:                                               ; preds = %32
  %36 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %7, i64 noundef 131072, i32 noundef 1, i32 noundef 0) #6, !dbg !845
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3860, !dbg !847
  %38 = load i32, ptr %37, align 4, !dbg !848
  %39 = add nsw i32 %38, %36, !dbg !849
  store i32 %39, ptr %37, align 4, !dbg !850
  store i32 %2, ptr %29, align 4, !dbg !851
  br label %51, !dbg !852

40:                                               ; preds = %32
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 3860, !dbg !853
  %42 = load i32, ptr %41, align 4, !dbg !853
  %43 = sitofp i32 %42 to float, !dbg !855
  %44 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !856
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 2, !dbg !857
  %46 = load i16, ptr addrspace(271) %45, align 2, !dbg !857
  %47 = uitofp i16 %46 to float, !dbg !858
  %48 = fadd float %47, 1.000000e+00, !dbg !859
  %49 = fadd float %48, %43, !dbg !860
  %50 = fptosi float %49 to i32, !dbg !861
  store i32 %50, ptr %41, align 4, !dbg !862
  br label %51

51:                                               ; preds = %35, %40, %24
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 3872, !dbg !863
  %53 = load i32, ptr %52, align 4, !dbg !863
  %54 = icmp slt i32 %53, 0, !dbg !865
  br i1 %54, label %55, label %74, !dbg !866

55:                                               ; preds = %51
  %56 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %7, i64 noundef 262144, i32 noundef 1, i32 noundef 3) #6, !dbg !867
  %57 = icmp sgt i32 %56, 0, !dbg !870
  br i1 %57, label %58, label %63, !dbg !871

58:                                               ; preds = %55
  %59 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %7, i64 noundef 262144, i32 noundef 1, i32 noundef 2) #6, !dbg !872
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 3864, !dbg !874
  %61 = load i32, ptr %60, align 4, !dbg !875
  %62 = add nsw i32 %61, %59, !dbg !876
  store i32 %62, ptr %60, align 4, !dbg !877
  store i32 %2, ptr %52, align 4, !dbg !878
  br label %74, !dbg !879

63:                                               ; preds = %55
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3864, !dbg !880
  %65 = load i32, ptr %64, align 4, !dbg !880
  %66 = sitofp i32 %65 to float, !dbg !882
  %67 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !883
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 2, !dbg !884
  %69 = load i16, ptr addrspace(271) %68, align 2, !dbg !884
  %70 = uitofp i16 %69 to float, !dbg !885
  %71 = fadd float %70, 1.000000e+00, !dbg !886
  %72 = fadd float %71, %66, !dbg !887
  %73 = fptosi float %72 to i32, !dbg !888
  store i32 %73, ptr %64, align 4, !dbg !889
  br label %74

74:                                               ; preds = %58, %63, %51
  %75 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !890
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 2, !dbg !891
  %77 = load i16, ptr addrspace(271) %76, align 2, !dbg !891
  %78 = zext i16 %77 to i32, !dbg !892
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 3856, !dbg !893
  %80 = load i32, ptr %79, align 4, !dbg !894
  %81 = add nsw i32 %80, %78, !dbg !895
  store i32 %81, ptr %79, align 4, !dbg !896
  %82 = add nsw i32 %4, -1, !dbg !897
  %83 = icmp slt i32 %2, %82, !dbg !899
  br i1 %83, label %84, label %88, !dbg !900

84:                                               ; preds = %74
  %85 = sitofp i32 %81 to float, !dbg !901
  %86 = fadd float %85, 1.000000e+00, !dbg !903
  %87 = fptosi float %86 to i32, !dbg !904
  store i32 %87, ptr %79, align 4, !dbg !905
  br label %88, !dbg !906

88:                                               ; preds = %17, %84, %74, %3
  ret void, !dbg !907
}

; Function Attrs: noimplicitfloat
declare !dbg !908 dso_local i32 @BtlSuper_GetStepCount(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !909 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_Begin(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !910 {
    #dbg_value(ptr %0, !912, !DIExpression(), !919)
    #dbg_value(i32 %1, !913, !DIExpression(), !919)
    #dbg_value(i32 %2, !914, !DIExpression(), !919)
  %4 = icmp eq i32 %2, 0, !dbg !920
  %5 = icmp eq i32 %1, 4
  %6 = and i1 %5, %4, !dbg !922
  br i1 %6, label %32, label %7, !dbg !922

7:                                                ; preds = %3
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !923
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 152, !dbg !924
  store float 0.000000e+00, ptr %9, align 4, !dbg !925
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !926
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 156, !dbg !927
  store float 0.000000e+00, ptr %11, align 4, !dbg !928
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 155, i32 noundef 160) #6, !dbg !929
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 167, i32 noundef 170) #6, !dbg !930
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #6, !dbg !931
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !932
  store float 0.000000e+00, ptr %12, align 4, !dbg !933
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3656, !dbg !934
  store i32 0, ptr %13, align 4, !dbg !935
  %14 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #6, !dbg !936
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 56, !dbg !937
  %16 = sext i32 %1 to i64, !dbg !936
  %17 = getelementptr inbounds i32, ptr %15, i64 %16, !dbg !936
  %18 = load i32, ptr %17, align 4, !dbg !938
  %19 = add nsw i32 %18, 1, !dbg !939
  store i32 %19, ptr %17, align 4, !dbg !940
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #6, !dbg !941
  %21 = icmp eq i32 %20, 0, !dbg !943
  br i1 %21, label %22, label %23, !dbg !944

22:                                               ; preds = %7
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #6, !dbg !945
  br label %23, !dbg !947

23:                                               ; preds = %22, %7
  %24 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !948
  %25 = and i32 %24, 32768, !dbg !949
  %26 = icmp eq i32 %25, 0, !dbg !950
  br i1 %26, label %32, label %27, !dbg !951

27:                                               ; preds = %23
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 152) #6, !dbg !952
  %29 = icmp eq i32 %28, 0, !dbg !953
  br i1 %29, label %30, label %32, !dbg !954

30:                                               ; preds = %27
  %31 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #6, !dbg !955
    #dbg_value(ptr %31, !915, !DIExpression(), !956)
  tail call void @BtlObj_SetColorMode(ptr noundef %31, i32 noundef 2, i32 noundef 1) #6, !dbg !957
  br label %32, !dbg !958

32:                                               ; preds = %3, %30, %27, %23
  ret void, !dbg !959
}

; Function Attrs: noimplicitfloat
declare !dbg !960 dso_local void @BtlChar_ClearFlagRange(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !963 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !979 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !980 dso_local void @BtlObj_SetColorMode(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_PlayStartSound(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !983 {
    #dbg_value(ptr %0, !985, !DIExpression(), !988)
    #dbg_value(i32 %1, !986, !DIExpression(), !988)
    #dbg_value(i32 %2, !987, !DIExpression(), !988)
  %4 = icmp eq i32 %2, 0, !dbg !989
  %5 = icmp eq i32 %1, 4
  %6 = and i1 %5, %4, !dbg !991
  br i1 %6, label %8, label %7, !dbg !991

7:                                                ; preds = %3
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !992
  br label %8, !dbg !993

8:                                                ; preds = %3, %7
  ret void, !dbg !994
}

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_Leave(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !996 {
    #dbg_value(ptr %0, !998, !DIExpression(), !1001)
    #dbg_value(i32 %1, !999, !DIExpression(), !1001)
  %3 = tail call i32 @BtlAct_GetRequested(ptr noundef %0) #6, !dbg !1002
  %4 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %3) #6, !dbg !1004
  %5 = icmp eq i32 %4, 0, !dbg !1005
  br i1 %5, label %6, label %29, !dbg !1006

6:                                                ; preds = %2
  %7 = tail call i32 @BtlSuper_GetCooldownFrames(ptr noundef %0, i32 noundef %1) #6, !dbg !1007
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3648, !dbg !1008
  store i32 %7, ptr %8, align 4, !dbg !1009
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 167, i32 noundef 170) #6, !dbg !1010
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 287) #6, !dbg !1011
  %9 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %1) #6, !dbg !1012
  %10 = and i32 %9, 32768, !dbg !1014
  %11 = icmp eq i32 %10, 0, !dbg !1015
  br i1 %11, label %23, label %12, !dbg !1016

12:                                               ; preds = %6
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 152) #6, !dbg !1017
  %14 = icmp eq i32 %13, 0, !dbg !1018
  br i1 %14, label %15, label %23, !dbg !1019

15:                                               ; preds = %12
  %16 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #6, !dbg !1020
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1022
    #dbg_value(ptr addrspace(271) %17, !1000, !DIExpression(), !1001)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2624, !dbg !1023
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1023
  %20 = and i32 %19, 262144, !dbg !1025
  %21 = icmp eq i32 %20, 0, !dbg !1026
  br i1 %21, label %23, label %22, !dbg !1027

22:                                               ; preds = %15
  tail call void @BtlObj_SetColorMode(ptr noundef %16, i32 noundef 2, i32 noundef 0) #6, !dbg !1028
  br label %23, !dbg !1030

23:                                               ; preds = %15, %22, %12, %6
  %24 = tail call i32 @BtlSuper_GetId(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !1031
  switch i32 %24, label %29 [
    i32 616, label %26
    i32 717, label %25
  ], !dbg !1032

25:                                               ; preds = %23
  br label %26, !dbg !1033

26:                                               ; preds = %23, %25
  %27 = phi i64 [ 3680, %25 ], [ 3676, %23 ]
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 %27, !dbg !1035
  store i32 0, ptr %28, align 4, !dbg !1035
  br label %29, !dbg !1036

29:                                               ; preds = %26, %23, %2
  ret void, !dbg !1036
}

; Function Attrs: noimplicitfloat
declare !dbg !1037 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1040 dso_local i32 @BtlAct_GetRequested(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1043 dso_local i32 @BtlSuper_GetCooldownFrames(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1044 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1045 dso_local i32 @BtlSuper_GetId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_SetupRushDamage(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1046 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1089
    #dbg_assign(i1 poison, !1051, !DIExpression(), !1089, ptr %4, !DIExpression(), !1090)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1091
    #dbg_assign(i1 poison, !1052, !DIExpression(), !1091, ptr %5, !DIExpression(), !1090)
    #dbg_value(ptr %0, !1048, !DIExpression(), !1090)
    #dbg_value(i32 %1, !1049, !DIExpression(), !1090)
    #dbg_value(i32 %2, !1050, !DIExpression(), !1090)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1092
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !1093
  %6 = load i32, ptr %0, align 4, !dbg !1094
    #dbg_value(i32 %6, !1059, !DIExpression(), !1090)
  %7 = icmp ult i32 %6, 16, !dbg !1095
  br i1 %7, label %8, label %11, !dbg !1095

8:                                                ; preds = %3
  %9 = zext nneg i32 %6 to i64, !dbg !1097
  %10 = getelementptr inbounds nuw i32, ptr @sSatanBuuRushHit, i64 %9, !dbg !1097
  store i32 -1, ptr %10, align 4, !dbg !1098
  br label %11, !dbg !1097

11:                                               ; preds = %8, %3
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 161) #6, !dbg !1099
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3488, !dbg !1100
  store i32 0, ptr %12, align 4, !dbg !1101
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3476, !dbg !1102
  store i32 0, ptr %13, align 4, !dbg !1103
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3480, !dbg !1104
  store i32 0, ptr %14, align 4, !dbg !1105
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 3484, !dbg !1106
  store i32 0, ptr %15, align 4, !dbg !1107
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3492, !dbg !1108
  store i32 0, ptr %16, align 4, !dbg !1109
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3496, !dbg !1110
  store i32 0, ptr %17, align 4, !dbg !1111
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3500, !dbg !1112
  store i32 0, ptr %18, align 4, !dbg !1113
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3504, !dbg !1114
  store i32 0, ptr %19, align 4, !dbg !1115
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3508, !dbg !1116
  store i32 0, ptr %20, align 4, !dbg !1117
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3512, !dbg !1118
  store i32 0, ptr %21, align 4, !dbg !1119
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3516, !dbg !1120
  store i32 0, ptr %22, align 4, !dbg !1121
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3520, !dbg !1122
  store i32 -1, ptr %23, align 4, !dbg !1123
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3524, !dbg !1124
  store i32 -1, ptr %24, align 4, !dbg !1125
  %25 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !1126
  %26 = and i32 %25, 16777216, !dbg !1127
  %27 = icmp eq i32 %26, 0, !dbg !1128
  br i1 %27, label %28, label %151, !dbg !1129

28:                                               ; preds = %11
  %29 = tail call i32 @BtlSuper_GetDamage(ptr noundef nonnull %0, i32 noundef %1, i32 noundef 0, i32 noundef 1) #6, !dbg !1130
    #dbg_value(i32 %29, !1060, !DIExpression(), !1131)
    #dbg_value(ptr %0, !1064, !DIExpression(), !1131)
    #dbg_value(ptr %0, !1132, !DIExpression(), !1136)
    #dbg_value(i32 %29, !1135, !DIExpression(), !1136)
    #dbg_value(i32 %29, !1138, !DIExpression(), !1145)
  %30 = icmp slt i32 %29, 10, !dbg !1147
  br i1 %30, label %37, label %31, !dbg !1149

31:                                               ; preds = %28
  %32 = urem i32 %29, 10, !dbg !1150
    #dbg_value(i32 %32, !1144, !DIExpression(), !1145)
  %33 = icmp eq i32 %32, 0, !dbg !1151
  br i1 %33, label %37, label %34, !dbg !1152

34:                                               ; preds = %31
  %35 = sub nuw nsw i32 %29, %32, !dbg !1153
    #dbg_value(i32 %35, !1154, !DIExpression(), !1160)
    #dbg_value(i32 10, !1159, !DIExpression(), !1160)
    #dbg_value(!DIArgList(i32 %35, i32 10), !1162, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1167)
  %36 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %35, i32 10), !dbg !1169
  br label %37, !dbg !1170

37:                                               ; preds = %34, %31, %28
  %38 = phi i32 [ %29, %28 ], [ %36, %34 ], [ %29, %31 ], !dbg !1171
    #dbg_value(i32 %38, !1135, !DIExpression(), !1136)
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 160) #6, !dbg !1172
  %40 = icmp eq i32 %39, 0, !dbg !1174
  br i1 %40, label %44, label %41, !dbg !1175

41:                                               ; preds = %37
  %42 = sdiv i32 %38, 2, !dbg !1176
    #dbg_value(i32 %38, !1154, !DIExpression(), !1177)
    #dbg_value(i32 %42, !1159, !DIExpression(), !1177)
    #dbg_value(!DIArgList(i32 %38, i32 %42), !1162, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1179)
  %43 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %38, i32 range(i32 -1073741824, 1073741824) %42), !dbg !1181
    #dbg_value(i32 %43, !1135, !DIExpression(), !1136)
  br label %44, !dbg !1182

44:                                               ; preds = %37, %41
  %45 = phi i32 [ %43, %41 ], [ %38, %37 ], !dbg !1136
    #dbg_value(i32 %45, !1135, !DIExpression(), !1136)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3816, !dbg !1183
  %47 = load i32, ptr %46, align 4, !dbg !1183
  %48 = icmp eq i32 %47, 0, !dbg !1185
  %49 = sdiv i32 %45, 2, !dbg !1186
  %50 = select i1 %48, i32 %45, i32 %49, !dbg !1186
    #dbg_value(i32 %50, !1135, !DIExpression(), !1136)
    #dbg_value(i32 %50, !1053, !DIExpression(), !1090)
  %51 = icmp eq i32 %2, 0, !dbg !1187
  br i1 %51, label %55, label %52, !dbg !1188

52:                                               ; preds = %44
  %53 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #6, !dbg !1189
    #dbg_value(ptr %53, !1065, !DIExpression(), !1190)
  %54 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %53, i64 noundef 8589934592, i32 noundef 0, i32 noundef 3) #6, !dbg !1191
  br label %58, !dbg !1192

55:                                               ; preds = %44
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 3832, !dbg !1193
  %57 = load i32, ptr %56, align 4, !dbg !1195
  br label %58

58:                                               ; preds = %55, %52
  %59 = phi i32 [ %57, %55 ], [ %54, %52 ], !dbg !1196
  store i32 %59, ptr %12, align 4, !dbg !1196
  store i32 %50, ptr %13, align 4, !dbg !1197
  store i32 %50, ptr %14, align 4, !dbg !1198
  %60 = tail call i32 @Port_CombatScaleDamage(ptr noundef nonnull %0, i32 noundef 15000) #6, !dbg !1199
    #dbg_value(i32 %60, !1069, !DIExpression(), !1200)
  %61 = load i32, ptr %12, align 4, !dbg !1201
    #dbg_value(i32 %61, !1071, !DIExpression(), !1200)
    #dbg_value(i32 %50, !1072, !DIExpression(), !1200)
    #dbg_value(i32 %50, !1202, !DIExpression(), !1211)
    #dbg_value(i32 %61, !1207, !DIExpression(), !1211)
    #dbg_value(i32 %60, !1208, !DIExpression(), !1211)
  %62 = add nsw i32 %61, 5, !dbg !1213
  %63 = sdiv i32 %50, %62, !dbg !1214
  %64 = tail call i32 @BtlUtil_Min(i32 noundef %63, i32 noundef %60) #6, !dbg !1215
    #dbg_value(i32 %64, !1209, !DIExpression(), !1211)
  %65 = srem i32 %64, 10, !dbg !1216
    #dbg_value(i32 %65, !1210, !DIExpression(), !1211)
  %66 = icmp eq i32 %65, 0, !dbg !1217
  %67 = add i32 %64, 10, !dbg !1218
  %68 = sub i32 %67, %65, !dbg !1218
  %69 = select i1 %66, i32 %64, i32 %68, !dbg !1218
  store i32 %69, ptr %15, align 4, !dbg !1219
  store i32 384, ptr %16, align 4, !dbg !1220
  switch i32 %1, label %113 [
    i32 2, label %70
    i32 3, label %71
    i32 4, label %72
  ], !dbg !1221

70:                                               ; preds = %58
  store i32 8388992, ptr %16, align 4, !dbg !1222
  br label %113, !dbg !1224

71:                                               ; preds = %58
  store i32 16777600, ptr %16, align 4, !dbg !1225
  br label %113, !dbg !1226

72:                                               ; preds = %58
  store i32 33554816, ptr %16, align 4, !dbg !1227
  br i1 %7, label %73, label %113, !dbg !1228

73:                                               ; preds = %72
  %74 = tail call i32 @BtlSuper_GetId(ptr noundef nonnull %0, i32 noundef 4) #6, !dbg !1229
  %75 = icmp eq i32 %74, 740, !dbg !1230
  br i1 %75, label %76, label %113, !dbg !1231

76:                                               ; preds = %73
  %77 = tail call i32 @BtlSuper_GetThrowCostume(ptr noundef nonnull %0, i32 noundef 4) #6, !dbg !1232
    #dbg_value(i32 %77, !1073, !DIExpression(), !1233)
  %78 = tail call i32 @Port_SatanBuuRushTotal(ptr noundef nonnull %0, i32 noundef %77) #6, !dbg !1234
    #dbg_value(i32 %78, !1076, !DIExpression(), !1233)
  %79 = icmp sgt i32 %78, -1, !dbg !1235
  br i1 %79, label %80, label %113, !dbg !1236

80:                                               ; preds = %76
  %81 = tail call i32 @Port_SatanBuuRushCap(i32 noundef %77) #6, !dbg !1237
    #dbg_value(i32 %81, !1077, !DIExpression(), !1238)
  %82 = load i32, ptr %12, align 4, !dbg !1239
    #dbg_value(i32 %82, !1080, !DIExpression(), !1238)
    #dbg_value(ptr %0, !1132, !DIExpression(), !1240)
    #dbg_value(i32 %78, !1135, !DIExpression(), !1240)
    #dbg_value(i32 %78, !1138, !DIExpression(), !1242)
  %83 = icmp samesign ult i32 %78, 10, !dbg !1244
  br i1 %83, label %90, label %84, !dbg !1245

84:                                               ; preds = %80
  %85 = urem i32 %78, 10, !dbg !1246
    #dbg_value(i32 %85, !1144, !DIExpression(), !1242)
  %86 = icmp eq i32 %85, 0, !dbg !1247
  br i1 %86, label %90, label %87, !dbg !1248

87:                                               ; preds = %84
  %88 = sub nuw nsw i32 %78, %85, !dbg !1249
    #dbg_value(i32 %88, !1154, !DIExpression(), !1250)
    #dbg_value(i32 10, !1159, !DIExpression(), !1250)
    #dbg_value(!DIArgList(i32 %88, i32 10), !1162, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1252)
  %89 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %88, i32 10), !dbg !1254
  br label %90, !dbg !1255

90:                                               ; preds = %87, %84, %80
  %91 = phi i32 [ %78, %80 ], [ %89, %87 ], [ %78, %84 ], !dbg !1256
    #dbg_value(i32 %91, !1135, !DIExpression(), !1240)
  %92 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 160) #6, !dbg !1257
  %93 = icmp eq i32 %92, 0, !dbg !1258
  br i1 %93, label %97, label %94, !dbg !1259

94:                                               ; preds = %90
  %95 = lshr i32 %91, 1, !dbg !1260
    #dbg_value(i32 %91, !1154, !DIExpression(), !1261)
    #dbg_value(i32 %95, !1159, !DIExpression(), !1261)
    #dbg_value(!DIArgList(i32 %91, i32 %95), !1162, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1263)
  %96 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %91, i32 range(i32 -1073741824, 1073741824) %95), !dbg !1265
    #dbg_value(i32 %96, !1135, !DIExpression(), !1240)
  br label %97, !dbg !1266

97:                                               ; preds = %90, %94
  %98 = phi i32 [ %96, %94 ], [ %91, %90 ], !dbg !1240
    #dbg_value(i32 %98, !1135, !DIExpression(), !1240)
  %99 = load i32, ptr %46, align 4, !dbg !1267
  %100 = icmp ne i32 %99, 0, !dbg !1268
  %101 = zext i1 %100 to i32, !dbg !1269
  %102 = lshr i32 %98, %101, !dbg !1269
    #dbg_value(i32 %102, !1135, !DIExpression(), !1240)
    #dbg_value(i32 %102, !1081, !DIExpression(), !1238)
    #dbg_value(i32 %102, !1202, !DIExpression(), !1270)
    #dbg_value(i32 %82, !1207, !DIExpression(), !1270)
    #dbg_value(i32 %81, !1208, !DIExpression(), !1270)
  %103 = add nsw i32 %82, 5, !dbg !1272
  %104 = sdiv i32 %102, %103, !dbg !1273
  %105 = tail call i32 @BtlUtil_Min(i32 noundef %104, i32 noundef %81) #6, !dbg !1274
    #dbg_value(i32 %105, !1209, !DIExpression(), !1270)
  %106 = srem i32 %105, 10, !dbg !1275
    #dbg_value(i32 %106, !1210, !DIExpression(), !1270)
  %107 = icmp eq i32 %106, 0, !dbg !1276
  %108 = add i32 %105, 10, !dbg !1277
  %109 = sub i32 %108, %106, !dbg !1277
  %110 = select i1 %107, i32 %105, i32 %109, !dbg !1277
  %111 = zext nneg i32 %6 to i64, !dbg !1278
  %112 = getelementptr inbounds nuw i32, ptr @sSatanBuuRushHit, i64 %111, !dbg !1278
  store i32 %110, ptr %112, align 4, !dbg !1279
  br label %113, !dbg !1278

113:                                              ; preds = %70, %71, %58, %76, %97, %73, %72
  %114 = tail call i32 @BtlOpp_GetParamWord0(ptr noundef nonnull %0) #6, !dbg !1280
  %115 = and i32 %114, 128, !dbg !1281
    #dbg_value(i32 %115, !1058, !DIExpression(), !1090)
  %116 = icmp eq i32 %115, 0, !dbg !1282
  br i1 %116, label %117, label %139, !dbg !1283

117:                                              ; preds = %113
  %118 = tail call i32 @BtlSuper_GetDrain(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !1284
    #dbg_value(i32 %118, !1054, !DIExpression(), !1090)
  %119 = icmp sgt i32 %118, 0, !dbg !1285
  br i1 %119, label %120, label %139, !dbg !1286

120:                                              ; preds = %117
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 3860, !dbg !1287
  %122 = load i32, ptr %121, align 4, !dbg !1288
    #dbg_value(i32 %122, !1055, !DIExpression(), !1090)
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 3864, !dbg !1289
  %124 = load i32, ptr %123, align 4, !dbg !1290
    #dbg_value(i32 %124, !1056, !DIExpression(), !1090)
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 3856, !dbg !1291
  %126 = load i32, ptr %125, align 4, !dbg !1291
  %127 = add nsw i32 %126, -30, !dbg !1292
  %128 = tail call i32 @BtlUtil_Min(i32 noundef %122, i32 noundef %127) #6, !dbg !1293
    #dbg_value(i32 %128, !1055, !DIExpression(), !1090)
  %129 = load i32, ptr %125, align 4, !dbg !1294
  %130 = add nsw i32 %129, -30, !dbg !1295
  %131 = tail call i32 @BtlUtil_Min(i32 noundef %124, i32 noundef %130) #6, !dbg !1296
    #dbg_value(i32 %131, !1056, !DIExpression(), !1090)
  %132 = tail call i32 @llvm.smax.i32(i32 %131, i32 %128), !dbg !1297
  %133 = tail call i32 @llvm.smin.i32(i32 %131, i32 %128), !dbg !1297
    #dbg_value(i32 %133, !1055, !DIExpression(), !1090)
    #dbg_value(i32 %132, !1056, !DIExpression(), !1090)
  store i32 %118, ptr %17, align 4, !dbg !1298
  store i32 %118, ptr %18, align 4, !dbg !1299
  %134 = sub nsw i32 %132, %133, !dbg !1300
  %135 = sdiv i32 %134, 2, !dbg !1301
    #dbg_value(i32 %135, !1057, !DIExpression(), !1090)
  %136 = tail call i32 @llvm.smax.i32(i32 %135, i32 1), !dbg !1302
    #dbg_value(i32 %136, !1057, !DIExpression(), !1090)
  %137 = udiv i32 %118, %136, !dbg !1304
  %138 = add nuw nsw i32 %137, 1, !dbg !1305
  store i32 %138, ptr %19, align 4, !dbg !1306
  store i32 %133, ptr %23, align 4, !dbg !1307
  store i32 %132, ptr %24, align 4, !dbg !1308
  br label %139, !dbg !1309

139:                                              ; preds = %117, %120, %113
  %140 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !1310
  %141 = and i32 %140, 1024, !dbg !1312
  %142 = icmp eq i32 %141, 0, !dbg !1313
  br i1 %142, label %151, label %143, !dbg !1314

143:                                              ; preds = %139
  store i32 0, ptr %15, align 4, !dbg !1315
  %144 = load i32, ptr %16, align 4, !dbg !1317
  %145 = or i32 %144, 512, !dbg !1318
  store i32 %145, ptr %16, align 4, !dbg !1319
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 3780, !dbg !1320
  %147 = load i32, ptr %146, align 4, !dbg !1320
  %148 = icmp eq i32 %147, 0, !dbg !1322
  br i1 %148, label %151, label %149, !dbg !1323

149:                                              ; preds = %143
  store i32 1, ptr %13, align 4, !dbg !1324
  store i32 1, ptr %14, align 4, !dbg !1326
  %150 = or i32 %144, 515, !dbg !1327
  store i32 %150, ptr %16, align 4, !dbg !1328
  br label %151, !dbg !1329

151:                                              ; preds = %139, %149, %143, %11
  %152 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !1330
  %153 = and i32 %152, 2097152, !dbg !1332
  %154 = icmp eq i32 %153, 0, !dbg !1333
  br i1 %154, label %158, label %155, !dbg !1334

155:                                              ; preds = %151
  call void @BtlOpp_GetTargetRot(ptr noundef nonnull %0, ptr noundef nonnull %5) #6, !dbg !1335
  %156 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1337
  %157 = load float, ptr %156, align 4, !dbg !1337
  call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %157, float noundef 0.000000e+00) #6, !dbg !1338
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 155) #6, !dbg !1339
  call void @BtlOpp_GetObjVecFA0(ptr noundef nonnull %0, ptr noundef nonnull %4) #6, !dbg !1340
  call void @BtlChar_SetUnk1310(ptr noundef nonnull %0, ptr noundef nonnull %4) #6, !dbg !1341
  br label %158, !dbg !1342

158:                                              ; preds = %155, %151
  %159 = call i32 @BtlSuper_GetId(ptr noundef nonnull %0, i32 noundef %1) #6, !dbg !1343
  %160 = icmp eq i32 %159, 751, !dbg !1345
  br i1 %160, label %161, label %170, !dbg !1346

161:                                              ; preds = %158
  %162 = call i32 @BtlOpp_GetParamWord0(ptr noundef nonnull %0) #6, !dbg !1347
  %163 = and i32 %162, 128, !dbg !1350
  %164 = icmp eq i32 %163, 0, !dbg !1351
  br i1 %164, label %165, label %170, !dbg !1352

165:                                              ; preds = %161
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !1353
  %167 = load i32, ptr %166, align 4, !dbg !1353
  %168 = add nsw i32 %167, 5, !dbg !1355
  %169 = call i32 @BtlUtil_Clamp(i32 noundef %168, i32 noundef 0, i32 noundef 10) #6, !dbg !1356
  store i32 %169, ptr %166, align 4, !dbg !1357
  br label %170, !dbg !1358

170:                                              ; preds = %161, %165, %158
  %171 = load i32, ptr %0, align 4, !dbg !1359
  call void @Port_AssistRushSetup(i32 noundef %171, i32 noundef %1, i32 noundef %2) #6, !dbg !1361
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !1362
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1362
  ret void, !dbg !1363
}

; Function Attrs: noimplicitfloat
declare !dbg !1364 dso_local i32 @BtlSuper_GetDamage(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1367 dso_local i32 @Port_CombatScaleDamage(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1371 dso_local i32 @BtlSuper_GetThrowCostume(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1372 dso_local i32 @Port_SatanBuuRushTotal(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1373 dso_local i32 @Port_SatanBuuRushCap(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1374 dso_local i32 @BtlOpp_GetParamWord0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1375 dso_local i32 @BtlSuper_GetDrain(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1376 dso_local i32 @BtlUtil_Min(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1379 dso_local void @BtlOpp_GetTargetRot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1382 dso_local void @BtlMove_SetHeading(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1383 dso_local void @BtlOpp_GetObjVecFA0(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1384 dso_local void @BtlChar_SetUnk1310(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1385 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1386 dso_local void @Port_AssistRushSetup(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSuper_Finish(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1389 {
    #dbg_value(ptr %0, !1391, !DIExpression(), !1393)
    #dbg_value(i32 %1, !1392, !DIExpression(), !1393)
  %3 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %1) #6, !dbg !1394
  %4 = and i32 %3, 16384, !dbg !1396
  %5 = icmp eq i32 %4, 0, !dbg !1397
  br i1 %5, label %7, label %6, !dbg !1398

6:                                                ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 29) #6, !dbg !1399
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 30) #6, !dbg !1401
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 53) #6, !dbg !1402
  br label %7, !dbg !1403

7:                                                ; preds = %2, %6
  %8 = phi i32 [ 217, %6 ], [ 11, %2 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %8) #6, !dbg !1404
  ret void, !dbg !1405
}

; Function Attrs: noimplicitfloat
declare !dbg !1406 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperBeamHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1407 {
    #dbg_value(ptr %0, !1409, !DIExpression(), !1441)
    #dbg_value(i32 %1, !1410, !DIExpression(), !1441)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1442
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1443
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1444
    #dbg_value(ptr addrspace(271) %5, !1411, !DIExpression(), !1441)
  %6 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !1445
    #dbg_value(i32 %6, !1413, !DIExpression(), !1441)
  %7 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %6) #6, !dbg !1446
    #dbg_value(i32 %7, !1414, !DIExpression(), !1441)
  switch i32 %1, label %218 [
    i32 0, label %8
    i32 1, label %40
    i32 2, label %196
    i32 3, label %217
  ], !dbg !1447

8:                                                ; preds = %2
  %9 = mul nsw i32 %6, 34, !dbg !1448
  %10 = add nsw i32 %9, 193, !dbg !1449
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %10, float noundef 0.000000e+00) #6, !dbg !1450
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %6, i32 noundef 0) #8, !dbg !1451
    #dbg_value(ptr %0, !985, !DIExpression(), !1452)
    #dbg_value(i32 %6, !986, !DIExpression(), !1452)
    #dbg_value(i32 0, !987, !DIExpression(), !1452)
  %11 = icmp eq i32 %6, 4
  br i1 %11, label %19, label %12, !dbg !1454

12:                                               ; preds = %8
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !1455
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !1456
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !1457
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !1458
    #dbg_value(ptr %0, !426, !DIExpression(), !1459)
    #dbg_value(i32 %6, !427, !DIExpression(), !1459)
    #dbg_value(i32 0, !428, !DIExpression(), !1459)
  %13 = add i32 %6, -2, !dbg !1461
  %14 = icmp ult i32 %13, 3, !dbg !1461
  %15 = add nuw nsw i32 %6, 60
  %16 = select i1 %14, i32 %15, i32 0, !dbg !1461
    #dbg_value(i32 %16, !428, !DIExpression(), !1459)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %16) #6, !dbg !1462
    #dbg_value(ptr %0, !436, !DIExpression(), !1463)
    #dbg_value(i32 %6, !437, !DIExpression(), !1463)
    #dbg_value(i32 0, !438, !DIExpression(), !1463)
    #dbg_value(i32 0, !439, !DIExpression(), !1463)
  %17 = add nuw nsw i32 %6, 222
  %18 = select i1 %14, i32 %17, i32 0, !dbg !1465
    #dbg_value(i32 %18, !439, !DIExpression(), !1463)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %18) #6, !dbg !1466
  br label %20, !dbg !1467

19:                                               ; preds = %8
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !1456
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !1457
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !1458
    #dbg_value(ptr %0, !426, !DIExpression(), !1459)
    #dbg_value(i32 %6, !427, !DIExpression(), !1459)
    #dbg_value(i32 0, !428, !DIExpression(), !1459)
    #dbg_value(i32 %16, !428, !DIExpression(), !1459)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !1462
    #dbg_value(ptr %0, !436, !DIExpression(), !1463)
    #dbg_value(i32 %6, !437, !DIExpression(), !1463)
    #dbg_value(i32 0, !438, !DIExpression(), !1463)
    #dbg_value(i32 0, !439, !DIExpression(), !1463)
  br label %20, !dbg !1468

20:                                               ; preds = %19, %12
    #dbg_value(ptr %0, !414, !DIExpression(), !1469)
    #dbg_value(i32 %6, !415, !DIExpression(), !1469)
    #dbg_value(i32 0, !416, !DIExpression(), !1469)
  %21 = icmp eq i32 %6, 3, !dbg !1471
  %22 = zext i1 %21 to i32, !dbg !1471
  %23 = select i1 %11, i32 2, i32 %22, !dbg !1471
    #dbg_value(i32 %23, !416, !DIExpression(), !1469)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %23) #6, !dbg !1472
  %24 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %6) #6, !dbg !1473
    #dbg_value(i32 %24, !1415, !DIExpression(), !1474)
    #dbg_value(ptr %0, !1419, !DIExpression(), !1474)
  %25 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %24, i32 noundef 1) #6, !dbg !1475
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !1476
  %26 = and i32 %7, 8192, !dbg !1477
  %27 = icmp eq i32 %26, 0, !dbg !1479
  br i1 %27, label %218, label %28, !dbg !1480

28:                                               ; preds = %20
  %29 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #6, !dbg !1481
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 32, !dbg !1482
  %31 = load i32, ptr %30, align 4, !dbg !1482
  %32 = icmp eq i32 %31, 0, !dbg !1483
  br i1 %32, label %33, label %218, !dbg !1484

33:                                               ; preds = %28
  %34 = load i32, ptr %0, align 4, !dbg !1485
  %35 = tail call i32 @Port_StoryClothesProtected(i32 noundef %34) #6, !dbg !1486
  %36 = icmp eq i32 %35, 0, !dbg !1487
  br i1 %36, label %37, label %218, !dbg !1488

37:                                               ; preds = %33
  %38 = load i32, ptr %3, align 4, !dbg !1489
  %39 = or i32 %38, 1, !dbg !1491
  store i32 %39, ptr %3, align 4, !dbg !1492
  br label %218, !dbg !1493

40:                                               ; preds = %2
  %41 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !1494
    #dbg_value(ptr addrspace(271) poison, !1420, !DIExpression(), !1495)
    #dbg_value(i32 0, !1423, !DIExpression(), !1495)
  %42 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %6) #6, !dbg !1496
  %43 = lshr i32 %42, 11, !dbg !1498
  %44 = and i32 %43, 1, !dbg !1498
    #dbg_value(i32 %44, !1423, !DIExpression(), !1495)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1499
  %46 = load i32, ptr %45, align 4, !dbg !1499
  %47 = icmp eq i32 %46, 1, !dbg !1501
  br i1 %47, label %48, label %66, !dbg !1502

48:                                               ; preds = %40
  %49 = load i32, ptr %3, align 4, !dbg !1503
  %50 = and i32 %49, 1, !dbg !1504
  %51 = icmp eq i32 %50, 0, !dbg !1505
  br i1 %51, label %66, label %52, !dbg !1506

52:                                               ; preds = %48
  tail call void @BtlChar_SavePlacement(ptr noundef nonnull %0) #6, !dbg !1507
  tail call void @BtlAct_SetFormCurrent(ptr noundef nonnull %0) #6, !dbg !1509
  %53 = load i32, ptr %0, align 4, !dbg !1510
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1511
  %55 = load i32, ptr %54, align 4, !dbg !1511
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !1512
  %57 = load i32, ptr %56, align 4, !dbg !1512
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !1513
  %59 = load i32, ptr %58, align 4, !dbg !1513
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !1514
  %61 = load i32, ptr %60, align 4, !dbg !1514
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !1515
  %63 = load i32, ptr %62, align 4, !dbg !1515
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !1516
  %65 = load i32, ptr %64, align 4, !dbg !1516
  tail call void @BtlChange_RequestChara(i32 noundef %53, i32 noundef %55, i32 noundef %57, i32 noundef %59, i32 noundef %61, i32 noundef %63, i32 noundef %65) #6, !dbg !1517
  br label %66, !dbg !1518

66:                                               ; preds = %52, %48, %40
  %67 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !1519
  switch i32 %67, label %173 [
    i32 261, label %68
    i32 295, label %68
    i32 329, label %68
    i32 262, label %73
    i32 296, label %73
    i32 330, label %73
    i32 263, label %102
    i32 297, label %102
    i32 331, label %102
    i32 264, label %144
    i32 298, label %144
    i32 332, label %144
    i32 267, label %168
    i32 301, label %168
    i32 335, label %168
  ], !dbg !1520

68:                                               ; preds = %66, %66, %66
    #dbg_value(i32 1, !1423, !DIExpression(), !1495)
  %69 = mul nsw i32 %6, 34, !dbg !1521
  %70 = add nsw i32 %69, 194, !dbg !1522
  %71 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef %70, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !1523
    #dbg_value(ptr %0, !451, !DIExpression(), !1524)
    #dbg_value(i32 0, !452, !DIExpression(), !1524)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #6, !dbg !1526
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #6, !dbg !1527
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #6, !dbg !1528
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #6, !dbg !1529
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #6, !dbg !1530
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 293) #6, !dbg !1530
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 298) #6, !dbg !1530
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #6, !dbg !1531
    #dbg_value(ptr %0, !491, !DIExpression(), !1532)
    #dbg_value(i32 %6, !492, !DIExpression(), !1532)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !1534
  store i32 %6, ptr %72, align 4, !dbg !1535
  br label %173, !dbg !1536

73:                                               ; preds = %66, %66, %66
    #dbg_value(i32 1, !1423, !DIExpression(), !1495)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !1537
    #dbg_value(ptr %0, !451, !DIExpression(), !1538)
    #dbg_value(i32 0, !452, !DIExpression(), !1538)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #6, !dbg !1540
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #6, !dbg !1541
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #6, !dbg !1542
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #6, !dbg !1543
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #6, !dbg !1544
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 293) #6, !dbg !1544
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 298) #6, !dbg !1544
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #6, !dbg !1545
    #dbg_value(ptr %0, !491, !DIExpression(), !1546)
    #dbg_value(i32 %6, !492, !DIExpression(), !1546)
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !1548
  store i32 %6, ptr %74, align 4, !dbg !1549
    #dbg_value(ptr %0, !744, !DIExpression(), !1550)
  tail call void @BtlAct_SetObjUnk(ptr noundef nonnull %0, float noundef 0x3FC9999980000000, float noundef 2.000000e+00) #6, !dbg !1552
    #dbg_value(ptr %0, !751, !DIExpression(), !1553)
  tail call void @BtlChar_SetVibration(ptr noundef nonnull %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #6, !dbg !1555
  %75 = load i32, ptr addrspace(271) %5, align 4, !dbg !1556
  %76 = add nsw i32 %75, 1, !dbg !1558
  store i32 %76, ptr addrspace(271) %5, align 4, !dbg !1559
  %77 = icmp sgt i32 %75, 149, !dbg !1560
  br i1 %77, label %78, label %79, !dbg !1561

78:                                               ; preds = %73
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !1562
  br label %79, !dbg !1564

79:                                               ; preds = %78, %73
  %80 = load i32, ptr %0, align 4, !dbg !1565
  %81 = tail call i32 @Port_StoryBeamChargeGate(i32 noundef %80) #6, !dbg !1566
    #dbg_value(i32 %81, !1424, !DIExpression(), !1567)
  switch i32 %81, label %84 [
    i32 1, label %82
    i32 2, label %83
  ], !dbg !1568

82:                                               ; preds = %79
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1570
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !1572
  br label %84, !dbg !1573

83:                                               ; preds = %79
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !1574
  br label %84, !dbg !1574

84:                                               ; preds = %79, %83, %82
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !1576
  %86 = icmp eq i32 %85, 0, !dbg !1578
  br i1 %86, label %173, label %87, !dbg !1579

87:                                               ; preds = %84
  %88 = load i32, ptr %3, align 4, !dbg !1580
  %89 = and i32 %88, 1, !dbg !1583
  %90 = icmp eq i32 %89, 0, !dbg !1584
  br i1 %90, label %99, label %91, !dbg !1585

91:                                               ; preds = %87
  %92 = load i32, ptr %0, align 4, !dbg !1586
  %93 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %92) #6, !dbg !1589
  %94 = icmp eq i32 %93, 0, !dbg !1590
  br i1 %94, label %173, label %95, !dbg !1591

95:                                               ; preds = %91
  %96 = load i32, ptr %0, align 4, !dbg !1592
  tail call void @BtlChange_SetReady(i32 noundef %96) #6, !dbg !1594
  %97 = mul nsw i32 %6, 34, !dbg !1595
  %98 = add nsw i32 %97, 195, !dbg !1596
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %98, float noundef 0.000000e+00) #6, !dbg !1597
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1598
  br label %173, !dbg !1599

99:                                               ; preds = %87
  %100 = mul nsw i32 %6, 34, !dbg !1600
  %101 = add nsw i32 %100, 195, !dbg !1602
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %101, float noundef 0.000000e+00) #6, !dbg !1603
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1604
  br label %173

102:                                              ; preds = %66, %66, %66
  %103 = mul nsw i32 %6, 34, !dbg !1605
  %104 = add nsw i32 %103, 196, !dbg !1606
  %105 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef %104, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !1607
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef nonnull %0, i32 noundef %6, i32 noundef 0) #8, !dbg !1608
    #dbg_value(ptr %0, !758, !DIExpression(), !1609)
    #dbg_value(i32 %6, !759, !DIExpression(), !1609)
    #dbg_value(i32 0, !760, !DIExpression(), !1609)
    #dbg_value(i32 0, !761, !DIExpression(), !1609)
  %106 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef nonnull %0, i32 noundef %6) #6, !dbg !1611
  switch i32 %106, label %113 [
    i32 0, label %107
    i32 9, label %107
    i32 1, label %107
    i32 2, label %107
    i32 3, label %107
    i32 4, label %107
    i32 6, label %107
    i32 8, label %107
  ], !dbg !1612

107:                                              ; preds = %102, %102, %102, %102, %102, %102, %102, %102
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !1613)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !1613)
  %108 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !1614
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 20, !dbg !1615
  %110 = load float, ptr %109, align 4, !dbg !1615
  %111 = fadd float %110, 0x400921FB40000000, !dbg !1616
  %112 = tail call float @BtlUtil_WrapAngle(float noundef %111) #6, !dbg !1617
    #dbg_value(float %112, !767, !DIExpression(), !1613)
    #dbg_value(ptr %0, !768, !DIExpression(), !1613)
  tail call void @BtlAct_PushAngle(ptr noundef nonnull %0, float noundef %112, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !1618
  br label %113, !dbg !1619

113:                                              ; preds = %102, %107
    #dbg_value(ptr %0, !491, !DIExpression(), !1620)
    #dbg_value(i32 %6, !492, !DIExpression(), !1620)
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !1622
  store i32 %6, ptr %114, align 4, !dbg !1623
  %115 = tail call float @BtlAnim_GetFrame(ptr noundef nonnull %0) #6, !dbg !1624
  %116 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %41, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !1626
  %117 = sitofp i32 %116 to float, !dbg !1626
  %118 = fcmp olt float %115, %117, !dbg !1627
  br i1 %118, label %119, label %120, !dbg !1628

119:                                              ; preds = %113
    #dbg_value(i32 1, !1423, !DIExpression(), !1495)
    #dbg_value(ptr %0, !451, !DIExpression(), !1629)
    #dbg_value(i32 1, !452, !DIExpression(), !1629)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #6, !dbg !1632
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #6, !dbg !1632
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 294) #6, !dbg !1632
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #6, !dbg !1633
  br label %120, !dbg !1634

120:                                              ; preds = %119, %113
  %121 = phi i32 [ 1, %119 ], [ %44, %113 ], !dbg !1495
    #dbg_value(i32 %121, !1423, !DIExpression(), !1495)
  %122 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !1635
  %123 = icmp eq i32 %122, 0, !dbg !1636
  br i1 %123, label %173, label %124, !dbg !1637

124:                                              ; preds = %120
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !1638
  %125 = and i32 %7, 8192, !dbg !1639
  %126 = icmp eq i32 %125, 0, !dbg !1640
  br i1 %126, label %138, label %127, !dbg !1641

127:                                              ; preds = %124
  %128 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #6, !dbg !1642
  %129 = load i32, ptr %128, align 4, !dbg !1643
  %130 = add nsw i32 %129, -1, !dbg !1644
    #dbg_value(i32 %130, !1427, !DIExpression(), !1645)
    #dbg_value(ptr %0, !1433, !DIExpression(), !1645)
  %131 = tail call i32 @BtlMember_Damage(ptr noundef nonnull %0, i32 noundef %130, i32 noundef 91) #6, !dbg !1646
  %132 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #6, !dbg !1647
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 76, !dbg !1648
  %134 = sext i32 %6 to i64, !dbg !1647
  %135 = getelementptr inbounds i32, ptr %133, i64 %134, !dbg !1647
  %136 = load i32, ptr %135, align 4, !dbg !1649
  %137 = add nsw i32 %136, 1, !dbg !1650
  store i32 %137, ptr %135, align 4, !dbg !1651
  br label %138, !dbg !1652

138:                                              ; preds = %127, %124
  %139 = load i32, ptr %3, align 4, !dbg !1653
  %140 = and i32 %139, 1, !dbg !1655
  %141 = icmp eq i32 %140, 0, !dbg !1656
  br i1 %141, label %173, label %142, !dbg !1657

142:                                              ; preds = %138
  %143 = load i32, ptr %0, align 4, !dbg !1658
  tail call void @BtlChange_SetDone(i32 noundef %143) #6, !dbg !1660
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #6, !dbg !1661
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #6, !dbg !1662
  br label %173, !dbg !1663

144:                                              ; preds = %66, %66, %66
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !1664
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef nonnull %0, i32 noundef %6, i32 noundef 1) #8, !dbg !1665
    #dbg_value(ptr %0, !758, !DIExpression(), !1666)
    #dbg_value(i32 %6, !759, !DIExpression(), !1666)
    #dbg_value(i32 1, !760, !DIExpression(), !1666)
    #dbg_value(i32 0, !761, !DIExpression(), !1666)
  %145 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef nonnull %0, i32 noundef %6) #6, !dbg !1668
  switch i32 %145, label %152 [
    i32 0, label %146
    i32 9, label %146
  ], !dbg !1669

146:                                              ; preds = %144, %144
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !1670)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !1670)
  %147 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !1671
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 20, !dbg !1672
  %149 = load float, ptr %148, align 4, !dbg !1672
  %150 = fadd float %149, 0x400921FB40000000, !dbg !1673
  %151 = tail call float @BtlUtil_WrapAngle(float noundef %150) #6, !dbg !1674
    #dbg_value(float %151, !767, !DIExpression(), !1670)
    #dbg_value(ptr %0, !768, !DIExpression(), !1670)
  tail call void @BtlAct_PushAngle(ptr noundef nonnull %0, float noundef %151, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !1675
  br label %152, !dbg !1676

152:                                              ; preds = %144, %146
  %153 = load i32, ptr %0, align 4, !dbg !1677
  %154 = tail call i32 @Port_StorySpiritBallPending(i32 noundef %153) #6, !dbg !1680
  %155 = icmp eq i32 %154, 0, !dbg !1681
  br i1 %155, label %157, label %156, !dbg !1682

156:                                              ; preds = %152
  store i32 1, ptr addrspace(271) %5, align 4, !dbg !1683
  br label %162, !dbg !1685

157:                                              ; preds = %152
  %158 = load i32, ptr addrspace(271) %5, align 4, !dbg !1686
  %159 = add nsw i32 %158, 1, !dbg !1687
  store i32 %159, ptr addrspace(271) %5, align 4, !dbg !1688
  %160 = icmp sgt i32 %158, 149, !dbg !1689
  br i1 %160, label %161, label %162, !dbg !1690

161:                                              ; preds = %157
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 168) #6, !dbg !1691
  br label %162, !dbg !1693

162:                                              ; preds = %156, %161, %157
  %163 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 168) #6, !dbg !1694
  %164 = icmp eq i32 %163, 0, !dbg !1696
  br i1 %164, label %173, label %165, !dbg !1697

165:                                              ; preds = %162
  %166 = mul nsw i32 %6, 34, !dbg !1698
  %167 = add nsw i32 %166, 199, !dbg !1700
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %167, float noundef 0.000000e+00) #6, !dbg !1701
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1702
  br label %173, !dbg !1703

168:                                              ; preds = %66, %66, %66
  %169 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !1704
  %170 = icmp eq i32 %169, 0, !dbg !1706
  br i1 %170, label %173, label %171, !dbg !1707

171:                                              ; preds = %168
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1708
  store i32 1, ptr %172, align 4, !dbg !1710
  br label %173, !dbg !1711

173:                                              ; preds = %168, %171, %162, %165, %120, %142, %138, %84, %91, %95, %99, %66, %68
  %174 = phi i32 [ %44, %66 ], [ 1, %68 ], [ 1, %95 ], [ 1, %91 ], [ 1, %99 ], [ 1, %84 ], [ %121, %142 ], [ %121, %138 ], [ %121, %120 ], [ %44, %165 ], [ %44, %162 ], [ %44, %171 ], [ %44, %168 ], !dbg !1495
    #dbg_value(i32 %174, !1423, !DIExpression(), !1495)
  %175 = tail call i32 @BtlSuper_IsThrow(ptr noundef nonnull %0, i32 noundef %6) #6, !dbg !1712
  %176 = icmp eq i32 %175, 0, !dbg !1714
  br i1 %176, label %179, label %177, !dbg !1715

177:                                              ; preds = %173
  %178 = load i32, ptr %45, align 4, !dbg !1716
  tail call void @BtlSuper_MeasureRushStep(ptr noundef nonnull %0, i32 noundef %6, i32 noundef %178) #8, !dbg !1718
  br label %179, !dbg !1719

179:                                              ; preds = %177, %173
  %180 = and i32 %7, 4096, !dbg !1720
  %181 = icmp eq i32 %180, 0, !dbg !1721
  br i1 %181, label %182, label %187, !dbg !1722

182:                                              ; preds = %179
    #dbg_value(i32 %174, !1434, !DIExpression(), !1723)
  %183 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !1724
  %184 = add nsw i32 %183, 14, !dbg !1725
    #dbg_value(i32 %184, !1438, !DIExpression(), !1723)
  %185 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !1726
  %186 = add nsw i32 %185, 7, !dbg !1727
    #dbg_value(i32 %186, !1439, !DIExpression(), !1723)
    #dbg_value(ptr %0, !1440, !DIExpression(), !1723)
  tail call void @BtlAct_SetPitchMotion(ptr noundef nonnull %0, i32 noundef %186, i32 noundef %184, i32 noundef %174) #6, !dbg !1728
  br label %187, !dbg !1729

187:                                              ; preds = %182, %179
  %188 = icmp eq i32 %174, 0, !dbg !1730
  %189 = select i1 %188, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef %189, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !1732
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #6, !dbg !1732
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 16) #6, !dbg !1733
  tail call void @BtlSuper_SetFiringFlags(ptr noundef nonnull %0) #8, !dbg !1734
  %190 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 111, i32 noundef 1) #6, !dbg !1735
  %191 = icmp eq i32 %190, 0, !dbg !1737
  br i1 %191, label %218, label %192, !dbg !1738

192:                                              ; preds = %187
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 158) #6, !dbg !1739
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 157) #6, !dbg !1741
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !1742
  %193 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !1743
  %194 = icmp eq i32 %193, 0, !dbg !1745
  br i1 %194, label %218, label %195, !dbg !1746

195:                                              ; preds = %192
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !1747
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !1749
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !1750
  br label %218, !dbg !1751

196:                                              ; preds = %2
  %197 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 115) #6, !dbg !1752
  %198 = icmp eq i32 %197, 0, !dbg !1756
  br i1 %198, label %201, label %199, !dbg !1757

199:                                              ; preds = %196
  %200 = add nsw i32 %6, 296, !dbg !1758
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %200) #6, !dbg !1760
  br label %201, !dbg !1761

201:                                              ; preds = %199, %196
  %202 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 114) #6, !dbg !1762
  %203 = icmp eq i32 %202, 0, !dbg !1764
  br i1 %203, label %206, label %204, !dbg !1765

204:                                              ; preds = %201
  %205 = add nsw i32 %6, 299, !dbg !1766
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %205) #6, !dbg !1768
  br label %206, !dbg !1769

206:                                              ; preds = %204, %201
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1770
  %208 = load i32, ptr %207, align 4, !dbg !1770
  %209 = icmp eq i32 %208, 0, !dbg !1772
  br i1 %209, label %218, label %210, !dbg !1773

210:                                              ; preds = %206
    #dbg_value(ptr %0, !1391, !DIExpression(), !1774)
    #dbg_value(i32 %6, !1392, !DIExpression(), !1774)
  %211 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %6) #6, !dbg !1777
  %212 = and i32 %211, 16384, !dbg !1778
  %213 = icmp eq i32 %212, 0, !dbg !1779
  br i1 %213, label %215, label %214, !dbg !1780

214:                                              ; preds = %210
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !1781
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !1782
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !1783
  br label %215, !dbg !1784

215:                                              ; preds = %210, %214
  %216 = phi i32 [ 217, %214 ], [ 11, %210 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %216) #6, !dbg !1785
  br label %218, !dbg !1786

217:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %6) #8, !dbg !1787
  br label %218, !dbg !1790

218:                                              ; preds = %215, %206, %192, %195, %187, %37, %33, %28, %20, %2, %217
  ret void, !dbg !1791
}

; Function Attrs: noimplicitfloat
declare !dbg !1792 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1793 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1796 dso_local void @BtlMove_TurnYaw(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1797 dso_local void @BtlMove_TurnPitch(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1798 dso_local void @BtlMove_TurnModelYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1799 dso_local i32 @BtlSuper_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1800 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1803 dso_local void @BtlChar_ResetLook(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1804 dso_local i32 @Port_StoryClothesProtected(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1805 dso_local void @BtlChar_SavePlacement(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local void @BtlAct_SetFormCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1807 dso_local void @BtlChange_RequestChara(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1810 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1811 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1814 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1815 dso_local i32 @Port_StoryBeamChargeGate(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1816 dso_local i32 @BtlChange_IsLoadedFor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1817 dso_local void @BtlChange_SetReady(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1820 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1821 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1822 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1823 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1824 dso_local void @BtlChange_SetDone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1825 dso_local i32 @Port_StorySpiritBallPending(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1826 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1827 dso_local i32 @BtlSuper_IsThrow(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1828 dso_local void @BtlAct_SetPitchMotion(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1831 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1834 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1835 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1836 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperWarpBeamHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1839 {
    #dbg_value(ptr %0, !1841, !DIExpression(), !1866)
    #dbg_value(i32 %1, !1842, !DIExpression(), !1866)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !1867
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1868
    #dbg_value(ptr addrspace(271) %4, !1843, !DIExpression(), !1866)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 992, !dbg !1869
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1870
    #dbg_value(ptr addrspace(271) %6, !1844, !DIExpression(), !1866)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1871
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1872
    #dbg_value(ptr addrspace(271) %8, !1845, !DIExpression(), !1866)
  %9 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !1873
    #dbg_value(i32 %9, !1846, !DIExpression(), !1866)
  switch i32 %1, label %169 [
    i32 0, label %10
    i32 1, label %28
    i32 2, label %157
    i32 3, label %168
  ], !dbg !1874

10:                                               ; preds = %2
  %11 = mul nsw i32 %9, 34, !dbg !1875
  %12 = add nsw i32 %11, 193, !dbg !1876
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %12, float noundef 0.000000e+00) #6, !dbg !1877
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %9, i32 noundef 0) #8, !dbg !1878
    #dbg_value(ptr %0, !985, !DIExpression(), !1879)
    #dbg_value(i32 %9, !986, !DIExpression(), !1879)
    #dbg_value(i32 0, !987, !DIExpression(), !1879)
  %13 = icmp eq i32 %9, 4
  br i1 %13, label %21, label %14, !dbg !1881

14:                                               ; preds = %10
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !1882
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !1883
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !1884
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !1885
    #dbg_value(ptr %0, !426, !DIExpression(), !1886)
    #dbg_value(i32 %9, !427, !DIExpression(), !1886)
    #dbg_value(i32 0, !428, !DIExpression(), !1886)
  %15 = add i32 %9, -2, !dbg !1888
  %16 = icmp ult i32 %15, 3, !dbg !1888
  %17 = add i32 %9, 60
  %18 = select i1 %16, i32 %17, i32 0, !dbg !1888
    #dbg_value(i32 %18, !428, !DIExpression(), !1886)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %18) #6, !dbg !1889
    #dbg_value(ptr %0, !436, !DIExpression(), !1890)
    #dbg_value(i32 %9, !437, !DIExpression(), !1890)
    #dbg_value(i32 0, !438, !DIExpression(), !1890)
    #dbg_value(i32 0, !439, !DIExpression(), !1890)
  %19 = add i32 %9, 222
  %20 = select i1 %16, i32 %19, i32 0, !dbg !1892
    #dbg_value(i32 %20, !439, !DIExpression(), !1890)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %20) #6, !dbg !1893
  br label %22, !dbg !1894

21:                                               ; preds = %10
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !1883
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !1884
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !1885
    #dbg_value(ptr %0, !426, !DIExpression(), !1886)
    #dbg_value(i32 %9, !427, !DIExpression(), !1886)
    #dbg_value(i32 0, !428, !DIExpression(), !1886)
    #dbg_value(i32 %18, !428, !DIExpression(), !1886)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !1889
    #dbg_value(ptr %0, !436, !DIExpression(), !1890)
    #dbg_value(i32 %9, !437, !DIExpression(), !1890)
    #dbg_value(i32 0, !438, !DIExpression(), !1890)
    #dbg_value(i32 0, !439, !DIExpression(), !1890)
  br label %22, !dbg !1895

22:                                               ; preds = %21, %14
    #dbg_value(ptr %0, !414, !DIExpression(), !1896)
    #dbg_value(i32 %9, !415, !DIExpression(), !1896)
    #dbg_value(i32 0, !416, !DIExpression(), !1896)
  %23 = icmp eq i32 %9, 3, !dbg !1898
  %24 = zext i1 %23 to i32, !dbg !1898
  %25 = select i1 %13, i32 2, i32 %24, !dbg !1898
    #dbg_value(i32 %25, !416, !DIExpression(), !1896)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %25) #6, !dbg !1899
  %26 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %9) #6, !dbg !1900
    #dbg_value(i32 %26, !1847, !DIExpression(), !1901)
    #dbg_value(ptr %0, !1851, !DIExpression(), !1901)
  %27 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %26, i32 noundef 1) #6, !dbg !1902
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !1903
  br label %169, !dbg !1904

28:                                               ; preds = %2
    #dbg_value(i32 0, !1852, !DIExpression(), !1905)
  %29 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !1906
    #dbg_value(ptr addrspace(271) poison, !1855, !DIExpression(), !1905)
    #dbg_value(i32 0, !1856, !DIExpression(), !1905)
  %30 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %9) #6, !dbg !1907
  %31 = lshr i32 %30, 11, !dbg !1909
  %32 = and i32 %31, 1, !dbg !1909
    #dbg_value(i32 %32, !1856, !DIExpression(), !1905)
  %33 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !1910
  switch i32 %33, label %135 [
    i32 261, label %34
    i32 295, label %34
    i32 329, label %34
    i32 262, label %39
    i32 296, label %39
    i32 330, label %39
    i32 263, label %90
    i32 297, label %90
    i32 331, label %90
    i32 264, label %111
    i32 298, label %111
    i32 332, label %111
    i32 267, label %130
    i32 301, label %130
    i32 335, label %130
  ], !dbg !1911

34:                                               ; preds = %28, %28, %28
    #dbg_value(i32 1, !1856, !DIExpression(), !1905)
  %35 = mul nsw i32 %9, 34, !dbg !1912
  %36 = add nsw i32 %35, 194, !dbg !1914
  %37 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %36, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !1915
    #dbg_value(ptr %0, !451, !DIExpression(), !1916)
    #dbg_value(i32 0, !452, !DIExpression(), !1916)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !1918
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !1919
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !1920
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !1921
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !1922
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !1922
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !1922
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !1923
    #dbg_value(ptr %0, !491, !DIExpression(), !1924)
    #dbg_value(i32 %9, !492, !DIExpression(), !1924)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !1926
  store i32 %9, ptr %38, align 4, !dbg !1927
  br label %135, !dbg !1928

39:                                               ; preds = %28, %28, %28
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !1929
    #dbg_value(ptr %0, !744, !DIExpression(), !1930)
  tail call void @BtlAct_SetObjUnk(ptr noundef %0, float noundef 0x3FC9999980000000, float noundef 2.000000e+00) #6, !dbg !1932
    #dbg_value(ptr %0, !751, !DIExpression(), !1933)
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #6, !dbg !1935
    #dbg_value(i32 1, !1856, !DIExpression(), !1905)
  %40 = load i32, ptr addrspace(271) %6, align 4, !dbg !1936
  switch i32 %40, label %135 [
    i32 0, label %41
    i32 1, label %53
    i32 2, label %63
    i32 3, label %66
    i32 4, label %73
  ], !dbg !1937

41:                                               ; preds = %39
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 0) #8, !dbg !1938
    #dbg_value(ptr %0, !491, !DIExpression(), !1940)
    #dbg_value(i32 %9, !492, !DIExpression(), !1940)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !1942
  store i32 %9, ptr %42, align 4, !dbg !1943
  %43 = load i32, ptr addrspace(271) %8, align 4, !dbg !1944
  %44 = add nsw i32 %43, 1, !dbg !1946
  store i32 %44, ptr addrspace(271) %8, align 4, !dbg !1947
  %45 = icmp sgt i32 %43, 149, !dbg !1948
  br i1 %45, label %46, label %47, !dbg !1949

46:                                               ; preds = %41
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !1950
  br label %47, !dbg !1952

47:                                               ; preds = %46, %41
  %48 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !1953
  %49 = icmp eq i32 %48, 0, !dbg !1955
  br i1 %49, label %135, label %50, !dbg !1956

50:                                               ; preds = %47
  %51 = load i32, ptr addrspace(271) %6, align 4, !dbg !1957
  %52 = add nsw i32 %51, 1, !dbg !1959
  store i32 %52, ptr addrspace(271) %6, align 4, !dbg !1960
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1961
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1962
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 12) #6, !dbg !1963
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 32) #6, !dbg !1964
  br label %135, !dbg !1965

53:                                               ; preds = %39
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 0) #8, !dbg !1966
  %54 = load i32, ptr addrspace(271) %4, align 4, !dbg !1967
  %55 = add nsw i32 %54, 1, !dbg !1969
  store i32 %55, ptr addrspace(271) %4, align 4, !dbg !1970
  %56 = icmp sgt i32 %54, 2, !dbg !1971
  br i1 %56, label %57, label %135, !dbg !1972

57:                                               ; preds = %53
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #6, !dbg !1973
  %58 = load i32, ptr addrspace(271) %4, align 4, !dbg !1975
  %59 = icmp sgt i32 %58, 6, !dbg !1977
  br i1 %59, label %60, label %135, !dbg !1978

60:                                               ; preds = %57
  %61 = load i32, ptr addrspace(271) %6, align 4, !dbg !1979
  %62 = add nsw i32 %61, 1, !dbg !1981
  store i32 %62, ptr addrspace(271) %6, align 4, !dbg !1982
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1983
  br label %135, !dbg !1984

63:                                               ; preds = %39
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 0) #8, !dbg !1985
  tail call void @BtlMove_SnapToOpponent(ptr noundef %0) #6, !dbg !1986
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #6, !dbg !1987
    #dbg_value(i32 1, !1852, !DIExpression(), !1905)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #6, !dbg !1988
  %64 = load i32, ptr addrspace(271) %6, align 4, !dbg !1989
  %65 = add nsw i32 %64, 1, !dbg !1990
  store i32 %65, ptr addrspace(271) %6, align 4, !dbg !1991
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1992
  br label %135, !dbg !1993

66:                                               ; preds = %39
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 0) #8, !dbg !1994
  tail call void @BtlMove_WarpInFrontOfOpponent(ptr noundef %0, float noundef 4.000000e+01) #6, !dbg !1995
    #dbg_value(i32 1, !1852, !DIExpression(), !1905)
  %67 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !1996
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 4, !dbg !1997
  %69 = load float, ptr %68, align 4, !dbg !1998
  %70 = fadd float %69, 2.000000e+01, !dbg !1999
  store float %70, ptr %68, align 4, !dbg !2000
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !2001
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !2002
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !2003
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #6, !dbg !2004
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #6, !dbg !2005
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #6, !dbg !2006
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #6, !dbg !2007
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #6, !dbg !2008
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 206) #6, !dbg !2009
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #6, !dbg !2010
  %71 = load i32, ptr addrspace(271) %6, align 4, !dbg !2011
  %72 = add nsw i32 %71, 1, !dbg !2012
  store i32 %72, ptr addrspace(271) %6, align 4, !dbg !2013
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2014
  br label %135, !dbg !2015

73:                                               ; preds = %39
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 1) #8, !dbg !2016
  %74 = load i32, ptr addrspace(271) %4, align 4, !dbg !2017
  %75 = add nsw i32 %74, 1, !dbg !2019
  store i32 %75, ptr addrspace(271) %4, align 4, !dbg !2020
  %76 = icmp eq i32 %74, 0, !dbg !2021
  br i1 %76, label %77, label %79, !dbg !2022

77:                                               ; preds = %73
  tail call void @ChrCam_EndCut(ptr noundef %0) #6, !dbg !2023
  %78 = load i32, ptr addrspace(271) %4, align 4, !dbg !2025
  br label %79, !dbg !2027

79:                                               ; preds = %77, %73
  %80 = phi i32 [ %78, %77 ], [ %75, %73 ], !dbg !2025
  %81 = icmp slt i32 %80, 3, !dbg !2028
  br i1 %81, label %82, label %84, !dbg !2029

82:                                               ; preds = %79
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #6, !dbg !2030
  %83 = load i32, ptr addrspace(271) %4, align 4, !dbg !2032
  br label %84, !dbg !2034

84:                                               ; preds = %82, %79
  %85 = phi i32 [ %83, %82 ], [ %80, %79 ], !dbg !2032
  %86 = icmp sgt i32 %85, 6, !dbg !2035
  br i1 %86, label %87, label %135, !dbg !2036

87:                                               ; preds = %84
  %88 = mul nsw i32 %9, 34, !dbg !2037
  %89 = add nsw i32 %88, 195, !dbg !2039
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %89, float noundef 0.000000e+00) #6, !dbg !2040
  br label %135, !dbg !2041

90:                                               ; preds = %28, %28, %28
  %91 = mul nsw i32 %9, 34, !dbg !2042
  %92 = add nsw i32 %91, 196, !dbg !2043
  %93 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %92, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2044
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %9, i32 noundef 0) #8, !dbg !2045
    #dbg_value(ptr %0, !758, !DIExpression(), !2046)
    #dbg_value(i32 %9, !759, !DIExpression(), !2046)
    #dbg_value(i32 0, !760, !DIExpression(), !2046)
    #dbg_value(i32 0, !761, !DIExpression(), !2046)
  %94 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %9) #6, !dbg !2048
  switch i32 %94, label %101 [
    i32 0, label %95
    i32 9, label %95
    i32 1, label %95
    i32 2, label %95
    i32 3, label %95
    i32 4, label %95
    i32 6, label %95
    i32 8, label %95
  ], !dbg !2049

95:                                               ; preds = %90, %90, %90, %90, %90, %90, %90, %90
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2050)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2050)
  %96 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2051
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 20, !dbg !2052
  %98 = load float, ptr %97, align 4, !dbg !2052
  %99 = fadd float %98, 0x400921FB40000000, !dbg !2053
  %100 = tail call float @BtlUtil_WrapAngle(float noundef %99) #6, !dbg !2054
    #dbg_value(float %100, !767, !DIExpression(), !2050)
    #dbg_value(ptr %0, !768, !DIExpression(), !2050)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %100, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2055
  br label %101, !dbg !2056

101:                                              ; preds = %90, %95
  %102 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %29, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !2057
  %103 = sitofp i32 %102 to float, !dbg !2058
    #dbg_value(float %103, !1857, !DIExpression(), !1905)
  %104 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #6, !dbg !2059
    #dbg_value(float %104, !1858, !DIExpression(), !1905)
  %105 = fadd float %103, -4.000000e+00, !dbg !2060
  %106 = fcmp olt float %104, %105, !dbg !2062
  br i1 %106, label %107, label %108, !dbg !2063

107:                                              ; preds = %101
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 1) #8, !dbg !2064
  br label %108, !dbg !2066

108:                                              ; preds = %107, %101
  %109 = fcmp olt float %104, %103, !dbg !2067
  br i1 %109, label %110, label %135, !dbg !2069

110:                                              ; preds = %108
    #dbg_value(i32 1, !1856, !DIExpression(), !1905)
  br label %135, !dbg !2070

111:                                              ; preds = %28, %28, %28
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2072
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %9, i32 noundef 1) #8, !dbg !2073
    #dbg_value(ptr %0, !758, !DIExpression(), !2074)
    #dbg_value(i32 %9, !759, !DIExpression(), !2074)
    #dbg_value(i32 1, !760, !DIExpression(), !2074)
    #dbg_value(i32 0, !761, !DIExpression(), !2074)
  %112 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %9) #6, !dbg !2076
  switch i32 %112, label %119 [
    i32 0, label %113
    i32 9, label %113
  ], !dbg !2077

113:                                              ; preds = %111, %111
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2078)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2078)
  %114 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2079
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 20, !dbg !2080
  %116 = load float, ptr %115, align 4, !dbg !2080
  %117 = fadd float %116, 0x400921FB40000000, !dbg !2081
  %118 = tail call float @BtlUtil_WrapAngle(float noundef %117) #6, !dbg !2082
    #dbg_value(float %118, !767, !DIExpression(), !2078)
    #dbg_value(ptr %0, !768, !DIExpression(), !2078)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %118, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2083
  br label %119, !dbg !2084

119:                                              ; preds = %111, %113
  %120 = load i32, ptr addrspace(271) %8, align 4, !dbg !2085
  %121 = add nsw i32 %120, 1, !dbg !2087
  store i32 %121, ptr addrspace(271) %8, align 4, !dbg !2088
  %122 = icmp sgt i32 %120, 149, !dbg !2089
  br i1 %122, label %123, label %124, !dbg !2090

123:                                              ; preds = %119
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !2091
  br label %124, !dbg !2093

124:                                              ; preds = %123, %119
  %125 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !2094
  %126 = icmp eq i32 %125, 0, !dbg !2096
  br i1 %126, label %135, label %127, !dbg !2097

127:                                              ; preds = %124
  %128 = mul nsw i32 %9, 34, !dbg !2098
  %129 = add nsw i32 %128, 199, !dbg !2100
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %129, float noundef 0.000000e+00) #6, !dbg !2101
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !2102
  br label %135, !dbg !2103

130:                                              ; preds = %28, %28, %28
  %131 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !2104
  %132 = icmp eq i32 %131, 0, !dbg !2106
  br i1 %132, label %135, label %133, !dbg !2107

133:                                              ; preds = %130
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2108
  store i32 1, ptr %134, align 4, !dbg !2110
  br label %135, !dbg !2111

135:                                              ; preds = %53, %130, %133, %124, %127, %108, %110, %63, %66, %39, %50, %47, %60, %57, %87, %84, %28, %34
  %136 = phi i32 [ %32, %28 ], [ 1, %34 ], [ 1, %39 ], [ 1, %50 ], [ 1, %47 ], [ 1, %60 ], [ 1, %57 ], [ 1, %63 ], [ 1, %66 ], [ 1, %87 ], [ 1, %84 ], [ 1, %110 ], [ %32, %108 ], [ %32, %127 ], [ %32, %124 ], [ %32, %133 ], [ %32, %130 ], [ 1, %53 ], !dbg !1905
  %137 = phi i1 [ true, %28 ], [ true, %34 ], [ true, %39 ], [ true, %50 ], [ true, %47 ], [ true, %60 ], [ true, %57 ], [ false, %63 ], [ false, %66 ], [ true, %87 ], [ true, %84 ], [ true, %110 ], [ true, %108 ], [ true, %127 ], [ true, %124 ], [ true, %133 ], [ true, %130 ], [ true, %53 ], !dbg !1905
    #dbg_value(i32 poison, !1852, !DIExpression(), !1905)
    #dbg_value(i32 %136, !1856, !DIExpression(), !1905)
  %138 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %9) #6, !dbg !2112
  %139 = and i32 %138, 4096, !dbg !2113
  %140 = icmp eq i32 %139, 0, !dbg !2114
  br i1 %140, label %141, label %146, !dbg !2115

141:                                              ; preds = %135
    #dbg_value(i32 %136, !1859, !DIExpression(), !2116)
  %142 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2117
  %143 = add nsw i32 %142, 14, !dbg !2118
    #dbg_value(i32 %143, !1863, !DIExpression(), !2116)
  %144 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2119
  %145 = add nsw i32 %144, 7, !dbg !2120
    #dbg_value(i32 %145, !1864, !DIExpression(), !2116)
    #dbg_value(ptr %0, !1865, !DIExpression(), !2116)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %145, i32 noundef %143, i32 noundef %136) #6, !dbg !2121
  br label %146, !dbg !2122

146:                                              ; preds = %141, %135
  br i1 %137, label %147, label %150, !dbg !2123

147:                                              ; preds = %146
  %148 = icmp eq i32 %136, 0, !dbg !2125
  %149 = select i1 %148, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %149, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !2128
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !2128
  br label %150, !dbg !2129

150:                                              ; preds = %147, %146
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !2129
  tail call void @BtlSuper_SetFiringFlags(ptr noundef %0) #8, !dbg !2130
  %151 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !2131
  %152 = icmp eq i32 %151, 0, !dbg !2133
  br i1 %152, label %169, label %153, !dbg !2134

153:                                              ; preds = %150
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 158) #6, !dbg !2135
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 157) #6, !dbg !2137
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 156) #6, !dbg !2138
  %154 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 156) #6, !dbg !2139
  %155 = icmp eq i32 %154, 0, !dbg !2141
  br i1 %155, label %169, label %156, !dbg !2142

156:                                              ; preds = %153
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 20) #6, !dbg !2143
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 21) #6, !dbg !2145
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 28) #6, !dbg !2146
  br label %169, !dbg !2147

157:                                              ; preds = %2
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2148
  %159 = load i32, ptr %158, align 4, !dbg !2148
  %160 = icmp eq i32 %159, 0, !dbg !2152
  br i1 %160, label %169, label %161, !dbg !2153

161:                                              ; preds = %157
    #dbg_value(ptr %0, !1391, !DIExpression(), !2154)
    #dbg_value(i32 %9, !1392, !DIExpression(), !2154)
  %162 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %9) #6, !dbg !2157
  %163 = and i32 %162, 16384, !dbg !2158
  %164 = icmp eq i32 %163, 0, !dbg !2159
  br i1 %164, label %166, label %165, !dbg !2160

165:                                              ; preds = %161
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !2161
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !2162
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !2163
  br label %166, !dbg !2164

166:                                              ; preds = %161, %165
  %167 = phi i32 [ 217, %165 ], [ 11, %161 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %167) #6, !dbg !2165
  br label %169, !dbg !2166

168:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %9) #8, !dbg !2167
  br label %169, !dbg !2170

169:                                              ; preds = %166, %157, %153, %156, %150, %22, %2, %168
  ret void, !dbg !2171
}

; Function Attrs: noimplicitfloat
declare !dbg !2172 dso_local void @BtlMove_SnapToOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2173 dso_local void @BtlMove_WarpInFrontOfOpponent(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2174 dso_local void @BtlMove_SetDirection(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperLongBeamHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2175 {
    #dbg_value(ptr %0, !2177, !DIExpression(), !2196)
    #dbg_value(i32 %1, !2178, !DIExpression(), !2196)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2197
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2198
    #dbg_value(ptr addrspace(271) %4, !2179, !DIExpression(), !2196)
  %5 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !2199
    #dbg_value(i32 %5, !2180, !DIExpression(), !2196)
  switch i32 %1, label %132 [
    i32 0, label %6
    i32 1, label %24
    i32 2, label %120
    i32 3, label %131
  ], !dbg !2200

6:                                                ; preds = %2
  %7 = mul nsw i32 %5, 34, !dbg !2201
  %8 = add nsw i32 %7, 193, !dbg !2202
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %8, float noundef 0.000000e+00) #6, !dbg !2203
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %5, i32 noundef 0) #8, !dbg !2204
    #dbg_value(ptr %0, !985, !DIExpression(), !2205)
    #dbg_value(i32 %5, !986, !DIExpression(), !2205)
    #dbg_value(i32 0, !987, !DIExpression(), !2205)
  %9 = icmp eq i32 %5, 4
  br i1 %9, label %17, label %10, !dbg !2207

10:                                               ; preds = %6
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !2208
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !2209
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !2210
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !2211
    #dbg_value(ptr %0, !426, !DIExpression(), !2212)
    #dbg_value(i32 %5, !427, !DIExpression(), !2212)
    #dbg_value(i32 0, !428, !DIExpression(), !2212)
  %11 = add i32 %5, -2, !dbg !2214
  %12 = icmp ult i32 %11, 3, !dbg !2214
  %13 = add i32 %5, 60
  %14 = select i1 %12, i32 %13, i32 0, !dbg !2214
    #dbg_value(i32 %14, !428, !DIExpression(), !2212)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %14) #6, !dbg !2215
    #dbg_value(ptr %0, !436, !DIExpression(), !2216)
    #dbg_value(i32 %5, !437, !DIExpression(), !2216)
    #dbg_value(i32 0, !438, !DIExpression(), !2216)
    #dbg_value(i32 0, !439, !DIExpression(), !2216)
  %15 = add i32 %5, 222
  %16 = select i1 %12, i32 %15, i32 0, !dbg !2218
    #dbg_value(i32 %16, !439, !DIExpression(), !2216)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %16) #6, !dbg !2219
  br label %18, !dbg !2220

17:                                               ; preds = %6
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !2209
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !2210
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !2211
    #dbg_value(ptr %0, !426, !DIExpression(), !2212)
    #dbg_value(i32 %5, !427, !DIExpression(), !2212)
    #dbg_value(i32 0, !428, !DIExpression(), !2212)
    #dbg_value(i32 %14, !428, !DIExpression(), !2212)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !2215
    #dbg_value(ptr %0, !436, !DIExpression(), !2216)
    #dbg_value(i32 %5, !437, !DIExpression(), !2216)
    #dbg_value(i32 0, !438, !DIExpression(), !2216)
    #dbg_value(i32 0, !439, !DIExpression(), !2216)
  br label %18, !dbg !2221

18:                                               ; preds = %17, %10
    #dbg_value(ptr %0, !414, !DIExpression(), !2222)
    #dbg_value(i32 %5, !415, !DIExpression(), !2222)
    #dbg_value(i32 0, !416, !DIExpression(), !2222)
  %19 = icmp eq i32 %5, 3, !dbg !2224
  %20 = zext i1 %19 to i32, !dbg !2224
  %21 = select i1 %9, i32 2, i32 %20, !dbg !2224
    #dbg_value(i32 %21, !416, !DIExpression(), !2222)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %21) #6, !dbg !2225
  %22 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %5) #6, !dbg !2226
    #dbg_value(i32 %22, !2181, !DIExpression(), !2227)
    #dbg_value(ptr %0, !2185, !DIExpression(), !2227)
  %23 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %22, i32 noundef 1) #6, !dbg !2228
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !2229
  br label %132, !dbg !2230

24:                                               ; preds = %2
    #dbg_value(i32 0, !2186, !DIExpression(), !2231)
  %25 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %5) #6, !dbg !2232
  %26 = lshr i32 %25, 11, !dbg !2234
  %27 = and i32 %26, 1, !dbg !2234
    #dbg_value(i32 %27, !2186, !DIExpression(), !2231)
  %28 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2235
  switch i32 %28, label %101 [
    i32 261, label %29
    i32 295, label %29
    i32 329, label %29
    i32 262, label %34
    i32 296, label %34
    i32 330, label %34
    i32 263, label %46
    i32 297, label %46
    i32 331, label %46
    i32 264, label %62
    i32 298, label %62
    i32 332, label %62
    i32 265, label %81
    i32 299, label %81
    i32 333, label %81
    i32 266, label %85
    i32 300, label %85
    i32 334, label %85
    i32 267, label %96
    i32 301, label %96
    i32 335, label %96
  ], !dbg !2236

29:                                               ; preds = %24, %24, %24
    #dbg_value(i32 1, !2186, !DIExpression(), !2231)
  %30 = mul nsw i32 %5, 34, !dbg !2237
  %31 = add nsw i32 %30, 194, !dbg !2239
  %32 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %31, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2240
    #dbg_value(ptr %0, !451, !DIExpression(), !2241)
    #dbg_value(i32 0, !452, !DIExpression(), !2241)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !2243
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !2244
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !2245
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !2246
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !2247
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !2247
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !2247
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !2248
    #dbg_value(ptr %0, !491, !DIExpression(), !2249)
    #dbg_value(i32 %5, !492, !DIExpression(), !2249)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2251
  store i32 %5, ptr %33, align 4, !dbg !2252
  br label %101, !dbg !2253

34:                                               ; preds = %24, %24, %24
    #dbg_value(i32 1, !2186, !DIExpression(), !2231)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2254
    #dbg_value(ptr %0, !451, !DIExpression(), !2255)
    #dbg_value(i32 0, !452, !DIExpression(), !2255)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !2257
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !2258
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !2259
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !2260
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !2261
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !2261
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !2261
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !2262
    #dbg_value(ptr %0, !491, !DIExpression(), !2263)
    #dbg_value(i32 %5, !492, !DIExpression(), !2263)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2265
  store i32 %5, ptr %35, align 4, !dbg !2266
    #dbg_value(ptr %0, !744, !DIExpression(), !2267)
  tail call void @BtlAct_SetObjUnk(ptr noundef %0, float noundef 0x3FC9999980000000, float noundef 2.000000e+00) #6, !dbg !2269
    #dbg_value(ptr %0, !751, !DIExpression(), !2270)
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #6, !dbg !2272
  %36 = load i32, ptr addrspace(271) %4, align 4, !dbg !2273
  %37 = add nsw i32 %36, 1, !dbg !2275
  store i32 %37, ptr addrspace(271) %4, align 4, !dbg !2276
  %38 = icmp sgt i32 %36, 149, !dbg !2277
  br i1 %38, label %39, label %40, !dbg !2278

39:                                               ; preds = %34
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !2279
  br label %40, !dbg !2281

40:                                               ; preds = %39, %34
  %41 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !2282
  %42 = icmp eq i32 %41, 0, !dbg !2284
  br i1 %42, label %101, label %43, !dbg !2285

43:                                               ; preds = %40
  %44 = mul nsw i32 %5, 34, !dbg !2286
  %45 = add nsw i32 %44, 195, !dbg !2288
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %45, float noundef 0.000000e+00) #6, !dbg !2289
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2290
  br label %101, !dbg !2291

46:                                               ; preds = %24, %24, %24
  %47 = mul nsw i32 %5, 34, !dbg !2292
  %48 = add nsw i32 %47, 196, !dbg !2293
  %49 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %48, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2294
    #dbg_value(ptr %0, !451, !DIExpression(), !2295)
    #dbg_value(i32 1, !452, !DIExpression(), !2295)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !2297
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !2297
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 294) #6, !dbg !2297
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !2298
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %5, i32 noundef 0) #8, !dbg !2299
    #dbg_value(ptr %0, !758, !DIExpression(), !2300)
    #dbg_value(i32 %5, !759, !DIExpression(), !2300)
    #dbg_value(i32 0, !760, !DIExpression(), !2300)
    #dbg_value(i32 0, !761, !DIExpression(), !2300)
  %50 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %5) #6, !dbg !2302
  switch i32 %50, label %57 [
    i32 0, label %51
    i32 9, label %51
    i32 1, label %51
    i32 2, label %51
    i32 3, label %51
    i32 4, label %51
    i32 6, label %51
    i32 8, label %51
  ], !dbg !2303

51:                                               ; preds = %46, %46, %46, %46, %46, %46, %46, %46
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2304)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2304)
  %52 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2305
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 20, !dbg !2306
  %54 = load float, ptr %53, align 4, !dbg !2306
  %55 = fadd float %54, 0x400921FB40000000, !dbg !2307
  %56 = tail call float @BtlUtil_WrapAngle(float noundef %55) #6, !dbg !2308
    #dbg_value(float %56, !767, !DIExpression(), !2304)
    #dbg_value(ptr %0, !768, !DIExpression(), !2304)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %56, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2309
  br label %57, !dbg !2310

57:                                               ; preds = %46, %51
    #dbg_value(ptr %0, !491, !DIExpression(), !2311)
    #dbg_value(i32 %5, !492, !DIExpression(), !2311)
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2313
  store i32 %5, ptr %58, align 4, !dbg !2314
  %59 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !2315
  %60 = icmp eq i32 %59, 0, !dbg !2317
  br i1 %60, label %101, label %61, !dbg !2318

61:                                               ; preds = %57
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !2319
  br label %101, !dbg !2321

62:                                               ; preds = %24, %24, %24
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2322
    #dbg_value(ptr %0, !451, !DIExpression(), !2323)
    #dbg_value(i32 1, !452, !DIExpression(), !2323)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !2325
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !2325
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 294) #6, !dbg !2325
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !2326
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %5, i32 noundef 1) #8, !dbg !2327
    #dbg_value(ptr %0, !758, !DIExpression(), !2328)
    #dbg_value(i32 %5, !759, !DIExpression(), !2328)
    #dbg_value(i32 1, !760, !DIExpression(), !2328)
    #dbg_value(i32 0, !761, !DIExpression(), !2328)
  %63 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %5) #6, !dbg !2330
  switch i32 %63, label %70 [
    i32 0, label %64
    i32 9, label %64
  ], !dbg !2331

64:                                               ; preds = %62, %62
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2332)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2332)
  %65 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2333
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 20, !dbg !2334
  %67 = load float, ptr %66, align 4, !dbg !2334
  %68 = fadd float %67, 0x400921FB40000000, !dbg !2335
  %69 = tail call float @BtlUtil_WrapAngle(float noundef %68) #6, !dbg !2336
    #dbg_value(float %69, !767, !DIExpression(), !2332)
    #dbg_value(ptr %0, !768, !DIExpression(), !2332)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %69, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2337
  br label %70, !dbg !2338

70:                                               ; preds = %62, %64
  %71 = load i32, ptr addrspace(271) %4, align 4, !dbg !2339
  %72 = add nsw i32 %71, 1, !dbg !2341
  store i32 %72, ptr addrspace(271) %4, align 4, !dbg !2342
  %73 = icmp sgt i32 %71, 149, !dbg !2343
  br i1 %73, label %74, label %75, !dbg !2344

74:                                               ; preds = %70
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !2345
  br label %75, !dbg !2347

75:                                               ; preds = %74, %70
  %76 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !2348
  %77 = icmp eq i32 %76, 0, !dbg !2350
  br i1 %77, label %101, label %78, !dbg !2351

78:                                               ; preds = %75
  %79 = mul nsw i32 %5, 34, !dbg !2352
  %80 = add nsw i32 %79, 197, !dbg !2354
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %80, float noundef 0.000000e+00) #6, !dbg !2355
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2356
  br label %101, !dbg !2357

81:                                               ; preds = %24, %24, %24
  %82 = mul nsw i32 %5, 34, !dbg !2358
  %83 = add nsw i32 %82, 198, !dbg !2359
  %84 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %83, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2360
  br label %101, !dbg !2361

85:                                               ; preds = %24, %24, %24
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2362
  %86 = load i32, ptr addrspace(271) %4, align 4, !dbg !2363
  %87 = add nsw i32 %86, 1, !dbg !2365
  store i32 %87, ptr addrspace(271) %4, align 4, !dbg !2366
  %88 = icmp sgt i32 %86, 149, !dbg !2367
  br i1 %88, label %89, label %90, !dbg !2368

89:                                               ; preds = %85
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 169) #6, !dbg !2369
  br label %90, !dbg !2371

90:                                               ; preds = %89, %85
  %91 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 169) #6, !dbg !2372
  %92 = icmp eq i32 %91, 0, !dbg !2374
  br i1 %92, label %101, label %93, !dbg !2375

93:                                               ; preds = %90
  %94 = mul nsw i32 %5, 34, !dbg !2376
  %95 = add nsw i32 %94, 199, !dbg !2378
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %95, float noundef 0.000000e+00) #6, !dbg !2379
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2380
  br label %101, !dbg !2381

96:                                               ; preds = %24, %24, %24
  %97 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !2382
  %98 = icmp eq i32 %97, 0, !dbg !2384
  br i1 %98, label %101, label %99, !dbg !2385

99:                                               ; preds = %96
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2386
  store i32 1, ptr %100, align 4, !dbg !2388
  br label %101, !dbg !2389

101:                                              ; preds = %96, %99, %90, %93, %75, %78, %57, %61, %40, %43, %24, %81, %29
  %102 = phi i32 [ %27, %24 ], [ 1, %29 ], [ 1, %43 ], [ 1, %40 ], [ %27, %61 ], [ %27, %57 ], [ %27, %78 ], [ %27, %75 ], [ %27, %81 ], [ %27, %93 ], [ %27, %90 ], [ %27, %99 ], [ %27, %96 ], !dbg !2231
    #dbg_value(i32 %102, !2186, !DIExpression(), !2231)
  %103 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %5) #6, !dbg !2390
  %104 = and i32 %103, 4096, !dbg !2391
  %105 = icmp eq i32 %104, 0, !dbg !2392
  br i1 %105, label %106, label %111, !dbg !2393

106:                                              ; preds = %101
    #dbg_value(i32 %102, !2189, !DIExpression(), !2394)
  %107 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2395
  %108 = add nsw i32 %107, 14, !dbg !2396
    #dbg_value(i32 %108, !2193, !DIExpression(), !2394)
  %109 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2397
  %110 = add nsw i32 %109, 7, !dbg !2398
    #dbg_value(i32 %110, !2194, !DIExpression(), !2394)
    #dbg_value(ptr %0, !2195, !DIExpression(), !2394)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %110, i32 noundef %108, i32 noundef %102) #6, !dbg !2399
  br label %111, !dbg !2400

111:                                              ; preds = %106, %101
  %112 = icmp eq i32 %102, 0, !dbg !2401
  %113 = select i1 %112, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %113, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !2403
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !2403
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !2404
  tail call void @BtlSuper_SetFiringFlags(ptr noundef %0) #8, !dbg !2405
  %114 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !2406
  %115 = icmp eq i32 %114, 0, !dbg !2408
  br i1 %115, label %132, label %116, !dbg !2409

116:                                              ; preds = %111
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 158) #6, !dbg !2410
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 157) #6, !dbg !2412
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 156) #6, !dbg !2413
  %117 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 156) #6, !dbg !2414
  %118 = icmp eq i32 %117, 0, !dbg !2416
  br i1 %118, label %132, label %119, !dbg !2417

119:                                              ; preds = %116
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 20) #6, !dbg !2418
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 21) #6, !dbg !2420
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 28) #6, !dbg !2421
  br label %132, !dbg !2422

120:                                              ; preds = %2
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2423
  %122 = load i32, ptr %121, align 4, !dbg !2423
  %123 = icmp eq i32 %122, 0, !dbg !2427
  br i1 %123, label %132, label %124, !dbg !2428

124:                                              ; preds = %120
    #dbg_value(ptr %0, !1391, !DIExpression(), !2429)
    #dbg_value(i32 %5, !1392, !DIExpression(), !2429)
  %125 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %5) #6, !dbg !2432
  %126 = and i32 %125, 16384, !dbg !2433
  %127 = icmp eq i32 %126, 0, !dbg !2434
  br i1 %127, label %129, label %128, !dbg !2435

128:                                              ; preds = %124
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !2436
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !2437
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !2438
  br label %129, !dbg !2439

129:                                              ; preds = %124, %128
  %130 = phi i32 [ 217, %128 ], [ 11, %124 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %130) #6, !dbg !2440
  br label %132, !dbg !2441

131:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %5) #8, !dbg !2442
  br label %132, !dbg !2445

132:                                              ; preds = %129, %120, %116, %119, %111, %18, %2, %131
  ret void, !dbg !2446
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperChargeHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2447 {
    #dbg_value(ptr %0, !2449, !DIExpression(), !2473)
    #dbg_value(i32 %1, !2450, !DIExpression(), !2473)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2474
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2475
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2476
    #dbg_value(ptr addrspace(271) %5, !2451, !DIExpression(), !2473)
  %6 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !2477
    #dbg_value(i32 %6, !2452, !DIExpression(), !2473)
  switch i32 %1, label %159 [
    i32 0, label %7
    i32 1, label %22
    i32 2, label %135
    i32 3, label %158
  ], !dbg !2478

7:                                                ; preds = %2
  %8 = mul nsw i32 %6, 34, !dbg !2479
  %9 = add nsw i32 %8, 193, !dbg !2480
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %9, float noundef 0x3FC3333320000000) #6, !dbg !2481
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %6, i32 noundef 0) #8, !dbg !2482
    #dbg_value(ptr %0, !985, !DIExpression(), !2483)
    #dbg_value(i32 %6, !986, !DIExpression(), !2483)
    #dbg_value(i32 0, !987, !DIExpression(), !2483)
  %10 = icmp eq i32 %6, 4
  br i1 %10, label %18, label %11, !dbg !2485

11:                                               ; preds = %7
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !2486
    #dbg_value(ptr %0, !426, !DIExpression(), !2487)
    #dbg_value(i32 %6, !427, !DIExpression(), !2487)
    #dbg_value(i32 0, !428, !DIExpression(), !2487)
  %12 = add i32 %6, -2, !dbg !2489
  %13 = icmp ult i32 %12, 3, !dbg !2489
  %14 = add i32 %6, 60
  %15 = select i1 %13, i32 %14, i32 0, !dbg !2489
    #dbg_value(i32 %15, !428, !DIExpression(), !2487)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %15) #6, !dbg !2490
    #dbg_value(ptr %0, !436, !DIExpression(), !2491)
    #dbg_value(i32 %6, !437, !DIExpression(), !2491)
    #dbg_value(i32 0, !438, !DIExpression(), !2491)
    #dbg_value(i32 0, !439, !DIExpression(), !2491)
  %16 = add i32 %6, 222
  %17 = select i1 %13, i32 %16, i32 0, !dbg !2493
    #dbg_value(i32 %17, !439, !DIExpression(), !2491)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %17) #6, !dbg !2494
  br label %19, !dbg !2495

18:                                               ; preds = %7
    #dbg_value(ptr %0, !426, !DIExpression(), !2487)
    #dbg_value(i32 %6, !427, !DIExpression(), !2487)
    #dbg_value(i32 %15, !428, !DIExpression(), !2487)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !2490
    #dbg_value(ptr %0, !436, !DIExpression(), !2491)
    #dbg_value(i32 %6, !437, !DIExpression(), !2491)
    #dbg_value(i32 0, !438, !DIExpression(), !2491)
    #dbg_value(i32 0, !439, !DIExpression(), !2491)
  br label %19, !dbg !2496

19:                                               ; preds = %18, %11
  %20 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %6) #6, !dbg !2497
    #dbg_value(i32 %20, !2453, !DIExpression(), !2498)
    #dbg_value(ptr %0, !2457, !DIExpression(), !2498)
  %21 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %20, i32 noundef 1) #6, !dbg !2499
  br label %159, !dbg !2500

22:                                               ; preds = %2
  %23 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !2501
    #dbg_value(ptr addrspace(271) poison, !2458, !DIExpression(), !2502)
  %24 = tail call i32 @BtlSuper_GetChargeLimitFrames(ptr noundef %0, i32 noundef %6) #6, !dbg !2503
    #dbg_value(i32 %24, !2461, !DIExpression(), !2502)
    #dbg_value(i32 0, !2462, !DIExpression(), !2502)
  %25 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %6) #6, !dbg !2504
  %26 = lshr i32 %25, 11, !dbg !2506
  %27 = and i32 %26, 1, !dbg !2506
    #dbg_value(i32 %27, !2462, !DIExpression(), !2502)
  %28 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2507
  switch i32 %28, label %122 [
    i32 261, label %29
    i32 295, label %29
    i32 329, label %29
    i32 262, label %34
    i32 296, label %34
    i32 330, label %34
    i32 263, label %81
    i32 297, label %81
    i32 331, label %81
    i32 264, label %98
    i32 298, label %98
    i32 332, label %98
    i32 267, label %117
    i32 301, label %117
    i32 335, label %117
  ], !dbg !2508

29:                                               ; preds = %22, %22, %22
    #dbg_value(i32 1, !2462, !DIExpression(), !2502)
  %30 = mul nsw i32 %6, 34, !dbg !2509
  %31 = add nsw i32 %30, 194, !dbg !2510
  %32 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %31, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2511
    #dbg_value(ptr %0, !491, !DIExpression(), !2512)
    #dbg_value(i32 %6, !492, !DIExpression(), !2512)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2514
  store i32 %6, ptr %33, align 4, !dbg !2515
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 83) #6, !dbg !2516
  br label %122, !dbg !2517

34:                                               ; preds = %22, %22, %22
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2518
    #dbg_value(ptr %0, !744, !DIExpression(), !2519)
  tail call void @BtlAct_SetObjUnk(ptr noundef %0, float noundef 0x3FC9999980000000, float noundef 2.000000e+00) #6, !dbg !2521
    #dbg_value(ptr %0, !751, !DIExpression(), !2522)
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #6, !dbg !2524
    #dbg_value(i32 1, !2462, !DIExpression(), !2502)
    #dbg_value(ptr %0, !491, !DIExpression(), !2525)
    #dbg_value(i32 %6, !492, !DIExpression(), !2525)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2527
  store i32 %6, ptr %35, align 4, !dbg !2528
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 83) #6, !dbg !2529
  %36 = load i32, ptr addrspace(271) %5, align 4, !dbg !2530
  %37 = add nsw i32 %36, 1, !dbg !2532
  store i32 %37, ptr addrspace(271) %5, align 4, !dbg !2533
  %38 = icmp slt i32 %37, %24, !dbg !2534
  br i1 %38, label %42, label %39, !dbg !2535

39:                                               ; preds = %34
  %40 = load i32, ptr %3, align 4, !dbg !2536
  %41 = or i32 %40, 1, !dbg !2538
  store i32 %41, ptr %3, align 4, !dbg !2539
  br label %42, !dbg !2540

42:                                               ; preds = %39, %34
  %43 = sitofp i32 %37 to float, !dbg !2541
  %44 = fmul float %43, 2.000000e+00, !dbg !2542
  %45 = sitofp i32 %24 to float, !dbg !2543
  %46 = fdiv float %44, %45, !dbg !2544
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !2545
  store float %46, ptr %47, align 4, !dbg !2546
  %48 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 74) #6, !dbg !2547
  %49 = icmp eq i32 %48, 0, !dbg !2549
  %50 = load float, ptr %47, align 4, !dbg !2550
  br i1 %49, label %53, label %51, !dbg !2551

51:                                               ; preds = %42
  %52 = fmul float %50, 1.500000e+00, !dbg !2552
  store float %52, ptr %47, align 4, !dbg !2554
  br label %53, !dbg !2555

53:                                               ; preds = %42, %51
  %54 = phi float [ %52, %51 ], [ %50, %42 ], !dbg !2556
  %55 = fcmp ult float %54, 1.000000e+00, !dbg !2558
  br i1 %55, label %65, label %56, !dbg !2559

56:                                               ; preds = %53
  store float 1.000000e+00, ptr %47, align 4, !dbg !2560
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !2562
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 3656, !dbg !2563
  %58 = load i32, ptr %57, align 4, !dbg !2563
  %59 = icmp eq i32 %58, 0, !dbg !2565
  br i1 %59, label %60, label %62, !dbg !2566

60:                                               ; preds = %56
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !2567
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !2569
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !2570
  %61 = load i32, ptr %57, align 4, !dbg !2571
  br label %62, !dbg !2572

62:                                               ; preds = %60, %56
  %63 = phi i32 [ %61, %60 ], [ %58, %56 ], !dbg !2571
  %64 = add nsw i32 %63, 1, !dbg !2573
  store i32 %64, ptr %57, align 4, !dbg !2574
  br label %65, !dbg !2575

65:                                               ; preds = %62, %53
  %66 = load i32, ptr %0, align 4, !dbg !2576
  %67 = tail call i32 @Port_StoryBeamChargeGate(i32 noundef %66) #6, !dbg !2577
    #dbg_value(i32 %67, !2463, !DIExpression(), !2578)
  switch i32 %67, label %74 [
    i32 1, label %68
    i32 2, label %71
  ], !dbg !2579

68:                                               ; preds = %65
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !2581
  %69 = load i32, ptr %3, align 4, !dbg !2583
  %70 = and i32 %69, -2, !dbg !2584
  store i32 %70, ptr %3, align 4, !dbg !2585
  br label %122, !dbg !2586

71:                                               ; preds = %65
  %72 = load i32, ptr %3, align 4, !dbg !2588
  %73 = or i32 %72, 1, !dbg !2591
  store i32 %73, ptr %3, align 4, !dbg !2592
  store float 1.000000e+00, ptr %47, align 4, !dbg !2593
  br label %78, !dbg !2586

74:                                               ; preds = %65
  %75 = load i32, ptr %3, align 4, !dbg !2594
  %76 = and i32 %75, 1, !dbg !2595
  %77 = icmp eq i32 %76, 0, !dbg !2596
  br i1 %77, label %122, label %78, !dbg !2586

78:                                               ; preds = %71, %74
  %79 = mul nsw i32 %6, 34, !dbg !2597
  %80 = add nsw i32 %79, 195, !dbg !2599
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %80, float noundef 0.000000e+00) #6, !dbg !2600
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !2601
  br label %122, !dbg !2602

81:                                               ; preds = %22, %22, %22
  %82 = mul nsw i32 %6, 34, !dbg !2603
  %83 = add nsw i32 %82, 196, !dbg !2604
  %84 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %83, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2605
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %6, i32 noundef 0) #8, !dbg !2606
    #dbg_value(ptr %0, !758, !DIExpression(), !2607)
    #dbg_value(i32 %6, !759, !DIExpression(), !2607)
    #dbg_value(i32 0, !760, !DIExpression(), !2607)
    #dbg_value(i32 0, !761, !DIExpression(), !2607)
  %85 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %6) #6, !dbg !2609
  switch i32 %85, label %92 [
    i32 0, label %86
    i32 9, label %86
    i32 1, label %86
    i32 2, label %86
    i32 3, label %86
    i32 4, label %86
    i32 6, label %86
    i32 8, label %86
  ], !dbg !2610

86:                                               ; preds = %81, %81, %81, %81, %81, %81, %81, %81
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2611)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2611)
  %87 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2612
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 20, !dbg !2613
  %89 = load float, ptr %88, align 4, !dbg !2613
  %90 = fadd float %89, 0x400921FB40000000, !dbg !2614
  %91 = tail call float @BtlUtil_WrapAngle(float noundef %90) #6, !dbg !2615
    #dbg_value(float %91, !767, !DIExpression(), !2611)
    #dbg_value(ptr %0, !768, !DIExpression(), !2611)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %91, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2616
  br label %92, !dbg !2617

92:                                               ; preds = %81, %86
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 83) #6, !dbg !2618
  %93 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #6, !dbg !2619
  %94 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %23, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !2621
  %95 = sitofp i32 %94 to float, !dbg !2621
  %96 = fcmp olt float %93, %95, !dbg !2622
  br i1 %96, label %97, label %122, !dbg !2623

97:                                               ; preds = %92
    #dbg_value(i32 1, !2462, !DIExpression(), !2502)
  br label %122, !dbg !2624

98:                                               ; preds = %22, %22, %22
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2626
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %6, i32 noundef 1) #8, !dbg !2627
    #dbg_value(ptr %0, !758, !DIExpression(), !2628)
    #dbg_value(i32 %6, !759, !DIExpression(), !2628)
    #dbg_value(i32 1, !760, !DIExpression(), !2628)
    #dbg_value(i32 0, !761, !DIExpression(), !2628)
  %99 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %6) #6, !dbg !2630
  switch i32 %99, label %106 [
    i32 0, label %100
    i32 9, label %100
  ], !dbg !2631

100:                                              ; preds = %98, %98
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2632)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2632)
  %101 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2633
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 20, !dbg !2634
  %103 = load float, ptr %102, align 4, !dbg !2634
  %104 = fadd float %103, 0x400921FB40000000, !dbg !2635
  %105 = tail call float @BtlUtil_WrapAngle(float noundef %104) #6, !dbg !2636
    #dbg_value(float %105, !767, !DIExpression(), !2632)
    #dbg_value(ptr %0, !768, !DIExpression(), !2632)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %105, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2637
  br label %106, !dbg !2638

106:                                              ; preds = %98, %100
  %107 = load i32, ptr addrspace(271) %5, align 4, !dbg !2639
  %108 = add nsw i32 %107, 1, !dbg !2641
  store i32 %108, ptr addrspace(271) %5, align 4, !dbg !2642
  %109 = icmp sgt i32 %107, 149, !dbg !2643
  br i1 %109, label %110, label %111, !dbg !2644

110:                                              ; preds = %106
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !2645
  br label %111, !dbg !2647

111:                                              ; preds = %110, %106
  %112 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !2648
  %113 = icmp eq i32 %112, 0, !dbg !2650
  br i1 %113, label %122, label %114, !dbg !2651

114:                                              ; preds = %111
  %115 = mul nsw i32 %6, 34, !dbg !2652
  %116 = add nsw i32 %115, 199, !dbg !2654
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %116, float noundef 0.000000e+00) #6, !dbg !2655
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !2656
  br label %122, !dbg !2657

117:                                              ; preds = %22, %22, %22
  %118 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !2658
  %119 = icmp eq i32 %118, 0, !dbg !2660
  br i1 %119, label %122, label %120, !dbg !2661

120:                                              ; preds = %117
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2662
  store i32 1, ptr %121, align 4, !dbg !2664
  br label %122, !dbg !2665

122:                                              ; preds = %68, %117, %120, %111, %114, %92, %97, %74, %78, %22, %29
  %123 = phi i32 [ %27, %22 ], [ 1, %29 ], [ 1, %78 ], [ 1, %74 ], [ 1, %97 ], [ %27, %92 ], [ %27, %114 ], [ %27, %111 ], [ %27, %120 ], [ %27, %117 ], [ 1, %68 ], !dbg !2502
    #dbg_value(i32 %123, !2462, !DIExpression(), !2502)
  %124 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %6) #6, !dbg !2666
  %125 = and i32 %124, 4096, !dbg !2667
  %126 = icmp eq i32 %125, 0, !dbg !2668
  br i1 %126, label %127, label %132, !dbg !2669

127:                                              ; preds = %122
    #dbg_value(i32 %123, !2466, !DIExpression(), !2670)
  %128 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2671
  %129 = add nsw i32 %128, 14, !dbg !2672
    #dbg_value(i32 %129, !2470, !DIExpression(), !2670)
  %130 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2673
  %131 = add nsw i32 %130, 7, !dbg !2674
    #dbg_value(i32 %131, !2471, !DIExpression(), !2670)
    #dbg_value(ptr %0, !2472, !DIExpression(), !2670)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %131, i32 noundef %129, i32 noundef %123) #6, !dbg !2675
  br label %132, !dbg !2676

132:                                              ; preds = %127, %122
  %133 = icmp eq i32 %123, 0, !dbg !2677
  %134 = select i1 %133, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %134, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !2679
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !2679
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !2680
  tail call void @BtlSuper_SetFiringFlags(ptr noundef %0) #8, !dbg !2681
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 162) #6, !dbg !2682
  br label %159, !dbg !2683

135:                                              ; preds = %2
  %136 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2685
  switch i32 %136, label %147 [
    i32 330, label %137
    i32 296, label %137
    i32 262, label %137
  ], !dbg !2687

137:                                              ; preds = %135, %135, %135
  %138 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !2688
  %139 = icmp eq i32 %138, 0, !dbg !2691
  br i1 %139, label %147, label %140, !dbg !2692

140:                                              ; preds = %137
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 158) #6, !dbg !2693
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 157) #6, !dbg !2695
  %141 = load i32, ptr %3, align 4, !dbg !2696
  %142 = or i32 %141, 1, !dbg !2697
  store i32 %142, ptr %3, align 4, !dbg !2698
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !2699
  %144 = load float, ptr %143, align 4, !dbg !2699
  %145 = fcmp ult float %144, 1.000000e+00, !dbg !2701
  br i1 %145, label %147, label %146, !dbg !2702

146:                                              ; preds = %140
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !2703
  br label %147, !dbg !2705

147:                                              ; preds = %137, %146, %140, %135
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2706
  %149 = load i32, ptr %148, align 4, !dbg !2706
  %150 = icmp eq i32 %149, 0, !dbg !2708
  br i1 %150, label %159, label %151, !dbg !2709

151:                                              ; preds = %147
    #dbg_value(ptr %0, !1391, !DIExpression(), !2710)
    #dbg_value(i32 %6, !1392, !DIExpression(), !2710)
  %152 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %6) #6, !dbg !2713
  %153 = and i32 %152, 16384, !dbg !2714
  %154 = icmp eq i32 %153, 0, !dbg !2715
  br i1 %154, label %156, label %155, !dbg !2716

155:                                              ; preds = %151
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !2717
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !2718
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !2719
  br label %156, !dbg !2720

156:                                              ; preds = %151, %155
  %157 = phi i32 [ 217, %155 ], [ 11, %151 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %157) #6, !dbg !2721
  br label %159, !dbg !2722

158:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %6) #8, !dbg !2723
  br label %159, !dbg !2726

159:                                              ; preds = %156, %147, %132, %19, %2, %158
  ret void, !dbg !2727
}

; Function Attrs: noimplicitfloat
declare !dbg !2728 dso_local i32 @BtlSuper_GetChargeLimitFrames(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2729 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRepeatHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2730 {
    #dbg_value(ptr %0, !2732, !DIExpression(), !2764)
    #dbg_value(i32 %1, !2733, !DIExpression(), !2764)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2765
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2766
    #dbg_value(ptr addrspace(271) %4, !2734, !DIExpression(), !2764)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !2767
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2768
    #dbg_value(ptr addrspace(271) %6, !2735, !DIExpression(), !2764)
  %7 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !2769
    #dbg_value(i32 %7, !2736, !DIExpression(), !2764)
  switch i32 %1, label %178 [
    i32 0, label %8
    i32 1, label %26
    i32 2, label %122
    i32 3, label %177
  ], !dbg !2770

8:                                                ; preds = %2
  %9 = mul nsw i32 %7, 34, !dbg !2771
  %10 = add nsw i32 %9, 193, !dbg !2772
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %10, float noundef 0.000000e+00) #6, !dbg !2773
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %7, i32 noundef 0) #8, !dbg !2774
    #dbg_value(ptr %0, !985, !DIExpression(), !2775)
    #dbg_value(i32 %7, !986, !DIExpression(), !2775)
    #dbg_value(i32 0, !987, !DIExpression(), !2775)
  %11 = icmp eq i32 %7, 4
  br i1 %11, label %19, label %12, !dbg !2777

12:                                               ; preds = %8
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !2778
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !2779
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !2780
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !2781
    #dbg_value(ptr %0, !426, !DIExpression(), !2782)
    #dbg_value(i32 %7, !427, !DIExpression(), !2782)
    #dbg_value(i32 0, !428, !DIExpression(), !2782)
  %13 = add i32 %7, -2, !dbg !2784
  %14 = icmp ult i32 %13, 3, !dbg !2784
  %15 = add i32 %7, 60
  %16 = select i1 %14, i32 %15, i32 0, !dbg !2784
    #dbg_value(i32 %16, !428, !DIExpression(), !2782)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %16) #6, !dbg !2785
    #dbg_value(ptr %0, !436, !DIExpression(), !2786)
    #dbg_value(i32 %7, !437, !DIExpression(), !2786)
    #dbg_value(i32 0, !438, !DIExpression(), !2786)
    #dbg_value(i32 0, !439, !DIExpression(), !2786)
  %17 = add i32 %7, 222
  %18 = select i1 %14, i32 %17, i32 0, !dbg !2788
    #dbg_value(i32 %18, !439, !DIExpression(), !2786)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %18) #6, !dbg !2789
  br label %20, !dbg !2790

19:                                               ; preds = %8
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !2779
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !2780
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !2781
    #dbg_value(ptr %0, !426, !DIExpression(), !2782)
    #dbg_value(i32 %7, !427, !DIExpression(), !2782)
    #dbg_value(i32 0, !428, !DIExpression(), !2782)
    #dbg_value(i32 %16, !428, !DIExpression(), !2782)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !2785
    #dbg_value(ptr %0, !436, !DIExpression(), !2786)
    #dbg_value(i32 %7, !437, !DIExpression(), !2786)
    #dbg_value(i32 0, !438, !DIExpression(), !2786)
    #dbg_value(i32 0, !439, !DIExpression(), !2786)
  br label %20, !dbg !2791

20:                                               ; preds = %19, %12
    #dbg_value(ptr %0, !414, !DIExpression(), !2792)
    #dbg_value(i32 %7, !415, !DIExpression(), !2792)
    #dbg_value(i32 0, !416, !DIExpression(), !2792)
  %21 = icmp eq i32 %7, 3, !dbg !2794
  %22 = zext i1 %21 to i32, !dbg !2794
  %23 = select i1 %11, i32 2, i32 %22, !dbg !2794
    #dbg_value(i32 %23, !416, !DIExpression(), !2792)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %23) #6, !dbg !2795
  %24 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %7) #6, !dbg !2796
    #dbg_value(i32 %24, !2737, !DIExpression(), !2797)
    #dbg_value(ptr %0, !2741, !DIExpression(), !2797)
  %25 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %24, i32 noundef 1) #6, !dbg !2798
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !2799
  br label %178, !dbg !2800

26:                                               ; preds = %2
  %27 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !2801
    #dbg_value(ptr addrspace(271) poison, !2742, !DIExpression(), !2802)
    #dbg_value(i32 0, !2745, !DIExpression(), !2802)
  %28 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %7) #6, !dbg !2803
  %29 = lshr i32 %28, 11, !dbg !2805
  %30 = and i32 %29, 1, !dbg !2805
    #dbg_value(i32 %30, !2745, !DIExpression(), !2802)
  %31 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2806
  switch i32 %31, label %109 [
    i32 261, label %32
    i32 295, label %32
    i32 329, label %32
    i32 262, label %43
    i32 296, label %43
    i32 330, label %43
    i32 263, label %67
    i32 297, label %67
    i32 331, label %67
    i32 264, label %96
    i32 298, label %96
    i32 332, label %96
    i32 267, label %104
    i32 301, label %104
    i32 335, label %104
  ], !dbg !2807

32:                                               ; preds = %26, %26, %26
  %33 = mul nsw i32 %7, 34, !dbg !2808
  %34 = add nsw i32 %33, 194, !dbg !2809
  %35 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %34, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2810
    #dbg_value(ptr %0, !451, !DIExpression(), !2811)
    #dbg_value(i32 0, !452, !DIExpression(), !2811)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !2813
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !2814
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !2815
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !2816
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !2817
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !2817
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !2817
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !2818
    #dbg_value(ptr %0, !491, !DIExpression(), !2819)
    #dbg_value(i32 %7, !492, !DIExpression(), !2819)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2821
  store i32 %7, ptr %36, align 4, !dbg !2822
  %37 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !2823
  %38 = icmp eq i32 %37, 0, !dbg !2825
  br i1 %38, label %109, label %39, !dbg !2826

39:                                               ; preds = %32
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 158) #6, !dbg !2827
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 157) #6, !dbg !2829
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !2830
  %40 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !2831
  %41 = icmp eq i32 %40, 0, !dbg !2833
  br i1 %41, label %109, label %42, !dbg !2834

42:                                               ; preds = %39
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !2835
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !2837
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !2838
  br label %109, !dbg !2839

43:                                               ; preds = %26, %26, %26
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2840
    #dbg_value(ptr %0, !451, !DIExpression(), !2841)
    #dbg_value(i32 0, !452, !DIExpression(), !2841)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !2843
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !2844
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !2845
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !2846
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !2847
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !2847
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !2847
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !2848
    #dbg_value(ptr %0, !744, !DIExpression(), !2849)
  tail call void @BtlAct_SetObjUnk(ptr noundef %0, float noundef 0x3FC9999980000000, float noundef 2.000000e+00) #6, !dbg !2851
    #dbg_value(ptr %0, !751, !DIExpression(), !2852)
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #6, !dbg !2854
    #dbg_value(ptr %0, !491, !DIExpression(), !2855)
    #dbg_value(i32 %7, !492, !DIExpression(), !2855)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !2857
  store i32 %7, ptr %44, align 4, !dbg !2858
  %45 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !2859
  %46 = icmp eq i32 %45, 0, !dbg !2861
  br i1 %46, label %51, label %47, !dbg !2862

47:                                               ; preds = %43
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 158) #6, !dbg !2863
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 157) #6, !dbg !2865
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !2866
  %48 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !2867
  %49 = icmp eq i32 %48, 0, !dbg !2869
  br i1 %49, label %51, label %50, !dbg !2870

50:                                               ; preds = %47
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !2871
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !2873
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !2874
  br label %51, !dbg !2875

51:                                               ; preds = %47, %50, %43
    #dbg_value(i32 1, !2745, !DIExpression(), !2802)
  %52 = load i32, ptr addrspace(271) %4, align 4, !dbg !2876
  %53 = add nsw i32 %52, 1, !dbg !2878
  store i32 %53, ptr addrspace(271) %4, align 4, !dbg !2879
  %54 = icmp sgt i32 %52, 149, !dbg !2880
  br i1 %54, label %55, label %56, !dbg !2881

55:                                               ; preds = %51
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !2882
  br label %56, !dbg !2884

56:                                               ; preds = %55, %51
  %57 = load i32, ptr %0, align 4, !dbg !2885
  %58 = tail call i32 @Port_StoryBeamChargeGate(i32 noundef %57) #6, !dbg !2886
    #dbg_value(i32 %58, !2746, !DIExpression(), !2887)
  switch i32 %58, label %61 [
    i32 1, label %59
    i32 2, label %60
  ], !dbg !2888

59:                                               ; preds = %56
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2890
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !2892
  br label %61, !dbg !2893

60:                                               ; preds = %56
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !2894
  br label %61, !dbg !2894

61:                                               ; preds = %56, %60, %59
  %62 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 167) #6, !dbg !2896
  %63 = icmp eq i32 %62, 0, !dbg !2898
  br i1 %63, label %109, label %64, !dbg !2899

64:                                               ; preds = %61
  %65 = mul nsw i32 %7, 34, !dbg !2900
  %66 = add nsw i32 %65, 195, !dbg !2902
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %66, float noundef 0.000000e+00) #6, !dbg !2903
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2904
  br label %109, !dbg !2905

67:                                               ; preds = %26, %26, %26
  %68 = mul nsw i32 %7, 34, !dbg !2906
  %69 = add nsw i32 %68, 196, !dbg !2907
  %70 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %69, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !2908
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %7, i32 noundef 0) #8, !dbg !2909
    #dbg_value(ptr %0, !758, !DIExpression(), !2910)
    #dbg_value(i32 %7, !759, !DIExpression(), !2910)
    #dbg_value(i32 0, !760, !DIExpression(), !2910)
    #dbg_value(i32 0, !761, !DIExpression(), !2910)
  %71 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %7) #6, !dbg !2912
  switch i32 %71, label %78 [
    i32 0, label %72
    i32 9, label %72
    i32 1, label %72
    i32 2, label %72
    i32 3, label %72
    i32 4, label %72
    i32 6, label %72
    i32 8, label %72
  ], !dbg !2913

72:                                               ; preds = %67, %67, %67, %67, %67, %67, %67, %67
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2914)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2914)
  %73 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2915
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 20, !dbg !2916
  %75 = load float, ptr %74, align 4, !dbg !2916
  %76 = fadd float %75, 0x400921FB40000000, !dbg !2917
  %77 = tail call float @BtlUtil_WrapAngle(float noundef %76) #6, !dbg !2918
    #dbg_value(float %77, !767, !DIExpression(), !2914)
    #dbg_value(ptr %0, !768, !DIExpression(), !2914)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %77, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2919
  br label %78, !dbg !2920

78:                                               ; preds = %67, %72
  %79 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #6, !dbg !2921
  %80 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %27, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !2923
  %81 = sitofp i32 %80 to float, !dbg !2923
  %82 = fcmp olt float %79, %81, !dbg !2924
  br i1 %82, label %83, label %84, !dbg !2925

83:                                               ; preds = %78
    #dbg_value(i32 1, !2745, !DIExpression(), !2802)
  tail call void @BtlSuper_RequestHitStop(ptr noundef %0, i32 noundef 1) #8, !dbg !2926
  br label %84, !dbg !2928

84:                                               ; preds = %83, %78
  %85 = phi i32 [ 1, %83 ], [ %30, %78 ], !dbg !2802
    #dbg_value(i32 %85, !2745, !DIExpression(), !2802)
  %86 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !2929
  %87 = icmp eq i32 %86, 0, !dbg !2930
  br i1 %87, label %109, label %88, !dbg !2931

88:                                               ; preds = %84
  %89 = tail call i32 @BtlSuper_GetRecoilDamage(ptr noundef %0, i32 noundef %7) #6, !dbg !2932
    #dbg_value(i32 %89, !2749, !DIExpression(), !2933)
    #dbg_value(ptr %0, !2753, !DIExpression(), !2933)
  %90 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef %89, i32 noundef 1067) #6, !dbg !2934
  %91 = load i32, ptr addrspace(271) %6, align 4, !dbg !2935
  %92 = add nsw i32 %91, 1, !dbg !2936
  store i32 %92, ptr addrspace(271) %6, align 4, !dbg !2937
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2938
  tail call void @ChrCam_EndCut(ptr noundef %0) #6, !dbg !2939
  %93 = load i32, ptr addrspace(271) %6, align 4, !dbg !2940
  %94 = icmp eq i32 %93, 1, !dbg !2942
  br i1 %94, label %95, label %109, !dbg !2943

95:                                               ; preds = %88
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 158) #6, !dbg !2944
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 157) #6, !dbg !2946
  br label %109, !dbg !2947

96:                                               ; preds = %26, %26, %26
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !2948
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %7, i32 noundef 1) #8, !dbg !2949
    #dbg_value(ptr %0, !758, !DIExpression(), !2950)
    #dbg_value(i32 %7, !759, !DIExpression(), !2950)
    #dbg_value(i32 1, !760, !DIExpression(), !2950)
    #dbg_value(i32 0, !761, !DIExpression(), !2950)
  %97 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %7) #6, !dbg !2952
  switch i32 %97, label %109 [
    i32 0, label %98
    i32 9, label %98
  ], !dbg !2953

98:                                               ; preds = %96, %96
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !2954)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !2954)
  %99 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !2955
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 20, !dbg !2956
  %101 = load float, ptr %100, align 4, !dbg !2956
  %102 = fadd float %101, 0x400921FB40000000, !dbg !2957
  %103 = tail call float @BtlUtil_WrapAngle(float noundef %102) #6, !dbg !2958
    #dbg_value(float %103, !767, !DIExpression(), !2954)
    #dbg_value(ptr %0, !768, !DIExpression(), !2954)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %103, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !2959
  br label %109, !dbg !2960

104:                                              ; preds = %26, %26, %26
  %105 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !2961
  %106 = icmp eq i32 %105, 0, !dbg !2963
  br i1 %106, label %109, label %107, !dbg !2964

107:                                              ; preds = %104
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2965
  store i32 1, ptr %108, align 4, !dbg !2967
  br label %109, !dbg !2968

109:                                              ; preds = %98, %96, %32, %42, %39, %104, %107, %84, %95, %88, %61, %64, %26
  %110 = phi i32 [ %30, %26 ], [ %30, %104 ], [ 1, %64 ], [ 1, %61 ], [ %85, %95 ], [ %85, %88 ], [ %85, %84 ], [ 1, %32 ], [ %30, %107 ], [ 1, %39 ], [ 1, %42 ], [ %30, %98 ], [ %30, %96 ], !dbg !2802
    #dbg_value(i32 %110, !2745, !DIExpression(), !2802)
  %111 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %7) #6, !dbg !2969
  %112 = and i32 %111, 4096, !dbg !2970
  %113 = icmp eq i32 %112, 0, !dbg !2971
  br i1 %113, label %114, label %119, !dbg !2972

114:                                              ; preds = %109
    #dbg_value(i32 %110, !2754, !DIExpression(), !2973)
  %115 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2974
  %116 = add nsw i32 %115, 14, !dbg !2975
    #dbg_value(i32 %116, !2758, !DIExpression(), !2973)
  %117 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2976
  %118 = add nsw i32 %117, 7, !dbg !2977
    #dbg_value(i32 %118, !2759, !DIExpression(), !2973)
    #dbg_value(ptr %0, !2760, !DIExpression(), !2973)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %118, i32 noundef %116, i32 noundef %110) #6, !dbg !2978
  br label %119, !dbg !2979

119:                                              ; preds = %114, %109
  %120 = icmp eq i32 %110, 0, !dbg !2980
  %121 = select i1 %120, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %121, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !2982
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !2982
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !2983
  tail call void @BtlSuper_SetFiringFlags(ptr noundef %0) #8, !dbg !2984
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 163) #6, !dbg !2985
  br label %178, !dbg !2986

122:                                              ; preds = %2
  %123 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !2987
  switch i32 %123, label %166 [
    i32 332, label %134
    i32 298, label %134
    i32 264, label %134
    i32 331, label %124
    i32 297, label %124
    i32 263, label %124
  ], !dbg !2988

124:                                              ; preds = %122, %122, %122
    #dbg_value(ptr %0, !2989, !DIExpression(), !2997)
    #dbg_value(i32 %7, !2995, !DIExpression(), !2997)
    #dbg_value(ptr %5, !2996, !DIExpression(), !2997)
  %125 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #6, !dbg !3001
  %126 = load i32, ptr %125, align 4, !dbg !3003
  %127 = icmp eq i32 %126, 1, !dbg !3004
  br i1 %127, label %166, label %128, !dbg !3005

128:                                              ; preds = %124
  %129 = load i32, ptr %5, align 4, !dbg !3006
  %130 = tail call i32 @BtlSuper_GetShots(ptr noundef %0, i32 noundef %7) #6, !dbg !3008
  %131 = icmp slt i32 %129, %130, !dbg !3009
  br i1 %131, label %132, label %166, !dbg !3010

132:                                              ; preds = %128
    #dbg_value(ptr %0, !491, !DIExpression(), !3011)
    #dbg_value(i32 %7, !492, !DIExpression(), !3011)
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3014
  store i32 %7, ptr %133, align 4, !dbg !3015
  br label %166, !dbg !3016

134:                                              ; preds = %122, %122, %122
  %135 = load i32, ptr addrspace(271) %4, align 4, !dbg !3017
  %136 = add nsw i32 %135, 1, !dbg !3018
  store i32 %136, ptr addrspace(271) %4, align 4, !dbg !3019
  %137 = tail call float @BtlSuper_GetShotTime(ptr noundef %0, i32 noundef %7) #6, !dbg !3020
  %138 = fmul float %137, 3.000000e+01, !dbg !3022
  %139 = fptosi float %138 to i32, !dbg !3023
  %140 = add nsw i32 %139, -1, !dbg !3024
  %141 = icmp slt i32 %136, %140, !dbg !3025
  br i1 %141, label %142, label %150, !dbg !3026

142:                                              ; preds = %134
  %143 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #6, !dbg !3027
  %144 = load i32, ptr %143, align 4, !dbg !3029
  %145 = icmp eq i32 %144, 1, !dbg !3030
  br i1 %145, label %150, label %146, !dbg !3031

146:                                              ; preds = %142
  %147 = load i32, ptr addrspace(271) %6, align 4, !dbg !3032
  %148 = tail call i32 @BtlSuper_GetShots(ptr noundef %0, i32 noundef %7) #6, !dbg !3034
  %149 = icmp slt i32 %147, %148, !dbg !3035
    #dbg_value(i32 poison, !2761, !DIExpression(), !3036)
  br i1 %149, label %156, label %150, !dbg !3037

150:                                              ; preds = %142, %134, %146
  %151 = tail call i32 @BtlMove_CountOwnBeams(ptr noundef %0) #6, !dbg !3039
  %152 = icmp slt i32 %151, 1, !dbg !3042
  br i1 %152, label %153, label %166, !dbg !3043

153:                                              ; preds = %150
  %154 = mul nsw i32 %7, 34, !dbg !3044
  %155 = add nsw i32 %154, 199, !dbg !3046
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %155, float noundef 0.000000e+00) #6, !dbg !3047
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !3048
  br label %166, !dbg !3049

156:                                              ; preds = %146
    #dbg_value(ptr %0, !491, !DIExpression(), !3050)
    #dbg_value(i32 %7, !492, !DIExpression(), !3050)
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3053
  store i32 %7, ptr %157, align 4, !dbg !3054
  %158 = load i32, ptr addrspace(271) %4, align 4, !dbg !3055
  %159 = icmp sgt i32 %158, 15, !dbg !3057
  br i1 %159, label %160, label %166, !dbg !3058

160:                                              ; preds = %156
  %161 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 111, i32 noundef 1) #6, !dbg !3059
  %162 = icmp eq i32 %161, 0, !dbg !3062
  br i1 %162, label %166, label %163, !dbg !3063

163:                                              ; preds = %160
  %164 = mul nsw i32 %7, 34, !dbg !3064
  %165 = add nsw i32 %164, 195, !dbg !3066
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %165, float noundef 0.000000e+00) #6, !dbg !3067
  br label %166, !dbg !3068

166:                                              ; preds = %124, %153, %150, %160, %163, %156, %128, %132, %122
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3069
  %168 = load i32, ptr %167, align 4, !dbg !3069
  %169 = icmp eq i32 %168, 0, !dbg !3071
  br i1 %169, label %178, label %170, !dbg !3072

170:                                              ; preds = %166
    #dbg_value(ptr %0, !1391, !DIExpression(), !3073)
    #dbg_value(i32 %7, !1392, !DIExpression(), !3073)
  %171 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %7) #6, !dbg !3076
  %172 = and i32 %171, 16384, !dbg !3077
  %173 = icmp eq i32 %172, 0, !dbg !3078
  br i1 %173, label %175, label %174, !dbg !3079

174:                                              ; preds = %170
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !3080
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !3081
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !3082
  br label %175, !dbg !3083

175:                                              ; preds = %170, %174
  %176 = phi i32 [ 217, %174 ], [ 11, %170 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %176) #6, !dbg !3084
  br label %178, !dbg !3085

177:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %7) #8, !dbg !3086
  br label %178, !dbg !3089

178:                                              ; preds = %175, %166, %119, %20, %2, %177
  ret void, !dbg !3090
}

; Function Attrs: noimplicitfloat
declare !dbg !3091 dso_local i32 @BtlSuper_GetRecoilDamage(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3092 dso_local float @BtlSuper_GetShotTime(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3095 dso_local i32 @BtlSuper_GetShots(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3096 dso_local i32 @BtlMove_CountOwnBeams(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperQuickBeamHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3097 {
    #dbg_value(ptr %0, !3099, !DIExpression(), !3114)
    #dbg_value(i32 %1, !3100, !DIExpression(), !3114)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3115
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3116
    #dbg_value(ptr addrspace(271) %4, !3101, !DIExpression(), !3114)
  %5 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !3117
    #dbg_value(i32 %5, !3102, !DIExpression(), !3114)
  switch i32 %1, label %93 [
    i32 0, label %6
    i32 1, label %16
    i32 2, label %81
    i32 3, label %92
  ], !dbg !3118

6:                                                ; preds = %2
  %7 = mul nsw i32 %5, 34, !dbg !3120
  %8 = add nsw i32 %7, 193, !dbg !3122
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %8, float noundef 0.000000e+00) #6, !dbg !3123
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %5, i32 noundef 1) #8, !dbg !3124
    #dbg_value(ptr %0, !426, !DIExpression(), !3125)
    #dbg_value(i32 %5, !427, !DIExpression(), !3125)
    #dbg_value(i32 0, !428, !DIExpression(), !3125)
  %9 = add i32 %5, -2, !dbg !3127
  %10 = icmp ult i32 %9, 3, !dbg !3127
  %11 = add i32 %5, 60
  %12 = select i1 %10, i32 %11, i32 0, !dbg !3127
    #dbg_value(i32 %12, !428, !DIExpression(), !3125)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %12) #6, !dbg !3128
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !3129
  %13 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #6, !dbg !3130
  %14 = icmp eq i32 %13, 46, !dbg !3132
  br i1 %14, label %15, label %93, !dbg !3133

15:                                               ; preds = %6
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !3134
  br label %93, !dbg !3136

16:                                               ; preds = %2
  %17 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #6, !dbg !3137
    #dbg_value(ptr addrspace(271) poison, !3103, !DIExpression(), !3138)
    #dbg_value(i32 0, !3106, !DIExpression(), !3138)
  %18 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %5) #6, !dbg !3139
  %19 = lshr i32 %18, 11, !dbg !3141
  %20 = and i32 %19, 1, !dbg !3141
    #dbg_value(i32 %20, !3106, !DIExpression(), !3138)
  %21 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3142
  switch i32 %21, label %68 [
    i32 261, label %22
    i32 295, label %22
    i32 329, label %22
    i32 263, label %27
    i32 297, label %27
    i32 331, label %27
    i32 264, label %44
    i32 298, label %44
    i32 332, label %44
    i32 267, label %63
    i32 301, label %63
    i32 335, label %63
  ], !dbg !3143

22:                                               ; preds = %16, %16, %16
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !3144
    #dbg_value(i32 1, !3106, !DIExpression(), !3138)
  %23 = mul nsw i32 %5, 34, !dbg !3146
  %24 = add nsw i32 %23, 195, !dbg !3147
  %25 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %24, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3148
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !3149
  store float 0.000000e+00, ptr %26, align 4, !dbg !3150
  br label %68, !dbg !3151

27:                                               ; preds = %16, %16, %16
  tail call void @BtlSuper_FitAnimToEvent(ptr noundef %0, float noundef 0x3FB9999980000000) #8, !dbg !3152
  %28 = mul nsw i32 %5, 34, !dbg !3153
  %29 = add nsw i32 %28, 196, !dbg !3154
  %30 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %29, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3155
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %5, i32 noundef 0) #8, !dbg !3156
    #dbg_value(ptr %0, !758, !DIExpression(), !3157)
    #dbg_value(i32 %5, !759, !DIExpression(), !3157)
    #dbg_value(i32 0, !760, !DIExpression(), !3157)
    #dbg_value(i32 0, !761, !DIExpression(), !3157)
  %31 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %5) #6, !dbg !3159
  switch i32 %31, label %38 [
    i32 0, label %32
    i32 9, label %32
    i32 1, label %32
    i32 2, label %32
    i32 3, label %32
    i32 4, label %32
    i32 6, label %32
    i32 8, label %32
  ], !dbg !3160

32:                                               ; preds = %27, %27, %27, %27, %27, %27, %27, %27
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !3161)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !3161)
  %33 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !3162
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 20, !dbg !3163
  %35 = load float, ptr %34, align 4, !dbg !3163
  %36 = fadd float %35, 0x400921FB40000000, !dbg !3164
  %37 = tail call float @BtlUtil_WrapAngle(float noundef %36) #6, !dbg !3165
    #dbg_value(float %37, !767, !DIExpression(), !3161)
    #dbg_value(ptr %0, !768, !DIExpression(), !3161)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %37, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !3166
  br label %38, !dbg !3167

38:                                               ; preds = %27, %32
  %39 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #6, !dbg !3168
  %40 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %17, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #6, !dbg !3170
  %41 = sitofp i32 %40 to float, !dbg !3170
  %42 = fcmp olt float %39, %41, !dbg !3171
  br i1 %42, label %43, label %68, !dbg !3172

43:                                               ; preds = %38
    #dbg_value(i32 1, !3106, !DIExpression(), !3138)
  br label %68, !dbg !3173

44:                                               ; preds = %16, %16, %16
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !3175
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %5, i32 noundef 1) #8, !dbg !3176
    #dbg_value(ptr %0, !758, !DIExpression(), !3177)
    #dbg_value(i32 %5, !759, !DIExpression(), !3177)
    #dbg_value(i32 1, !760, !DIExpression(), !3177)
    #dbg_value(i32 0, !761, !DIExpression(), !3177)
  %45 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %5) #6, !dbg !3179
  switch i32 %45, label %52 [
    i32 0, label %46
    i32 9, label %46
  ], !dbg !3180

46:                                               ; preds = %44, %44
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !3181)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !3181)
  %47 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !3182
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 20, !dbg !3183
  %49 = load float, ptr %48, align 4, !dbg !3183
  %50 = fadd float %49, 0x400921FB40000000, !dbg !3184
  %51 = tail call float @BtlUtil_WrapAngle(float noundef %50) #6, !dbg !3185
    #dbg_value(float %51, !767, !DIExpression(), !3181)
    #dbg_value(ptr %0, !768, !DIExpression(), !3181)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %51, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !3186
  br label %52, !dbg !3187

52:                                               ; preds = %44, %46
  %53 = load i32, ptr addrspace(271) %4, align 4, !dbg !3188
  %54 = add nsw i32 %53, 1, !dbg !3190
  store i32 %54, ptr addrspace(271) %4, align 4, !dbg !3191
  %55 = icmp sgt i32 %53, 149, !dbg !3192
  br i1 %55, label %56, label %57, !dbg !3193

56:                                               ; preds = %52
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !3194
  br label %57, !dbg !3196

57:                                               ; preds = %56, %52
  %58 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !3197
  %59 = icmp eq i32 %58, 0, !dbg !3199
  br i1 %59, label %68, label %60, !dbg !3200

60:                                               ; preds = %57
  %61 = mul nsw i32 %5, 34, !dbg !3201
  %62 = add nsw i32 %61, 199, !dbg !3203
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %62, float noundef 0.000000e+00) #6, !dbg !3204
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !3205
  br label %68, !dbg !3206

63:                                               ; preds = %16, %16, %16
  %64 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !3207
  %65 = icmp eq i32 %64, 0, !dbg !3209
  br i1 %65, label %68, label %66, !dbg !3210

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3211
  store i32 1, ptr %67, align 4, !dbg !3213
  br label %68, !dbg !3214

68:                                               ; preds = %63, %66, %57, %60, %38, %43, %16, %22
  %69 = phi i32 [ %20, %16 ], [ 1, %22 ], [ 1, %43 ], [ %20, %38 ], [ %20, %60 ], [ %20, %57 ], [ %20, %66 ], [ %20, %63 ], !dbg !3138
    #dbg_value(i32 %69, !3106, !DIExpression(), !3138)
  %70 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %5) #6, !dbg !3215
  %71 = and i32 %70, 4096, !dbg !3216
  %72 = icmp eq i32 %71, 0, !dbg !3217
  br i1 %72, label %73, label %78, !dbg !3218

73:                                               ; preds = %68
    #dbg_value(i32 %69, !3107, !DIExpression(), !3219)
  %74 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3220
  %75 = add nsw i32 %74, 14, !dbg !3221
    #dbg_value(i32 %75, !3111, !DIExpression(), !3219)
  %76 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3222
  %77 = add nsw i32 %76, 7, !dbg !3223
    #dbg_value(i32 %77, !3112, !DIExpression(), !3219)
    #dbg_value(ptr %0, !3113, !DIExpression(), !3219)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %77, i32 noundef %75, i32 noundef %69) #6, !dbg !3224
  br label %78, !dbg !3225

78:                                               ; preds = %73, %68
  %79 = icmp eq i32 %69, 0, !dbg !3226
  %80 = select i1 %79, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %80, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !3228
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !3228
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !3229
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #6, !dbg !3230
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 164) #6, !dbg !3231
  br label %93, !dbg !3232

81:                                               ; preds = %2
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3234
  %83 = load i32, ptr %82, align 4, !dbg !3234
  %84 = icmp eq i32 %83, 0, !dbg !3237
  br i1 %84, label %93, label %85, !dbg !3238

85:                                               ; preds = %81
    #dbg_value(ptr %0, !1391, !DIExpression(), !3239)
    #dbg_value(i32 %5, !1392, !DIExpression(), !3239)
  %86 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %5) #6, !dbg !3242
  %87 = and i32 %86, 16384, !dbg !3243
  %88 = icmp eq i32 %87, 0, !dbg !3244
  br i1 %88, label %90, label %89, !dbg !3245

89:                                               ; preds = %85
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !3246
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !3247
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !3248
  br label %90, !dbg !3249

90:                                               ; preds = %85, %89
  %91 = phi i32 [ 217, %89 ], [ 11, %85 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %91) #6, !dbg !3250
  br label %93, !dbg !3251

92:                                               ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %5) #8, !dbg !3252
  br label %93, !dbg !3255

93:                                               ; preds = %90, %81, %78, %15, %6, %2, %92
  ret void, !dbg !3256
}

; Function Attrs: noimplicitfloat
declare !dbg !3257 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperQuickLongBeamHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3258 {
    #dbg_value(ptr %0, !3260, !DIExpression(), !3274)
    #dbg_value(i32 %1, !3261, !DIExpression(), !3274)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3275
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3276
    #dbg_value(ptr addrspace(271) %4, !3262, !DIExpression(), !3274)
  %5 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !3277
    #dbg_value(i32 %5, !3263, !DIExpression(), !3274)
  switch i32 %1, label %86 [
    i32 0, label %6
    i32 1, label %16
    i32 2, label %74
    i32 3, label %85
  ], !dbg !3278

6:                                                ; preds = %2
  %7 = mul nsw i32 %5, 34, !dbg !3280
  %8 = add nsw i32 %7, 193, !dbg !3282
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %8, float noundef 0.000000e+00) #6, !dbg !3283
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %5, i32 noundef 0) #8, !dbg !3284
    #dbg_value(ptr %0, !426, !DIExpression(), !3285)
    #dbg_value(i32 %5, !427, !DIExpression(), !3285)
    #dbg_value(i32 0, !428, !DIExpression(), !3285)
  %9 = add i32 %5, -2, !dbg !3287
  %10 = icmp ult i32 %9, 3, !dbg !3287
  %11 = add i32 %5, 60
  %12 = select i1 %10, i32 %11, i32 0, !dbg !3287
    #dbg_value(i32 %12, !428, !DIExpression(), !3285)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %12) #6, !dbg !3288
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !3289
  %13 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #6, !dbg !3290
  %14 = icmp eq i32 %13, 46, !dbg !3292
  br i1 %14, label %15, label %86, !dbg !3293

15:                                               ; preds = %6
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !3294
  br label %86, !dbg !3296

16:                                               ; preds = %2
    #dbg_value(i32 0, !3264, !DIExpression(), !3297)
  %17 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %5) #6, !dbg !3298
  %18 = lshr i32 %17, 11, !dbg !3300
  %19 = and i32 %18, 1, !dbg !3300
    #dbg_value(i32 %19, !3264, !DIExpression(), !3297)
  %20 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3301
  switch i32 %20, label %61 [
    i32 261, label %21
    i32 295, label %21
    i32 329, label %21
    i32 263, label %26
    i32 297, label %26
    i32 331, label %26
    i32 265, label %41
    i32 299, label %41
    i32 333, label %41
    i32 266, label %45
    i32 300, label %45
    i32 334, label %45
    i32 267, label %56
    i32 301, label %56
    i32 335, label %56
  ], !dbg !3302

21:                                               ; preds = %16, %16, %16
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !3303
    #dbg_value(i32 1, !3264, !DIExpression(), !3297)
  %22 = mul nsw i32 %5, 34, !dbg !3305
  %23 = add nsw i32 %22, 195, !dbg !3306
  %24 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %23, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3307
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !3308
  store float 0.000000e+00, ptr %25, align 4, !dbg !3309
  br label %61, !dbg !3310

26:                                               ; preds = %16, %16, %16
  tail call void @BtlSuper_FitAnimToEvent(ptr noundef %0, float noundef 0x3FB9999980000000) #8, !dbg !3311
  %27 = mul nsw i32 %5, 34, !dbg !3312
  %28 = add nsw i32 %27, 197, !dbg !3313
  %29 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %28, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3314
  tail call void @BtlSuper_ShakeOnEvent(ptr noundef %0, i32 noundef %5, i32 noundef 0) #8, !dbg !3315
    #dbg_value(ptr %0, !758, !DIExpression(), !3316)
    #dbg_value(i32 %5, !759, !DIExpression(), !3316)
    #dbg_value(i32 0, !760, !DIExpression(), !3316)
    #dbg_value(i32 0, !761, !DIExpression(), !3316)
  %30 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %5) #6, !dbg !3318
  switch i32 %30, label %37 [
    i32 0, label %31
    i32 9, label %31
    i32 1, label %31
    i32 2, label %31
    i32 3, label %31
    i32 4, label %31
    i32 6, label %31
    i32 8, label %31
  ], !dbg !3319

31:                                               ; preds = %26, %26, %26, %26, %26, %26, %26, %26
    #dbg_value(float 5.000000e+00, !762, !DIExpression(), !3320)
    #dbg_value(float 1.000000e+00, !766, !DIExpression(), !3320)
  %32 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #6, !dbg !3321
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 20, !dbg !3322
  %34 = load float, ptr %33, align 4, !dbg !3322
  %35 = fadd float %34, 0x400921FB40000000, !dbg !3323
  %36 = tail call float @BtlUtil_WrapAngle(float noundef %35) #6, !dbg !3324
    #dbg_value(float %36, !767, !DIExpression(), !3320)
    #dbg_value(ptr %0, !768, !DIExpression(), !3320)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %36, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !3325
  br label %37, !dbg !3326

37:                                               ; preds = %26, %31
  %38 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !3327
  %39 = icmp eq i32 %38, 0, !dbg !3329
  br i1 %39, label %61, label %40, !dbg !3330

40:                                               ; preds = %37
  tail call void @ChrCam_EndCut(ptr noundef %0) #6, !dbg !3331
  br label %61, !dbg !3333

41:                                               ; preds = %16, %16, %16
  tail call void @BtlSuper_FitAnimToEvent(ptr noundef %0, float noundef 0x3FB9999980000000) #8, !dbg !3334
  %42 = mul nsw i32 %5, 34, !dbg !3335
  %43 = add nsw i32 %42, 198, !dbg !3336
  %44 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %43, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3337
  br label %61, !dbg !3338

45:                                               ; preds = %16, %16, %16
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !3339
  %46 = load i32, ptr addrspace(271) %4, align 4, !dbg !3340
  %47 = add nsw i32 %46, 1, !dbg !3342
  store i32 %47, ptr addrspace(271) %4, align 4, !dbg !3343
  %48 = icmp sgt i32 %46, 149, !dbg !3344
  br i1 %48, label %49, label %50, !dbg !3345

49:                                               ; preds = %45
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 169) #6, !dbg !3346
  br label %50, !dbg !3348

50:                                               ; preds = %49, %45
  %51 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 169) #6, !dbg !3349
  %52 = icmp eq i32 %51, 0, !dbg !3351
  br i1 %52, label %61, label %53, !dbg !3352

53:                                               ; preds = %50
  %54 = mul nsw i32 %5, 34, !dbg !3353
  %55 = add nsw i32 %54, 199, !dbg !3355
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %55, float noundef 0.000000e+00) #6, !dbg !3356
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !3357
  br label %61, !dbg !3358

56:                                               ; preds = %16, %16, %16
  %57 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !3359
  %58 = icmp eq i32 %57, 0, !dbg !3361
  br i1 %58, label %61, label %59, !dbg !3362

59:                                               ; preds = %56
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3363
  store i32 1, ptr %60, align 4, !dbg !3365
  br label %61, !dbg !3366

61:                                               ; preds = %56, %59, %50, %53, %37, %40, %16, %41, %21
  %62 = phi i32 [ %19, %16 ], [ 1, %21 ], [ %19, %40 ], [ %19, %37 ], [ %19, %41 ], [ %19, %53 ], [ %19, %50 ], [ %19, %59 ], [ %19, %56 ], !dbg !3297
    #dbg_value(i32 %62, !3264, !DIExpression(), !3297)
  %63 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %5) #6, !dbg !3367
  %64 = and i32 %63, 4096, !dbg !3368
  %65 = icmp eq i32 %64, 0, !dbg !3369
  br i1 %65, label %66, label %71, !dbg !3370

66:                                               ; preds = %61
    #dbg_value(i32 %62, !3267, !DIExpression(), !3371)
  %67 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3372
  %68 = add nsw i32 %67, 14, !dbg !3373
    #dbg_value(i32 %68, !3271, !DIExpression(), !3371)
  %69 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3374
  %70 = add nsw i32 %69, 7, !dbg !3375
    #dbg_value(i32 %70, !3272, !DIExpression(), !3371)
    #dbg_value(ptr %0, !3273, !DIExpression(), !3371)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %70, i32 noundef %68, i32 noundef %62) #6, !dbg !3376
  br label %71, !dbg !3377

71:                                               ; preds = %66, %61
  %72 = icmp eq i32 %62, 0, !dbg !3378
  %73 = select i1 %72, i32 6, i32 2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %73, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !3380
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !3380
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !3381
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #6, !dbg !3382
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 164) #6, !dbg !3383
  br label %86, !dbg !3384

74:                                               ; preds = %2
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3386
  %76 = load i32, ptr %75, align 4, !dbg !3386
  %77 = icmp eq i32 %76, 0, !dbg !3389
  br i1 %77, label %86, label %78, !dbg !3390

78:                                               ; preds = %74
    #dbg_value(ptr %0, !1391, !DIExpression(), !3391)
    #dbg_value(i32 %5, !1392, !DIExpression(), !3391)
  %79 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %5) #6, !dbg !3394
  %80 = and i32 %79, 16384, !dbg !3395
  %81 = icmp eq i32 %80, 0, !dbg !3396
  br i1 %81, label %83, label %82, !dbg !3397

82:                                               ; preds = %78
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !3398
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !3399
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !3400
  br label %83, !dbg !3401

83:                                               ; preds = %78, %82
  %84 = phi i32 [ 217, %82 ], [ 11, %78 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %84) #6, !dbg !3402
  br label %86, !dbg !3403

85:                                               ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %5) #8, !dbg !3404
  br label %86, !dbg !3407

86:                                               ; preds = %83, %74, %71, %15, %6, %2, %85
  ret void, !dbg !3408
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3409 {
    #dbg_value(ptr %0, !3411, !DIExpression(), !3451)
    #dbg_value(i32 %1, !3412, !DIExpression(), !3451)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !3452
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3453
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3454
    #dbg_value(ptr addrspace(271) %5, !3413, !DIExpression(), !3451)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !3455
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3456
    #dbg_value(ptr addrspace(271) %7, !3414, !DIExpression(), !3451)
  %8 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !3457
    #dbg_value(i32 %8, !3415, !DIExpression(), !3451)
  switch i32 %1, label %187 [
    i32 0, label %9
    i32 1, label %33
    i32 2, label %122
    i32 3, label %186
  ], !dbg !3458

9:                                                ; preds = %2
  %10 = mul nsw i32 %8, 34, !dbg !3459
  %11 = add nsw i32 %10, 193, !dbg !3460
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %11, float noundef 0x3FC3333320000000) #6, !dbg !3461
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !3462
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !3463
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !3464
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %8, i32 noundef 0) #6, !dbg !3465
    #dbg_value(ptr %0, !985, !DIExpression(), !3466)
    #dbg_value(i32 %8, !986, !DIExpression(), !3466)
    #dbg_value(i32 0, !987, !DIExpression(), !3466)
  %12 = icmp eq i32 %8, 4
  br i1 %12, label %20, label %13, !dbg !3468

13:                                               ; preds = %9
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !3469
    #dbg_value(ptr %0, !426, !DIExpression(), !3470)
    #dbg_value(i32 %8, !427, !DIExpression(), !3470)
    #dbg_value(i32 0, !428, !DIExpression(), !3470)
  %14 = add i32 %8, -2, !dbg !3472
  %15 = icmp ult i32 %14, 3, !dbg !3472
  %16 = add i32 %8, 60
  %17 = select i1 %15, i32 %16, i32 0, !dbg !3472
    #dbg_value(i32 %17, !428, !DIExpression(), !3470)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %17) #6, !dbg !3473
    #dbg_value(ptr %0, !436, !DIExpression(), !3474)
    #dbg_value(i32 %8, !437, !DIExpression(), !3474)
    #dbg_value(i32 0, !438, !DIExpression(), !3474)
    #dbg_value(i32 0, !439, !DIExpression(), !3474)
  %18 = add i32 %8, 222
  %19 = select i1 %15, i32 %18, i32 0, !dbg !3476
    #dbg_value(i32 %19, !439, !DIExpression(), !3474)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %19) #6, !dbg !3477
  br label %21, !dbg !3478

20:                                               ; preds = %9
    #dbg_value(ptr %0, !426, !DIExpression(), !3470)
    #dbg_value(i32 %8, !427, !DIExpression(), !3470)
    #dbg_value(i32 0, !428, !DIExpression(), !3470)
    #dbg_value(i32 %17, !428, !DIExpression(), !3470)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !3473
    #dbg_value(ptr %0, !436, !DIExpression(), !3474)
    #dbg_value(i32 %8, !437, !DIExpression(), !3474)
    #dbg_value(i32 0, !438, !DIExpression(), !3474)
    #dbg_value(i32 0, !439, !DIExpression(), !3474)
  br label %21, !dbg !3479

21:                                               ; preds = %20, %13
    #dbg_value(ptr %0, !414, !DIExpression(), !3480)
    #dbg_value(i32 %8, !415, !DIExpression(), !3480)
    #dbg_value(i32 0, !416, !DIExpression(), !3480)
  %22 = icmp eq i32 %8, 3, !dbg !3482
  %23 = zext i1 %22 to i32, !dbg !3482
  %24 = select i1 %12, i32 2, i32 %23, !dbg !3482
    #dbg_value(i32 %24, !416, !DIExpression(), !3480)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %24) #6, !dbg !3483
  %25 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %8) #6, !dbg !3484
  %26 = sdiv i32 %25, 2, !dbg !3485
    #dbg_value(i32 %26, !3416, !DIExpression(), !3486)
    #dbg_value(ptr %0, !3420, !DIExpression(), !3486)
  tail call void @BtlMember_SpendKi(ptr noundef %0, i32 noundef %26, i32 noundef 1) #6, !dbg !3487
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !3488
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !3489
  %27 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #6, !dbg !3490
  %28 = add i32 %27, -286, !dbg !3491
  %29 = icmp ult i32 %28, 3, !dbg !3491
  br i1 %29, label %30, label %187, !dbg !3491

30:                                               ; preds = %21
  %31 = load i32, ptr %3, align 4, !dbg !3492
  %32 = or i32 %31, 1, !dbg !3494
  store i32 %32, ptr %3, align 4, !dbg !3495
  br label %187, !dbg !3496

33:                                               ; preds = %2
  %34 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !3497
    #dbg_value(ptr addrspace(271) %34, !3421, !DIExpression(), !3498)
    #dbg_value(i32 0, !3424, !DIExpression(), !3498)
    #dbg_value(float 0.000000e+00, !3425, !DIExpression(), !3498)
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3499
  switch i32 %35, label %94 [
    i32 261, label %36
    i32 295, label %36
    i32 329, label %36
    i32 262, label %41
    i32 296, label %41
    i32 330, label %41
    i32 263, label %46
    i32 297, label %46
    i32 331, label %46
    i32 264, label %67
    i32 298, label %67
    i32 332, label %67
    i32 267, label %68
    i32 301, label %68
    i32 335, label %68
  ], !dbg !3500

36:                                               ; preds = %33, %33, %33
  %37 = mul nsw i32 %8, 34, !dbg !3501
  %38 = add nsw i32 %37, 194, !dbg !3503
  %39 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %38, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3504
    #dbg_value(ptr %0, !451, !DIExpression(), !3505)
    #dbg_value(i32 0, !452, !DIExpression(), !3505)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !3507
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !3508
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !3509
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !3510
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !3511
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !3511
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !3511
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !3512
    #dbg_value(float 0.000000e+00, !3425, !DIExpression(), !3498)
    #dbg_value(ptr %0, !491, !DIExpression(), !3513)
    #dbg_value(i32 %8, !492, !DIExpression(), !3513)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3515
  store i32 %8, ptr %40, align 4, !dbg !3516
  br label %94, !dbg !3517

41:                                               ; preds = %33, %33, %33
  %42 = mul nsw i32 %8, 34, !dbg !3518
  %43 = add nsw i32 %42, 195, !dbg !3519
  %44 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %43, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3520
    #dbg_value(ptr %0, !451, !DIExpression(), !3521)
    #dbg_value(i32 0, !452, !DIExpression(), !3521)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !3523
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !3524
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !3525
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !3526
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !3527
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !3527
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !3527
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !3528
    #dbg_value(float 0.000000e+00, !3425, !DIExpression(), !3498)
    #dbg_value(ptr %0, !491, !DIExpression(), !3529)
    #dbg_value(i32 %8, !492, !DIExpression(), !3529)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3531
  store i32 %8, ptr %45, align 4, !dbg !3532
  br label %94, !dbg !3533

46:                                               ; preds = %33, %33, %33
  %47 = mul nsw i32 %8, 34, !dbg !3534
  %48 = add nsw i32 %47, 196, !dbg !3535
  %49 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %48, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3536
    #dbg_value(ptr %0, !491, !DIExpression(), !3537)
    #dbg_value(i32 %8, !492, !DIExpression(), !3537)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3539
  store i32 %8, ptr %50, align 4, !dbg !3540
  %51 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !3541
  %52 = icmp eq i32 %51, 0, !dbg !3543
  br i1 %52, label %54, label %53, !dbg !3544

53:                                               ; preds = %46
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #6, !dbg !3545
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 208) #6, !dbg !3547
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !3548
  br label %54, !dbg !3549

54:                                               ; preds = %53, %46
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 4) #6, !dbg !3550
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 71) #6, !dbg !3551
    #dbg_value(i32 1, !3424, !DIExpression(), !3498)
  %55 = load i32, ptr %3, align 4, !dbg !3552
  %56 = and i32 %55, 1, !dbg !3554
  %57 = icmp eq i32 %56, 0, !dbg !3555
  br i1 %57, label %65, label %58, !dbg !3556

58:                                               ; preds = %54
  %59 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !3557
  %60 = icmp eq i32 %59, 0, !dbg !3558
  br i1 %60, label %61, label %65, !dbg !3559

61:                                               ; preds = %58
  %62 = tail call i32 @BtlAnim_WasNew(ptr noundef nonnull %0) #6, !dbg !3560
  %63 = icmp eq i32 %62, 0, !dbg !3561
  br i1 %63, label %64, label %65, !dbg !3562

64:                                               ; preds = %61
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 73) #6, !dbg !3563
  br label %65, !dbg !3565

65:                                               ; preds = %64, %61, %58, %54
  %66 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #6, !dbg !3566
    #dbg_value(float %66, !3425, !DIExpression(), !3498)
  br label %76, !dbg !3567

67:                                               ; preds = %33, %33, %33
    #dbg_value(i32 1, !3424, !DIExpression(), !3498)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !3568
    #dbg_value(float 1.000000e+00, !3425, !DIExpression(), !3498)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 73) #6, !dbg !3569
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 71) #6, !dbg !3570
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #6, !dbg !3571
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !3572
  br label %76, !dbg !3573

68:                                               ; preds = %33, %33, %33
  %69 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !3574
  %70 = icmp eq i32 %69, 0, !dbg !3576
  br i1 %70, label %73, label %71, !dbg !3577

71:                                               ; preds = %68
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3578
  store i32 1, ptr %72, align 4, !dbg !3580
  br label %73, !dbg !3581

73:                                               ; preds = %71, %68
  %74 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #6, !dbg !3582
  %75 = fsub float 1.000000e+00, %74, !dbg !3583
    #dbg_value(float %75, !3425, !DIExpression(), !3498)
  br label %94, !dbg !3584

76:                                               ; preds = %65, %67
  %77 = phi float [ 1.000000e+00, %67 ], [ %66, %65 ], !dbg !3498
    #dbg_value(i32 poison, !3424, !DIExpression(), !3498)
    #dbg_value(float %77, !3425, !DIExpression(), !3498)
  %78 = tail call float @BtlSuper_GetRushSpeed(ptr noundef %0, i32 noundef %8) #6, !dbg !3585
    #dbg_value(float %78, !3427, !DIExpression(), !3586)
  %79 = load i32, ptr %3, align 4, !dbg !3587
  %80 = and i32 %79, 1, !dbg !3588
  %81 = icmp eq i32 %80, 0, !dbg !3589
  br i1 %81, label %83, label %82, !dbg !3590

82:                                               ; preds = %76
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef %78, float noundef 1.000000e+04) #6, !dbg !3591
  br label %93, !dbg !3593

83:                                               ; preds = %76
  %84 = tail call float @BtlMoveParam_GetTurnAccel(ptr noundef nonnull %0, i32 noundef 2) #6, !dbg !3594
    #dbg_value(float %84, !3430, !DIExpression(), !3595)
  %85 = tail call float @BtlMoveParam_GetTurnAccel(ptr noundef nonnull %0, i32 noundef 3) #6, !dbg !3596
    #dbg_value(float %85, !3433, !DIExpression(), !3595)
  %86 = tail call float @BtlMoveParam_GetTurnMax(ptr noundef nonnull %0, i32 noundef 2) #6, !dbg !3597
    #dbg_value(float %86, !3434, !DIExpression(), !3595)
  %87 = tail call float @BtlMoveParam_GetTurnMax(ptr noundef nonnull %0, i32 noundef 3) #6, !dbg !3598
    #dbg_value(float %87, !3435, !DIExpression(), !3595)
    #dbg_value(float 1.000000e+00, !3437, !DIExpression(), !3599)
  %88 = tail call float @BtlOpp_GetGapXZ(ptr noundef nonnull %0) #6, !dbg !3600
  %89 = fmul float %88, 0x3F847AE140000000, !dbg !3601
    #dbg_value(float %89, !3439, !DIExpression(), !3599)
  %90 = tail call float @BtlUtil_MinF(float noundef %89, float noundef 1.000000e+00) #6, !dbg !3602
    #dbg_value(float %90, !3436, !DIExpression(), !3595)
  %91 = fmul float %86, %90, !dbg !3603
  %92 = fmul float %87, %90, !dbg !3604
  tail call void @BtlMove_SteerAtOpponent(ptr noundef nonnull %0, float noundef %78, float noundef %84, float noundef %85, float noundef %91, float noundef %92, float noundef 0x400921FB40000000) #6, !dbg !3605
  tail call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x3FE41B2F40000000, float noundef 5.000000e-01) #6, !dbg !3606
  tail call void @BtlMove_SetDirection(ptr noundef nonnull %0, i32 noundef 3) #6, !dbg !3607
  tail call void @BtlMove_Advance(ptr noundef nonnull %0, float noundef %78, float noundef 1.000000e+04) #6, !dbg !3608
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #6, !dbg !3609
  br label %93

93:                                               ; preds = %83, %82
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 9) #6, !dbg !3610
  br label %96, !dbg !3611

94:                                               ; preds = %33, %36, %41, %73
  %95 = phi float [ %75, %73 ], [ 0.000000e+00, %41 ], [ 0.000000e+00, %36 ], [ 0.000000e+00, %33 ]
    #dbg_value(i32 poison, !3424, !DIExpression(), !3498)
    #dbg_value(float %95, !3425, !DIExpression(), !3498)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FFDA12F20000000) #6, !dbg !3612
  br label %96

96:                                               ; preds = %94, %93
  %97 = phi float [ %95, %94 ], [ %77, %93 ]
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !3614
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !3615
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !3616
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #6, !dbg !3617
  %98 = load i32, ptr %3, align 4, !dbg !3618
  %99 = and i32 %98, 1, !dbg !3620
  %100 = icmp eq i32 %99, 0, !dbg !3621
  br i1 %100, label %102, label %101, !dbg !3622

101:                                              ; preds = %96
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 26) #6, !dbg !3623
  br label %102, !dbg !3625

102:                                              ; preds = %101, %96
  %103 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #6, !dbg !3626
  %104 = icmp eq i32 %103, 0, !dbg !3627
  br i1 %104, label %113, label %105, !dbg !3628

105:                                              ; preds = %102
  %106 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %8) #6, !dbg !3629
  %107 = icmp sgt i32 %106, -1, !dbg !3630
  br i1 %107, label %108, label %113, !dbg !3631

108:                                              ; preds = %105
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !3632
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !3632
  %111 = tail call float @BtlUtil_ClampF(float noundef %110, float noundef 0xBFF197C960000000, float noundef 0x3FF197C960000000) #6, !dbg !3633
  %112 = fmul float %97, %111, !dbg !3634
    #dbg_value(float %112, !3440, !DIExpression(), !3635)
    #dbg_value(ptr %0, !3444, !DIExpression(), !3635)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %112) #6, !dbg !3636
  br label %113, !dbg !3637

113:                                              ; preds = %108, %105, %102
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3638
  %115 = load i32, ptr %114, align 4, !dbg !3638
  tail call void @BtlSuper_MeasureRushStep(ptr noundef nonnull %0, i32 noundef %8, i32 noundef %115) #6, !dbg !3639
  %116 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 111, i32 noundef 1) #6, !dbg !3640
  %117 = icmp eq i32 %116, 0, !dbg !3642
  br i1 %117, label %187, label %118, !dbg !3643

118:                                              ; preds = %113
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 158) #6, !dbg !3644
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 157) #6, !dbg !3646
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !3647
  %119 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !3648
  %120 = icmp eq i32 %119, 0, !dbg !3650
  br i1 %120, label %187, label %121, !dbg !3651

121:                                              ; preds = %118
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !3652
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !3654
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !3655
  br label %187, !dbg !3656

122:                                              ; preds = %2
  %123 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !3657
    #dbg_value(ptr addrspace(271) %123, !3445, !DIExpression(), !3658)
  %124 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3659
  switch i32 %124, label %172 [
    i32 332, label %136
    i32 298, label %136
    i32 264, label %136
    i32 331, label %125
    i32 297, label %125
    i32 263, label %125
  ], !dbg !3660

125:                                              ; preds = %122, %122, %122
  %126 = load i32, ptr %3, align 4, !dbg !3661
  %127 = and i32 %126, 1, !dbg !3663
  %128 = icmp eq i32 %127, 0, !dbg !3664
  br i1 %128, label %172, label %129, !dbg !3665

129:                                              ; preds = %125
  %130 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 99) #6, !dbg !3666
  %131 = icmp eq i32 %130, 0, !dbg !3667
  br i1 %131, label %172, label %132, !dbg !3668

132:                                              ; preds = %129
  %133 = mul nsw i32 %8, 34, !dbg !3669
  %134 = add nsw i32 %133, 199, !dbg !3671
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %134, float noundef 0x3FC3333320000000) #6, !dbg !3672
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 152, !dbg !3673
  store float 0.000000e+00, ptr addrspace(271) %135, align 4, !dbg !3674
  br label %172, !dbg !3675

136:                                              ; preds = %122, %122, %122
    #dbg_value(i32 0, !3448, !DIExpression(), !3676)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 64, !dbg !3677
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !3679
  %139 = tail call float @Vec3_Length(ptr noundef %138) #6, !dbg !3680
  %140 = fcmp olt float %139, 0x3FEDA12F20000000, !dbg !3681
  br i1 %140, label %141, label %147, !dbg !3682

141:                                              ; preds = %136
  %142 = load i32, ptr addrspace(271) %5, align 4, !dbg !3683
  %143 = add nsw i32 %142, 1, !dbg !3686
  store i32 %143, ptr addrspace(271) %5, align 4, !dbg !3687
  %144 = icmp sgt i32 %142, 14, !dbg !3688
  br i1 %144, label %145, label %148, !dbg !3689

145:                                              ; preds = %141
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 152, !dbg !3690
  store float 0.000000e+00, ptr addrspace(271) %146, align 4, !dbg !3692
    #dbg_value(i32 1, !3448, !DIExpression(), !3676)
  br label %148, !dbg !3693

147:                                              ; preds = %136
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !3694
  br label %148

148:                                              ; preds = %141, %145, %147
  %149 = phi i32 [ 1, %145 ], [ 0, %141 ], [ 0, %147 ], !dbg !3676
    #dbg_value(i32 %149, !3448, !DIExpression(), !3676)
  %150 = load i32, ptr addrspace(271) %7, align 4, !dbg !3696
  %151 = add nsw i32 %150, 1, !dbg !3698
  store i32 %151, ptr addrspace(271) %7, align 4, !dbg !3699
  %152 = sitofp i32 %151 to float, !dbg !3700
  %153 = tail call float @BtlSuper_GetShotTime(ptr noundef %0, i32 noundef %8) #6, !dbg !3701
  %154 = fmul float %153, 3.000000e+01, !dbg !3702
  %155 = fcmp olt float %154, %152, !dbg !3703
  br i1 %155, label %156, label %158, !dbg !3704

156:                                              ; preds = %148
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 152, !dbg !3705
  store float 0.000000e+00, ptr addrspace(271) %157, align 4, !dbg !3707
    #dbg_value(i32 1, !3448, !DIExpression(), !3676)
  br label %158, !dbg !3708

158:                                              ; preds = %156, %148
  %159 = phi i32 [ 1, %156 ], [ %149, %148 ], !dbg !3676
    #dbg_value(i32 %159, !3448, !DIExpression(), !3676)
  %160 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !3709
    #dbg_value(i32 poison, !3448, !DIExpression(), !3676)
  %161 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 99) #6, !dbg !3711
  %162 = icmp eq i32 %161, 0, !dbg !3713
  br i1 %162, label %165, label %163, !dbg !3714

163:                                              ; preds = %158
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 152, !dbg !3715
  store float 0.000000e+00, ptr addrspace(271) %164, align 4, !dbg !3717
    #dbg_value(i32 1, !3448, !DIExpression(), !3676)
  br label %169, !dbg !3718

165:                                              ; preds = %158
  %166 = icmp ne i32 %160, 0, !dbg !3720
    #dbg_value(i32 poison, !3448, !DIExpression(), !3676)
    #dbg_value(i32 poison, !3448, !DIExpression(), !3676)
  %167 = icmp eq i32 %159, 0, !dbg !3721
  %168 = and i1 %167, %166, !dbg !3721
  br i1 %168, label %172, label %169, !dbg !3722

169:                                              ; preds = %163, %165
  %170 = mul nsw i32 %8, 34, !dbg !3723
  %171 = add nsw i32 %170, 199, !dbg !3725
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %171, float noundef 0x3FC3333320000000) #6, !dbg !3726
  br label %172, !dbg !3727

172:                                              ; preds = %165, %169, %125, %129, %132, %122
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3728
  %174 = load i32, ptr %173, align 4, !dbg !3728
  %175 = icmp eq i32 %174, 0, !dbg !3730
  br i1 %175, label %177, label %176, !dbg !3731

176:                                              ; preds = %172
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #6, !dbg !3732
  br label %177, !dbg !3734

177:                                              ; preds = %176, %172
  %178 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 100) #6, !dbg !3735
  %179 = icmp eq i32 %178, 0, !dbg !3737
  br i1 %179, label %181, label %180, !dbg !3738

180:                                              ; preds = %177
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 54) #6, !dbg !3739
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 207) #6, !dbg !3741
  br label %181, !dbg !3742

181:                                              ; preds = %180, %177
  %182 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 114) #6, !dbg !3743
  %183 = icmp eq i32 %182, 0, !dbg !3745
  br i1 %183, label %187, label %184, !dbg !3746

184:                                              ; preds = %181
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 5) #6, !dbg !3747
  %185 = add nsw i32 %8, 299, !dbg !3749
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %185) #6, !dbg !3750
  br label %187, !dbg !3751

186:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %8) #6, !dbg !3752
  br label %187, !dbg !3755

187:                                              ; preds = %184, %181, %118, %121, %113, %30, %21, %2, %186
  ret void, !dbg !3756
}

; Function Attrs: noimplicitfloat
declare !dbg !3757 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3758 dso_local i32 @BtlAnim_WasNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3759 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3760 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3761 dso_local float @BtlSuper_GetRushSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3762 dso_local float @BtlMoveParam_GetTurnAccel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3763 dso_local float @BtlMoveParam_GetTurnMax(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3764 dso_local float @BtlOpp_GetGapXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3765 dso_local float @BtlUtil_MinF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3768 dso_local void @BtlMove_SteerAtOpponent(ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3771 dso_local void @BtlMove_Advance(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3772 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3775 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3776 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushStrikeHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3779 {
    #dbg_value(ptr %0, !3781, !DIExpression(), !3792)
    #dbg_value(i32 %1, !3782, !DIExpression(), !3792)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !3793
    #dbg_value(i32 %3, !3783, !DIExpression(), !3792)
  switch i32 %1, label %80 [
    i32 0, label %4
    i32 1, label %22
    i32 2, label %60
    i32 3, label %79
  ], !dbg !3794

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !3795
  %6 = add nsw i32 %5, 193, !dbg !3796
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0x3FC3333320000000) #6, !dbg !3797
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !3798
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !3799
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !3800
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %3, i32 noundef 0) #6, !dbg !3801
    #dbg_value(ptr %0, !985, !DIExpression(), !3802)
    #dbg_value(i32 %3, !986, !DIExpression(), !3802)
    #dbg_value(i32 0, !987, !DIExpression(), !3802)
  %7 = icmp eq i32 %3, 4
  br i1 %7, label %15, label %8, !dbg !3804

8:                                                ; preds = %4
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !3805
    #dbg_value(ptr %0, !426, !DIExpression(), !3806)
    #dbg_value(i32 %3, !427, !DIExpression(), !3806)
    #dbg_value(i32 0, !428, !DIExpression(), !3806)
  %9 = add i32 %3, -2, !dbg !3808
  %10 = icmp ult i32 %9, 3, !dbg !3808
  %11 = add i32 %3, 60
  %12 = select i1 %10, i32 %11, i32 0, !dbg !3808
    #dbg_value(i32 %12, !428, !DIExpression(), !3806)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %12) #6, !dbg !3809
    #dbg_value(ptr %0, !436, !DIExpression(), !3810)
    #dbg_value(i32 %3, !437, !DIExpression(), !3810)
    #dbg_value(i32 0, !438, !DIExpression(), !3810)
    #dbg_value(i32 0, !439, !DIExpression(), !3810)
  %13 = add i32 %3, 222
  %14 = select i1 %10, i32 %13, i32 0, !dbg !3812
    #dbg_value(i32 %14, !439, !DIExpression(), !3810)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %14) #6, !dbg !3813
  br label %16, !dbg !3814

15:                                               ; preds = %4
    #dbg_value(ptr %0, !426, !DIExpression(), !3806)
    #dbg_value(i32 %3, !427, !DIExpression(), !3806)
    #dbg_value(i32 0, !428, !DIExpression(), !3806)
    #dbg_value(i32 %12, !428, !DIExpression(), !3806)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !3809
    #dbg_value(ptr %0, !436, !DIExpression(), !3810)
    #dbg_value(i32 %3, !437, !DIExpression(), !3810)
    #dbg_value(i32 0, !438, !DIExpression(), !3810)
    #dbg_value(i32 0, !439, !DIExpression(), !3810)
  br label %16, !dbg !3815

16:                                               ; preds = %15, %8
    #dbg_value(ptr %0, !414, !DIExpression(), !3816)
    #dbg_value(i32 %3, !415, !DIExpression(), !3816)
    #dbg_value(i32 0, !416, !DIExpression(), !3816)
  %17 = icmp eq i32 %3, 3, !dbg !3818
  %18 = zext i1 %17 to i32, !dbg !3818
  %19 = select i1 %7, i32 2, i32 %18, !dbg !3818
    #dbg_value(i32 %19, !416, !DIExpression(), !3816)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %19) #6, !dbg !3819
  %20 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %3) #6, !dbg !3820
  %21 = sdiv i32 %20, 2, !dbg !3821
    #dbg_value(i32 %21, !3784, !DIExpression(), !3822)
    #dbg_value(ptr %0, !3788, !DIExpression(), !3822)
  tail call void @BtlMember_SpendKi(ptr noundef %0, i32 noundef %21, i32 noundef 1) #6, !dbg !3823
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !3824
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !3825
  br label %80, !dbg !3826

22:                                               ; preds = %2
    #dbg_value(i32 0, !3789, !DIExpression(), !3827)
  %23 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3828
  switch i32 %23, label %50 [
    i32 261, label %41
    i32 295, label %41
    i32 329, label %41
    i32 262, label %24
    i32 296, label %24
    i32 330, label %24
    i32 263, label %25
    i32 297, label %25
    i32 331, label %25
    i32 267, label %38
    i32 301, label %38
    i32 335, label %38
  ], !dbg !3829

24:                                               ; preds = %22, %22, %22
    #dbg_value(ptr %0, !451, !DIExpression(), !3830)
    #dbg_value(i32 0, !452, !DIExpression(), !3830)
    #dbg_value(ptr %0, !491, !DIExpression(), !3833)
    #dbg_value(i32 %3, !492, !DIExpression(), !3833)
  br label %41, !dbg !3835

25:                                               ; preds = %22, %22, %22
  %26 = mul nsw i32 %3, 34, !dbg !3836
  %27 = add nsw i32 %26, 199, !dbg !3837
  %28 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %27, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3838
    #dbg_value(ptr %0, !491, !DIExpression(), !3839)
    #dbg_value(i32 %3, !492, !DIExpression(), !3839)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3841
  store i32 %3, ptr %29, align 4, !dbg !3842
  %30 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !3843
  %31 = icmp eq i32 %30, 0, !dbg !3845
  br i1 %31, label %33, label %32, !dbg !3846

32:                                               ; preds = %25
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !3847
  br label %33, !dbg !3849

33:                                               ; preds = %32, %25
  %34 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #6, !dbg !3850
  %35 = fcmp ogt float %34, 5.000000e-01, !dbg !3852
  br i1 %35, label %36, label %37, !dbg !3853

36:                                               ; preds = %33
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 73) #6, !dbg !3854
  br label %37, !dbg !3856

37:                                               ; preds = %36, %33
  tail call void @BtlColl_SetFramesToReach(ptr noundef nonnull %0, float noundef 5.000000e-01) #6, !dbg !3857
    #dbg_value(i32 poison, !3789, !DIExpression(), !3827)
  br label %50, !dbg !3858

38:                                               ; preds = %22, %22, %22
  %39 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !3861
  %40 = icmp eq i32 %39, 0, !dbg !3863
  br i1 %40, label %50, label %46, !dbg !3864

41:                                               ; preds = %22, %22, %22, %24
  %42 = phi i32 [ 195, %24 ], [ 194, %22 ], [ 194, %22 ], [ 194, %22 ]
  %43 = mul nsw i32 %3, 34, !dbg !3865
  %44 = add nsw i32 %43, %42, !dbg !3865
  %45 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %44, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !3865
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !3866
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !3867
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !3868
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !3869
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !3870
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !3870
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !3870
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !3871
  br label %46, !dbg !3865

46:                                               ; preds = %41, %38
  %47 = phi i64 [ 980, %38 ], [ 5524, %41 ]
  %48 = phi i32 [ 1, %38 ], [ %3, %41 ]
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 %47, !dbg !3865
  store i32 %48, ptr %49, align 4, !dbg !3865
  br label %50, !dbg !3872

50:                                               ; preds = %38, %22, %46, %37
  %51 = phi float [ 0x3FEDA12F20000000, %37 ], [ 0.000000e+00, %46 ], [ 0.000000e+00, %22 ], [ 0.000000e+00, %38 ]
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef %51, float noundef 0x3FEDA12F20000000) #6, !dbg !3874
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !3875
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !3876
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !3877
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #6, !dbg !3878
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 165) #6, !dbg !3879
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 83) #6, !dbg !3880
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3881
  %53 = load i32, ptr %52, align 4, !dbg !3881
  tail call void @BtlSuper_MeasureRushStep(ptr noundef %0, i32 noundef %3, i32 noundef %53) #6, !dbg !3882
  %54 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !3883
  %55 = icmp eq i32 %54, 0, !dbg !3885
  br i1 %55, label %80, label %56, !dbg !3886

56:                                               ; preds = %50
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 158) #6, !dbg !3887
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 157) #6, !dbg !3889
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !3890
  %57 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !3891
  %58 = icmp eq i32 %57, 0, !dbg !3893
  br i1 %58, label %80, label %59, !dbg !3894

59:                                               ; preds = %56
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !3895
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !3897
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !3898
  br label %80, !dbg !3899

60:                                               ; preds = %2
  %61 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !3900
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3903
  %63 = load i32, ptr %62, align 4, !dbg !3903
  %64 = icmp eq i32 %63, 0, !dbg !3905
  br i1 %64, label %66, label %65, !dbg !3906

65:                                               ; preds = %60
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #6, !dbg !3907
  br label %66, !dbg !3909

66:                                               ; preds = %65, %60
  %67 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 122) #6, !dbg !3910
  %68 = icmp eq i32 %67, 0, !dbg !3912
  br i1 %68, label %70, label %69, !dbg !3913

69:                                               ; preds = %66
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 202) #6, !dbg !3914
  br label %70, !dbg !3916

70:                                               ; preds = %69, %66
  %71 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 100) #6, !dbg !3917
  %72 = icmp eq i32 %71, 0, !dbg !3919
  br i1 %72, label %74, label %73, !dbg !3920

73:                                               ; preds = %70
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 54) #6, !dbg !3921
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 207) #6, !dbg !3923
  br label %74, !dbg !3924

74:                                               ; preds = %73, %70
  %75 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 114) #6, !dbg !3925
  %76 = icmp eq i32 %75, 0, !dbg !3927
  br i1 %76, label %80, label %77, !dbg !3928

77:                                               ; preds = %74
  %78 = add nsw i32 %3, 299, !dbg !3929
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %78) #6, !dbg !3931
  br label %80, !dbg !3932

79:                                               ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %3) #6, !dbg !3933
  br label %80, !dbg !3936

80:                                               ; preds = %77, %74, %56, %59, %50, %16, %2, %79
  ret void, !dbg !3937
}

; Function Attrs: noimplicitfloat
declare !dbg !3938 dso_local void @BtlColl_SetFramesToReach(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_SequencePartner(i32 noundef %0) local_unnamed_addr #0 !dbg !3939 {
    #dbg_value(i32 %0, !3941, !DIExpression(), !3945)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #6, !dbg !3946
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3947
    #dbg_value(ptr addrspace(271) %3, !3942, !DIExpression(), !3945)
  %4 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #6, !dbg !3948
    #dbg_value(i32 %4, !3943, !DIExpression(), !3945)
  %5 = add i32 %4, -301, !dbg !3949
  %6 = icmp ult i32 %5, 3, !dbg !3949
  br i1 %6, label %10, label %7, !dbg !3949

7:                                                ; preds = %1
  %8 = add i32 %4, -313, !dbg !3951
  %9 = icmp ult i32 %8, 3, !dbg !3951
  br i1 %9, label %10, label %19, !dbg !3951

10:                                               ; preds = %7, %1
  %11 = phi i32 [ 3736, %1 ], [ 3732, %7 ]
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %11, !dbg !3953
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3953
    #dbg_value(i32 %13, !3944, !DIExpression(), !3945)
  %14 = tail call i32 @BtlChar_GetCount() #6, !dbg !3954
  %15 = icmp ult i32 %13, %14, !dbg !3955
  %16 = icmp eq i32 %13, %0, !dbg !3956
  %17 = select i1 %16, i32 -1, i32 %13, !dbg !3956
  %18 = select i1 %15, i32 %17, i32 -1, !dbg !3956
  br label %19, !dbg !3957

19:                                               ; preds = %7, %10
  %20 = phi i32 [ %18, %10 ], [ -1, %7 ], !dbg !3945
  ret i32 %20, !dbg !3958
}

; Function Attrs: noimplicitfloat
declare !dbg !3959 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3962 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_Case07DeathBallCommitted(i32 noundef %0) local_unnamed_addr #4 !dbg !3965 {
    #dbg_value(i32 %0, !3967, !DIExpression(), !3968)
  %2 = icmp ult i32 %0, 16, !dbg !3969
  br i1 %2, label %3, label %9, !dbg !3970

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !3971
  %5 = getelementptr inbounds nuw i32, ptr @sCase07Committed, i64 %4, !dbg !3971
  %6 = load i32, ptr %5, align 4, !dbg !3971
  %7 = icmp ne i32 %6, 0, !dbg !3972
  %8 = zext i1 %7 to i32, !dbg !3973
  br label %9

9:                                                ; preds = %3, %1
  %10 = phi i32 [ 0, %1 ], [ %8, %3 ], !dbg !3968
  ret i32 %10, !dbg !3974
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_SatanBuuRushHit(ptr noundef %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #0 !dbg !3975 {
    #dbg_value(ptr %0, !3980, !DIExpression(), !3987)
    #dbg_value(ptr %1, !3981, !DIExpression(), !3987)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3988
    #dbg_value(ptr addrspace(271) %3, !3982, !DIExpression(), !3987)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3728, !dbg !3989
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3991
  %6 = icmp eq i32 %5, 740, !dbg !3992
  br i1 %6, label %7, label %34, !dbg !3993

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3760, !dbg !3994
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3994
  %10 = icmp eq i32 %9, 112, !dbg !3995
  br i1 %10, label %11, label %34, !dbg !3996

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 976, !dbg !3997
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3998
  %14 = and i32 %13, 3, !dbg !3999
  %15 = icmp eq i32 %14, 3, !dbg !4000
  br i1 %15, label %16, label %34, !dbg !4001

16:                                               ; preds = %11
  %17 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #6, !dbg !4002
  %18 = icmp eq i32 %17, 303, !dbg !4003
  br i1 %18, label %19, label %34, !dbg !4004

19:                                               ; preds = %16
  %20 = load i32, ptr addrspace(271) %3, align 4, !dbg !4005
  %21 = icmp ugt i32 %20, 15, !dbg !4006
  br i1 %21, label %34, label %22, !dbg !4006

22:                                               ; preds = %19
  %23 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !4007
    #dbg_value(i32 %23, !3984, !DIExpression(), !4008)
    #dbg_value(ptr addrspace(271) %3, !3986, !DIExpression(), !4008)
  %24 = tail call i32 @BtlAct_GetMotionLevel(ptr noundef %0, i32 noundef %23) #6, !dbg !4009
    #dbg_value(i32 %24, !3983, !DIExpression(), !3987)
  %25 = add i32 %24, -4, !dbg !4010
  %26 = icmp ult i32 %25, -2, !dbg !4010
  br i1 %26, label %34, label %27, !dbg !4010

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3764, !dbg !4012
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !4013
  store i32 %29, ptr %1, align 4, !dbg !4014
  %30 = load i32, ptr addrspace(271) %3, align 4, !dbg !4015
  %31 = sext i32 %30 to i64, !dbg !4016
  %32 = getelementptr inbounds i32, ptr @sSatanBuuRushHit, i64 %31, !dbg !4016
  %33 = load i32, ptr %32, align 4, !dbg !4017
  br label %34, !dbg !4018

34:                                               ; preds = %22, %2, %7, %11, %16, %19, %27
  %35 = phi i32 [ %33, %27 ], [ -1, %2 ], [ -1, %19 ], [ -1, %16 ], [ -1, %11 ], [ -1, %7 ], [ -1, %22 ], !dbg !3987
  ret i32 %35, !dbg !4019
}

; Function Attrs: noimplicitfloat
declare !dbg !4020 dso_local i32 @BtlAct_GetMotionLevel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushSequenceHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4021 {
    #dbg_value(ptr %0, !4023, !DIExpression(), !4161)
    #dbg_value(i32 %1, !4024, !DIExpression(), !4161)
  %3 = load i32, ptr %0, align 4, !dbg !4162
  %4 = icmp ult i32 %3, 16, !dbg !4164
  br i1 %4, label %5, label %29, !dbg !4165

5:                                                ; preds = %2
  switch i32 %1, label %29 [
    i32 3, label %6
    i32 0, label %6
    i32 1, label %9
  ], !dbg !4166

6:                                                ; preds = %5, %5
  %7 = zext nneg i32 %3 to i64, !dbg !4169
  %8 = getelementptr inbounds nuw i32, ptr @sCase07Committed, i64 %7, !dbg !4169
  store i32 0, ptr %8, align 4, !dbg !4171
  br label %29, !dbg !4172

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !4173
  %11 = load i32, ptr %10, align 4, !dbg !4175
  %12 = and i32 %11, 1, !dbg !4176
  %13 = icmp eq i32 %12, 0, !dbg !4177
  br i1 %13, label %27, label %14, !dbg !4178

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !4179
  %16 = load i32, ptr %15, align 4, !dbg !4180
  %17 = icmp eq i32 %16, 614, !dbg !4181
  br i1 %17, label %18, label %27, !dbg !4182

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4183
  %20 = load i32, ptr %19, align 4, !dbg !4183
  %21 = tail call i32 @EftShot_TestBits(i32 noundef %20, i32 noundef 16) #6, !dbg !4186
  %22 = icmp eq i32 %21, 0, !dbg !4187
  br i1 %22, label %27, label %23, !dbg !4188

23:                                               ; preds = %18
  %24 = load i32, ptr %0, align 4, !dbg !4189
  %25 = sext i32 %24 to i64, !dbg !4190
  %26 = getelementptr inbounds i32, ptr @sCase07Committed, i64 %25, !dbg !4190
  store i32 1, ptr %26, align 4, !dbg !4191
  br label %27, !dbg !4190

27:                                               ; preds = %18, %23, %14, %9
    #dbg_value(ptr addrspace(271) poison, !4025, !DIExpression(), !4161)
    #dbg_value(ptr addrspace(271) poison, !4026, !DIExpression(), !4161)
  %28 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef nonnull %0) #6, !dbg !4192
    #dbg_value(i32 %28, !4027, !DIExpression(), !4161)
  br label %103, !dbg !4193

29:                                               ; preds = %5, %6, %2
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !4194
    #dbg_value(ptr addrspace(271) poison, !4025, !DIExpression(), !4161)
    #dbg_value(ptr addrspace(271) poison, !4026, !DIExpression(), !4161)
  %31 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef nonnull %0) #6, !dbg !4195
    #dbg_value(i32 %31, !4027, !DIExpression(), !4161)
  switch i32 %1, label %604 [
    i32 0, label %32
    i32 1, label %103
    i32 2, label %483
    i32 3, label %566
  ], !dbg !4193

32:                                               ; preds = %29
    #dbg_value(i32 0, !4028, !DIExpression(), !4196)
  %33 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #6, !dbg !4197
  %34 = icmp sgt i32 %33, 300, !dbg !4199
  br i1 %34, label %35, label %39, !dbg !4200

35:                                               ; preds = %32
  %36 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #6, !dbg !4201
  %37 = icmp slt i32 %36, 304, !dbg !4202
  br i1 %37, label %38, label %39, !dbg !4203

38:                                               ; preds = %35
  tail call void @Port_LocalCinematicBegin(ptr noundef nonnull %0) #6, !dbg !4204
  br label %39, !dbg !4204

39:                                               ; preds = %38, %35, %32
  %40 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #6, !dbg !4205
  switch i32 %40, label %49 [
    i32 301, label %41
    i32 302, label %41
    i32 303, label %41
    i32 313, label %46
    i32 314, label %46
    i32 315, label %46
  ], !dbg !4206

41:                                               ; preds = %39, %39, %39
  %42 = mul nsw i32 %31, 34, !dbg !4207
  %43 = add nsw i32 %42, 216, !dbg !4209
    #dbg_value(i32 %43, !4028, !DIExpression(), !4196)
  %44 = load i32, ptr %30, align 4, !dbg !4210
  %45 = or i32 %44, 1, !dbg !4211
  store i32 %45, ptr %30, align 4, !dbg !4212
  br label %49, !dbg !4213

46:                                               ; preds = %39, %39, %39
  %47 = mul nsw i32 %31, 34, !dbg !4214
  %48 = add nsw i32 %47, 221, !dbg !4215
    #dbg_value(i32 %48, !4028, !DIExpression(), !4196)
  br label %49, !dbg !4216

49:                                               ; preds = %39, %46, %41
  %50 = phi i32 [ 0, %39 ], [ %43, %41 ], [ %48, %46 ], !dbg !4196
    #dbg_value(i32 %50, !4028, !DIExpression(), !4196)
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %50, float noundef 0.000000e+00) #6, !dbg !4217
  %51 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !4218
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 152, !dbg !4219
  store float 0.000000e+00, ptr addrspace(271) %52, align 4, !dbg !4220
  %53 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !4221
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 156, !dbg !4222
  store float 0.000000e+00, ptr addrspace(271) %54, align 4, !dbg !4223
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 3836, !dbg !4224
  store float 0.000000e+00, ptr %55, align 4, !dbg !4225
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 3840, !dbg !4226
  store float 0.000000e+00, ptr %56, align 4, !dbg !4227
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 3844, !dbg !4228
  store float 0.000000e+00, ptr %57, align 4, !dbg !4229
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 3848, !dbg !4230
  store float 0.000000e+00, ptr %58, align 4, !dbg !4231
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 3852, !dbg !4232
  store float 0.000000e+00, ptr %59, align 4, !dbg !4233
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !4234
  %61 = load i32, ptr %60, align 4, !dbg !4236
  %62 = icmp eq i32 %61, 640, !dbg !4237
  %63 = load i32, ptr %30, align 4, !dbg !4238
  br i1 %62, label %64, label %66, !dbg !4239

64:                                               ; preds = %49
  %65 = or i32 %63, 4, !dbg !4240
  store i32 %65, ptr %30, align 4, !dbg !4242
  br label %66, !dbg !4243

66:                                               ; preds = %64, %49
  %67 = phi i32 [ %65, %64 ], [ %63, %49 ], !dbg !4238
  %68 = and i32 %67, 1, !dbg !4244
  %69 = icmp eq i32 %68, 0, !dbg !4245
  br i1 %69, label %604, label %70, !dbg !4246

70:                                               ; preds = %66
  tail call void @BtlSuper_SetupRushDamage(ptr noundef nonnull %0, i32 noundef %31, i32 noundef 0) #6, !dbg !4247
  %71 = tail call i32 @BtlAct_GetPrev(ptr noundef nonnull %0) #6, !dbg !4248
  %72 = add i32 %71, -283, !dbg !4249
  %73 = icmp ult i32 %72, 9, !dbg !4249
  br i1 %73, label %74, label %77, !dbg !4249

74:                                               ; preds = %70
  %75 = tail call i32 @BtlSuper_GetKiCost(ptr noundef nonnull %0, i32 noundef %31) #6, !dbg !4250
  %76 = sdiv i32 %75, 2, !dbg !4251
    #dbg_value(i32 %76, !4031, !DIExpression(), !4252)
    #dbg_value(ptr %0, !4036, !DIExpression(), !4252)
  tail call void @BtlMember_SpendKi(ptr noundef nonnull %0, i32 noundef %76, i32 noundef 1) #6, !dbg !4253
  br label %77, !dbg !4254

77:                                               ; preds = %70, %74
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 3760, !dbg !4255
  %79 = load i32, ptr %78, align 4, !dbg !4255
  %80 = icmp sgt i32 %79, -1, !dbg !4256
  br i1 %80, label %81, label %604, !dbg !4257

81:                                               ; preds = %77
  %82 = icmp eq i32 %79, 274, !dbg !4258
  br i1 %82, label %83, label %91, !dbg !4259

83:                                               ; preds = %81
  %84 = load i32, ptr %60, align 4, !dbg !4260
  %85 = icmp eq i32 %84, 449, !dbg !4261
  br i1 %85, label %86, label %91, !dbg !4262

86:                                               ; preds = %83
  %87 = tail call i32 @BtlSuper_GetType(ptr noundef nonnull %0, i32 noundef %31) #6, !dbg !4263
  %88 = icmp eq i32 %87, 7, !dbg !4264
  %89 = zext i1 %88 to i32, !dbg !4265
  %90 = load i32, ptr %78, align 4, !dbg !4266
  br label %91

91:                                               ; preds = %86, %83, %81
  %92 = phi i32 [ 274, %83 ], [ %79, %81 ], [ %90, %86 ], !dbg !4266
  %93 = phi i32 [ 0, %83 ], [ 0, %81 ], [ %89, %86 ], !dbg !4267
    #dbg_value(i32 %93, !4037, !DIExpression(), !4267)
  %94 = load i32, ptr %0, align 4, !dbg !4268
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 3764, !dbg !4269
  %96 = load i32, ptr %95, align 4, !dbg !4269
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 3768, !dbg !4270
  %98 = load i32, ptr %97, align 4, !dbg !4270
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 3772, !dbg !4271
  %100 = load i32, ptr %99, align 4, !dbg !4271
  tail call void @Port_ChangeRequestTechniqueObject(i32 noundef %94, i32 noundef %92, i32 noundef %96, i32 noundef %98, i32 noundef %100, i32 noundef %93) #6, !dbg !4272
  %101 = load i32, ptr %30, align 4, !dbg !4273
  %102 = or i32 %101, 2, !dbg !4274
  store i32 %102, ptr %30, align 4, !dbg !4275
  br label %604, !dbg !4276

103:                                              ; preds = %27, %29
  %104 = phi i32 [ %28, %27 ], [ %31, %29 ]
  %105 = phi ptr [ %10, %27 ], [ %30, %29 ]
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !4277
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !4278
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !4279
  %109 = addrspacecast ptr %108 to ptr addrspace(271), !dbg !4280
  %110 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4281
    #dbg_value(i32 %110, !4043, !DIExpression(), !4282)
    #dbg_value(ptr %0, !4045, !DIExpression(), !4282)
  %111 = tail call i32 @BtlAct_GetMotionLevel(ptr noundef nonnull %0, i32 noundef %110) #6, !dbg !4283
    #dbg_value(i32 %111, !4040, !DIExpression(), !4284)
  %112 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !4285
  %113 = icmp eq i32 %112, 0, !dbg !4287
  br i1 %113, label %123, label %114, !dbg !4288

114:                                              ; preds = %103
  %115 = icmp eq i32 %111, 0, !dbg !4289
  br i1 %115, label %116, label %120, !dbg !4292

116:                                              ; preds = %114
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 3808, !dbg !4293
  %118 = load i32, ptr %117, align 4, !dbg !4293
  %119 = icmp eq i32 %118, 0, !dbg !4294
  br i1 %119, label %123, label %120, !dbg !4295

120:                                              ; preds = %116, %114
  %121 = load i32, ptr %105, align 4, !dbg !4296
  %122 = and i32 %121, 1, !dbg !4298
  tail call void @BtlChar_RequestPlaceRelative(ptr noundef nonnull %0, i32 noundef %104, i32 noundef %111, i32 noundef %122) #6, !dbg !4299
  br label %123, !dbg !4300

123:                                              ; preds = %116, %120, %103
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !4301
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 3752, !dbg !4302
  %126 = load i32, ptr %125, align 4, !dbg !4302
  %127 = icmp eq i32 %111, %126, !dbg !4303
  br i1 %127, label %128, label %145, !dbg !4304

128:                                              ; preds = %123
  %129 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !4305
  %130 = icmp eq i32 %129, 0, !dbg !4306
  br i1 %130, label %394, label %131, !dbg !4307

131:                                              ; preds = %128
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !4308
  %133 = load i32, ptr %132, align 4, !dbg !4308
  %134 = tail call fastcc i32 @Port_RushLoaded(ptr noundef nonnull %0, i32 noundef %133, i32 noundef %111) #8, !dbg !4309
  %135 = icmp eq i32 %134, 0, !dbg !4310
  br i1 %135, label %394, label %136, !dbg !4311

136:                                              ; preds = %131
  %137 = load i32, ptr %105, align 4, !dbg !4312
  %138 = and i32 %137, 2, !dbg !4314
  %139 = icmp eq i32 %138, 0, !dbg !4315
  br i1 %139, label %142, label %140, !dbg !4316

140:                                              ; preds = %136
  %141 = load i32, ptr %0, align 4, !dbg !4317
  tail call void @BtlChange_SetReady(i32 noundef %141) #6, !dbg !4319
  br label %142, !dbg !4320

142:                                              ; preds = %140, %136
    #dbg_value(float 0.000000e+00, !4046, !DIExpression(), !4321)
  %143 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4322
  %144 = add nsw i32 %143, 1, !dbg !4323
    #dbg_value(i32 %144, !4054, !DIExpression(), !4321)
    #dbg_value(ptr %0, !4055, !DIExpression(), !4321)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %144, float noundef 0.000000e+00) #6, !dbg !4324
  br label %394, !dbg !4325

145:                                              ; preds = %123
  %146 = load i32, ptr %105, align 4, !dbg !4326
  %147 = and i32 %146, 4, !dbg !4327
  %148 = icmp eq i32 %147, 0, !dbg !4328
  br i1 %148, label %211, label %149, !dbg !4329

149:                                              ; preds = %145
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !4330
  %151 = load i32, ptr %150, align 4, !dbg !4330
  %152 = add nsw i32 %151, -1, !dbg !4331
  %153 = icmp slt i32 %111, %152, !dbg !4332
  br i1 %153, label %154, label %158, !dbg !4333

154:                                              ; preds = %149
    #dbg_value(float 0.000000e+00, !4056, !DIExpression(), !4334)
  %155 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4335
  %156 = add nsw i32 %155, 1, !dbg !4336
    #dbg_value(i32 %156, !4062, !DIExpression(), !4334)
    #dbg_value(ptr %0, !4063, !DIExpression(), !4334)
  %157 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef %156, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !4337
  br label %394, !dbg !4338

158:                                              ; preds = %149
  %159 = load i32, ptr addrspace(271) %107, align 4, !dbg !4339
  switch i32 %159, label %394 [
    i32 0, label %160
    i32 1, label %186
    i32 2, label %201
  ], !dbg !4340

160:                                              ; preds = %158
  %161 = and i32 %146, 1, !dbg !4341
  %162 = icmp eq i32 %161, 0, !dbg !4343
  br i1 %162, label %180, label %163, !dbg !4344

163:                                              ; preds = %160
  %164 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !4345
  %165 = icmp eq i32 %164, 0, !dbg !4346
  br i1 %165, label %180, label %166, !dbg !4347

166:                                              ; preds = %163
  tail call void @BtlAct_SetFormRandom(ptr noundef nonnull %0) #6, !dbg !4348
  %167 = load i32, ptr %0, align 4, !dbg !4350
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !4351
  %169 = load i32, ptr %168, align 4, !dbg !4351
  %170 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !4352
  %171 = load i32, ptr %170, align 4, !dbg !4352
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !4353
  %173 = load i32, ptr %172, align 4, !dbg !4353
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !4354
  %175 = load i32, ptr %174, align 4, !dbg !4354
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !4355
  %177 = load i32, ptr %176, align 4, !dbg !4355
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !4356
  %179 = load i32, ptr %178, align 4, !dbg !4356
  tail call void @BtlChange_RequestChara(i32 noundef %167, i32 noundef %169, i32 noundef %171, i32 noundef %173, i32 noundef %175, i32 noundef %177, i32 noundef %179) #6, !dbg !4357
  br label %180, !dbg !4358

180:                                              ; preds = %166, %163, %160
  %181 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !4359
  %182 = icmp eq i32 %181, 0, !dbg !4361
  br i1 %182, label %394, label %183, !dbg !4362

183:                                              ; preds = %180
  %184 = load i32, ptr addrspace(271) %107, align 4, !dbg !4363
  %185 = add nsw i32 %184, 1, !dbg !4365
  store i32 %185, ptr addrspace(271) %107, align 4, !dbg !4366
  br label %394, !dbg !4367

186:                                              ; preds = %158
  %187 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !4368
  %188 = load i32, ptr %187, align 4, !dbg !4368
  %189 = tail call fastcc i32 @Port_RushLoaded(ptr noundef nonnull %0, i32 noundef %188, i32 noundef %111) #8, !dbg !4369
  %190 = icmp eq i32 %189, 0, !dbg !4370
  br i1 %190, label %394, label %191, !dbg !4371

191:                                              ; preds = %186
  %192 = load i32, ptr %105, align 4, !dbg !4372
  %193 = and i32 %192, 1, !dbg !4373
  %194 = icmp eq i32 %193, 0, !dbg !4374
  br i1 %194, label %198, label %195, !dbg !4375

195:                                              ; preds = %191
  %196 = load i32, ptr %187, align 4, !dbg !4376
  tail call void @BtlChange_SetReady(i32 noundef %196) #6, !dbg !4377
    #dbg_value(float 0.000000e+00, !4064, !DIExpression(), !4378)
  %197 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4379
    #dbg_value(i32 %197, !4072, !DIExpression(), !4378)
    #dbg_value(ptr %0, !4073, !DIExpression(), !4378)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %197, float noundef 0.000000e+00) #6, !dbg !4380
  br label %198, !dbg !4381

198:                                              ; preds = %195, %191
  %199 = load i32, ptr addrspace(271) %107, align 4, !dbg !4382
  %200 = add nsw i32 %199, 1, !dbg !4383
  store i32 %200, ptr addrspace(271) %107, align 4, !dbg !4384
  br label %394, !dbg !4385

201:                                              ; preds = %158
  %202 = and i32 %146, 1, !dbg !4386
  %203 = icmp eq i32 %202, 0, !dbg !4388
  br i1 %203, label %209, label %204, !dbg !4389

204:                                              ; preds = %201
  %205 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !4390
  %206 = load i32, ptr %205, align 4, !dbg !4390
  tail call void @BtlChange_SetDone(i32 noundef %206) #6, !dbg !4392
  %207 = load i32, ptr %105, align 4, !dbg !4393
  %208 = and i32 %207, 1, !dbg !4394
  tail call void @BtlChar_RequestPlaceRelative(ptr noundef nonnull %0, i32 noundef %104, i32 noundef %111, i32 noundef %208) #6, !dbg !4395
  tail call void @BtlAnim_JumpToEnd(ptr noundef nonnull %0) #6, !dbg !4396
  br label %209, !dbg !4397

209:                                              ; preds = %204, %201
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !4398
  store i32 1, ptr %210, align 4, !dbg !4399
  br label %394, !dbg !4400

211:                                              ; preds = %145
    #dbg_value(i32 0, !4074, !DIExpression(), !4401)
    #dbg_value(i32 0, !4076, !DIExpression(), !4401)
  %212 = and i32 %146, 2, !dbg !4402
  %213 = icmp ne i32 %212, 0, !dbg !4404
  %214 = icmp slt i32 %126, %111
  %215 = select i1 %213, i1 %214, i1 false, !dbg !4405
  br i1 %215, label %216, label %237, !dbg !4405

216:                                              ; preds = %211
  %217 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !4406
  %218 = icmp eq i32 %217, 0, !dbg !4411
  br i1 %218, label %235, label %219, !dbg !4412

219:                                              ; preds = %216
  %220 = load i32, ptr %125, align 4, !dbg !4413
  %221 = add nsw i32 %220, 1, !dbg !4416
  %222 = icmp eq i32 %111, %221, !dbg !4417
  br i1 %222, label %223, label %231, !dbg !4418

223:                                              ; preds = %219
  %224 = load i32, ptr %0, align 4, !dbg !4419
  tail call void @BtlChange_SetDone(i32 noundef %224) #6, !dbg !4421
  %225 = load i32, ptr %124, align 4, !dbg !4422
  %226 = icmp eq i32 %225, 744, !dbg !4424
  br i1 %226, label %227, label %231, !dbg !4425

227:                                              ; preds = %223
  tail call void @BtlPartner_LinkToOwner(ptr noundef nonnull %0) #6, !dbg !4426
  %228 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 121) #6, !dbg !4428
  %229 = icmp eq i32 %228, 0, !dbg !4430
  br i1 %229, label %231, label %230, !dbg !4431

230:                                              ; preds = %227
  tail call void @BtlPartner_SetFlag80(ptr noundef nonnull %0, i32 noundef 1) #6, !dbg !4432
  br label %231, !dbg !4434

231:                                              ; preds = %223, %230, %227, %219
  %232 = load i32, ptr %125, align 4, !dbg !4435
  %233 = add i32 %111, 413, !dbg !4436
  %234 = sub i32 %233, %232, !dbg !4437
  tail call void @BtlPartner_PlayAnim(ptr noundef nonnull %0, i32 noundef %234) #6, !dbg !4438
  br label %235, !dbg !4439

235:                                              ; preds = %231, %216
  %236 = tail call i32 @BtlPartner_StepAnim(ptr noundef nonnull %0) #6, !dbg !4440
  br label %237, !dbg !4441

237:                                              ; preds = %235, %211
  %238 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !4442
  %239 = getelementptr inbounds nuw i8, ptr %0, i64 3804, !dbg !4443
  %240 = load i32, ptr %239, align 4, !dbg !4443
  %241 = icmp eq i32 %240, 0, !dbg !4444
  br i1 %241, label %307, label %242, !dbg !4445

242:                                              ; preds = %237
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 3756, !dbg !4446
  %244 = load i32, ptr %243, align 4, !dbg !4446
  %245 = icmp eq i32 %244, %111, !dbg !4447
  br i1 %245, label %246, label %307, !dbg !4448

246:                                              ; preds = %242
  %247 = getelementptr inbounds nuw i8, ptr %0, i64 3736, !dbg !4449
  %248 = load i32, ptr %247, align 4, !dbg !4449
  %249 = tail call i32 @Port_StoryClothesProtected(i32 noundef %248) #6, !dbg !4450
  %250 = icmp eq i32 %249, 0, !dbg !4451
  br i1 %250, label %251, label %307, !dbg !4452

251:                                              ; preds = %246
  %252 = load i32, ptr addrspace(271) %109, align 4, !dbg !4453
  switch i32 %252, label %307 [
    i32 0, label %253
    i32 1, label %280
    i32 2, label %294
    i32 3, label %306
  ], !dbg !4454

253:                                              ; preds = %251
  %254 = load i32, ptr %105, align 4, !dbg !4455
  %255 = and i32 %254, 1, !dbg !4457
  %256 = icmp eq i32 %255, 0, !dbg !4458
  br i1 %256, label %257, label %274, !dbg !4459

257:                                              ; preds = %253
  %258 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !4460
  %259 = icmp eq i32 %258, 0, !dbg !4461
  br i1 %259, label %274, label %260, !dbg !4462

260:                                              ; preds = %257
  tail call void @BtlAct_SetFormCurrent(ptr noundef nonnull %0) #6, !dbg !4463
  %261 = load i32, ptr %0, align 4, !dbg !4465
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !4466
  %263 = load i32, ptr %262, align 4, !dbg !4466
  %264 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !4467
  %265 = load i32, ptr %264, align 4, !dbg !4467
  %266 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !4468
  %267 = load i32, ptr %266, align 4, !dbg !4468
  %268 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !4469
  %269 = load i32, ptr %268, align 4, !dbg !4469
  %270 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !4470
  %271 = load i32, ptr %270, align 4, !dbg !4470
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !4471
  %273 = load i32, ptr %272, align 4, !dbg !4471
  tail call void @BtlChange_RequestChara(i32 noundef %261, i32 noundef %263, i32 noundef %265, i32 noundef %267, i32 noundef %269, i32 noundef %271, i32 noundef %273) #6, !dbg !4472
  br label %274, !dbg !4473

274:                                              ; preds = %260, %257, %253
  %275 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 49) #6, !dbg !4474
  %276 = icmp eq i32 %275, 0, !dbg !4476
  br i1 %276, label %307, label %277, !dbg !4477

277:                                              ; preds = %274
  %278 = load i32, ptr addrspace(271) %109, align 4, !dbg !4478
  %279 = add nsw i32 %278, 1, !dbg !4480
  store i32 %279, ptr addrspace(271) %109, align 4, !dbg !4481
  br label %307, !dbg !4482

280:                                              ; preds = %251
  %281 = load i32, ptr %247, align 4, !dbg !4483
  %282 = tail call fastcc i32 @Port_RushLoaded(ptr noundef nonnull %0, i32 noundef %281, i32 noundef %111) #8, !dbg !4484
  %283 = icmp eq i32 %282, 0, !dbg !4485
  br i1 %283, label %307, label %284, !dbg !4486

284:                                              ; preds = %280
  %285 = load i32, ptr %105, align 4, !dbg !4487
  %286 = and i32 %285, 1, !dbg !4488
  %287 = icmp eq i32 %286, 0, !dbg !4489
  br i1 %287, label %288, label %291, !dbg !4490

288:                                              ; preds = %284
  tail call void @BtlChar_ResetUnk1310(ptr noundef nonnull %0) #6, !dbg !4491
  %289 = load i32, ptr %247, align 4, !dbg !4492
  tail call void @BtlChange_SetReady(i32 noundef %289) #6, !dbg !4493
    #dbg_value(float 0.000000e+00, !4077, !DIExpression(), !4494)
  %290 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4495
    #dbg_value(i32 %290, !4086, !DIExpression(), !4494)
    #dbg_value(ptr %0, !4087, !DIExpression(), !4494)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %290, float noundef 0.000000e+00) #6, !dbg !4496
  br label %291, !dbg !4497

291:                                              ; preds = %288, %284
  %292 = load i32, ptr addrspace(271) %109, align 4, !dbg !4498
  %293 = add nsw i32 %292, 1, !dbg !4499
  store i32 %293, ptr addrspace(271) %109, align 4, !dbg !4500
  br label %307, !dbg !4501

294:                                              ; preds = %251
  %295 = load i32, ptr %105, align 4, !dbg !4502
  %296 = and i32 %295, 1, !dbg !4504
  %297 = icmp eq i32 %296, 0, !dbg !4505
  br i1 %297, label %298, label %304, !dbg !4506

298:                                              ; preds = %294
  %299 = load i32, ptr %247, align 4, !dbg !4507
  tail call void @BtlChange_SetDone(i32 noundef %299) #6, !dbg !4509
  %300 = load i32, ptr %105, align 4, !dbg !4510
  %301 = and i32 %300, 1, !dbg !4511
  tail call void @BtlChar_RequestPlaceRelative(ptr noundef nonnull %0, i32 noundef %104, i32 noundef %111, i32 noundef %301) #6, !dbg !4512
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #6, !dbg !4513
  tail call void @BtlAnim_JumpToEnd(ptr noundef nonnull %0) #6, !dbg !4514
  %302 = load i32, ptr addrspace(271) %109, align 4, !dbg !4515
  %303 = add nsw i32 %302, 1, !dbg !4516
  br label %304, !dbg !4517

304:                                              ; preds = %298, %294
  %305 = phi i32 [ %303, %298 ], [ 3, %294 ], !dbg !4515
  store i32 %305, ptr addrspace(271) %109, align 4, !dbg !4518
  br label %307, !dbg !4519

306:                                              ; preds = %251
    #dbg_value(i32 1, !4076, !DIExpression(), !4401)
  br label %307, !dbg !4520

307:                                              ; preds = %237, %242, %246, %304, %306, %251, %277, %274, %291, %280
  %308 = phi i1 [ true, %306 ], [ false, %251 ], [ false, %277 ], [ false, %274 ], [ false, %291 ], [ false, %280 ], [ false, %304 ], [ true, %246 ], [ true, %242 ], [ true, %237 ], !dbg !4401
    #dbg_value(i32 poison, !4076, !DIExpression(), !4401)
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 3800, !dbg !4521
  %310 = load i32, ptr %309, align 4, !dbg !4521
  %311 = icmp eq i32 %310, 0, !dbg !4522
  br i1 %311, label %378, label %312, !dbg !4523

312:                                              ; preds = %307
  %313 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !4524
  %314 = load i32, ptr %313, align 4, !dbg !4524
  %315 = add nsw i32 %314, -1, !dbg !4525
  %316 = icmp eq i32 %315, %111, !dbg !4526
  br i1 %316, label %317, label %378, !dbg !4527

317:                                              ; preds = %312
  %318 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !4528
  %319 = load i32, ptr %318, align 4, !dbg !4528
  %320 = tail call i32 @Port_StoryClothesProtected(i32 noundef %319) #6, !dbg !4529
  %321 = icmp eq i32 %320, 0, !dbg !4530
  br i1 %321, label %322, label %378, !dbg !4531

322:                                              ; preds = %317
  %323 = load i32, ptr addrspace(271) %107, align 4, !dbg !4532
  switch i32 %323, label %378 [
    i32 0, label %324
    i32 1, label %351
    i32 2, label %365
    i32 3, label %377
  ], !dbg !4533

324:                                              ; preds = %322
  %325 = load i32, ptr %105, align 4, !dbg !4534
  %326 = and i32 %325, 1, !dbg !4536
  %327 = icmp eq i32 %326, 0, !dbg !4537
  br i1 %327, label %345, label %328, !dbg !4538

328:                                              ; preds = %324
  %329 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #6, !dbg !4539
  %330 = icmp eq i32 %329, 0, !dbg !4540
  br i1 %330, label %345, label %331, !dbg !4541

331:                                              ; preds = %328
  tail call void @BtlAct_SetFormCurrent(ptr noundef nonnull %0) #6, !dbg !4542
  %332 = load i32, ptr %0, align 4, !dbg !4544
  %333 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !4545
  %334 = load i32, ptr %333, align 4, !dbg !4545
  %335 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !4546
  %336 = load i32, ptr %335, align 4, !dbg !4546
  %337 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !4547
  %338 = load i32, ptr %337, align 4, !dbg !4547
  %339 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !4548
  %340 = load i32, ptr %339, align 4, !dbg !4548
  %341 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !4549
  %342 = load i32, ptr %341, align 4, !dbg !4549
  %343 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !4550
  %344 = load i32, ptr %343, align 4, !dbg !4550
  tail call void @BtlChange_RequestChara(i32 noundef %332, i32 noundef %334, i32 noundef %336, i32 noundef %338, i32 noundef %340, i32 noundef %342, i32 noundef %344) #6, !dbg !4551
  br label %345, !dbg !4552

345:                                              ; preds = %331, %328, %324
  %346 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 49) #6, !dbg !4553
  %347 = icmp eq i32 %346, 0, !dbg !4555
  br i1 %347, label %378, label %348, !dbg !4556

348:                                              ; preds = %345
  %349 = load i32, ptr addrspace(271) %107, align 4, !dbg !4557
  %350 = add nsw i32 %349, 1, !dbg !4559
  store i32 %350, ptr addrspace(271) %107, align 4, !dbg !4560
  br label %378, !dbg !4561

351:                                              ; preds = %322
  %352 = load i32, ptr %318, align 4, !dbg !4562
  %353 = tail call fastcc i32 @Port_RushLoaded(ptr noundef nonnull %0, i32 noundef %352, i32 noundef %111) #8, !dbg !4563
  %354 = icmp eq i32 %353, 0, !dbg !4564
  br i1 %354, label %378, label %355, !dbg !4565

355:                                              ; preds = %351
  %356 = load i32, ptr %105, align 4, !dbg !4566
  %357 = and i32 %356, 1, !dbg !4567
  %358 = icmp eq i32 %357, 0, !dbg !4568
  br i1 %358, label %362, label %359, !dbg !4569

359:                                              ; preds = %355
  tail call void @BtlChar_ResetUnk1310(ptr noundef nonnull %0) #6, !dbg !4570
  %360 = load i32, ptr %318, align 4, !dbg !4571
  tail call void @BtlChange_SetReady(i32 noundef %360) #6, !dbg !4572
    #dbg_value(float 0.000000e+00, !4088, !DIExpression(), !4573)
  %361 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4574
    #dbg_value(i32 %361, !4097, !DIExpression(), !4573)
    #dbg_value(ptr %0, !4098, !DIExpression(), !4573)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %361, float noundef 0.000000e+00) #6, !dbg !4575
  br label %362, !dbg !4576

362:                                              ; preds = %359, %355
  %363 = load i32, ptr addrspace(271) %107, align 4, !dbg !4577
  %364 = add nsw i32 %363, 1, !dbg !4578
  store i32 %364, ptr addrspace(271) %107, align 4, !dbg !4579
  br label %378, !dbg !4580

365:                                              ; preds = %322
  %366 = load i32, ptr %105, align 4, !dbg !4581
  %367 = and i32 %366, 1, !dbg !4583
  %368 = icmp eq i32 %367, 0, !dbg !4584
  br i1 %368, label %375, label %369, !dbg !4585

369:                                              ; preds = %365
  %370 = load i32, ptr %318, align 4, !dbg !4586
  tail call void @BtlChange_SetDone(i32 noundef %370) #6, !dbg !4588
  %371 = load i32, ptr %105, align 4, !dbg !4589
  %372 = and i32 %371, 1, !dbg !4590
  tail call void @BtlChar_RequestPlaceRelative(ptr noundef nonnull %0, i32 noundef %104, i32 noundef %111, i32 noundef %372) #6, !dbg !4591
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #6, !dbg !4592
  tail call void @BtlAnim_JumpToEnd(ptr noundef nonnull %0) #6, !dbg !4593
  %373 = load i32, ptr addrspace(271) %107, align 4, !dbg !4594
  %374 = add nsw i32 %373, 1, !dbg !4595
  br label %375, !dbg !4596

375:                                              ; preds = %369, %365
  %376 = phi i32 [ %374, %369 ], [ 3, %365 ], !dbg !4594
  store i32 %376, ptr addrspace(271) %107, align 4, !dbg !4597
  br label %378, !dbg !4598

377:                                              ; preds = %322
    #dbg_value(i32 1, !4074, !DIExpression(), !4401)
  br label %378, !dbg !4599

378:                                              ; preds = %307, %312, %317, %375, %377, %322, %348, %345, %362, %351
  %379 = phi i1 [ true, %377 ], [ false, %322 ], [ false, %348 ], [ false, %345 ], [ false, %362 ], [ false, %351 ], [ false, %375 ], [ true, %317 ], [ true, %312 ], [ true, %307 ], !dbg !4401
    #dbg_value(i32 poison, !4074, !DIExpression(), !4401)
  %380 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 49) #6, !dbg !4600
  %381 = icmp ne i32 %380, 0, !dbg !4601
  %382 = and i1 %379, %381, !dbg !4602
  %383 = and i1 %308, %382, !dbg !4602
  br i1 %383, label %384, label %394, !dbg !4602

384:                                              ; preds = %378
  %385 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !4603
  %386 = load i32, ptr %385, align 4, !dbg !4603
  %387 = add nsw i32 %386, -1, !dbg !4604
  %388 = icmp slt i32 %111, %387, !dbg !4605
  br i1 %388, label %389, label %392, !dbg !4606

389:                                              ; preds = %384
    #dbg_value(float 0.000000e+00, !4099, !DIExpression(), !4607)
  %390 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #6, !dbg !4608
  %391 = add nsw i32 %390, 1, !dbg !4609
    #dbg_value(i32 %391, !4105, !DIExpression(), !4607)
    #dbg_value(ptr %0, !4106, !DIExpression(), !4607)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %391, float noundef 0.000000e+00) #6, !dbg !4610
  br label %394, !dbg !4611

392:                                              ; preds = %384
  %393 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !4612
  store i32 1, ptr %393, align 4, !dbg !4614
  br label %394

394:                                              ; preds = %378, %392, %389, %209, %158, %183, %180, %198, %186, %154, %128, %142, %131
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !4615
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #6, !dbg !4616
    #dbg_value(ptr %0, !499, !DIExpression(), !4617)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #6, !dbg !4619
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 26) #6, !dbg !4620
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 63) #6, !dbg !4621
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 187) #6, !dbg !4622
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #6, !dbg !4623
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 24) #6, !dbg !4624
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #6, !dbg !4625
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #6, !dbg !4626
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #6, !dbg !4627
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #6, !dbg !4628
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #6, !dbg !4629
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #6, !dbg !4630
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 9) #6, !dbg !4631
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 310) #6, !dbg !4632
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 88) #6, !dbg !4633
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 59) #6, !dbg !4634
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 27) #6, !dbg !4635
  %395 = load i32, ptr %124, align 4, !dbg !4636
  %396 = icmp eq i32 %395, 740, !dbg !4638
  %397 = icmp eq i32 %111, 0
  %398 = select i1 %396, i1 %397, i1 false, !dbg !4639
  br i1 %398, label %399, label %400, !dbg !4639

399:                                              ; preds = %394
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 315) #6, !dbg !4640
  br label %400, !dbg !4642

400:                                              ; preds = %399, %394
  %401 = load i32, ptr %105, align 4, !dbg !4643
  %402 = and i32 %401, 1, !dbg !4644
  %403 = icmp eq i32 %402, 0, !dbg !4645
  br i1 %403, label %428, label %404, !dbg !4646

404:                                              ; preds = %400
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 139) #6, !dbg !4647
  %405 = tail call i32 @BtlSuper_GetUnk223(ptr noundef nonnull %0, i32 noundef %104) #6, !dbg !4649
  %406 = icmp slt i32 %111, %405, !dbg !4651
  br i1 %406, label %407, label %408, !dbg !4652

407:                                              ; preds = %404
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 17) #6, !dbg !4653
  br label %408, !dbg !4655

408:                                              ; preds = %407, %404
  %409 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef nonnull %0, i32 noundef %104) #6, !dbg !4656
  %410 = and i32 %409, 536870912, !dbg !4658
  %411 = icmp eq i32 %410, 0, !dbg !4659
  br i1 %411, label %413, label %412, !dbg !4660

412:                                              ; preds = %408
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !4661
  br label %413, !dbg !4663

413:                                              ; preds = %412, %408
  %414 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %104) #6, !dbg !4664
  %415 = and i32 %414, 536870912, !dbg !4666
  %416 = icmp eq i32 %415, 0, !dbg !4667
  br i1 %416, label %418, label %417, !dbg !4668

417:                                              ; preds = %413
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 315) #6, !dbg !4669
  br label %418, !dbg !4671

418:                                              ; preds = %417, %413
  %419 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %104) #6, !dbg !4672
  %420 = and i32 %419, 8, !dbg !4674
  %421 = icmp eq i32 %420, 0, !dbg !4675
  br i1 %421, label %423, label %422, !dbg !4676

422:                                              ; preds = %418
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 316) #6, !dbg !4677
  br label %423, !dbg !4679

423:                                              ; preds = %422, %418
  %424 = load i32, ptr %105, align 4, !dbg !4680
  %425 = and i32 %424, 4, !dbg !4682
  %426 = icmp eq i32 %425, 0, !dbg !4683
  br i1 %426, label %435, label %427, !dbg !4684

427:                                              ; preds = %423
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 166) #6, !dbg !4685
  br label %435, !dbg !4687

428:                                              ; preds = %400
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 151) #6, !dbg !4688
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #6, !dbg !4689
    #dbg_value(i32 %104, !4107, !DIExpression(), !4690)
  %429 = tail call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #6, !dbg !4691
  %430 = tail call ptr @BtlChar_Get(i32 noundef %429) #6, !dbg !4692
    #dbg_value(ptr %430, !4112, !DIExpression(), !4690)
  %431 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %430, i32 noundef %104) #6, !dbg !4693
  %432 = and i32 %431, 1073741824, !dbg !4694
  %433 = icmp eq i32 %432, 0, !dbg !4695
  br i1 %433, label %435, label %434, !dbg !4696

434:                                              ; preds = %428
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !4697
  br label %435, !dbg !4699

435:                                              ; preds = %428, %434, %423, %427
  %436 = load i32, ptr %105, align 4, !dbg !4700
  %437 = and i32 %436, 1, !dbg !4702
  %438 = icmp eq i32 %437, 0, !dbg !4703
  br i1 %438, label %439, label %447, !dbg !4704

439:                                              ; preds = %435
  %440 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !4705
  %441 = load i32, ptr %440, align 4, !dbg !4705
  %442 = add nsw i32 %441, -2, !dbg !4706
  %443 = icmp eq i32 %111, %442, !dbg !4707
  br i1 %443, label %444, label %447, !dbg !4708

444:                                              ; preds = %439
  %445 = load i32, ptr %0, align 4, !dbg !4709
  tail call void @Port_StoryYamchaWarning(i32 noundef %445) #6, !dbg !4711
  %446 = load i32, ptr %105, align 4, !dbg !4712
  br label %447, !dbg !4714

447:                                              ; preds = %444, %439, %435
  %448 = phi i32 [ %446, %444 ], [ %436, %439 ], [ %436, %435 ], !dbg !4712
  %449 = and i32 %448, 1, !dbg !4715
  %450 = icmp eq i32 %449, 0, !dbg !4716
  br i1 %450, label %451, label %458, !dbg !4717

451:                                              ; preds = %447
  %452 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !4718
  %453 = load i32, ptr %452, align 4, !dbg !4718
  %454 = add nsw i32 %453, -1, !dbg !4719
  %455 = icmp eq i32 %111, %454, !dbg !4720
  br i1 %455, label %456, label %458, !dbg !4721

456:                                              ; preds = %451
  %457 = load i32, ptr %0, align 4, !dbg !4722
  tail call void @Port_StoryYamchaFinalShot(i32 noundef %457) #6, !dbg !4724
  br label %458, !dbg !4725

458:                                              ; preds = %456, %451, %447
  %459 = tail call float @BtlAnim_GetFrame(ptr noundef nonnull %0) #6, !dbg !4726
  %460 = getelementptr inbounds nuw i8, ptr %0, i64 3836, !dbg !4727
  %461 = sext i32 %111 to i64, !dbg !4728
  %462 = getelementptr inbounds float, ptr %460, i64 %461, !dbg !4728
  store float %459, ptr %462, align 4, !dbg !4729
  %463 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !4730
  %464 = load i32, ptr %463, align 4, !dbg !4730
  %465 = icmp eq i32 %464, 0, !dbg !4731
  br i1 %465, label %604, label %466, !dbg !4732

466:                                              ; preds = %458
  %467 = load i32, ptr %105, align 4, !dbg !4733
  %468 = and i32 %467, 1, !dbg !4734
  %469 = icmp eq i32 %468, 0, !dbg !4735
  br i1 %469, label %604, label %470, !dbg !4736

470:                                              ; preds = %466
  %471 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %104) #6, !dbg !4737
  %472 = and i32 %471, 8192, !dbg !4738
  %473 = icmp eq i32 %472, 0, !dbg !4739
  br i1 %473, label %604, label %474, !dbg !4740

474:                                              ; preds = %470
  %475 = tail call ptr addrspace(271) @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #6, !dbg !4741
  %476 = load i32, ptr addrspace(271) %475, align 4, !dbg !4742
  %477 = add nsw i32 %476, -1, !dbg !4743
    #dbg_value(i32 %477, !4113, !DIExpression(), !4744)
    #dbg_value(ptr %0, !4117, !DIExpression(), !4744)
  tail call void @BtlMember_Damage(ptr noundef nonnull %0, i32 noundef %477, i32 noundef 91) #6, !dbg !4745
  %478 = tail call ptr addrspace(271) @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #6, !dbg !4746
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %478, i32 76, !dbg !4747
  %480 = getelementptr inbounds i32, ptr addrspace(271) %479, i32 %104, !dbg !4746
  %481 = load i32, ptr addrspace(271) %480, align 4, !dbg !4748
  %482 = add nsw i32 %481, 1, !dbg !4749
  store i32 %482, ptr addrspace(271) %480, align 4, !dbg !4750
  br label %604, !dbg !4751

483:                                              ; preds = %29
  %484 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !4752
  %485 = load i32, ptr %484, align 4, !dbg !4752
  %486 = icmp eq i32 %485, 0, !dbg !4753
  br i1 %486, label %604, label %487, !dbg !4754

487:                                              ; preds = %483
  %488 = load i32, ptr %30, align 4, !dbg !4755
  %489 = and i32 %488, 1, !dbg !4757
  %490 = icmp eq i32 %489, 0, !dbg !4758
  br i1 %490, label %491, label %494, !dbg !4759

491:                                              ; preds = %487
  %492 = load i32, ptr %0, align 4, !dbg !4760
  tail call void @Port_StoryYamchaCinematicEnd(i32 noundef %492) #6, !dbg !4762
  %493 = load i32, ptr %30, align 4, !dbg !4763
  br label %494, !dbg !4764

494:                                              ; preds = %491, %487
  %495 = phi i32 [ %493, %491 ], [ %488, %487 ], !dbg !4763
  %496 = and i32 %495, 1, !dbg !4765
  %497 = icmp eq i32 %496, 0, !dbg !4766
  br i1 %497, label %505, label %498, !dbg !4767

498:                                              ; preds = %494
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 140) #6, !dbg !4768
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 51) #6, !dbg !4770
  tail call void @BtlChar_AddStageTimer(float noundef 3.000000e+00) #6, !dbg !4771
    #dbg_value(ptr %0, !1391, !DIExpression(), !4772)
    #dbg_value(i32 %31, !1392, !DIExpression(), !4772)
  %499 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %31) #6, !dbg !4774
  %500 = and i32 %499, 16384, !dbg !4775
  %501 = icmp eq i32 %500, 0, !dbg !4776
  br i1 %501, label %503, label %502, !dbg !4777

502:                                              ; preds = %498
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !4778
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !4779
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !4780
  br label %503, !dbg !4781

503:                                              ; preds = %498, %502
  %504 = phi i32 [ 217, %502 ], [ 11, %498 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %504) #6, !dbg !4782
  br label %604, !dbg !4783

505:                                              ; preds = %494
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 51) #6, !dbg !4784
  %506 = getelementptr inbounds nuw i8, ptr %0, i64 3780, !dbg !4785
  %507 = load i32, ptr %506, align 4, !dbg !4785
  %508 = icmp eq i32 %507, 0, !dbg !4786
  br i1 %508, label %510, label %509, !dbg !4787

509:                                              ; preds = %505
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #6, !dbg !4788
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #6, !dbg !4790
  br label %604, !dbg !4791

510:                                              ; preds = %505
  %511 = getelementptr inbounds nuw i8, ptr %0, i64 3792, !dbg !4792
  %512 = load i32, ptr %511, align 4, !dbg !4792
  %513 = icmp eq i32 %512, 0, !dbg !4793
  br i1 %513, label %518, label %514, !dbg !4794

514:                                              ; preds = %510
  %515 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %0) #6, !dbg !4795
  %516 = icmp eq i32 %515, 0, !dbg !4796
  br i1 %516, label %518, label %517, !dbg !4797

517:                                              ; preds = %514
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 235) #6, !dbg !4798
  br label %604, !dbg !4800

518:                                              ; preds = %514, %510
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !4801
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !4802
  %519 = getelementptr inbounds nuw i8, ptr %0, i64 3748, !dbg !4803
  %520 = load i32, ptr %519, align 4, !dbg !4803
  %521 = tail call i32 @BtlAct_GetLandingAction(ptr noundef nonnull %0, i32 noundef %31, i32 noundef %520) #6, !dbg !4804
    #dbg_value(i32 %521, !4118, !DIExpression(), !4805)
  %522 = getelementptr inbounds nuw i8, ptr %0, i64 3776, !dbg !4806
  %523 = load i32, ptr %522, align 4, !dbg !4806
  %524 = icmp eq i32 %523, 0, !dbg !4807
  br i1 %524, label %547, label %525, !dbg !4808

525:                                              ; preds = %518
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 148) #6, !dbg !4809
  %526 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !4810
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 20, !dbg !4811
  %528 = load float, ptr addrspace(271) %527, align 4, !dbg !4812
    #dbg_value(float %528, !4128, !DIExpression(), !4813)
  %529 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !4814
  %530 = load float, ptr %529, align 4, !dbg !4815
    #dbg_value(float %530, !4131, !DIExpression(), !4813)
  %531 = getelementptr inbounds nuw i8, ptr %0, i64 3828, !dbg !4816
  %532 = load float, ptr %531, align 4, !dbg !4817
    #dbg_value(float %532, !4132, !DIExpression(), !4813)
  %533 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !4818
  %534 = load i32, ptr %533, align 4, !dbg !4818
  %535 = icmp eq i32 %534, 0, !dbg !4820
  %536 = fadd float %528, %530, !dbg !4821
  %537 = tail call float @BtlUtil_WrapAngle(float noundef %536) #6, !dbg !4821
  br i1 %535, label %541, label %538, !dbg !4822

538:                                              ; preds = %525
  %539 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !4823
  store float %537, ptr %539, align 4, !dbg !4825
  %540 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !4826
  store float %532, ptr %540, align 4, !dbg !4827
  br label %560, !dbg !4828

541:                                              ; preds = %525
  %542 = fadd float %537, 0x400921FB40000000, !dbg !4829
  %543 = tail call float @BtlUtil_WrapAngle(float noundef %542) #6, !dbg !4831
  %544 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !4832
  store float %543, ptr %544, align 4, !dbg !4833
  %545 = fneg float %532, !dbg !4834
  %546 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !4835
  store float %545, ptr %546, align 4, !dbg !4836
  br label %560

547:                                              ; preds = %518
  %548 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !4837
  %549 = load i32, ptr %548, align 4, !dbg !4837
  %550 = icmp eq i32 %549, 0, !dbg !4838
  br i1 %550, label %560, label %551, !dbg !4839

551:                                              ; preds = %547
  %552 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !4840
  %553 = getelementptr inbounds nuw i8, ptr addrspace(271) %552, i32 148, !dbg !4841
  %554 = load float, ptr addrspace(271) %553, align 4, !dbg !4841
  %555 = fadd float %554, 0x400921FB40000000, !dbg !4842
  %556 = tail call float @BtlUtil_WrapAngle(float noundef %555) #6, !dbg !4843
    #dbg_value(float %556, !4133, !DIExpression(), !4844)
  %557 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !4845
  %558 = getelementptr inbounds nuw i8, ptr addrspace(271) %557, i32 144, !dbg !4846
  %559 = load float, ptr addrspace(271) %558, align 4, !dbg !4847
    #dbg_value(float %559, !4137, !DIExpression(), !4848)
    #dbg_value(float %556, !4139, !DIExpression(), !4848)
    #dbg_value(ptr %0, !4140, !DIExpression(), !4848)
  tail call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %556, float noundef %559) #6, !dbg !4849
  br label %560, !dbg !4850

560:                                              ; preds = %538, %541, %547, %551
  %561 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !4851
  %562 = load i32, ptr %561, align 4, !dbg !4851
  %563 = icmp eq i32 %562, 0, !dbg !4853
  br i1 %563, label %565, label %564, !dbg !4854

564:                                              ; preds = %560
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !4855
  br label %565, !dbg !4857

565:                                              ; preds = %564, %560
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %521) #6, !dbg !4858
  br label %604

566:                                              ; preds = %29
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 55) #6, !dbg !4859
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 205) #6, !dbg !4860
  %567 = load i32, ptr %30, align 4, !dbg !4861
  %568 = and i32 %567, 1, !dbg !4862
  %569 = icmp eq i32 %568, 0, !dbg !4863
  br i1 %569, label %604, label %570, !dbg !4864

570:                                              ; preds = %566
    #dbg_value(i32 0, !4141, !DIExpression(), !4865)
  %571 = tail call i32 @BtlSuper_GetId(ptr noundef nonnull %0, i32 noundef %31) #6, !dbg !4866
    #dbg_value(i32 %571, !4146, !DIExpression(), !4867)
  %572 = tail call i32 @Port_LocalCinematicsEnabled() #6, !dbg !4868
  %573 = icmp eq i32 %572, 0, !dbg !4869
  br i1 %573, label %585, label %574, !dbg !4870

574:                                              ; preds = %570
  switch i32 %571, label %585 [
    i32 698, label %575
    i32 614, label %575
  ], !dbg !4871

575:                                              ; preds = %574, %574
  %576 = tail call float @BtlAct_GetHeight(ptr noundef nonnull %0) #6, !dbg !4872
  %577 = fcmp ogt float %576, 5.000000e+00, !dbg !4873
  br i1 %577, label %578, label %585, !dbg !4874

578:                                              ; preds = %575
    #dbg_value(i32 1, !4141, !DIExpression(), !4865)
  %579 = tail call float @BtlAct_GetHeight(ptr noundef nonnull %0) #6, !dbg !4875
  %580 = fmul float %579, 1.000000e+02, !dbg !4876
  %581 = fptosi float %580 to i32, !dbg !4877
    #dbg_value(i32 %581, !4149, !DIExpression(), !4878)
    #dbg_value(i32 %571, !4153, !DIExpression(), !4878)
  %582 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4879
  %583 = load i32, ptr %582, align 4, !dbg !4880
    #dbg_value(i32 %583, !4154, !DIExpression(), !4878)
  %584 = load i32, ptr @gGsFrame, align 4, !dbg !4881
    #dbg_value(i32 %584, !4155, !DIExpression(), !4878)
    #dbg_value(ptr @.str, !4156, !DIExpression(), !4878)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %584, i32 noundef %583, i32 noundef %571, i32 noundef %581) #6, !dbg !4882
  br label %585, !dbg !4883

585:                                              ; preds = %574, %578, %575, %570
  %586 = phi i1 [ true, %578 ], [ false, %575 ], [ false, %574 ], [ false, %570 ], !dbg !4865
    #dbg_value(i32 poison, !4141, !DIExpression(), !4865)
  tail call void @BtlSuper_Leave(ptr noundef nonnull %0, i32 noundef %31) #6, !dbg !4884
  %587 = getelementptr inbounds nuw i8, ptr %0, i64 3820, !dbg !4885
  %588 = load i32, ptr %587, align 4, !dbg !4885
  %589 = icmp eq i32 %588, 0, !dbg !4886
  %590 = or i1 %586, %589, !dbg !4887
  br i1 %590, label %597, label %591, !dbg !4887

591:                                              ; preds = %585
  %592 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !4888
    #dbg_value(ptr addrspace(271) %592, !4158, !DIExpression(), !4889)
  %593 = tail call float @BtlAct_GetHeight(ptr noundef nonnull %0) #6, !dbg !4890
  %594 = getelementptr inbounds nuw i8, ptr addrspace(271) %592, i32 4, !dbg !4891
  %595 = load float, ptr addrspace(271) %594, align 4, !dbg !4892
  %596 = fadd float %593, %595, !dbg !4893
  store float %596, ptr addrspace(271) %594, align 4, !dbg !4894
  br label %598, !dbg !4895

597:                                              ; preds = %585
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #6, !dbg !4896
  br label %598

598:                                              ; preds = %597, %591
  %599 = load i32, ptr %30, align 4, !dbg !4898
  %600 = and i32 %599, 2, !dbg !4900
  %601 = icmp eq i32 %600, 0, !dbg !4901
  br i1 %601, label %603, label %602, !dbg !4902

602:                                              ; preds = %598
  tail call void @BtlPartner_Release(ptr noundef nonnull %0) #6, !dbg !4903
  br label %603, !dbg !4905

603:                                              ; preds = %602, %598
  tail call void @BtlChar_AddStageTimer(float noundef 3.000000e+00) #6, !dbg !4906
  br label %604, !dbg !4907

604:                                              ; preds = %503, %517, %565, %509, %483, %474, %470, %466, %458, %77, %91, %66, %29, %566, %603
  ret void, !dbg !4908
}

; Function Attrs: noimplicitfloat
declare !dbg !4909 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4910 dso_local void @Port_LocalCinematicBegin(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4911 dso_local i32 @BtlSuper_GetType(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4912 dso_local void @Port_ChangeRequestTechniqueObject(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4915 dso_local void @BtlChar_RequestPlaceRelative(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Port_RushLoaded(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) unnamed_addr #0 !dbg !4916 {
    #dbg_value(ptr %0, !4918, !DIExpression(), !4927)
    #dbg_value(i32 %1, !4919, !DIExpression(), !4927)
    #dbg_value(i32 %2, !4920, !DIExpression(), !4927)
  %4 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %1) #6, !dbg !4928
  %5 = icmp eq i32 %4, 0, !dbg !4930
  br i1 %5, label %6, label %24, !dbg !4931

6:                                                ; preds = %3
  %7 = tail call i32 @BtlChar_GetCount() #6, !dbg !4932
  %8 = icmp slt i32 %7, 3, !dbg !4934
  br i1 %8, label %24, label %9, !dbg !4935

9:                                                ; preds = %6
  %10 = load i32, ptr %0, align 4, !dbg !4936
  %11 = icmp eq i32 %1, %10, !dbg !4937
  br i1 %11, label %24, label %12, !dbg !4938

12:                                               ; preds = %9
  %13 = tail call i32 @BtlChar_GetCount() #6, !dbg !4939
  %14 = icmp ult i32 %1, %13, !dbg !4940
  br i1 %14, label %15, label %24, !dbg !4941

15:                                               ; preds = %12
  %16 = tail call ptr @BtlChar_Get(i32 noundef %1) #6, !dbg !4942
    #dbg_value(ptr addrspace(271) poison, !4921, !DIExpression(), !4927)
  %17 = tail call i32 @BtlAct_GetCurrent(ptr noundef %16) #6, !dbg !4943
    #dbg_value(i32 %17, !4922, !DIExpression(), !4927)
  switch i32 %17, label %22 [
    i32 315, label %18
    i32 314, label %18
    i32 313, label %18
    i32 303, label %18
    i32 302, label %18
    i32 301, label %18
  ], !dbg !4944

18:                                               ; preds = %15, %15, %15, %15, %15, %15
  %19 = tail call i32 @BtlAnim_GetId(ptr noundef %16) #6, !dbg !4945
    #dbg_value(i32 %19, !4923, !DIExpression(), !4946)
    #dbg_value(ptr addrspace(271) poison, !4926, !DIExpression(), !4946)
  %20 = tail call i32 @BtlAct_GetMotionLevel(ptr noundef %16, i32 noundef %19) #6, !dbg !4947
  %21 = icmp sgt i32 %20, %2, !dbg !4948
  br i1 %21, label %22, label %24, !dbg !4949

22:                                               ; preds = %15, %18
  %23 = load i32, ptr %0, align 4, !dbg !4950
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %23, i32 noundef %1, i32 noundef %17, i32 noundef %2) #6, !dbg !4952
  br label %24, !dbg !4953

24:                                               ; preds = %18, %6, %9, %12, %3, %22
  %25 = phi i32 [ 0, %6 ], [ 1, %3 ], [ 1, %22 ], [ 0, %12 ], [ 0, %9 ], [ 0, %18 ], !dbg !4927
  ret i32 %25, !dbg !4954
}

; Function Attrs: noimplicitfloat
declare !dbg !4955 dso_local void @BtlAct_SetFormRandom(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4956 dso_local void @BtlAnim_JumpToEnd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4957 dso_local void @BtlPartner_LinkToOwner(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4958 dso_local void @BtlPartner_SetFlag80(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4959 dso_local void @BtlPartner_PlayAnim(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4960 dso_local i32 @BtlPartner_StepAnim(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4961 dso_local void @BtlChar_ResetUnk1310(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4962 dso_local void @BtlMove_BrakeVertical(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4963 dso_local i32 @BtlSuper_GetUnk223(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4964 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4965 dso_local void @Port_StoryYamchaWarning(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4968 dso_local void @Port_StoryYamchaFinalShot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4969 dso_local void @Port_StoryYamchaCinematicEnd(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4970 dso_local void @BtlChar_AddStageTimer(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4973 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4974 dso_local i32 @BtlAct_GetLandingAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4975 dso_local i32 @Port_LocalCinematicsEnabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4978 dso_local float @BtlAct_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4979 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4984 dso_local void @BtlPartner_Release(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushFlyHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4985 {
    #dbg_value(ptr %0, !4987, !DIExpression(), !5013)
    #dbg_value(i32 %1, !4988, !DIExpression(), !5013)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !5014
    #dbg_value(i32 %3, !4989, !DIExpression(), !5013)
  switch i32 %1, label %105 [
    i32 0, label %4
    i32 1, label %21
    i32 2, label %78
    i32 3, label %104
  ], !dbg !5015

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !5016
  %6 = add nsw i32 %5, 193, !dbg !5017
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0x3FC3333320000000) #6, !dbg !5018
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %3, i32 noundef 0) #6, !dbg !5019
    #dbg_value(ptr %0, !985, !DIExpression(), !5020)
    #dbg_value(i32 %3, !986, !DIExpression(), !5020)
    #dbg_value(i32 0, !987, !DIExpression(), !5020)
  %7 = icmp eq i32 %3, 4
  br i1 %7, label %15, label %8, !dbg !5022

8:                                                ; preds = %4
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !5023
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5024
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !5025
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !5026
    #dbg_value(ptr %0, !426, !DIExpression(), !5027)
    #dbg_value(i32 %3, !427, !DIExpression(), !5027)
    #dbg_value(i32 0, !428, !DIExpression(), !5027)
  %9 = add i32 %3, -2, !dbg !5029
  %10 = icmp ult i32 %9, 3, !dbg !5029
  %11 = add i32 %3, 60
  %12 = select i1 %10, i32 %11, i32 0, !dbg !5029
    #dbg_value(i32 %12, !428, !DIExpression(), !5027)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %12) #6, !dbg !5030
    #dbg_value(ptr %0, !436, !DIExpression(), !5031)
    #dbg_value(i32 %3, !437, !DIExpression(), !5031)
    #dbg_value(i32 0, !438, !DIExpression(), !5031)
    #dbg_value(i32 0, !439, !DIExpression(), !5031)
  %13 = add i32 %3, 222
  %14 = select i1 %10, i32 %13, i32 0, !dbg !5033
    #dbg_value(i32 %14, !439, !DIExpression(), !5031)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %14) #6, !dbg !5034
  br label %16, !dbg !5035

15:                                               ; preds = %4
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5024
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !5025
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !5026
    #dbg_value(ptr %0, !426, !DIExpression(), !5027)
    #dbg_value(i32 %3, !427, !DIExpression(), !5027)
    #dbg_value(i32 %12, !428, !DIExpression(), !5027)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 64) #6, !dbg !5030
    #dbg_value(ptr %0, !436, !DIExpression(), !5031)
    #dbg_value(i32 %3, !437, !DIExpression(), !5031)
    #dbg_value(i32 0, !438, !DIExpression(), !5031)
    #dbg_value(i32 0, !439, !DIExpression(), !5031)
  br label %16, !dbg !5036

16:                                               ; preds = %15, %8
    #dbg_value(ptr %0, !414, !DIExpression(), !5037)
    #dbg_value(i32 %3, !415, !DIExpression(), !5037)
    #dbg_value(i32 0, !416, !DIExpression(), !5037)
  %17 = icmp eq i32 %3, 3, !dbg !5039
  %18 = zext i1 %17 to i32, !dbg !5039
  %19 = select i1 %7, i32 2, i32 %18, !dbg !5039
    #dbg_value(i32 %19, !416, !DIExpression(), !5037)
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef %19) #6, !dbg !5040
  %20 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %0, i32 noundef %3) #6, !dbg !5041
    #dbg_value(i32 %20, !4990, !DIExpression(), !5042)
    #dbg_value(ptr %0, !4994, !DIExpression(), !5042)
  tail call void @BtlMember_SpendKi(ptr noundef %0, i32 noundef %20, i32 noundef 1) #6, !dbg !5043
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !5044
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !5045
  br label %105, !dbg !5046

21:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !4995, !DIExpression(), !5047)
    #dbg_value(i32 0, !4998, !DIExpression(), !5047)
  %22 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !5048
  switch i32 %22, label %60 [
    i32 261, label %23
    i32 295, label %23
    i32 329, label %23
    i32 262, label %28
    i32 296, label %28
    i32 330, label %28
    i32 263, label %33
    i32 297, label %33
    i32 331, label %33
    i32 264, label %46
    i32 298, label %46
    i32 332, label %46
    i32 267, label %50
    i32 301, label %50
    i32 335, label %50
  ], !dbg !5049

23:                                               ; preds = %21, %21, %21
  %24 = mul nsw i32 %3, 34, !dbg !5050
  %25 = add nsw i32 %24, 194, !dbg !5052
  %26 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %25, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !5053
    #dbg_value(ptr %0, !451, !DIExpression(), !5054)
    #dbg_value(i32 0, !452, !DIExpression(), !5054)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !5056
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !5057
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !5058
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !5059
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !5060
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !5060
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !5060
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !5061
    #dbg_value(float 0.000000e+00, !4995, !DIExpression(), !5047)
    #dbg_value(ptr %0, !491, !DIExpression(), !5062)
    #dbg_value(i32 %3, !492, !DIExpression(), !5062)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !5064
  store i32 %3, ptr %27, align 4, !dbg !5065
  br label %60, !dbg !5066

28:                                               ; preds = %21, %21, %21
  %29 = mul nsw i32 %3, 34, !dbg !5067
  %30 = add nsw i32 %29, 195, !dbg !5068
  %31 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %30, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !5069
    #dbg_value(ptr %0, !451, !DIExpression(), !5070)
    #dbg_value(i32 0, !452, !DIExpression(), !5070)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !5072
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !5073
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !5074
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !5075
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !5076
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !5076
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !5076
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !5077
    #dbg_value(float 0.000000e+00, !4995, !DIExpression(), !5047)
    #dbg_value(ptr %0, !491, !DIExpression(), !5078)
    #dbg_value(i32 %3, !492, !DIExpression(), !5078)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !5080
  store i32 %3, ptr %32, align 4, !dbg !5081
  br label %60, !dbg !5082

33:                                               ; preds = %21, %21, %21
  %34 = mul nsw i32 %3, 34, !dbg !5083
  %35 = add nsw i32 %34, 196, !dbg !5085
  %36 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %35, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !5086
  %37 = icmp eq i32 %36, 0, !dbg !5087
  br i1 %37, label %39, label %38, !dbg !5088

38:                                               ; preds = %33
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #6, !dbg !5089
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 208) #6, !dbg !5091
  br label %39, !dbg !5092

39:                                               ; preds = %38, %33
    #dbg_value(ptr %0, !491, !DIExpression(), !5093)
    #dbg_value(i32 %3, !492, !DIExpression(), !5093)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !5095
  store i32 %3, ptr %40, align 4, !dbg !5096
  %41 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !5097
  %42 = icmp eq i32 %41, 0, !dbg !5099
  br i1 %42, label %44, label %43, !dbg !5100

43:                                               ; preds = %39
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !5101
  br label %44, !dbg !5103

44:                                               ; preds = %43, %39
  %45 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #6, !dbg !5104
    #dbg_value(float %45, !4995, !DIExpression(), !5047)
  br label %60, !dbg !5105

46:                                               ; preds = %21, %21, %21
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !5106
  %47 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !5107
  %48 = icmp eq i32 %47, 0, !dbg !5109
  br i1 %48, label %58, label %49, !dbg !5110

49:                                               ; preds = %46
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5111
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !5113
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !5114
  br label %58, !dbg !5115

50:                                               ; preds = %21, %21, %21
  %51 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !5116
  %52 = icmp eq i32 %51, 0, !dbg !5118
  br i1 %52, label %55, label %53, !dbg !5119

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5120
  store i32 1, ptr %54, align 4, !dbg !5122
  br label %55, !dbg !5123

55:                                               ; preds = %53, %50
  %56 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #6, !dbg !5124
  %57 = fsub float 1.000000e+00, %56, !dbg !5125
    #dbg_value(float %57, !4995, !DIExpression(), !5047)
  br label %60, !dbg !5126

58:                                               ; preds = %49, %46
    #dbg_value(i32 1, !4998, !DIExpression(), !5047)
    #dbg_value(float 1.000000e+00, !4995, !DIExpression(), !5047)
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !5127
    #dbg_value(i32 poison, !4998, !DIExpression(), !5047)
  %59 = tail call float @BtlSuper_GetRushSpeed(ptr noundef %0, i32 noundef %3) #6, !dbg !5128
    #dbg_value(float %59, !4999, !DIExpression(), !5129)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 1, float noundef 0x3FC015BF60000000) #6, !dbg !5130
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 0, float noundef 0x3FB8209F20000000) #6, !dbg !5131
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 5.000000e-01) #6, !dbg !5132
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #6, !dbg !5133
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %59, float noundef 1.000000e+04) #6, !dbg !5134
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !5135
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #6, !dbg !5136
  br label %62, !dbg !5137

60:                                               ; preds = %21, %23, %28, %44, %55
  %61 = phi float [ %57, %55 ], [ %45, %44 ], [ 0.000000e+00, %28 ], [ 0.000000e+00, %23 ], [ 0.000000e+00, %21 ]
    #dbg_value(float %61, !4995, !DIExpression(), !5047)
    #dbg_value(i32 poison, !4998, !DIExpression(), !5047)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FFDA12F20000000) #6, !dbg !5138
  br label %62

62:                                               ; preds = %60, %58
  %63 = phi float [ %61, %60 ], [ 1.000000e+00, %58 ]
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !5140
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !5141
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !5142
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #6, !dbg !5143
  %64 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !5144
  %65 = icmp eq i32 %64, 0, !dbg !5145
  br i1 %65, label %71, label %66, !dbg !5146

66:                                               ; preds = %62
  %67 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5147
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 144, !dbg !5148
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !5148
  %70 = fmul float %63, %69, !dbg !5149
    #dbg_value(float %70, !5002, !DIExpression(), !5150)
    #dbg_value(ptr %0, !5006, !DIExpression(), !5150)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %70) #6, !dbg !5151
  br label %71, !dbg !5152

71:                                               ; preds = %66, %62
  %72 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 111, i32 noundef 1) #6, !dbg !5153
  %73 = icmp eq i32 %72, 0, !dbg !5155
  br i1 %73, label %105, label %74, !dbg !5156

74:                                               ; preds = %71
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 158) #6, !dbg !5157
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 157) #6, !dbg !5159
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 156) #6, !dbg !5160
  %75 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 156) #6, !dbg !5161
  %76 = icmp eq i32 %75, 0, !dbg !5163
  br i1 %76, label %105, label %77, !dbg !5164

77:                                               ; preds = %74
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 20) #6, !dbg !5165
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 21) #6, !dbg !5167
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 28) #6, !dbg !5168
  br label %105, !dbg !5169

78:                                               ; preds = %2
  %79 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5170
    #dbg_value(ptr addrspace(271) %79, !5007, !DIExpression(), !5171)
  %80 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !5172
  switch i32 %80, label %93 [
    i32 332, label %81
    i32 298, label %81
    i32 264, label %81
  ], !dbg !5173

81:                                               ; preds = %78, %78, %78
    #dbg_value(i32 0, !5010, !DIExpression(), !5174)
  %82 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !5175
  %83 = icmp eq i32 %82, 0, !dbg !5177
  br i1 %83, label %87, label %84, !dbg !5178

84:                                               ; preds = %81
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 152, !dbg !5179
  store float 0.000000e+00, ptr addrspace(271) %85, align 4, !dbg !5181
    #dbg_value(i32 poison, !5010, !DIExpression(), !5174)
  %86 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !5182
  br label %90, !dbg !5184

87:                                               ; preds = %81
    #dbg_value(i32 poison, !5010, !DIExpression(), !5174)
  %88 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !5182
  %89 = icmp eq i32 %88, 0, !dbg !5186
  br i1 %89, label %90, label %93, !dbg !5187

90:                                               ; preds = %84, %87
  %91 = mul nsw i32 %3, 34, !dbg !5188
  %92 = add nsw i32 %91, 199, !dbg !5190
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %92, float noundef 0x3FC3333320000000) #6, !dbg !5191
  br label %93, !dbg !5192

93:                                               ; preds = %87, %90, %78
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5193
  %95 = load i32, ptr %94, align 4, !dbg !5193
  %96 = icmp eq i32 %95, 0, !dbg !5195
  br i1 %96, label %105, label %97, !dbg !5196

97:                                               ; preds = %93
    #dbg_value(ptr %0, !1391, !DIExpression(), !5197)
    #dbg_value(i32 %3, !1392, !DIExpression(), !5197)
  %98 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %3) #6, !dbg !5200
  %99 = and i32 %98, 16384, !dbg !5201
  %100 = icmp eq i32 %99, 0, !dbg !5202
  br i1 %100, label %102, label %101, !dbg !5203

101:                                              ; preds = %97
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !5204
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !5205
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !5206
  br label %102, !dbg !5207

102:                                              ; preds = %97, %101
  %103 = phi i32 [ 217, %101 ], [ 11, %97 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %103) #6, !dbg !5208
  br label %105, !dbg !5209

104:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %3) #6, !dbg !5210
  br label %105, !dbg !5213

105:                                              ; preds = %102, %93, %74, %77, %71, %16, %2, %104
  ret void, !dbg !5214
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushFollowHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5215 {
    #dbg_value(ptr %0, !5217, !DIExpression(), !5238)
    #dbg_value(i32 %1, !5218, !DIExpression(), !5238)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !5239
    #dbg_value(i32 %3, !5219, !DIExpression(), !5238)
  switch i32 %1, label %83 [
    i32 0, label %4
    i32 1, label %17
    i32 2, label %56
    i32 3, label %82
  ], !dbg !5240

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !5242
  %6 = add nsw i32 %5, 193, !dbg !5244
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0x3FC3333320000000) #6, !dbg !5245
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %3, i32 noundef 0) #6, !dbg !5246
    #dbg_value(ptr %0, !985, !DIExpression(), !5247)
    #dbg_value(i32 %3, !986, !DIExpression(), !5247)
    #dbg_value(i32 0, !987, !DIExpression(), !5247)
  %7 = icmp eq i32 %3, 4
  br i1 %7, label %9, label %8, !dbg !5249

8:                                                ; preds = %4
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !5250
  br label %9, !dbg !5251

9:                                                ; preds = %4, %8
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5252
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !5253
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !5254
    #dbg_value(ptr %0, !426, !DIExpression(), !5255)
    #dbg_value(i32 %3, !427, !DIExpression(), !5255)
    #dbg_value(i32 0, !428, !DIExpression(), !5255)
  %10 = add i32 %3, -2, !dbg !5257
  %11 = icmp ult i32 %10, 3, !dbg !5257
  %12 = add i32 %3, 60
  %13 = select i1 %11, i32 %12, i32 0, !dbg !5257
    #dbg_value(i32 %13, !428, !DIExpression(), !5255)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %13) #6, !dbg !5258
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !5259
  %14 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #6, !dbg !5260
  %15 = icmp eq i32 %14, 46, !dbg !5262
  br i1 %15, label %16, label %83, !dbg !5263

16:                                               ; preds = %9
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #6, !dbg !5264
  br label %83, !dbg !5266

17:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !5220, !DIExpression(), !5267)
    #dbg_value(i32 0, !5223, !DIExpression(), !5267)
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !5268
  switch i32 %18, label %45 [
    i32 261, label %19
    i32 295, label %19
    i32 329, label %19
    i32 263, label %23
    i32 297, label %23
    i32 331, label %23
    i32 264, label %31
    i32 298, label %31
    i32 332, label %31
    i32 267, label %35
    i32 301, label %35
    i32 335, label %35
  ], !dbg !5269

19:                                               ; preds = %17, %17, %17
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !5270
  %20 = mul nsw i32 %3, 34, !dbg !5272
  %21 = add nsw i32 %20, 195, !dbg !5273
  %22 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %21, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !5274
    #dbg_value(float 0.000000e+00, !5220, !DIExpression(), !5267)
  br label %45, !dbg !5275

23:                                               ; preds = %17, %17, %17
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !5276
  %24 = mul nsw i32 %3, 34, !dbg !5277
  %25 = add nsw i32 %24, 196, !dbg !5279
  %26 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %25, float noundef 0.000000e+00, i32 noundef 0) #6, !dbg !5280
  %27 = icmp eq i32 %26, 0, !dbg !5281
  br i1 %27, label %29, label %28, !dbg !5282

28:                                               ; preds = %23
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #6, !dbg !5283
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 208) #6, !dbg !5285
  br label %29, !dbg !5286

29:                                               ; preds = %28, %23
  %30 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #6, !dbg !5287
    #dbg_value(float %30, !5220, !DIExpression(), !5267)
  br label %45, !dbg !5288

31:                                               ; preds = %17, %17, %17
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !5289
  %32 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #6, !dbg !5290
  %33 = icmp eq i32 %32, 0, !dbg !5292
  br i1 %33, label %43, label %34, !dbg !5293

34:                                               ; preds = %31
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5294
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #6, !dbg !5296
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !5297
  br label %43, !dbg !5298

35:                                               ; preds = %17, %17, %17
  %36 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !5299
  %37 = icmp eq i32 %36, 0, !dbg !5301
  br i1 %37, label %40, label %38, !dbg !5302

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5303
  store i32 1, ptr %39, align 4, !dbg !5305
  br label %40, !dbg !5306

40:                                               ; preds = %38, %35
  %41 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #6, !dbg !5307
  %42 = fsub float 1.000000e+00, %41, !dbg !5308
    #dbg_value(float %42, !5220, !DIExpression(), !5267)
  br label %45, !dbg !5309

43:                                               ; preds = %34, %31
    #dbg_value(i32 1, !5223, !DIExpression(), !5267)
    #dbg_value(float 1.000000e+00, !5220, !DIExpression(), !5267)
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FB9999980000000) #6, !dbg !5310
    #dbg_value(i32 poison, !5223, !DIExpression(), !5267)
  %44 = tail call float @BtlSuper_GetRushSpeed(ptr noundef %0, i32 noundef %3) #6, !dbg !5311
    #dbg_value(float %44, !5224, !DIExpression(), !5312)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 1, float noundef 0x3FC015BF60000000) #6, !dbg !5313
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 0, float noundef 0x3FB8209F20000000) #6, !dbg !5314
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 5.000000e-01) #6, !dbg !5315
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #6, !dbg !5316
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %44, float noundef 1.000000e+04) #6, !dbg !5317
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !5318
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #6, !dbg !5319
  br label %47, !dbg !5320

45:                                               ; preds = %17, %19, %29, %40
  %46 = phi float [ %42, %40 ], [ %30, %29 ], [ 0.000000e+00, %19 ], [ 0.000000e+00, %17 ]
    #dbg_value(float %46, !5220, !DIExpression(), !5267)
    #dbg_value(i32 poison, !5223, !DIExpression(), !5267)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FFDA12F20000000) #6, !dbg !5321
  br label %47

47:                                               ; preds = %45, %43
  %48 = phi float [ %46, %45 ], [ 1.000000e+00, %43 ]
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !5323
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !5324
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !5325
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #6, !dbg !5326
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 164) #6, !dbg !5327
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !5328
  %50 = icmp eq i32 %49, 0, !dbg !5329
  br i1 %50, label %83, label %51, !dbg !5330

51:                                               ; preds = %47
  %52 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5331
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 144, !dbg !5332
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !5332
  %55 = fmul float %48, %54, !dbg !5333
    #dbg_value(float %55, !5227, !DIExpression(), !5334)
    #dbg_value(ptr %0, !5231, !DIExpression(), !5334)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %55) #6, !dbg !5335
  br label %83, !dbg !5336

56:                                               ; preds = %2
  %57 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5337
    #dbg_value(ptr addrspace(271) %57, !5232, !DIExpression(), !5338)
  %58 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !5339
  switch i32 %58, label %71 [
    i32 332, label %59
    i32 298, label %59
    i32 264, label %59
  ], !dbg !5340

59:                                               ; preds = %56, %56, %56
    #dbg_value(i32 0, !5235, !DIExpression(), !5341)
  %60 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 168) #6, !dbg !5342
  %61 = icmp eq i32 %60, 0, !dbg !5344
  br i1 %61, label %65, label %62, !dbg !5345

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 152, !dbg !5346
  store float 0.000000e+00, ptr addrspace(271) %63, align 4, !dbg !5348
    #dbg_value(i32 poison, !5235, !DIExpression(), !5341)
  %64 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !5349
  br label %68, !dbg !5351

65:                                               ; preds = %59
    #dbg_value(i32 poison, !5235, !DIExpression(), !5341)
  %66 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #6, !dbg !5349
  %67 = icmp eq i32 %66, 0, !dbg !5353
  br i1 %67, label %68, label %71, !dbg !5354

68:                                               ; preds = %62, %65
  %69 = mul nsw i32 %3, 34, !dbg !5355
  %70 = add nsw i32 %69, 199, !dbg !5357
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %70, float noundef 0x3FC3333320000000) #6, !dbg !5358
  br label %71, !dbg !5359

71:                                               ; preds = %65, %68, %56
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5360
  %73 = load i32, ptr %72, align 4, !dbg !5360
  %74 = icmp eq i32 %73, 0, !dbg !5362
  br i1 %74, label %83, label %75, !dbg !5363

75:                                               ; preds = %71
    #dbg_value(ptr %0, !1391, !DIExpression(), !5364)
    #dbg_value(i32 %3, !1392, !DIExpression(), !5364)
  %76 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %3) #6, !dbg !5367
  %77 = and i32 %76, 16384, !dbg !5368
  %78 = icmp eq i32 %77, 0, !dbg !5369
  br i1 %78, label %80, label %79, !dbg !5370

79:                                               ; preds = %75
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !5371
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !5372
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !5373
  br label %80, !dbg !5374

80:                                               ; preds = %75, %79
  %81 = phi i32 [ 217, %79 ], [ 11, %75 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %81) #6, !dbg !5375
  br label %83, !dbg !5376

82:                                               ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %3) #6, !dbg !5377
  br label %83, !dbg !5380

83:                                               ; preds = %80, %71, %51, %47, %16, %9, %2, %82
  ret void, !dbg !5381
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushFinishHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5382 {
    #dbg_value(ptr %0, !5384, !DIExpression(), !5396)
    #dbg_value(i32 %1, !5385, !DIExpression(), !5396)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !5397
    #dbg_value(i32 %3, !5386, !DIExpression(), !5396)
  switch i32 %1, label %58 [
    i32 0, label %4
    i32 1, label %11
    i32 2, label %37
    i32 3, label %48
  ], !dbg !5398

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !5400
  %6 = add nsw i32 %5, 214, !dbg !5402
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #6, !dbg !5403
  %7 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5404
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !5405
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !5406
  %9 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5407
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 156, !dbg !5408
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !5409
  tail call void @BtlSuper_SetupRushDamage(ptr noundef %0, i32 noundef %3, i32 noundef 1) #6, !dbg !5410
  br label %58, !dbg !5411

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !5412
  %13 = icmp eq i32 %12, 0, !dbg !5414
  br i1 %13, label %16, label %14, !dbg !5415

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5416
  store i32 1, ptr %15, align 4, !dbg !5418
  br label %16, !dbg !5419

16:                                               ; preds = %14, %11
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !5420
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #6, !dbg !5421
    #dbg_value(ptr %0, !499, !DIExpression(), !5422)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #6, !dbg !5424
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #6, !dbg !5425
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #6, !dbg !5426
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !5427
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !5428
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 24) #6, !dbg !5429
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 301) #6, !dbg !5430
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !5431
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !5432
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !5433
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !5434
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !5435
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !5436
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 310) #6, !dbg !5437
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3784, !dbg !5438
  %18 = load i32, ptr %17, align 4, !dbg !5438
  %19 = icmp eq i32 %18, 0, !dbg !5440
  br i1 %19, label %21, label %20, !dbg !5441

20:                                               ; preds = %16
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 139) #6, !dbg !5442
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 9) #6, !dbg !5444
  br label %21, !dbg !5445

21:                                               ; preds = %20, %16
  %22 = tail call i32 @BtlSuper_GetFrames22C(ptr noundef nonnull %0, i32 noundef %3) #6, !dbg !5446
    #dbg_value(i32 %22, !5387, !DIExpression(), !5447)
  %23 = tail call i32 @BtlSuper_GetFrames238(ptr noundef nonnull %0, i32 noundef %3) #6, !dbg !5448
    #dbg_value(i32 %23, !5390, !DIExpression(), !5447)
  %24 = icmp sgt i32 %22, -1, !dbg !5449
  %25 = icmp sgt i32 %23, -1
  %26 = select i1 %24, i1 %25, i1 false, !dbg !5451
  br i1 %26, label %27, label %58, !dbg !5451

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !5452
  %29 = load i32, ptr %28, align 4, !dbg !5452
  %30 = icmp eq i32 %29, %22, !dbg !5455
  br i1 %30, label %31, label %33, !dbg !5456

31:                                               ; preds = %27
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 9) #6, !dbg !5457
  %32 = load i32, ptr %28, align 4, !dbg !5459
  br label %33, !dbg !5461

33:                                               ; preds = %31, %27
  %34 = phi i32 [ %32, %31 ], [ %29, %27 ], !dbg !5459
  %35 = icmp eq i32 %34, %23, !dbg !5462
  br i1 %35, label %36, label %58, !dbg !5463

36:                                               ; preds = %33
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !5464
  br label %58, !dbg !5466

37:                                               ; preds = %2
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5467
  %39 = load i32, ptr %38, align 4, !dbg !5467
  %40 = icmp eq i32 %39, 0, !dbg !5471
  br i1 %40, label %58, label %41, !dbg !5472

41:                                               ; preds = %37
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 140) #6, !dbg !5473
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 51) #6, !dbg !5475
    #dbg_value(ptr %0, !1391, !DIExpression(), !5476)
    #dbg_value(i32 %3, !1392, !DIExpression(), !5476)
  %42 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %0, i32 noundef %3) #6, !dbg !5478
  %43 = and i32 %42, 16384, !dbg !5479
  %44 = icmp eq i32 %43, 0, !dbg !5480
  br i1 %44, label %46, label %45, !dbg !5481

45:                                               ; preds = %41
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !5482
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !5483
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !5484
  br label %46, !dbg !5485

46:                                               ; preds = %41, %45
  %47 = phi i32 [ 217, %45 ], [ 11, %41 ]
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %47) #6, !dbg !5486
  br label %58, !dbg !5487

48:                                               ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %3) #6, !dbg !5488
  tail call void @BtlChar_AddStageTimer(float noundef 3.000000e+00) #6, !dbg !5489
  %49 = tail call float @BtlAct_GetHeight(ptr noundef %0) #6, !dbg !5490
  %50 = fcmp olt float %49, 5.000000e+00, !dbg !5491
  br i1 %50, label %51, label %57, !dbg !5492

51:                                               ; preds = %48
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 15) #6, !dbg !5493
  %52 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5494
    #dbg_value(ptr addrspace(271) %52, !5391, !DIExpression(), !5495)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5496
  %54 = load i32, ptr %53, align 4, !dbg !5496
  %55 = tail call float @BtlCharApi_GetGroundY(i32 noundef %54) #6, !dbg !5497
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !5498
  store float %55, ptr addrspace(271) %56, align 4, !dbg !5499
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !5500
  br label %58, !dbg !5501

57:                                               ; preds = %48
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #6, !dbg !5502
  br label %58

58:                                               ; preds = %46, %37, %33, %36, %21, %4, %2, %51, %57
  ret void, !dbg !5504
}

; Function Attrs: noimplicitfloat
declare !dbg !5505 dso_local i32 @BtlSuper_GetFrames22C(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5506 dso_local i32 @BtlSuper_GetFrames238(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5507 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SuperRushCaughtHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5510 {
    #dbg_value(ptr %0, !5512, !DIExpression(), !5533)
    #dbg_value(i32 %1, !5513, !DIExpression(), !5533)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !5534
    #dbg_value(i32 %3, !5514, !DIExpression(), !5533)
  switch i32 %1, label %99 [
    i32 0, label %4
    i32 1, label %20
    i32 2, label %39
    i32 3, label %98
  ], !dbg !5535

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !5537
  %6 = add nsw i32 %5, 215, !dbg !5539
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #6, !dbg !5540
  %7 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5541
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !5542
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !5543
  %9 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5544
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 156, !dbg !5545
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !5546
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3796, !dbg !5547
  %12 = load i32, ptr %11, align 4, !dbg !5547
  %13 = icmp eq i32 %12, 0, !dbg !5549
  br i1 %13, label %15, label %14, !dbg !5550

14:                                               ; preds = %4
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 18) #6, !dbg !5551
  br label %15, !dbg !5553

15:                                               ; preds = %14, %4
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3788, !dbg !5554
  %17 = load i32, ptr %16, align 4, !dbg !5554
  %18 = icmp eq i32 %17, 0, !dbg !5556
  br i1 %18, label %99, label %19, !dbg !5557

19:                                               ; preds = %15
  tail call void @BtlMove_TurnYaw(ptr noundef nonnull %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5558
  tail call void @BtlMove_TurnPitch(ptr noundef nonnull %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !5560
  br label %99, !dbg !5561

20:                                               ; preds = %2
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3796, !dbg !5562
  %22 = load i32, ptr %21, align 4, !dbg !5562
  %23 = icmp eq i32 %22, 0, !dbg !5566
  br i1 %23, label %25, label %24, !dbg !5567

24:                                               ; preds = %20
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !5568
  br label %30, !dbg !5570

25:                                               ; preds = %20
  %26 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !5571
  %27 = icmp eq i32 %26, 0, !dbg !5573
  br i1 %27, label %30, label %28, !dbg !5574

28:                                               ; preds = %25
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5575
  store i32 1, ptr %29, align 4, !dbg !5577
  br label %30, !dbg !5578

30:                                               ; preds = %25, %28, %24
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !5579
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #6, !dbg !5580
    #dbg_value(ptr %0, !499, !DIExpression(), !5581)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #6, !dbg !5583
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 26) #6, !dbg !5584
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 63) #6, !dbg !5585
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 187) #6, !dbg !5586
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #6, !dbg !5587
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 24) #6, !dbg !5588
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #6, !dbg !5589
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #6, !dbg !5590
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #6, !dbg !5591
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 310) #6, !dbg !5592
  %31 = load i32, ptr %21, align 4, !dbg !5593
  %32 = icmp eq i32 %31, 0, !dbg !5595
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #6, !dbg !5596
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #6, !dbg !5596
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #6, !dbg !5596
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #6, !dbg !5596
  br i1 %32, label %33, label %34, !dbg !5597

33:                                               ; preds = %30
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #6, !dbg !5598
  br label %34

34:                                               ; preds = %30, %33
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3784, !dbg !5600
  %36 = load i32, ptr %35, align 4, !dbg !5600
  %37 = icmp eq i32 %36, 0, !dbg !5602
  br i1 %37, label %99, label %38, !dbg !5603

38:                                               ; preds = %34
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 151) #6, !dbg !5604
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 10) #6, !dbg !5606
  br label %99, !dbg !5607

39:                                               ; preds = %2
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 3796, !dbg !5608
  %41 = load i32, ptr %40, align 4, !dbg !5608
  %42 = icmp eq i32 %41, 0, !dbg !5610
  br i1 %42, label %48, label %43, !dbg !5611

43:                                               ; preds = %39
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 175) #6, !dbg !5612
  %45 = icmp eq i32 %44, 0, !dbg !5615
  br i1 %45, label %46, label %48, !dbg !5616

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5617
  store i32 1, ptr %47, align 4, !dbg !5619
  br label %48, !dbg !5620

48:                                               ; preds = %43, %46, %39
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5621
  %50 = load i32, ptr %49, align 4, !dbg !5621
  %51 = icmp eq i32 %50, 0, !dbg !5622
  br i1 %51, label %99, label %52, !dbg !5623

52:                                               ; preds = %48
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !5624
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !5625
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 3748, !dbg !5626
  %54 = load i32, ptr %53, align 4, !dbg !5626
  %55 = tail call i32 @BtlAct_GetLandingAction(ptr noundef nonnull %0, i32 noundef %3, i32 noundef %54) #6, !dbg !5627
    #dbg_value(i32 %55, !5515, !DIExpression(), !5628)
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 3776, !dbg !5629
  %57 = load i32, ptr %56, align 4, !dbg !5629
  %58 = icmp eq i32 %57, 0, !dbg !5630
  br i1 %58, label %79, label %59, !dbg !5631

59:                                               ; preds = %52
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 148) #6, !dbg !5632
  %60 = tail call float @BtlOpp_GetTargetYaw(ptr noundef nonnull %0) #6, !dbg !5633
    #dbg_value(float %60, !5520, !DIExpression(), !5634)
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !5635
  %62 = load float, ptr %61, align 4, !dbg !5636
    #dbg_value(float %62, !5523, !DIExpression(), !5634)
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 3828, !dbg !5637
  %64 = load float, ptr %63, align 4, !dbg !5638
    #dbg_value(float %64, !5524, !DIExpression(), !5634)
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !5639
  %66 = load i32, ptr %65, align 4, !dbg !5639
  %67 = icmp eq i32 %66, 0, !dbg !5641
  %68 = fadd float %60, %62, !dbg !5642
  %69 = tail call float @BtlUtil_WrapAngle(float noundef %68) #6, !dbg !5642
  br i1 %67, label %73, label %70, !dbg !5643

70:                                               ; preds = %59
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !5644
  store float %69, ptr %71, align 4, !dbg !5646
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !5647
  store float %64, ptr %72, align 4, !dbg !5648
  br label %92, !dbg !5649

73:                                               ; preds = %59
  %74 = fadd float %69, 0x400921FB40000000, !dbg !5650
  %75 = tail call float @BtlUtil_WrapAngle(float noundef %74) #6, !dbg !5652
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !5653
  store float %75, ptr %76, align 4, !dbg !5654
  %77 = fneg float %64, !dbg !5655
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !5656
  store float %77, ptr %78, align 4, !dbg !5657
  br label %92

79:                                               ; preds = %52
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !5658
  %81 = load i32, ptr %80, align 4, !dbg !5658
  %82 = icmp eq i32 %81, 0, !dbg !5659
  br i1 %82, label %92, label %83, !dbg !5660

83:                                               ; preds = %79
  %84 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !5661
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 148, !dbg !5662
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !5662
  %87 = fadd float %86, 0x400921FB40000000, !dbg !5663
  %88 = tail call float @BtlUtil_WrapAngle(float noundef %87) #6, !dbg !5664
    #dbg_value(float %88, !5525, !DIExpression(), !5665)
  %89 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !5666
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 144, !dbg !5667
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !5668
    #dbg_value(float %91, !5529, !DIExpression(), !5669)
    #dbg_value(float %88, !5531, !DIExpression(), !5669)
    #dbg_value(ptr %0, !5532, !DIExpression(), !5669)
  tail call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %88, float noundef %91) #6, !dbg !5670
  br label %92, !dbg !5671

92:                                               ; preds = %70, %73, %79, %83
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !5672
  %94 = load i32, ptr %93, align 4, !dbg !5672
  %95 = icmp eq i32 %94, 0, !dbg !5674
  br i1 %95, label %97, label %96, !dbg !5675

96:                                               ; preds = %92
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #6, !dbg !5676
  br label %97, !dbg !5678

97:                                               ; preds = %96, %92
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %55) #6, !dbg !5679
  br label %99, !dbg !5680

98:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #6, !dbg !5681
  br label %99, !dbg !5684

99:                                               ; preds = %97, %48, %38, %34, %19, %15, %2, %98
  ret void, !dbg !5685
}

; Function Attrs: noimplicitfloat
declare !dbg !5686 dso_local float @BtlOpp_GetTargetYaw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_UltimateStartHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5687 {
    #dbg_value(ptr %0, !5689, !DIExpression(), !5699)
    #dbg_value(i32 %1, !5690, !DIExpression(), !5699)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !5700
    #dbg_value(i32 %3, !5691, !DIExpression(), !5699)
  switch i32 %1, label %31 [
    i32 0, label %4
    i32 1, label %13
    i32 2, label %26
  ], !dbg !5701

4:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 363, float noundef 0.000000e+00) #6, !dbg !5703
  tail call void @BtlSuper_Begin(ptr noundef %0, i32 noundef %3, i32 noundef 1) #6, !dbg !5705
    #dbg_value(ptr %0, !985, !DIExpression(), !5706)
    #dbg_value(i32 %3, !986, !DIExpression(), !5706)
    #dbg_value(i32 1, !987, !DIExpression(), !5706)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 43) #6, !dbg !5708
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #6, !dbg !5709
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #6, !dbg !5710
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #6, !dbg !5711
    #dbg_value(ptr %0, !436, !DIExpression(), !5712)
    #dbg_value(i32 %3, !437, !DIExpression(), !5712)
    #dbg_value(i32 1, !438, !DIExpression(), !5712)
    #dbg_value(i32 0, !439, !DIExpression(), !5712)
  %5 = add i32 %3, -2, !dbg !5714
  %6 = icmp ult i32 %5, 3, !dbg !5714
  %7 = add i32 %3, 222
  %8 = select i1 %6, i32 %7, i32 0, !dbg !5714
    #dbg_value(i32 %8, !439, !DIExpression(), !5712)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %8) #6, !dbg !5715
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef 3) #6, !dbg !5716
  %9 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5717
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 152, !dbg !5718
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !5719
  %11 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5720
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 156, !dbg !5721
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !5722
  tail call void @BtlChar_ResetLook(ptr noundef %0) #6, !dbg !5723
  br label %31, !dbg !5724

13:                                               ; preds = %2
  %14 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !5726
    #dbg_value(ptr %0, !491, !DIExpression(), !5728)
    #dbg_value(i32 %3, !492, !DIExpression(), !5728)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !5730
  store i32 %3, ptr %15, align 4, !dbg !5731
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !5732
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !5733
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !5734
    #dbg_value(ptr %0, !451, !DIExpression(), !5735)
    #dbg_value(i32 0, !452, !DIExpression(), !5735)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !5737
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !5738
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !5739
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !5740
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !5741
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !5741
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #6, !dbg !5741
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !5742
  %16 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #6, !dbg !5743
  %17 = icmp eq i32 %16, 276, !dbg !5745
  br i1 %17, label %18, label %19, !dbg !5746

18:                                               ; preds = %13
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 163) #6, !dbg !5747
  br label %19, !dbg !5749

19:                                               ; preds = %18, %13
  %20 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 111, i32 noundef 1) #6, !dbg !5750
  %21 = icmp eq i32 %20, 0, !dbg !5752
  br i1 %21, label %31, label %22, !dbg !5753

22:                                               ; preds = %19
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 158) #6, !dbg !5754
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 157) #6, !dbg !5756
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !5757
  %23 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 156) #6, !dbg !5758
  %24 = icmp eq i32 %23, 0, !dbg !5760
  br i1 %24, label %31, label %25, !dbg !5761

25:                                               ; preds = %22
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #6, !dbg !5762
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 21) #6, !dbg !5764
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 28) #6, !dbg !5765
  br label %31, !dbg !5766

26:                                               ; preds = %2
  %27 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #6, !dbg !5767
  %28 = icmp eq i32 %27, 0, !dbg !5768
  br i1 %28, label %31, label %29, !dbg !5769

29:                                               ; preds = %26
  %30 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #6, !dbg !5770
    #dbg_value(i32 %30, !5692, !DIExpression(), !5771)
    #dbg_value(ptr %0, !5698, !DIExpression(), !5771)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %30) #6, !dbg !5772
  br label %31, !dbg !5773

31:                                               ; preds = %22, %25, %19, %4, %2, %26, %29
  ret i32 undef, !dbg !5774
}

; Function Attrs: noimplicitfloat
declare !dbg !5775 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_ClashStruggleHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5776 {
    #dbg_value(ptr %0, !5778, !DIExpression(), !5793)
    #dbg_value(i32 %1, !5779, !DIExpression(), !5793)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !5794
    #dbg_value(i32 %3, !5780, !DIExpression(), !5793)
  switch i32 %1, label %109 [
    i32 0, label %4
    i32 1, label %48
    i32 2, label %89
    i32 3, label %102
  ], !dbg !5795

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !5796
  %6 = add nsw i32 %5, 196, !dbg !5797
    #dbg_value(i32 %6, !5781, !DIExpression(), !5798)
  %7 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %0, i32 noundef %3) #6, !dbg !5799
  %8 = icmp eq i32 %7, 1, !dbg !5801
  %9 = select i1 %8, i32 364, i32 %6, !dbg !5802
    #dbg_value(i32 %9, !5781, !DIExpression(), !5798)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %9, float noundef 0x3FC3333320000000) #6, !dbg !5803
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 170) #6, !dbg !5804
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 191, i32 noundef 195) #6, !dbg !5805
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 287) #6, !dbg !5806
  %10 = tail call i32 @BtlSuper_GetUnk1E(ptr noundef %0, i32 noundef %3) #6, !dbg !5807
  %11 = sdiv i32 %10, 20, !dbg !5808
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3660, !dbg !5809
  store i32 %11, ptr %12, align 4, !dbg !5810
  %13 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 20) #6, !dbg !5811
  %14 = icmp eq i32 %13, 0, !dbg !5813
  br i1 %14, label %15, label %21, !dbg !5814

15:                                               ; preds = %4
  %16 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 19) #6, !dbg !5815
  %17 = icmp eq i32 %16, 0, !dbg !5817
  br i1 %17, label %18, label %21, !dbg !5818

18:                                               ; preds = %15
  %19 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 18) #6, !dbg !5819
  %20 = icmp eq i32 %19, 0, !dbg !5821
  br i1 %20, label %25, label %21, !dbg !5822

21:                                               ; preds = %18, %15, %4
  %22 = phi i32 [ 10, %4 ], [ 6, %15 ], [ 3, %18 ]
  %23 = load i32, ptr %12, align 4, !dbg !5823
  %24 = add nsw i32 %23, %22, !dbg !5823
  store i32 %24, ptr %12, align 4, !dbg !5823
  br label %25, !dbg !5824

25:                                               ; preds = %21, %18
  %26 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 106) #6, !dbg !5824
  %27 = icmp eq i32 %26, 0, !dbg !5826
  br i1 %27, label %31, label %28, !dbg !5827

28:                                               ; preds = %25
  %29 = load i32, ptr %12, align 4, !dbg !5828
  %30 = add nsw i32 %29, -10, !dbg !5830
  br label %43, !dbg !5831

31:                                               ; preds = %25
  %32 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 105) #6, !dbg !5832
  %33 = icmp eq i32 %32, 0, !dbg !5834
  br i1 %33, label %37, label %34, !dbg !5835

34:                                               ; preds = %31
  %35 = load i32, ptr %12, align 4, !dbg !5836
  %36 = add nsw i32 %35, -6, !dbg !5838
  br label %43, !dbg !5839

37:                                               ; preds = %31
  %38 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 104) #6, !dbg !5840
  %39 = icmp eq i32 %38, 0, !dbg !5842
  %40 = load i32, ptr %12, align 4, !dbg !5843
  br i1 %39, label %45, label %41, !dbg !5846

41:                                               ; preds = %37
  %42 = add nsw i32 %40, -3, !dbg !5847
  br label %43, !dbg !5849

43:                                               ; preds = %34, %41, %28
  %44 = phi i32 [ %30, %28 ], [ %42, %41 ], [ %36, %34 ]
  store i32 %44, ptr %12, align 4, !dbg !5850
  br label %45, !dbg !5851

45:                                               ; preds = %43, %37
  %46 = phi i32 [ %40, %37 ], [ %44, %43 ], !dbg !5843
  %47 = load i32, ptr %0, align 4, !dbg !5851
  tail call void @Port_ClashCpuReset(i32 noundef %47, i32 noundef %46, i32 noundef 1) #6, !dbg !5852
  br label %109, !dbg !5853

48:                                               ; preds = %2
    #dbg_value(i32 -1, !5784, !DIExpression(), !5854)
    #dbg_value(i32 -1, !5787, !DIExpression(), !5854)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #6, !dbg !5855
  %49 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #6, !dbg !5856
  switch i32 %49, label %65 [
    i32 264, label %50
    i32 298, label %50
    i32 332, label %50
    i32 364, label %54
  ], !dbg !5857

50:                                               ; preds = %48, %48, %48
  %51 = mul nsw i32 %3, 34, !dbg !5858
  %52 = add nsw i32 %51, 203, !dbg !5860
    #dbg_value(i32 %52, !5784, !DIExpression(), !5854)
  %53 = add nsw i32 %51, 210, !dbg !5861
    #dbg_value(i32 %53, !5787, !DIExpression(), !5854)
  br label %54, !dbg !5862

54:                                               ; preds = %48, %50
  %55 = phi i32 [ %53, %50 ], [ 368, %48 ], !dbg !5854
  %56 = phi i32 [ %52, %50 ], [ 366, %48 ], !dbg !5854
    #dbg_value(i32 %56, !5784, !DIExpression(), !5854)
    #dbg_value(i32 %55, !5787, !DIExpression(), !5854)
  %57 = icmp sgt i32 %56, -1, !dbg !5863
  %58 = icmp sgt i32 %55, -1
  %59 = select i1 %57, i1 %58, i1 false, !dbg !5865
  br i1 %59, label %60, label %65, !dbg !5865

60:                                               ; preds = %54
  %61 = tail call i32 @BtlSuper_GetFlags(ptr noundef %0, i32 noundef %3) #6, !dbg !5866
  %62 = and i32 %61, 4096, !dbg !5867
  %63 = icmp eq i32 %62, 0, !dbg !5868
  br i1 %63, label %64, label %65, !dbg !5869

64:                                               ; preds = %60
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %56, i32 noundef %55, i32 noundef 1) #6, !dbg !5870
  br label %65, !dbg !5872

65:                                               ; preds = %48, %64, %60, %54
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !5873
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #6, !dbg !5874
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !5875
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !5876
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 16) #6, !dbg !5877
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 5.000000e+00, float noundef 0x3FB9999980000000) #6, !dbg !5878
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 230) #6, !dbg !5879
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #6, !dbg !5880
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 210) #6, !dbg !5881
    #dbg_value(float 5.000000e+00, !5788, !DIExpression(), !5882)
    #dbg_value(float 1.000000e+00, !5790, !DIExpression(), !5882)
  %66 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !5883
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 20, !dbg !5884
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !5884
  %69 = fadd float %68, 0x400921FB40000000, !dbg !5885
  %70 = tail call float @BtlUtil_WrapAngle(float noundef %69) #6, !dbg !5886
    #dbg_value(float %70, !5791, !DIExpression(), !5882)
    #dbg_value(ptr %0, !5792, !DIExpression(), !5882)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %70, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !5887
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !5888
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !5889
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !5890
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !5891
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !5892
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #6, !dbg !5893
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !5894
  %72 = load i32, ptr %71, align 4, !dbg !5894
  %73 = icmp sgt i32 %72, 15, !dbg !5896
  br i1 %73, label %74, label %109, !dbg !5897

74:                                               ; preds = %65
  %75 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 51, i32 noundef 1) #6, !dbg !5898
  %76 = icmp eq i32 %75, 0, !dbg !5899
  br i1 %76, label %109, label %77, !dbg !5900

77:                                               ; preds = %74
  %78 = load i32, ptr %0, align 4, !dbg !5901
  %79 = load i32, ptr %71, align 4, !dbg !5902
  %80 = tail call i32 @Port_ClashCpuPoint(i32 noundef %78, i32 noundef %79, i32 noundef 1) #6, !dbg !5903
  %81 = icmp eq i32 %80, 0, !dbg !5904
  br i1 %81, label %109, label %82, !dbg !5905

82:                                               ; preds = %77
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 3660, !dbg !5906
  %84 = load i32, ptr %83, align 4, !dbg !5908
  %85 = add nsw i32 %84, 1, !dbg !5909
  store i32 %85, ptr %83, align 4, !dbg !5910
  %86 = load i32, ptr %0, align 4, !dbg !5911
  %87 = load i32, ptr %71, align 4, !dbg !5912
  %88 = tail call i32 @Port_ClashLog(i32 noundef %86, ptr noundef nonnull @.str.1, i32 noundef 1, i32 noundef %85, i32 noundef %87) #6, !dbg !5913
  br label %109, !dbg !5914

89:                                               ; preds = %2
  %90 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 195) #6, !dbg !5915
  %91 = icmp eq i32 %90, 0, !dbg !5919
  br i1 %91, label %93, label %92, !dbg !5920

92:                                               ; preds = %89
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #6, !dbg !5921
  br label %93, !dbg !5923

93:                                               ; preds = %92, %89
  %94 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 194) #6, !dbg !5924
  %95 = icmp eq i32 %94, 0, !dbg !5926
  br i1 %95, label %97, label %96, !dbg !5927

96:                                               ; preds = %93
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 260) #6, !dbg !5928
  br label %97, !dbg !5930

97:                                               ; preds = %96, %93
  %98 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 114) #6, !dbg !5931
  %99 = icmp eq i32 %98, 0, !dbg !5933
  br i1 %99, label %109, label %100, !dbg !5934

100:                                              ; preds = %97
  %101 = add nsw i32 %3, 299, !dbg !5935
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %101) #6, !dbg !5937
  br label %109, !dbg !5938

102:                                              ; preds = %2
  tail call void @BtlSuper_Leave(ptr noundef %0, i32 noundef %3) #6, !dbg !5939
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 191, i32 noundef 195) #6, !dbg !5942
  %103 = load i32, ptr %0, align 4, !dbg !5943
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 3660, !dbg !5944
  %105 = load i32, ptr %104, align 4, !dbg !5944
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !5945
  %107 = load i32, ptr %106, align 4, !dbg !5945
  %108 = tail call i32 @Port_ClashLog(i32 noundef %103, ptr noundef nonnull @.str.1, i32 noundef 0, i32 noundef %105, i32 noundef %107) #6, !dbg !5946
  store i32 0, ptr %104, align 4, !dbg !5947
  br label %109, !dbg !5948

109:                                              ; preds = %2, %100, %97, %82, %77, %74, %65, %45, %102
  ret void, !dbg !5949
}

; Function Attrs: noimplicitfloat
declare !dbg !5950 dso_local i32 @BtlSuper_GetUnk1E(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5951 dso_local void @Port_ClashCpuReset(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5952 dso_local i32 @Port_ClashCpuPoint(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5955 dso_local i32 @Port_ClashLog(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_ClashLostHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5956 {
    #dbg_value(ptr %0, !5958, !DIExpression(), !5980)
    #dbg_value(i32 %1, !5959, !DIExpression(), !5980)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !5981
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !5982
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !5983
    #dbg_value(ptr addrspace(271) %5, !5960, !DIExpression(), !5980)
  %6 = load i32, ptr %0, align 4, !dbg !5984
  %7 = tail call i32 @Port_StoryClothesProtected(i32 noundef %6) #6, !dbg !5985
  %8 = icmp eq i32 %7, 0, !dbg !5986
  br i1 %8, label %20, label %9, !dbg !5987

9:                                                ; preds = %2
  switch i32 %1, label %96 [
    i32 0, label %10
    i32 1, label %17
    i32 2, label %18
    i32 3, label %19
  ], !dbg !5988

10:                                               ; preds = %9
  %11 = load i32, ptr %3, align 4, !dbg !5989
  %12 = and i32 %11, -4, !dbg !5990
  store i32 %12, ptr %3, align 4, !dbg !5991
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !5992
  store i32 1, ptr %13, align 4, !dbg !5993
    #dbg_value(float 0x3FB9999980000000, !5961, !DIExpression(), !5994)
  %14 = tail call i32 @BtlAct_IsAirMotion(ptr noundef nonnull %0, i32 noundef 1) #6, !dbg !5995
  %15 = icmp eq i32 %14, 0, !dbg !5995
  %16 = select i1 %15, i32 198, i32 199, !dbg !5996
    #dbg_value(i32 %16, !5967, !DIExpression(), !5994)
    #dbg_value(ptr %0, !5968, !DIExpression(), !5994)
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %16, float noundef 0x3FB9999980000000) #6, !dbg !5997
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !5998
  br label %96, !dbg !5999

17:                                               ; preds = %9
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !6001
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #6, !dbg !6003
  br label %96, !dbg !6004

18:                                               ; preds = %9
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !6006
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !6008
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 217) #6, !dbg !6009
  br label %96, !dbg !6010

19:                                               ; preds = %9
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !6012
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 191, i32 noundef 195) #6, !dbg !6014
  tail call void @BtlChar_AddStageTimer(float noundef 4.000000e+00) #6, !dbg !6015
  br label %96, !dbg !6016

20:                                               ; preds = %2
  switch i32 %1, label %96 [
    i32 0, label %21
    i32 1, label %33
    i32 2, label %90
    i32 3, label %95
  ], !dbg !6017

21:                                               ; preds = %20
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 370, float noundef 0.000000e+00) #6, !dbg !6018
  %22 = load i32, ptr %0, align 4, !dbg !6019
  %23 = tail call i32 @Port_Team(i32 noundef %22) #6, !dbg !6020
    #dbg_value(i32 %23, !5969, !DIExpression(), !6021)
  %24 = icmp eq i32 %23, 1, !dbg !6022
  %25 = select i1 %24, i32 34, i32 33, !dbg !6023
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 1, i32 noundef %25) #6, !dbg !6024
  %26 = tail call ptr addrspace(271) @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #6, !dbg !6025
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 32, !dbg !6027
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !6027
  %29 = icmp eq i32 %28, 0, !dbg !6028
  br i1 %29, label %30, label %96, !dbg !6029

30:                                               ; preds = %21
  %31 = load i32, ptr %3, align 4, !dbg !6030
  %32 = or i32 %31, 1, !dbg !6032
  store i32 %32, ptr %3, align 4, !dbg !6033
  tail call void @BtlAct_SetFormCurrent(ptr noundef nonnull %0) #6, !dbg !6034
  br label %96, !dbg !6035

33:                                               ; preds = %20
  %34 = load i32, ptr %3, align 4, !dbg !6036
  %35 = and i32 %34, 1, !dbg !6038
  %36 = icmp eq i32 %35, 0, !dbg !6039
  br i1 %36, label %55, label %37, !dbg !6040

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !6041
  %39 = load i32, ptr %38, align 4, !dbg !6041
  %40 = icmp eq i32 %39, 1, !dbg !6042
  br i1 %40, label %41, label %55, !dbg !6043

41:                                               ; preds = %37
  tail call void @BtlChar_SavePlacement(ptr noundef nonnull %0) #6, !dbg !6044
  %42 = load i32, ptr %0, align 4, !dbg !6046
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !6047
  %44 = load i32, ptr %43, align 4, !dbg !6047
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !6048
  %46 = load i32, ptr %45, align 4, !dbg !6048
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !6049
  %48 = load i32, ptr %47, align 4, !dbg !6049
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !6050
  %50 = load i32, ptr %49, align 4, !dbg !6050
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !6051
  %52 = load i32, ptr %51, align 4, !dbg !6051
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !6052
  %54 = load i32, ptr %53, align 4, !dbg !6052
  tail call void @BtlChange_RequestChara(i32 noundef %42, i32 noundef %44, i32 noundef %46, i32 noundef %48, i32 noundef %50, i32 noundef %52, i32 noundef %54) #6, !dbg !6053
  br label %55, !dbg !6054

55:                                               ; preds = %41, %37, %33
  %56 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #6, !dbg !6055
  %57 = icmp eq i32 %56, 0, !dbg !6057
  br i1 %57, label %61, label %58, !dbg !6058

58:                                               ; preds = %55
  %59 = load i32, ptr %3, align 4, !dbg !6059
  %60 = or i32 %59, 2, !dbg !6061
  store i32 %60, ptr %3, align 4, !dbg !6062
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !6063
  br label %61, !dbg !6064

61:                                               ; preds = %58, %55
  %62 = load i32, ptr %3, align 4, !dbg !6065
  %63 = and i32 %62, 2, !dbg !6067
  %64 = icmp eq i32 %63, 0, !dbg !6068
  br i1 %64, label %83, label %65, !dbg !6069

65:                                               ; preds = %61
  %66 = and i32 %62, 1, !dbg !6070
  %67 = icmp eq i32 %66, 0, !dbg !6073
  br i1 %67, label %81, label %68, !dbg !6074

68:                                               ; preds = %65
  %69 = load i32, ptr addrspace(271) %5, align 4, !dbg !6075
  switch i32 %69, label %83 [
    i32 0, label %70
    i32 1, label %78
  ], !dbg !6077

70:                                               ; preds = %68
  %71 = load i32, ptr %0, align 4, !dbg !6078
  %72 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %71) #6, !dbg !6081
  %73 = icmp eq i32 %72, 0, !dbg !6082
  br i1 %73, label %83, label %74, !dbg !6083

74:                                               ; preds = %70
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 370, float noundef 0.000000e+00) #6, !dbg !6084
  %75 = load i32, ptr %0, align 4, !dbg !6086
  tail call void @BtlChange_SetReady(i32 noundef %75) #6, !dbg !6087
  %76 = load i32, ptr addrspace(271) %5, align 4, !dbg !6088
  %77 = add nsw i32 %76, 1, !dbg !6089
  store i32 %77, ptr addrspace(271) %5, align 4, !dbg !6090
  br label %83, !dbg !6091

78:                                               ; preds = %68
  tail call void @BtlAnim_JumpToEnd(ptr noundef nonnull %0) #6, !dbg !6092
  tail call void @BtlAnim_EnableHandle(ptr noundef nonnull %0) #6, !dbg !6093
  %79 = load i32, ptr %0, align 4, !dbg !6094
  tail call void @BtlChange_SetDone(i32 noundef %79) #6, !dbg !6095
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #6, !dbg !6096
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #6, !dbg !6097
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !6098
  store i32 1, ptr %80, align 4, !dbg !6099
  br label %83, !dbg !6100

81:                                               ; preds = %65
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !6101
  store i32 1, ptr %82, align 4, !dbg !6103
  br label %83

83:                                               ; preds = %81, %70, %74, %68, %78, %61
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !6104
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #6, !dbg !6105
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 293) #6, !dbg !6106
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 187) #6, !dbg !6107
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #6, !dbg !6108
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 210) #6, !dbg !6109
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #6, !dbg !6110
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #6, !dbg !6111
    #dbg_value(float 5.000000e+00, !5973, !DIExpression(), !6112)
    #dbg_value(float 1.000000e+00, !5977, !DIExpression(), !6112)
  %84 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #6, !dbg !6113
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 20, !dbg !6114
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !6114
  %87 = fadd float %86, 0x400921FB40000000, !dbg !6115
  %88 = tail call float @BtlUtil_WrapAngle(float noundef %87) #6, !dbg !6116
    #dbg_value(float %88, !5978, !DIExpression(), !6112)
    #dbg_value(ptr %0, !5979, !DIExpression(), !6112)
  tail call void @BtlAct_PushAngle(ptr noundef nonnull %0, float noundef %88, float noundef 1.000000e+00, float noundef 5.000000e+00) #6, !dbg !6117
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #6, !dbg !6118
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #6, !dbg !6119
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #6, !dbg !6120
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #6, !dbg !6121
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #6, !dbg !6122
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 2416, !dbg !6123
  store i32 1, ptr %89, align 4, !dbg !6124
  br label %96, !dbg !6125

90:                                               ; preds = %20
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !6127
  %92 = load i32, ptr %91, align 4, !dbg !6127
  %93 = icmp eq i32 %92, 0, !dbg !6130
  br i1 %93, label %96, label %94, !dbg !6131

94:                                               ; preds = %90
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #6, !dbg !6132
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #6, !dbg !6134
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 217) #6, !dbg !6135
  br label %96, !dbg !6136

95:                                               ; preds = %20
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #6, !dbg !6137
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 191, i32 noundef 195) #6, !dbg !6140
  tail call void @BtlChar_AddStageTimer(float noundef 4.000000e+00) #6, !dbg !6141
  br label %96, !dbg !6142

96:                                               ; preds = %94, %90, %83, %30, %21, %18, %17, %10, %95, %20, %19, %9
  ret void, !dbg !6143
}

; Function Attrs: noimplicitfloat
declare !dbg !6144 dso_local i32 @BtlAct_IsAirMotion(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6145 dso_local i32 @Port_Team(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6146 dso_local void @BtlAnim_EnableHandle(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SuperLaunchedUpHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !6147 {
    #dbg_value(ptr %0, !6149, !DIExpression(), !6152)
    #dbg_value(i32 %1, !6150, !DIExpression(), !6152)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #6, !dbg !6153
    #dbg_value(i32 %3, !6151, !DIExpression(), !6152)
  switch i32 %1, label %12 [
    i32 0, label %4
    i32 1, label %7
  ], !dbg !6154

4:                                                ; preds = %2
  %5 = mul nsw i32 %3, 34, !dbg !6156
  %6 = add nsw i32 %5, 226, !dbg !6158
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #6, !dbg !6159
  br label %12, !dbg !6160

7:                                                ; preds = %2
  %8 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #6, !dbg !6162
  %9 = icmp eq i32 %8, 0, !dbg !6165
  br i1 %9, label %11, label %10, !dbg !6166

10:                                               ; preds = %7
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 208) #6, !dbg !6167
  br label %11, !dbg !6169

11:                                               ; preds = %10, %7
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #6, !dbg !6170
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0xC02BC71C40000000, float noundef 1.000000e+04) #6, !dbg !6171
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #6, !dbg !6172
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #6, !dbg !6173
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #6, !dbg !6174
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #6, !dbg !6175
  br label %12, !dbg !6176

12:                                               ; preds = %4, %2, %11
  ret i32 undef, !dbg !6177
}

; Function Attrs: noimplicitfloat
declare !dbg !6178 dso_local void @BtlMove_MoveVertical(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ChangeRandomCharaHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !6179 {
    #dbg_value(ptr %0, !6181, !DIExpression(), !6184)
    #dbg_value(i32 %1, !6182, !DIExpression(), !6184)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !6185
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !6186
    #dbg_value(ptr addrspace(271) %4, !6183, !DIExpression(), !6184)
  %5 = icmp eq i32 %1, 1, !dbg !6187
  br i1 %5, label %6, label %35, !dbg !6189

6:                                                ; preds = %2
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !6190
  switch i32 %7, label %34 [
    i32 0, label %8
    i32 1, label %24
    i32 2, label %32
  ], !dbg !6192

8:                                                ; preds = %6
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #6, !dbg !6193
  tail call void @BtlAct_SetFormRandom(ptr noundef %0) #6, !dbg !6195
  %9 = load i32, ptr %0, align 4, !dbg !6196
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !6197
  %11 = load i32, ptr %10, align 4, !dbg !6197
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !6198
  %13 = load i32, ptr %12, align 4, !dbg !6198
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !6199
  %15 = load i32, ptr %14, align 4, !dbg !6199
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !6200
  %17 = load i32, ptr %16, align 4, !dbg !6200
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !6201
  %19 = load i32, ptr %18, align 4, !dbg !6201
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !6202
  %21 = load i32, ptr %20, align 4, !dbg !6202
  tail call void @BtlChange_RequestChara(i32 noundef %9, i32 noundef %11, i32 noundef %13, i32 noundef %15, i32 noundef %17, i32 noundef %19, i32 noundef %21) #6, !dbg !6203
  %22 = load i32, ptr addrspace(271) %4, align 4, !dbg !6204
  %23 = add nsw i32 %22, 1, !dbg !6205
  store i32 %23, ptr addrspace(271) %4, align 4, !dbg !6206
  br label %34, !dbg !6207

24:                                               ; preds = %6
  %25 = load i32, ptr %0, align 4, !dbg !6208
  %26 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %25) #6, !dbg !6210
  %27 = icmp eq i32 %26, 0, !dbg !6211
  br i1 %27, label %34, label %28, !dbg !6212

28:                                               ; preds = %24
  %29 = load i32, ptr %0, align 4, !dbg !6213
  tail call void @BtlChange_SetReady(i32 noundef %29) #6, !dbg !6215
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 0, float noundef 0.000000e+00) #6, !dbg !6216
  %30 = load i32, ptr addrspace(271) %4, align 4, !dbg !6217
  %31 = add nsw i32 %30, 1, !dbg !6218
  store i32 %31, ptr addrspace(271) %4, align 4, !dbg !6219
  br label %34, !dbg !6220

32:                                               ; preds = %6
  %33 = load i32, ptr %0, align 4, !dbg !6221
  tail call void @BtlChange_SetDone(i32 noundef %33) #6, !dbg !6222
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #6, !dbg !6223
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #6, !dbg !6224
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #6, !dbg !6225
  br label %34, !dbg !6226

34:                                               ; preds = %24, %28, %6, %32, %8
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #6, !dbg !6227
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 310) #6, !dbg !6228
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #6, !dbg !6229
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #6, !dbg !6230
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #6, !dbg !6231
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #6, !dbg !6232
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #6, !dbg !6233
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #6, !dbg !6234
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #6, !dbg !6235
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #6, !dbg !6236
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 27) #6, !dbg !6237
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #6, !dbg !6238
  br label %35, !dbg !6239

35:                                               ; preds = %34, %2
  ret i32 undef, !dbg !6240
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActThrow_SetupDamage(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !6241 {
    #dbg_value(ptr %0, !6243, !DIExpression(), !6257)
    #dbg_value(i32 %1, !6244, !DIExpression(), !6257)
  %3 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #6, !dbg !6258
    #dbg_value(ptr addrspace(271) %3, !6245, !DIExpression(), !6257)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !6259
  %5 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef 8589934592, i32 noundef 0, i32 noundef 3) #6, !dbg !6260
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3476, !dbg !6261
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3488, !dbg !6262
  %8 = icmp ne i32 %1, 0, !dbg !6263
  %9 = zext i1 %8 to i32, !dbg !6265
  %10 = add nsw i32 %5, %9, !dbg !6265
  store i32 %10, ptr %7, align 4, !dbg !6257
  %11 = tail call i32 @BtlAtk_GetDamage(ptr noundef %0) #6, !dbg !6266
    #dbg_value(i32 %11, !6246, !DIExpression(), !6257)
  store i32 %11, ptr %6, align 4, !dbg !6267
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3480, !dbg !6268
  store i32 %11, ptr %12, align 4, !dbg !6269
  %13 = load i32, ptr %7, align 4, !dbg !6270
  %14 = add nsw i32 %13, 5, !dbg !6271
  %15 = sdiv i32 %11, %14, !dbg !6272
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3484, !dbg !6273
  store i32 %15, ptr %16, align 4, !dbg !6274
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3492, !dbg !6275
  %18 = icmp slt i32 %11, 1, !dbg !6276
  %19 = select i1 %18, i32 268435968, i32 268435456, !dbg !6278
  store i32 %19, ptr %17, align 4, !dbg !6257
  %20 = srem i32 %15, 10, !dbg !6279
    #dbg_value(i32 %20, !6247, !DIExpression(), !6257)
  %21 = icmp eq i32 %20, 0, !dbg !6280
  br i1 %21, label %31, label %22, !dbg !6281

22:                                               ; preds = %2
  %23 = sub nsw i32 %15, %20, !dbg !6282
  %24 = add nsw i32 %23, 10, !dbg !6283
    #dbg_value(i32 %24, !6254, !DIExpression(), !6284)
  %25 = sext i32 %24 to i64, !dbg !6285
  %26 = sext i32 %13 to i64, !dbg !6287
  %27 = mul nsw i64 %25, %26, !dbg !6288
  %28 = sext i32 %11 to i64, !dbg !6289
  %29 = icmp slt i64 %27, %28, !dbg !6290
  br i1 %29, label %30, label %31, !dbg !6291

30:                                               ; preds = %22
  store i32 %24, ptr %16, align 4, !dbg !6292
  br label %31, !dbg !6294

31:                                               ; preds = %22, %30, %2
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3496, !dbg !6295
  store i32 0, ptr %32, align 4, !dbg !6296
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3500, !dbg !6297
  store i32 0, ptr %33, align 4, !dbg !6298
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3504, !dbg !6299
  store i32 0, ptr %34, align 4, !dbg !6300
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3508, !dbg !6301
  store i32 0, ptr %35, align 4, !dbg !6302
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 3512, !dbg !6303
  store i32 0, ptr %36, align 4, !dbg !6304
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3516, !dbg !6305
  store i32 0, ptr %37, align 4, !dbg !6306
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 3520, !dbg !6307
  store i32 -1, ptr %38, align 4, !dbg !6308
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3524, !dbg !6309
  store i32 -1, ptr %39, align 4, !dbg !6310
  %40 = tail call i32 @BtlOpp_GetParamWord0(ptr noundef nonnull %0) #6, !dbg !6311
  %41 = and i32 %40, 128, !dbg !6312
    #dbg_value(i32 %41, !6248, !DIExpression(), !6257)
  %42 = icmp eq i32 %41, 0, !dbg !6313
  br i1 %42, label %43, label %59, !dbg !6315

43:                                               ; preds = %31
  %44 = tail call i32 @BtlAtk_GetThrowParamC(ptr noundef nonnull %0) #6, !dbg !6316
    #dbg_value(i32 %44, !6250, !DIExpression(), !6257)
  %45 = tail call i32 @BtlAtk_GetThrowParamE(ptr noundef nonnull %0) #6, !dbg !6318
    #dbg_value(i32 %45, !6249, !DIExpression(), !6257)
  %46 = icmp sgt i32 %44, 0, !dbg !6319
  %47 = icmp sgt i32 %45, 0
  %48 = select i1 %46, i1 true, i1 %47, !dbg !6321
  br i1 %48, label %49, label %59, !dbg !6321

49:                                               ; preds = %43
  %50 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef 131072, i32 noundef 0, i32 noundef 0) #6, !dbg !6322
    #dbg_value(i32 %50, !6251, !DIExpression(), !6257)
  %51 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef 262144, i32 noundef 0, i32 noundef 2) #6, !dbg !6324
    #dbg_value(i32 %51, !6252, !DIExpression(), !6257)
  %52 = sub nsw i32 %51, %50, !dbg !6325
  %53 = sdiv i32 %52, 2, !dbg !6326
    #dbg_value(i32 %53, !6253, !DIExpression(), !6257)
  %54 = tail call i32 @llvm.smax.i32(i32 %53, i32 1), !dbg !6327
    #dbg_value(i32 %54, !6253, !DIExpression(), !6257)
  store i32 %44, ptr %32, align 4, !dbg !6329
  store i32 %44, ptr %33, align 4, !dbg !6330
  %55 = sdiv i32 %44, %54, !dbg !6331
  %56 = add nsw i32 %55, 1, !dbg !6332
  store i32 %56, ptr %34, align 4, !dbg !6333
  store i32 %45, ptr %35, align 4, !dbg !6334
  store i32 %45, ptr %36, align 4, !dbg !6335
  %57 = sdiv i32 %45, %54, !dbg !6336
  %58 = add nsw i32 %57, 1, !dbg !6337
  store i32 %58, ptr %37, align 4, !dbg !6338
  store i32 %50, ptr %38, align 4, !dbg !6339
  store i32 %51, ptr %39, align 4, !dbg !6340
  br label %59, !dbg !6341

59:                                               ; preds = %49, %43, %31
  ret void, !dbg !6342
}

; Function Attrs: noimplicitfloat
declare !dbg !6343 dso_local i32 @BtlAtk_GetDamage(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6344 dso_local i32 @BtlAtk_GetThrowParamC(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6345 dso_local i32 @BtlAtk_GetThrowParamE(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActThrow_TurnByRootYaw(ptr noundef %0) local_unnamed_addr #0 !dbg !6346 {
  %2 = alloca %struct.Quat, align 4, !DIAssignID !6376
    #dbg_assign(i1 poison, !6351, !DIExpression(), !6376, ptr %2, !DIExpression(), !6377)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !6378
    #dbg_assign(i1 poison, !6359, !DIExpression(), !6378, ptr %3, !DIExpression(), !6377)
    #dbg_value(ptr %0, !6348, !DIExpression(), !6377)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !6379
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !6380
  %4 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #6, !dbg !6381
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2880, !dbg !6382
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !6383
    #dbg_value(ptr addrspace(271) %6, !6349, !DIExpression(), !6377)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !6384
  br i1 %7, label %34, label %8, !dbg !6385

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6, !dbg !6386
  %10 = load i16, ptr addrspace(271) %9, align 2, !dbg !6386
  %11 = icmp eq i16 %10, 0, !dbg !6387
  br i1 %11, label %34, label %12, !dbg !6388

12:                                               ; preds = %8
  %13 = zext i16 %10 to i32, !dbg !6389
    #dbg_value(float 0.000000e+00, !6360, !DIExpression(), !6377)
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %6, i32 %13, !dbg !6390
    #dbg_value(ptr addrspace(271) %14, !6350, !DIExpression(), !6377)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 2, !dbg !6391
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !6392
    #dbg_value(i16 %16, !6361, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !6377)
  %17 = icmp eq i16 %16, 0, !dbg !6393
  br i1 %17, label %27, label %18, !dbg !6394

18:                                               ; preds = %12
  %19 = load i16, ptr addrspace(271) %14, align 4, !dbg !6395
  %20 = and i16 %19, 1, !dbg !6396
  %21 = icmp eq i16 %20, 0, !dbg !6397
    #dbg_value(i64 poison, !6362, !DIExpression(), !6377)
    #dbg_value(i64 poison, !6362, !DIExpression(), !6377)
  %22 = select i1 %21, i32 20, i32 4
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %22, !dbg !6398
  %24 = load i64, ptr addrspace(271) %23, align 4, !dbg !6398
    #dbg_value(i64 %24, !6362, !DIExpression(), !6377)
  call void @Quat_Unpack(ptr noundef nonnull %2, i64 noundef %24) #6, !dbg !6399
  call void @Quat_ToEuler(ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !6400
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !6401
  %26 = load float, ptr %25, align 4, !dbg !6402
    #dbg_value(float %26, !6360, !DIExpression(), !6377)
  br label %27, !dbg !6403

27:                                               ; preds = %18, %12
  %28 = phi float [ %26, %18 ], [ 0.000000e+00, %12 ], !dbg !6404
    #dbg_value(float %28, !6360, !DIExpression(), !6377)
    #dbg_value(float 0.000000e+00, !6372, !DIExpression(), !6405)
  %29 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #6, !dbg !6406
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 148, !dbg !6407
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !6407
  %32 = fsub float %31, %28, !dbg !6408
  %33 = call float @BtlUtil_WrapAngle(float noundef %32) #6, !dbg !6409
    #dbg_value(float %33, !6374, !DIExpression(), !6405)
    #dbg_value(ptr %0, !6375, !DIExpression(), !6405)
  call void @BtlMove_SetHeading(ptr noundef %0, float noundef %33, float noundef 0.000000e+00) #6, !dbg !6410
  br label %34, !dbg !6411

34:                                               ; preds = %27, %8, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !6412
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !6412
  ret void, !dbg !6413
}

; Function Attrs: noimplicitfloat
declare !dbg !6414 dso_local void @Quat_Unpack(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6418 dso_local void @Quat_ToEuler(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.sadd.sat.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!401, !402, !403, !404, !405, !406, !407}
!llvm.ident = !{!408}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sSatanBuuRushHit", scope: !2, file: !383, line: 458, type: !395, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !380, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!4 = !{!5, !8, !158, !161, !164, !167, !170, !173, !176, !204, !207, !210, !99, !213, !216, !217, !218, !219, !222, !244, !7, !329, !332, !335, !338, !341, !364, !370, !371, !379, !362, !368}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DISubroutineType(types: !10)
!10 = !{!5, !11}
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGChr", file: !13, line: 175, baseType: !14)
!13 = !DIFile(filename: "include/battle/btl_act_g.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGChr", file: !13, line: 151, size: 45056, elements: !15)
!15 = !{!16, !17, !18, !19, !20, !26, !30, !34, !35, !39, !40, !44, !61, !65, !66, !70, !102, !103, !107, !111, !134, !138, !154}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !14, file: !13, line: 152, baseType: !5, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !14, file: !13, line: 153, baseType: !5, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !14, file: !13, line: 154, baseType: !5, size: 32, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !14, file: !13, line: 155, baseType: !5, size: 32, offset: 96)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !14, file: !13, line: 156, baseType: !21, size: 7680, offset: 128)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 7680, elements: !24)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !23)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25}
!25 = !DISubrange(count: 960)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !14, file: !13, line: 157, baseType: !27, size: 640, offset: 7808)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 640, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 20)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !14, file: !13, line: 158, baseType: !31, size: 10784, offset: 8448)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 10784, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 1348)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !14, file: !13, line: 159, baseType: !5, size: 32, offset: 19232)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !14, file: !13, line: 160, baseType: !36, size: 64, offset: 19264)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 8)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "holdAction", scope: !14, file: !13, line: 161, baseType: !5, size: 32, offset: 19328)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !14, file: !13, line: 162, baseType: !41, size: 8448, offset: 19360)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 8448, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 1056)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "queue", scope: !14, file: !13, line: 163, baseType: !45, size: 416, offset: 27808)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGQueue", file: !13, line: 130, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGQueue", file: !13, line: 116, size: 416, elements: !47)
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !46, file: !13, line: 117, baseType: !5, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !46, file: !13, line: 118, baseType: !5, size: 32, offset: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "perHit", scope: !46, file: !13, line: 119, baseType: !5, size: 32, offset: 64)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !46, file: !13, line: 120, baseType: !5, size: 32, offset: 96)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !13, line: 121, baseType: !5, size: 32, offset: 128)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !46, file: !13, line: 122, baseType: !5, size: 32, offset: 160)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealth", scope: !46, file: !13, line: 123, baseType: !5, size: 32, offset: 192)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealthStep", scope: !46, file: !13, line: 124, baseType: !5, size: 32, offset: 224)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !46, file: !13, line: 125, baseType: !5, size: 32, offset: 256)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "drainKi", scope: !46, file: !13, line: 126, baseType: !5, size: 32, offset: 288)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "drainKiStep", scope: !46, file: !13, line: 127, baseType: !5, size: 32, offset: 320)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !46, file: !13, line: 128, baseType: !5, size: 32, offset: 352)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "drainTo", scope: !46, file: !13, line: 129, baseType: !5, size: 32, offset: 384)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC8", scope: !14, file: !13, line: 164, baseType: !62, size: 1056, offset: 28224)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1056, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 132)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "clashPower", scope: !14, file: !13, line: 165, baseType: !5, size: 32, offset: 29280)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unkE50", scope: !14, file: !13, line: 166, baseType: !67, size: 512, offset: 29312)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 512, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 64)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "thr", scope: !14, file: !13, line: 167, baseType: !71, size: 832, offset: 29824)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGThrow", file: !13, line: 59, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGThrow", file: !13, line: 32, size: 832, elements: !73)
!73 = !{!74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !101}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "tech", scope: !72, file: !13, line: 33, baseType: !5, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "atkSide", scope: !72, file: !13, line: 34, baseType: !5, size: 32, offset: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "defSide", scope: !72, file: !13, line: 35, baseType: !5, size: 32, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !72, file: !13, line: 36, baseType: !5, size: 32, offset: 96)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !72, file: !13, line: 37, baseType: !5, size: 32, offset: 128)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !72, file: !13, line: 38, baseType: !5, size: 32, offset: 160)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !72, file: !13, line: 39, baseType: !5, size: 32, offset: 192)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !72, file: !13, line: 40, baseType: !5, size: 32, offset: 224)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !72, file: !13, line: 41, baseType: !5, size: 32, offset: 256)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !72, file: !13, line: 42, baseType: !5, size: 32, offset: 288)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !72, file: !13, line: 43, baseType: !5, size: 32, offset: 320)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !72, file: !13, line: 44, baseType: !5, size: 32, offset: 352)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !72, file: !13, line: 45, baseType: !5, size: 32, offset: 384)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !72, file: !13, line: 46, baseType: !5, size: 32, offset: 416)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !72, file: !13, line: 47, baseType: !5, size: 32, offset: 448)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !72, file: !13, line: 48, baseType: !5, size: 32, offset: 480)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !72, file: !13, line: 49, baseType: !5, size: 32, offset: 512)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !72, file: !13, line: 50, baseType: !5, size: 32, offset: 544)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !72, file: !13, line: 51, baseType: !5, size: 32, offset: 576)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !72, file: !13, line: 52, baseType: !5, size: 32, offset: 608)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !72, file: !13, line: 53, baseType: !5, size: 32, offset: 640)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !72, file: !13, line: 54, baseType: !5, size: 32, offset: 672)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !72, file: !13, line: 55, baseType: !5, size: 32, offset: 704)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !72, file: !13, line: 56, baseType: !5, size: 32, offset: 736)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !72, file: !13, line: 57, baseType: !99, size: 32, offset: 768)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !100)
!100 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !72, file: !13, line: 58, baseType: !99, size: 32, offset: 800)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "rushHits", scope: !14, file: !13, line: 168, baseType: !5, size: 32, offset: 30656)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "stepFrame", scope: !14, file: !13, line: 169, baseType: !104, size: 160, offset: 30688)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !99, size: 160, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 5)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unkF10", scope: !14, file: !13, line: 170, baseType: !108, size: 1280, offset: 30848)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1280, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 160)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !14, file: !13, line: 171, baseType: !112, size: 608, offset: 32128)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGReact", file: !13, line: 82, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGReact", file: !13, line: 62, size: 608, elements: !114)
!114 = !{!115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "reaction", scope: !113, file: !13, line: 63, baseType: !5, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !113, file: !13, line: 64, baseType: !5, size: 32, offset: 32)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !113, file: !13, line: 65, baseType: !5, size: 32, offset: 64)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !113, file: !13, line: 66, baseType: !5, size: 32, offset: 96)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !113, file: !13, line: 67, baseType: !5, size: 32, offset: 128)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "silent", scope: !113, file: !13, line: 68, baseType: !5, size: 32, offset: 160)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !113, file: !13, line: 69, baseType: !99, size: 32, offset: 192)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !113, file: !13, line: 70, baseType: !99, size: 32, offset: 224)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "turnYaw", scope: !113, file: !13, line: 71, baseType: !99, size: 32, offset: 256)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "turnPitch", scope: !113, file: !13, line: 72, baseType: !99, size: 32, offset: 288)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "launchA", scope: !113, file: !13, line: 73, baseType: !99, size: 32, offset: 320)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "launchB", scope: !113, file: !13, line: 74, baseType: !99, size: 32, offset: 352)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "stun", scope: !113, file: !13, line: 75, baseType: !5, size: 32, offset: 384)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !113, file: !13, line: 76, baseType: !5, size: 32, offset: 416)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !113, file: !13, line: 77, baseType: !5, size: 32, offset: 448)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !113, file: !13, line: 78, baseType: !5, size: 32, offset: 480)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !113, file: !13, line: 79, baseType: !5, size: 32, offset: 512)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !113, file: !13, line: 80, baseType: !5, size: 32, offset: 544)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !113, file: !13, line: 81, baseType: !5, size: 32, offset: 576)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unkFFC", scope: !14, file: !13, line: 172, baseType: !135, size: 5760, offset: 32736)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 5760, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 720)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !14, file: !13, line: 173, baseType: !139, size: 384, offset: 38496)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGForm", file: !13, line: 98, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGForm", file: !13, line: 85, size: 384, elements: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !140, file: !13, line: 86, baseType: !5, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !140, file: !13, line: 87, baseType: !5, size: 32, offset: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !140, file: !13, line: 88, baseType: !5, size: 32, offset: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !140, file: !13, line: 89, baseType: !5, size: 32, offset: 96)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !140, file: !13, line: 90, baseType: !5, size: 32, offset: 128)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !140, file: !13, line: 91, baseType: !5, size: 32, offset: 160)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !140, file: !13, line: 92, baseType: !5, size: 32, offset: 192)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !140, file: !13, line: 93, baseType: !5, size: 32, offset: 224)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !140, file: !13, line: 94, baseType: !5, size: 32, offset: 256)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !140, file: !13, line: 95, baseType: !5, size: 32, offset: 288)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !140, file: !13, line: 96, baseType: !5, size: 32, offset: 320)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !140, file: !13, line: 97, baseType: !5, size: 32, offset: 352)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk12FC", scope: !14, file: !13, line: 174, baseType: !155, size: 6176, offset: 38880)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 6176, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 772)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DISubroutineType(types: !160)
!160 = !{null, !11, !5, !99}
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 32)
!162 = !DISubroutineType(types: !163)
!163 = !{null, !11, !99, !99}
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !165, size: 32)
!165 = !DISubroutineType(types: !166)
!166 = !{null, !11, !5, !5}
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 32)
!168 = !DISubroutineType(types: !169)
!169 = !{null, !11, !5}
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 32)
!171 = !DISubroutineType(types: !172)
!172 = !{!5, !11, !5}
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 32)
!174 = !DISubroutineType(types: !175)
!175 = !{null, !11}
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 32)
!177 = !DISubroutineType(types: !178)
!178 = !{!179, !11}
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!180 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGPose", file: !13, line: 29, baseType: !181)
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGPose", file: !13, line: 15, size: 1280, elements: !182)
!182 = !{!183, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203}
!183 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !181, file: !13, line: 16, baseType: !184, size: 128)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !185, line: 13, baseType: !186)
!185 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!186 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !185, line: 8, size: 128, elements: !187)
!187 = !{!188, !189, !190, !191}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !186, file: !185, line: 9, baseType: !100, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !186, file: !185, line: 10, baseType: !100, size: 32, offset: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !186, file: !185, line: 11, baseType: !100, size: 32, offset: 64)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !186, file: !185, line: 12, baseType: !100, size: 32, offset: 96)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !181, file: !13, line: 17, baseType: !184, size: 128, offset: 128)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !181, file: !13, line: 18, baseType: !184, size: 128, offset: 256)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !181, file: !13, line: 19, baseType: !184, size: 128, offset: 384)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "moved", scope: !181, file: !13, line: 20, baseType: !184, size: 128, offset: 512)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !181, file: !13, line: 21, baseType: !184, size: 128, offset: 640)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !181, file: !13, line: 22, baseType: !184, size: 128, offset: 768)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "impulse", scope: !181, file: !13, line: 23, baseType: !184, size: 128, offset: 896)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !181, file: !13, line: 24, baseType: !184, size: 128, offset: 1024)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !181, file: !13, line: 25, baseType: !99, size: 32, offset: 1152)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !181, file: !13, line: 26, baseType: !99, size: 32, offset: 1184)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !181, file: !13, line: 27, baseType: !99, size: 32, offset: 1216)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "fallSpeed", scope: !181, file: !13, line: 28, baseType: !99, size: 32, offset: 1248)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !205, size: 32)
!205 = !DISubroutineType(types: !206)
!206 = !{!5, !11, !5, !99, !5}
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !208, size: 32)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !11, !5, !5, !5, !99, !99}
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !211, size: 32)
!211 = !DISubroutineType(types: !212)
!212 = !{!5, !11, !5, !5}
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 32)
!214 = !DISubroutineType(types: !215)
!215 = !{!99, !11, !5}
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!217 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !218)
!218 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!220 = !DISubroutineType(types: !221)
!221 = !{!99, !11}
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!223 = !DISubroutineType(types: !224)
!224 = !{!225, !11}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 32)
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGGauge", file: !13, line: 113, baseType: !227)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGGauge", file: !13, line: 101, size: 768, elements: !228)
!228 = !{!229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !242}
!229 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !227, file: !13, line: 102, baseType: !5, size: 32)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !227, file: !13, line: 103, baseType: !5, size: 32, offset: 32)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !227, file: !13, line: 104, baseType: !5, size: 32, offset: 64)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !227, file: !13, line: 105, baseType: !5, size: 32, offset: 96)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !227, file: !13, line: 106, baseType: !5, size: 32, offset: 128)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !227, file: !13, line: 107, baseType: !5, size: 32, offset: 160)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !227, file: !13, line: 108, baseType: !5, size: 32, offset: 192)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !227, file: !13, line: 109, baseType: !5, size: 32, offset: 224)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !227, file: !13, line: 110, baseType: !5, size: 32, offset: 256)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !227, file: !13, line: 111, baseType: !239, size: 320, offset: 288)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 320, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 40)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !227, file: !13, line: 112, baseType: !243, size: 160, offset: 608)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 160, elements: !105)
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlSuperChr", file: !246, line: 108, baseType: !247)
!246 = !DIFile(filename: "include/battle/btl_act_f.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlSuperChr", file: !246, line: 54, size: 45056, elements: !248)
!248 = !{!249, !250, !254, !255, !256, !257, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !278, !279, !280, !281, !285, !286, !287, !291, !292, !296, !297, !301, !302, !304, !305, !306, !307, !308, !309, !313, !314, !315, !316, !317, !318, !319, !320, !324, !325}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !247, file: !246, line: 55, baseType: !5, size: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !247, file: !246, line: 56, baseType: !251, size: 7776, offset: 32)
!251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 7776, elements: !252)
!252 = !{!253}
!253 = !DISubrange(count: 972)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !247, file: !246, line: 57, baseType: !27, size: 640, offset: 7808)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !247, file: !246, line: 58, baseType: !31, size: 10784, offset: 8448)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !247, file: !246, line: 59, baseType: !5, size: 32, offset: 19232)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !247, file: !246, line: 60, baseType: !258, size: 8544, offset: 19264)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 8544, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 1068)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "dmgUnk0", scope: !247, file: !246, line: 63, baseType: !5, size: 32, offset: 27808)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "dmgTotal", scope: !247, file: !246, line: 64, baseType: !5, size: 32, offset: 27840)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "dmgPerHit", scope: !247, file: !246, line: 65, baseType: !5, size: 32, offset: 27872)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "dmgHits", scope: !247, file: !246, line: 66, baseType: !5, size: 32, offset: 27904)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "dmgFlags", scope: !247, file: !246, line: 67, baseType: !5, size: 32, offset: 27936)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "dmgUnk14", scope: !247, file: !246, line: 68, baseType: !5, size: 32, offset: 27968)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealth", scope: !247, file: !246, line: 69, baseType: !5, size: 32, offset: 28000)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealthStep", scope: !247, file: !246, line: 70, baseType: !5, size: 32, offset: 28032)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "dmgUnk20", scope: !247, file: !246, line: 71, baseType: !5, size: 32, offset: 28064)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "drainKi", scope: !247, file: !246, line: 72, baseType: !5, size: 32, offset: 28096)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "drainKiStep", scope: !247, file: !246, line: 73, baseType: !5, size: 32, offset: 28128)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !247, file: !246, line: 74, baseType: !5, size: 32, offset: 28160)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "drainTo", scope: !247, file: !246, line: 75, baseType: !5, size: 32, offset: 28192)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC8", scope: !247, file: !246, line: 76, baseType: !275, size: 960, offset: 28224)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 960, elements: !276)
!276 = !{!277}
!277 = !DISubrange(count: 120)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "cooldown", scope: !247, file: !246, line: 77, baseType: !5, size: 32, offset: 29184)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "charge", scope: !247, file: !246, line: 78, baseType: !99, size: 32, offset: 29216)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "chargeFull", scope: !247, file: !246, line: 79, baseType: !5, size: 32, offset: 29248)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4C", scope: !247, file: !246, line: 80, baseType: !282, size: 128, offset: 29280)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !283)
!283 = !{!284}
!284 = !DISubrange(count: 16)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !247, file: !246, line: 81, baseType: !5, size: 32, offset: 29408)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "unkE60", scope: !247, file: !246, line: 82, baseType: !5, size: 32, offset: 29440)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unkE64", scope: !247, file: !246, line: 83, baseType: !288, size: 768, offset: 29472)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 768, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 96)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "unkEC4", scope: !247, file: !246, line: 84, baseType: !5, size: 32, offset: 30240)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "unkEC8", scope: !247, file: !246, line: 85, baseType: !293, size: 256, offset: 30272)
!293 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 256, elements: !294)
!294 = !{!295}
!295 = !DISubrange(count: 32)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "unkEE8", scope: !247, file: !246, line: 86, baseType: !5, size: 32, offset: 30528)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unkEEC", scope: !247, file: !246, line: 87, baseType: !298, size: 96, offset: 30560)
!298 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !299)
!299 = !{!300}
!300 = !DISubrange(count: 12)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "rushHits", scope: !247, file: !246, line: 89, baseType: !5, size: 32, offset: 30656)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "unkEFC", scope: !247, file: !246, line: 90, baseType: !303, size: 160, offset: 30688)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 160, elements: !28)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "rushFrames", scope: !247, file: !246, line: 91, baseType: !5, size: 32, offset: 30848)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "rushFrameA", scope: !247, file: !246, line: 92, baseType: !5, size: 32, offset: 30880)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "rushFrameB", scope: !247, file: !246, line: 93, baseType: !5, size: 32, offset: 30912)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "rushStepA", scope: !247, file: !246, line: 94, baseType: !5, size: 32, offset: 30944)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "rushStepB", scope: !247, file: !246, line: 95, baseType: !5, size: 32, offset: 30976)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "unkF24", scope: !247, file: !246, line: 96, baseType: !310, size: 7520, offset: 31008)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 7520, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 940)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "formChara", scope: !247, file: !246, line: 98, baseType: !5, size: 32, offset: 38528)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "formCostume", scope: !247, file: !246, line: 99, baseType: !5, size: 32, offset: 38560)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk12D8", scope: !247, file: !246, line: 100, baseType: !36, size: 64, offset: 38592)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "form14", scope: !247, file: !246, line: 101, baseType: !5, size: 32, offset: 38656)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "form18", scope: !247, file: !246, line: 102, baseType: !5, size: 32, offset: 38688)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "form1C", scope: !247, file: !246, line: 103, baseType: !5, size: 32, offset: 38720)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "form20", scope: !247, file: !246, line: 104, baseType: !5, size: 32, offset: 38752)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk12F0", scope: !247, file: !246, line: 105, baseType: !321, size: 5408, offset: 38784)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 5408, elements: !322)
!322 = !{!323}
!323 = !DISubrange(count: 676)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "inputClass", scope: !247, file: !246, line: 106, baseType: !5, size: 32, offset: 44192)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk1598", scope: !247, file: !246, line: 107, baseType: !326, size: 832, offset: 44224)
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 832, elements: !327)
!327 = !{!328}
!328 = !DISubrange(count: 104)
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 32)
!330 = !DISubroutineType(types: !331)
!331 = !{null, !11, !99}
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !333, size: 32)
!333 = !DISubroutineType(types: !334)
!334 = !{null, !11, !217, !217}
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !336, size: 32)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !11, !5, !5, !5}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !339, size: 32)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !11, !99, !99, !99}
!341 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !342, size: 32)
!342 = !DISubroutineType(types: !343)
!343 = !{!344, !11}
!344 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !345, size: 32)
!345 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGObj", file: !13, line: 148, baseType: !346)
!346 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGObj", file: !13, line: 145, size: 23072, elements: !347)
!347 = !{!348, !352}
!348 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !346, file: !13, line: 146, baseType: !349, size: 23040)
!349 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 23040, elements: !350)
!350 = !{!351}
!351 = !DISubrange(count: 2880)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !346, file: !13, line: 147, baseType: !353, size: 32, offset: 23040)
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !354, size: 32)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGAnim", file: !13, line: 142, baseType: !355)
!355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGAnim", file: !13, line: 139, size: 64, elements: !356)
!356 = !{!357, !361}
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !355, file: !13, line: 140, baseType: !358, size: 48)
!358 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 48, elements: !359)
!359 = !{!360}
!360 = !DISubrange(count: 6)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "rootTrack", scope: !355, file: !13, line: 141, baseType: !362, size: 16, offset: 48)
!362 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !363)
!363 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!364 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !365, size: 32)
!365 = !DISubroutineType(types: !366)
!366 = !{!5, !367, !368, !5, !5}
!367 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !345, size: 64)
!368 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !369)
!369 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!370 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !372, size: 32)
!372 = !DIDerivedType(tag: DW_TAG_typedef, name: "ActGTrack", file: !13, line: 137, baseType: !373)
!373 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ActGTrack", file: !13, line: 133, size: 224, elements: !374)
!374 = !{!375, !376, !377}
!375 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !373, file: !13, line: 134, baseType: !362, size: 16)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !373, file: !13, line: 135, baseType: !362, size: 16, offset: 16)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !373, file: !13, line: 136, baseType: !378, size: 192, offset: 32)
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !217, size: 192, elements: !359)
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !217, size: 32)
!380 = !{!381, !388, !0, !393, !396}
!381 = !DIGlobalVariableExpression(var: !382, expr: !DIExpression())
!382 = distinct !DIGlobalVariable(scope: null, file: !383, line: 2602, type: !384, isLocal: true, isDefinition: true)
!383 = !DIFile(filename: "src/battle/btl_act_f.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !385, size: 424, elements: !386)
!385 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!386 = !{!387}
!387 = !DISubrange(count: 53)
!388 = !DIGlobalVariableExpression(var: !389, expr: !DIExpression())
!389 = distinct !DIGlobalVariable(scope: null, file: !383, line: 3223, type: !390, isLocal: true, isDefinition: true)
!390 = !DICompositeType(tag: DW_TAG_array_type, baseType: !385, size: 88, elements: !391)
!391 = !{!392}
!392 = !DISubrange(count: 11)
!393 = !DIGlobalVariableExpression(var: !394, expr: !DIExpression())
!394 = distinct !DIGlobalVariable(name: "sCase07Committed", scope: !2, file: !383, line: 2223, type: !395, isLocal: true, isDefinition: true)
!395 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 512, elements: !283)
!396 = !DIGlobalVariableExpression(var: !397, expr: !DIExpression())
!397 = distinct !DIGlobalVariable(scope: null, file: !383, line: 2195, type: !398, isLocal: true, isDefinition: true)
!398 = !DICompositeType(tag: DW_TAG_array_type, baseType: !385, size: 640, elements: !399)
!399 = !{!400}
!400 = !DISubrange(count: 80)
!401 = !{i32 7, !"Dwarf Version", i32 4}
!402 = !{i32 2, !"Debug Info Version", i32 3}
!403 = !{i32 1, !"wchar_size", i32 2}
!404 = !{i32 8, !"PIC Level", i32 2}
!405 = !{i32 7, !"uwtable", i32 2}
!406 = !{i32 1, !"MaxTLSAlign", i32 65536}
!407 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!408 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!409 = distinct !DISubprogram(name: "BtlSuper_RequestCut", scope: !383, file: !383, line: 140, type: !410, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !413, keyInstructions: true)
!410 = !DISubroutineType(types: !411)
!411 = !{null, !412, !5}
!412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!413 = !{!414, !415, !416}
!414 = !DILocalVariable(name: "chr", arg: 1, scope: !409, file: !383, line: 140, type: !412)
!415 = !DILocalVariable(name: "cls", arg: 2, scope: !409, file: !383, line: 140, type: !5)
!416 = !DILocalVariable(name: "cut", scope: !409, file: !383, line: 141, type: !5)
!417 = !DILocation(line: 0, scope: !409)
!418 = !DILocation(line: 143, column: 5, scope: !409, atomGroup: 2, atomRank: 1)
!419 = !DILocation(line: 154, column: 5, scope: !409)
!420 = !DILocation(line: 155, column: 1, scope: !409, atomGroup: 9, atomRank: 1)
!421 = !DISubprogram(name: "ChrCam_RequestCut", scope: !383, file: !383, line: 52, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubroutineType(types: !423)
!423 = !{null, !412, !5, !5}
!424 = distinct !DISubprogram(name: "BtlSuper_SetStartFx", scope: !383, file: !383, line: 158, type: !410, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !425, keyInstructions: true)
!425 = !{!426, !427, !428}
!426 = !DILocalVariable(name: "chr", arg: 1, scope: !424, file: !383, line: 158, type: !412)
!427 = !DILocalVariable(name: "cls", arg: 2, scope: !424, file: !383, line: 158, type: !5)
!428 = !DILocalVariable(name: "bit", scope: !424, file: !383, line: 159, type: !5)
!429 = !DILocation(line: 0, scope: !424)
!430 = !DILocation(line: 161, column: 5, scope: !424, atomGroup: 2, atomRank: 1)
!431 = !DILocation(line: 172, column: 5, scope: !424)
!432 = !DILocation(line: 173, column: 1, scope: !424, atomGroup: 9, atomRank: 1)
!433 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !383, file: !383, line: 50, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!434 = distinct !DISubprogram(name: "BtlSuper_SetClassFlag", scope: !383, file: !383, line: 176, type: !422, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !435, keyInstructions: true)
!435 = !{!436, !437, !438, !439}
!436 = !DILocalVariable(name: "chr", arg: 1, scope: !434, file: !383, line: 176, type: !412)
!437 = !DILocalVariable(name: "cls", arg: 2, scope: !434, file: !383, line: 176, type: !5)
!438 = !DILocalVariable(name: "force", arg: 3, scope: !434, file: !383, line: 176, type: !5)
!439 = !DILocalVariable(name: "flag", scope: !434, file: !383, line: 177, type: !5)
!440 = !DILocation(line: 0, scope: !434)
!441 = !DILocation(line: 179, column: 15, scope: !442, atomGroup: 2, atomRank: 2)
!442 = distinct !DILexicalBlock(scope: !434, file: !383, line: 179, column: 9)
!443 = !DILocation(line: 179, column: 20, scope: !442, atomGroup: 2, atomRank: 1)
!444 = !DILocation(line: 182, column: 5, scope: !434, atomGroup: 5, atomRank: 1)
!445 = !DILocation(line: 193, column: 5, scope: !434)
!446 = !DILocation(line: 194, column: 1, scope: !434)
!447 = !DILocation(line: 194, column: 1, scope: !434, atomGroup: 12, atomRank: 1)
!448 = !DISubprogram(name: "BtlChar_SetFlag", scope: !383, file: !383, line: 45, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!449 = distinct !DISubprogram(name: "BtlSuper_RequestHitStop", scope: !383, file: !383, line: 197, type: !410, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !450, keyInstructions: true)
!450 = !{!451, !452}
!451 = !DILocalVariable(name: "chr", arg: 1, scope: !449, file: !383, line: 197, type: !412)
!452 = !DILocalVariable(name: "light", arg: 2, scope: !449, file: !383, line: 197, type: !5)
!453 = !DILocation(line: 0, scope: !449)
!454 = !DILocation(line: 198, column: 9, scope: !455, atomGroup: 1, atomRank: 2)
!455 = distinct !DILexicalBlock(scope: !449, file: !383, line: 198, column: 9)
!456 = !DILocation(line: 198, column: 9, scope: !455, atomGroup: 1, atomRank: 1)
!457 = !DILocation(line: 203, column: 9, scope: !458)
!458 = distinct !DILexicalBlock(scope: !455, file: !383, line: 202, column: 12)
!459 = !DILocation(line: 204, column: 9, scope: !458)
!460 = !DILocation(line: 205, column: 9, scope: !458)
!461 = !DILocation(line: 206, column: 9, scope: !458)
!462 = !DILocation(line: 0, scope: !455)
!463 = !DILocation(line: 211, column: 5, scope: !449)
!464 = !DILocation(line: 212, column: 1, scope: !449, atomGroup: 2, atomRank: 1)
!465 = distinct !DISubprogram(name: "BtlSuper_SetFiringFlags", scope: !383, file: !383, line: 215, type: !466, scopeLine: 215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !468, keyInstructions: true)
!466 = !DISubroutineType(types: !467)
!467 = !{null, !412}
!468 = !{!469}
!469 = !DILocalVariable(name: "chr", arg: 1, scope: !465, file: !383, line: 215, type: !412)
!470 = !DILocation(line: 0, scope: !465)
!471 = !DILocation(line: 216, column: 5, scope: !465)
!472 = !DILocation(line: 217, column: 5, scope: !465)
!473 = !DILocation(line: 218, column: 5, scope: !465)
!474 = !DILocation(line: 219, column: 10, scope: !475)
!475 = distinct !DILexicalBlock(scope: !465, file: !383, line: 219, column: 9)
!476 = !DILocation(line: 219, column: 10, scope: !475, atomGroup: 1, atomRank: 2)
!477 = !DILocation(line: 219, column: 37, scope: !475, atomGroup: 1, atomRank: 1)
!478 = !DILocation(line: 219, column: 41, scope: !475)
!479 = !DILocation(line: 219, column: 41, scope: !475, atomGroup: 2, atomRank: 2)
!480 = !DILocation(line: 219, column: 37, scope: !475, atomGroup: 2, atomRank: 1)
!481 = !DILocation(line: 220, column: 9, scope: !482)
!482 = distinct !DILexicalBlock(scope: !475, file: !383, line: 219, column: 69)
!483 = !DILocation(line: 221, column: 5, scope: !482)
!484 = !DILocation(line: 222, column: 1, scope: !465, atomGroup: 3, atomRank: 1)
!485 = !DISubprogram(name: "BtlChar_TestFlag", scope: !383, file: !383, line: 44, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubroutineType(types: !487)
!487 = !{!5, !412, !5}
!488 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !383, file: !383, line: 46, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = distinct !DISubprogram(name: "BtlSuper_SetClass", scope: !383, file: !383, line: 226, type: !410, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !490, keyInstructions: true)
!490 = !{!491, !492}
!491 = !DILocalVariable(name: "chr", arg: 1, scope: !489, file: !383, line: 226, type: !412)
!492 = !DILocalVariable(name: "cls", arg: 2, scope: !489, file: !383, line: 226, type: !5)
!493 = !DILocation(line: 0, scope: !489)
!494 = !DILocation(line: 227, column: 10, scope: !489)
!495 = !DILocation(line: 227, column: 21, scope: !489, atomGroup: 1, atomRank: 1)
!496 = !DILocation(line: 228, column: 1, scope: !489, atomGroup: 2, atomRank: 1)
!497 = distinct !DISubprogram(name: "BtlSuper_SetRushFlags", scope: !383, file: !383, line: 231, type: !466, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !498, keyInstructions: true)
!498 = !{!499}
!499 = !DILocalVariable(name: "chr", arg: 1, scope: !497, file: !383, line: 231, type: !412)
!500 = !DILocation(line: 0, scope: !497)
!501 = !DILocation(line: 232, column: 5, scope: !497)
!502 = !DILocation(line: 233, column: 5, scope: !497)
!503 = !DILocation(line: 234, column: 5, scope: !497)
!504 = !DILocation(line: 235, column: 5, scope: !497)
!505 = !DILocation(line: 236, column: 5, scope: !497)
!506 = !DILocation(line: 237, column: 5, scope: !497)
!507 = !DILocation(line: 238, column: 5, scope: !497)
!508 = !DILocation(line: 239, column: 1, scope: !497, atomGroup: 1, atomRank: 1)
!509 = distinct !DISubprogram(name: "BtlSuper_ShakeOnEvent", scope: !383, file: !383, line: 242, type: !422, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !510, keyInstructions: true)
!510 = !{!511, !512, !513, !514, !535, !536, !540, !543, !549, !550, !551, !552, !554, !556, !557, !558, !559, !560, !568, !569, !570, !571, !572, !574, !575, !576, !577, !578, !584, !585, !586, !587, !588, !590, !591, !592, !593}
!511 = !DILocalVariable(name: "chr", arg: 1, scope: !509, file: !383, line: 242, type: !412)
!512 = !DILocalVariable(name: "cls", arg: 2, scope: !509, file: !383, line: 242, type: !5)
!513 = !DILocalVariable(name: "kind", arg: 3, scope: !509, file: !383, line: 242, type: !5)
!514 = !DILocalVariable(name: "obj", scope: !509, file: !383, line: 243, type: !515)
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 32)
!516 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlSuperObj", file: !246, line: 41, baseType: !517)
!517 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlSuperObj", file: !246, line: 36, size: 24288, elements: !518)
!518 = !{!519, !523, !524, !528}
!519 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !517, file: !246, line: 37, baseType: !520, size: 20992)
!520 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 20992, elements: !521)
!521 = !{!522}
!522 = !DISubrange(count: 2624)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !517, file: !246, line: 38, baseType: !217, size: 32, offset: 20992)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "unkA44", scope: !517, file: !246, line: 39, baseType: !525, size: 3232, offset: 21024)
!525 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 3232, elements: !526)
!526 = !{!527}
!527 = !DISubrange(count: 404)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "subAnim", scope: !517, file: !246, line: 40, baseType: !529, size: 32, offset: 24256)
!529 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !530, size: 32)
!530 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlSuperAnimData", file: !246, line: 33, baseType: !531)
!531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlSuperAnimData", file: !246, line: 30, size: 32, elements: !532)
!532 = !{!533, !534}
!533 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !531, file: !246, line: 31, baseType: !362, size: 16)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !531, file: !246, line: 32, baseType: !362, size: 16, offset: 16)
!535 = !DILocalVariable(name: "flags", scope: !509, file: !383, line: 244, type: !217)
!536 = !DILocalVariable(name: "n", scope: !537, file: !383, line: 249, type: !5)
!537 = distinct !DILexicalBlock(scope: !538, file: !383, line: 248, column: 32)
!538 = distinct !DILexicalBlock(scope: !539, file: !383, line: 248, column: 13)
!539 = distinct !DILexicalBlock(scope: !509, file: !383, line: 246, column: 19)
!540 = !DILocalVariable(name: "frame", scope: !541, file: !383, line: 252, type: !5)
!541 = distinct !DILexicalBlock(scope: !542, file: !383, line: 251, column: 25)
!542 = distinct !DILexicalBlock(scope: !537, file: !383, line: 251, column: 17)
!543 = !DILocalVariable(name: "__r2l1", scope: !544, file: !383, line: 259, type: !100)
!544 = distinct !DILexicalBlock(scope: !545, file: !383, line: 259, column: 26)
!545 = distinct !DILexicalBlock(scope: !546, file: !383, line: 258, column: 45)
!546 = distinct !DILexicalBlock(scope: !547, file: !383, line: 258, column: 25)
!547 = distinct !DILexicalBlock(scope: !548, file: !383, line: 257, column: 54)
!548 = distinct !DILexicalBlock(scope: !541, file: !383, line: 257, column: 21)
!549 = !DILocalVariable(name: "__r2l2", scope: !544, file: !383, line: 259, type: !100)
!550 = !DILocalVariable(name: "__r2l3", scope: !544, file: !383, line: 259, type: !100)
!551 = !DILocalVariable(name: "__r2l4", scope: !544, file: !383, line: 259, type: !100)
!552 = !DILocalVariable(name: "__r2l5", scope: !544, file: !383, line: 259, type: !553)
!553 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 64)
!554 = !DILocalVariable(name: "__r2l6", scope: !555, file: !383, line: 260, type: !100)
!555 = distinct !DILexicalBlock(scope: !545, file: !383, line: 260, column: 26)
!556 = !DILocalVariable(name: "__r2l7", scope: !555, file: !383, line: 260, type: !100)
!557 = !DILocalVariable(name: "__r2l8", scope: !555, file: !383, line: 260, type: !100)
!558 = !DILocalVariable(name: "__r2l9", scope: !555, file: !383, line: 260, type: !100)
!559 = !DILocalVariable(name: "__r2l10", scope: !555, file: !383, line: 260, type: !553)
!560 = !DILocalVariable(name: "__r2l11", scope: !561, file: !383, line: 269, type: !100)
!561 = distinct !DILexicalBlock(scope: !562, file: !383, line: 269, column: 26)
!562 = distinct !DILexicalBlock(scope: !563, file: !383, line: 268, column: 45)
!563 = distinct !DILexicalBlock(scope: !564, file: !383, line: 268, column: 25)
!564 = distinct !DILexicalBlock(scope: !565, file: !383, line: 267, column: 51)
!565 = distinct !DILexicalBlock(scope: !566, file: !383, line: 267, column: 21)
!566 = distinct !DILexicalBlock(scope: !567, file: !383, line: 266, column: 32)
!567 = distinct !DILexicalBlock(scope: !542, file: !383, line: 266, column: 24)
!568 = !DILocalVariable(name: "__r2l12", scope: !561, file: !383, line: 269, type: !100)
!569 = !DILocalVariable(name: "__r2l13", scope: !561, file: !383, line: 269, type: !100)
!570 = !DILocalVariable(name: "__r2l14", scope: !561, file: !383, line: 269, type: !100)
!571 = !DILocalVariable(name: "__r2l15", scope: !561, file: !383, line: 269, type: !553)
!572 = !DILocalVariable(name: "__r2l16", scope: !573, file: !383, line: 270, type: !100)
!573 = distinct !DILexicalBlock(scope: !562, file: !383, line: 270, column: 26)
!574 = !DILocalVariable(name: "__r2l17", scope: !573, file: !383, line: 270, type: !100)
!575 = !DILocalVariable(name: "__r2l18", scope: !573, file: !383, line: 270, type: !100)
!576 = !DILocalVariable(name: "__r2l19", scope: !573, file: !383, line: 270, type: !100)
!577 = !DILocalVariable(name: "__r2l20", scope: !573, file: !383, line: 270, type: !553)
!578 = !DILocalVariable(name: "__r2l21", scope: !579, file: !383, line: 282, type: !100)
!579 = distinct !DILexicalBlock(scope: !580, file: !383, line: 282, column: 18)
!580 = distinct !DILexicalBlock(scope: !581, file: !383, line: 281, column: 37)
!581 = distinct !DILexicalBlock(scope: !582, file: !383, line: 281, column: 17)
!582 = distinct !DILexicalBlock(scope: !583, file: !383, line: 280, column: 32)
!583 = distinct !DILexicalBlock(scope: !539, file: !383, line: 280, column: 13)
!584 = !DILocalVariable(name: "__r2l22", scope: !579, file: !383, line: 282, type: !100)
!585 = !DILocalVariable(name: "__r2l23", scope: !579, file: !383, line: 282, type: !100)
!586 = !DILocalVariable(name: "__r2l24", scope: !579, file: !383, line: 282, type: !100)
!587 = !DILocalVariable(name: "__r2l25", scope: !579, file: !383, line: 282, type: !553)
!588 = !DILocalVariable(name: "__r2l26", scope: !589, file: !383, line: 283, type: !100)
!589 = distinct !DILexicalBlock(scope: !580, file: !383, line: 283, column: 18)
!590 = !DILocalVariable(name: "__r2l27", scope: !589, file: !383, line: 283, type: !100)
!591 = !DILocalVariable(name: "__r2l28", scope: !589, file: !383, line: 283, type: !100)
!592 = !DILocalVariable(name: "__r2l29", scope: !589, file: !383, line: 283, type: !100)
!593 = !DILocalVariable(name: "__r2l30", scope: !589, file: !383, line: 283, type: !553)
!594 = !DILocation(line: 0, scope: !509)
!595 = !DILocation(line: 243, column: 40, scope: !509, atomGroup: 1, atomRank: 3)
!596 = !DILocation(line: 244, column: 17, scope: !509, atomGroup: 2, atomRank: 2)
!597 = !DILocation(line: 246, column: 5, scope: !509, atomGroup: 3, atomRank: 1)
!598 = !DILocation(line: 248, column: 19, scope: !538)
!599 = !DILocation(line: 248, column: 19, scope: !538, atomGroup: 4, atomRank: 2)
!600 = !DILocation(line: 248, column: 19, scope: !538, atomGroup: 4, atomRank: 1)
!601 = !DILocation(line: 249, column: 21, scope: !537, atomGroup: 5, atomRank: 2)
!602 = !DILocation(line: 0, scope: !537)
!603 = !DILocation(line: 251, column: 19, scope: !542, atomGroup: 6, atomRank: 2)
!604 = !DILocation(line: 251, column: 19, scope: !542, atomGroup: 6, atomRank: 1)
!605 = !DILocation(line: 252, column: 29, scope: !541)
!606 = !DILocation(line: 0, scope: !541)
!607 = !DILocation(line: 254, column: 27, scope: !608, atomGroup: 8, atomRank: 1)
!608 = distinct !DILexicalBlock(scope: !541, file: !383, line: 254, column: 21)
!609 = !DILocation(line: 257, column: 46, scope: !548)
!610 = !DILocation(line: 257, column: 21, scope: !548)
!611 = !DILocation(line: 257, column: 21, scope: !548, atomGroup: 10, atomRank: 2)
!612 = !DILocation(line: 257, column: 21, scope: !548, atomGroup: 10, atomRank: 1)
!613 = !DILocation(line: 258, column: 31, scope: !546)
!614 = !DILocation(line: 258, column: 31, scope: !546, atomGroup: 11, atomRank: 2)
!615 = !DILocation(line: 258, column: 31, scope: !546, atomGroup: 11, atomRank: 1)
!616 = !DILocation(line: 0, scope: !544)
!617 = !DILocation(line: 259, column: 203, scope: !544)
!618 = !DILocation(line: 259, column: 230, scope: !544)
!619 = !DILocation(line: 0, scope: !555)
!620 = !DILocation(line: 260, column: 204, scope: !555)
!621 = !DILocation(line: 260, column: 231, scope: !555)
!622 = !DILocation(line: 261, column: 21, scope: !545)
!623 = !DILocation(line: 262, column: 25, scope: !624)
!624 = distinct !DILexicalBlock(scope: !546, file: !383, line: 261, column: 28)
!625 = !DILocation(line: 263, column: 25, scope: !624)
!626 = !DILocation(line: 266, column: 26, scope: !567, atomGroup: 22, atomRank: 2)
!627 = !DILocation(line: 266, column: 26, scope: !567, atomGroup: 22, atomRank: 1)
!628 = !DILocation(line: 267, column: 21, scope: !565)
!629 = !DILocation(line: 267, column: 21, scope: !565, atomGroup: 23, atomRank: 2)
!630 = !DILocation(line: 267, column: 21, scope: !565, atomGroup: 23, atomRank: 1)
!631 = !DILocation(line: 268, column: 31, scope: !563)
!632 = !DILocation(line: 268, column: 31, scope: !563, atomGroup: 24, atomRank: 2)
!633 = !DILocation(line: 268, column: 31, scope: !563, atomGroup: 24, atomRank: 1)
!634 = !DILocation(line: 0, scope: !561)
!635 = !DILocation(line: 269, column: 208, scope: !561)
!636 = !DILocation(line: 269, column: 235, scope: !561)
!637 = !DILocation(line: 0, scope: !573)
!638 = !DILocation(line: 270, column: 208, scope: !573)
!639 = !DILocation(line: 270, column: 235, scope: !573)
!640 = !DILocation(line: 271, column: 21, scope: !562)
!641 = !DILocation(line: 272, column: 25, scope: !642)
!642 = distinct !DILexicalBlock(scope: !563, file: !383, line: 271, column: 28)
!643 = !DILocation(line: 273, column: 25, scope: !642)
!644 = !DILocation(line: 280, column: 19, scope: !583)
!645 = !DILocation(line: 280, column: 19, scope: !583, atomGroup: 36, atomRank: 2)
!646 = !DILocation(line: 280, column: 19, scope: !583, atomGroup: 36, atomRank: 1)
!647 = !DILocation(line: 281, column: 23, scope: !581)
!648 = !DILocation(line: 281, column: 23, scope: !581, atomGroup: 37, atomRank: 2)
!649 = !DILocation(line: 281, column: 23, scope: !581, atomGroup: 37, atomRank: 1)
!650 = !DILocation(line: 0, scope: !579)
!651 = !DILocation(line: 282, column: 200, scope: !579)
!652 = !DILocation(line: 282, column: 227, scope: !579)
!653 = !DILocation(line: 0, scope: !589)
!654 = !DILocation(line: 283, column: 200, scope: !589)
!655 = !DILocation(line: 283, column: 227, scope: !589)
!656 = !DILocation(line: 284, column: 13, scope: !580)
!657 = !DILocation(line: 285, column: 17, scope: !658)
!658 = distinct !DILexicalBlock(scope: !581, file: !383, line: 284, column: 20)
!659 = !DILocation(line: 286, column: 17, scope: !658)
!660 = !DILocation(line: 291, column: 1, scope: !509, atomGroup: 49, atomRank: 1)
!661 = !DISubprogram(name: "BtlChar_GetObj", scope: !383, file: !383, line: 42, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!662 = !DISubroutineType(types: !663)
!663 = !{!664, !412}
!664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 64)
!665 = !DISubprogram(name: "BtlSuper_GetFlagsA", scope: !383, file: !383, line: 121, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!666 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !383, file: !383, line: 136, type: !667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubroutineType(types: !668)
!668 = !{!5, !664, !368, !5, !5}
!669 = !DISubprogram(name: "BtlAnim_PassedFrame", scope: !383, file: !383, line: 72, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!670 = !DISubroutineType(types: !671)
!671 = !{!5, !412, !99}
!672 = !DISubprogram(name: "BtlChar_GetPos", scope: !383, file: !383, line: 43, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!673 = !DISubroutineType(types: !674)
!674 = !{!675, !412}
!675 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !676, size: 64)
!676 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlSuperPose", file: !246, line: 27, baseType: !677)
!677 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlSuperPose", file: !246, line: 21, size: 1280, elements: !678)
!678 = !{!679, !680, !681, !682, !683}
!679 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !677, file: !246, line: 22, baseType: !184, size: 128)
!680 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !677, file: !246, line: 23, baseType: !184, size: 128, offset: 128)
!681 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !677, file: !246, line: 24, baseType: !275, size: 960, offset: 256)
!682 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !677, file: !246, line: 25, baseType: !99, size: 32, offset: 1216)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "velY", scope: !677, file: !246, line: 26, baseType: !99, size: 32, offset: 1248)
!684 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !383, file: !383, line: 56, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = !DISubroutineType(types: !686)
!686 = !{null, !553, !99, !99, !99, !99}
!687 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !383, file: !383, line: 55, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubprogram(name: "ChrCam_AddShake", scope: !383, file: !383, line: 54, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!689 = !DISubroutineType(types: !690)
!690 = !{null, !412, !99, !99}
!691 = !DISubprogram(name: "BtlChar_Vibrate", scope: !383, file: !383, line: 58, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubprogram(name: "BtlAnim_TestAttr", scope: !383, file: !383, line: 71, type: !693, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = !DISubroutineType(types: !694)
!694 = !{!5, !412, !368}
!695 = distinct !DISubprogram(name: "BtlSuper_FitAnimToEvent", scope: !383, file: !383, line: 294, type: !696, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !698, keyInstructions: true)
!696 = !DISubroutineType(types: !697)
!697 = !{null, !412, !99}
!698 = !{!699, !700, !701, !702, !704, !705, !706}
!699 = !DILocalVariable(name: "chr", arg: 1, scope: !695, file: !383, line: 294, type: !412)
!700 = !DILocalVariable(name: "seconds", arg: 2, scope: !695, file: !383, line: 294, type: !99)
!701 = !DILocalVariable(name: "event", scope: !695, file: !383, line: 295, type: !99)
!702 = !DILocalVariable(name: "__r2l31", scope: !703, file: !383, line: 295, type: !664)
!703 = distinct !DILexicalBlock(scope: !695, file: !383, line: 295, column: 18)
!704 = !DILocalVariable(name: "frame", scope: !695, file: !383, line: 296, type: !99)
!705 = !DILocalVariable(name: "step", scope: !695, file: !383, line: 297, type: !99)
!706 = !DILocalVariable(name: "rest", scope: !707, file: !383, line: 310, type: !99)
!707 = distinct !DILexicalBlock(scope: !708, file: !383, line: 309, column: 12)
!708 = distinct !DILexicalBlock(scope: !695, file: !383, line: 307, column: 9)
!709 = !DILocation(line: 0, scope: !695)
!710 = !DILocation(line: 295, column: 43, scope: !703, atomGroup: 2, atomRank: 2)
!711 = !DILocation(line: 0, scope: !703)
!712 = !DILocation(line: 295, column: 65, scope: !703, atomGroup: 1, atomRank: 2)
!713 = !DILocation(line: 295, column: 17, scope: !695, atomGroup: 1, atomRank: 2)
!714 = !DILocation(line: 299, column: 15, scope: !715, atomGroup: 3, atomRank: 2)
!715 = distinct !DILexicalBlock(scope: !695, file: !383, line: 299, column: 9)
!716 = !DILocation(line: 299, column: 15, scope: !715, atomGroup: 3, atomRank: 1)
!717 = !DILocation(line: 300, column: 9, scope: !718)
!718 = distinct !DILexicalBlock(scope: !715, file: !383, line: 299, column: 25)
!719 = !DILocation(line: 301, column: 9, scope: !718, atomGroup: 4, atomRank: 1)
!720 = !DILocation(line: 303, column: 13, scope: !695, atomGroup: 5, atomRank: 2)
!721 = !DILocation(line: 304, column: 15, scope: !722)
!722 = distinct !DILexicalBlock(scope: !695, file: !383, line: 304, column: 9)
!723 = !DILocation(line: 304, column: 31, scope: !722, atomGroup: 6, atomRank: 2)
!724 = !DILocation(line: 304, column: 31, scope: !722, atomGroup: 6, atomRank: 1)
!725 = !DILocation(line: 307, column: 17, scope: !708, atomGroup: 8, atomRank: 2)
!726 = !DILocation(line: 0, scope: !708)
!727 = !DILocation(line: 307, column: 17, scope: !708, atomGroup: 8, atomRank: 1)
!728 = !DILocation(line: 0, scope: !707)
!729 = !DILocation(line: 312, column: 33, scope: !707)
!730 = !DILocation(line: 312, column: 22, scope: !707, atomGroup: 11, atomRank: 2)
!731 = !DILocation(line: 313, column: 18, scope: !732, atomGroup: 12, atomRank: 2)
!732 = distinct !DILexicalBlock(scope: !707, file: !383, line: 313, column: 13)
!733 = !DILocation(line: 313, column: 18, scope: !732, atomGroup: 12, atomRank: 1)
!734 = !DILocation(line: 317, column: 5, scope: !695)
!735 = !DILocation(line: 318, column: 1, scope: !695)
!736 = !DILocation(line: 318, column: 1, scope: !695, atomGroup: 14, atomRank: 1)
!737 = !DISubprogram(name: "BtlAnim_SetDuration", scope: !383, file: !383, line: 69, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!738 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !383, file: !383, line: 70, type: !739, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!739 = !DISubroutineType(types: !740)
!740 = !{!99, !412}
!741 = !DISubprogram(name: "BtlAnim_SetStep", scope: !383, file: !383, line: 68, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = distinct !DISubprogram(name: "BtlSuper_SetObjUnk", scope: !383, file: !383, line: 321, type: !466, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !743, keyInstructions: true)
!743 = !{!744}
!744 = !DILocalVariable(name: "chr", arg: 1, scope: !742, file: !383, line: 321, type: !412)
!745 = !DILocation(line: 0, scope: !742)
!746 = !DILocation(line: 322, column: 5, scope: !742)
!747 = !DILocation(line: 323, column: 1, scope: !742, atomGroup: 1, atomRank: 1)
!748 = !DISubprogram(name: "BtlAct_SetObjUnk", scope: !383, file: !383, line: 66, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = distinct !DISubprogram(name: "BtlSuper_VibrateCharge", scope: !383, file: !383, line: 326, type: !466, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !750, keyInstructions: true)
!750 = !{!751}
!751 = !DILocalVariable(name: "chr", arg: 1, scope: !749, file: !383, line: 326, type: !412)
!752 = !DILocation(line: 0, scope: !749)
!753 = !DILocation(line: 327, column: 5, scope: !749)
!754 = !DILocation(line: 328, column: 1, scope: !749, atomGroup: 1, atomRank: 1)
!755 = !DISubprogram(name: "BtlChar_SetVibration", scope: !383, file: !383, line: 57, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!756 = distinct !DISubprogram(name: "BtlSuper_Recoil", scope: !383, file: !383, line: 332, type: !422, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !757, keyInstructions: true)
!757 = !{!758, !759, !760, !761, !762, !766, !767, !768}
!758 = !DILocalVariable(name: "chr", arg: 1, scope: !756, file: !383, line: 332, type: !412)
!759 = !DILocalVariable(name: "cls", arg: 2, scope: !756, file: !383, line: 332, type: !5)
!760 = !DILocalVariable(name: "loop", arg: 3, scope: !756, file: !383, line: 332, type: !5)
!761 = !DILocalVariable(name: "push", scope: !756, file: !383, line: 333, type: !5)
!762 = !DILocalVariable(name: "__r2l32", scope: !763, file: !383, line: 353, type: !100)
!763 = distinct !DILexicalBlock(scope: !764, file: !383, line: 353, column: 10)
!764 = distinct !DILexicalBlock(scope: !765, file: !383, line: 352, column: 15)
!765 = distinct !DILexicalBlock(scope: !756, file: !383, line: 352, column: 9)
!766 = !DILocalVariable(name: "__r2l33", scope: !763, file: !383, line: 353, type: !100)
!767 = !DILocalVariable(name: "__r2l34", scope: !763, file: !383, line: 353, type: !99)
!768 = !DILocalVariable(name: "__r2l35", scope: !763, file: !383, line: 353, type: !412)
!769 = !DILocation(line: 0, scope: !756)
!770 = !DILocation(line: 335, column: 13, scope: !756, atomGroup: 2, atomRank: 2)
!771 = !DILocation(line: 335, column: 5, scope: !756, atomGroup: 2, atomRank: 1)
!772 = !DILocation(line: 346, column: 21, scope: !773, atomGroup: 5, atomRank: 3)
!773 = distinct !DILexicalBlock(scope: !756, file: !383, line: 335, column: 47)
!774 = !DILocation(line: 352, column: 9, scope: !765, atomGroup: 8, atomRank: 1)
!775 = !DILocation(line: 0, scope: !763)
!776 = !DILocation(line: 353, column: 131, scope: !763)
!777 = !DILocation(line: 353, column: 156, scope: !763)
!778 = !DILocation(line: 353, column: 158, scope: !763)
!779 = !DILocation(line: 353, column: 113, scope: !763, atomGroup: 11, atomRank: 2)
!780 = !DILocation(line: 353, column: 206, scope: !763)
!781 = !DILocation(line: 354, column: 5, scope: !764)
!782 = !DILocation(line: 355, column: 1, scope: !756, atomGroup: 13, atomRank: 1)
!783 = !DISubprogram(name: "BtlSuper_GetHitDirKind", scope: !383, file: !383, line: 127, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!784 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !383, file: !383, line: 59, type: !785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!785 = !DISubroutineType(types: !786)
!786 = !{!99, !99}
!787 = !DISubprogram(name: "BtlAct_PushAngle", scope: !383, file: !383, line: 65, type: !788, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!788 = !DISubroutineType(types: !789)
!789 = !{null, !412, !99, !99, !99}
!790 = distinct !DISubprogram(name: "BtlSuper_MeasureRushStep", scope: !383, file: !383, line: 359, type: !422, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !791, keyInstructions: true)
!791 = !{!792, !793, !794, !795, !796}
!792 = !DILocalVariable(name: "chr", arg: 1, scope: !790, file: !383, line: 359, type: !412)
!793 = !DILocalVariable(name: "cls", arg: 2, scope: !790, file: !383, line: 359, type: !5)
!794 = !DILocalVariable(name: "step", arg: 3, scope: !790, file: !383, line: 359, type: !5)
!795 = !DILocalVariable(name: "count", scope: !790, file: !383, line: 360, type: !5)
!796 = !DILocalVariable(name: "obj", scope: !790, file: !383, line: 361, type: !515)
!797 = !DILocation(line: 0, scope: !790)
!798 = !DILocation(line: 360, column: 17, scope: !790, atomGroup: 1, atomRank: 2)
!799 = !DILocation(line: 363, column: 14, scope: !800, atomGroup: 2, atomRank: 2)
!800 = distinct !DILexicalBlock(scope: !790, file: !383, line: 363, column: 9)
!801 = !DILocation(line: 363, column: 14, scope: !800, atomGroup: 2, atomRank: 1)
!802 = !DILocation(line: 364, column: 15, scope: !803, atomGroup: 3, atomRank: 3)
!803 = distinct !DILexicalBlock(scope: !800, file: !383, line: 363, column: 23)
!804 = !DILocation(line: 364, column: 15, scope: !803, atomGroup: 3, atomRank: 2)
!805 = !DILocation(line: 365, column: 18, scope: !806, atomGroup: 4, atomRank: 2)
!806 = distinct !DILexicalBlock(scope: !803, file: !383, line: 365, column: 13)
!807 = !DILocation(line: 365, column: 18, scope: !806, atomGroup: 4, atomRank: 1)
!808 = !DILocation(line: 366, column: 18, scope: !809)
!809 = distinct !DILexicalBlock(scope: !806, file: !383, line: 365, column: 24)
!810 = !DILocation(line: 366, column: 27, scope: !809, atomGroup: 5, atomRank: 1)
!811 = !DILocation(line: 367, column: 18, scope: !809)
!812 = !DILocation(line: 367, column: 29, scope: !809, atomGroup: 6, atomRank: 1)
!813 = !DILocation(line: 368, column: 18, scope: !809)
!814 = !DILocation(line: 368, column: 29, scope: !809, atomGroup: 7, atomRank: 1)
!815 = !DILocation(line: 369, column: 18, scope: !809)
!816 = !DILocation(line: 369, column: 28, scope: !809, atomGroup: 8, atomRank: 1)
!817 = !DILocation(line: 370, column: 18, scope: !809)
!818 = !DILocation(line: 370, column: 28, scope: !809, atomGroup: 9, atomRank: 1)
!819 = !DILocation(line: 371, column: 18, scope: !809)
!820 = !DILocation(line: 371, column: 29, scope: !809, atomGroup: 10, atomRank: 1)
!821 = !DILocation(line: 372, column: 9, scope: !809)
!822 = !DILocation(line: 373, column: 41, scope: !803)
!823 = !DILocation(line: 373, column: 35, scope: !803)
!824 = !DILocation(line: 373, column: 48, scope: !803)
!825 = !DILocation(line: 373, column: 9, scope: !803)
!826 = !DILocation(line: 374, column: 18, scope: !827)
!827 = distinct !DILexicalBlock(scope: !803, file: !383, line: 374, column: 13)
!828 = !DILocation(line: 374, column: 26, scope: !827, atomGroup: 11, atomRank: 2)
!829 = !DILocation(line: 374, column: 26, scope: !827, atomGroup: 11, atomRank: 1)
!830 = !DILocation(line: 375, column: 30, scope: !831)
!831 = distinct !DILexicalBlock(scope: !827, file: !383, line: 374, column: 32)
!832 = !DILocation(line: 375, column: 18, scope: !831)
!833 = !DILocation(line: 375, column: 27, scope: !831)
!834 = !DILocation(line: 375, column: 27, scope: !831, atomGroup: 12, atomRank: 2)
!835 = !DILocation(line: 375, column: 27, scope: !831, atomGroup: 12, atomRank: 1)
!836 = !DILocation(line: 376, column: 22, scope: !837)
!837 = distinct !DILexicalBlock(scope: !831, file: !383, line: 376, column: 17)
!838 = !DILocation(line: 376, column: 32, scope: !837, atomGroup: 13, atomRank: 2)
!839 = !DILocation(line: 376, column: 32, scope: !837, atomGroup: 13, atomRank: 1)
!840 = !DILocation(line: 377, column: 21, scope: !841)
!841 = distinct !DILexicalBlock(scope: !842, file: !383, line: 377, column: 21)
!842 = distinct !DILexicalBlock(scope: !837, file: !383, line: 376, column: 37)
!843 = !DILocation(line: 377, column: 63, scope: !841, atomGroup: 14, atomRank: 2)
!844 = !DILocation(line: 377, column: 63, scope: !841, atomGroup: 14, atomRank: 1)
!845 = !DILocation(line: 378, column: 40, scope: !846)
!846 = distinct !DILexicalBlock(scope: !841, file: !383, line: 377, column: 68)
!847 = !DILocation(line: 378, column: 26, scope: !846)
!848 = !DILocation(line: 378, column: 37, scope: !846)
!849 = !DILocation(line: 378, column: 37, scope: !846, atomGroup: 15, atomRank: 2)
!850 = !DILocation(line: 378, column: 37, scope: !846, atomGroup: 15, atomRank: 1)
!851 = !DILocation(line: 379, column: 36, scope: !846, atomGroup: 16, atomRank: 1)
!852 = !DILocation(line: 380, column: 17, scope: !846)
!853 = !DILocation(line: 381, column: 44, scope: !854)
!854 = distinct !DILexicalBlock(scope: !841, file: !383, line: 380, column: 24)
!855 = !DILocation(line: 381, column: 39, scope: !854)
!856 = !DILocation(line: 381, column: 63, scope: !854)
!857 = !DILocation(line: 381, column: 72, scope: !854)
!858 = !DILocation(line: 381, column: 58, scope: !854)
!859 = !DILocation(line: 381, column: 79, scope: !854)
!860 = !DILocation(line: 381, column: 55, scope: !854, atomGroup: 17, atomRank: 3)
!861 = !DILocation(line: 381, column: 39, scope: !854, atomGroup: 17, atomRank: 2)
!862 = !DILocation(line: 381, column: 37, scope: !854, atomGroup: 17, atomRank: 1)
!863 = !DILocation(line: 384, column: 22, scope: !864)
!864 = distinct !DILexicalBlock(scope: !831, file: !383, line: 384, column: 17)
!865 = !DILocation(line: 384, column: 32, scope: !864, atomGroup: 18, atomRank: 2)
!866 = !DILocation(line: 384, column: 32, scope: !864, atomGroup: 18, atomRank: 1)
!867 = !DILocation(line: 385, column: 21, scope: !868)
!868 = distinct !DILexicalBlock(scope: !869, file: !383, line: 385, column: 21)
!869 = distinct !DILexicalBlock(scope: !864, file: !383, line: 384, column: 37)
!870 = !DILocation(line: 385, column: 63, scope: !868, atomGroup: 19, atomRank: 2)
!871 = !DILocation(line: 385, column: 63, scope: !868, atomGroup: 19, atomRank: 1)
!872 = !DILocation(line: 386, column: 40, scope: !873)
!873 = distinct !DILexicalBlock(scope: !868, file: !383, line: 385, column: 68)
!874 = !DILocation(line: 386, column: 26, scope: !873)
!875 = !DILocation(line: 386, column: 37, scope: !873)
!876 = !DILocation(line: 386, column: 37, scope: !873, atomGroup: 20, atomRank: 2)
!877 = !DILocation(line: 386, column: 37, scope: !873, atomGroup: 20, atomRank: 1)
!878 = !DILocation(line: 387, column: 36, scope: !873, atomGroup: 21, atomRank: 1)
!879 = !DILocation(line: 388, column: 17, scope: !873)
!880 = !DILocation(line: 389, column: 44, scope: !881)
!881 = distinct !DILexicalBlock(scope: !868, file: !383, line: 388, column: 24)
!882 = !DILocation(line: 389, column: 39, scope: !881)
!883 = !DILocation(line: 389, column: 63, scope: !881)
!884 = !DILocation(line: 389, column: 72, scope: !881)
!885 = !DILocation(line: 389, column: 58, scope: !881)
!886 = !DILocation(line: 389, column: 79, scope: !881)
!887 = !DILocation(line: 389, column: 55, scope: !881, atomGroup: 22, atomRank: 3)
!888 = !DILocation(line: 389, column: 39, scope: !881, atomGroup: 22, atomRank: 2)
!889 = !DILocation(line: 389, column: 37, scope: !881, atomGroup: 22, atomRank: 1)
!890 = !DILocation(line: 392, column: 37, scope: !831)
!891 = !DILocation(line: 392, column: 46, scope: !831)
!892 = !DILocation(line: 392, column: 32, scope: !831)
!893 = !DILocation(line: 392, column: 18, scope: !831)
!894 = !DILocation(line: 392, column: 29, scope: !831)
!895 = !DILocation(line: 392, column: 29, scope: !831, atomGroup: 23, atomRank: 2)
!896 = !DILocation(line: 392, column: 29, scope: !831, atomGroup: 23, atomRank: 1)
!897 = !DILocation(line: 393, column: 30, scope: !898)
!898 = distinct !DILexicalBlock(scope: !831, file: !383, line: 393, column: 17)
!899 = !DILocation(line: 393, column: 22, scope: !898, atomGroup: 24, atomRank: 2)
!900 = !DILocation(line: 393, column: 22, scope: !898, atomGroup: 24, atomRank: 1)
!901 = !DILocation(line: 394, column: 35, scope: !902)
!902 = distinct !DILexicalBlock(scope: !898, file: !383, line: 393, column: 35)
!903 = !DILocation(line: 394, column: 51, scope: !902, atomGroup: 25, atomRank: 3)
!904 = !DILocation(line: 394, column: 35, scope: !902, atomGroup: 25, atomRank: 2)
!905 = !DILocation(line: 394, column: 33, scope: !902, atomGroup: 25, atomRank: 1)
!906 = !DILocation(line: 395, column: 13, scope: !902)
!907 = !DILocation(line: 398, column: 1, scope: !790, atomGroup: 26, atomRank: 1)
!908 = !DISubprogram(name: "BtlSuper_GetStepCount", scope: !383, file: !383, line: 128, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!909 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !383, file: !383, line: 67, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!910 = distinct !DISubprogram(name: "BtlSuper_Begin", scope: !383, file: !383, line: 402, type: !422, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !911, keyInstructions: true)
!911 = !{!912, !913, !914, !915}
!912 = !DILocalVariable(name: "chr", arg: 1, scope: !910, file: !383, line: 402, type: !412)
!913 = !DILocalVariable(name: "cls", arg: 2, scope: !910, file: !383, line: 402, type: !5)
!914 = !DILocalVariable(name: "force", arg: 3, scope: !910, file: !383, line: 402, type: !5)
!915 = !DILocalVariable(name: "__r2l36", scope: !916, file: !383, line: 418, type: !664)
!916 = distinct !DILexicalBlock(scope: !917, file: !383, line: 418, column: 10)
!917 = distinct !DILexicalBlock(scope: !918, file: !383, line: 417, column: 81)
!918 = distinct !DILexicalBlock(scope: !910, file: !383, line: 417, column: 9)
!919 = !DILocation(line: 0, scope: !910)
!920 = !DILocation(line: 403, column: 15, scope: !921, atomGroup: 1, atomRank: 2)
!921 = distinct !DILexicalBlock(scope: !910, file: !383, line: 403, column: 9)
!922 = !DILocation(line: 403, column: 20, scope: !921, atomGroup: 1, atomRank: 1)
!923 = !DILocation(line: 406, column: 5, scope: !910)
!924 = !DILocation(line: 406, column: 26, scope: !910)
!925 = !DILocation(line: 406, column: 32, scope: !910, atomGroup: 4, atomRank: 1)
!926 = !DILocation(line: 407, column: 5, scope: !910)
!927 = !DILocation(line: 407, column: 26, scope: !910)
!928 = !DILocation(line: 407, column: 31, scope: !910, atomGroup: 5, atomRank: 1)
!929 = !DILocation(line: 408, column: 5, scope: !910)
!930 = !DILocation(line: 409, column: 5, scope: !910)
!931 = !DILocation(line: 410, column: 5, scope: !910)
!932 = !DILocation(line: 411, column: 10, scope: !910)
!933 = !DILocation(line: 411, column: 17, scope: !910, atomGroup: 6, atomRank: 1)
!934 = !DILocation(line: 412, column: 10, scope: !910)
!935 = !DILocation(line: 412, column: 21, scope: !910, atomGroup: 7, atomRank: 1)
!936 = !DILocation(line: 413, column: 5, scope: !910)
!937 = !DILocation(line: 413, column: 36, scope: !910)
!938 = !DILocation(line: 413, column: 45, scope: !910)
!939 = !DILocation(line: 413, column: 45, scope: !910, atomGroup: 8, atomRank: 2)
!940 = !DILocation(line: 413, column: 45, scope: !910, atomGroup: 8, atomRank: 1)
!941 = !DILocation(line: 414, column: 10, scope: !942)
!942 = distinct !DILexicalBlock(scope: !910, file: !383, line: 414, column: 9)
!943 = !DILocation(line: 414, column: 10, scope: !942, atomGroup: 9, atomRank: 2)
!944 = !DILocation(line: 414, column: 9, scope: !942, atomGroup: 9, atomRank: 1)
!945 = !DILocation(line: 415, column: 9, scope: !946)
!946 = distinct !DILexicalBlock(scope: !942, file: !383, line: 414, column: 38)
!947 = !DILocation(line: 416, column: 5, scope: !946)
!948 = !DILocation(line: 417, column: 10, scope: !918)
!949 = !DILocation(line: 417, column: 38, scope: !918)
!950 = !DILocation(line: 417, column: 38, scope: !918, atomGroup: 10, atomRank: 2)
!951 = !DILocation(line: 417, column: 48, scope: !918, atomGroup: 10, atomRank: 1)
!952 = !DILocation(line: 417, column: 52, scope: !918)
!953 = !DILocation(line: 417, column: 52, scope: !918, atomGroup: 11, atomRank: 2)
!954 = !DILocation(line: 417, column: 48, scope: !918, atomGroup: 11, atomRank: 1)
!955 = !DILocation(line: 418, column: 35, scope: !916, atomGroup: 12, atomRank: 2)
!956 = !DILocation(line: 0, scope: !916)
!957 = !DILocation(line: 418, column: 57, scope: !916)
!958 = !DILocation(line: 419, column: 5, scope: !917)
!959 = !DILocation(line: 420, column: 1, scope: !910, atomGroup: 13, atomRank: 1)
!960 = !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !383, file: !383, line: 48, type: !961, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!961 = !DISubroutineType(types: !962)
!962 = !{null, !412, !217, !217}
!963 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !383, file: !383, line: 73, type: !964, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!964 = !DISubroutineType(types: !965)
!965 = !{!966, !412}
!966 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !967, size: 64)
!967 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlSuperGauge", file: !246, line: 51, baseType: !968)
!968 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlSuperGauge", file: !246, line: 44, size: 768, elements: !969)
!969 = !{!970, !971, !975, !976, !977, !978}
!970 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !968, file: !246, line: 45, baseType: !5, size: 32)
!971 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !968, file: !246, line: 46, baseType: !972, size: 224, offset: 32)
!972 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 224, elements: !973)
!973 = !{!974}
!974 = !DISubrange(count: 28)
!975 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !968, file: !246, line: 47, baseType: !5, size: 32, offset: 256)
!976 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !968, file: !246, line: 48, baseType: !303, size: 160, offset: 288)
!977 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !968, file: !246, line: 49, baseType: !243, size: 160, offset: 448)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "fired", scope: !968, file: !246, line: 50, baseType: !243, size: 160, offset: 608)
!979 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !383, file: !383, line: 122, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!980 = !DISubprogram(name: "BtlObj_SetColorMode", scope: !383, file: !383, line: 137, type: !981, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!981 = !DISubroutineType(types: !982)
!982 = !{null, !664, !5, !5}
!983 = distinct !DISubprogram(name: "BtlSuper_PlayStartSound", scope: !383, file: !383, line: 423, type: !422, scopeLine: 423, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !984, keyInstructions: true)
!984 = !{!985, !986, !987}
!985 = !DILocalVariable(name: "chr", arg: 1, scope: !983, file: !383, line: 423, type: !412)
!986 = !DILocalVariable(name: "cls", arg: 2, scope: !983, file: !383, line: 423, type: !5)
!987 = !DILocalVariable(name: "force", arg: 3, scope: !983, file: !383, line: 423, type: !5)
!988 = !DILocation(line: 0, scope: !983)
!989 = !DILocation(line: 424, column: 15, scope: !990, atomGroup: 1, atomRank: 2)
!990 = distinct !DILexicalBlock(scope: !983, file: !383, line: 424, column: 9)
!991 = !DILocation(line: 424, column: 20, scope: !990, atomGroup: 1, atomRank: 1)
!992 = !DILocation(line: 427, column: 5, scope: !983)
!993 = !DILocation(line: 428, column: 1, scope: !983)
!994 = !DILocation(line: 428, column: 1, scope: !983, atomGroup: 4, atomRank: 1)
!995 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !383, file: !383, line: 51, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = distinct !DISubprogram(name: "BtlSuper_Leave", scope: !383, file: !383, line: 432, type: !410, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !997, keyInstructions: true)
!997 = !{!998, !999, !1000}
!998 = !DILocalVariable(name: "chr", arg: 1, scope: !996, file: !383, line: 432, type: !412)
!999 = !DILocalVariable(name: "cls", arg: 2, scope: !996, file: !383, line: 432, type: !5)
!1000 = !DILocalVariable(name: "obj", scope: !996, file: !383, line: 433, type: !515)
!1001 = !DILocation(line: 0, scope: !996)
!1002 = !DILocation(line: 435, column: 30, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !996, file: !383, line: 435, column: 9)
!1004 = !DILocation(line: 435, column: 9, scope: !1003)
!1005 = !DILocation(line: 435, column: 9, scope: !1003, atomGroup: 1, atomRank: 2)
!1006 = !DILocation(line: 435, column: 9, scope: !1003, atomGroup: 1, atomRank: 1)
!1007 = !DILocation(line: 438, column: 21, scope: !996, atomGroup: 3, atomRank: 2)
!1008 = !DILocation(line: 438, column: 10, scope: !996)
!1009 = !DILocation(line: 438, column: 19, scope: !996, atomGroup: 3, atomRank: 1)
!1010 = !DILocation(line: 439, column: 5, scope: !996)
!1011 = !DILocation(line: 440, column: 5, scope: !996)
!1012 = !DILocation(line: 441, column: 10, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !996, file: !383, line: 441, column: 9)
!1014 = !DILocation(line: 441, column: 38, scope: !1013)
!1015 = !DILocation(line: 441, column: 38, scope: !1013, atomGroup: 4, atomRank: 2)
!1016 = !DILocation(line: 441, column: 48, scope: !1013, atomGroup: 4, atomRank: 1)
!1017 = !DILocation(line: 441, column: 52, scope: !1013)
!1018 = !DILocation(line: 441, column: 52, scope: !1013, atomGroup: 5, atomRank: 2)
!1019 = !DILocation(line: 441, column: 48, scope: !1013, atomGroup: 5, atomRank: 1)
!1020 = !DILocation(line: 442, column: 15, scope: !1021, atomGroup: 6, atomRank: 3)
!1021 = distinct !DILexicalBlock(scope: !1013, file: !383, line: 441, column: 81)
!1022 = !DILocation(line: 442, column: 15, scope: !1021, atomGroup: 6, atomRank: 2)
!1023 = !DILocation(line: 443, column: 18, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1021, file: !383, line: 443, column: 13)
!1025 = !DILocation(line: 443, column: 24, scope: !1024)
!1026 = !DILocation(line: 443, column: 24, scope: !1024, atomGroup: 7, atomRank: 2)
!1027 = !DILocation(line: 443, column: 24, scope: !1024, atomGroup: 7, atomRank: 1)
!1028 = !DILocation(line: 444, column: 13, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1024, file: !383, line: 443, column: 35)
!1030 = !DILocation(line: 445, column: 9, scope: !1029)
!1031 = !DILocation(line: 447, column: 13, scope: !996, atomGroup: 8, atomRank: 2)
!1032 = !DILocation(line: 447, column: 5, scope: !996, atomGroup: 8, atomRank: 1)
!1033 = !DILocation(line: 453, column: 9, scope: !1034, atomGroup: 12, atomRank: 1)
!1034 = distinct !DILexicalBlock(scope: !996, file: !383, line: 447, column: 39)
!1035 = !DILocation(line: 0, scope: !1034)
!1036 = !DILocation(line: 455, column: 1, scope: !996, atomGroup: 13, atomRank: 1)
!1037 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !383, file: !383, line: 64, type: !1038, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1038 = !DISubroutineType(types: !1039)
!1039 = !{!5, !5}
!1040 = !DISubprogram(name: "BtlAct_GetRequested", scope: !383, file: !383, line: 63, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1041 = !DISubroutineType(types: !1042)
!1042 = !{!5, !412}
!1043 = !DISubprogram(name: "BtlSuper_GetCooldownFrames", scope: !383, file: !383, line: 130, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1044 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !383, file: !383, line: 47, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1045 = !DISubprogram(name: "BtlSuper_GetId", scope: !383, file: !383, line: 123, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1046 = distinct !DISubprogram(name: "BtlSuper_SetupRushDamage", scope: !383, file: !383, line: 476, type: !422, scopeLine: 476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1047, keyInstructions: true)
!1047 = !{!1048, !1049, !1050, !1051, !1052, !1053, !1054, !1055, !1056, !1057, !1058, !1059, !1060, !1064, !1065, !1069, !1071, !1072, !1073, !1076, !1077, !1080, !1081, !1082}
!1048 = !DILocalVariable(name: "chr", arg: 1, scope: !1046, file: !383, line: 476, type: !412)
!1049 = !DILocalVariable(name: "cls", arg: 2, scope: !1046, file: !383, line: 476, type: !5)
!1050 = !DILocalVariable(name: "fromAnim", arg: 3, scope: !1046, file: !383, line: 476, type: !5)
!1051 = !DILocalVariable(name: "v", scope: !1046, file: !383, line: 477, type: !184)
!1052 = !DILocalVariable(name: "rot", scope: !1046, file: !383, line: 478, type: !184)
!1053 = !DILocalVariable(name: "damage", scope: !1046, file: !383, line: 479, type: !5)
!1054 = !DILocalVariable(name: "drain", scope: !1046, file: !383, line: 480, type: !5)
!1055 = !DILocalVariable(name: "from", scope: !1046, file: !383, line: 481, type: !5)
!1056 = !DILocalVariable(name: "to", scope: !1046, file: !383, line: 482, type: !5)
!1057 = !DILocalVariable(name: "tmp", scope: !1046, file: !383, line: 483, type: !5)
!1058 = !DILocalVariable(name: "immune", scope: !1046, file: !383, line: 484, type: !5)
!1059 = !DILocalVariable(name: "player", scope: !1046, file: !383, line: 486, type: !7)
!1060 = !DILocalVariable(name: "__r2l37", scope: !1061, file: !383, line: 504, type: !5)
!1061 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 504, column: 17)
!1062 = distinct !DILexicalBlock(scope: !1063, file: !383, line: 503, column: 53)
!1063 = distinct !DILexicalBlock(scope: !1046, file: !383, line: 503, column: 9)
!1064 = !DILocalVariable(name: "__r2l38", scope: !1061, file: !383, line: 504, type: !412)
!1065 = !DILocalVariable(name: "__r2l39", scope: !1066, file: !383, line: 506, type: !664)
!1066 = distinct !DILexicalBlock(scope: !1067, file: !383, line: 506, column: 29)
!1067 = distinct !DILexicalBlock(scope: !1068, file: !383, line: 505, column: 23)
!1068 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 505, column: 13)
!1069 = !DILocalVariable(name: "__r2l40", scope: !1070, file: !383, line: 512, type: !7)
!1070 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 512, column: 25)
!1071 = !DILocalVariable(name: "__r2l41", scope: !1070, file: !383, line: 512, type: !5)
!1072 = !DILocalVariable(name: "__r2l42", scope: !1070, file: !383, line: 512, type: !5)
!1073 = !DILocalVariable(name: "costume", scope: !1074, file: !383, line: 529, type: !7)
!1074 = distinct !DILexicalBlock(scope: !1075, file: !383, line: 526, column: 71)
!1075 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 526, column: 12)
!1076 = !DILocalVariable(name: "total", scope: !1074, file: !383, line: 530, type: !7)
!1077 = !DILocalVariable(name: "__r2l43", scope: !1078, file: !383, line: 531, type: !7)
!1078 = distinct !DILexicalBlock(scope: !1079, file: !383, line: 531, column: 51)
!1079 = distinct !DILexicalBlock(scope: !1074, file: !383, line: 531, column: 16)
!1080 = !DILocalVariable(name: "__r2l44", scope: !1078, file: !383, line: 531, type: !5)
!1081 = !DILocalVariable(name: "__r2l45", scope: !1078, file: !383, line: 531, type: !5)
!1082 = !DILocalVariable(name: "swap", scope: !1083, file: !383, line: 543, type: !5)
!1083 = distinct !DILexicalBlock(scope: !1084, file: !383, line: 542, column: 32)
!1084 = distinct !DILexicalBlock(scope: !1085, file: !383, line: 542, column: 21)
!1085 = distinct !DILexicalBlock(scope: !1086, file: !383, line: 537, column: 28)
!1086 = distinct !DILexicalBlock(scope: !1087, file: !383, line: 537, column: 17)
!1087 = distinct !DILexicalBlock(scope: !1088, file: !383, line: 535, column: 22)
!1088 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 535, column: 13)
!1089 = distinct !DIAssignID()
!1090 = !DILocation(line: 0, scope: !1046)
!1091 = distinct !DIAssignID()
!1092 = !DILocation(line: 477, column: 5, scope: !1046)
!1093 = !DILocation(line: 478, column: 5, scope: !1046)
!1094 = !DILocation(line: 486, column: 21, scope: !1046, atomGroup: 1, atomRank: 2)
!1095 = !DILocation(line: 487, column: 17, scope: !1096, atomGroup: 2, atomRank: 1)
!1096 = distinct !DILexicalBlock(scope: !1046, file: !383, line: 487, column: 8)
!1097 = !DILocation(line: 487, column: 29, scope: !1096)
!1098 = !DILocation(line: 487, column: 53, scope: !1096, atomGroup: 4, atomRank: 1)
!1099 = !DILocation(line: 489, column: 5, scope: !1046)
!1100 = !DILocation(line: 490, column: 10, scope: !1046)
!1101 = !DILocation(line: 490, column: 18, scope: !1046, atomGroup: 5, atomRank: 1)
!1102 = !DILocation(line: 491, column: 10, scope: !1046)
!1103 = !DILocation(line: 491, column: 18, scope: !1046, atomGroup: 6, atomRank: 1)
!1104 = !DILocation(line: 492, column: 10, scope: !1046)
!1105 = !DILocation(line: 492, column: 19, scope: !1046, atomGroup: 7, atomRank: 1)
!1106 = !DILocation(line: 493, column: 10, scope: !1046)
!1107 = !DILocation(line: 493, column: 20, scope: !1046, atomGroup: 8, atomRank: 1)
!1108 = !DILocation(line: 494, column: 10, scope: !1046)
!1109 = !DILocation(line: 494, column: 19, scope: !1046, atomGroup: 9, atomRank: 1)
!1110 = !DILocation(line: 495, column: 10, scope: !1046)
!1111 = !DILocation(line: 495, column: 19, scope: !1046, atomGroup: 10, atomRank: 1)
!1112 = !DILocation(line: 496, column: 10, scope: !1046)
!1113 = !DILocation(line: 496, column: 22, scope: !1046, atomGroup: 11, atomRank: 1)
!1114 = !DILocation(line: 497, column: 10, scope: !1046)
!1115 = !DILocation(line: 497, column: 26, scope: !1046, atomGroup: 12, atomRank: 1)
!1116 = !DILocation(line: 498, column: 10, scope: !1046)
!1117 = !DILocation(line: 498, column: 19, scope: !1046, atomGroup: 13, atomRank: 1)
!1118 = !DILocation(line: 499, column: 10, scope: !1046)
!1119 = !DILocation(line: 499, column: 18, scope: !1046, atomGroup: 14, atomRank: 1)
!1120 = !DILocation(line: 500, column: 10, scope: !1046)
!1121 = !DILocation(line: 500, column: 22, scope: !1046, atomGroup: 15, atomRank: 1)
!1122 = !DILocation(line: 501, column: 10, scope: !1046)
!1123 = !DILocation(line: 501, column: 20, scope: !1046, atomGroup: 16, atomRank: 1)
!1124 = !DILocation(line: 502, column: 10, scope: !1046)
!1125 = !DILocation(line: 502, column: 18, scope: !1046, atomGroup: 17, atomRank: 1)
!1126 = !DILocation(line: 503, column: 11, scope: !1063)
!1127 = !DILocation(line: 503, column: 39, scope: !1063)
!1128 = !DILocation(line: 503, column: 39, scope: !1063, atomGroup: 18, atomRank: 2)
!1129 = !DILocation(line: 503, column: 9, scope: !1063, atomGroup: 18, atomRank: 1)
!1130 = !DILocation(line: 504, column: 42, scope: !1061, atomGroup: 20, atomRank: 2)
!1131 = !DILocation(line: 0, scope: !1061)
!1132 = !DILocalVariable(name: "chr", arg: 1, scope: !1133, file: !383, line: 461, type: !412)
!1133 = distinct !DISubprogram(name: "rush_damage_total", scope: !383, file: !383, line: 461, type: !486, scopeLine: 461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1134, keyInstructions: true)
!1134 = !{!1132, !1135}
!1135 = !DILocalVariable(name: "damage", arg: 2, scope: !1133, file: !383, line: 461, type: !5)
!1136 = !DILocation(line: 0, scope: !1133, inlinedAt: !1137)
!1137 = distinct !DILocation(line: 504, column: 105, scope: !1061)
!1138 = !DILocalVariable(name: "value", arg: 1, scope: !1139, file: !1140, line: 10, type: !7)
!1139 = distinct !DISubprogram(name: "MD_Round10", scope: !1140, file: !1140, line: 10, type: !1141, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1143, keyInstructions: true)
!1140 = !DIFile(filename: "port/include/mod_damage_safe.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!1141 = !DISubroutineType(types: !1142)
!1142 = !{!7, !7}
!1143 = !{!1138, !1144}
!1144 = !DILocalVariable(name: "rem", scope: !1139, file: !1140, line: 10, type: !7)
!1145 = !DILocation(line: 0, scope: !1139, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 462, column: 12, scope: !1133, inlinedAt: !1137)
!1147 = !DILocation(line: 10, column: 50, scope: !1148, inlinedAt: !1146, atomGroup: 1, atomRank: 2)
!1148 = distinct !DILexicalBlock(scope: !1139, file: !1140, line: 10, column: 45)
!1149 = !DILocation(line: 10, column: 50, scope: !1148, inlinedAt: !1146, atomGroup: 1, atomRank: 1)
!1150 = !DILocation(line: 10, column: 76, scope: !1139, inlinedAt: !1146, atomGroup: 3, atomRank: 2)
!1151 = !DILocation(line: 10, column: 87, scope: !1139, inlinedAt: !1146, atomGroup: 5, atomRank: 2)
!1152 = !DILocation(line: 10, column: 87, scope: !1139, inlinedAt: !1146, atomGroup: 5, atomRank: 1)
!1153 = !DILocation(line: 10, column: 103, scope: !1139, inlinedAt: !1146)
!1154 = !DILocalVariable(name: "a", arg: 1, scope: !1155, file: !1140, line: 6, type: !7)
!1155 = distinct !DISubprogram(name: "MD_Add", scope: !1140, file: !1140, line: 6, type: !1156, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1158, keyInstructions: true)
!1156 = !DISubroutineType(types: !1157)
!1157 = !{!7, !7, !7}
!1158 = !{!1154, !1159}
!1159 = !DILocalVariable(name: "b", arg: 2, scope: !1155, file: !1140, line: 6, type: !7)
!1160 = !DILocation(line: 0, scope: !1155, inlinedAt: !1161)
!1161 = distinct !DILocation(line: 10, column: 91, scope: !1139, inlinedAt: !1146)
!1162 = !DILocalVariable(name: "v", arg: 1, scope: !1163, file: !1140, line: 5, type: !370)
!1163 = distinct !DISubprogram(name: "MD_Clamp", scope: !1140, file: !1140, line: 5, type: !1164, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1166, keyInstructions: true)
!1164 = !DISubroutineType(types: !1165)
!1165 = !{!7, !370}
!1166 = !{!1162}
!1167 = !DILocation(line: 0, scope: !1163, inlinedAt: !1168)
!1168 = distinct !DILocation(line: 6, column: 39, scope: !1155, inlinedAt: !1161)
!1169 = !DILocation(line: 5, column: 41, scope: !1163, inlinedAt: !1168, atomGroup: 2, atomRank: 1)
!1170 = !DILocation(line: 10, column: 87, scope: !1139, inlinedAt: !1146)
!1171 = !DILocation(line: 10, scope: !1139, inlinedAt: !1146, atomGroup: 2, atomRank: 1)
!1172 = !DILocation(line: 463, column: 8, scope: !1173, inlinedAt: !1137)
!1173 = distinct !DILexicalBlock(scope: !1133, file: !383, line: 463, column: 8)
!1174 = !DILocation(line: 463, column: 8, scope: !1173, inlinedAt: !1137, atomGroup: 2, atomRank: 2)
!1175 = !DILocation(line: 463, column: 8, scope: !1173, inlinedAt: !1137, atomGroup: 2, atomRank: 1)
!1176 = !DILocation(line: 463, column: 62, scope: !1173, inlinedAt: !1137)
!1177 = !DILocation(line: 0, scope: !1155, inlinedAt: !1178)
!1178 = distinct !DILocation(line: 463, column: 42, scope: !1173, inlinedAt: !1137)
!1179 = !DILocation(line: 0, scope: !1163, inlinedAt: !1180)
!1180 = distinct !DILocation(line: 6, column: 39, scope: !1155, inlinedAt: !1178)
!1181 = !DILocation(line: 5, column: 41, scope: !1163, inlinedAt: !1180, atomGroup: 2, atomRank: 1)
!1182 = !DILocation(line: 463, column: 35, scope: !1173, inlinedAt: !1137)
!1183 = !DILocation(line: 464, column: 13, scope: !1184, inlinedAt: !1137)
!1184 = distinct !DILexicalBlock(scope: !1133, file: !383, line: 464, column: 8)
!1185 = !DILocation(line: 464, column: 8, scope: !1184, inlinedAt: !1137, atomGroup: 4, atomRank: 2)
!1186 = !DILocation(line: 464, column: 8, scope: !1184, inlinedAt: !1137, atomGroup: 4, atomRank: 1)
!1187 = !DILocation(line: 505, column: 13, scope: !1068, atomGroup: 22, atomRank: 2)
!1188 = !DILocation(line: 505, column: 13, scope: !1068, atomGroup: 22, atomRank: 1)
!1189 = !DILocation(line: 506, column: 54, scope: !1066, atomGroup: 24, atomRank: 2)
!1190 = !DILocation(line: 0, scope: !1066)
!1191 = !DILocation(line: 506, column: 76, scope: !1066, atomGroup: 23, atomRank: 2)
!1192 = !DILocation(line: 507, column: 9, scope: !1067)
!1193 = !DILocation(line: 508, column: 33, scope: !1194)
!1194 = distinct !DILexicalBlock(scope: !1068, file: !383, line: 507, column: 16)
!1195 = !DILocation(line: 508, column: 33, scope: !1194, atomGroup: 25, atomRank: 2)
!1196 = !DILocation(line: 0, scope: !1068)
!1197 = !DILocation(line: 510, column: 22, scope: !1062, atomGroup: 26, atomRank: 1)
!1198 = !DILocation(line: 511, column: 23, scope: !1062, atomGroup: 27, atomRank: 1)
!1199 = !DILocation(line: 512, column: 50, scope: !1070, atomGroup: 29, atomRank: 2)
!1200 = !DILocation(line: 0, scope: !1070)
!1201 = !DILocation(line: 512, column: 114, scope: !1070, atomGroup: 30, atomRank: 2)
!1202 = !DILocalVariable(name: "damage", arg: 1, scope: !1203, file: !383, line: 468, type: !5)
!1203 = distinct !DISubprogram(name: "rush_damage_share", scope: !383, file: !383, line: 468, type: !1204, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1206, keyInstructions: true)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{!5, !5, !5, !5}
!1206 = !{!1202, !1207, !1208, !1209, !1210}
!1207 = !DILocalVariable(name: "hits", arg: 2, scope: !1203, file: !383, line: 468, type: !5)
!1208 = !DILocalVariable(name: "cap", arg: 3, scope: !1203, file: !383, line: 468, type: !5)
!1209 = !DILocalVariable(name: "share", scope: !1203, file: !383, line: 469, type: !5)
!1210 = !DILocalVariable(name: "rem", scope: !1203, file: !383, line: 470, type: !5)
!1211 = !DILocation(line: 0, scope: !1203, inlinedAt: !1212)
!1212 = distinct !DILocation(line: 512, column: 156, scope: !1070)
!1213 = !DILocation(line: 469, column: 39, scope: !1203, inlinedAt: !1212)
!1214 = !DILocation(line: 469, column: 33, scope: !1203, inlinedAt: !1212)
!1215 = !DILocation(line: 469, column: 15, scope: !1203, inlinedAt: !1212, atomGroup: 1, atomRank: 2)
!1216 = !DILocation(line: 470, column: 18, scope: !1203, inlinedAt: !1212, atomGroup: 2, atomRank: 2)
!1217 = !DILocation(line: 471, column: 12, scope: !1203, inlinedAt: !1212, atomGroup: 4, atomRank: 2)
!1218 = !DILocation(line: 471, column: 12, scope: !1203, inlinedAt: !1212, atomGroup: 4, atomRank: 1)
!1219 = !DILocation(line: 512, column: 23, scope: !1062, atomGroup: 28, atomRank: 1)
!1220 = !DILocation(line: 513, column: 23, scope: !1062, atomGroup: 32, atomRank: 1)
!1221 = !DILocation(line: 514, column: 9, scope: !1062, atomGroup: 33, atomRank: 1)
!1222 = !DILocation(line: 516, column: 27, scope: !1223, atomGroup: 34, atomRank: 1)
!1223 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 514, column: 22)
!1224 = !DILocation(line: 517, column: 13, scope: !1223, atomGroup: 35, atomRank: 1)
!1225 = !DILocation(line: 519, column: 27, scope: !1223, atomGroup: 36, atomRank: 1)
!1226 = !DILocation(line: 520, column: 13, scope: !1223, atomGroup: 37, atomRank: 1)
!1227 = !DILocation(line: 522, column: 27, scope: !1223, atomGroup: 38, atomRank: 1)
!1228 = !DILocation(line: 526, column: 21, scope: !1075, atomGroup: 40, atomRank: 1)
!1229 = !DILocation(line: 526, column: 42, scope: !1075)
!1230 = !DILocation(line: 526, column: 65, scope: !1075, atomGroup: 43, atomRank: 2)
!1231 = !DILocation(line: 526, column: 40, scope: !1075, atomGroup: 43, atomRank: 1)
!1232 = !DILocation(line: 529, column: 25, scope: !1074, atomGroup: 44, atomRank: 2)
!1233 = !DILocation(line: 0, scope: !1074)
!1234 = !DILocation(line: 530, column: 23, scope: !1074, atomGroup: 45, atomRank: 2)
!1235 = !DILocation(line: 531, column: 21, scope: !1079, atomGroup: 46, atomRank: 2)
!1236 = !DILocation(line: 531, column: 21, scope: !1079, atomGroup: 46, atomRank: 1)
!1237 = !DILocation(line: 531, column: 76, scope: !1078, atomGroup: 48, atomRank: 2)
!1238 = !DILocation(line: 0, scope: !1078)
!1239 = !DILocation(line: 531, column: 136, scope: !1078, atomGroup: 49, atomRank: 2)
!1240 = !DILocation(line: 0, scope: !1133, inlinedAt: !1241)
!1241 = distinct !DILocation(line: 531, column: 169, scope: !1078)
!1242 = !DILocation(line: 0, scope: !1139, inlinedAt: !1243)
!1243 = distinct !DILocation(line: 462, column: 12, scope: !1133, inlinedAt: !1241)
!1244 = !DILocation(line: 10, column: 50, scope: !1148, inlinedAt: !1243, atomGroup: 1, atomRank: 2)
!1245 = !DILocation(line: 10, column: 50, scope: !1148, inlinedAt: !1243, atomGroup: 1, atomRank: 1)
!1246 = !DILocation(line: 10, column: 76, scope: !1139, inlinedAt: !1243, atomGroup: 3, atomRank: 2)
!1247 = !DILocation(line: 10, column: 87, scope: !1139, inlinedAt: !1243, atomGroup: 5, atomRank: 2)
!1248 = !DILocation(line: 10, column: 87, scope: !1139, inlinedAt: !1243, atomGroup: 5, atomRank: 1)
!1249 = !DILocation(line: 10, column: 103, scope: !1139, inlinedAt: !1243)
!1250 = !DILocation(line: 0, scope: !1155, inlinedAt: !1251)
!1251 = distinct !DILocation(line: 10, column: 91, scope: !1139, inlinedAt: !1243)
!1252 = !DILocation(line: 0, scope: !1163, inlinedAt: !1253)
!1253 = distinct !DILocation(line: 6, column: 39, scope: !1155, inlinedAt: !1251)
!1254 = !DILocation(line: 5, column: 41, scope: !1163, inlinedAt: !1253, atomGroup: 2, atomRank: 1)
!1255 = !DILocation(line: 10, column: 87, scope: !1139, inlinedAt: !1243)
!1256 = !DILocation(line: 10, scope: !1139, inlinedAt: !1243, atomGroup: 2, atomRank: 1)
!1257 = !DILocation(line: 463, column: 8, scope: !1173, inlinedAt: !1241)
!1258 = !DILocation(line: 463, column: 8, scope: !1173, inlinedAt: !1241, atomGroup: 2, atomRank: 2)
!1259 = !DILocation(line: 463, column: 8, scope: !1173, inlinedAt: !1241, atomGroup: 2, atomRank: 1)
!1260 = !DILocation(line: 463, column: 62, scope: !1173, inlinedAt: !1241)
!1261 = !DILocation(line: 0, scope: !1155, inlinedAt: !1262)
!1262 = distinct !DILocation(line: 463, column: 42, scope: !1173, inlinedAt: !1241)
!1263 = !DILocation(line: 0, scope: !1163, inlinedAt: !1264)
!1264 = distinct !DILocation(line: 6, column: 39, scope: !1155, inlinedAt: !1262)
!1265 = !DILocation(line: 5, column: 41, scope: !1163, inlinedAt: !1264, atomGroup: 2, atomRank: 1)
!1266 = !DILocation(line: 463, column: 35, scope: !1173, inlinedAt: !1241)
!1267 = !DILocation(line: 464, column: 13, scope: !1184, inlinedAt: !1241)
!1268 = !DILocation(line: 464, column: 8, scope: !1184, inlinedAt: !1241, atomGroup: 4, atomRank: 2)
!1269 = !DILocation(line: 464, column: 8, scope: !1184, inlinedAt: !1241, atomGroup: 4, atomRank: 1)
!1270 = !DILocation(line: 0, scope: !1203, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 531, column: 200, scope: !1078)
!1272 = !DILocation(line: 469, column: 39, scope: !1203, inlinedAt: !1271)
!1273 = !DILocation(line: 469, column: 33, scope: !1203, inlinedAt: !1271)
!1274 = !DILocation(line: 469, column: 15, scope: !1203, inlinedAt: !1271, atomGroup: 1, atomRank: 2)
!1275 = !DILocation(line: 470, column: 18, scope: !1203, inlinedAt: !1271, atomGroup: 2, atomRank: 2)
!1276 = !DILocation(line: 471, column: 12, scope: !1203, inlinedAt: !1271, atomGroup: 4, atomRank: 2)
!1277 = !DILocation(line: 471, column: 12, scope: !1203, inlinedAt: !1271, atomGroup: 4, atomRank: 1)
!1278 = !DILocation(line: 531, column: 25, scope: !1079)
!1279 = !DILocation(line: 531, column: 49, scope: !1079, atomGroup: 47, atomRank: 1)
!1280 = !DILocation(line: 534, column: 18, scope: !1062)
!1281 = !DILocation(line: 534, column: 44, scope: !1062, atomGroup: 51, atomRank: 2)
!1282 = !DILocation(line: 535, column: 14, scope: !1088, atomGroup: 52, atomRank: 2)
!1283 = !DILocation(line: 535, column: 13, scope: !1088, atomGroup: 52, atomRank: 1)
!1284 = !DILocation(line: 536, column: 21, scope: !1087, atomGroup: 53, atomRank: 2)
!1285 = !DILocation(line: 537, column: 23, scope: !1086, atomGroup: 54, atomRank: 2)
!1286 = !DILocation(line: 537, column: 23, scope: !1086, atomGroup: 54, atomRank: 1)
!1287 = !DILocation(line: 538, column: 29, scope: !1085)
!1288 = !DILocation(line: 538, column: 29, scope: !1085, atomGroup: 55, atomRank: 2)
!1289 = !DILocation(line: 539, column: 27, scope: !1085)
!1290 = !DILocation(line: 539, column: 27, scope: !1085, atomGroup: 56, atomRank: 2)
!1291 = !DILocation(line: 540, column: 47, scope: !1085)
!1292 = !DILocation(line: 540, column: 58, scope: !1085)
!1293 = !DILocation(line: 540, column: 24, scope: !1085, atomGroup: 57, atomRank: 2)
!1294 = !DILocation(line: 541, column: 43, scope: !1085)
!1295 = !DILocation(line: 541, column: 54, scope: !1085)
!1296 = !DILocation(line: 541, column: 22, scope: !1085, atomGroup: 58, atomRank: 2)
!1297 = !DILocation(line: 542, column: 24, scope: !1084, atomGroup: 59, atomRank: 1)
!1298 = !DILocation(line: 548, column: 31, scope: !1085, atomGroup: 63, atomRank: 1)
!1299 = !DILocation(line: 549, column: 34, scope: !1085, atomGroup: 64, atomRank: 1)
!1300 = !DILocation(line: 550, column: 27, scope: !1085)
!1301 = !DILocation(line: 550, column: 35, scope: !1085, atomGroup: 65, atomRank: 2)
!1302 = !DILocation(line: 551, column: 25, scope: !1303, atomGroup: 66, atomRank: 1)
!1303 = distinct !DILexicalBlock(scope: !1085, file: !383, line: 551, column: 21)
!1304 = !DILocation(line: 554, column: 46, scope: !1085)
!1305 = !DILocation(line: 554, column: 52, scope: !1085, atomGroup: 68, atomRank: 2)
!1306 = !DILocation(line: 554, column: 38, scope: !1085, atomGroup: 68, atomRank: 1)
!1307 = !DILocation(line: 555, column: 32, scope: !1085, atomGroup: 69, atomRank: 1)
!1308 = !DILocation(line: 556, column: 30, scope: !1085, atomGroup: 70, atomRank: 1)
!1309 = !DILocation(line: 557, column: 13, scope: !1085)
!1310 = !DILocation(line: 559, column: 13, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1062, file: !383, line: 559, column: 13)
!1312 = !DILocation(line: 559, column: 41, scope: !1311)
!1313 = !DILocation(line: 559, column: 41, scope: !1311, atomGroup: 71, atomRank: 2)
!1314 = !DILocation(line: 559, column: 41, scope: !1311, atomGroup: 71, atomRank: 1)
!1315 = !DILocation(line: 560, column: 28, scope: !1316, atomGroup: 72, atomRank: 1)
!1316 = distinct !DILexicalBlock(scope: !1311, file: !383, line: 559, column: 50)
!1317 = !DILocation(line: 561, column: 27, scope: !1316)
!1318 = !DILocation(line: 561, column: 27, scope: !1316, atomGroup: 73, atomRank: 2)
!1319 = !DILocation(line: 561, column: 27, scope: !1316, atomGroup: 73, atomRank: 1)
!1320 = !DILocation(line: 562, column: 22, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1316, file: !383, line: 562, column: 17)
!1322 = !DILocation(line: 562, column: 17, scope: !1321, atomGroup: 74, atomRank: 2)
!1323 = !DILocation(line: 562, column: 17, scope: !1321, atomGroup: 74, atomRank: 1)
!1324 = !DILocation(line: 563, column: 30, scope: !1325, atomGroup: 75, atomRank: 1)
!1325 = distinct !DILexicalBlock(scope: !1321, file: !383, line: 562, column: 30)
!1326 = !DILocation(line: 564, column: 31, scope: !1325, atomGroup: 76, atomRank: 1)
!1327 = !DILocation(line: 565, column: 31, scope: !1325, atomGroup: 77, atomRank: 2)
!1328 = !DILocation(line: 565, column: 31, scope: !1325, atomGroup: 77, atomRank: 1)
!1329 = !DILocation(line: 566, column: 13, scope: !1325)
!1330 = !DILocation(line: 569, column: 9, scope: !1331)
!1331 = distinct !DILexicalBlock(scope: !1046, file: !383, line: 569, column: 9)
!1332 = !DILocation(line: 569, column: 37, scope: !1331)
!1333 = !DILocation(line: 569, column: 37, scope: !1331, atomGroup: 78, atomRank: 2)
!1334 = !DILocation(line: 569, column: 37, scope: !1331, atomGroup: 78, atomRank: 1)
!1335 = !DILocation(line: 570, column: 9, scope: !1336)
!1336 = distinct !DILexicalBlock(scope: !1331, file: !383, line: 569, column: 49)
!1337 = !DILocation(line: 571, column: 37, scope: !1336)
!1338 = !DILocation(line: 571, column: 9, scope: !1336)
!1339 = !DILocation(line: 572, column: 9, scope: !1336)
!1340 = !DILocation(line: 573, column: 9, scope: !1336)
!1341 = !DILocation(line: 574, column: 9, scope: !1336)
!1342 = !DILocation(line: 575, column: 5, scope: !1336)
!1343 = !DILocation(line: 576, column: 9, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !1046, file: !383, line: 576, column: 9)
!1345 = !DILocation(line: 576, column: 34, scope: !1344, atomGroup: 79, atomRank: 2)
!1346 = !DILocation(line: 576, column: 34, scope: !1344, atomGroup: 79, atomRank: 1)
!1347 = !DILocation(line: 577, column: 15, scope: !1348)
!1348 = distinct !DILexicalBlock(scope: !1349, file: !383, line: 577, column: 13)
!1349 = distinct !DILexicalBlock(scope: !1344, file: !383, line: 576, column: 44)
!1350 = !DILocation(line: 577, column: 41, scope: !1348)
!1351 = !DILocation(line: 577, column: 41, scope: !1348, atomGroup: 80, atomRank: 2)
!1352 = !DILocation(line: 577, column: 13, scope: !1348, atomGroup: 80, atomRank: 1)
!1353 = !DILocation(line: 578, column: 46, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1348, file: !383, line: 577, column: 50)
!1355 = !DILocation(line: 578, column: 53, scope: !1354)
!1356 = !DILocation(line: 578, column: 27, scope: !1354, atomGroup: 81, atomRank: 2)
!1357 = !DILocation(line: 578, column: 25, scope: !1354, atomGroup: 81, atomRank: 1)
!1358 = !DILocation(line: 579, column: 9, scope: !1354)
!1359 = !DILocation(line: 582, column: 78, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !1046, file: !383, line: 582, column: 5)
!1361 = !DILocation(line: 582, column: 52, scope: !1360)
!1362 = !DILocation(line: 584, column: 1, scope: !1046)
!1363 = !DILocation(line: 584, column: 1, scope: !1046, atomGroup: 82, atomRank: 1)
!1364 = !DISubprogram(name: "BtlSuper_GetDamage", scope: !383, file: !383, line: 132, type: !1365, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1365 = !DISubroutineType(types: !1366)
!1366 = !{!5, !412, !5, !5, !5}
!1367 = !DISubprogram(name: "Port_CombatScaleDamage", scope: !383, file: !383, line: 2, type: !1368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1368 = !DISubroutineType(types: !1369)
!1369 = !{!7, !1370, !7}
!1370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1371 = !DISubprogram(name: "BtlSuper_GetThrowCostume", scope: !383, file: !383, line: 528, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1372 = !DISubprogram(name: "Port_SatanBuuRushTotal", scope: !383, file: !383, line: 527, type: !1368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1373 = !DISubprogram(name: "Port_SatanBuuRushCap", scope: !383, file: !383, line: 527, type: !1141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1374 = !DISubprogram(name: "BtlOpp_GetParamWord0", scope: !383, file: !383, line: 74, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1375 = !DISubprogram(name: "BtlSuper_GetDrain", scope: !383, file: !383, line: 129, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1376 = !DISubprogram(name: "BtlUtil_Min", scope: !383, file: !383, line: 60, type: !1377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1377 = !DISubroutineType(types: !1378)
!1378 = !{!5, !5, !5}
!1379 = !DISubprogram(name: "BtlOpp_GetTargetRot", scope: !383, file: !383, line: 75, type: !1380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1380 = !DISubroutineType(types: !1381)
!1381 = !{null, !412, !553}
!1382 = !DISubprogram(name: "BtlMove_SetHeading", scope: !383, file: !383, line: 77, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1383 = !DISubprogram(name: "BtlOpp_GetObjVecFA0", scope: !383, file: !383, line: 76, type: !1380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1384 = !DISubprogram(name: "BtlChar_SetUnk1310", scope: !383, file: !383, line: 78, type: !1380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1385 = !DISubprogram(name: "BtlUtil_Clamp", scope: !383, file: !383, line: 61, type: !1204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1386 = !DISubprogram(name: "Port_AssistRushSetup", scope: !383, file: !383, line: 582, type: !1387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1387 = !DISubroutineType(types: !1388)
!1388 = !{null, !7, !7, !7}
!1389 = distinct !DISubprogram(name: "BtlSuper_Finish", scope: !383, file: !383, line: 587, type: !410, scopeLine: 587, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1390, keyInstructions: true)
!1390 = !{!1391, !1392}
!1391 = !DILocalVariable(name: "chr", arg: 1, scope: !1389, file: !383, line: 587, type: !412)
!1392 = !DILocalVariable(name: "cls", arg: 2, scope: !1389, file: !383, line: 587, type: !5)
!1393 = !DILocation(line: 0, scope: !1389)
!1394 = !DILocation(line: 588, column: 9, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1389, file: !383, line: 588, column: 9)
!1396 = !DILocation(line: 588, column: 37, scope: !1395)
!1397 = !DILocation(line: 588, column: 37, scope: !1395, atomGroup: 1, atomRank: 2)
!1398 = !DILocation(line: 588, column: 37, scope: !1395, atomGroup: 1, atomRank: 1)
!1399 = !DILocation(line: 589, column: 9, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1395, file: !383, line: 588, column: 47)
!1401 = !DILocation(line: 590, column: 9, scope: !1400)
!1402 = !DILocation(line: 591, column: 9, scope: !1400)
!1403 = !DILocation(line: 593, column: 5, scope: !1400)
!1404 = !DILocation(line: 0, scope: !1395)
!1405 = !DILocation(line: 596, column: 1, scope: !1389, atomGroup: 2, atomRank: 1)
!1406 = !DISubprogram(name: "BtlAct_Request", scope: !383, file: !383, line: 62, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1407 = distinct !DISubprogram(name: "BtlAct_SuperBeamHandler", scope: !383, file: !383, line: 606, type: !410, scopeLine: 606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1408, keyInstructions: true)
!1408 = !{!1409, !1410, !1411, !1413, !1414, !1415, !1419, !1420, !1423, !1424, !1427, !1433, !1434, !1438, !1439, !1440}
!1409 = !DILocalVariable(name: "chr", arg: 1, scope: !1407, file: !383, line: 606, type: !412)
!1410 = !DILocalVariable(name: "phase", arg: 2, scope: !1407, file: !383, line: 606, type: !5)
!1411 = !DILocalVariable(name: "timer", scope: !1407, file: !383, line: 607, type: !1412)
!1412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!1413 = !DILocalVariable(name: "cls", scope: !1407, file: !383, line: 608, type: !5)
!1414 = !DILocalVariable(name: "flagsB", scope: !1407, file: !383, line: 609, type: !217)
!1415 = !DILocalVariable(name: "__r2l46", scope: !1416, file: !383, line: 621, type: !5)
!1416 = distinct !DILexicalBlock(scope: !1417, file: !383, line: 621, column: 10)
!1417 = distinct !DILexicalBlock(scope: !1418, file: !383, line: 611, column: 21)
!1418 = distinct !DILexicalBlock(scope: !1407, file: !383, line: 611, column: 9)
!1419 = !DILocalVariable(name: "__r2l47", scope: !1416, file: !383, line: 621, type: !412)
!1420 = !DILocalVariable(name: "obj", scope: !1421, file: !383, line: 628, type: !515)
!1421 = distinct !DILexicalBlock(scope: !1422, file: !383, line: 627, column: 21)
!1422 = distinct !DILexicalBlock(scope: !1407, file: !383, line: 627, column: 9)
!1423 = !DILocalVariable(name: "aim", scope: !1421, file: !383, line: 629, type: !5)
!1424 = !DILocalVariable(name: "gate", scope: !1425, file: !383, line: 662, type: !7)
!1425 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 662, column: 13)
!1426 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 640, column: 37)
!1427 = !DILocalVariable(name: "__r2l48", scope: !1428, file: !383, line: 693, type: !7)
!1428 = distinct !DILexicalBlock(scope: !1429, file: !383, line: 693, column: 22)
!1429 = distinct !DILexicalBlock(scope: !1430, file: !383, line: 692, column: 38)
!1430 = distinct !DILexicalBlock(scope: !1431, file: !383, line: 692, column: 21)
!1431 = distinct !DILexicalBlock(scope: !1432, file: !383, line: 690, column: 37)
!1432 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 690, column: 17)
!1433 = !DILocalVariable(name: "__r2l49", scope: !1428, file: !383, line: 693, type: !412)
!1434 = !DILocalVariable(name: "__r2l50", scope: !1435, file: !383, line: 733, type: !5)
!1435 = distinct !DILexicalBlock(scope: !1436, file: !383, line: 733, column: 14)
!1436 = distinct !DILexicalBlock(scope: !1437, file: !383, line: 732, column: 33)
!1437 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 732, column: 13)
!1438 = !DILocalVariable(name: "__r2l51", scope: !1435, file: !383, line: 733, type: !7)
!1439 = !DILocalVariable(name: "__r2l52", scope: !1435, file: !383, line: 733, type: !7)
!1440 = !DILocalVariable(name: "__r2l53", scope: !1435, file: !383, line: 733, type: !412)
!1441 = !DILocation(line: 0, scope: !1407)
!1442 = !DILocation(line: 607, column: 40, scope: !1407)
!1443 = !DILocation(line: 607, column: 35, scope: !1407, atomGroup: 1, atomRank: 3)
!1444 = !DILocation(line: 607, column: 34, scope: !1407, atomGroup: 1, atomRank: 2)
!1445 = !DILocation(line: 608, column: 15, scope: !1407, atomGroup: 2, atomRank: 2)
!1446 = !DILocation(line: 609, column: 18, scope: !1407, atomGroup: 3, atomRank: 2)
!1447 = !DILocation(line: 611, column: 15, scope: !1418, atomGroup: 4, atomRank: 1)
!1448 = !DILocation(line: 612, column: 34, scope: !1417)
!1449 = !DILocation(line: 612, column: 41, scope: !1417)
!1450 = !DILocation(line: 612, column: 9, scope: !1417)
!1451 = !DILocation(line: 613, column: 9, scope: !1417)
!1452 = !DILocation(line: 0, scope: !983, inlinedAt: !1453)
!1453 = distinct !DILocation(line: 614, column: 9, scope: !1417)
!1454 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !1453, atomGroup: 1, atomRank: 1)
!1455 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !1453)
!1456 = !DILocation(line: 615, column: 9, scope: !1417)
!1457 = !DILocation(line: 616, column: 9, scope: !1417)
!1458 = !DILocation(line: 617, column: 9, scope: !1417)
!1459 = !DILocation(line: 0, scope: !424, inlinedAt: !1460)
!1460 = distinct !DILocation(line: 618, column: 9, scope: !1417)
!1461 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !1460, atomGroup: 2, atomRank: 1)
!1462 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !1460)
!1463 = !DILocation(line: 0, scope: !434, inlinedAt: !1464)
!1464 = distinct !DILocation(line: 619, column: 9, scope: !1417)
!1465 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !1464, atomGroup: 5, atomRank: 1)
!1466 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !1464)
!1467 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !1464)
!1468 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !1464, atomGroup: 2, atomRank: 1)
!1469 = !DILocation(line: 0, scope: !409, inlinedAt: !1470)
!1470 = distinct !DILocation(line: 620, column: 9, scope: !1417)
!1471 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !1470, atomGroup: 2, atomRank: 1)
!1472 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !1470)
!1473 = !DILocation(line: 621, column: 35, scope: !1416, atomGroup: 5, atomRank: 2)
!1474 = !DILocation(line: 0, scope: !1416)
!1475 = !DILocation(line: 621, column: 95, scope: !1416)
!1476 = !DILocation(line: 622, column: 9, scope: !1417)
!1477 = !DILocation(line: 623, column: 21, scope: !1478)
!1478 = distinct !DILexicalBlock(scope: !1417, file: !383, line: 623, column: 13)
!1479 = !DILocation(line: 623, column: 21, scope: !1478, atomGroup: 7, atomRank: 2)
!1480 = !DILocation(line: 623, column: 31, scope: !1478, atomGroup: 7, atomRank: 1)
!1481 = !DILocation(line: 623, column: 34, scope: !1478)
!1482 = !DILocation(line: 623, column: 65, scope: !1478)
!1483 = !DILocation(line: 623, column: 73, scope: !1478, atomGroup: 8, atomRank: 2)
!1484 = !DILocation(line: 623, column: 78, scope: !1478, atomGroup: 8, atomRank: 1)
!1485 = !DILocation(line: 623, column: 115, scope: !1478)
!1486 = !DILocation(line: 623, column: 83, scope: !1478)
!1487 = !DILocation(line: 623, column: 83, scope: !1478, atomGroup: 9, atomRank: 2)
!1488 = !DILocation(line: 623, column: 78, scope: !1478, atomGroup: 9, atomRank: 1)
!1489 = !DILocation(line: 624, column: 26, scope: !1490)
!1490 = distinct !DILexicalBlock(scope: !1478, file: !383, line: 623, column: 125)
!1491 = !DILocation(line: 624, column: 26, scope: !1490, atomGroup: 10, atomRank: 2)
!1492 = !DILocation(line: 624, column: 26, scope: !1490, atomGroup: 10, atomRank: 1)
!1493 = !DILocation(line: 625, column: 9, scope: !1490)
!1494 = !DILocation(line: 628, column: 44, scope: !1421, atomGroup: 12, atomRank: 3)
!1495 = !DILocation(line: 0, scope: !1421)
!1496 = !DILocation(line: 631, column: 13, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 631, column: 13)
!1498 = !DILocation(line: 631, column: 42, scope: !1497, atomGroup: 14, atomRank: 1)
!1499 = !DILocation(line: 634, column: 18, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 634, column: 13)
!1501 = !DILocation(line: 634, column: 30, scope: !1500, atomGroup: 16, atomRank: 2)
!1502 = !DILocation(line: 634, column: 35, scope: !1500, atomGroup: 16, atomRank: 1)
!1503 = !DILocation(line: 634, column: 39, scope: !1500)
!1504 = !DILocation(line: 634, column: 52, scope: !1500)
!1505 = !DILocation(line: 634, column: 52, scope: !1500, atomGroup: 17, atomRank: 2)
!1506 = !DILocation(line: 634, column: 35, scope: !1500, atomGroup: 17, atomRank: 1)
!1507 = !DILocation(line: 635, column: 13, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1500, file: !383, line: 634, column: 58)
!1509 = !DILocation(line: 636, column: 13, scope: !1508)
!1510 = !DILocation(line: 637, column: 41, scope: !1508)
!1511 = !DILocation(line: 637, column: 54, scope: !1508)
!1512 = !DILocation(line: 637, column: 70, scope: !1508)
!1513 = !DILocation(line: 637, column: 88, scope: !1508)
!1514 = !DILocation(line: 637, column: 101, scope: !1508)
!1515 = !DILocation(line: 638, column: 41, scope: !1508)
!1516 = !DILocation(line: 638, column: 54, scope: !1508)
!1517 = !DILocation(line: 637, column: 13, scope: !1508)
!1518 = !DILocation(line: 639, column: 9, scope: !1508)
!1519 = !DILocation(line: 640, column: 17, scope: !1421, atomGroup: 18, atomRank: 2)
!1520 = !DILocation(line: 640, column: 9, scope: !1421, atomGroup: 18, atomRank: 1)
!1521 = !DILocation(line: 645, column: 45, scope: !1426)
!1522 = !DILocation(line: 645, column: 59, scope: !1426)
!1523 = !DILocation(line: 645, column: 13, scope: !1426)
!1524 = !DILocation(line: 0, scope: !449, inlinedAt: !1525)
!1525 = distinct !DILocation(line: 646, column: 13, scope: !1426)
!1526 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !1525)
!1527 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !1525)
!1528 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !1525)
!1529 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !1525)
!1530 = !DILocation(line: 0, scope: !455, inlinedAt: !1525)
!1531 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !1525)
!1532 = !DILocation(line: 0, scope: !489, inlinedAt: !1533)
!1533 = distinct !DILocation(line: 647, column: 13, scope: !1426)
!1534 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !1533)
!1535 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !1533, atomGroup: 1, atomRank: 1)
!1536 = !DILocation(line: 648, column: 13, scope: !1426, atomGroup: 20, atomRank: 1)
!1537 = !DILocation(line: 653, column: 13, scope: !1426)
!1538 = !DILocation(line: 0, scope: !449, inlinedAt: !1539)
!1539 = distinct !DILocation(line: 654, column: 13, scope: !1426)
!1540 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !1539)
!1541 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !1539)
!1542 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !1539)
!1543 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !1539)
!1544 = !DILocation(line: 0, scope: !455, inlinedAt: !1539)
!1545 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !1539)
!1546 = !DILocation(line: 0, scope: !489, inlinedAt: !1547)
!1547 = distinct !DILocation(line: 655, column: 13, scope: !1426)
!1548 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !1547)
!1549 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !1547, atomGroup: 1, atomRank: 1)
!1550 = !DILocation(line: 0, scope: !742, inlinedAt: !1551)
!1551 = distinct !DILocation(line: 656, column: 13, scope: !1426)
!1552 = !DILocation(line: 322, column: 5, scope: !742, inlinedAt: !1551)
!1553 = !DILocation(line: 0, scope: !749, inlinedAt: !1554)
!1554 = distinct !DILocation(line: 657, column: 13, scope: !1426)
!1555 = !DILocation(line: 327, column: 5, scope: !749, inlinedAt: !1554)
!1556 = !DILocation(line: 658, column: 17, scope: !1557)
!1557 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 658, column: 17)
!1558 = !DILocation(line: 658, column: 17, scope: !1557, atomGroup: 22, atomRank: 2)
!1559 = !DILocation(line: 658, column: 17, scope: !1557, atomGroup: 22, atomRank: 1)
!1560 = !DILocation(line: 658, column: 26, scope: !1557, atomGroup: 23, atomRank: 2)
!1561 = !DILocation(line: 658, column: 26, scope: !1557, atomGroup: 23, atomRank: 1)
!1562 = !DILocation(line: 659, column: 17, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1557, file: !383, line: 658, column: 33)
!1564 = !DILocation(line: 660, column: 13, scope: !1563)
!1565 = !DILocation(line: 662, column: 94, scope: !1425)
!1566 = !DILocation(line: 662, column: 64, scope: !1425, atomGroup: 24, atomRank: 2)
!1567 = !DILocation(line: 0, scope: !1425)
!1568 = !DILocation(line: 663, column: 21, scope: !1569, atomGroup: 25, atomRank: 1)
!1569 = distinct !DILexicalBlock(scope: !1425, file: !383, line: 663, column: 17)
!1570 = !DILocation(line: 663, column: 32, scope: !1571, atomGroup: 26, atomRank: 1)
!1571 = distinct !DILexicalBlock(scope: !1569, file: !383, line: 663, column: 25)
!1572 = !DILocation(line: 663, column: 35, scope: !1571)
!1573 = !DILocation(line: 663, column: 63, scope: !1571)
!1574 = !DILocation(line: 664, column: 30, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1569, file: !383, line: 664, column: 22)
!1576 = !DILocation(line: 666, column: 17, scope: !1577)
!1577 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 666, column: 17)
!1578 = !DILocation(line: 666, column: 17, scope: !1577, atomGroup: 28, atomRank: 2)
!1579 = !DILocation(line: 666, column: 17, scope: !1577, atomGroup: 28, atomRank: 1)
!1580 = !DILocation(line: 667, column: 21, scope: !1581)
!1581 = distinct !DILexicalBlock(scope: !1582, file: !383, line: 667, column: 21)
!1582 = distinct !DILexicalBlock(scope: !1577, file: !383, line: 666, column: 46)
!1583 = !DILocation(line: 667, column: 34, scope: !1581)
!1584 = !DILocation(line: 667, column: 34, scope: !1581, atomGroup: 29, atomRank: 2)
!1585 = !DILocation(line: 667, column: 34, scope: !1581, atomGroup: 29, atomRank: 1)
!1586 = !DILocation(line: 668, column: 52, scope: !1587)
!1587 = distinct !DILexicalBlock(scope: !1588, file: !383, line: 668, column: 25)
!1588 = distinct !DILexicalBlock(scope: !1581, file: !383, line: 667, column: 39)
!1589 = !DILocation(line: 668, column: 25, scope: !1587)
!1590 = !DILocation(line: 668, column: 25, scope: !1587, atomGroup: 30, atomRank: 2)
!1591 = !DILocation(line: 668, column: 25, scope: !1587, atomGroup: 30, atomRank: 1)
!1592 = !DILocation(line: 669, column: 49, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1587, file: !383, line: 668, column: 61)
!1594 = !DILocation(line: 669, column: 25, scope: !1593)
!1595 = !DILocation(line: 670, column: 53, scope: !1593)
!1596 = !DILocation(line: 670, column: 67, scope: !1593)
!1597 = !DILocation(line: 670, column: 25, scope: !1593)
!1598 = !DILocation(line: 671, column: 32, scope: !1593, atomGroup: 31, atomRank: 1)
!1599 = !DILocation(line: 672, column: 21, scope: !1593)
!1600 = !DILocation(line: 674, column: 49, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1581, file: !383, line: 673, column: 24)
!1602 = !DILocation(line: 674, column: 63, scope: !1601)
!1603 = !DILocation(line: 674, column: 21, scope: !1601)
!1604 = !DILocation(line: 675, column: 28, scope: !1601, atomGroup: 32, atomRank: 1)
!1605 = !DILocation(line: 682, column: 45, scope: !1426)
!1606 = !DILocation(line: 682, column: 59, scope: !1426)
!1607 = !DILocation(line: 682, column: 13, scope: !1426)
!1608 = !DILocation(line: 683, column: 13, scope: !1426)
!1609 = !DILocation(line: 0, scope: !756, inlinedAt: !1610)
!1610 = distinct !DILocation(line: 684, column: 13, scope: !1426)
!1611 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !1610, atomGroup: 2, atomRank: 2)
!1612 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !1610, atomGroup: 2, atomRank: 1)
!1613 = !DILocation(line: 0, scope: !763, inlinedAt: !1610)
!1614 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !1610)
!1615 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !1610)
!1616 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !1610)
!1617 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !1610, atomGroup: 11, atomRank: 2)
!1618 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !1610)
!1619 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !1610)
!1620 = !DILocation(line: 0, scope: !489, inlinedAt: !1621)
!1621 = distinct !DILocation(line: 685, column: 13, scope: !1426)
!1622 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !1621)
!1623 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !1621, atomGroup: 1, atomRank: 1)
!1624 = !DILocation(line: 686, column: 17, scope: !1625)
!1625 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 686, column: 17)
!1626 = !DILocation(line: 686, column: 41, scope: !1625)
!1627 = !DILocation(line: 686, column: 39, scope: !1625, atomGroup: 34, atomRank: 2)
!1628 = !DILocation(line: 686, column: 39, scope: !1625, atomGroup: 34, atomRank: 1)
!1629 = !DILocation(line: 0, scope: !449, inlinedAt: !1630)
!1630 = distinct !DILocation(line: 688, column: 17, scope: !1631)
!1631 = distinct !DILexicalBlock(scope: !1625, file: !383, line: 686, column: 82)
!1632 = !DILocation(line: 0, scope: !455, inlinedAt: !1630)
!1633 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !1630)
!1634 = !DILocation(line: 689, column: 13, scope: !1631)
!1635 = !DILocation(line: 690, column: 17, scope: !1432)
!1636 = !DILocation(line: 690, column: 17, scope: !1432, atomGroup: 36, atomRank: 2)
!1637 = !DILocation(line: 690, column: 17, scope: !1432, atomGroup: 36, atomRank: 1)
!1638 = !DILocation(line: 691, column: 17, scope: !1431)
!1639 = !DILocation(line: 692, column: 28, scope: !1430)
!1640 = !DILocation(line: 692, column: 28, scope: !1430, atomGroup: 37, atomRank: 2)
!1641 = !DILocation(line: 692, column: 28, scope: !1430, atomGroup: 37, atomRank: 1)
!1642 = !DILocation(line: 693, column: 47, scope: !1428)
!1643 = !DILocation(line: 693, column: 78, scope: !1428)
!1644 = !DILocation(line: 693, column: 85, scope: !1428, atomGroup: 38, atomRank: 2)
!1645 = !DILocation(line: 0, scope: !1428)
!1646 = !DILocation(line: 693, column: 120, scope: !1428)
!1647 = !DILocation(line: 694, column: 21, scope: !1429)
!1648 = !DILocation(line: 694, column: 52, scope: !1429)
!1649 = !DILocation(line: 694, column: 62, scope: !1429)
!1650 = !DILocation(line: 694, column: 62, scope: !1429, atomGroup: 40, atomRank: 2)
!1651 = !DILocation(line: 694, column: 62, scope: !1429, atomGroup: 40, atomRank: 1)
!1652 = !DILocation(line: 695, column: 17, scope: !1429)
!1653 = !DILocation(line: 696, column: 21, scope: !1654)
!1654 = distinct !DILexicalBlock(scope: !1431, file: !383, line: 696, column: 21)
!1655 = !DILocation(line: 696, column: 34, scope: !1654)
!1656 = !DILocation(line: 696, column: 34, scope: !1654, atomGroup: 41, atomRank: 2)
!1657 = !DILocation(line: 696, column: 34, scope: !1654, atomGroup: 41, atomRank: 1)
!1658 = !DILocation(line: 697, column: 44, scope: !1659)
!1659 = distinct !DILexicalBlock(scope: !1654, file: !383, line: 696, column: 39)
!1660 = !DILocation(line: 697, column: 21, scope: !1659)
!1661 = !DILocation(line: 698, column: 21, scope: !1659)
!1662 = !DILocation(line: 699, column: 21, scope: !1659)
!1663 = !DILocation(line: 700, column: 17, scope: !1659)
!1664 = !DILocation(line: 706, column: 13, scope: !1426)
!1665 = !DILocation(line: 707, column: 13, scope: !1426)
!1666 = !DILocation(line: 0, scope: !756, inlinedAt: !1667)
!1667 = distinct !DILocation(line: 708, column: 13, scope: !1426)
!1668 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !1667, atomGroup: 2, atomRank: 2)
!1669 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !1667, atomGroup: 2, atomRank: 1)
!1670 = !DILocation(line: 0, scope: !763, inlinedAt: !1667)
!1671 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !1667)
!1672 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !1667)
!1673 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !1667)
!1674 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !1667, atomGroup: 11, atomRank: 2)
!1675 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !1667)
!1676 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !1667)
!1677 = !DILocation(line: 711, column: 50, scope: !1678)
!1678 = distinct !DILexicalBlock(scope: !1679, file: !383, line: 711, column: 17)
!1679 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 710, column: 13)
!1680 = !DILocation(line: 711, column: 17, scope: !1678)
!1681 = !DILocation(line: 711, column: 17, scope: !1678, atomGroup: 43, atomRank: 2)
!1682 = !DILocation(line: 711, column: 17, scope: !1678, atomGroup: 43, atomRank: 1)
!1683 = !DILocation(line: 713, column: 17, scope: !1684, atomGroup: 203, atomRank: 1)
!1684 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 713, column: 17)
!1685 = !DILocation(line: 713, column: 26, scope: !1684, atomGroup: 204, atomRank: 1)
!1686 = !DILocation(line: 713, column: 17, scope: !1684)
!1687 = !DILocation(line: 713, column: 17, scope: !1684, atomGroup: 45, atomRank: 2)
!1688 = !DILocation(line: 713, column: 17, scope: !1684, atomGroup: 45, atomRank: 1)
!1689 = !DILocation(line: 713, column: 26, scope: !1684, atomGroup: 46, atomRank: 2)
!1690 = !DILocation(line: 713, column: 26, scope: !1684, atomGroup: 46, atomRank: 1)
!1691 = !DILocation(line: 714, column: 17, scope: !1692)
!1692 = distinct !DILexicalBlock(scope: !1684, file: !383, line: 713, column: 33)
!1693 = !DILocation(line: 715, column: 13, scope: !1692)
!1694 = !DILocation(line: 716, column: 17, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 716, column: 17)
!1696 = !DILocation(line: 716, column: 17, scope: !1695, atomGroup: 47, atomRank: 2)
!1697 = !DILocation(line: 716, column: 17, scope: !1695, atomGroup: 47, atomRank: 1)
!1698 = !DILocation(line: 717, column: 45, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1695, file: !383, line: 716, column: 46)
!1700 = !DILocation(line: 717, column: 59, scope: !1699)
!1701 = !DILocation(line: 717, column: 17, scope: !1699)
!1702 = !DILocation(line: 718, column: 24, scope: !1699, atomGroup: 48, atomRank: 1)
!1703 = !DILocation(line: 719, column: 13, scope: !1699)
!1704 = !DILocation(line: 724, column: 17, scope: !1705)
!1705 = distinct !DILexicalBlock(scope: !1426, file: !383, line: 724, column: 17)
!1706 = !DILocation(line: 724, column: 17, scope: !1705, atomGroup: 50, atomRank: 2)
!1707 = !DILocation(line: 724, column: 17, scope: !1705, atomGroup: 50, atomRank: 1)
!1708 = !DILocation(line: 725, column: 17, scope: !1709)
!1709 = distinct !DILexicalBlock(scope: !1705, file: !383, line: 724, column: 42)
!1710 = !DILocation(line: 725, column: 30, scope: !1709, atomGroup: 51, atomRank: 1)
!1711 = !DILocation(line: 726, column: 13, scope: !1709)
!1712 = !DILocation(line: 729, column: 13, scope: !1713)
!1713 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 729, column: 13)
!1714 = !DILocation(line: 729, column: 13, scope: !1713, atomGroup: 53, atomRank: 2)
!1715 = !DILocation(line: 729, column: 13, scope: !1713, atomGroup: 53, atomRank: 1)
!1716 = !DILocation(line: 730, column: 53, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1713, file: !383, line: 729, column: 41)
!1718 = !DILocation(line: 730, column: 13, scope: !1717)
!1719 = !DILocation(line: 731, column: 9, scope: !1717)
!1720 = !DILocation(line: 732, column: 22, scope: !1437)
!1721 = !DILocation(line: 732, column: 22, scope: !1437, atomGroup: 54, atomRank: 2)
!1722 = !DILocation(line: 732, column: 13, scope: !1437, atomGroup: 54, atomRank: 1)
!1723 = !DILocation(line: 0, scope: !1435)
!1724 = !DILocation(line: 733, column: 68, scope: !1435)
!1725 = !DILocation(line: 733, column: 87, scope: !1435, atomGroup: 56, atomRank: 2)
!1726 = !DILocation(line: 733, column: 118, scope: !1435)
!1727 = !DILocation(line: 733, column: 137, scope: !1435, atomGroup: 57, atomRank: 2)
!1728 = !DILocation(line: 733, column: 172, scope: !1435)
!1729 = !DILocation(line: 734, column: 9, scope: !1436)
!1730 = !DILocation(line: 735, column: 13, scope: !1731, atomGroup: 59, atomRank: 2)
!1731 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 735, column: 13)
!1732 = !DILocation(line: 0, scope: !1731)
!1733 = !DILocation(line: 742, column: 9, scope: !1421)
!1734 = !DILocation(line: 743, column: 9, scope: !1421)
!1735 = !DILocation(line: 744, column: 13, scope: !1736)
!1736 = distinct !DILexicalBlock(scope: !1421, file: !383, line: 744, column: 13)
!1737 = !DILocation(line: 744, column: 13, scope: !1736, atomGroup: 60, atomRank: 2)
!1738 = !DILocation(line: 744, column: 13, scope: !1736, atomGroup: 60, atomRank: 1)
!1739 = !DILocation(line: 745, column: 13, scope: !1740)
!1740 = distinct !DILexicalBlock(scope: !1736, file: !383, line: 744, column: 48)
!1741 = !DILocation(line: 746, column: 13, scope: !1740)
!1742 = !DILocation(line: 747, column: 13, scope: !1740)
!1743 = !DILocation(line: 748, column: 17, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1740, file: !383, line: 748, column: 17)
!1745 = !DILocation(line: 748, column: 17, scope: !1744, atomGroup: 61, atomRank: 2)
!1746 = !DILocation(line: 748, column: 17, scope: !1744, atomGroup: 61, atomRank: 1)
!1747 = !DILocation(line: 749, column: 17, scope: !1748)
!1748 = distinct !DILexicalBlock(scope: !1744, file: !383, line: 748, column: 50)
!1749 = !DILocation(line: 750, column: 17, scope: !1748)
!1750 = !DILocation(line: 751, column: 17, scope: !1748)
!1751 = !DILocation(line: 752, column: 13, scope: !1748)
!1752 = !DILocation(line: 756, column: 13, scope: !1753)
!1753 = distinct !DILexicalBlock(scope: !1754, file: !383, line: 756, column: 13)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !383, line: 755, column: 21)
!1755 = distinct !DILexicalBlock(scope: !1407, file: !383, line: 755, column: 9)
!1756 = !DILocation(line: 756, column: 13, scope: !1753, atomGroup: 63, atomRank: 2)
!1757 = !DILocation(line: 756, column: 13, scope: !1753, atomGroup: 63, atomRank: 1)
!1758 = !DILocation(line: 757, column: 37, scope: !1759)
!1759 = distinct !DILexicalBlock(scope: !1753, file: !383, line: 756, column: 42)
!1760 = !DILocation(line: 757, column: 13, scope: !1759)
!1761 = !DILocation(line: 758, column: 9, scope: !1759)
!1762 = !DILocation(line: 759, column: 13, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1754, file: !383, line: 759, column: 13)
!1764 = !DILocation(line: 759, column: 13, scope: !1763, atomGroup: 64, atomRank: 2)
!1765 = !DILocation(line: 759, column: 13, scope: !1763, atomGroup: 64, atomRank: 1)
!1766 = !DILocation(line: 760, column: 37, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1763, file: !383, line: 759, column: 42)
!1768 = !DILocation(line: 760, column: 13, scope: !1767)
!1769 = !DILocation(line: 761, column: 9, scope: !1767)
!1770 = !DILocation(line: 762, column: 13, scope: !1771)
!1771 = distinct !DILexicalBlock(scope: !1754, file: !383, line: 762, column: 13)
!1772 = !DILocation(line: 762, column: 13, scope: !1771, atomGroup: 65, atomRank: 2)
!1773 = !DILocation(line: 762, column: 13, scope: !1771, atomGroup: 65, atomRank: 1)
!1774 = !DILocation(line: 0, scope: !1389, inlinedAt: !1775)
!1775 = distinct !DILocation(line: 763, column: 13, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1771, file: !383, line: 762, column: 27)
!1777 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !1775)
!1778 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !1775)
!1779 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !1775, atomGroup: 1, atomRank: 2)
!1780 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !1775, atomGroup: 1, atomRank: 1)
!1781 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !1775)
!1782 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !1775)
!1783 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !1775)
!1784 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !1775)
!1785 = !DILocation(line: 0, scope: !1395, inlinedAt: !1775)
!1786 = !DILocation(line: 764, column: 9, scope: !1776)
!1787 = !DILocation(line: 767, column: 9, scope: !1788)
!1788 = distinct !DILexicalBlock(scope: !1789, file: !383, line: 766, column: 21)
!1789 = distinct !DILexicalBlock(scope: !1407, file: !383, line: 766, column: 9)
!1790 = !DILocation(line: 768, column: 5, scope: !1788)
!1791 = !DILocation(line: 769, column: 1, scope: !1407, atomGroup: 67, atomRank: 1)
!1792 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !383, file: !383, line: 80, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1793 = !DISubprogram(name: "BtlAnim_Play", scope: !383, file: !383, line: 90, type: !1794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1794 = !DISubroutineType(types: !1795)
!1795 = !{null, !412, !5, !99}
!1796 = !DISubprogram(name: "BtlMove_TurnYaw", scope: !383, file: !383, line: 99, type: !1794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1797 = !DISubprogram(name: "BtlMove_TurnPitch", scope: !383, file: !383, line: 100, type: !1794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1798 = !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !383, file: !383, line: 101, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1799 = !DISubprogram(name: "BtlSuper_GetKiCost", scope: !383, file: !383, line: 133, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1800 = !DISubprogram(name: "BtlMember_SpendKi", scope: !383, file: !383, line: 108, type: !1801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1801 = !DISubroutineType(types: !1802)
!1802 = !{!5, !412, !5, !5}
!1803 = !DISubprogram(name: "BtlChar_ResetLook", scope: !383, file: !383, line: 111, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1804 = !DISubprogram(name: "Port_StoryClothesProtected", scope: !383, file: !383, line: 83, type: !1141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1805 = !DISubprogram(name: "BtlChar_SavePlacement", scope: !383, file: !383, line: 112, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1806 = !DISubprogram(name: "BtlAct_SetFormCurrent", scope: !383, file: !383, line: 88, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1807 = !DISubprogram(name: "BtlChange_RequestChara", scope: !383, file: !383, line: 114, type: !1808, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1808 = !DISubroutineType(types: !1809)
!1809 = !{null, !5, !5, !5, !5, !5, !5, !5}
!1810 = !DISubprogram(name: "BtlAnim_GetId", scope: !383, file: !383, line: 92, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1811 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !383, file: !383, line: 96, type: !1812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1812 = !DISubroutineType(types: !1813)
!1813 = !{!5, !412, !5, !99, !5}
!1814 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !383, file: !383, line: 97, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1815 = !DISubprogram(name: "Port_StoryBeamChargeGate", scope: !383, file: !383, line: 662, type: !1141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1816 = !DISubprogram(name: "BtlChange_IsLoadedFor", scope: !383, file: !383, line: 116, type: !1038, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1817 = !DISubprogram(name: "BtlChange_SetReady", scope: !383, file: !383, line: 117, type: !1818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1818 = !DISubroutineType(types: !1819)
!1819 = !{null, !5}
!1820 = !DISubprogram(name: "BtlAnim_Request", scope: !383, file: !383, line: 91, type: !1794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1821 = !DISubprogram(name: "BtlAnim_IsNew", scope: !383, file: !383, line: 98, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1822 = !DISubprogram(name: "ChrCam_EndCut", scope: !383, file: !383, line: 53, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1823 = !DISubprogram(name: "BtlMember_Damage", scope: !383, file: !383, line: 109, type: !1801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1824 = !DISubprogram(name: "BtlChange_SetDone", scope: !383, file: !383, line: 118, type: !1818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1825 = !DISubprogram(name: "Port_StorySpiritBallPending", scope: !383, file: !383, line: 710, type: !1141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1826 = !DISubprogram(name: "BtlAnim_Advance", scope: !383, file: !383, line: 93, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1827 = !DISubprogram(name: "BtlSuper_IsThrow", scope: !383, file: !383, line: 134, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1828 = !DISubprogram(name: "BtlAct_SetPitchMotion", scope: !383, file: !383, line: 89, type: !1829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1829 = !DISubroutineType(types: !1830)
!1830 = !{null, !412, !5, !5, !5}
!1831 = !DISubprogram(name: "BtlMove_Step", scope: !383, file: !383, line: 103, type: !1832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1832 = !DISubroutineType(types: !1833)
!1833 = !{null, !412, !5, !5, !5, !99, !99}
!1834 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !383, file: !383, line: 104, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1835 = !DISubprogram(name: "BtlInput_TestAction", scope: !383, file: !383, line: 113, type: !1801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1836 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !383, file: !383, line: 49, type: !1837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1837 = !DISubroutineType(types: !1838)
!1838 = !{!5, !412, !217}
!1839 = distinct !DISubprogram(name: "BtlAct_SuperWarpBeamHandler", scope: !383, file: !383, line: 775, type: !410, scopeLine: 775, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1840, keyInstructions: true)
!1840 = !{!1841, !1842, !1843, !1844, !1845, !1846, !1847, !1851, !1852, !1855, !1856, !1857, !1858, !1859, !1863, !1864, !1865}
!1841 = !DILocalVariable(name: "chr", arg: 1, scope: !1839, file: !383, line: 775, type: !412)
!1842 = !DILocalVariable(name: "phase", arg: 2, scope: !1839, file: !383, line: 775, type: !5)
!1843 = !DILocalVariable(name: "sub", scope: !1839, file: !383, line: 776, type: !1412)
!1844 = !DILocalVariable(name: "stage", scope: !1839, file: !383, line: 777, type: !1412)
!1845 = !DILocalVariable(name: "timer", scope: !1839, file: !383, line: 778, type: !1412)
!1846 = !DILocalVariable(name: "cls", scope: !1839, file: !383, line: 779, type: !5)
!1847 = !DILocalVariable(name: "__r2l54", scope: !1848, file: !383, line: 791, type: !5)
!1848 = distinct !DILexicalBlock(scope: !1849, file: !383, line: 791, column: 10)
!1849 = distinct !DILexicalBlock(scope: !1850, file: !383, line: 781, column: 21)
!1850 = distinct !DILexicalBlock(scope: !1839, file: !383, line: 781, column: 9)
!1851 = !DILocalVariable(name: "__r2l55", scope: !1848, file: !383, line: 791, type: !412)
!1852 = !DILocalVariable(name: "warped", scope: !1853, file: !383, line: 795, type: !5)
!1853 = distinct !DILexicalBlock(scope: !1854, file: !383, line: 794, column: 21)
!1854 = distinct !DILexicalBlock(scope: !1839, file: !383, line: 794, column: 9)
!1855 = !DILocalVariable(name: "obj", scope: !1853, file: !383, line: 796, type: !515)
!1856 = !DILocalVariable(name: "aim", scope: !1853, file: !383, line: 797, type: !5)
!1857 = !DILocalVariable(name: "event", scope: !1853, file: !383, line: 798, type: !99)
!1858 = !DILocalVariable(name: "frame", scope: !1853, file: !383, line: 799, type: !99)
!1859 = !DILocalVariable(name: "__r2l56", scope: !1860, file: !383, line: 924, type: !5)
!1860 = distinct !DILexicalBlock(scope: !1861, file: !383, line: 924, column: 14)
!1861 = distinct !DILexicalBlock(scope: !1862, file: !383, line: 923, column: 54)
!1862 = distinct !DILexicalBlock(scope: !1853, file: !383, line: 923, column: 13)
!1863 = !DILocalVariable(name: "__r2l57", scope: !1860, file: !383, line: 924, type: !7)
!1864 = !DILocalVariable(name: "__r2l58", scope: !1860, file: !383, line: 924, type: !7)
!1865 = !DILocalVariable(name: "__r2l59", scope: !1860, file: !383, line: 924, type: !412)
!1866 = !DILocation(line: 0, scope: !1839)
!1867 = !DILocation(line: 776, column: 33, scope: !1839, atomGroup: 1, atomRank: 3)
!1868 = !DILocation(line: 776, column: 32, scope: !1839, atomGroup: 1, atomRank: 2)
!1869 = !DILocation(line: 777, column: 35, scope: !1839, atomGroup: 2, atomRank: 3)
!1870 = !DILocation(line: 777, column: 34, scope: !1839, atomGroup: 2, atomRank: 2)
!1871 = !DILocation(line: 778, column: 35, scope: !1839, atomGroup: 3, atomRank: 3)
!1872 = !DILocation(line: 778, column: 34, scope: !1839, atomGroup: 3, atomRank: 2)
!1873 = !DILocation(line: 779, column: 15, scope: !1839, atomGroup: 4, atomRank: 2)
!1874 = !DILocation(line: 781, column: 15, scope: !1850, atomGroup: 5, atomRank: 1)
!1875 = !DILocation(line: 782, column: 34, scope: !1849)
!1876 = !DILocation(line: 782, column: 41, scope: !1849)
!1877 = !DILocation(line: 782, column: 9, scope: !1849)
!1878 = !DILocation(line: 783, column: 9, scope: !1849)
!1879 = !DILocation(line: 0, scope: !983, inlinedAt: !1880)
!1880 = distinct !DILocation(line: 784, column: 9, scope: !1849)
!1881 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !1880, atomGroup: 1, atomRank: 1)
!1882 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !1880)
!1883 = !DILocation(line: 785, column: 9, scope: !1849)
!1884 = !DILocation(line: 786, column: 9, scope: !1849)
!1885 = !DILocation(line: 787, column: 9, scope: !1849)
!1886 = !DILocation(line: 0, scope: !424, inlinedAt: !1887)
!1887 = distinct !DILocation(line: 788, column: 9, scope: !1849)
!1888 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !1887, atomGroup: 2, atomRank: 1)
!1889 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !1887)
!1890 = !DILocation(line: 0, scope: !434, inlinedAt: !1891)
!1891 = distinct !DILocation(line: 789, column: 9, scope: !1849)
!1892 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !1891, atomGroup: 5, atomRank: 1)
!1893 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !1891)
!1894 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !1891)
!1895 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !1891, atomGroup: 2, atomRank: 1)
!1896 = !DILocation(line: 0, scope: !409, inlinedAt: !1897)
!1897 = distinct !DILocation(line: 790, column: 9, scope: !1849)
!1898 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !1897, atomGroup: 2, atomRank: 1)
!1899 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !1897)
!1900 = !DILocation(line: 791, column: 35, scope: !1848, atomGroup: 6, atomRank: 2)
!1901 = !DILocation(line: 0, scope: !1848)
!1902 = !DILocation(line: 791, column: 95, scope: !1848)
!1903 = !DILocation(line: 792, column: 9, scope: !1849)
!1904 = !DILocation(line: 794, column: 15, scope: !1854, atomGroup: 8, atomRank: 1)
!1905 = !DILocation(line: 0, scope: !1853)
!1906 = !DILocation(line: 796, column: 44, scope: !1853, atomGroup: 10, atomRank: 3)
!1907 = !DILocation(line: 801, column: 13, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1853, file: !383, line: 801, column: 13)
!1909 = !DILocation(line: 801, column: 42, scope: !1908, atomGroup: 12, atomRank: 1)
!1910 = !DILocation(line: 804, column: 17, scope: !1853, atomGroup: 14, atomRank: 2)
!1911 = !DILocation(line: 804, column: 9, scope: !1853, atomGroup: 14, atomRank: 1)
!1912 = !DILocation(line: 809, column: 45, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1853, file: !383, line: 804, column: 37)
!1914 = !DILocation(line: 809, column: 59, scope: !1913)
!1915 = !DILocation(line: 809, column: 13, scope: !1913)
!1916 = !DILocation(line: 0, scope: !449, inlinedAt: !1917)
!1917 = distinct !DILocation(line: 810, column: 13, scope: !1913)
!1918 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !1917)
!1919 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !1917)
!1920 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !1917)
!1921 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !1917)
!1922 = !DILocation(line: 0, scope: !455, inlinedAt: !1917)
!1923 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !1917)
!1924 = !DILocation(line: 0, scope: !489, inlinedAt: !1925)
!1925 = distinct !DILocation(line: 811, column: 13, scope: !1913)
!1926 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !1925)
!1927 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !1925, atomGroup: 1, atomRank: 1)
!1928 = !DILocation(line: 812, column: 13, scope: !1913, atomGroup: 16, atomRank: 1)
!1929 = !DILocation(line: 816, column: 13, scope: !1913)
!1930 = !DILocation(line: 0, scope: !742, inlinedAt: !1931)
!1931 = distinct !DILocation(line: 817, column: 13, scope: !1913)
!1932 = !DILocation(line: 322, column: 5, scope: !742, inlinedAt: !1931)
!1933 = !DILocation(line: 0, scope: !749, inlinedAt: !1934)
!1934 = distinct !DILocation(line: 818, column: 13, scope: !1913)
!1935 = !DILocation(line: 327, column: 5, scope: !749, inlinedAt: !1934)
!1936 = !DILocation(line: 820, column: 21, scope: !1913, atomGroup: 18, atomRank: 2)
!1937 = !DILocation(line: 820, column: 13, scope: !1913, atomGroup: 18, atomRank: 1)
!1938 = !DILocation(line: 822, column: 17, scope: !1939)
!1939 = distinct !DILexicalBlock(scope: !1913, file: !383, line: 820, column: 29)
!1940 = !DILocation(line: 0, scope: !489, inlinedAt: !1941)
!1941 = distinct !DILocation(line: 823, column: 17, scope: !1939)
!1942 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !1941)
!1943 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !1941, atomGroup: 1, atomRank: 1)
!1944 = !DILocation(line: 824, column: 21, scope: !1945)
!1945 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 824, column: 21)
!1946 = !DILocation(line: 824, column: 21, scope: !1945, atomGroup: 19, atomRank: 2)
!1947 = !DILocation(line: 824, column: 21, scope: !1945, atomGroup: 19, atomRank: 1)
!1948 = !DILocation(line: 824, column: 30, scope: !1945, atomGroup: 20, atomRank: 2)
!1949 = !DILocation(line: 824, column: 30, scope: !1945, atomGroup: 20, atomRank: 1)
!1950 = !DILocation(line: 825, column: 21, scope: !1951)
!1951 = distinct !DILexicalBlock(scope: !1945, file: !383, line: 824, column: 37)
!1952 = !DILocation(line: 826, column: 17, scope: !1951)
!1953 = !DILocation(line: 827, column: 21, scope: !1954)
!1954 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 827, column: 21)
!1955 = !DILocation(line: 827, column: 21, scope: !1954, atomGroup: 21, atomRank: 2)
!1956 = !DILocation(line: 827, column: 21, scope: !1954, atomGroup: 21, atomRank: 1)
!1957 = !DILocation(line: 828, column: 21, scope: !1958)
!1958 = distinct !DILexicalBlock(scope: !1954, file: !383, line: 827, column: 50)
!1959 = !DILocation(line: 828, column: 21, scope: !1958, atomGroup: 22, atomRank: 2)
!1960 = !DILocation(line: 828, column: 21, scope: !1958, atomGroup: 22, atomRank: 1)
!1961 = !DILocation(line: 829, column: 26, scope: !1958, atomGroup: 23, atomRank: 1)
!1962 = !DILocation(line: 830, column: 28, scope: !1958, atomGroup: 24, atomRank: 1)
!1963 = !DILocation(line: 831, column: 21, scope: !1958)
!1964 = !DILocation(line: 832, column: 21, scope: !1958)
!1965 = !DILocation(line: 833, column: 17, scope: !1958)
!1966 = !DILocation(line: 836, column: 17, scope: !1939)
!1967 = !DILocation(line: 837, column: 21, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 837, column: 21)
!1969 = !DILocation(line: 837, column: 21, scope: !1968, atomGroup: 26, atomRank: 2)
!1970 = !DILocation(line: 837, column: 21, scope: !1968, atomGroup: 26, atomRank: 1)
!1971 = !DILocation(line: 837, column: 28, scope: !1968, atomGroup: 27, atomRank: 2)
!1972 = !DILocation(line: 837, column: 28, scope: !1968, atomGroup: 27, atomRank: 1)
!1973 = !DILocation(line: 838, column: 21, scope: !1974)
!1974 = distinct !DILexicalBlock(scope: !1968, file: !383, line: 837, column: 33)
!1975 = !DILocation(line: 840, column: 21, scope: !1976)
!1976 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 840, column: 21)
!1977 = !DILocation(line: 840, column: 26, scope: !1976, atomGroup: 28, atomRank: 2)
!1978 = !DILocation(line: 840, column: 26, scope: !1976, atomGroup: 28, atomRank: 1)
!1979 = !DILocation(line: 841, column: 21, scope: !1980)
!1980 = distinct !DILexicalBlock(scope: !1976, file: !383, line: 840, column: 32)
!1981 = !DILocation(line: 841, column: 21, scope: !1980, atomGroup: 29, atomRank: 2)
!1982 = !DILocation(line: 841, column: 21, scope: !1980, atomGroup: 29, atomRank: 1)
!1983 = !DILocation(line: 842, column: 26, scope: !1980, atomGroup: 30, atomRank: 1)
!1984 = !DILocation(line: 843, column: 17, scope: !1980)
!1985 = !DILocation(line: 846, column: 17, scope: !1939)
!1986 = !DILocation(line: 847, column: 17, scope: !1939)
!1987 = !DILocation(line: 848, column: 17, scope: !1939)
!1988 = !DILocation(line: 850, column: 17, scope: !1939)
!1989 = !DILocation(line: 851, column: 17, scope: !1939)
!1990 = !DILocation(line: 851, column: 17, scope: !1939, atomGroup: 33, atomRank: 2)
!1991 = !DILocation(line: 851, column: 17, scope: !1939, atomGroup: 33, atomRank: 1)
!1992 = !DILocation(line: 852, column: 22, scope: !1939, atomGroup: 34, atomRank: 1)
!1993 = !DILocation(line: 853, column: 17, scope: !1939, atomGroup: 35, atomRank: 1)
!1994 = !DILocation(line: 855, column: 17, scope: !1939)
!1995 = !DILocation(line: 856, column: 17, scope: !1939)
!1996 = !DILocation(line: 858, column: 17, scope: !1939)
!1997 = !DILocation(line: 858, column: 42, scope: !1939)
!1998 = !DILocation(line: 858, column: 44, scope: !1939)
!1999 = !DILocation(line: 858, column: 44, scope: !1939, atomGroup: 37, atomRank: 2)
!2000 = !DILocation(line: 858, column: 44, scope: !1939, atomGroup: 37, atomRank: 1)
!2001 = !DILocation(line: 859, column: 17, scope: !1939)
!2002 = !DILocation(line: 860, column: 17, scope: !1939)
!2003 = !DILocation(line: 861, column: 17, scope: !1939)
!2004 = !DILocation(line: 862, column: 17, scope: !1939)
!2005 = !DILocation(line: 863, column: 17, scope: !1939)
!2006 = !DILocation(line: 864, column: 17, scope: !1939)
!2007 = !DILocation(line: 865, column: 17, scope: !1939)
!2008 = !DILocation(line: 866, column: 17, scope: !1939)
!2009 = !DILocation(line: 867, column: 17, scope: !1939)
!2010 = !DILocation(line: 868, column: 17, scope: !1939)
!2011 = !DILocation(line: 869, column: 17, scope: !1939)
!2012 = !DILocation(line: 869, column: 17, scope: !1939, atomGroup: 38, atomRank: 2)
!2013 = !DILocation(line: 869, column: 17, scope: !1939, atomGroup: 38, atomRank: 1)
!2014 = !DILocation(line: 870, column: 22, scope: !1939, atomGroup: 39, atomRank: 1)
!2015 = !DILocation(line: 871, column: 17, scope: !1939, atomGroup: 40, atomRank: 1)
!2016 = !DILocation(line: 873, column: 17, scope: !1939)
!2017 = !DILocation(line: 874, column: 21, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 874, column: 21)
!2019 = !DILocation(line: 874, column: 21, scope: !2018, atomGroup: 41, atomRank: 2)
!2020 = !DILocation(line: 874, column: 21, scope: !2018, atomGroup: 41, atomRank: 1)
!2021 = !DILocation(line: 874, column: 28, scope: !2018, atomGroup: 42, atomRank: 2)
!2022 = !DILocation(line: 874, column: 28, scope: !2018, atomGroup: 42, atomRank: 1)
!2023 = !DILocation(line: 875, column: 21, scope: !2024)
!2024 = distinct !DILexicalBlock(scope: !2018, file: !383, line: 874, column: 34)
!2025 = !DILocation(line: 877, column: 21, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 877, column: 21)
!2027 = !DILocation(line: 876, column: 17, scope: !2024)
!2028 = !DILocation(line: 877, column: 26, scope: !2026, atomGroup: 43, atomRank: 2)
!2029 = !DILocation(line: 877, column: 26, scope: !2026, atomGroup: 43, atomRank: 1)
!2030 = !DILocation(line: 878, column: 21, scope: !2031)
!2031 = distinct !DILexicalBlock(scope: !2026, file: !383, line: 877, column: 31)
!2032 = !DILocation(line: 880, column: 21, scope: !2033)
!2033 = distinct !DILexicalBlock(scope: !1939, file: !383, line: 880, column: 21)
!2034 = !DILocation(line: 879, column: 17, scope: !2031)
!2035 = !DILocation(line: 880, column: 26, scope: !2033, atomGroup: 44, atomRank: 2)
!2036 = !DILocation(line: 880, column: 26, scope: !2033, atomGroup: 44, atomRank: 1)
!2037 = !DILocation(line: 881, column: 49, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2033, file: !383, line: 880, column: 32)
!2039 = !DILocation(line: 881, column: 63, scope: !2038)
!2040 = !DILocation(line: 881, column: 21, scope: !2038)
!2041 = !DILocation(line: 882, column: 17, scope: !2038)
!2042 = !DILocation(line: 889, column: 45, scope: !1913)
!2043 = !DILocation(line: 889, column: 59, scope: !1913)
!2044 = !DILocation(line: 889, column: 13, scope: !1913)
!2045 = !DILocation(line: 890, column: 13, scope: !1913)
!2046 = !DILocation(line: 0, scope: !756, inlinedAt: !2047)
!2047 = distinct !DILocation(line: 891, column: 13, scope: !1913)
!2048 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2047, atomGroup: 2, atomRank: 2)
!2049 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2047, atomGroup: 2, atomRank: 1)
!2050 = !DILocation(line: 0, scope: !763, inlinedAt: !2047)
!2051 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2047)
!2052 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2047)
!2053 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2047)
!2054 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2047, atomGroup: 11, atomRank: 2)
!2055 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2047)
!2056 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2047)
!2057 = !DILocation(line: 892, column: 21, scope: !1913, atomGroup: 47, atomRank: 3)
!2058 = !DILocation(line: 892, column: 21, scope: !1913, atomGroup: 47, atomRank: 2)
!2059 = !DILocation(line: 893, column: 21, scope: !1913, atomGroup: 48, atomRank: 2)
!2060 = !DILocation(line: 894, column: 31, scope: !2061)
!2061 = distinct !DILexicalBlock(scope: !1913, file: !383, line: 894, column: 17)
!2062 = !DILocation(line: 894, column: 23, scope: !2061, atomGroup: 49, atomRank: 2)
!2063 = !DILocation(line: 894, column: 23, scope: !2061, atomGroup: 49, atomRank: 1)
!2064 = !DILocation(line: 895, column: 17, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2061, file: !383, line: 894, column: 48)
!2066 = !DILocation(line: 896, column: 13, scope: !2065)
!2067 = !DILocation(line: 897, column: 23, scope: !2068, atomGroup: 50, atomRank: 2)
!2068 = distinct !DILexicalBlock(scope: !1913, file: !383, line: 897, column: 17)
!2069 = !DILocation(line: 897, column: 23, scope: !2068, atomGroup: 50, atomRank: 1)
!2070 = !DILocation(line: 899, column: 13, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !2068, file: !383, line: 897, column: 32)
!2072 = !DILocation(line: 904, column: 13, scope: !1913)
!2073 = !DILocation(line: 905, column: 13, scope: !1913)
!2074 = !DILocation(line: 0, scope: !756, inlinedAt: !2075)
!2075 = distinct !DILocation(line: 906, column: 13, scope: !1913)
!2076 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2075, atomGroup: 2, atomRank: 2)
!2077 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2075, atomGroup: 2, atomRank: 1)
!2078 = !DILocation(line: 0, scope: !763, inlinedAt: !2075)
!2079 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2075)
!2080 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2075)
!2081 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2075)
!2082 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2075, atomGroup: 11, atomRank: 2)
!2083 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2075)
!2084 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2075)
!2085 = !DILocation(line: 907, column: 17, scope: !2086)
!2086 = distinct !DILexicalBlock(scope: !1913, file: !383, line: 907, column: 17)
!2087 = !DILocation(line: 907, column: 17, scope: !2086, atomGroup: 53, atomRank: 2)
!2088 = !DILocation(line: 907, column: 17, scope: !2086, atomGroup: 53, atomRank: 1)
!2089 = !DILocation(line: 907, column: 26, scope: !2086, atomGroup: 54, atomRank: 2)
!2090 = !DILocation(line: 907, column: 26, scope: !2086, atomGroup: 54, atomRank: 1)
!2091 = !DILocation(line: 908, column: 17, scope: !2092)
!2092 = distinct !DILexicalBlock(scope: !2086, file: !383, line: 907, column: 33)
!2093 = !DILocation(line: 909, column: 13, scope: !2092)
!2094 = !DILocation(line: 910, column: 17, scope: !2095)
!2095 = distinct !DILexicalBlock(scope: !1913, file: !383, line: 910, column: 17)
!2096 = !DILocation(line: 910, column: 17, scope: !2095, atomGroup: 55, atomRank: 2)
!2097 = !DILocation(line: 910, column: 17, scope: !2095, atomGroup: 55, atomRank: 1)
!2098 = !DILocation(line: 911, column: 45, scope: !2099)
!2099 = distinct !DILexicalBlock(scope: !2095, file: !383, line: 910, column: 46)
!2100 = !DILocation(line: 911, column: 59, scope: !2099)
!2101 = !DILocation(line: 911, column: 17, scope: !2099)
!2102 = !DILocation(line: 912, column: 24, scope: !2099, atomGroup: 56, atomRank: 1)
!2103 = !DILocation(line: 913, column: 13, scope: !2099)
!2104 = !DILocation(line: 918, column: 17, scope: !2105)
!2105 = distinct !DILexicalBlock(scope: !1913, file: !383, line: 918, column: 17)
!2106 = !DILocation(line: 918, column: 17, scope: !2105, atomGroup: 58, atomRank: 2)
!2107 = !DILocation(line: 918, column: 17, scope: !2105, atomGroup: 58, atomRank: 1)
!2108 = !DILocation(line: 919, column: 17, scope: !2109)
!2109 = distinct !DILexicalBlock(scope: !2105, file: !383, line: 918, column: 42)
!2110 = !DILocation(line: 919, column: 30, scope: !2109, atomGroup: 59, atomRank: 1)
!2111 = !DILocation(line: 920, column: 13, scope: !2109)
!2112 = !DILocation(line: 923, column: 15, scope: !1862)
!2113 = !DILocation(line: 923, column: 43, scope: !1862)
!2114 = !DILocation(line: 923, column: 43, scope: !1862, atomGroup: 61, atomRank: 2)
!2115 = !DILocation(line: 923, column: 13, scope: !1862, atomGroup: 61, atomRank: 1)
!2116 = !DILocation(line: 0, scope: !1860)
!2117 = !DILocation(line: 924, column: 68, scope: !1860)
!2118 = !DILocation(line: 924, column: 87, scope: !1860, atomGroup: 63, atomRank: 2)
!2119 = !DILocation(line: 924, column: 118, scope: !1860)
!2120 = !DILocation(line: 924, column: 137, scope: !1860, atomGroup: 64, atomRank: 2)
!2121 = !DILocation(line: 924, column: 172, scope: !1860)
!2122 = !DILocation(line: 925, column: 9, scope: !1861)
!2123 = !DILocation(line: 926, column: 13, scope: !2124, atomGroup: 66, atomRank: 1)
!2124 = distinct !DILexicalBlock(scope: !1853, file: !383, line: 926, column: 13)
!2125 = !DILocation(line: 927, column: 17, scope: !2126, atomGroup: 67, atomRank: 2)
!2126 = distinct !DILexicalBlock(scope: !2127, file: !383, line: 927, column: 17)
!2127 = distinct !DILexicalBlock(scope: !2124, file: !383, line: 926, column: 22)
!2128 = !DILocation(line: 0, scope: !2126)
!2129 = !DILocation(line: 935, column: 9, scope: !1853)
!2130 = !DILocation(line: 936, column: 9, scope: !1853)
!2131 = !DILocation(line: 937, column: 13, scope: !2132)
!2132 = distinct !DILexicalBlock(scope: !1853, file: !383, line: 937, column: 13)
!2133 = !DILocation(line: 937, column: 13, scope: !2132, atomGroup: 68, atomRank: 2)
!2134 = !DILocation(line: 937, column: 13, scope: !2132, atomGroup: 68, atomRank: 1)
!2135 = !DILocation(line: 938, column: 13, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2132, file: !383, line: 937, column: 48)
!2137 = !DILocation(line: 939, column: 13, scope: !2136)
!2138 = !DILocation(line: 940, column: 13, scope: !2136)
!2139 = !DILocation(line: 941, column: 17, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2136, file: !383, line: 941, column: 17)
!2141 = !DILocation(line: 941, column: 17, scope: !2140, atomGroup: 69, atomRank: 2)
!2142 = !DILocation(line: 941, column: 17, scope: !2140, atomGroup: 69, atomRank: 1)
!2143 = !DILocation(line: 942, column: 17, scope: !2144)
!2144 = distinct !DILexicalBlock(scope: !2140, file: !383, line: 941, column: 50)
!2145 = !DILocation(line: 943, column: 17, scope: !2144)
!2146 = !DILocation(line: 944, column: 17, scope: !2144)
!2147 = !DILocation(line: 945, column: 13, scope: !2144)
!2148 = !DILocation(line: 949, column: 13, scope: !2149)
!2149 = distinct !DILexicalBlock(scope: !2150, file: !383, line: 949, column: 13)
!2150 = distinct !DILexicalBlock(scope: !2151, file: !383, line: 948, column: 21)
!2151 = distinct !DILexicalBlock(scope: !1839, file: !383, line: 948, column: 9)
!2152 = !DILocation(line: 949, column: 13, scope: !2149, atomGroup: 71, atomRank: 2)
!2153 = !DILocation(line: 949, column: 13, scope: !2149, atomGroup: 71, atomRank: 1)
!2154 = !DILocation(line: 0, scope: !1389, inlinedAt: !2155)
!2155 = distinct !DILocation(line: 950, column: 13, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !2149, file: !383, line: 949, column: 27)
!2157 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !2155)
!2158 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2155)
!2159 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2155, atomGroup: 1, atomRank: 2)
!2160 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2155, atomGroup: 1, atomRank: 1)
!2161 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !2155)
!2162 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !2155)
!2163 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !2155)
!2164 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !2155)
!2165 = !DILocation(line: 0, scope: !1395, inlinedAt: !2155)
!2166 = !DILocation(line: 951, column: 9, scope: !2156)
!2167 = !DILocation(line: 954, column: 9, scope: !2168)
!2168 = distinct !DILexicalBlock(scope: !2169, file: !383, line: 953, column: 21)
!2169 = distinct !DILexicalBlock(scope: !1839, file: !383, line: 953, column: 9)
!2170 = !DILocation(line: 955, column: 5, scope: !2168)
!2171 = !DILocation(line: 956, column: 1, scope: !1839, atomGroup: 73, atomRank: 1)
!2172 = !DISubprogram(name: "BtlMove_SnapToOpponent", scope: !383, file: !383, line: 106, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2173 = !DISubprogram(name: "BtlMove_WarpInFrontOfOpponent", scope: !383, file: !383, line: 105, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2174 = !DISubprogram(name: "BtlMove_SetDirection", scope: !383, file: !383, line: 102, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2175 = distinct !DISubprogram(name: "BtlAct_SuperLongBeamHandler", scope: !383, file: !383, line: 962, type: !410, scopeLine: 962, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2176, keyInstructions: true)
!2176 = !{!2177, !2178, !2179, !2180, !2181, !2185, !2186, !2189, !2193, !2194, !2195}
!2177 = !DILocalVariable(name: "chr", arg: 1, scope: !2175, file: !383, line: 962, type: !412)
!2178 = !DILocalVariable(name: "phase", arg: 2, scope: !2175, file: !383, line: 962, type: !5)
!2179 = !DILocalVariable(name: "timer", scope: !2175, file: !383, line: 963, type: !1412)
!2180 = !DILocalVariable(name: "cls", scope: !2175, file: !383, line: 964, type: !5)
!2181 = !DILocalVariable(name: "__r2l60", scope: !2182, file: !383, line: 976, type: !5)
!2182 = distinct !DILexicalBlock(scope: !2183, file: !383, line: 976, column: 10)
!2183 = distinct !DILexicalBlock(scope: !2184, file: !383, line: 966, column: 21)
!2184 = distinct !DILexicalBlock(scope: !2175, file: !383, line: 966, column: 9)
!2185 = !DILocalVariable(name: "__r2l61", scope: !2182, file: !383, line: 976, type: !412)
!2186 = !DILocalVariable(name: "aim", scope: !2187, file: !383, line: 980, type: !5)
!2187 = distinct !DILexicalBlock(scope: !2188, file: !383, line: 979, column: 21)
!2188 = distinct !DILexicalBlock(scope: !2175, file: !383, line: 979, column: 9)
!2189 = !DILocalVariable(name: "__r2l62", scope: !2190, file: !383, line: 1064, type: !5)
!2190 = distinct !DILexicalBlock(scope: !2191, file: !383, line: 1064, column: 14)
!2191 = distinct !DILexicalBlock(scope: !2192, file: !383, line: 1063, column: 54)
!2192 = distinct !DILexicalBlock(scope: !2187, file: !383, line: 1063, column: 13)
!2193 = !DILocalVariable(name: "__r2l63", scope: !2190, file: !383, line: 1064, type: !7)
!2194 = !DILocalVariable(name: "__r2l64", scope: !2190, file: !383, line: 1064, type: !7)
!2195 = !DILocalVariable(name: "__r2l65", scope: !2190, file: !383, line: 1064, type: !412)
!2196 = !DILocation(line: 0, scope: !2175)
!2197 = !DILocation(line: 963, column: 35, scope: !2175, atomGroup: 1, atomRank: 3)
!2198 = !DILocation(line: 963, column: 34, scope: !2175, atomGroup: 1, atomRank: 2)
!2199 = !DILocation(line: 964, column: 15, scope: !2175, atomGroup: 2, atomRank: 2)
!2200 = !DILocation(line: 966, column: 15, scope: !2184, atomGroup: 3, atomRank: 1)
!2201 = !DILocation(line: 967, column: 34, scope: !2183)
!2202 = !DILocation(line: 967, column: 41, scope: !2183)
!2203 = !DILocation(line: 967, column: 9, scope: !2183)
!2204 = !DILocation(line: 968, column: 9, scope: !2183)
!2205 = !DILocation(line: 0, scope: !983, inlinedAt: !2206)
!2206 = distinct !DILocation(line: 969, column: 9, scope: !2183)
!2207 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !2206, atomGroup: 1, atomRank: 1)
!2208 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !2206)
!2209 = !DILocation(line: 970, column: 9, scope: !2183)
!2210 = !DILocation(line: 971, column: 9, scope: !2183)
!2211 = !DILocation(line: 972, column: 9, scope: !2183)
!2212 = !DILocation(line: 0, scope: !424, inlinedAt: !2213)
!2213 = distinct !DILocation(line: 973, column: 9, scope: !2183)
!2214 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !2213, atomGroup: 2, atomRank: 1)
!2215 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !2213)
!2216 = !DILocation(line: 0, scope: !434, inlinedAt: !2217)
!2217 = distinct !DILocation(line: 974, column: 9, scope: !2183)
!2218 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !2217, atomGroup: 5, atomRank: 1)
!2219 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !2217)
!2220 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !2217)
!2221 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !2217, atomGroup: 2, atomRank: 1)
!2222 = !DILocation(line: 0, scope: !409, inlinedAt: !2223)
!2223 = distinct !DILocation(line: 975, column: 9, scope: !2183)
!2224 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !2223, atomGroup: 2, atomRank: 1)
!2225 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !2223)
!2226 = !DILocation(line: 976, column: 35, scope: !2182, atomGroup: 4, atomRank: 2)
!2227 = !DILocation(line: 0, scope: !2182)
!2228 = !DILocation(line: 976, column: 95, scope: !2182)
!2229 = !DILocation(line: 977, column: 9, scope: !2183)
!2230 = !DILocation(line: 979, column: 15, scope: !2188, atomGroup: 6, atomRank: 1)
!2231 = !DILocation(line: 0, scope: !2187)
!2232 = !DILocation(line: 982, column: 13, scope: !2233)
!2233 = distinct !DILexicalBlock(scope: !2187, file: !383, line: 982, column: 13)
!2234 = !DILocation(line: 982, column: 42, scope: !2233, atomGroup: 8, atomRank: 1)
!2235 = !DILocation(line: 985, column: 17, scope: !2187, atomGroup: 10, atomRank: 2)
!2236 = !DILocation(line: 985, column: 9, scope: !2187, atomGroup: 10, atomRank: 1)
!2237 = !DILocation(line: 990, column: 45, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2187, file: !383, line: 985, column: 37)
!2239 = !DILocation(line: 990, column: 59, scope: !2238)
!2240 = !DILocation(line: 990, column: 13, scope: !2238)
!2241 = !DILocation(line: 0, scope: !449, inlinedAt: !2242)
!2242 = distinct !DILocation(line: 991, column: 13, scope: !2238)
!2243 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !2242)
!2244 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !2242)
!2245 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !2242)
!2246 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !2242)
!2247 = !DILocation(line: 0, scope: !455, inlinedAt: !2242)
!2248 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !2242)
!2249 = !DILocation(line: 0, scope: !489, inlinedAt: !2250)
!2250 = distinct !DILocation(line: 992, column: 13, scope: !2238)
!2251 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2250)
!2252 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2250, atomGroup: 1, atomRank: 1)
!2253 = !DILocation(line: 993, column: 13, scope: !2238, atomGroup: 12, atomRank: 1)
!2254 = !DILocation(line: 998, column: 13, scope: !2238)
!2255 = !DILocation(line: 0, scope: !449, inlinedAt: !2256)
!2256 = distinct !DILocation(line: 999, column: 13, scope: !2238)
!2257 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !2256)
!2258 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !2256)
!2259 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !2256)
!2260 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !2256)
!2261 = !DILocation(line: 0, scope: !455, inlinedAt: !2256)
!2262 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !2256)
!2263 = !DILocation(line: 0, scope: !489, inlinedAt: !2264)
!2264 = distinct !DILocation(line: 1000, column: 13, scope: !2238)
!2265 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2264)
!2266 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2264, atomGroup: 1, atomRank: 1)
!2267 = !DILocation(line: 0, scope: !742, inlinedAt: !2268)
!2268 = distinct !DILocation(line: 1001, column: 13, scope: !2238)
!2269 = !DILocation(line: 322, column: 5, scope: !742, inlinedAt: !2268)
!2270 = !DILocation(line: 0, scope: !749, inlinedAt: !2271)
!2271 = distinct !DILocation(line: 1002, column: 13, scope: !2238)
!2272 = !DILocation(line: 327, column: 5, scope: !749, inlinedAt: !2271)
!2273 = !DILocation(line: 1003, column: 17, scope: !2274)
!2274 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1003, column: 17)
!2275 = !DILocation(line: 1003, column: 17, scope: !2274, atomGroup: 14, atomRank: 2)
!2276 = !DILocation(line: 1003, column: 17, scope: !2274, atomGroup: 14, atomRank: 1)
!2277 = !DILocation(line: 1003, column: 26, scope: !2274, atomGroup: 15, atomRank: 2)
!2278 = !DILocation(line: 1003, column: 26, scope: !2274, atomGroup: 15, atomRank: 1)
!2279 = !DILocation(line: 1004, column: 17, scope: !2280)
!2280 = distinct !DILexicalBlock(scope: !2274, file: !383, line: 1003, column: 33)
!2281 = !DILocation(line: 1005, column: 13, scope: !2280)
!2282 = !DILocation(line: 1006, column: 17, scope: !2283)
!2283 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1006, column: 17)
!2284 = !DILocation(line: 1006, column: 17, scope: !2283, atomGroup: 16, atomRank: 2)
!2285 = !DILocation(line: 1006, column: 17, scope: !2283, atomGroup: 16, atomRank: 1)
!2286 = !DILocation(line: 1007, column: 45, scope: !2287)
!2287 = distinct !DILexicalBlock(scope: !2283, file: !383, line: 1006, column: 46)
!2288 = !DILocation(line: 1007, column: 59, scope: !2287)
!2289 = !DILocation(line: 1007, column: 17, scope: !2287)
!2290 = !DILocation(line: 1008, column: 24, scope: !2287, atomGroup: 17, atomRank: 1)
!2291 = !DILocation(line: 1009, column: 13, scope: !2287)
!2292 = !DILocation(line: 1014, column: 45, scope: !2238)
!2293 = !DILocation(line: 1014, column: 59, scope: !2238)
!2294 = !DILocation(line: 1014, column: 13, scope: !2238)
!2295 = !DILocation(line: 0, scope: !449, inlinedAt: !2296)
!2296 = distinct !DILocation(line: 1015, column: 13, scope: !2238)
!2297 = !DILocation(line: 0, scope: !455, inlinedAt: !2296)
!2298 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !2296)
!2299 = !DILocation(line: 1016, column: 13, scope: !2238)
!2300 = !DILocation(line: 0, scope: !756, inlinedAt: !2301)
!2301 = distinct !DILocation(line: 1017, column: 13, scope: !2238)
!2302 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2301, atomGroup: 2, atomRank: 2)
!2303 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2301, atomGroup: 2, atomRank: 1)
!2304 = !DILocation(line: 0, scope: !763, inlinedAt: !2301)
!2305 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2301)
!2306 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2301)
!2307 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2301)
!2308 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2301, atomGroup: 11, atomRank: 2)
!2309 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2301)
!2310 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2301)
!2311 = !DILocation(line: 0, scope: !489, inlinedAt: !2312)
!2312 = distinct !DILocation(line: 1018, column: 13, scope: !2238)
!2313 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2312)
!2314 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2312, atomGroup: 1, atomRank: 1)
!2315 = !DILocation(line: 1019, column: 17, scope: !2316)
!2316 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1019, column: 17)
!2317 = !DILocation(line: 1019, column: 17, scope: !2316, atomGroup: 19, atomRank: 2)
!2318 = !DILocation(line: 1019, column: 17, scope: !2316, atomGroup: 19, atomRank: 1)
!2319 = !DILocation(line: 1020, column: 17, scope: !2320)
!2320 = distinct !DILexicalBlock(scope: !2316, file: !383, line: 1019, column: 37)
!2321 = !DILocation(line: 1021, column: 13, scope: !2320)
!2322 = !DILocation(line: 1026, column: 13, scope: !2238)
!2323 = !DILocation(line: 0, scope: !449, inlinedAt: !2324)
!2324 = distinct !DILocation(line: 1027, column: 13, scope: !2238)
!2325 = !DILocation(line: 0, scope: !455, inlinedAt: !2324)
!2326 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !2324)
!2327 = !DILocation(line: 1028, column: 13, scope: !2238)
!2328 = !DILocation(line: 0, scope: !756, inlinedAt: !2329)
!2329 = distinct !DILocation(line: 1029, column: 13, scope: !2238)
!2330 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2329, atomGroup: 2, atomRank: 2)
!2331 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2329, atomGroup: 2, atomRank: 1)
!2332 = !DILocation(line: 0, scope: !763, inlinedAt: !2329)
!2333 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2329)
!2334 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2329)
!2335 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2329)
!2336 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2329, atomGroup: 11, atomRank: 2)
!2337 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2329)
!2338 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2329)
!2339 = !DILocation(line: 1030, column: 17, scope: !2340)
!2340 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1030, column: 17)
!2341 = !DILocation(line: 1030, column: 17, scope: !2340, atomGroup: 21, atomRank: 2)
!2342 = !DILocation(line: 1030, column: 17, scope: !2340, atomGroup: 21, atomRank: 1)
!2343 = !DILocation(line: 1030, column: 26, scope: !2340, atomGroup: 22, atomRank: 2)
!2344 = !DILocation(line: 1030, column: 26, scope: !2340, atomGroup: 22, atomRank: 1)
!2345 = !DILocation(line: 1031, column: 17, scope: !2346)
!2346 = distinct !DILexicalBlock(scope: !2340, file: !383, line: 1030, column: 33)
!2347 = !DILocation(line: 1032, column: 13, scope: !2346)
!2348 = !DILocation(line: 1033, column: 17, scope: !2349)
!2349 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1033, column: 17)
!2350 = !DILocation(line: 1033, column: 17, scope: !2349, atomGroup: 23, atomRank: 2)
!2351 = !DILocation(line: 1033, column: 17, scope: !2349, atomGroup: 23, atomRank: 1)
!2352 = !DILocation(line: 1034, column: 45, scope: !2353)
!2353 = distinct !DILexicalBlock(scope: !2349, file: !383, line: 1033, column: 46)
!2354 = !DILocation(line: 1034, column: 59, scope: !2353)
!2355 = !DILocation(line: 1034, column: 17, scope: !2353)
!2356 = !DILocation(line: 1035, column: 24, scope: !2353, atomGroup: 24, atomRank: 1)
!2357 = !DILocation(line: 1036, column: 13, scope: !2353)
!2358 = !DILocation(line: 1041, column: 45, scope: !2238)
!2359 = !DILocation(line: 1041, column: 59, scope: !2238)
!2360 = !DILocation(line: 1041, column: 13, scope: !2238)
!2361 = !DILocation(line: 1042, column: 13, scope: !2238, atomGroup: 26, atomRank: 1)
!2362 = !DILocation(line: 1046, column: 13, scope: !2238)
!2363 = !DILocation(line: 1047, column: 17, scope: !2364)
!2364 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1047, column: 17)
!2365 = !DILocation(line: 1047, column: 17, scope: !2364, atomGroup: 27, atomRank: 2)
!2366 = !DILocation(line: 1047, column: 17, scope: !2364, atomGroup: 27, atomRank: 1)
!2367 = !DILocation(line: 1047, column: 26, scope: !2364, atomGroup: 28, atomRank: 2)
!2368 = !DILocation(line: 1047, column: 26, scope: !2364, atomGroup: 28, atomRank: 1)
!2369 = !DILocation(line: 1048, column: 17, scope: !2370)
!2370 = distinct !DILexicalBlock(scope: !2364, file: !383, line: 1047, column: 33)
!2371 = !DILocation(line: 1049, column: 13, scope: !2370)
!2372 = !DILocation(line: 1050, column: 17, scope: !2373)
!2373 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1050, column: 17)
!2374 = !DILocation(line: 1050, column: 17, scope: !2373, atomGroup: 29, atomRank: 2)
!2375 = !DILocation(line: 1050, column: 17, scope: !2373, atomGroup: 29, atomRank: 1)
!2376 = !DILocation(line: 1051, column: 45, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2373, file: !383, line: 1050, column: 46)
!2378 = !DILocation(line: 1051, column: 59, scope: !2377)
!2379 = !DILocation(line: 1051, column: 17, scope: !2377)
!2380 = !DILocation(line: 1052, column: 24, scope: !2377, atomGroup: 30, atomRank: 1)
!2381 = !DILocation(line: 1053, column: 13, scope: !2377)
!2382 = !DILocation(line: 1058, column: 17, scope: !2383)
!2383 = distinct !DILexicalBlock(scope: !2238, file: !383, line: 1058, column: 17)
!2384 = !DILocation(line: 1058, column: 17, scope: !2383, atomGroup: 32, atomRank: 2)
!2385 = !DILocation(line: 1058, column: 17, scope: !2383, atomGroup: 32, atomRank: 1)
!2386 = !DILocation(line: 1059, column: 17, scope: !2387)
!2387 = distinct !DILexicalBlock(scope: !2383, file: !383, line: 1058, column: 42)
!2388 = !DILocation(line: 1059, column: 30, scope: !2387, atomGroup: 33, atomRank: 1)
!2389 = !DILocation(line: 1060, column: 13, scope: !2387)
!2390 = !DILocation(line: 1063, column: 15, scope: !2192)
!2391 = !DILocation(line: 1063, column: 43, scope: !2192)
!2392 = !DILocation(line: 1063, column: 43, scope: !2192, atomGroup: 35, atomRank: 2)
!2393 = !DILocation(line: 1063, column: 13, scope: !2192, atomGroup: 35, atomRank: 1)
!2394 = !DILocation(line: 0, scope: !2190)
!2395 = !DILocation(line: 1064, column: 68, scope: !2190)
!2396 = !DILocation(line: 1064, column: 87, scope: !2190, atomGroup: 37, atomRank: 2)
!2397 = !DILocation(line: 1064, column: 118, scope: !2190)
!2398 = !DILocation(line: 1064, column: 137, scope: !2190, atomGroup: 38, atomRank: 2)
!2399 = !DILocation(line: 1064, column: 172, scope: !2190)
!2400 = !DILocation(line: 1065, column: 9, scope: !2191)
!2401 = !DILocation(line: 1066, column: 13, scope: !2402, atomGroup: 40, atomRank: 2)
!2402 = distinct !DILexicalBlock(scope: !2187, file: !383, line: 1066, column: 13)
!2403 = !DILocation(line: 0, scope: !2402)
!2404 = !DILocation(line: 1073, column: 9, scope: !2187)
!2405 = !DILocation(line: 1074, column: 9, scope: !2187)
!2406 = !DILocation(line: 1075, column: 13, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2187, file: !383, line: 1075, column: 13)
!2408 = !DILocation(line: 1075, column: 13, scope: !2407, atomGroup: 41, atomRank: 2)
!2409 = !DILocation(line: 1075, column: 13, scope: !2407, atomGroup: 41, atomRank: 1)
!2410 = !DILocation(line: 1076, column: 13, scope: !2411)
!2411 = distinct !DILexicalBlock(scope: !2407, file: !383, line: 1075, column: 48)
!2412 = !DILocation(line: 1077, column: 13, scope: !2411)
!2413 = !DILocation(line: 1078, column: 13, scope: !2411)
!2414 = !DILocation(line: 1079, column: 17, scope: !2415)
!2415 = distinct !DILexicalBlock(scope: !2411, file: !383, line: 1079, column: 17)
!2416 = !DILocation(line: 1079, column: 17, scope: !2415, atomGroup: 42, atomRank: 2)
!2417 = !DILocation(line: 1079, column: 17, scope: !2415, atomGroup: 42, atomRank: 1)
!2418 = !DILocation(line: 1080, column: 17, scope: !2419)
!2419 = distinct !DILexicalBlock(scope: !2415, file: !383, line: 1079, column: 50)
!2420 = !DILocation(line: 1081, column: 17, scope: !2419)
!2421 = !DILocation(line: 1082, column: 17, scope: !2419)
!2422 = !DILocation(line: 1083, column: 13, scope: !2419)
!2423 = !DILocation(line: 1087, column: 13, scope: !2424)
!2424 = distinct !DILexicalBlock(scope: !2425, file: !383, line: 1087, column: 13)
!2425 = distinct !DILexicalBlock(scope: !2426, file: !383, line: 1086, column: 21)
!2426 = distinct !DILexicalBlock(scope: !2175, file: !383, line: 1086, column: 9)
!2427 = !DILocation(line: 1087, column: 13, scope: !2424, atomGroup: 44, atomRank: 2)
!2428 = !DILocation(line: 1087, column: 13, scope: !2424, atomGroup: 44, atomRank: 1)
!2429 = !DILocation(line: 0, scope: !1389, inlinedAt: !2430)
!2430 = distinct !DILocation(line: 1088, column: 13, scope: !2431)
!2431 = distinct !DILexicalBlock(scope: !2424, file: !383, line: 1087, column: 27)
!2432 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !2430)
!2433 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2430)
!2434 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2430, atomGroup: 1, atomRank: 2)
!2435 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2430, atomGroup: 1, atomRank: 1)
!2436 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !2430)
!2437 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !2430)
!2438 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !2430)
!2439 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !2430)
!2440 = !DILocation(line: 0, scope: !1395, inlinedAt: !2430)
!2441 = !DILocation(line: 1089, column: 9, scope: !2431)
!2442 = !DILocation(line: 1092, column: 9, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2444, file: !383, line: 1091, column: 21)
!2444 = distinct !DILexicalBlock(scope: !2175, file: !383, line: 1091, column: 9)
!2445 = !DILocation(line: 1093, column: 5, scope: !2443)
!2446 = !DILocation(line: 1094, column: 1, scope: !2175, atomGroup: 46, atomRank: 1)
!2447 = distinct !DISubprogram(name: "BtlAct_SuperChargeHandler", scope: !383, file: !383, line: 1101, type: !410, scopeLine: 1101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2448, keyInstructions: true)
!2448 = !{!2449, !2450, !2451, !2452, !2453, !2457, !2458, !2461, !2462, !2463, !2466, !2470, !2471, !2472}
!2449 = !DILocalVariable(name: "chr", arg: 1, scope: !2447, file: !383, line: 1101, type: !412)
!2450 = !DILocalVariable(name: "phase", arg: 2, scope: !2447, file: !383, line: 1101, type: !5)
!2451 = !DILocalVariable(name: "timer", scope: !2447, file: !383, line: 1102, type: !1412)
!2452 = !DILocalVariable(name: "cls", scope: !2447, file: !383, line: 1103, type: !5)
!2453 = !DILocalVariable(name: "__r2l66", scope: !2454, file: !383, line: 1111, type: !5)
!2454 = distinct !DILexicalBlock(scope: !2455, file: !383, line: 1111, column: 10)
!2455 = distinct !DILexicalBlock(scope: !2456, file: !383, line: 1105, column: 21)
!2456 = distinct !DILexicalBlock(scope: !2447, file: !383, line: 1105, column: 9)
!2457 = !DILocalVariable(name: "__r2l67", scope: !2454, file: !383, line: 1111, type: !412)
!2458 = !DILocalVariable(name: "obj", scope: !2459, file: !383, line: 1114, type: !515)
!2459 = distinct !DILexicalBlock(scope: !2460, file: !383, line: 1113, column: 21)
!2460 = distinct !DILexicalBlock(scope: !2447, file: !383, line: 1113, column: 9)
!2461 = !DILocalVariable(name: "limit", scope: !2459, file: !383, line: 1115, type: !5)
!2462 = !DILocalVariable(name: "aim", scope: !2459, file: !383, line: 1116, type: !5)
!2463 = !DILocalVariable(name: "gate", scope: !2464, file: !383, line: 1157, type: !7)
!2464 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1157, column: 13)
!2465 = distinct !DILexicalBlock(scope: !2459, file: !383, line: 1121, column: 37)
!2466 = !DILocalVariable(name: "__r2l68", scope: !2467, file: !383, line: 1200, type: !5)
!2467 = distinct !DILexicalBlock(scope: !2468, file: !383, line: 1200, column: 14)
!2468 = distinct !DILexicalBlock(scope: !2469, file: !383, line: 1199, column: 54)
!2469 = distinct !DILexicalBlock(scope: !2459, file: !383, line: 1199, column: 13)
!2470 = !DILocalVariable(name: "__r2l69", scope: !2467, file: !383, line: 1200, type: !7)
!2471 = !DILocalVariable(name: "__r2l70", scope: !2467, file: !383, line: 1200, type: !7)
!2472 = !DILocalVariable(name: "__r2l71", scope: !2467, file: !383, line: 1200, type: !412)
!2473 = !DILocation(line: 0, scope: !2447)
!2474 = !DILocation(line: 1102, column: 40, scope: !2447)
!2475 = !DILocation(line: 1102, column: 35, scope: !2447, atomGroup: 1, atomRank: 3)
!2476 = !DILocation(line: 1102, column: 34, scope: !2447, atomGroup: 1, atomRank: 2)
!2477 = !DILocation(line: 1103, column: 15, scope: !2447, atomGroup: 2, atomRank: 2)
!2478 = !DILocation(line: 1105, column: 15, scope: !2456, atomGroup: 3, atomRank: 1)
!2479 = !DILocation(line: 1106, column: 34, scope: !2455)
!2480 = !DILocation(line: 1106, column: 41, scope: !2455)
!2481 = !DILocation(line: 1106, column: 9, scope: !2455)
!2482 = !DILocation(line: 1107, column: 9, scope: !2455)
!2483 = !DILocation(line: 0, scope: !983, inlinedAt: !2484)
!2484 = distinct !DILocation(line: 1108, column: 9, scope: !2455)
!2485 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !2484, atomGroup: 1, atomRank: 1)
!2486 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !2484)
!2487 = !DILocation(line: 0, scope: !424, inlinedAt: !2488)
!2488 = distinct !DILocation(line: 1109, column: 9, scope: !2455)
!2489 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !2488, atomGroup: 2, atomRank: 1)
!2490 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !2488)
!2491 = !DILocation(line: 0, scope: !434, inlinedAt: !2492)
!2492 = distinct !DILocation(line: 1110, column: 9, scope: !2455)
!2493 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !2492, atomGroup: 5, atomRank: 1)
!2494 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !2492)
!2495 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !2492)
!2496 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !2492, atomGroup: 2, atomRank: 1)
!2497 = !DILocation(line: 1111, column: 35, scope: !2454, atomGroup: 4, atomRank: 2)
!2498 = !DILocation(line: 0, scope: !2454)
!2499 = !DILocation(line: 1111, column: 95, scope: !2454)
!2500 = !DILocation(line: 1113, column: 15, scope: !2460, atomGroup: 6, atomRank: 1)
!2501 = !DILocation(line: 1114, column: 44, scope: !2459, atomGroup: 7, atomRank: 3)
!2502 = !DILocation(line: 0, scope: !2459)
!2503 = !DILocation(line: 1115, column: 21, scope: !2459, atomGroup: 8, atomRank: 2)
!2504 = !DILocation(line: 1118, column: 13, scope: !2505)
!2505 = distinct !DILexicalBlock(scope: !2459, file: !383, line: 1118, column: 13)
!2506 = !DILocation(line: 1118, column: 42, scope: !2505, atomGroup: 10, atomRank: 1)
!2507 = !DILocation(line: 1121, column: 17, scope: !2459, atomGroup: 12, atomRank: 2)
!2508 = !DILocation(line: 1121, column: 9, scope: !2459, atomGroup: 12, atomRank: 1)
!2509 = !DILocation(line: 1126, column: 45, scope: !2465)
!2510 = !DILocation(line: 1126, column: 59, scope: !2465)
!2511 = !DILocation(line: 1126, column: 13, scope: !2465)
!2512 = !DILocation(line: 0, scope: !489, inlinedAt: !2513)
!2513 = distinct !DILocation(line: 1127, column: 13, scope: !2465)
!2514 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2513)
!2515 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2513, atomGroup: 1, atomRank: 1)
!2516 = !DILocation(line: 1128, column: 13, scope: !2465)
!2517 = !DILocation(line: 1129, column: 13, scope: !2465, atomGroup: 14, atomRank: 1)
!2518 = !DILocation(line: 1133, column: 13, scope: !2465)
!2519 = !DILocation(line: 0, scope: !742, inlinedAt: !2520)
!2520 = distinct !DILocation(line: 1134, column: 13, scope: !2465)
!2521 = !DILocation(line: 322, column: 5, scope: !742, inlinedAt: !2520)
!2522 = !DILocation(line: 0, scope: !749, inlinedAt: !2523)
!2523 = distinct !DILocation(line: 1135, column: 13, scope: !2465)
!2524 = !DILocation(line: 327, column: 5, scope: !749, inlinedAt: !2523)
!2525 = !DILocation(line: 0, scope: !489, inlinedAt: !2526)
!2526 = distinct !DILocation(line: 1137, column: 13, scope: !2465)
!2527 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2526)
!2528 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2526, atomGroup: 1, atomRank: 1)
!2529 = !DILocation(line: 1138, column: 13, scope: !2465)
!2530 = !DILocation(line: 1139, column: 17, scope: !2531)
!2531 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1139, column: 17)
!2532 = !DILocation(line: 1139, column: 17, scope: !2531, atomGroup: 16, atomRank: 2)
!2533 = !DILocation(line: 1139, column: 17, scope: !2531, atomGroup: 16, atomRank: 1)
!2534 = !DILocation(line: 1139, column: 26, scope: !2531, atomGroup: 17, atomRank: 2)
!2535 = !DILocation(line: 1139, column: 26, scope: !2531, atomGroup: 17, atomRank: 1)
!2536 = !DILocation(line: 1140, column: 30, scope: !2537)
!2537 = distinct !DILexicalBlock(scope: !2531, file: !383, line: 1139, column: 36)
!2538 = !DILocation(line: 1140, column: 30, scope: !2537, atomGroup: 18, atomRank: 2)
!2539 = !DILocation(line: 1140, column: 30, scope: !2537, atomGroup: 18, atomRank: 1)
!2540 = !DILocation(line: 1141, column: 13, scope: !2537)
!2541 = !DILocation(line: 1142, column: 27, scope: !2465)
!2542 = !DILocation(line: 1142, column: 34, scope: !2465)
!2543 = !DILocation(line: 1142, column: 52, scope: !2465)
!2544 = !DILocation(line: 1142, column: 50, scope: !2465, atomGroup: 19, atomRank: 2)
!2545 = !DILocation(line: 1142, column: 18, scope: !2465)
!2546 = !DILocation(line: 1142, column: 25, scope: !2465, atomGroup: 19, atomRank: 1)
!2547 = !DILocation(line: 1143, column: 17, scope: !2548)
!2548 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1143, column: 17)
!2549 = !DILocation(line: 1143, column: 17, scope: !2548, atomGroup: 20, atomRank: 2)
!2550 = !DILocation(line: 0, scope: !2465)
!2551 = !DILocation(line: 1143, column: 17, scope: !2548, atomGroup: 20, atomRank: 1)
!2552 = !DILocation(line: 1144, column: 29, scope: !2553, atomGroup: 21, atomRank: 2)
!2553 = distinct !DILexicalBlock(scope: !2548, file: !383, line: 1143, column: 50)
!2554 = !DILocation(line: 1144, column: 29, scope: !2553, atomGroup: 21, atomRank: 1)
!2555 = !DILocation(line: 1145, column: 13, scope: !2553)
!2556 = !DILocation(line: 1146, column: 22, scope: !2557)
!2557 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1146, column: 17)
!2558 = !DILocation(line: 1146, column: 29, scope: !2557, atomGroup: 22, atomRank: 2)
!2559 = !DILocation(line: 1146, column: 29, scope: !2557, atomGroup: 22, atomRank: 1)
!2560 = !DILocation(line: 1147, column: 29, scope: !2561, atomGroup: 23, atomRank: 1)
!2561 = distinct !DILexicalBlock(scope: !2557, file: !383, line: 1146, column: 47)
!2562 = !DILocation(line: 1148, column: 17, scope: !2561)
!2563 = !DILocation(line: 1149, column: 26, scope: !2564)
!2564 = distinct !DILexicalBlock(scope: !2561, file: !383, line: 1149, column: 21)
!2565 = !DILocation(line: 1149, column: 37, scope: !2564, atomGroup: 24, atomRank: 2)
!2566 = !DILocation(line: 1149, column: 37, scope: !2564, atomGroup: 24, atomRank: 1)
!2567 = !DILocation(line: 1150, column: 21, scope: !2568)
!2568 = distinct !DILexicalBlock(scope: !2564, file: !383, line: 1149, column: 43)
!2569 = !DILocation(line: 1151, column: 21, scope: !2568)
!2570 = !DILocation(line: 1152, column: 21, scope: !2568)
!2571 = !DILocation(line: 1154, column: 32, scope: !2561)
!2572 = !DILocation(line: 1153, column: 17, scope: !2568)
!2573 = !DILocation(line: 1154, column: 32, scope: !2561, atomGroup: 25, atomRank: 2)
!2574 = !DILocation(line: 1154, column: 32, scope: !2561, atomGroup: 25, atomRank: 1)
!2575 = !DILocation(line: 1155, column: 13, scope: !2561)
!2576 = !DILocation(line: 1157, column: 94, scope: !2464)
!2577 = !DILocation(line: 1157, column: 64, scope: !2464, atomGroup: 26, atomRank: 2)
!2578 = !DILocation(line: 0, scope: !2464)
!2579 = !DILocation(line: 1158, column: 21, scope: !2580, atomGroup: 27, atomRank: 1)
!2580 = distinct !DILexicalBlock(scope: !2464, file: !383, line: 1158, column: 17)
!2581 = !DILocation(line: 1158, column: 32, scope: !2582, atomGroup: 28, atomRank: 1)
!2582 = distinct !DILexicalBlock(scope: !2580, file: !383, line: 1158, column: 25)
!2583 = !DILocation(line: 1158, column: 47, scope: !2582)
!2584 = !DILocation(line: 1158, column: 47, scope: !2582, atomGroup: 29, atomRank: 2)
!2585 = !DILocation(line: 1158, column: 47, scope: !2582, atomGroup: 29, atomRank: 1)
!2586 = !DILocation(line: 1161, column: 30, scope: !2587, atomGroup: 33, atomRank: 1)
!2587 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1161, column: 17)
!2588 = !DILocation(line: 1159, column: 43, scope: !2589)
!2589 = distinct !DILexicalBlock(scope: !2590, file: !383, line: 1159, column: 30)
!2590 = distinct !DILexicalBlock(scope: !2580, file: !383, line: 1159, column: 22)
!2591 = !DILocation(line: 1159, column: 43, scope: !2589, atomGroup: 31, atomRank: 2)
!2592 = !DILocation(line: 1159, column: 43, scope: !2589, atomGroup: 31, atomRank: 1)
!2593 = !DILocation(line: 1159, column: 58, scope: !2589, atomGroup: 32, atomRank: 1)
!2594 = !DILocation(line: 1161, column: 17, scope: !2587)
!2595 = !DILocation(line: 1161, column: 30, scope: !2587)
!2596 = !DILocation(line: 1161, column: 30, scope: !2587, atomGroup: 33, atomRank: 2)
!2597 = !DILocation(line: 1162, column: 45, scope: !2598)
!2598 = distinct !DILexicalBlock(scope: !2587, file: !383, line: 1161, column: 35)
!2599 = !DILocation(line: 1162, column: 59, scope: !2598)
!2600 = !DILocation(line: 1162, column: 17, scope: !2598)
!2601 = !DILocation(line: 1163, column: 24, scope: !2598, atomGroup: 34, atomRank: 1)
!2602 = !DILocation(line: 1164, column: 13, scope: !2598)
!2603 = !DILocation(line: 1169, column: 45, scope: !2465)
!2604 = !DILocation(line: 1169, column: 59, scope: !2465)
!2605 = !DILocation(line: 1169, column: 13, scope: !2465)
!2606 = !DILocation(line: 1170, column: 13, scope: !2465)
!2607 = !DILocation(line: 0, scope: !756, inlinedAt: !2608)
!2608 = distinct !DILocation(line: 1171, column: 13, scope: !2465)
!2609 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2608, atomGroup: 2, atomRank: 2)
!2610 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2608, atomGroup: 2, atomRank: 1)
!2611 = !DILocation(line: 0, scope: !763, inlinedAt: !2608)
!2612 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2608)
!2613 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2608)
!2614 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2608)
!2615 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2608, atomGroup: 11, atomRank: 2)
!2616 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2608)
!2617 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2608)
!2618 = !DILocation(line: 1172, column: 13, scope: !2465)
!2619 = !DILocation(line: 1173, column: 17, scope: !2620)
!2620 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1173, column: 17)
!2621 = !DILocation(line: 1173, column: 41, scope: !2620)
!2622 = !DILocation(line: 1173, column: 39, scope: !2620, atomGroup: 36, atomRank: 2)
!2623 = !DILocation(line: 1173, column: 39, scope: !2620, atomGroup: 36, atomRank: 1)
!2624 = !DILocation(line: 1175, column: 13, scope: !2625)
!2625 = distinct !DILexicalBlock(scope: !2620, file: !383, line: 1173, column: 82)
!2626 = !DILocation(line: 1180, column: 13, scope: !2465)
!2627 = !DILocation(line: 1181, column: 13, scope: !2465)
!2628 = !DILocation(line: 0, scope: !756, inlinedAt: !2629)
!2629 = distinct !DILocation(line: 1182, column: 13, scope: !2465)
!2630 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2629, atomGroup: 2, atomRank: 2)
!2631 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2629, atomGroup: 2, atomRank: 1)
!2632 = !DILocation(line: 0, scope: !763, inlinedAt: !2629)
!2633 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2629)
!2634 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2629)
!2635 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2629)
!2636 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2629, atomGroup: 11, atomRank: 2)
!2637 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2629)
!2638 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2629)
!2639 = !DILocation(line: 1183, column: 17, scope: !2640)
!2640 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1183, column: 17)
!2641 = !DILocation(line: 1183, column: 17, scope: !2640, atomGroup: 39, atomRank: 2)
!2642 = !DILocation(line: 1183, column: 17, scope: !2640, atomGroup: 39, atomRank: 1)
!2643 = !DILocation(line: 1183, column: 26, scope: !2640, atomGroup: 40, atomRank: 2)
!2644 = !DILocation(line: 1183, column: 26, scope: !2640, atomGroup: 40, atomRank: 1)
!2645 = !DILocation(line: 1184, column: 17, scope: !2646)
!2646 = distinct !DILexicalBlock(scope: !2640, file: !383, line: 1183, column: 33)
!2647 = !DILocation(line: 1185, column: 13, scope: !2646)
!2648 = !DILocation(line: 1186, column: 17, scope: !2649)
!2649 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1186, column: 17)
!2650 = !DILocation(line: 1186, column: 17, scope: !2649, atomGroup: 41, atomRank: 2)
!2651 = !DILocation(line: 1186, column: 17, scope: !2649, atomGroup: 41, atomRank: 1)
!2652 = !DILocation(line: 1187, column: 45, scope: !2653)
!2653 = distinct !DILexicalBlock(scope: !2649, file: !383, line: 1186, column: 46)
!2654 = !DILocation(line: 1187, column: 59, scope: !2653)
!2655 = !DILocation(line: 1187, column: 17, scope: !2653)
!2656 = !DILocation(line: 1188, column: 24, scope: !2653, atomGroup: 42, atomRank: 1)
!2657 = !DILocation(line: 1189, column: 13, scope: !2653)
!2658 = !DILocation(line: 1194, column: 17, scope: !2659)
!2659 = distinct !DILexicalBlock(scope: !2465, file: !383, line: 1194, column: 17)
!2660 = !DILocation(line: 1194, column: 17, scope: !2659, atomGroup: 44, atomRank: 2)
!2661 = !DILocation(line: 1194, column: 17, scope: !2659, atomGroup: 44, atomRank: 1)
!2662 = !DILocation(line: 1195, column: 17, scope: !2663)
!2663 = distinct !DILexicalBlock(scope: !2659, file: !383, line: 1194, column: 42)
!2664 = !DILocation(line: 1195, column: 30, scope: !2663, atomGroup: 45, atomRank: 1)
!2665 = !DILocation(line: 1196, column: 13, scope: !2663)
!2666 = !DILocation(line: 1199, column: 15, scope: !2469)
!2667 = !DILocation(line: 1199, column: 43, scope: !2469)
!2668 = !DILocation(line: 1199, column: 43, scope: !2469, atomGroup: 47, atomRank: 2)
!2669 = !DILocation(line: 1199, column: 13, scope: !2469, atomGroup: 47, atomRank: 1)
!2670 = !DILocation(line: 0, scope: !2467)
!2671 = !DILocation(line: 1200, column: 68, scope: !2467)
!2672 = !DILocation(line: 1200, column: 87, scope: !2467, atomGroup: 49, atomRank: 2)
!2673 = !DILocation(line: 1200, column: 118, scope: !2467)
!2674 = !DILocation(line: 1200, column: 137, scope: !2467, atomGroup: 50, atomRank: 2)
!2675 = !DILocation(line: 1200, column: 172, scope: !2467)
!2676 = !DILocation(line: 1201, column: 9, scope: !2468)
!2677 = !DILocation(line: 1202, column: 13, scope: !2678, atomGroup: 52, atomRank: 2)
!2678 = distinct !DILexicalBlock(scope: !2459, file: !383, line: 1202, column: 13)
!2679 = !DILocation(line: 0, scope: !2678)
!2680 = !DILocation(line: 1209, column: 9, scope: !2459)
!2681 = !DILocation(line: 1210, column: 9, scope: !2459)
!2682 = !DILocation(line: 1211, column: 9, scope: !2459)
!2683 = !DILocation(line: 1213, column: 15, scope: !2684, atomGroup: 53, atomRank: 1)
!2684 = distinct !DILexicalBlock(scope: !2447, file: !383, line: 1213, column: 9)
!2685 = !DILocation(line: 1214, column: 17, scope: !2686, atomGroup: 54, atomRank: 2)
!2686 = distinct !DILexicalBlock(scope: !2684, file: !383, line: 1213, column: 21)
!2687 = !DILocation(line: 1214, column: 9, scope: !2686, atomGroup: 54, atomRank: 1)
!2688 = !DILocation(line: 1222, column: 17, scope: !2689)
!2689 = distinct !DILexicalBlock(scope: !2690, file: !383, line: 1222, column: 17)
!2690 = distinct !DILexicalBlock(scope: !2686, file: !383, line: 1214, column: 37)
!2691 = !DILocation(line: 1222, column: 17, scope: !2689, atomGroup: 56, atomRank: 2)
!2692 = !DILocation(line: 1222, column: 17, scope: !2689, atomGroup: 56, atomRank: 1)
!2693 = !DILocation(line: 1223, column: 17, scope: !2694)
!2694 = distinct !DILexicalBlock(scope: !2689, file: !383, line: 1222, column: 52)
!2695 = !DILocation(line: 1224, column: 17, scope: !2694)
!2696 = !DILocation(line: 1225, column: 30, scope: !2694)
!2697 = !DILocation(line: 1225, column: 30, scope: !2694, atomGroup: 57, atomRank: 2)
!2698 = !DILocation(line: 1225, column: 30, scope: !2694, atomGroup: 57, atomRank: 1)
!2699 = !DILocation(line: 1226, column: 26, scope: !2700)
!2700 = distinct !DILexicalBlock(scope: !2694, file: !383, line: 1226, column: 21)
!2701 = !DILocation(line: 1226, column: 33, scope: !2700, atomGroup: 58, atomRank: 2)
!2702 = !DILocation(line: 1226, column: 33, scope: !2700, atomGroup: 58, atomRank: 1)
!2703 = !DILocation(line: 1227, column: 21, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2700, file: !383, line: 1226, column: 51)
!2705 = !DILocation(line: 1228, column: 17, scope: !2704)
!2706 = !DILocation(line: 1244, column: 13, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2686, file: !383, line: 1244, column: 13)
!2708 = !DILocation(line: 1244, column: 13, scope: !2707, atomGroup: 63, atomRank: 2)
!2709 = !DILocation(line: 1244, column: 13, scope: !2707, atomGroup: 63, atomRank: 1)
!2710 = !DILocation(line: 0, scope: !1389, inlinedAt: !2711)
!2711 = distinct !DILocation(line: 1245, column: 13, scope: !2712)
!2712 = distinct !DILexicalBlock(scope: !2707, file: !383, line: 1244, column: 27)
!2713 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !2711)
!2714 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2711)
!2715 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2711, atomGroup: 1, atomRank: 2)
!2716 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !2711, atomGroup: 1, atomRank: 1)
!2717 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !2711)
!2718 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !2711)
!2719 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !2711)
!2720 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !2711)
!2721 = !DILocation(line: 0, scope: !1395, inlinedAt: !2711)
!2722 = !DILocation(line: 1246, column: 9, scope: !2712)
!2723 = !DILocation(line: 1249, column: 9, scope: !2724)
!2724 = distinct !DILexicalBlock(scope: !2725, file: !383, line: 1248, column: 21)
!2725 = distinct !DILexicalBlock(scope: !2447, file: !383, line: 1248, column: 9)
!2726 = !DILocation(line: 1250, column: 5, scope: !2724)
!2727 = !DILocation(line: 1251, column: 1, scope: !2447, atomGroup: 65, atomRank: 1)
!2728 = !DISubprogram(name: "BtlSuper_GetChargeLimitFrames", scope: !383, file: !383, line: 131, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2729 = !DISubprogram(name: "BtlMember_HasAbility", scope: !383, file: !383, line: 110, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2730 = distinct !DISubprogram(name: "BtlAct_SuperRepeatHandler", scope: !383, file: !383, line: 1268, type: !410, scopeLine: 1268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2731, keyInstructions: true)
!2731 = !{!2732, !2733, !2734, !2735, !2736, !2737, !2741, !2742, !2745, !2746, !2749, !2753, !2754, !2758, !2759, !2760, !2761}
!2732 = !DILocalVariable(name: "chr", arg: 1, scope: !2730, file: !383, line: 1268, type: !412)
!2733 = !DILocalVariable(name: "phase", arg: 2, scope: !2730, file: !383, line: 1268, type: !5)
!2734 = !DILocalVariable(name: "timer", scope: !2730, file: !383, line: 1269, type: !1412)
!2735 = !DILocalVariable(name: "shots", scope: !2730, file: !383, line: 1270, type: !1412)
!2736 = !DILocalVariable(name: "cls", scope: !2730, file: !383, line: 1271, type: !5)
!2737 = !DILocalVariable(name: "__r2l72", scope: !2738, file: !383, line: 1283, type: !5)
!2738 = distinct !DILexicalBlock(scope: !2739, file: !383, line: 1283, column: 10)
!2739 = distinct !DILexicalBlock(scope: !2740, file: !383, line: 1273, column: 21)
!2740 = distinct !DILexicalBlock(scope: !2730, file: !383, line: 1273, column: 9)
!2741 = !DILocalVariable(name: "__r2l73", scope: !2738, file: !383, line: 1283, type: !412)
!2742 = !DILocalVariable(name: "obj", scope: !2743, file: !383, line: 1287, type: !515)
!2743 = distinct !DILexicalBlock(scope: !2744, file: !383, line: 1286, column: 21)
!2744 = distinct !DILexicalBlock(scope: !2730, file: !383, line: 1286, column: 9)
!2745 = !DILocalVariable(name: "aim", scope: !2743, file: !383, line: 1288, type: !5)
!2746 = !DILocalVariable(name: "gate", scope: !2747, file: !383, line: 1336, type: !7)
!2747 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1336, column: 13)
!2748 = distinct !DILexicalBlock(scope: !2743, file: !383, line: 1293, column: 37)
!2749 = !DILocalVariable(name: "__r2l74", scope: !2750, file: !383, line: 1356, type: !5)
!2750 = distinct !DILexicalBlock(scope: !2751, file: !383, line: 1356, column: 18)
!2751 = distinct !DILexicalBlock(scope: !2752, file: !383, line: 1355, column: 37)
!2752 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1355, column: 17)
!2753 = !DILocalVariable(name: "__r2l75", scope: !2750, file: !383, line: 1356, type: !412)
!2754 = !DILocalVariable(name: "__r2l76", scope: !2755, file: !383, line: 1382, type: !5)
!2755 = distinct !DILexicalBlock(scope: !2756, file: !383, line: 1382, column: 14)
!2756 = distinct !DILexicalBlock(scope: !2757, file: !383, line: 1381, column: 54)
!2757 = distinct !DILexicalBlock(scope: !2743, file: !383, line: 1381, column: 13)
!2758 = !DILocalVariable(name: "__r2l77", scope: !2755, file: !383, line: 1382, type: !7)
!2759 = !DILocalVariable(name: "__r2l78", scope: !2755, file: !383, line: 1382, type: !7)
!2760 = !DILocalVariable(name: "__r2l79", scope: !2755, file: !383, line: 1382, type: !412)
!2761 = !DILocalVariable(name: "stop", scope: !2762, file: !383, line: 1396, type: !5)
!2762 = distinct !DILexicalBlock(scope: !2763, file: !383, line: 1395, column: 21)
!2763 = distinct !DILexicalBlock(scope: !2730, file: !383, line: 1395, column: 9)
!2764 = !DILocation(line: 0, scope: !2730)
!2765 = !DILocation(line: 1269, column: 35, scope: !2730, atomGroup: 1, atomRank: 3)
!2766 = !DILocation(line: 1269, column: 34, scope: !2730, atomGroup: 1, atomRank: 2)
!2767 = !DILocation(line: 1270, column: 35, scope: !2730, atomGroup: 2, atomRank: 3)
!2768 = !DILocation(line: 1270, column: 34, scope: !2730, atomGroup: 2, atomRank: 2)
!2769 = !DILocation(line: 1271, column: 15, scope: !2730, atomGroup: 3, atomRank: 2)
!2770 = !DILocation(line: 1273, column: 15, scope: !2740, atomGroup: 4, atomRank: 1)
!2771 = !DILocation(line: 1274, column: 34, scope: !2739)
!2772 = !DILocation(line: 1274, column: 41, scope: !2739)
!2773 = !DILocation(line: 1274, column: 9, scope: !2739)
!2774 = !DILocation(line: 1275, column: 9, scope: !2739)
!2775 = !DILocation(line: 0, scope: !983, inlinedAt: !2776)
!2776 = distinct !DILocation(line: 1276, column: 9, scope: !2739)
!2777 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !2776, atomGroup: 1, atomRank: 1)
!2778 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !2776)
!2779 = !DILocation(line: 1277, column: 9, scope: !2739)
!2780 = !DILocation(line: 1278, column: 9, scope: !2739)
!2781 = !DILocation(line: 1279, column: 9, scope: !2739)
!2782 = !DILocation(line: 0, scope: !424, inlinedAt: !2783)
!2783 = distinct !DILocation(line: 1280, column: 9, scope: !2739)
!2784 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !2783, atomGroup: 2, atomRank: 1)
!2785 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !2783)
!2786 = !DILocation(line: 0, scope: !434, inlinedAt: !2787)
!2787 = distinct !DILocation(line: 1281, column: 9, scope: !2739)
!2788 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !2787, atomGroup: 5, atomRank: 1)
!2789 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !2787)
!2790 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !2787)
!2791 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !2787, atomGroup: 2, atomRank: 1)
!2792 = !DILocation(line: 0, scope: !409, inlinedAt: !2793)
!2793 = distinct !DILocation(line: 1282, column: 9, scope: !2739)
!2794 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !2793, atomGroup: 2, atomRank: 1)
!2795 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !2793)
!2796 = !DILocation(line: 1283, column: 35, scope: !2738, atomGroup: 5, atomRank: 2)
!2797 = !DILocation(line: 0, scope: !2738)
!2798 = !DILocation(line: 1283, column: 95, scope: !2738)
!2799 = !DILocation(line: 1284, column: 9, scope: !2739)
!2800 = !DILocation(line: 1286, column: 15, scope: !2744, atomGroup: 7, atomRank: 1)
!2801 = !DILocation(line: 1287, column: 44, scope: !2743, atomGroup: 8, atomRank: 3)
!2802 = !DILocation(line: 0, scope: !2743)
!2803 = !DILocation(line: 1290, column: 13, scope: !2804)
!2804 = distinct !DILexicalBlock(scope: !2743, file: !383, line: 1290, column: 13)
!2805 = !DILocation(line: 1290, column: 42, scope: !2804, atomGroup: 10, atomRank: 1)
!2806 = !DILocation(line: 1293, column: 17, scope: !2743, atomGroup: 12, atomRank: 2)
!2807 = !DILocation(line: 1293, column: 9, scope: !2743, atomGroup: 12, atomRank: 1)
!2808 = !DILocation(line: 1297, column: 45, scope: !2748)
!2809 = !DILocation(line: 1297, column: 59, scope: !2748)
!2810 = !DILocation(line: 1297, column: 13, scope: !2748)
!2811 = !DILocation(line: 0, scope: !449, inlinedAt: !2812)
!2812 = distinct !DILocation(line: 1298, column: 13, scope: !2748)
!2813 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !2812)
!2814 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !2812)
!2815 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !2812)
!2816 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !2812)
!2817 = !DILocation(line: 0, scope: !455, inlinedAt: !2812)
!2818 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !2812)
!2819 = !DILocation(line: 0, scope: !489, inlinedAt: !2820)
!2820 = distinct !DILocation(line: 1299, column: 13, scope: !2748)
!2821 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2820)
!2822 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2820, atomGroup: 1, atomRank: 1)
!2823 = !DILocation(line: 1300, column: 17, scope: !2824)
!2824 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1300, column: 17)
!2825 = !DILocation(line: 1300, column: 17, scope: !2824, atomGroup: 13, atomRank: 2)
!2826 = !DILocation(line: 1300, column: 17, scope: !2824, atomGroup: 13, atomRank: 1)
!2827 = !DILocation(line: 1301, column: 17, scope: !2828)
!2828 = distinct !DILexicalBlock(scope: !2824, file: !383, line: 1300, column: 52)
!2829 = !DILocation(line: 1302, column: 17, scope: !2828)
!2830 = !DILocation(line: 1303, column: 17, scope: !2828)
!2831 = !DILocation(line: 1304, column: 21, scope: !2832)
!2832 = distinct !DILexicalBlock(scope: !2828, file: !383, line: 1304, column: 21)
!2833 = !DILocation(line: 1304, column: 21, scope: !2832, atomGroup: 14, atomRank: 2)
!2834 = !DILocation(line: 1304, column: 21, scope: !2832, atomGroup: 14, atomRank: 1)
!2835 = !DILocation(line: 1305, column: 21, scope: !2836)
!2836 = distinct !DILexicalBlock(scope: !2832, file: !383, line: 1304, column: 54)
!2837 = !DILocation(line: 1306, column: 21, scope: !2836)
!2838 = !DILocation(line: 1307, column: 21, scope: !2836)
!2839 = !DILocation(line: 1308, column: 17, scope: !2836)
!2840 = !DILocation(line: 1315, column: 13, scope: !2748)
!2841 = !DILocation(line: 0, scope: !449, inlinedAt: !2842)
!2842 = distinct !DILocation(line: 1316, column: 13, scope: !2748)
!2843 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !2842)
!2844 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !2842)
!2845 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !2842)
!2846 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !2842)
!2847 = !DILocation(line: 0, scope: !455, inlinedAt: !2842)
!2848 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !2842)
!2849 = !DILocation(line: 0, scope: !742, inlinedAt: !2850)
!2850 = distinct !DILocation(line: 1317, column: 13, scope: !2748)
!2851 = !DILocation(line: 322, column: 5, scope: !742, inlinedAt: !2850)
!2852 = !DILocation(line: 0, scope: !749, inlinedAt: !2853)
!2853 = distinct !DILocation(line: 1318, column: 13, scope: !2748)
!2854 = !DILocation(line: 327, column: 5, scope: !749, inlinedAt: !2853)
!2855 = !DILocation(line: 0, scope: !489, inlinedAt: !2856)
!2856 = distinct !DILocation(line: 1319, column: 13, scope: !2748)
!2857 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !2856)
!2858 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !2856, atomGroup: 1, atomRank: 1)
!2859 = !DILocation(line: 1320, column: 17, scope: !2860)
!2860 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1320, column: 17)
!2861 = !DILocation(line: 1320, column: 17, scope: !2860, atomGroup: 17, atomRank: 2)
!2862 = !DILocation(line: 1320, column: 17, scope: !2860, atomGroup: 17, atomRank: 1)
!2863 = !DILocation(line: 1321, column: 17, scope: !2864)
!2864 = distinct !DILexicalBlock(scope: !2860, file: !383, line: 1320, column: 52)
!2865 = !DILocation(line: 1322, column: 17, scope: !2864)
!2866 = !DILocation(line: 1323, column: 17, scope: !2864)
!2867 = !DILocation(line: 1324, column: 21, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2864, file: !383, line: 1324, column: 21)
!2869 = !DILocation(line: 1324, column: 21, scope: !2868, atomGroup: 18, atomRank: 2)
!2870 = !DILocation(line: 1324, column: 21, scope: !2868, atomGroup: 18, atomRank: 1)
!2871 = !DILocation(line: 1325, column: 21, scope: !2872)
!2872 = distinct !DILexicalBlock(scope: !2868, file: !383, line: 1324, column: 54)
!2873 = !DILocation(line: 1326, column: 21, scope: !2872)
!2874 = !DILocation(line: 1327, column: 21, scope: !2872)
!2875 = !DILocation(line: 1328, column: 17, scope: !2872)
!2876 = !DILocation(line: 1331, column: 17, scope: !2877)
!2877 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1331, column: 17)
!2878 = !DILocation(line: 1331, column: 17, scope: !2877, atomGroup: 20, atomRank: 2)
!2879 = !DILocation(line: 1331, column: 17, scope: !2877, atomGroup: 20, atomRank: 1)
!2880 = !DILocation(line: 1331, column: 26, scope: !2877, atomGroup: 21, atomRank: 2)
!2881 = !DILocation(line: 1331, column: 26, scope: !2877, atomGroup: 21, atomRank: 1)
!2882 = !DILocation(line: 1332, column: 17, scope: !2883)
!2883 = distinct !DILexicalBlock(scope: !2877, file: !383, line: 1331, column: 33)
!2884 = !DILocation(line: 1333, column: 13, scope: !2883)
!2885 = !DILocation(line: 1336, column: 94, scope: !2747)
!2886 = !DILocation(line: 1336, column: 64, scope: !2747, atomGroup: 22, atomRank: 2)
!2887 = !DILocation(line: 0, scope: !2747)
!2888 = !DILocation(line: 1337, column: 21, scope: !2889, atomGroup: 23, atomRank: 1)
!2889 = distinct !DILexicalBlock(scope: !2747, file: !383, line: 1337, column: 17)
!2890 = !DILocation(line: 1337, column: 32, scope: !2891, atomGroup: 24, atomRank: 1)
!2891 = distinct !DILexicalBlock(scope: !2889, file: !383, line: 1337, column: 25)
!2892 = !DILocation(line: 1337, column: 35, scope: !2891)
!2893 = !DILocation(line: 1337, column: 63, scope: !2891)
!2894 = !DILocation(line: 1338, column: 30, scope: !2895)
!2895 = distinct !DILexicalBlock(scope: !2889, file: !383, line: 1338, column: 22)
!2896 = !DILocation(line: 1340, column: 17, scope: !2897)
!2897 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1340, column: 17)
!2898 = !DILocation(line: 1340, column: 17, scope: !2897, atomGroup: 26, atomRank: 2)
!2899 = !DILocation(line: 1340, column: 17, scope: !2897, atomGroup: 26, atomRank: 1)
!2900 = !DILocation(line: 1341, column: 45, scope: !2901)
!2901 = distinct !DILexicalBlock(scope: !2897, file: !383, line: 1340, column: 46)
!2902 = !DILocation(line: 1341, column: 59, scope: !2901)
!2903 = !DILocation(line: 1341, column: 17, scope: !2901)
!2904 = !DILocation(line: 1342, column: 24, scope: !2901, atomGroup: 27, atomRank: 1)
!2905 = !DILocation(line: 1343, column: 13, scope: !2901)
!2906 = !DILocation(line: 1348, column: 45, scope: !2748)
!2907 = !DILocation(line: 1348, column: 59, scope: !2748)
!2908 = !DILocation(line: 1348, column: 13, scope: !2748)
!2909 = !DILocation(line: 1349, column: 13, scope: !2748)
!2910 = !DILocation(line: 0, scope: !756, inlinedAt: !2911)
!2911 = distinct !DILocation(line: 1350, column: 13, scope: !2748)
!2912 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2911, atomGroup: 2, atomRank: 2)
!2913 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2911, atomGroup: 2, atomRank: 1)
!2914 = !DILocation(line: 0, scope: !763, inlinedAt: !2911)
!2915 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2911)
!2916 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2911)
!2917 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2911)
!2918 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2911, atomGroup: 11, atomRank: 2)
!2919 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2911)
!2920 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2911)
!2921 = !DILocation(line: 1351, column: 17, scope: !2922)
!2922 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1351, column: 17)
!2923 = !DILocation(line: 1351, column: 41, scope: !2922)
!2924 = !DILocation(line: 1351, column: 39, scope: !2922, atomGroup: 29, atomRank: 2)
!2925 = !DILocation(line: 1351, column: 39, scope: !2922, atomGroup: 29, atomRank: 1)
!2926 = !DILocation(line: 1353, column: 17, scope: !2927)
!2927 = distinct !DILexicalBlock(scope: !2922, file: !383, line: 1351, column: 82)
!2928 = !DILocation(line: 1354, column: 13, scope: !2927)
!2929 = !DILocation(line: 1355, column: 17, scope: !2752)
!2930 = !DILocation(line: 1355, column: 17, scope: !2752, atomGroup: 31, atomRank: 2)
!2931 = !DILocation(line: 1355, column: 17, scope: !2752, atomGroup: 31, atomRank: 1)
!2932 = !DILocation(line: 1356, column: 43, scope: !2750, atomGroup: 32, atomRank: 2)
!2933 = !DILocation(line: 0, scope: !2750)
!2934 = !DILocation(line: 1356, column: 109, scope: !2750)
!2935 = !DILocation(line: 1357, column: 17, scope: !2751)
!2936 = !DILocation(line: 1357, column: 17, scope: !2751, atomGroup: 34, atomRank: 2)
!2937 = !DILocation(line: 1357, column: 17, scope: !2751, atomGroup: 34, atomRank: 1)
!2938 = !DILocation(line: 1358, column: 24, scope: !2751, atomGroup: 35, atomRank: 1)
!2939 = !DILocation(line: 1359, column: 17, scope: !2751)
!2940 = !DILocation(line: 1360, column: 21, scope: !2941)
!2941 = distinct !DILexicalBlock(scope: !2751, file: !383, line: 1360, column: 21)
!2942 = !DILocation(line: 1360, column: 28, scope: !2941, atomGroup: 36, atomRank: 2)
!2943 = !DILocation(line: 1360, column: 28, scope: !2941, atomGroup: 36, atomRank: 1)
!2944 = !DILocation(line: 1361, column: 21, scope: !2945)
!2945 = distinct !DILexicalBlock(scope: !2941, file: !383, line: 1360, column: 34)
!2946 = !DILocation(line: 1362, column: 21, scope: !2945)
!2947 = !DILocation(line: 1363, column: 17, scope: !2945)
!2948 = !DILocation(line: 1369, column: 13, scope: !2748)
!2949 = !DILocation(line: 1370, column: 13, scope: !2748)
!2950 = !DILocation(line: 0, scope: !756, inlinedAt: !2951)
!2951 = distinct !DILocation(line: 1371, column: 13, scope: !2748)
!2952 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !2951, atomGroup: 2, atomRank: 2)
!2953 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !2951, atomGroup: 2, atomRank: 1)
!2954 = !DILocation(line: 0, scope: !763, inlinedAt: !2951)
!2955 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !2951)
!2956 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !2951)
!2957 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !2951)
!2958 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !2951, atomGroup: 11, atomRank: 2)
!2959 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !2951)
!2960 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !2951)
!2961 = !DILocation(line: 1376, column: 17, scope: !2962)
!2962 = distinct !DILexicalBlock(scope: !2748, file: !383, line: 1376, column: 17)
!2963 = !DILocation(line: 1376, column: 17, scope: !2962, atomGroup: 39, atomRank: 2)
!2964 = !DILocation(line: 1376, column: 17, scope: !2962, atomGroup: 39, atomRank: 1)
!2965 = !DILocation(line: 1377, column: 17, scope: !2966)
!2966 = distinct !DILexicalBlock(scope: !2962, file: !383, line: 1376, column: 42)
!2967 = !DILocation(line: 1377, column: 30, scope: !2966, atomGroup: 40, atomRank: 1)
!2968 = !DILocation(line: 1378, column: 13, scope: !2966)
!2969 = !DILocation(line: 1381, column: 15, scope: !2757)
!2970 = !DILocation(line: 1381, column: 43, scope: !2757)
!2971 = !DILocation(line: 1381, column: 43, scope: !2757, atomGroup: 42, atomRank: 2)
!2972 = !DILocation(line: 1381, column: 13, scope: !2757, atomGroup: 42, atomRank: 1)
!2973 = !DILocation(line: 0, scope: !2755)
!2974 = !DILocation(line: 1382, column: 68, scope: !2755)
!2975 = !DILocation(line: 1382, column: 87, scope: !2755, atomGroup: 44, atomRank: 2)
!2976 = !DILocation(line: 1382, column: 118, scope: !2755)
!2977 = !DILocation(line: 1382, column: 137, scope: !2755, atomGroup: 45, atomRank: 2)
!2978 = !DILocation(line: 1382, column: 172, scope: !2755)
!2979 = !DILocation(line: 1383, column: 9, scope: !2756)
!2980 = !DILocation(line: 1384, column: 13, scope: !2981, atomGroup: 47, atomRank: 2)
!2981 = distinct !DILexicalBlock(scope: !2743, file: !383, line: 1384, column: 13)
!2982 = !DILocation(line: 0, scope: !2981)
!2983 = !DILocation(line: 1391, column: 9, scope: !2743)
!2984 = !DILocation(line: 1392, column: 9, scope: !2743)
!2985 = !DILocation(line: 1393, column: 9, scope: !2743)
!2986 = !DILocation(line: 1395, column: 15, scope: !2763, atomGroup: 48, atomRank: 1)
!2987 = !DILocation(line: 1398, column: 17, scope: !2762, atomGroup: 49, atomRank: 2)
!2988 = !DILocation(line: 1398, column: 9, scope: !2762, atomGroup: 49, atomRank: 1)
!2989 = !DILocalVariable(name: "chr", arg: 1, scope: !2990, file: !383, line: 1254, type: !412)
!2990 = distinct !DISubprogram(name: "BtlSuper_IsLastShot", scope: !383, file: !383, line: 1254, type: !2991, scopeLine: 1254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2994, keyInstructions: true)
!2991 = !DISubroutineType(types: !2992)
!2992 = !{!5, !412, !5, !2993}
!2993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!2994 = !{!2989, !2995, !2996}
!2995 = !DILocalVariable(name: "cls", arg: 2, scope: !2990, file: !383, line: 1254, type: !5)
!2996 = !DILocalVariable(name: "shots", arg: 3, scope: !2990, file: !383, line: 1254, type: !2993)
!2997 = !DILocation(line: 0, scope: !2990, inlinedAt: !2998)
!2998 = distinct !DILocation(line: 1410, column: 18, scope: !2999)
!2999 = distinct !DILexicalBlock(scope: !3000, file: !383, line: 1410, column: 17)
!3000 = distinct !DILexicalBlock(scope: !2762, file: !383, line: 1398, column: 37)
!3001 = !DILocation(line: 1255, column: 9, scope: !3002, inlinedAt: !2998)
!3002 = distinct !DILexicalBlock(scope: !2990, file: !383, line: 1255, column: 9)
!3003 = !DILocation(line: 1255, column: 40, scope: !3002, inlinedAt: !2998)
!3004 = !DILocation(line: 1255, column: 47, scope: !3002, inlinedAt: !2998, atomGroup: 1, atomRank: 2)
!3005 = !DILocation(line: 1255, column: 47, scope: !3002, inlinedAt: !2998, atomGroup: 1, atomRank: 1)
!3006 = !DILocation(line: 1258, column: 9, scope: !3007, inlinedAt: !2998)
!3007 = distinct !DILexicalBlock(scope: !2990, file: !383, line: 1258, column: 9)
!3008 = !DILocation(line: 1258, column: 18, scope: !3007, inlinedAt: !2998)
!3009 = !DILocation(line: 1258, column: 16, scope: !3007, inlinedAt: !2998, atomGroup: 3, atomRank: 2)
!3010 = !DILocation(line: 1410, column: 17, scope: !2999, atomGroup: 52, atomRank: 1)
!3011 = !DILocation(line: 0, scope: !489, inlinedAt: !3012)
!3012 = distinct !DILocation(line: 1411, column: 17, scope: !3013)
!3013 = distinct !DILexicalBlock(scope: !2999, file: !383, line: 1410, column: 56)
!3014 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !3012)
!3015 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !3012, atomGroup: 1, atomRank: 1)
!3016 = !DILocation(line: 1412, column: 13, scope: !3013)
!3017 = !DILocation(line: 1417, column: 13, scope: !3000)
!3018 = !DILocation(line: 1417, column: 13, scope: !3000, atomGroup: 54, atomRank: 2)
!3019 = !DILocation(line: 1417, column: 13, scope: !3000, atomGroup: 54, atomRank: 1)
!3020 = !DILocation(line: 1418, column: 33, scope: !3021)
!3021 = distinct !DILexicalBlock(scope: !3000, file: !383, line: 1418, column: 17)
!3022 = !DILocation(line: 1418, column: 64, scope: !3021)
!3023 = !DILocation(line: 1418, column: 27, scope: !3021)
!3024 = !DILocation(line: 1418, column: 81, scope: !3021)
!3025 = !DILocation(line: 1418, column: 24, scope: !3021, atomGroup: 55, atomRank: 2)
!3026 = !DILocation(line: 1418, column: 24, scope: !3021, atomGroup: 55, atomRank: 1)
!3027 = !DILocation(line: 1420, column: 24, scope: !3028)
!3028 = distinct !DILexicalBlock(scope: !3021, file: !383, line: 1420, column: 24)
!3029 = !DILocation(line: 1420, column: 55, scope: !3028)
!3030 = !DILocation(line: 1420, column: 62, scope: !3028, atomGroup: 57, atomRank: 2)
!3031 = !DILocation(line: 1420, column: 62, scope: !3028, atomGroup: 57, atomRank: 1)
!3032 = !DILocation(line: 1422, column: 24, scope: !3033)
!3033 = distinct !DILexicalBlock(scope: !3028, file: !383, line: 1422, column: 24)
!3034 = !DILocation(line: 1422, column: 33, scope: !3033)
!3035 = !DILocation(line: 1422, column: 31, scope: !3033, atomGroup: 59, atomRank: 2)
!3036 = !DILocation(line: 0, scope: !2762)
!3037 = !DILocation(line: 1427, column: 17, scope: !3038, atomGroup: 62, atomRank: 1)
!3038 = distinct !DILexicalBlock(scope: !3000, file: !383, line: 1427, column: 17)
!3039 = !DILocation(line: 1428, column: 21, scope: !3040)
!3040 = distinct !DILexicalBlock(scope: !3041, file: !383, line: 1428, column: 21)
!3041 = distinct !DILexicalBlock(scope: !3038, file: !383, line: 1427, column: 23)
!3042 = !DILocation(line: 1428, column: 48, scope: !3040, atomGroup: 63, atomRank: 2)
!3043 = !DILocation(line: 1428, column: 48, scope: !3040, atomGroup: 63, atomRank: 1)
!3044 = !DILocation(line: 1429, column: 49, scope: !3045)
!3045 = distinct !DILexicalBlock(scope: !3040, file: !383, line: 1428, column: 54)
!3046 = !DILocation(line: 1429, column: 63, scope: !3045)
!3047 = !DILocation(line: 1429, column: 21, scope: !3045)
!3048 = !DILocation(line: 1430, column: 28, scope: !3045, atomGroup: 64, atomRank: 1)
!3049 = !DILocation(line: 1431, column: 17, scope: !3045)
!3050 = !DILocation(line: 0, scope: !489, inlinedAt: !3051)
!3051 = distinct !DILocation(line: 1433, column: 17, scope: !3052)
!3052 = distinct !DILexicalBlock(scope: !3038, file: !383, line: 1432, column: 20)
!3053 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !3051)
!3054 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !3051, atomGroup: 1, atomRank: 1)
!3055 = !DILocation(line: 1434, column: 21, scope: !3056)
!3056 = distinct !DILexicalBlock(scope: !3052, file: !383, line: 1434, column: 21)
!3057 = !DILocation(line: 1434, column: 28, scope: !3056, atomGroup: 65, atomRank: 2)
!3058 = !DILocation(line: 1434, column: 28, scope: !3056, atomGroup: 65, atomRank: 1)
!3059 = !DILocation(line: 1435, column: 25, scope: !3060)
!3060 = distinct !DILexicalBlock(scope: !3061, file: !383, line: 1435, column: 25)
!3061 = distinct !DILexicalBlock(scope: !3056, file: !383, line: 1434, column: 35)
!3062 = !DILocation(line: 1435, column: 25, scope: !3060, atomGroup: 66, atomRank: 2)
!3063 = !DILocation(line: 1435, column: 25, scope: !3060, atomGroup: 66, atomRank: 1)
!3064 = !DILocation(line: 1436, column: 53, scope: !3065)
!3065 = distinct !DILexicalBlock(scope: !3060, file: !383, line: 1435, column: 60)
!3066 = !DILocation(line: 1436, column: 67, scope: !3065)
!3067 = !DILocation(line: 1436, column: 25, scope: !3065)
!3068 = !DILocation(line: 1437, column: 21, scope: !3065)
!3069 = !DILocation(line: 1446, column: 13, scope: !3070)
!3070 = distinct !DILexicalBlock(scope: !2762, file: !383, line: 1446, column: 13)
!3071 = !DILocation(line: 1446, column: 13, scope: !3070, atomGroup: 69, atomRank: 2)
!3072 = !DILocation(line: 1446, column: 13, scope: !3070, atomGroup: 69, atomRank: 1)
!3073 = !DILocation(line: 0, scope: !1389, inlinedAt: !3074)
!3074 = distinct !DILocation(line: 1447, column: 13, scope: !3075)
!3075 = distinct !DILexicalBlock(scope: !3070, file: !383, line: 1446, column: 27)
!3076 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !3074)
!3077 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3074)
!3078 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3074, atomGroup: 1, atomRank: 2)
!3079 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3074, atomGroup: 1, atomRank: 1)
!3080 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !3074)
!3081 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !3074)
!3082 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !3074)
!3083 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !3074)
!3084 = !DILocation(line: 0, scope: !1395, inlinedAt: !3074)
!3085 = !DILocation(line: 1448, column: 9, scope: !3075)
!3086 = !DILocation(line: 1451, column: 9, scope: !3087)
!3087 = distinct !DILexicalBlock(scope: !3088, file: !383, line: 1450, column: 21)
!3088 = distinct !DILexicalBlock(scope: !2730, file: !383, line: 1450, column: 9)
!3089 = !DILocation(line: 1452, column: 5, scope: !3087)
!3090 = !DILocation(line: 1453, column: 1, scope: !2730, atomGroup: 71, atomRank: 1)
!3091 = !DISubprogram(name: "BtlSuper_GetRecoilDamage", scope: !383, file: !383, line: 126, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3092 = !DISubprogram(name: "BtlSuper_GetShotTime", scope: !383, file: !383, line: 124, type: !3093, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3093 = !DISubroutineType(types: !3094)
!3094 = !{!99, !412, !5}
!3095 = !DISubprogram(name: "BtlSuper_GetShots", scope: !383, file: !383, line: 125, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3096 = !DISubprogram(name: "BtlMove_CountOwnBeams", scope: !383, file: !383, line: 107, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3097 = distinct !DISubprogram(name: "BtlAct_SuperQuickBeamHandler", scope: !383, file: !383, line: 1459, type: !410, scopeLine: 1459, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3098, keyInstructions: true)
!3098 = !{!3099, !3100, !3101, !3102, !3103, !3106, !3107, !3111, !3112, !3113}
!3099 = !DILocalVariable(name: "chr", arg: 1, scope: !3097, file: !383, line: 1459, type: !412)
!3100 = !DILocalVariable(name: "phase", arg: 2, scope: !3097, file: !383, line: 1459, type: !5)
!3101 = !DILocalVariable(name: "timer", scope: !3097, file: !383, line: 1460, type: !1412)
!3102 = !DILocalVariable(name: "cls", scope: !3097, file: !383, line: 1461, type: !5)
!3103 = !DILocalVariable(name: "obj", scope: !3104, file: !383, line: 1473, type: !515)
!3104 = distinct !DILexicalBlock(scope: !3105, file: !383, line: 1472, column: 21)
!3105 = distinct !DILexicalBlock(scope: !3097, file: !383, line: 1472, column: 9)
!3106 = !DILocalVariable(name: "aim", scope: !3104, file: !383, line: 1474, type: !5)
!3107 = !DILocalVariable(name: "__r2l80", scope: !3108, file: !383, line: 1522, type: !5)
!3108 = distinct !DILexicalBlock(scope: !3109, file: !383, line: 1522, column: 14)
!3109 = distinct !DILexicalBlock(scope: !3110, file: !383, line: 1521, column: 54)
!3110 = distinct !DILexicalBlock(scope: !3104, file: !383, line: 1521, column: 13)
!3111 = !DILocalVariable(name: "__r2l81", scope: !3108, file: !383, line: 1522, type: !7)
!3112 = !DILocalVariable(name: "__r2l82", scope: !3108, file: !383, line: 1522, type: !7)
!3113 = !DILocalVariable(name: "__r2l83", scope: !3108, file: !383, line: 1522, type: !412)
!3114 = !DILocation(line: 0, scope: !3097)
!3115 = !DILocation(line: 1460, column: 35, scope: !3097, atomGroup: 1, atomRank: 3)
!3116 = !DILocation(line: 1460, column: 34, scope: !3097, atomGroup: 1, atomRank: 2)
!3117 = !DILocation(line: 1461, column: 15, scope: !3097, atomGroup: 2, atomRank: 2)
!3118 = !DILocation(line: 1463, column: 15, scope: !3119, atomGroup: 3, atomRank: 1)
!3119 = distinct !DILexicalBlock(scope: !3097, file: !383, line: 1463, column: 9)
!3120 = !DILocation(line: 1464, column: 34, scope: !3121)
!3121 = distinct !DILexicalBlock(scope: !3119, file: !383, line: 1463, column: 21)
!3122 = !DILocation(line: 1464, column: 41, scope: !3121)
!3123 = !DILocation(line: 1464, column: 9, scope: !3121)
!3124 = !DILocation(line: 1465, column: 9, scope: !3121)
!3125 = !DILocation(line: 0, scope: !424, inlinedAt: !3126)
!3126 = distinct !DILocation(line: 1466, column: 9, scope: !3121)
!3127 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !3126, atomGroup: 2, atomRank: 1)
!3128 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !3126)
!3129 = !DILocation(line: 1467, column: 9, scope: !3121)
!3130 = !DILocation(line: 1468, column: 13, scope: !3131)
!3131 = distinct !DILexicalBlock(scope: !3121, file: !383, line: 1468, column: 13)
!3132 = !DILocation(line: 1468, column: 33, scope: !3131, atomGroup: 4, atomRank: 2)
!3133 = !DILocation(line: 1468, column: 33, scope: !3131, atomGroup: 4, atomRank: 1)
!3134 = !DILocation(line: 1469, column: 13, scope: !3135)
!3135 = distinct !DILexicalBlock(scope: !3131, file: !383, line: 1468, column: 42)
!3136 = !DILocation(line: 1470, column: 9, scope: !3135)
!3137 = !DILocation(line: 1473, column: 44, scope: !3104, atomGroup: 6, atomRank: 3)
!3138 = !DILocation(line: 0, scope: !3104)
!3139 = !DILocation(line: 1476, column: 13, scope: !3140)
!3140 = distinct !DILexicalBlock(scope: !3104, file: !383, line: 1476, column: 13)
!3141 = !DILocation(line: 1476, column: 42, scope: !3140, atomGroup: 8, atomRank: 1)
!3142 = !DILocation(line: 1479, column: 17, scope: !3104, atomGroup: 10, atomRank: 2)
!3143 = !DILocation(line: 1479, column: 9, scope: !3104, atomGroup: 10, atomRank: 1)
!3144 = !DILocation(line: 1483, column: 13, scope: !3145)
!3145 = distinct !DILexicalBlock(scope: !3104, file: !383, line: 1479, column: 37)
!3146 = !DILocation(line: 1485, column: 45, scope: !3145)
!3147 = !DILocation(line: 1485, column: 59, scope: !3145)
!3148 = !DILocation(line: 1485, column: 13, scope: !3145)
!3149 = !DILocation(line: 1486, column: 18, scope: !3145)
!3150 = !DILocation(line: 1486, column: 25, scope: !3145, atomGroup: 12, atomRank: 1)
!3151 = !DILocation(line: 1487, column: 13, scope: !3145, atomGroup: 13, atomRank: 1)
!3152 = !DILocation(line: 1491, column: 13, scope: !3145)
!3153 = !DILocation(line: 1492, column: 45, scope: !3145)
!3154 = !DILocation(line: 1492, column: 59, scope: !3145)
!3155 = !DILocation(line: 1492, column: 13, scope: !3145)
!3156 = !DILocation(line: 1493, column: 13, scope: !3145)
!3157 = !DILocation(line: 0, scope: !756, inlinedAt: !3158)
!3158 = distinct !DILocation(line: 1494, column: 13, scope: !3145)
!3159 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !3158, atomGroup: 2, atomRank: 2)
!3160 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !3158, atomGroup: 2, atomRank: 1)
!3161 = !DILocation(line: 0, scope: !763, inlinedAt: !3158)
!3162 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !3158)
!3163 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !3158)
!3164 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !3158)
!3165 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !3158, atomGroup: 11, atomRank: 2)
!3166 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !3158)
!3167 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !3158)
!3168 = !DILocation(line: 1495, column: 17, scope: !3169)
!3169 = distinct !DILexicalBlock(scope: !3145, file: !383, line: 1495, column: 17)
!3170 = !DILocation(line: 1495, column: 41, scope: !3169)
!3171 = !DILocation(line: 1495, column: 39, scope: !3169, atomGroup: 14, atomRank: 2)
!3172 = !DILocation(line: 1495, column: 39, scope: !3169, atomGroup: 14, atomRank: 1)
!3173 = !DILocation(line: 1497, column: 13, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3169, file: !383, line: 1495, column: 82)
!3175 = !DILocation(line: 1502, column: 13, scope: !3145)
!3176 = !DILocation(line: 1503, column: 13, scope: !3145)
!3177 = !DILocation(line: 0, scope: !756, inlinedAt: !3178)
!3178 = distinct !DILocation(line: 1504, column: 13, scope: !3145)
!3179 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !3178, atomGroup: 2, atomRank: 2)
!3180 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !3178, atomGroup: 2, atomRank: 1)
!3181 = !DILocation(line: 0, scope: !763, inlinedAt: !3178)
!3182 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !3178)
!3183 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !3178)
!3184 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !3178)
!3185 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !3178, atomGroup: 11, atomRank: 2)
!3186 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !3178)
!3187 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !3178)
!3188 = !DILocation(line: 1505, column: 17, scope: !3189)
!3189 = distinct !DILexicalBlock(scope: !3145, file: !383, line: 1505, column: 17)
!3190 = !DILocation(line: 1505, column: 17, scope: !3189, atomGroup: 17, atomRank: 2)
!3191 = !DILocation(line: 1505, column: 17, scope: !3189, atomGroup: 17, atomRank: 1)
!3192 = !DILocation(line: 1505, column: 26, scope: !3189, atomGroup: 18, atomRank: 2)
!3193 = !DILocation(line: 1505, column: 26, scope: !3189, atomGroup: 18, atomRank: 1)
!3194 = !DILocation(line: 1506, column: 17, scope: !3195)
!3195 = distinct !DILexicalBlock(scope: !3189, file: !383, line: 1505, column: 33)
!3196 = !DILocation(line: 1507, column: 13, scope: !3195)
!3197 = !DILocation(line: 1508, column: 17, scope: !3198)
!3198 = distinct !DILexicalBlock(scope: !3145, file: !383, line: 1508, column: 17)
!3199 = !DILocation(line: 1508, column: 17, scope: !3198, atomGroup: 19, atomRank: 2)
!3200 = !DILocation(line: 1508, column: 17, scope: !3198, atomGroup: 19, atomRank: 1)
!3201 = !DILocation(line: 1509, column: 45, scope: !3202)
!3202 = distinct !DILexicalBlock(scope: !3198, file: !383, line: 1508, column: 46)
!3203 = !DILocation(line: 1509, column: 59, scope: !3202)
!3204 = !DILocation(line: 1509, column: 17, scope: !3202)
!3205 = !DILocation(line: 1510, column: 24, scope: !3202, atomGroup: 20, atomRank: 1)
!3206 = !DILocation(line: 1511, column: 13, scope: !3202)
!3207 = !DILocation(line: 1516, column: 17, scope: !3208)
!3208 = distinct !DILexicalBlock(scope: !3145, file: !383, line: 1516, column: 17)
!3209 = !DILocation(line: 1516, column: 17, scope: !3208, atomGroup: 22, atomRank: 2)
!3210 = !DILocation(line: 1516, column: 17, scope: !3208, atomGroup: 22, atomRank: 1)
!3211 = !DILocation(line: 1517, column: 17, scope: !3212)
!3212 = distinct !DILexicalBlock(scope: !3208, file: !383, line: 1516, column: 42)
!3213 = !DILocation(line: 1517, column: 30, scope: !3212, atomGroup: 23, atomRank: 1)
!3214 = !DILocation(line: 1518, column: 13, scope: !3212)
!3215 = !DILocation(line: 1521, column: 15, scope: !3110)
!3216 = !DILocation(line: 1521, column: 43, scope: !3110)
!3217 = !DILocation(line: 1521, column: 43, scope: !3110, atomGroup: 25, atomRank: 2)
!3218 = !DILocation(line: 1521, column: 13, scope: !3110, atomGroup: 25, atomRank: 1)
!3219 = !DILocation(line: 0, scope: !3108)
!3220 = !DILocation(line: 1522, column: 68, scope: !3108)
!3221 = !DILocation(line: 1522, column: 87, scope: !3108, atomGroup: 27, atomRank: 2)
!3222 = !DILocation(line: 1522, column: 118, scope: !3108)
!3223 = !DILocation(line: 1522, column: 137, scope: !3108, atomGroup: 28, atomRank: 2)
!3224 = !DILocation(line: 1522, column: 172, scope: !3108)
!3225 = !DILocation(line: 1523, column: 9, scope: !3109)
!3226 = !DILocation(line: 1524, column: 13, scope: !3227, atomGroup: 30, atomRank: 2)
!3227 = distinct !DILexicalBlock(scope: !3104, file: !383, line: 1524, column: 13)
!3228 = !DILocation(line: 0, scope: !3227)
!3229 = !DILocation(line: 1531, column: 9, scope: !3104)
!3230 = !DILocation(line: 1532, column: 9, scope: !3104)
!3231 = !DILocation(line: 1533, column: 9, scope: !3104)
!3232 = !DILocation(line: 1535, column: 15, scope: !3233, atomGroup: 31, atomRank: 1)
!3233 = distinct !DILexicalBlock(scope: !3097, file: !383, line: 1535, column: 9)
!3234 = !DILocation(line: 1536, column: 13, scope: !3235)
!3235 = distinct !DILexicalBlock(scope: !3236, file: !383, line: 1536, column: 13)
!3236 = distinct !DILexicalBlock(scope: !3233, file: !383, line: 1535, column: 21)
!3237 = !DILocation(line: 1536, column: 13, scope: !3235, atomGroup: 32, atomRank: 2)
!3238 = !DILocation(line: 1536, column: 13, scope: !3235, atomGroup: 32, atomRank: 1)
!3239 = !DILocation(line: 0, scope: !1389, inlinedAt: !3240)
!3240 = distinct !DILocation(line: 1537, column: 13, scope: !3241)
!3241 = distinct !DILexicalBlock(scope: !3235, file: !383, line: 1536, column: 27)
!3242 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !3240)
!3243 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3240)
!3244 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3240, atomGroup: 1, atomRank: 2)
!3245 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3240, atomGroup: 1, atomRank: 1)
!3246 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !3240)
!3247 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !3240)
!3248 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !3240)
!3249 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !3240)
!3250 = !DILocation(line: 0, scope: !1395, inlinedAt: !3240)
!3251 = !DILocation(line: 1538, column: 9, scope: !3241)
!3252 = !DILocation(line: 1541, column: 9, scope: !3253)
!3253 = distinct !DILexicalBlock(scope: !3254, file: !383, line: 1540, column: 21)
!3254 = distinct !DILexicalBlock(scope: !3097, file: !383, line: 1540, column: 9)
!3255 = !DILocation(line: 1542, column: 5, scope: !3253)
!3256 = !DILocation(line: 1543, column: 1, scope: !3097, atomGroup: 34, atomRank: 1)
!3257 = !DISubprogram(name: "BtlAct_GetPrev", scope: !383, file: !383, line: 81, type: !1041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3258 = distinct !DISubprogram(name: "BtlAct_SuperQuickLongBeamHandler", scope: !383, file: !383, line: 1549, type: !410, scopeLine: 1549, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3259, keyInstructions: true)
!3259 = !{!3260, !3261, !3262, !3263, !3264, !3267, !3271, !3272, !3273}
!3260 = !DILocalVariable(name: "chr", arg: 1, scope: !3258, file: !383, line: 1549, type: !412)
!3261 = !DILocalVariable(name: "phase", arg: 2, scope: !3258, file: !383, line: 1549, type: !5)
!3262 = !DILocalVariable(name: "timer", scope: !3258, file: !383, line: 1550, type: !1412)
!3263 = !DILocalVariable(name: "cls", scope: !3258, file: !383, line: 1551, type: !5)
!3264 = !DILocalVariable(name: "aim", scope: !3265, file: !383, line: 1563, type: !5)
!3265 = distinct !DILexicalBlock(scope: !3266, file: !383, line: 1562, column: 21)
!3266 = distinct !DILexicalBlock(scope: !3258, file: !383, line: 1562, column: 9)
!3267 = !DILocalVariable(name: "__r2l84", scope: !3268, file: !383, line: 1615, type: !5)
!3268 = distinct !DILexicalBlock(scope: !3269, file: !383, line: 1615, column: 14)
!3269 = distinct !DILexicalBlock(scope: !3270, file: !383, line: 1614, column: 54)
!3270 = distinct !DILexicalBlock(scope: !3265, file: !383, line: 1614, column: 13)
!3271 = !DILocalVariable(name: "__r2l85", scope: !3268, file: !383, line: 1615, type: !7)
!3272 = !DILocalVariable(name: "__r2l86", scope: !3268, file: !383, line: 1615, type: !7)
!3273 = !DILocalVariable(name: "__r2l87", scope: !3268, file: !383, line: 1615, type: !412)
!3274 = !DILocation(line: 0, scope: !3258)
!3275 = !DILocation(line: 1550, column: 35, scope: !3258, atomGroup: 1, atomRank: 3)
!3276 = !DILocation(line: 1550, column: 34, scope: !3258, atomGroup: 1, atomRank: 2)
!3277 = !DILocation(line: 1551, column: 15, scope: !3258, atomGroup: 2, atomRank: 2)
!3278 = !DILocation(line: 1553, column: 15, scope: !3279, atomGroup: 3, atomRank: 1)
!3279 = distinct !DILexicalBlock(scope: !3258, file: !383, line: 1553, column: 9)
!3280 = !DILocation(line: 1554, column: 34, scope: !3281)
!3281 = distinct !DILexicalBlock(scope: !3279, file: !383, line: 1553, column: 21)
!3282 = !DILocation(line: 1554, column: 41, scope: !3281)
!3283 = !DILocation(line: 1554, column: 9, scope: !3281)
!3284 = !DILocation(line: 1555, column: 9, scope: !3281)
!3285 = !DILocation(line: 0, scope: !424, inlinedAt: !3286)
!3286 = distinct !DILocation(line: 1556, column: 9, scope: !3281)
!3287 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !3286, atomGroup: 2, atomRank: 1)
!3288 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !3286)
!3289 = !DILocation(line: 1557, column: 9, scope: !3281)
!3290 = !DILocation(line: 1558, column: 13, scope: !3291)
!3291 = distinct !DILexicalBlock(scope: !3281, file: !383, line: 1558, column: 13)
!3292 = !DILocation(line: 1558, column: 33, scope: !3291, atomGroup: 4, atomRank: 2)
!3293 = !DILocation(line: 1558, column: 33, scope: !3291, atomGroup: 4, atomRank: 1)
!3294 = !DILocation(line: 1559, column: 13, scope: !3295)
!3295 = distinct !DILexicalBlock(scope: !3291, file: !383, line: 1558, column: 42)
!3296 = !DILocation(line: 1560, column: 9, scope: !3295)
!3297 = !DILocation(line: 0, scope: !3265)
!3298 = !DILocation(line: 1565, column: 13, scope: !3299)
!3299 = distinct !DILexicalBlock(scope: !3265, file: !383, line: 1565, column: 13)
!3300 = !DILocation(line: 1565, column: 42, scope: !3299, atomGroup: 7, atomRank: 1)
!3301 = !DILocation(line: 1568, column: 17, scope: !3265, atomGroup: 9, atomRank: 2)
!3302 = !DILocation(line: 1568, column: 9, scope: !3265, atomGroup: 9, atomRank: 1)
!3303 = !DILocation(line: 1572, column: 13, scope: !3304)
!3304 = distinct !DILexicalBlock(scope: !3265, file: !383, line: 1568, column: 37)
!3305 = !DILocation(line: 1574, column: 45, scope: !3304)
!3306 = !DILocation(line: 1574, column: 59, scope: !3304)
!3307 = !DILocation(line: 1574, column: 13, scope: !3304)
!3308 = !DILocation(line: 1575, column: 18, scope: !3304)
!3309 = !DILocation(line: 1575, column: 25, scope: !3304, atomGroup: 11, atomRank: 1)
!3310 = !DILocation(line: 1576, column: 13, scope: !3304, atomGroup: 12, atomRank: 1)
!3311 = !DILocation(line: 1580, column: 13, scope: !3304)
!3312 = !DILocation(line: 1581, column: 45, scope: !3304)
!3313 = !DILocation(line: 1581, column: 59, scope: !3304)
!3314 = !DILocation(line: 1581, column: 13, scope: !3304)
!3315 = !DILocation(line: 1582, column: 13, scope: !3304)
!3316 = !DILocation(line: 0, scope: !756, inlinedAt: !3317)
!3317 = distinct !DILocation(line: 1583, column: 13, scope: !3304)
!3318 = !DILocation(line: 335, column: 13, scope: !756, inlinedAt: !3317, atomGroup: 2, atomRank: 2)
!3319 = !DILocation(line: 335, column: 5, scope: !756, inlinedAt: !3317, atomGroup: 2, atomRank: 1)
!3320 = !DILocation(line: 0, scope: !763, inlinedAt: !3317)
!3321 = !DILocation(line: 353, column: 131, scope: !763, inlinedAt: !3317)
!3322 = !DILocation(line: 353, column: 156, scope: !763, inlinedAt: !3317)
!3323 = !DILocation(line: 353, column: 158, scope: !763, inlinedAt: !3317)
!3324 = !DILocation(line: 353, column: 113, scope: !763, inlinedAt: !3317, atomGroup: 11, atomRank: 2)
!3325 = !DILocation(line: 353, column: 206, scope: !763, inlinedAt: !3317)
!3326 = !DILocation(line: 354, column: 5, scope: !764, inlinedAt: !3317)
!3327 = !DILocation(line: 1584, column: 17, scope: !3328)
!3328 = distinct !DILexicalBlock(scope: !3304, file: !383, line: 1584, column: 17)
!3329 = !DILocation(line: 1584, column: 17, scope: !3328, atomGroup: 13, atomRank: 2)
!3330 = !DILocation(line: 1584, column: 17, scope: !3328, atomGroup: 13, atomRank: 1)
!3331 = !DILocation(line: 1585, column: 17, scope: !3332)
!3332 = distinct !DILexicalBlock(scope: !3328, file: !383, line: 1584, column: 37)
!3333 = !DILocation(line: 1586, column: 13, scope: !3332)
!3334 = !DILocation(line: 1591, column: 13, scope: !3304)
!3335 = !DILocation(line: 1592, column: 45, scope: !3304)
!3336 = !DILocation(line: 1592, column: 59, scope: !3304)
!3337 = !DILocation(line: 1592, column: 13, scope: !3304)
!3338 = !DILocation(line: 1593, column: 13, scope: !3304, atomGroup: 15, atomRank: 1)
!3339 = !DILocation(line: 1597, column: 13, scope: !3304)
!3340 = !DILocation(line: 1598, column: 17, scope: !3341)
!3341 = distinct !DILexicalBlock(scope: !3304, file: !383, line: 1598, column: 17)
!3342 = !DILocation(line: 1598, column: 17, scope: !3341, atomGroup: 16, atomRank: 2)
!3343 = !DILocation(line: 1598, column: 17, scope: !3341, atomGroup: 16, atomRank: 1)
!3344 = !DILocation(line: 1598, column: 26, scope: !3341, atomGroup: 17, atomRank: 2)
!3345 = !DILocation(line: 1598, column: 26, scope: !3341, atomGroup: 17, atomRank: 1)
!3346 = !DILocation(line: 1599, column: 17, scope: !3347)
!3347 = distinct !DILexicalBlock(scope: !3341, file: !383, line: 1598, column: 33)
!3348 = !DILocation(line: 1600, column: 13, scope: !3347)
!3349 = !DILocation(line: 1601, column: 17, scope: !3350)
!3350 = distinct !DILexicalBlock(scope: !3304, file: !383, line: 1601, column: 17)
!3351 = !DILocation(line: 1601, column: 17, scope: !3350, atomGroup: 18, atomRank: 2)
!3352 = !DILocation(line: 1601, column: 17, scope: !3350, atomGroup: 18, atomRank: 1)
!3353 = !DILocation(line: 1602, column: 45, scope: !3354)
!3354 = distinct !DILexicalBlock(scope: !3350, file: !383, line: 1601, column: 46)
!3355 = !DILocation(line: 1602, column: 59, scope: !3354)
!3356 = !DILocation(line: 1602, column: 17, scope: !3354)
!3357 = !DILocation(line: 1603, column: 24, scope: !3354, atomGroup: 19, atomRank: 1)
!3358 = !DILocation(line: 1604, column: 13, scope: !3354)
!3359 = !DILocation(line: 1609, column: 17, scope: !3360)
!3360 = distinct !DILexicalBlock(scope: !3304, file: !383, line: 1609, column: 17)
!3361 = !DILocation(line: 1609, column: 17, scope: !3360, atomGroup: 21, atomRank: 2)
!3362 = !DILocation(line: 1609, column: 17, scope: !3360, atomGroup: 21, atomRank: 1)
!3363 = !DILocation(line: 1610, column: 17, scope: !3364)
!3364 = distinct !DILexicalBlock(scope: !3360, file: !383, line: 1609, column: 42)
!3365 = !DILocation(line: 1610, column: 30, scope: !3364, atomGroup: 22, atomRank: 1)
!3366 = !DILocation(line: 1611, column: 13, scope: !3364)
!3367 = !DILocation(line: 1614, column: 15, scope: !3270)
!3368 = !DILocation(line: 1614, column: 43, scope: !3270)
!3369 = !DILocation(line: 1614, column: 43, scope: !3270, atomGroup: 24, atomRank: 2)
!3370 = !DILocation(line: 1614, column: 13, scope: !3270, atomGroup: 24, atomRank: 1)
!3371 = !DILocation(line: 0, scope: !3268)
!3372 = !DILocation(line: 1615, column: 68, scope: !3268)
!3373 = !DILocation(line: 1615, column: 87, scope: !3268, atomGroup: 26, atomRank: 2)
!3374 = !DILocation(line: 1615, column: 118, scope: !3268)
!3375 = !DILocation(line: 1615, column: 137, scope: !3268, atomGroup: 27, atomRank: 2)
!3376 = !DILocation(line: 1615, column: 172, scope: !3268)
!3377 = !DILocation(line: 1616, column: 9, scope: !3269)
!3378 = !DILocation(line: 1617, column: 13, scope: !3379, atomGroup: 29, atomRank: 2)
!3379 = distinct !DILexicalBlock(scope: !3265, file: !383, line: 1617, column: 13)
!3380 = !DILocation(line: 0, scope: !3379)
!3381 = !DILocation(line: 1624, column: 9, scope: !3265)
!3382 = !DILocation(line: 1625, column: 9, scope: !3265)
!3383 = !DILocation(line: 1626, column: 9, scope: !3265)
!3384 = !DILocation(line: 1628, column: 15, scope: !3385, atomGroup: 30, atomRank: 1)
!3385 = distinct !DILexicalBlock(scope: !3258, file: !383, line: 1628, column: 9)
!3386 = !DILocation(line: 1629, column: 13, scope: !3387)
!3387 = distinct !DILexicalBlock(scope: !3388, file: !383, line: 1629, column: 13)
!3388 = distinct !DILexicalBlock(scope: !3385, file: !383, line: 1628, column: 21)
!3389 = !DILocation(line: 1629, column: 13, scope: !3387, atomGroup: 31, atomRank: 2)
!3390 = !DILocation(line: 1629, column: 13, scope: !3387, atomGroup: 31, atomRank: 1)
!3391 = !DILocation(line: 0, scope: !1389, inlinedAt: !3392)
!3392 = distinct !DILocation(line: 1630, column: 13, scope: !3393)
!3393 = distinct !DILexicalBlock(scope: !3387, file: !383, line: 1629, column: 27)
!3394 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !3392)
!3395 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3392)
!3396 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3392, atomGroup: 1, atomRank: 2)
!3397 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !3392, atomGroup: 1, atomRank: 1)
!3398 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !3392)
!3399 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !3392)
!3400 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !3392)
!3401 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !3392)
!3402 = !DILocation(line: 0, scope: !1395, inlinedAt: !3392)
!3403 = !DILocation(line: 1631, column: 9, scope: !3393)
!3404 = !DILocation(line: 1634, column: 9, scope: !3405)
!3405 = distinct !DILexicalBlock(scope: !3406, file: !383, line: 1633, column: 21)
!3406 = distinct !DILexicalBlock(scope: !3258, file: !383, line: 1633, column: 9)
!3407 = !DILocation(line: 1635, column: 5, scope: !3405)
!3408 = !DILocation(line: 1636, column: 1, scope: !3258, atomGroup: 33, atomRank: 1)
!3409 = distinct !DISubprogram(name: "BtlAct_SuperRushDashHandler", scope: !383, file: !383, line: 1828, type: !168, scopeLine: 1828, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3410, keyInstructions: true)
!3410 = !{!3411, !3412, !3413, !3414, !3415, !3416, !3420, !3421, !3424, !3425, !3426, !3427, !3430, !3433, !3434, !3435, !3436, !3437, !3439, !3440, !3444, !3445, !3448}
!3411 = !DILocalVariable(name: "chr", arg: 1, scope: !3409, file: !383, line: 1828, type: !11)
!3412 = !DILocalVariable(name: "phase", arg: 2, scope: !3409, file: !383, line: 1828, type: !5)
!3413 = !DILocalVariable(name: "still", scope: !3409, file: !383, line: 1829, type: !1412)
!3414 = !DILocalVariable(name: "frames", scope: !3409, file: !383, line: 1830, type: !1412)
!3415 = !DILocalVariable(name: "slot", scope: !3409, file: !383, line: 1831, type: !5)
!3416 = !DILocalVariable(name: "__r2l88", scope: !3417, file: !383, line: 1843, type: !7)
!3417 = distinct !DILexicalBlock(scope: !3418, file: !383, line: 1843, column: 10)
!3418 = distinct !DILexicalBlock(scope: !3419, file: !383, line: 1833, column: 21)
!3419 = distinct !DILexicalBlock(scope: !3409, file: !383, line: 1833, column: 9)
!3420 = !DILocalVariable(name: "__r2l89", scope: !3417, file: !383, line: 1843, type: !11)
!3421 = !DILocalVariable(name: "pose", scope: !3422, file: !383, line: 1855, type: !179)
!3422 = distinct !DILexicalBlock(scope: !3423, file: !383, line: 1854, column: 21)
!3423 = distinct !DILexicalBlock(scope: !3409, file: !383, line: 1854, column: 9)
!3424 = !DILocalVariable(name: "moving", scope: !3422, file: !383, line: 1856, type: !5)
!3425 = !DILocalVariable(name: "lean", scope: !3422, file: !383, line: 1857, type: !99)
!3426 = !DILocalVariable(name: "blend", scope: !3422, file: !383, line: 1858, type: !99)
!3427 = !DILocalVariable(name: "speed", scope: !3428, file: !383, line: 1916, type: !99)
!3428 = distinct !DILexicalBlock(scope: !3429, file: !383, line: 1915, column: 21)
!3429 = distinct !DILexicalBlock(scope: !3422, file: !383, line: 1915, column: 13)
!3430 = !DILocalVariable(name: "yawAccel", scope: !3431, file: !383, line: 1921, type: !99)
!3431 = distinct !DILexicalBlock(scope: !3432, file: !383, line: 1920, column: 20)
!3432 = distinct !DILexicalBlock(scope: !3428, file: !383, line: 1918, column: 17)
!3433 = !DILocalVariable(name: "pitchAccel", scope: !3431, file: !383, line: 1922, type: !99)
!3434 = !DILocalVariable(name: "yawMax", scope: !3431, file: !383, line: 1923, type: !99)
!3435 = !DILocalVariable(name: "pitchMax", scope: !3431, file: !383, line: 1924, type: !99)
!3436 = !DILocalVariable(name: "ratio", scope: !3431, file: !383, line: 1925, type: !99)
!3437 = !DILocalVariable(name: "__r2l90", scope: !3438, file: !383, line: 1925, type: !100)
!3438 = distinct !DILexicalBlock(scope: !3431, file: !383, line: 1925, column: 30)
!3439 = !DILocalVariable(name: "__r2l91", scope: !3438, file: !383, line: 1925, type: !100)
!3440 = !DILocalVariable(name: "__r2l92", scope: !3441, file: !383, line: 1945, type: !99)
!3441 = distinct !DILexicalBlock(scope: !3442, file: !383, line: 1945, column: 14)
!3442 = distinct !DILexicalBlock(scope: !3443, file: !383, line: 1944, column: 357)
!3443 = distinct !DILexicalBlock(scope: !3422, file: !383, line: 1944, column: 13)
!3444 = !DILocalVariable(name: "__r2l93", scope: !3441, file: !383, line: 1945, type: !11)
!3445 = !DILocalVariable(name: "pose", scope: !3446, file: !383, line: 1960, type: !179)
!3446 = distinct !DILexicalBlock(scope: !3447, file: !383, line: 1959, column: 21)
!3447 = distinct !DILexicalBlock(scope: !3409, file: !383, line: 1959, column: 9)
!3448 = !DILocalVariable(name: "stop", scope: !3449, file: !383, line: 1984, type: !5)
!3449 = distinct !DILexicalBlock(scope: !3450, file: !383, line: 1983, column: 25)
!3450 = distinct !DILexicalBlock(scope: !3446, file: !383, line: 1962, column: 155)
!3451 = !DILocation(line: 0, scope: !3409)
!3452 = !DILocation(line: 1829, column: 40, scope: !3409)
!3453 = !DILocation(line: 1829, column: 35, scope: !3409, atomGroup: 1, atomRank: 3)
!3454 = !DILocation(line: 1829, column: 34, scope: !3409, atomGroup: 1, atomRank: 2)
!3455 = !DILocation(line: 1830, column: 36, scope: !3409, atomGroup: 2, atomRank: 3)
!3456 = !DILocation(line: 1830, column: 35, scope: !3409, atomGroup: 2, atomRank: 2)
!3457 = !DILocation(line: 1831, column: 16, scope: !3409, atomGroup: 3, atomRank: 2)
!3458 = !DILocation(line: 1833, column: 15, scope: !3419, atomGroup: 4, atomRank: 1)
!3459 = !DILocation(line: 1834, column: 196, scope: !3418)
!3460 = !DILocation(line: 1834, column: 203, scope: !3418)
!3461 = !DILocation(line: 1834, column: 9, scope: !3418)
!3462 = !DILocation(line: 1835, column: 9, scope: !3418)
!3463 = !DILocation(line: 1836, column: 9, scope: !3418)
!3464 = !DILocation(line: 1837, column: 9, scope: !3418)
!3465 = !DILocation(line: 1838, column: 9, scope: !3418)
!3466 = !DILocation(line: 0, scope: !983, inlinedAt: !3467)
!3467 = distinct !DILocation(line: 1839, column: 9, scope: !3418)
!3468 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !3467, atomGroup: 1, atomRank: 1)
!3469 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !3467)
!3470 = !DILocation(line: 0, scope: !424, inlinedAt: !3471)
!3471 = distinct !DILocation(line: 1840, column: 9, scope: !3418)
!3472 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !3471, atomGroup: 2, atomRank: 1)
!3473 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !3471)
!3474 = !DILocation(line: 0, scope: !434, inlinedAt: !3475)
!3475 = distinct !DILocation(line: 1841, column: 9, scope: !3418)
!3476 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !3475, atomGroup: 5, atomRank: 1)
!3477 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !3475)
!3478 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !3475)
!3479 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !3475, atomGroup: 2, atomRank: 1)
!3480 = !DILocation(line: 0, scope: !409, inlinedAt: !3481)
!3481 = distinct !DILocation(line: 1842, column: 9, scope: !3418)
!3482 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !3481, atomGroup: 2, atomRank: 1)
!3483 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !3481)
!3484 = !DILocation(line: 1843, column: 35, scope: !3417)
!3485 = !DILocation(line: 1843, column: 208, scope: !3417, atomGroup: 5, atomRank: 2)
!3486 = !DILocation(line: 0, scope: !3417)
!3487 = !DILocation(line: 1843, column: 243, scope: !3417)
!3488 = !DILocation(line: 1844, column: 9, scope: !3418)
!3489 = !DILocation(line: 1845, column: 9, scope: !3418)
!3490 = !DILocation(line: 1846, column: 17, scope: !3418, atomGroup: 7, atomRank: 2)
!3491 = !DILocation(line: 1846, column: 9, scope: !3418, atomGroup: 7, atomRank: 1)
!3492 = !DILocation(line: 1850, column: 30, scope: !3493)
!3493 = distinct !DILexicalBlock(scope: !3418, file: !383, line: 1846, column: 41)
!3494 = !DILocation(line: 1850, column: 30, scope: !3493, atomGroup: 8, atomRank: 2)
!3495 = !DILocation(line: 1850, column: 30, scope: !3493, atomGroup: 8, atomRank: 1)
!3496 = !DILocation(line: 1851, column: 17, scope: !3493, atomGroup: 9, atomRank: 1)
!3497 = !DILocation(line: 1855, column: 42, scope: !3422, atomGroup: 11, atomRank: 2)
!3498 = !DILocation(line: 0, scope: !3422)
!3499 = !DILocation(line: 1860, column: 17, scope: !3422, atomGroup: 14, atomRank: 2)
!3500 = !DILocation(line: 1860, column: 9, scope: !3422, atomGroup: 14, atomRank: 1)
!3501 = !DILocation(line: 1864, column: 238, scope: !3502)
!3502 = distinct !DILexicalBlock(scope: !3422, file: !383, line: 1860, column: 155)
!3503 = !DILocation(line: 1864, column: 252, scope: !3502)
!3504 = !DILocation(line: 1864, column: 17, scope: !3502)
!3505 = !DILocation(line: 0, scope: !449, inlinedAt: !3506)
!3506 = distinct !DILocation(line: 1865, column: 17, scope: !3502)
!3507 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !3506)
!3508 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !3506)
!3509 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !3506)
!3510 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !3506)
!3511 = !DILocation(line: 0, scope: !455, inlinedAt: !3506)
!3512 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !3506)
!3513 = !DILocation(line: 0, scope: !489, inlinedAt: !3514)
!3514 = distinct !DILocation(line: 1867, column: 17, scope: !3502)
!3515 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !3514)
!3516 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !3514, atomGroup: 1, atomRank: 1)
!3517 = !DILocation(line: 1868, column: 17, scope: !3502, atomGroup: 16, atomRank: 1)
!3518 = !DILocation(line: 1872, column: 238, scope: !3502)
!3519 = !DILocation(line: 1872, column: 252, scope: !3502)
!3520 = !DILocation(line: 1872, column: 17, scope: !3502)
!3521 = !DILocation(line: 0, scope: !449, inlinedAt: !3522)
!3522 = distinct !DILocation(line: 1873, column: 17, scope: !3502)
!3523 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !3522)
!3524 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !3522)
!3525 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !3522)
!3526 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !3522)
!3527 = !DILocation(line: 0, scope: !455, inlinedAt: !3522)
!3528 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !3522)
!3529 = !DILocation(line: 0, scope: !489, inlinedAt: !3530)
!3530 = distinct !DILocation(line: 1875, column: 17, scope: !3502)
!3531 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !3530)
!3532 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !3530, atomGroup: 1, atomRank: 1)
!3533 = !DILocation(line: 1876, column: 17, scope: !3502, atomGroup: 18, atomRank: 1)
!3534 = !DILocation(line: 1880, column: 238, scope: !3502)
!3535 = !DILocation(line: 1880, column: 252, scope: !3502)
!3536 = !DILocation(line: 1880, column: 17, scope: !3502)
!3537 = !DILocation(line: 0, scope: !489, inlinedAt: !3538)
!3538 = distinct !DILocation(line: 1881, column: 17, scope: !3502)
!3539 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !3538)
!3540 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !3538, atomGroup: 1, atomRank: 1)
!3541 = !DILocation(line: 1882, column: 21, scope: !3542)
!3542 = distinct !DILexicalBlock(scope: !3502, file: !383, line: 1882, column: 21)
!3543 = !DILocation(line: 1882, column: 21, scope: !3542, atomGroup: 19, atomRank: 2)
!3544 = !DILocation(line: 1882, column: 21, scope: !3542, atomGroup: 19, atomRank: 1)
!3545 = !DILocation(line: 1883, column: 21, scope: !3546)
!3546 = distinct !DILexicalBlock(scope: !3542, file: !383, line: 1882, column: 159)
!3547 = !DILocation(line: 1884, column: 21, scope: !3546)
!3548 = !DILocation(line: 1885, column: 21, scope: !3546)
!3549 = !DILocation(line: 1886, column: 17, scope: !3546)
!3550 = !DILocation(line: 1887, column: 17, scope: !3502)
!3551 = !DILocation(line: 1888, column: 17, scope: !3502)
!3552 = !DILocation(line: 1890, column: 22, scope: !3553)
!3553 = distinct !DILexicalBlock(scope: !3502, file: !383, line: 1890, column: 21)
!3554 = !DILocation(line: 1890, column: 35, scope: !3553)
!3555 = !DILocation(line: 1890, column: 35, scope: !3553, atomGroup: 21, atomRank: 2)
!3556 = !DILocation(line: 1890, column: 40, scope: !3553, atomGroup: 21, atomRank: 1)
!3557 = !DILocation(line: 1890, column: 44, scope: !3553)
!3558 = !DILocation(line: 1890, column: 44, scope: !3553, atomGroup: 22, atomRank: 2)
!3559 = !DILocation(line: 1890, column: 181, scope: !3553, atomGroup: 22, atomRank: 1)
!3560 = !DILocation(line: 1890, column: 185, scope: !3553)
!3561 = !DILocation(line: 1890, column: 185, scope: !3553, atomGroup: 23, atomRank: 2)
!3562 = !DILocation(line: 1890, column: 181, scope: !3553, atomGroup: 23, atomRank: 1)
!3563 = !DILocation(line: 1891, column: 21, scope: !3564)
!3564 = distinct !DILexicalBlock(scope: !3553, file: !383, line: 1890, column: 206)
!3565 = !DILocation(line: 1892, column: 17, scope: !3564)
!3566 = !DILocation(line: 1893, column: 24, scope: !3502, atomGroup: 24, atomRank: 2)
!3567 = !DILocation(line: 1894, column: 17, scope: !3502, atomGroup: 25, atomRank: 1)
!3568 = !DILocation(line: 1899, column: 17, scope: !3502)
!3569 = !DILocation(line: 1901, column: 17, scope: !3502)
!3570 = !DILocation(line: 1902, column: 17, scope: !3502)
!3571 = !DILocation(line: 1903, column: 17, scope: !3502)
!3572 = !DILocation(line: 1904, column: 17, scope: !3502)
!3573 = !DILocation(line: 1905, column: 17, scope: !3502, atomGroup: 28, atomRank: 1)
!3574 = !DILocation(line: 1909, column: 21, scope: !3575)
!3575 = distinct !DILexicalBlock(scope: !3502, file: !383, line: 1909, column: 21)
!3576 = !DILocation(line: 1909, column: 21, scope: !3575, atomGroup: 29, atomRank: 2)
!3577 = !DILocation(line: 1909, column: 21, scope: !3575, atomGroup: 29, atomRank: 1)
!3578 = !DILocation(line: 1910, column: 21, scope: !3579)
!3579 = distinct !DILexicalBlock(scope: !3575, file: !383, line: 1909, column: 188)
!3580 = !DILocation(line: 1910, column: 34, scope: !3579, atomGroup: 30, atomRank: 1)
!3581 = !DILocation(line: 1911, column: 17, scope: !3579)
!3582 = !DILocation(line: 1912, column: 40, scope: !3502)
!3583 = !DILocation(line: 1912, column: 38, scope: !3502, atomGroup: 31, atomRank: 2)
!3584 = !DILocation(line: 1913, column: 17, scope: !3502, atomGroup: 32, atomRank: 1)
!3585 = !DILocation(line: 1916, column: 25, scope: !3428, atomGroup: 34, atomRank: 2)
!3586 = !DILocation(line: 0, scope: !3428)
!3587 = !DILocation(line: 1918, column: 17, scope: !3432)
!3588 = !DILocation(line: 1918, column: 30, scope: !3432)
!3589 = !DILocation(line: 1918, column: 30, scope: !3432, atomGroup: 35, atomRank: 2)
!3590 = !DILocation(line: 1918, column: 30, scope: !3432, atomGroup: 35, atomRank: 1)
!3591 = !DILocation(line: 1919, column: 17, scope: !3592)
!3592 = distinct !DILexicalBlock(scope: !3432, file: !383, line: 1918, column: 35)
!3593 = !DILocation(line: 1920, column: 13, scope: !3592)
!3594 = !DILocation(line: 1921, column: 32, scope: !3431, atomGroup: 36, atomRank: 2)
!3595 = !DILocation(line: 0, scope: !3431)
!3596 = !DILocation(line: 1922, column: 34, scope: !3431, atomGroup: 37, atomRank: 2)
!3597 = !DILocation(line: 1923, column: 30, scope: !3431, atomGroup: 38, atomRank: 2)
!3598 = !DILocation(line: 1924, column: 32, scope: !3431, atomGroup: 39, atomRank: 2)
!3599 = !DILocation(line: 0, scope: !3438)
!3600 = !DILocation(line: 1925, column: 94, scope: !3438)
!3601 = !DILocation(line: 1925, column: 115, scope: !3438, atomGroup: 42, atomRank: 2)
!3602 = !DILocation(line: 1925, column: 133, scope: !3438, atomGroup: 40, atomRank: 2)
!3603 = !DILocation(line: 1927, column: 82, scope: !3431)
!3604 = !DILocation(line: 1927, column: 100, scope: !3431)
!3605 = !DILocation(line: 1927, column: 17, scope: !3431)
!3606 = !DILocation(line: 1928, column: 17, scope: !3431)
!3607 = !DILocation(line: 1929, column: 17, scope: !3431)
!3608 = !DILocation(line: 1930, column: 17, scope: !3431)
!3609 = !DILocation(line: 1931, column: 17, scope: !3431)
!3610 = !DILocation(line: 1933, column: 13, scope: !3428)
!3611 = !DILocation(line: 1934, column: 9, scope: !3428)
!3612 = !DILocation(line: 1935, column: 13, scope: !3613)
!3613 = distinct !DILexicalBlock(scope: !3429, file: !383, line: 1934, column: 16)
!3614 = !DILocation(line: 1937, column: 9, scope: !3422)
!3615 = !DILocation(line: 1938, column: 9, scope: !3422)
!3616 = !DILocation(line: 1939, column: 9, scope: !3422)
!3617 = !DILocation(line: 1940, column: 9, scope: !3422)
!3618 = !DILocation(line: 1941, column: 13, scope: !3619)
!3619 = distinct !DILexicalBlock(scope: !3422, file: !383, line: 1941, column: 13)
!3620 = !DILocation(line: 1941, column: 26, scope: !3619)
!3621 = !DILocation(line: 1941, column: 26, scope: !3619, atomGroup: 43, atomRank: 2)
!3622 = !DILocation(line: 1941, column: 26, scope: !3619, atomGroup: 43, atomRank: 1)
!3623 = !DILocation(line: 1942, column: 13, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3619, file: !383, line: 1941, column: 31)
!3625 = !DILocation(line: 1943, column: 9, scope: !3624)
!3626 = !DILocation(line: 1944, column: 13, scope: !3443)
!3627 = !DILocation(line: 1944, column: 13, scope: !3443, atomGroup: 44, atomRank: 2)
!3628 = !DILocation(line: 1944, column: 177, scope: !3443, atomGroup: 44, atomRank: 1)
!3629 = !DILocation(line: 1944, column: 180, scope: !3443)
!3630 = !DILocation(line: 1944, column: 351, scope: !3443, atomGroup: 45, atomRank: 2)
!3631 = !DILocation(line: 1944, column: 177, scope: !3443, atomGroup: 45, atomRank: 1)
!3632 = !DILocation(line: 1945, column: 60, scope: !3441)
!3633 = !DILocation(line: 1945, column: 39, scope: !3441)
!3634 = !DILocation(line: 1945, column: 100, scope: !3441, atomGroup: 46, atomRank: 2)
!3635 = !DILocation(line: 0, scope: !3441)
!3636 = !DILocation(line: 1945, column: 138, scope: !3441)
!3637 = !DILocation(line: 1946, column: 9, scope: !3442)
!3638 = !DILocation(line: 1947, column: 223, scope: !3422)
!3639 = !DILocation(line: 1947, column: 9, scope: !3422)
!3640 = !DILocation(line: 1948, column: 13, scope: !3641)
!3641 = distinct !DILexicalBlock(scope: !3422, file: !383, line: 1948, column: 13)
!3642 = !DILocation(line: 1948, column: 13, scope: !3641, atomGroup: 48, atomRank: 2)
!3643 = !DILocation(line: 1948, column: 13, scope: !3641, atomGroup: 48, atomRank: 1)
!3644 = !DILocation(line: 1949, column: 13, scope: !3645)
!3645 = distinct !DILexicalBlock(scope: !3641, file: !383, line: 1948, column: 208)
!3646 = !DILocation(line: 1950, column: 13, scope: !3645)
!3647 = !DILocation(line: 1951, column: 13, scope: !3645)
!3648 = !DILocation(line: 1952, column: 17, scope: !3649)
!3649 = distinct !DILexicalBlock(scope: !3645, file: !383, line: 1952, column: 17)
!3650 = !DILocation(line: 1952, column: 17, scope: !3649, atomGroup: 49, atomRank: 2)
!3651 = !DILocation(line: 1952, column: 17, scope: !3649, atomGroup: 49, atomRank: 1)
!3652 = !DILocation(line: 1953, column: 17, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !3649, file: !383, line: 1952, column: 193)
!3654 = !DILocation(line: 1954, column: 17, scope: !3653)
!3655 = !DILocation(line: 1955, column: 17, scope: !3653)
!3656 = !DILocation(line: 1956, column: 13, scope: !3653)
!3657 = !DILocation(line: 1960, column: 42, scope: !3446, atomGroup: 51, atomRank: 2)
!3658 = !DILocation(line: 0, scope: !3446)
!3659 = !DILocation(line: 1962, column: 17, scope: !3446, atomGroup: 52, atomRank: 2)
!3660 = !DILocation(line: 1962, column: 9, scope: !3446, atomGroup: 52, atomRank: 1)
!3661 = !DILocation(line: 1976, column: 22, scope: !3662)
!3662 = distinct !DILexicalBlock(scope: !3450, file: !383, line: 1976, column: 21)
!3663 = !DILocation(line: 1976, column: 35, scope: !3662)
!3664 = !DILocation(line: 1976, column: 35, scope: !3662, atomGroup: 54, atomRank: 2)
!3665 = !DILocation(line: 1976, column: 40, scope: !3662, atomGroup: 54, atomRank: 1)
!3666 = !DILocation(line: 1976, column: 43, scope: !3662)
!3667 = !DILocation(line: 1976, column: 43, scope: !3662, atomGroup: 55, atomRank: 2)
!3668 = !DILocation(line: 1976, column: 40, scope: !3662, atomGroup: 55, atomRank: 1)
!3669 = !DILocation(line: 1977, column: 214, scope: !3670)
!3670 = distinct !DILexicalBlock(scope: !3662, file: !383, line: 1976, column: 211)
!3671 = !DILocation(line: 1977, column: 228, scope: !3670)
!3672 = !DILocation(line: 1977, column: 21, scope: !3670)
!3673 = !DILocation(line: 1978, column: 27, scope: !3670)
!3674 = !DILocation(line: 1978, column: 33, scope: !3670, atomGroup: 56, atomRank: 1)
!3675 = !DILocation(line: 1979, column: 17, scope: !3670)
!3676 = !DILocation(line: 0, scope: !3449)
!3677 = !DILocation(line: 1986, column: 40, scope: !3678)
!3678 = distinct !DILexicalBlock(scope: !3449, file: !383, line: 1986, column: 21)
!3679 = !DILocation(line: 1986, column: 33, scope: !3678)
!3680 = !DILocation(line: 1986, column: 21, scope: !3678)
!3681 = !DILocation(line: 1986, column: 47, scope: !3678, atomGroup: 59, atomRank: 2)
!3682 = !DILocation(line: 1986, column: 47, scope: !3678, atomGroup: 59, atomRank: 1)
!3683 = !DILocation(line: 1987, column: 25, scope: !3684)
!3684 = distinct !DILexicalBlock(scope: !3685, file: !383, line: 1987, column: 25)
!3685 = distinct !DILexicalBlock(scope: !3678, file: !383, line: 1986, column: 64)
!3686 = !DILocation(line: 1987, column: 25, scope: !3684, atomGroup: 60, atomRank: 2)
!3687 = !DILocation(line: 1987, column: 25, scope: !3684, atomGroup: 60, atomRank: 1)
!3688 = !DILocation(line: 1987, column: 34, scope: !3684, atomGroup: 61, atomRank: 2)
!3689 = !DILocation(line: 1987, column: 34, scope: !3684, atomGroup: 61, atomRank: 1)
!3690 = !DILocation(line: 1988, column: 31, scope: !3691)
!3691 = distinct !DILexicalBlock(scope: !3684, file: !383, line: 1987, column: 41)
!3692 = !DILocation(line: 1988, column: 37, scope: !3691, atomGroup: 62, atomRank: 1)
!3693 = !DILocation(line: 1990, column: 21, scope: !3691)
!3694 = !DILocation(line: 1992, column: 28, scope: !3695, atomGroup: 64, atomRank: 1)
!3695 = distinct !DILexicalBlock(scope: !3678, file: !383, line: 1991, column: 24)
!3696 = !DILocation(line: 1994, column: 26, scope: !3697)
!3697 = distinct !DILexicalBlock(scope: !3449, file: !383, line: 1994, column: 21)
!3698 = !DILocation(line: 1994, column: 26, scope: !3697, atomGroup: 65, atomRank: 2)
!3699 = !DILocation(line: 1994, column: 26, scope: !3697, atomGroup: 65, atomRank: 1)
!3700 = !DILocation(line: 1994, column: 21, scope: !3697)
!3701 = !DILocation(line: 1994, column: 38, scope: !3697)
!3702 = !DILocation(line: 1994, column: 215, scope: !3697)
!3703 = !DILocation(line: 1994, column: 36, scope: !3697, atomGroup: 66, atomRank: 2)
!3704 = !DILocation(line: 1994, column: 36, scope: !3697, atomGroup: 66, atomRank: 1)
!3705 = !DILocation(line: 1995, column: 27, scope: !3706)
!3706 = distinct !DILexicalBlock(scope: !3697, file: !383, line: 1994, column: 232)
!3707 = !DILocation(line: 1995, column: 33, scope: !3706, atomGroup: 67, atomRank: 1)
!3708 = !DILocation(line: 1997, column: 17, scope: !3706)
!3709 = !DILocation(line: 1998, column: 22, scope: !3710)
!3710 = distinct !DILexicalBlock(scope: !3449, file: !383, line: 1998, column: 21)
!3711 = !DILocation(line: 2001, column: 21, scope: !3712)
!3712 = distinct !DILexicalBlock(scope: !3449, file: !383, line: 2001, column: 21)
!3713 = !DILocation(line: 2001, column: 21, scope: !3712, atomGroup: 71, atomRank: 2)
!3714 = !DILocation(line: 2001, column: 21, scope: !3712, atomGroup: 71, atomRank: 1)
!3715 = !DILocation(line: 2002, column: 27, scope: !3716)
!3716 = distinct !DILexicalBlock(scope: !3712, file: !383, line: 2001, column: 189)
!3717 = !DILocation(line: 2002, column: 33, scope: !3716, atomGroup: 72, atomRank: 1)
!3718 = !DILocation(line: 2005, column: 21, scope: !3719, atomGroup: 212, atomRank: 1)
!3719 = distinct !DILexicalBlock(scope: !3449, file: !383, line: 2005, column: 21)
!3720 = !DILocation(line: 1998, column: 22, scope: !3710, atomGroup: 69, atomRank: 2)
!3721 = !DILocation(line: 2005, column: 21, scope: !3719, atomGroup: 74, atomRank: 2)
!3722 = !DILocation(line: 2005, column: 21, scope: !3719, atomGroup: 74, atomRank: 1)
!3723 = !DILocation(line: 2006, column: 214, scope: !3724)
!3724 = distinct !DILexicalBlock(scope: !3719, file: !383, line: 2005, column: 27)
!3725 = !DILocation(line: 2006, column: 228, scope: !3724)
!3726 = !DILocation(line: 2006, column: 21, scope: !3724)
!3727 = !DILocation(line: 2007, column: 17, scope: !3724)
!3728 = !DILocation(line: 2011, column: 13, scope: !3729)
!3729 = distinct !DILexicalBlock(scope: !3446, file: !383, line: 2011, column: 13)
!3730 = !DILocation(line: 2011, column: 26, scope: !3729, atomGroup: 76, atomRank: 2)
!3731 = !DILocation(line: 2011, column: 26, scope: !3729, atomGroup: 76, atomRank: 1)
!3732 = !DILocation(line: 2012, column: 13, scope: !3733)
!3733 = distinct !DILexicalBlock(scope: !3729, file: !383, line: 2011, column: 32)
!3734 = !DILocation(line: 2013, column: 9, scope: !3733)
!3735 = !DILocation(line: 2014, column: 13, scope: !3736)
!3736 = distinct !DILexicalBlock(scope: !3446, file: !383, line: 2014, column: 13)
!3737 = !DILocation(line: 2014, column: 13, scope: !3736, atomGroup: 77, atomRank: 2)
!3738 = !DILocation(line: 2014, column: 13, scope: !3736, atomGroup: 77, atomRank: 1)
!3739 = !DILocation(line: 2015, column: 13, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3736, file: !383, line: 2014, column: 181)
!3741 = !DILocation(line: 2016, column: 13, scope: !3740)
!3742 = !DILocation(line: 2017, column: 9, scope: !3740)
!3743 = !DILocation(line: 2018, column: 13, scope: !3744)
!3744 = distinct !DILexicalBlock(scope: !3446, file: !383, line: 2018, column: 13)
!3745 = !DILocation(line: 2018, column: 13, scope: !3744, atomGroup: 78, atomRank: 2)
!3746 = !DILocation(line: 2018, column: 13, scope: !3744, atomGroup: 78, atomRank: 1)
!3747 = !DILocation(line: 2019, column: 13, scope: !3748)
!3748 = distinct !DILexicalBlock(scope: !3744, file: !383, line: 2018, column: 181)
!3749 = !DILocation(line: 2020, column: 175, scope: !3748)
!3750 = !DILocation(line: 2020, column: 13, scope: !3748)
!3751 = !DILocation(line: 2021, column: 9, scope: !3748)
!3752 = !DILocation(line: 2024, column: 9, scope: !3753)
!3753 = distinct !DILexicalBlock(scope: !3754, file: !383, line: 2023, column: 21)
!3754 = distinct !DILexicalBlock(scope: !3409, file: !383, line: 2023, column: 9)
!3755 = !DILocation(line: 2025, column: 5, scope: !3753)
!3756 = !DILocation(line: 2026, column: 1, scope: !3409, atomGroup: 80, atomRank: 1)
!3757 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !383, file: !383, line: 1708, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3758 = !DISubprogram(name: "BtlAnim_WasNew", scope: !383, file: !383, line: 1720, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3759 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !383, file: !383, line: 1721, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3760 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !383, file: !383, line: 1698, type: !330, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3761 = !DISubprogram(name: "BtlSuper_GetRushSpeed", scope: !383, file: !383, line: 1802, type: !214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3762 = !DISubprogram(name: "BtlMoveParam_GetTurnAccel", scope: !383, file: !383, line: 1797, type: !214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3763 = !DISubprogram(name: "BtlMoveParam_GetTurnMax", scope: !383, file: !383, line: 1798, type: !214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3764 = !DISubprogram(name: "BtlOpp_GetGapXZ", scope: !383, file: !383, line: 1704, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3765 = !DISubprogram(name: "BtlUtil_MinF", scope: !383, file: !383, line: 1685, type: !3766, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3766 = !DISubroutineType(types: !3767)
!3767 = !{!99, !99, !99}
!3768 = !DISubprogram(name: "BtlMove_SteerAtOpponent", scope: !383, file: !383, line: 1731, type: !3769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3769 = !DISubroutineType(types: !3770)
!3770 = !{null, !11, !99, !99, !99, !99, !99, !99}
!3771 = !DISubprogram(name: "BtlMove_Advance", scope: !383, file: !383, line: 1729, type: !162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3772 = !DISubprogram(name: "BtlUtil_ClampF", scope: !383, file: !383, line: 1686, type: !3773, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3773 = !DISubroutineType(types: !3774)
!3774 = !{!99, !99, !99, !99}
!3775 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !383, file: !383, line: 1730, type: !330, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3776 = !DISubprogram(name: "Vec3_Length", scope: !383, file: !383, line: 1683, type: !3777, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3777 = !DISubroutineType(types: !3778)
!3778 = !{!99, !553}
!3779 = distinct !DISubprogram(name: "BtlAct_SuperRushStrikeHandler", scope: !383, file: !383, line: 2035, type: !168, scopeLine: 2035, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3780, keyInstructions: true)
!3780 = !{!3781, !3782, !3783, !3784, !3788, !3789}
!3781 = !DILocalVariable(name: "chr", arg: 1, scope: !3779, file: !383, line: 2035, type: !11)
!3782 = !DILocalVariable(name: "phase", arg: 2, scope: !3779, file: !383, line: 2035, type: !5)
!3783 = !DILocalVariable(name: "slot", scope: !3779, file: !383, line: 2036, type: !5)
!3784 = !DILocalVariable(name: "__r2l94", scope: !3785, file: !383, line: 2048, type: !7)
!3785 = distinct !DILexicalBlock(scope: !3786, file: !383, line: 2048, column: 10)
!3786 = distinct !DILexicalBlock(scope: !3787, file: !383, line: 2038, column: 21)
!3787 = distinct !DILexicalBlock(scope: !3779, file: !383, line: 2038, column: 9)
!3788 = !DILocalVariable(name: "__r2l95", scope: !3785, file: !383, line: 2048, type: !11)
!3789 = !DILocalVariable(name: "moving", scope: !3790, file: !383, line: 2053, type: !5)
!3790 = distinct !DILexicalBlock(scope: !3791, file: !383, line: 2052, column: 21)
!3791 = distinct !DILexicalBlock(scope: !3779, file: !383, line: 2052, column: 9)
!3792 = !DILocation(line: 0, scope: !3779)
!3793 = !DILocation(line: 2036, column: 16, scope: !3779, atomGroup: 1, atomRank: 2)
!3794 = !DILocation(line: 2038, column: 15, scope: !3787, atomGroup: 2, atomRank: 1)
!3795 = !DILocation(line: 2039, column: 196, scope: !3786)
!3796 = !DILocation(line: 2039, column: 203, scope: !3786)
!3797 = !DILocation(line: 2039, column: 9, scope: !3786)
!3798 = !DILocation(line: 2040, column: 9, scope: !3786)
!3799 = !DILocation(line: 2041, column: 9, scope: !3786)
!3800 = !DILocation(line: 2042, column: 9, scope: !3786)
!3801 = !DILocation(line: 2043, column: 9, scope: !3786)
!3802 = !DILocation(line: 0, scope: !983, inlinedAt: !3803)
!3803 = distinct !DILocation(line: 2044, column: 9, scope: !3786)
!3804 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !3803, atomGroup: 1, atomRank: 1)
!3805 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !3803)
!3806 = !DILocation(line: 0, scope: !424, inlinedAt: !3807)
!3807 = distinct !DILocation(line: 2045, column: 9, scope: !3786)
!3808 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !3807, atomGroup: 2, atomRank: 1)
!3809 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !3807)
!3810 = !DILocation(line: 0, scope: !434, inlinedAt: !3811)
!3811 = distinct !DILocation(line: 2046, column: 9, scope: !3786)
!3812 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !3811, atomGroup: 5, atomRank: 1)
!3813 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !3811)
!3814 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !3811)
!3815 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !3811, atomGroup: 2, atomRank: 1)
!3816 = !DILocation(line: 0, scope: !409, inlinedAt: !3817)
!3817 = distinct !DILocation(line: 2047, column: 9, scope: !3786)
!3818 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !3817, atomGroup: 2, atomRank: 1)
!3819 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !3817)
!3820 = !DILocation(line: 2048, column: 35, scope: !3785)
!3821 = !DILocation(line: 2048, column: 208, scope: !3785, atomGroup: 3, atomRank: 2)
!3822 = !DILocation(line: 0, scope: !3785)
!3823 = !DILocation(line: 2048, column: 243, scope: !3785)
!3824 = !DILocation(line: 2049, column: 9, scope: !3786)
!3825 = !DILocation(line: 2050, column: 9, scope: !3786)
!3826 = !DILocation(line: 2052, column: 15, scope: !3791, atomGroup: 5, atomRank: 1)
!3827 = !DILocation(line: 0, scope: !3790)
!3828 = !DILocation(line: 2055, column: 17, scope: !3790, atomGroup: 7, atomRank: 2)
!3829 = !DILocation(line: 2055, column: 9, scope: !3790, atomGroup: 7, atomRank: 1)
!3830 = !DILocation(line: 0, scope: !449, inlinedAt: !3831)
!3831 = distinct !DILocation(line: 2067, column: 17, scope: !3832)
!3832 = distinct !DILexicalBlock(scope: !3790, file: !383, line: 2055, column: 155)
!3833 = !DILocation(line: 0, scope: !489, inlinedAt: !3834)
!3834 = distinct !DILocation(line: 2068, column: 17, scope: !3832)
!3835 = !DILocation(line: 2069, column: 17, scope: !3832, atomGroup: 9, atomRank: 1)
!3836 = !DILocation(line: 2073, column: 238, scope: !3832)
!3837 = !DILocation(line: 2073, column: 252, scope: !3832)
!3838 = !DILocation(line: 2073, column: 17, scope: !3832)
!3839 = !DILocation(line: 0, scope: !489, inlinedAt: !3840)
!3840 = distinct !DILocation(line: 2074, column: 17, scope: !3832)
!3841 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !3840)
!3842 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !3840, atomGroup: 1, atomRank: 1)
!3843 = !DILocation(line: 2075, column: 21, scope: !3844)
!3844 = distinct !DILexicalBlock(scope: !3832, file: !383, line: 2075, column: 21)
!3845 = !DILocation(line: 2075, column: 21, scope: !3844, atomGroup: 10, atomRank: 2)
!3846 = !DILocation(line: 2075, column: 21, scope: !3844, atomGroup: 10, atomRank: 1)
!3847 = !DILocation(line: 2076, column: 21, scope: !3848)
!3848 = distinct !DILexicalBlock(scope: !3844, file: !383, line: 2075, column: 159)
!3849 = !DILocation(line: 2077, column: 17, scope: !3848)
!3850 = !DILocation(line: 2078, column: 37, scope: !3851)
!3851 = distinct !DILexicalBlock(scope: !3832, file: !383, line: 2078, column: 21)
!3852 = !DILocation(line: 2078, column: 35, scope: !3851, atomGroup: 11, atomRank: 2)
!3853 = !DILocation(line: 2078, column: 35, scope: !3851, atomGroup: 11, atomRank: 1)
!3854 = !DILocation(line: 2079, column: 21, scope: !3855)
!3855 = distinct !DILexicalBlock(scope: !3851, file: !383, line: 2078, column: 63)
!3856 = !DILocation(line: 2080, column: 17, scope: !3855)
!3857 = !DILocation(line: 2081, column: 17, scope: !3832)
!3858 = !DILocation(line: 2094, column: 9, scope: !3859)
!3859 = distinct !DILexicalBlock(scope: !3860, file: !383, line: 2092, column: 21)
!3860 = distinct !DILexicalBlock(scope: !3790, file: !383, line: 2092, column: 13)
!3861 = !DILocation(line: 2087, column: 21, scope: !3862)
!3862 = distinct !DILexicalBlock(scope: !3832, file: !383, line: 2087, column: 21)
!3863 = !DILocation(line: 2087, column: 21, scope: !3862, atomGroup: 14, atomRank: 2)
!3864 = !DILocation(line: 2087, column: 21, scope: !3862, atomGroup: 14, atomRank: 1)
!3865 = !DILocation(line: 0, scope: !3832)
!3866 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !3865)
!3867 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !3865)
!3868 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !3865)
!3869 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !3865)
!3870 = !DILocation(line: 0, scope: !455, inlinedAt: !3865)
!3871 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !3865)
!3872 = !DILocation(line: 2095, column: 13, scope: !3873)
!3873 = distinct !DILexicalBlock(scope: !3860, file: !383, line: 2094, column: 16)
!3874 = !DILocation(line: 0, scope: !3860)
!3875 = !DILocation(line: 2097, column: 9, scope: !3790)
!3876 = !DILocation(line: 2098, column: 9, scope: !3790)
!3877 = !DILocation(line: 2099, column: 9, scope: !3790)
!3878 = !DILocation(line: 2100, column: 9, scope: !3790)
!3879 = !DILocation(line: 2101, column: 9, scope: !3790)
!3880 = !DILocation(line: 2102, column: 9, scope: !3790)
!3881 = !DILocation(line: 2103, column: 223, scope: !3790)
!3882 = !DILocation(line: 2103, column: 9, scope: !3790)
!3883 = !DILocation(line: 2104, column: 13, scope: !3884)
!3884 = distinct !DILexicalBlock(scope: !3790, file: !383, line: 2104, column: 13)
!3885 = !DILocation(line: 2104, column: 13, scope: !3884, atomGroup: 18, atomRank: 2)
!3886 = !DILocation(line: 2104, column: 13, scope: !3884, atomGroup: 18, atomRank: 1)
!3887 = !DILocation(line: 2105, column: 13, scope: !3888)
!3888 = distinct !DILexicalBlock(scope: !3884, file: !383, line: 2104, column: 208)
!3889 = !DILocation(line: 2106, column: 13, scope: !3888)
!3890 = !DILocation(line: 2107, column: 13, scope: !3888)
!3891 = !DILocation(line: 2108, column: 17, scope: !3892)
!3892 = distinct !DILexicalBlock(scope: !3888, file: !383, line: 2108, column: 17)
!3893 = !DILocation(line: 2108, column: 17, scope: !3892, atomGroup: 19, atomRank: 2)
!3894 = !DILocation(line: 2108, column: 17, scope: !3892, atomGroup: 19, atomRank: 1)
!3895 = !DILocation(line: 2109, column: 17, scope: !3896)
!3896 = distinct !DILexicalBlock(scope: !3892, file: !383, line: 2108, column: 193)
!3897 = !DILocation(line: 2110, column: 17, scope: !3896)
!3898 = !DILocation(line: 2111, column: 17, scope: !3896)
!3899 = !DILocation(line: 2112, column: 13, scope: !3896)
!3900 = !DILocation(line: 2116, column: 9, scope: !3901)
!3901 = distinct !DILexicalBlock(scope: !3902, file: !383, line: 2115, column: 21)
!3902 = distinct !DILexicalBlock(scope: !3779, file: !383, line: 2115, column: 9)
!3903 = !DILocation(line: 2117, column: 13, scope: !3904)
!3904 = distinct !DILexicalBlock(scope: !3901, file: !383, line: 2117, column: 13)
!3905 = !DILocation(line: 2117, column: 26, scope: !3904, atomGroup: 21, atomRank: 2)
!3906 = !DILocation(line: 2117, column: 26, scope: !3904, atomGroup: 21, atomRank: 1)
!3907 = !DILocation(line: 2118, column: 13, scope: !3908)
!3908 = distinct !DILexicalBlock(scope: !3904, file: !383, line: 2117, column: 32)
!3909 = !DILocation(line: 2119, column: 9, scope: !3908)
!3910 = !DILocation(line: 2120, column: 13, scope: !3911)
!3911 = distinct !DILexicalBlock(scope: !3901, file: !383, line: 2120, column: 13)
!3912 = !DILocation(line: 2120, column: 13, scope: !3911, atomGroup: 22, atomRank: 2)
!3913 = !DILocation(line: 2120, column: 13, scope: !3911, atomGroup: 22, atomRank: 1)
!3914 = !DILocation(line: 2121, column: 13, scope: !3915)
!3915 = distinct !DILexicalBlock(scope: !3911, file: !383, line: 2120, column: 181)
!3916 = !DILocation(line: 2122, column: 9, scope: !3915)
!3917 = !DILocation(line: 2123, column: 13, scope: !3918)
!3918 = distinct !DILexicalBlock(scope: !3901, file: !383, line: 2123, column: 13)
!3919 = !DILocation(line: 2123, column: 13, scope: !3918, atomGroup: 23, atomRank: 2)
!3920 = !DILocation(line: 2123, column: 13, scope: !3918, atomGroup: 23, atomRank: 1)
!3921 = !DILocation(line: 2124, column: 13, scope: !3922)
!3922 = distinct !DILexicalBlock(scope: !3918, file: !383, line: 2123, column: 181)
!3923 = !DILocation(line: 2125, column: 13, scope: !3922)
!3924 = !DILocation(line: 2126, column: 9, scope: !3922)
!3925 = !DILocation(line: 2127, column: 13, scope: !3926)
!3926 = distinct !DILexicalBlock(scope: !3901, file: !383, line: 2127, column: 13)
!3927 = !DILocation(line: 2127, column: 13, scope: !3926, atomGroup: 24, atomRank: 2)
!3928 = !DILocation(line: 2127, column: 13, scope: !3926, atomGroup: 24, atomRank: 1)
!3929 = !DILocation(line: 2128, column: 175, scope: !3930)
!3930 = distinct !DILexicalBlock(scope: !3926, file: !383, line: 2127, column: 181)
!3931 = !DILocation(line: 2128, column: 13, scope: !3930)
!3932 = !DILocation(line: 2129, column: 9, scope: !3930)
!3933 = !DILocation(line: 2132, column: 9, scope: !3934)
!3934 = distinct !DILexicalBlock(scope: !3935, file: !383, line: 2131, column: 21)
!3935 = distinct !DILexicalBlock(scope: !3779, file: !383, line: 2131, column: 9)
!3936 = !DILocation(line: 2133, column: 5, scope: !3934)
!3937 = !DILocation(line: 2134, column: 1, scope: !3779, atomGroup: 26, atomRank: 1)
!3938 = !DISubprogram(name: "BtlColl_SetFramesToReach", scope: !383, file: !383, line: 1705, type: !330, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3939 = distinct !DISubprogram(name: "Port_SequencePartner", scope: !383, file: !383, line: 2204, type: !1038, scopeLine: 2204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3940, keyInstructions: true)
!3940 = !{!3941, !3942, !3943, !3944}
!3941 = !DILocalVariable(name: "i", arg: 1, scope: !3939, file: !383, line: 2204, type: !5)
!3942 = !DILocalVariable(name: "chr", scope: !3939, file: !383, line: 2205, type: !216)
!3943 = !DILocalVariable(name: "action", scope: !3939, file: !383, line: 2206, type: !5)
!3944 = !DILocalVariable(name: "other", scope: !3939, file: !383, line: 2207, type: !5)
!3945 = !DILocation(line: 0, scope: !3939)
!3946 = !DILocation(line: 2205, column: 63, scope: !3939, atomGroup: 1, atomRank: 3)
!3947 = !DILocation(line: 2205, column: 36, scope: !3939, atomGroup: 1, atomRank: 2)
!3948 = !DILocation(line: 2206, column: 18, scope: !3939, atomGroup: 2, atomRank: 2)
!3949 = !DILocation(line: 2209, column: 25, scope: !3950, atomGroup: 3, atomRank: 1)
!3950 = distinct !DILexicalBlock(scope: !3939, file: !383, line: 2209, column: 9)
!3951 = !DILocation(line: 2211, column: 32, scope: !3952, atomGroup: 6, atomRank: 1)
!3952 = distinct !DILexicalBlock(scope: !3950, file: !383, line: 2211, column: 16)
!3953 = !DILocation(line: 0, scope: !3950)
!3954 = !DILocation(line: 2216, column: 30, scope: !3939)
!3955 = !DILocation(line: 2216, column: 23, scope: !3939, atomGroup: 11, atomRank: 2)
!3956 = !DILocation(line: 2216, column: 49, scope: !3939, atomGroup: 11, atomRank: 1)
!3957 = !DILocation(line: 2216, column: 5, scope: !3939, atomGroup: 10, atomRank: 1)
!3958 = !DILocation(line: 2217, column: 1, scope: !3939, atomGroup: 13, atomRank: 1)
!3959 = !DISubprogram(name: "BtlChar_Get", scope: !383, file: !383, line: 1772, type: !3960, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3960 = !DISubroutineType(types: !3961)
!3961 = !{!11, !5}
!3962 = !DISubprogram(name: "BtlChar_GetCount", scope: !383, file: !383, line: 2179, type: !3963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3963 = !DISubroutineType(types: !3964)
!3964 = !{!5}
!3965 = distinct !DISubprogram(name: "Port_Case07DeathBallCommitted", scope: !383, file: !383, line: 2225, type: !1141, scopeLine: 2225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3966, keyInstructions: true)
!3966 = !{!3967}
!3967 = !DILocalVariable(name: "actor", arg: 1, scope: !3965, file: !383, line: 2225, type: !7)
!3968 = !DILocation(line: 0, scope: !3965)
!3969 = !DILocation(line: 2226, column: 28, scope: !3965, atomGroup: 2, atomRank: 2)
!3970 = !DILocation(line: 2226, column: 33, scope: !3965, atomGroup: 2, atomRank: 1)
!3971 = !DILocation(line: 2226, column: 36, scope: !3965)
!3972 = !DILocation(line: 2226, column: 33, scope: !3965)
!3973 = !DILocation(line: 2226, column: 33, scope: !3965, atomGroup: 1, atomRank: 2)
!3974 = !DILocation(line: 2226, column: 5, scope: !3965, atomGroup: 1, atomRank: 1)
!3975 = distinct !DISubprogram(name: "Port_SatanBuuRushHit", scope: !383, file: !383, line: 2233, type: !3976, scopeLine: 2233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3979, keyInstructions: true)
!3976 = !DISubroutineType(types: !3977)
!3977 = !{!7, !1370, !3978}
!3978 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!3979 = !{!3980, !3981, !3982, !3983, !3984, !3986}
!3980 = !DILocalVariable(name: "fighter", arg: 1, scope: !3975, file: !383, line: 2233, type: !1370)
!3981 = !DILocalVariable(name: "costume", arg: 2, scope: !3975, file: !383, line: 2233, type: !3978)
!3982 = !DILocalVariable(name: "chr", scope: !3975, file: !383, line: 2234, type: !216)
!3983 = !DILocalVariable(name: "level", scope: !3975, file: !383, line: 2235, type: !7)
!3984 = !DILocalVariable(name: "__r2l98", scope: !3985, file: !383, line: 2238, type: !5)
!3985 = distinct !DILexicalBlock(scope: !3975, file: !383, line: 2238, column: 12)
!3986 = !DILocalVariable(name: "__r2l99", scope: !3985, file: !383, line: 2238, type: !216)
!3987 = !DILocation(line: 0, scope: !3975)
!3988 = !DILocation(line: 2234, column: 34, scope: !3975, atomGroup: 1, atomRank: 2)
!3989 = !DILocation(line: 2236, column: 13, scope: !3990)
!3990 = distinct !DILexicalBlock(scope: !3975, file: !383, line: 2236, column: 8)
!3991 = !DILocation(line: 2236, column: 17, scope: !3990)
!3992 = !DILocation(line: 2236, column: 21, scope: !3990, atomGroup: 2, atomRank: 2)
!3993 = !DILocation(line: 2236, column: 26, scope: !3990, atomGroup: 2, atomRank: 1)
!3994 = !DILocation(line: 2236, column: 37, scope: !3990)
!3995 = !DILocation(line: 2236, column: 42, scope: !3990, atomGroup: 3, atomRank: 2)
!3996 = !DILocation(line: 2236, column: 47, scope: !3990, atomGroup: 3, atomRank: 1)
!3997 = !DILocation(line: 2236, column: 55, scope: !3990)
!3998 = !DILocation(line: 2236, column: 50, scope: !3990)
!3999 = !DILocation(line: 2236, column: 62, scope: !3990)
!4000 = !DILocation(line: 2236, column: 65, scope: !3990, atomGroup: 4, atomRank: 2)
!4001 = !DILocation(line: 2236, column: 68, scope: !3990, atomGroup: 4, atomRank: 1)
!4002 = !DILocation(line: 2237, column: 8, scope: !3990)
!4003 = !DILocation(line: 2237, column: 30, scope: !3990, atomGroup: 5, atomRank: 2)
!4004 = !DILocation(line: 2237, column: 37, scope: !3990, atomGroup: 5, atomRank: 1)
!4005 = !DILocation(line: 2237, column: 44, scope: !3990)
!4006 = !DILocation(line: 2237, column: 52, scope: !3990, atomGroup: 6, atomRank: 1)
!4007 = !DILocation(line: 2238, column: 37, scope: !3985, atomGroup: 10, atomRank: 2)
!4008 = !DILocation(line: 0, scope: !3985)
!4009 = !DILocation(line: 2238, column: 205, scope: !3985, atomGroup: 9, atomRank: 2)
!4010 = !DILocation(line: 2239, column: 16, scope: !4011, atomGroup: 12, atomRank: 1)
!4011 = distinct !DILexicalBlock(scope: !3975, file: !383, line: 2239, column: 8)
!4012 = !DILocation(line: 2240, column: 23, scope: !3975)
!4013 = !DILocation(line: 2240, column: 23, scope: !3975, atomGroup: 15, atomRank: 2)
!4014 = !DILocation(line: 2240, column: 13, scope: !3975, atomGroup: 15, atomRank: 1)
!4015 = !DILocation(line: 2241, column: 34, scope: !3975)
!4016 = !DILocation(line: 2241, column: 12, scope: !3975)
!4017 = !DILocation(line: 2241, column: 12, scope: !3975, atomGroup: 16, atomRank: 2)
!4018 = !DILocation(line: 2241, column: 5, scope: !3975, atomGroup: 16, atomRank: 1)
!4019 = !DILocation(line: 2242, column: 1, scope: !3975, atomGroup: 17, atomRank: 1)
!4020 = !DISubprogram(name: "BtlAct_GetMotionLevel", scope: !383, file: !383, line: 1784, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4021 = distinct !DISubprogram(name: "BtlAct_SuperRushSequenceHandler", scope: !383, file: !383, line: 2245, type: !168, scopeLine: 2245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4022, keyInstructions: true)
!4022 = !{!4023, !4024, !4025, !4026, !4027, !4028, !4031, !4036, !4037, !4040, !4043, !4045, !4046, !4054, !4055, !4056, !4062, !4063, !4064, !4072, !4073, !4074, !4076, !4077, !4086, !4087, !4088, !4097, !4098, !4099, !4105, !4106, !4107, !4112, !4113, !4117, !4118, !4128, !4131, !4132, !4133, !4137, !4139, !4140, !4141, !4146, !4149, !4153, !4154, !4155, !4156, !4158}
!4023 = !DILocalVariable(name: "chr", arg: 1, scope: !4021, file: !383, line: 2245, type: !11)
!4024 = !DILocalVariable(name: "phase", arg: 2, scope: !4021, file: !383, line: 2245, type: !5)
!4025 = !DILocalVariable(name: "stepA", scope: !4021, file: !383, line: 2257, type: !1412)
!4026 = !DILocalVariable(name: "stepB", scope: !4021, file: !383, line: 2258, type: !1412)
!4027 = !DILocalVariable(name: "slot", scope: !4021, file: !383, line: 2259, type: !5)
!4028 = !DILocalVariable(name: "anim", scope: !4029, file: !383, line: 2262, type: !5)
!4029 = distinct !DILexicalBlock(scope: !4030, file: !383, line: 2261, column: 21)
!4030 = distinct !DILexicalBlock(scope: !4021, file: !383, line: 2261, column: 9)
!4031 = !DILocalVariable(name: "__r2l100", scope: !4032, file: !383, line: 2305, type: !7)
!4032 = distinct !DILexicalBlock(scope: !4033, file: !383, line: 2305, column: 22)
!4033 = distinct !DILexicalBlock(scope: !4034, file: !383, line: 2295, column: 161)
!4034 = distinct !DILexicalBlock(scope: !4035, file: !383, line: 2293, column: 31)
!4035 = distinct !DILexicalBlock(scope: !4029, file: !383, line: 2293, column: 13)
!4036 = !DILocalVariable(name: "__r2l101", scope: !4032, file: !383, line: 2305, type: !11)
!4037 = !DILocalVariable(name: "shortChocolate", scope: !4038, file: !383, line: 2312, type: !5)
!4038 = distinct !DILexicalBlock(scope: !4039, file: !383, line: 2308, column: 38)
!4039 = distinct !DILexicalBlock(scope: !4034, file: !383, line: 2308, column: 17)
!4040 = !DILocalVariable(name: "level", scope: !4041, file: !383, line: 2324, type: !5)
!4041 = distinct !DILexicalBlock(scope: !4042, file: !383, line: 2323, column: 21)
!4042 = distinct !DILexicalBlock(scope: !4021, file: !383, line: 2323, column: 9)
!4043 = !DILocalVariable(name: "__r2l102", scope: !4044, file: !383, line: 2324, type: !5)
!4044 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2324, column: 22)
!4045 = !DILocalVariable(name: "__r2l103", scope: !4044, file: !383, line: 2324, type: !11)
!4046 = !DILocalVariable(name: "__r2l104", scope: !4047, file: !383, line: 2337, type: !100)
!4047 = distinct !DILexicalBlock(scope: !4048, file: !383, line: 2337, column: 22)
!4048 = distinct !DILexicalBlock(scope: !4049, file: !383, line: 2333, column: 68)
!4049 = distinct !DILexicalBlock(scope: !4050, file: !383, line: 2333, column: 21)
!4050 = distinct !DILexicalBlock(scope: !4051, file: !383, line: 2332, column: 184)
!4051 = distinct !DILexicalBlock(scope: !4052, file: !383, line: 2332, column: 17)
!4052 = distinct !DILexicalBlock(scope: !4053, file: !383, line: 2331, column: 38)
!4053 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2331, column: 13)
!4054 = !DILocalVariable(name: "__r2l105", scope: !4047, file: !383, line: 2337, type: !7)
!4055 = !DILocalVariable(name: "__r2l106", scope: !4047, file: !383, line: 2337, type: !11)
!4056 = !DILocalVariable(name: "__r2l107", scope: !4057, file: !383, line: 2342, type: !100)
!4057 = distinct !DILexicalBlock(scope: !4058, file: !383, line: 2342, column: 18)
!4058 = distinct !DILexicalBlock(scope: !4059, file: !383, line: 2341, column: 45)
!4059 = distinct !DILexicalBlock(scope: !4060, file: !383, line: 2341, column: 17)
!4060 = distinct !DILexicalBlock(scope: !4061, file: !383, line: 2340, column: 38)
!4061 = distinct !DILexicalBlock(scope: !4053, file: !383, line: 2340, column: 20)
!4062 = !DILocalVariable(name: "__r2l108", scope: !4057, file: !383, line: 2342, type: !7)
!4063 = !DILocalVariable(name: "__r2l109", scope: !4057, file: !383, line: 2342, type: !11)
!4064 = !DILocalVariable(name: "__r2l110", scope: !4065, file: !383, line: 2359, type: !100)
!4065 = distinct !DILexicalBlock(scope: !4066, file: !383, line: 2359, column: 34)
!4066 = distinct !DILexicalBlock(scope: !4067, file: !383, line: 2357, column: 51)
!4067 = distinct !DILexicalBlock(scope: !4068, file: !383, line: 2357, column: 33)
!4068 = distinct !DILexicalBlock(scope: !4069, file: !383, line: 2356, column: 76)
!4069 = distinct !DILexicalBlock(scope: !4070, file: !383, line: 2356, column: 29)
!4070 = distinct !DILexicalBlock(scope: !4071, file: !383, line: 2344, column: 33)
!4071 = distinct !DILexicalBlock(scope: !4059, file: !383, line: 2343, column: 20)
!4072 = !DILocalVariable(name: "__r2l111", scope: !4065, file: !383, line: 2359, type: !5)
!4073 = !DILocalVariable(name: "__r2l112", scope: !4065, file: !383, line: 2359, type: !11)
!4074 = !DILocalVariable(name: "okA", scope: !4075, file: !383, line: 2375, type: !5)
!4075 = distinct !DILexicalBlock(scope: !4061, file: !383, line: 2374, column: 16)
!4076 = !DILocalVariable(name: "okB", scope: !4075, file: !383, line: 2376, type: !5)
!4077 = !DILocalVariable(name: "__r2l113", scope: !4078, file: !383, line: 2413, type: !100)
!4078 = distinct !DILexicalBlock(scope: !4079, file: !383, line: 2413, column: 34)
!4079 = distinct !DILexicalBlock(scope: !4080, file: !383, line: 2410, column: 54)
!4080 = distinct !DILexicalBlock(scope: !4081, file: !383, line: 2410, column: 33)
!4081 = distinct !DILexicalBlock(scope: !4082, file: !383, line: 2409, column: 76)
!4082 = distinct !DILexicalBlock(scope: !4083, file: !383, line: 2409, column: 29)
!4083 = distinct !DILexicalBlock(scope: !4084, file: !383, line: 2397, column: 33)
!4084 = distinct !DILexicalBlock(scope: !4085, file: !383, line: 2396, column: 116)
!4085 = distinct !DILexicalBlock(scope: !4075, file: !383, line: 2396, column: 17)
!4086 = !DILocalVariable(name: "__r2l114", scope: !4078, file: !383, line: 2413, type: !5)
!4087 = !DILocalVariable(name: "__r2l115", scope: !4078, file: !383, line: 2413, type: !11)
!4088 = !DILocalVariable(name: "__r2l116", scope: !4089, file: !383, line: 2451, type: !100)
!4089 = distinct !DILexicalBlock(scope: !4090, file: !383, line: 2451, column: 34)
!4090 = distinct !DILexicalBlock(scope: !4091, file: !383, line: 2448, column: 51)
!4091 = distinct !DILexicalBlock(scope: !4092, file: !383, line: 2448, column: 33)
!4092 = distinct !DILexicalBlock(scope: !4093, file: !383, line: 2447, column: 76)
!4093 = distinct !DILexicalBlock(scope: !4094, file: !383, line: 2447, column: 29)
!4094 = distinct !DILexicalBlock(scope: !4095, file: !383, line: 2435, column: 33)
!4095 = distinct !DILexicalBlock(scope: !4096, file: !383, line: 2434, column: 120)
!4096 = distinct !DILexicalBlock(scope: !4075, file: !383, line: 2434, column: 17)
!4097 = !DILocalVariable(name: "__r2l117", scope: !4089, file: !383, line: 2451, type: !5)
!4098 = !DILocalVariable(name: "__r2l118", scope: !4089, file: !383, line: 2451, type: !11)
!4099 = !DILocalVariable(name: "__r2l119", scope: !4100, file: !383, line: 2474, type: !100)
!4100 = distinct !DILexicalBlock(scope: !4101, file: !383, line: 2474, column: 22)
!4101 = distinct !DILexicalBlock(scope: !4102, file: !383, line: 2473, column: 49)
!4102 = distinct !DILexicalBlock(scope: !4103, file: !383, line: 2473, column: 21)
!4103 = distinct !DILexicalBlock(scope: !4104, file: !383, line: 2472, column: 199)
!4104 = distinct !DILexicalBlock(scope: !4075, file: !383, line: 2472, column: 17)
!4105 = !DILocalVariable(name: "__r2l120", scope: !4100, file: !383, line: 2474, type: !7)
!4106 = !DILocalVariable(name: "__r2l121", scope: !4100, file: !383, line: 2474, type: !11)
!4107 = !DILocalVariable(name: "__r2l122", scope: !4108, file: !383, line: 2516, type: !5)
!4108 = distinct !DILexicalBlock(scope: !4109, file: !383, line: 2516, column: 18)
!4109 = distinct !DILexicalBlock(scope: !4110, file: !383, line: 2516, column: 17)
!4110 = distinct !DILexicalBlock(scope: !4111, file: !383, line: 2513, column: 16)
!4111 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2496, column: 13)
!4112 = !DILocalVariable(name: "__r2l123", scope: !4108, file: !383, line: 2516, type: !11)
!4113 = !DILocalVariable(name: "__r2l124", scope: !4114, file: !383, line: 2528, type: !7)
!4114 = distinct !DILexicalBlock(scope: !4115, file: !383, line: 2528, column: 14)
!4115 = distinct !DILexicalBlock(scope: !4116, file: !383, line: 2527, column: 239)
!4116 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2527, column: 13)
!4117 = !DILocalVariable(name: "__r2l125", scope: !4114, file: !383, line: 2528, type: !11)
!4118 = !DILocalVariable(name: "next", scope: !4119, file: !383, line: 2552, type: !5)
!4119 = distinct !DILexicalBlock(scope: !4120, file: !383, line: 2551, column: 24)
!4120 = distinct !DILexicalBlock(scope: !4121, file: !383, line: 2549, column: 28)
!4121 = distinct !DILexicalBlock(scope: !4122, file: !383, line: 2546, column: 21)
!4122 = distinct !DILexicalBlock(scope: !4123, file: !383, line: 2544, column: 20)
!4123 = distinct !DILexicalBlock(scope: !4124, file: !383, line: 2539, column: 17)
!4124 = distinct !DILexicalBlock(scope: !4125, file: !383, line: 2533, column: 32)
!4125 = distinct !DILexicalBlock(scope: !4126, file: !383, line: 2533, column: 13)
!4126 = distinct !DILexicalBlock(scope: !4127, file: !383, line: 2532, column: 21)
!4127 = distinct !DILexicalBlock(scope: !4021, file: !383, line: 2532, column: 9)
!4128 = !DILocalVariable(name: "yaw", scope: !4129, file: !383, line: 2558, type: !99)
!4129 = distinct !DILexicalBlock(scope: !4130, file: !383, line: 2557, column: 46)
!4130 = distinct !DILexicalBlock(scope: !4119, file: !383, line: 2557, column: 25)
!4131 = !DILocalVariable(name: "addYaw", scope: !4129, file: !383, line: 2559, type: !99)
!4132 = !DILocalVariable(name: "pitch", scope: !4129, file: !383, line: 2560, type: !99)
!4133 = !DILocalVariable(name: "yaw", scope: !4134, file: !383, line: 2575, type: !99)
!4134 = distinct !DILexicalBlock(scope: !4135, file: !383, line: 2574, column: 51)
!4135 = distinct !DILexicalBlock(scope: !4136, file: !383, line: 2574, column: 29)
!4136 = distinct !DILexicalBlock(scope: !4130, file: !383, line: 2573, column: 28)
!4137 = !DILocalVariable(name: "__r2l126", scope: !4138, file: !383, line: 2577, type: !99)
!4138 = distinct !DILexicalBlock(scope: !4134, file: !383, line: 2577, column: 30)
!4139 = !DILocalVariable(name: "__r2l127", scope: !4138, file: !383, line: 2577, type: !99)
!4140 = !DILocalVariable(name: "__r2l128", scope: !4138, file: !383, line: 2577, type: !11)
!4141 = !DILocalVariable(name: "keepAirHeight", scope: !4142, file: !383, line: 2592, type: !7)
!4142 = distinct !DILexicalBlock(scope: !4143, file: !383, line: 2591, column: 31)
!4143 = distinct !DILexicalBlock(scope: !4144, file: !383, line: 2591, column: 13)
!4144 = distinct !DILexicalBlock(scope: !4145, file: !383, line: 2588, column: 21)
!4145 = distinct !DILexicalBlock(scope: !4021, file: !383, line: 2588, column: 9)
!4146 = !DILocalVariable(name: "tech", scope: !4147, file: !383, line: 2595, type: !4148)
!4147 = distinct !DILexicalBlock(scope: !4142, file: !383, line: 2594, column: 13)
!4148 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!4149 = !DILocalVariable(name: "__r2l129", scope: !4150, file: !383, line: 2602, type: !7)
!4150 = distinct !DILexicalBlock(scope: !4151, file: !383, line: 2602, column: 22)
!4151 = distinct !DILexicalBlock(scope: !4152, file: !383, line: 2598, column: 60)
!4152 = distinct !DILexicalBlock(scope: !4147, file: !383, line: 2597, column: 21)
!4153 = !DILocalVariable(name: "__r2l130", scope: !4150, file: !383, line: 2602, type: !7)
!4154 = !DILocalVariable(name: "__r2l131", scope: !4150, file: !383, line: 2602, type: !5)
!4155 = !DILocalVariable(name: "__r2l132", scope: !4150, file: !383, line: 2602, type: !218)
!4156 = !DILocalVariable(name: "__r2l133", scope: !4150, file: !383, line: 2602, type: !4157)
!4157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !385, size: 64)
!4158 = !DILocalVariable(name: "pose", scope: !4159, file: !383, line: 2608, type: !179)
!4159 = distinct !DILexicalBlock(scope: !4160, file: !383, line: 2607, column: 56)
!4160 = distinct !DILexicalBlock(scope: !4142, file: !383, line: 2607, column: 17)
!4161 = !DILocation(line: 0, scope: !4021)
!4162 = !DILocation(line: 2247, column: 24, scope: !4163)
!4163 = distinct !DILexicalBlock(scope: !4021, file: !383, line: 2247, column: 9)
!4164 = !DILocation(line: 2247, column: 31, scope: !4163, atomGroup: 1, atomRank: 2)
!4165 = !DILocation(line: 2247, column: 31, scope: !4163, atomGroup: 1, atomRank: 1)
!4166 = !DILocation(line: 2248, column: 24, scope: !4167, atomGroup: 2, atomRank: 1)
!4167 = distinct !DILexicalBlock(scope: !4168, file: !383, line: 2248, column: 13)
!4168 = distinct !DILexicalBlock(scope: !4163, file: !383, line: 2247, column: 37)
!4169 = !DILocation(line: 2249, column: 13, scope: !4170)
!4170 = distinct !DILexicalBlock(scope: !4167, file: !383, line: 2248, column: 39)
!4171 = !DILocation(line: 2249, column: 43, scope: !4170, atomGroup: 4, atomRank: 1)
!4172 = !DILocation(line: 2250, column: 9, scope: !4170)
!4173 = !DILocation(line: 2250, column: 40, scope: !4174)
!4174 = distinct !DILexicalBlock(scope: !4167, file: !383, line: 2250, column: 20)
!4175 = !DILocation(line: 2250, column: 35, scope: !4174)
!4176 = !DILocation(line: 2250, column: 48, scope: !4174)
!4177 = !DILocation(line: 2250, column: 48, scope: !4174, atomGroup: 6, atomRank: 2)
!4178 = !DILocation(line: 2250, column: 53, scope: !4174, atomGroup: 6, atomRank: 1)
!4179 = !DILocation(line: 2250, column: 61, scope: !4174)
!4180 = !DILocation(line: 2250, column: 65, scope: !4174)
!4181 = !DILocation(line: 2250, column: 70, scope: !4174, atomGroup: 7, atomRank: 2)
!4182 = !DILocation(line: 2250, column: 53, scope: !4174, atomGroup: 7, atomRank: 1)
!4183 = !DILocation(line: 2252, column: 39, scope: !4184)
!4184 = distinct !DILexicalBlock(scope: !4185, file: !383, line: 2252, column: 17)
!4185 = distinct !DILexicalBlock(scope: !4174, file: !383, line: 2250, column: 78)
!4186 = !DILocation(line: 2252, column: 17, scope: !4184)
!4187 = !DILocation(line: 2252, column: 17, scope: !4184, atomGroup: 8, atomRank: 2)
!4188 = !DILocation(line: 2252, column: 17, scope: !4184, atomGroup: 8, atomRank: 1)
!4189 = !DILocation(line: 2253, column: 39, scope: !4184)
!4190 = !DILocation(line: 2253, column: 17, scope: !4184)
!4191 = !DILocation(line: 2253, column: 47, scope: !4184, atomGroup: 9, atomRank: 1)
!4192 = !DILocation(line: 2259, column: 16, scope: !4021, atomGroup: 218, atomRank: 2)
!4193 = !DILocation(line: 2261, column: 15, scope: !4030, atomGroup: 13, atomRank: 1)
!4194 = !DILocation(line: 2257, column: 40, scope: !4021)
!4195 = !DILocation(line: 2259, column: 16, scope: !4021, atomGroup: 12, atomRank: 2)
!4196 = !DILocation(line: 0, scope: !4029)
!4197 = !DILocation(line: 2265, column: 13, scope: !4198)
!4198 = distinct !DILexicalBlock(scope: !4029, file: !383, line: 2265, column: 13)
!4199 = !DILocation(line: 2265, column: 36, scope: !4198, atomGroup: 15, atomRank: 2)
!4200 = !DILocation(line: 2265, column: 45, scope: !4198, atomGroup: 15, atomRank: 1)
!4201 = !DILocation(line: 2265, column: 48, scope: !4198)
!4202 = !DILocation(line: 2265, column: 71, scope: !4198, atomGroup: 16, atomRank: 2)
!4203 = !DILocation(line: 2265, column: 45, scope: !4198, atomGroup: 16, atomRank: 1)
!4204 = !DILocation(line: 2266, column: 13, scope: !4198)
!4205 = !DILocation(line: 2269, column: 17, scope: !4029, atomGroup: 17, atomRank: 2)
!4206 = !DILocation(line: 2269, column: 9, scope: !4029, atomGroup: 17, atomRank: 1)
!4207 = !DILocation(line: 2273, column: 32, scope: !4208)
!4208 = distinct !DILexicalBlock(scope: !4029, file: !383, line: 2269, column: 41)
!4209 = !DILocation(line: 2273, column: 46, scope: !4208, atomGroup: 18, atomRank: 2)
!4210 = !DILocation(line: 2274, column: 30, scope: !4208)
!4211 = !DILocation(line: 2274, column: 30, scope: !4208, atomGroup: 19, atomRank: 2)
!4212 = !DILocation(line: 2274, column: 30, scope: !4208, atomGroup: 19, atomRank: 1)
!4213 = !DILocation(line: 2275, column: 17, scope: !4208, atomGroup: 20, atomRank: 1)
!4214 = !DILocation(line: 2279, column: 32, scope: !4208)
!4215 = !DILocation(line: 2279, column: 46, scope: !4208, atomGroup: 21, atomRank: 2)
!4216 = !DILocation(line: 2280, column: 17, scope: !4208, atomGroup: 22, atomRank: 1)
!4217 = !DILocation(line: 2282, column: 9, scope: !4029)
!4218 = !DILocation(line: 2283, column: 9, scope: !4029)
!4219 = !DILocation(line: 2283, column: 193, scope: !4029)
!4220 = !DILocation(line: 2283, column: 199, scope: !4029, atomGroup: 23, atomRank: 1)
!4221 = !DILocation(line: 2284, column: 9, scope: !4029)
!4222 = !DILocation(line: 2284, column: 193, scope: !4029)
!4223 = !DILocation(line: 2284, column: 203, scope: !4029, atomGroup: 24, atomRank: 1)
!4224 = !DILocation(line: 2285, column: 14, scope: !4029)
!4225 = !DILocation(line: 2285, column: 27, scope: !4029, atomGroup: 25, atomRank: 1)
!4226 = !DILocation(line: 2286, column: 9, scope: !4029)
!4227 = !DILocation(line: 2286, column: 27, scope: !4029, atomGroup: 26, atomRank: 1)
!4228 = !DILocation(line: 2287, column: 9, scope: !4029)
!4229 = !DILocation(line: 2287, column: 27, scope: !4029, atomGroup: 27, atomRank: 1)
!4230 = !DILocation(line: 2288, column: 9, scope: !4029)
!4231 = !DILocation(line: 2288, column: 27, scope: !4029, atomGroup: 28, atomRank: 1)
!4232 = !DILocation(line: 2289, column: 9, scope: !4029)
!4233 = !DILocation(line: 2289, column: 27, scope: !4029, atomGroup: 29, atomRank: 1)
!4234 = !DILocation(line: 2290, column: 18, scope: !4235)
!4235 = distinct !DILexicalBlock(scope: !4029, file: !383, line: 2290, column: 13)
!4236 = !DILocation(line: 2290, column: 22, scope: !4235)
!4237 = !DILocation(line: 2290, column: 27, scope: !4235, atomGroup: 30, atomRank: 2)
!4238 = !DILocation(line: 2293, column: 13, scope: !4035)
!4239 = !DILocation(line: 2290, column: 27, scope: !4235, atomGroup: 30, atomRank: 1)
!4240 = !DILocation(line: 2291, column: 26, scope: !4241, atomGroup: 31, atomRank: 2)
!4241 = distinct !DILexicalBlock(scope: !4235, file: !383, line: 2290, column: 37)
!4242 = !DILocation(line: 2291, column: 26, scope: !4241, atomGroup: 31, atomRank: 1)
!4243 = !DILocation(line: 2292, column: 9, scope: !4241)
!4244 = !DILocation(line: 2293, column: 26, scope: !4035)
!4245 = !DILocation(line: 2293, column: 26, scope: !4035, atomGroup: 32, atomRank: 2)
!4246 = !DILocation(line: 2293, column: 26, scope: !4035, atomGroup: 32, atomRank: 1)
!4247 = !DILocation(line: 2294, column: 13, scope: !4034)
!4248 = !DILocation(line: 2295, column: 21, scope: !4034, atomGroup: 33, atomRank: 2)
!4249 = !DILocation(line: 2295, column: 13, scope: !4034, atomGroup: 33, atomRank: 1)
!4250 = !DILocation(line: 2305, column: 48, scope: !4032)
!4251 = !DILocation(line: 2305, column: 221, scope: !4032, atomGroup: 34, atomRank: 2)
!4252 = !DILocation(line: 0, scope: !4032)
!4253 = !DILocation(line: 2305, column: 257, scope: !4032)
!4254 = !DILocation(line: 2306, column: 21, scope: !4033, atomGroup: 36, atomRank: 1)
!4255 = !DILocation(line: 2308, column: 26, scope: !4039)
!4256 = !DILocation(line: 2308, column: 32, scope: !4039, atomGroup: 37, atomRank: 2)
!4257 = !DILocation(line: 2308, column: 32, scope: !4039, atomGroup: 37, atomRank: 1)
!4258 = !DILocation(line: 2312, column: 53, scope: !4038, atomGroup: 39, atomRank: 2)
!4259 = !DILocation(line: 2312, column: 60, scope: !4038, atomGroup: 39, atomRank: 1)
!4260 = !DILocation(line: 2312, column: 72, scope: !4038)
!4261 = !DILocation(line: 2312, column: 77, scope: !4038, atomGroup: 40, atomRank: 2)
!4262 = !DILocation(line: 2312, column: 84, scope: !4038, atomGroup: 40, atomRank: 1)
!4263 = !DILocation(line: 2313, column: 38, scope: !4038)
!4264 = !DILocation(line: 2313, column: 66, scope: !4038)
!4265 = !DILocation(line: 2312, column: 84, scope: !4038, atomGroup: 38, atomRank: 2)
!4266 = !DILocation(line: 2314, column: 73, scope: !4038)
!4267 = !DILocation(line: 0, scope: !4038)
!4268 = !DILocation(line: 2314, column: 56, scope: !4038)
!4269 = !DILocation(line: 2314, column: 89, scope: !4038)
!4270 = !DILocation(line: 2314, column: 105, scope: !4038)
!4271 = !DILocation(line: 2315, column: 59, scope: !4038)
!4272 = !DILocation(line: 2314, column: 17, scope: !4038)
!4273 = !DILocation(line: 2319, column: 30, scope: !4038)
!4274 = !DILocation(line: 2319, column: 30, scope: !4038, atomGroup: 41, atomRank: 2)
!4275 = !DILocation(line: 2319, column: 30, scope: !4038, atomGroup: 41, atomRank: 1)
!4276 = !DILocation(line: 2320, column: 13, scope: !4038)
!4277 = !DILocation(line: 2257, column: 35, scope: !4021, atomGroup: 10, atomRank: 3)
!4278 = !DILocation(line: 2257, column: 34, scope: !4021, atomGroup: 10, atomRank: 2)
!4279 = !DILocation(line: 2258, column: 35, scope: !4021, atomGroup: 11, atomRank: 3)
!4280 = !DILocation(line: 2258, column: 34, scope: !4021, atomGroup: 11, atomRank: 2)
!4281 = !DILocation(line: 2324, column: 48, scope: !4044, atomGroup: 44, atomRank: 2)
!4282 = !DILocation(line: 0, scope: !4044)
!4283 = !DILocation(line: 2324, column: 217, scope: !4044, atomGroup: 43, atomRank: 2)
!4284 = !DILocation(line: 0, scope: !4041)
!4285 = !DILocation(line: 2326, column: 13, scope: !4286)
!4286 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2326, column: 13)
!4287 = !DILocation(line: 2326, column: 13, scope: !4286, atomGroup: 46, atomRank: 2)
!4288 = !DILocation(line: 2326, column: 13, scope: !4286, atomGroup: 46, atomRank: 1)
!4289 = !DILocation(line: 2327, column: 23, scope: !4290, atomGroup: 47, atomRank: 2)
!4290 = distinct !DILexicalBlock(scope: !4291, file: !383, line: 2327, column: 17)
!4291 = distinct !DILexicalBlock(scope: !4286, file: !383, line: 2326, column: 151)
!4292 = !DILocation(line: 2327, column: 28, scope: !4290, atomGroup: 47, atomRank: 1)
!4293 = !DILocation(line: 2327, column: 40, scope: !4290)
!4294 = !DILocation(line: 2327, column: 46, scope: !4290, atomGroup: 48, atomRank: 2)
!4295 = !DILocation(line: 2327, column: 28, scope: !4290, atomGroup: 48, atomRank: 1)
!4296 = !DILocation(line: 2328, column: 64, scope: !4297)
!4297 = distinct !DILexicalBlock(scope: !4290, file: !383, line: 2327, column: 52)
!4298 = !DILocation(line: 2328, column: 77, scope: !4297)
!4299 = !DILocation(line: 2328, column: 17, scope: !4297)
!4300 = !DILocation(line: 2329, column: 13, scope: !4297)
!4301 = !DILocation(line: 2331, column: 27, scope: !4053)
!4302 = !DILocation(line: 2331, column: 31, scope: !4053)
!4303 = !DILocation(line: 2331, column: 19, scope: !4053, atomGroup: 49, atomRank: 2)
!4304 = !DILocation(line: 2331, column: 19, scope: !4053, atomGroup: 49, atomRank: 1)
!4305 = !DILocation(line: 2332, column: 17, scope: !4051)
!4306 = !DILocation(line: 2332, column: 17, scope: !4051, atomGroup: 50, atomRank: 2)
!4307 = !DILocation(line: 2332, column: 17, scope: !4051, atomGroup: 50, atomRank: 1)
!4308 = !DILocation(line: 2333, column: 51, scope: !4049)
!4309 = !DILocation(line: 2333, column: 21, scope: !4049)
!4310 = !DILocation(line: 2333, column: 21, scope: !4049, atomGroup: 51, atomRank: 2)
!4311 = !DILocation(line: 2333, column: 21, scope: !4049, atomGroup: 51, atomRank: 1)
!4312 = !DILocation(line: 2334, column: 25, scope: !4313)
!4313 = distinct !DILexicalBlock(scope: !4048, file: !383, line: 2334, column: 25)
!4314 = !DILocation(line: 2334, column: 38, scope: !4313)
!4315 = !DILocation(line: 2334, column: 38, scope: !4313, atomGroup: 52, atomRank: 2)
!4316 = !DILocation(line: 2334, column: 38, scope: !4313, atomGroup: 52, atomRank: 1)
!4317 = !DILocation(line: 2335, column: 49, scope: !4318)
!4318 = distinct !DILexicalBlock(scope: !4313, file: !383, line: 2334, column: 43)
!4319 = !DILocation(line: 2335, column: 25, scope: !4318)
!4320 = !DILocation(line: 2336, column: 21, scope: !4318)
!4321 = !DILocation(line: 0, scope: !4047)
!4322 = !DILocation(line: 2337, column: 81, scope: !4047)
!4323 = !DILocation(line: 2337, column: 218, scope: !4047, atomGroup: 54, atomRank: 2)
!4324 = !DILocation(line: 2337, column: 254, scope: !4047)
!4325 = !DILocation(line: 2338, column: 17, scope: !4048)
!4326 = !DILocation(line: 2340, column: 20, scope: !4061)
!4327 = !DILocation(line: 2340, column: 33, scope: !4061)
!4328 = !DILocation(line: 2340, column: 33, scope: !4061, atomGroup: 56, atomRank: 2)
!4329 = !DILocation(line: 2340, column: 33, scope: !4061, atomGroup: 56, atomRank: 1)
!4330 = !DILocation(line: 2341, column: 34, scope: !4059)
!4331 = !DILocation(line: 2341, column: 40, scope: !4059)
!4332 = !DILocation(line: 2341, column: 23, scope: !4059, atomGroup: 57, atomRank: 2)
!4333 = !DILocation(line: 2341, column: 23, scope: !4059, atomGroup: 57, atomRank: 1)
!4334 = !DILocation(line: 0, scope: !4057)
!4335 = !DILocation(line: 2342, column: 77, scope: !4057)
!4336 = !DILocation(line: 2342, column: 214, scope: !4057, atomGroup: 59, atomRank: 2)
!4337 = !DILocation(line: 2342, column: 250, scope: !4057)
!4338 = !DILocation(line: 2343, column: 13, scope: !4058)
!4339 = !DILocation(line: 2344, column: 25, scope: !4071, atomGroup: 61, atomRank: 2)
!4340 = !DILocation(line: 2344, column: 17, scope: !4071, atomGroup: 61, atomRank: 1)
!4341 = !DILocation(line: 2346, column: 43, scope: !4342)
!4342 = distinct !DILexicalBlock(scope: !4070, file: !383, line: 2346, column: 29)
!4343 = !DILocation(line: 2346, column: 43, scope: !4342, atomGroup: 62, atomRank: 2)
!4344 = !DILocation(line: 2346, column: 48, scope: !4342, atomGroup: 62, atomRank: 1)
!4345 = !DILocation(line: 2346, column: 51, scope: !4342)
!4346 = !DILocation(line: 2346, column: 51, scope: !4342, atomGroup: 63, atomRank: 2)
!4347 = !DILocation(line: 2346, column: 48, scope: !4342, atomGroup: 63, atomRank: 1)
!4348 = !DILocation(line: 2347, column: 29, scope: !4349)
!4349 = distinct !DILexicalBlock(scope: !4342, file: !383, line: 2346, column: 189)
!4350 = !DILocation(line: 2348, column: 57, scope: !4349)
!4351 = !DILocation(line: 2348, column: 75, scope: !4349)
!4352 = !DILocation(line: 2348, column: 92, scope: !4349)
!4353 = !DILocation(line: 2348, column: 111, scope: !4349)
!4354 = !DILocation(line: 2349, column: 62, scope: !4349)
!4355 = !DILocation(line: 2349, column: 79, scope: !4349)
!4356 = !DILocation(line: 2349, column: 96, scope: !4349)
!4357 = !DILocation(line: 2348, column: 29, scope: !4349)
!4358 = !DILocation(line: 2350, column: 25, scope: !4349)
!4359 = !DILocation(line: 2351, column: 29, scope: !4360)
!4360 = distinct !DILexicalBlock(scope: !4070, file: !383, line: 2351, column: 29)
!4361 = !DILocation(line: 2351, column: 29, scope: !4360, atomGroup: 64, atomRank: 2)
!4362 = !DILocation(line: 2351, column: 29, scope: !4360, atomGroup: 64, atomRank: 1)
!4363 = !DILocation(line: 2352, column: 29, scope: !4364)
!4364 = distinct !DILexicalBlock(scope: !4360, file: !383, line: 2351, column: 196)
!4365 = !DILocation(line: 2352, column: 29, scope: !4364, atomGroup: 65, atomRank: 2)
!4366 = !DILocation(line: 2352, column: 29, scope: !4364, atomGroup: 65, atomRank: 1)
!4367 = !DILocation(line: 2353, column: 25, scope: !4364)
!4368 = !DILocation(line: 2356, column: 59, scope: !4069)
!4369 = !DILocation(line: 2356, column: 29, scope: !4069)
!4370 = !DILocation(line: 2356, column: 29, scope: !4069, atomGroup: 67, atomRank: 2)
!4371 = !DILocation(line: 2356, column: 29, scope: !4069, atomGroup: 67, atomRank: 1)
!4372 = !DILocation(line: 2357, column: 33, scope: !4067)
!4373 = !DILocation(line: 2357, column: 46, scope: !4067)
!4374 = !DILocation(line: 2357, column: 46, scope: !4067, atomGroup: 68, atomRank: 2)
!4375 = !DILocation(line: 2357, column: 46, scope: !4067, atomGroup: 68, atomRank: 1)
!4376 = !DILocation(line: 2358, column: 61, scope: !4066)
!4377 = !DILocation(line: 2358, column: 33, scope: !4066)
!4378 = !DILocation(line: 0, scope: !4065)
!4379 = !DILocation(line: 2359, column: 93, scope: !4065, atomGroup: 70, atomRank: 2)
!4380 = !DILocation(line: 2359, column: 262, scope: !4065)
!4381 = !DILocation(line: 2360, column: 29, scope: !4066)
!4382 = !DILocation(line: 2361, column: 29, scope: !4068)
!4383 = !DILocation(line: 2361, column: 29, scope: !4068, atomGroup: 72, atomRank: 2)
!4384 = !DILocation(line: 2361, column: 29, scope: !4068, atomGroup: 72, atomRank: 1)
!4385 = !DILocation(line: 2362, column: 25, scope: !4068)
!4386 = !DILocation(line: 2365, column: 42, scope: !4387)
!4387 = distinct !DILexicalBlock(scope: !4070, file: !383, line: 2365, column: 29)
!4388 = !DILocation(line: 2365, column: 42, scope: !4387, atomGroup: 74, atomRank: 2)
!4389 = !DILocation(line: 2365, column: 42, scope: !4387, atomGroup: 74, atomRank: 1)
!4390 = !DILocation(line: 2366, column: 56, scope: !4391)
!4391 = distinct !DILexicalBlock(scope: !4387, file: !383, line: 2365, column: 47)
!4392 = !DILocation(line: 2366, column: 29, scope: !4391)
!4393 = !DILocation(line: 2367, column: 76, scope: !4391)
!4394 = !DILocation(line: 2367, column: 89, scope: !4391)
!4395 = !DILocation(line: 2367, column: 29, scope: !4391)
!4396 = !DILocation(line: 2368, column: 29, scope: !4391)
!4397 = !DILocation(line: 2369, column: 25, scope: !4391)
!4398 = !DILocation(line: 2370, column: 25, scope: !4070)
!4399 = !DILocation(line: 2370, column: 38, scope: !4070, atomGroup: 75, atomRank: 1)
!4400 = !DILocation(line: 2371, column: 25, scope: !4070, atomGroup: 76, atomRank: 1)
!4401 = !DILocation(line: 0, scope: !4075)
!4402 = !DILocation(line: 2378, column: 30, scope: !4403)
!4403 = distinct !DILexicalBlock(scope: !4075, file: !383, line: 2378, column: 17)
!4404 = !DILocation(line: 2378, column: 30, scope: !4403, atomGroup: 79, atomRank: 2)
!4405 = !DILocation(line: 2378, column: 30, scope: !4403, atomGroup: 79, atomRank: 1)
!4406 = !DILocation(line: 2380, column: 25, scope: !4407)
!4407 = distinct !DILexicalBlock(scope: !4408, file: !383, line: 2380, column: 25)
!4408 = distinct !DILexicalBlock(scope: !4409, file: !383, line: 2379, column: 45)
!4409 = distinct !DILexicalBlock(scope: !4410, file: !383, line: 2379, column: 21)
!4410 = distinct !DILexicalBlock(scope: !4403, file: !383, line: 2378, column: 35)
!4411 = !DILocation(line: 2380, column: 25, scope: !4407, atomGroup: 81, atomRank: 2)
!4412 = !DILocation(line: 2380, column: 25, scope: !4407, atomGroup: 81, atomRank: 1)
!4413 = !DILocation(line: 2381, column: 47, scope: !4414)
!4414 = distinct !DILexicalBlock(scope: !4415, file: !383, line: 2381, column: 29)
!4415 = distinct !DILexicalBlock(scope: !4407, file: !383, line: 2380, column: 163)
!4416 = !DILocation(line: 2381, column: 53, scope: !4414)
!4417 = !DILocation(line: 2381, column: 35, scope: !4414, atomGroup: 82, atomRank: 2)
!4418 = !DILocation(line: 2381, column: 35, scope: !4414, atomGroup: 82, atomRank: 1)
!4419 = !DILocation(line: 2382, column: 52, scope: !4420)
!4420 = distinct !DILexicalBlock(scope: !4414, file: !383, line: 2381, column: 58)
!4421 = !DILocation(line: 2382, column: 29, scope: !4420)
!4422 = !DILocation(line: 2383, column: 42, scope: !4423)
!4423 = distinct !DILexicalBlock(scope: !4420, file: !383, line: 2383, column: 33)
!4424 = !DILocation(line: 2383, column: 47, scope: !4423, atomGroup: 83, atomRank: 2)
!4425 = !DILocation(line: 2383, column: 47, scope: !4423, atomGroup: 83, atomRank: 1)
!4426 = !DILocation(line: 2384, column: 33, scope: !4427)
!4427 = distinct !DILexicalBlock(scope: !4423, file: !383, line: 2383, column: 57)
!4428 = !DILocation(line: 2385, column: 37, scope: !4429)
!4429 = distinct !DILexicalBlock(scope: !4427, file: !383, line: 2385, column: 37)
!4430 = !DILocation(line: 2385, column: 37, scope: !4429, atomGroup: 84, atomRank: 2)
!4431 = !DILocation(line: 2385, column: 37, scope: !4429, atomGroup: 84, atomRank: 1)
!4432 = !DILocation(line: 2386, column: 37, scope: !4433)
!4433 = distinct !DILexicalBlock(scope: !4429, file: !383, line: 2385, column: 209)
!4434 = !DILocation(line: 2387, column: 33, scope: !4433)
!4435 = !DILocation(line: 2390, column: 67, scope: !4415)
!4436 = !DILocation(line: 2390, column: 56, scope: !4415)
!4437 = !DILocation(line: 2390, column: 73, scope: !4415)
!4438 = !DILocation(line: 2390, column: 25, scope: !4415)
!4439 = !DILocation(line: 2391, column: 21, scope: !4415)
!4440 = !DILocation(line: 2392, column: 21, scope: !4408)
!4441 = !DILocation(line: 2393, column: 17, scope: !4408)
!4442 = !DILocation(line: 2395, column: 13, scope: !4075)
!4443 = !DILocation(line: 2396, column: 26, scope: !4085)
!4444 = !DILocation(line: 2396, column: 32, scope: !4085, atomGroup: 85, atomRank: 2)
!4445 = !DILocation(line: 2396, column: 37, scope: !4085, atomGroup: 85, atomRank: 1)
!4446 = !DILocation(line: 2396, column: 49, scope: !4085)
!4447 = !DILocation(line: 2396, column: 55, scope: !4085, atomGroup: 86, atomRank: 2)
!4448 = !DILocation(line: 2396, column: 64, scope: !4085, atomGroup: 86, atomRank: 1)
!4449 = !DILocation(line: 2396, column: 105, scope: !4085)
!4450 = !DILocation(line: 2396, column: 69, scope: !4085)
!4451 = !DILocation(line: 2396, column: 69, scope: !4085, atomGroup: 87, atomRank: 2)
!4452 = !DILocation(line: 2396, column: 64, scope: !4085, atomGroup: 87, atomRank: 1)
!4453 = !DILocation(line: 2397, column: 25, scope: !4084, atomGroup: 88, atomRank: 2)
!4454 = !DILocation(line: 2397, column: 17, scope: !4084, atomGroup: 88, atomRank: 1)
!4455 = !DILocation(line: 2399, column: 31, scope: !4456)
!4456 = distinct !DILexicalBlock(scope: !4083, file: !383, line: 2399, column: 29)
!4457 = !DILocation(line: 2399, column: 44, scope: !4456)
!4458 = !DILocation(line: 2399, column: 44, scope: !4456, atomGroup: 89, atomRank: 2)
!4459 = !DILocation(line: 2399, column: 49, scope: !4456, atomGroup: 89, atomRank: 1)
!4460 = !DILocation(line: 2399, column: 52, scope: !4456)
!4461 = !DILocation(line: 2399, column: 52, scope: !4456, atomGroup: 90, atomRank: 2)
!4462 = !DILocation(line: 2399, column: 49, scope: !4456, atomGroup: 90, atomRank: 1)
!4463 = !DILocation(line: 2400, column: 29, scope: !4464)
!4464 = distinct !DILexicalBlock(scope: !4456, file: !383, line: 2399, column: 190)
!4465 = !DILocation(line: 2401, column: 57, scope: !4464)
!4466 = !DILocation(line: 2401, column: 75, scope: !4464)
!4467 = !DILocation(line: 2401, column: 92, scope: !4464)
!4468 = !DILocation(line: 2401, column: 111, scope: !4464)
!4469 = !DILocation(line: 2402, column: 62, scope: !4464)
!4470 = !DILocation(line: 2402, column: 79, scope: !4464)
!4471 = !DILocation(line: 2402, column: 96, scope: !4464)
!4472 = !DILocation(line: 2401, column: 29, scope: !4464)
!4473 = !DILocation(line: 2403, column: 25, scope: !4464)
!4474 = !DILocation(line: 2404, column: 29, scope: !4475)
!4475 = distinct !DILexicalBlock(scope: !4083, file: !383, line: 2404, column: 29)
!4476 = !DILocation(line: 2404, column: 29, scope: !4475, atomGroup: 91, atomRank: 2)
!4477 = !DILocation(line: 2404, column: 29, scope: !4475, atomGroup: 91, atomRank: 1)
!4478 = !DILocation(line: 2405, column: 29, scope: !4479)
!4479 = distinct !DILexicalBlock(scope: !4475, file: !383, line: 2404, column: 197)
!4480 = !DILocation(line: 2405, column: 29, scope: !4479, atomGroup: 92, atomRank: 2)
!4481 = !DILocation(line: 2405, column: 29, scope: !4479, atomGroup: 92, atomRank: 1)
!4482 = !DILocation(line: 2406, column: 25, scope: !4479)
!4483 = !DILocation(line: 2409, column: 59, scope: !4082)
!4484 = !DILocation(line: 2409, column: 29, scope: !4082)
!4485 = !DILocation(line: 2409, column: 29, scope: !4082, atomGroup: 94, atomRank: 2)
!4486 = !DILocation(line: 2409, column: 29, scope: !4082, atomGroup: 94, atomRank: 1)
!4487 = !DILocation(line: 2410, column: 35, scope: !4080)
!4488 = !DILocation(line: 2410, column: 48, scope: !4080)
!4489 = !DILocation(line: 2410, column: 48, scope: !4080, atomGroup: 95, atomRank: 2)
!4490 = !DILocation(line: 2410, column: 33, scope: !4080, atomGroup: 95, atomRank: 1)
!4491 = !DILocation(line: 2411, column: 33, scope: !4079)
!4492 = !DILocation(line: 2412, column: 61, scope: !4079)
!4493 = !DILocation(line: 2412, column: 33, scope: !4079)
!4494 = !DILocation(line: 0, scope: !4078)
!4495 = !DILocation(line: 2413, column: 93, scope: !4078, atomGroup: 97, atomRank: 2)
!4496 = !DILocation(line: 2413, column: 262, scope: !4078)
!4497 = !DILocation(line: 2414, column: 29, scope: !4079)
!4498 = !DILocation(line: 2415, column: 29, scope: !4081)
!4499 = !DILocation(line: 2415, column: 29, scope: !4081, atomGroup: 99, atomRank: 2)
!4500 = !DILocation(line: 2415, column: 29, scope: !4081, atomGroup: 99, atomRank: 1)
!4501 = !DILocation(line: 2416, column: 25, scope: !4081)
!4502 = !DILocation(line: 2419, column: 31, scope: !4503)
!4503 = distinct !DILexicalBlock(scope: !4083, file: !383, line: 2419, column: 29)
!4504 = !DILocation(line: 2419, column: 44, scope: !4503)
!4505 = !DILocation(line: 2419, column: 44, scope: !4503, atomGroup: 101, atomRank: 2)
!4506 = !DILocation(line: 2419, column: 29, scope: !4503, atomGroup: 101, atomRank: 1)
!4507 = !DILocation(line: 2420, column: 56, scope: !4508)
!4508 = distinct !DILexicalBlock(scope: !4503, file: !383, line: 2419, column: 50)
!4509 = !DILocation(line: 2420, column: 29, scope: !4508)
!4510 = !DILocation(line: 2421, column: 76, scope: !4508)
!4511 = !DILocation(line: 2421, column: 89, scope: !4508)
!4512 = !DILocation(line: 2421, column: 29, scope: !4508)
!4513 = !DILocation(line: 2422, column: 29, scope: !4508)
!4514 = !DILocation(line: 2423, column: 29, scope: !4508)
!4515 = !DILocation(line: 2425, column: 25, scope: !4083)
!4516 = !DILocation(line: 2425, column: 25, scope: !4083, atomGroup: 102, atomRank: 2)
!4517 = !DILocation(line: 2424, column: 25, scope: !4508)
!4518 = !DILocation(line: 2425, column: 25, scope: !4083, atomGroup: 102, atomRank: 1)
!4519 = !DILocation(line: 2426, column: 25, scope: !4083, atomGroup: 103, atomRank: 1)
!4520 = !DILocation(line: 2429, column: 25, scope: !4083, atomGroup: 105, atomRank: 1)
!4521 = !DILocation(line: 2434, column: 26, scope: !4096)
!4522 = !DILocation(line: 2434, column: 32, scope: !4096, atomGroup: 107, atomRank: 2)
!4523 = !DILocation(line: 2434, column: 37, scope: !4096, atomGroup: 107, atomRank: 1)
!4524 = !DILocation(line: 2434, column: 49, scope: !4096)
!4525 = !DILocation(line: 2434, column: 55, scope: !4096)
!4526 = !DILocation(line: 2434, column: 59, scope: !4096, atomGroup: 108, atomRank: 2)
!4527 = !DILocation(line: 2434, column: 68, scope: !4096, atomGroup: 108, atomRank: 1)
!4528 = !DILocation(line: 2434, column: 109, scope: !4096)
!4529 = !DILocation(line: 2434, column: 73, scope: !4096)
!4530 = !DILocation(line: 2434, column: 73, scope: !4096, atomGroup: 109, atomRank: 2)
!4531 = !DILocation(line: 2434, column: 68, scope: !4096, atomGroup: 109, atomRank: 1)
!4532 = !DILocation(line: 2435, column: 25, scope: !4095, atomGroup: 110, atomRank: 2)
!4533 = !DILocation(line: 2435, column: 17, scope: !4095, atomGroup: 110, atomRank: 1)
!4534 = !DILocation(line: 2437, column: 30, scope: !4535)
!4535 = distinct !DILexicalBlock(scope: !4094, file: !383, line: 2437, column: 29)
!4536 = !DILocation(line: 2437, column: 43, scope: !4535)
!4537 = !DILocation(line: 2437, column: 43, scope: !4535, atomGroup: 111, atomRank: 2)
!4538 = !DILocation(line: 2437, column: 48, scope: !4535, atomGroup: 111, atomRank: 1)
!4539 = !DILocation(line: 2437, column: 51, scope: !4535)
!4540 = !DILocation(line: 2437, column: 51, scope: !4535, atomGroup: 112, atomRank: 2)
!4541 = !DILocation(line: 2437, column: 48, scope: !4535, atomGroup: 112, atomRank: 1)
!4542 = !DILocation(line: 2438, column: 29, scope: !4543)
!4543 = distinct !DILexicalBlock(scope: !4535, file: !383, line: 2437, column: 189)
!4544 = !DILocation(line: 2439, column: 57, scope: !4543)
!4545 = !DILocation(line: 2439, column: 75, scope: !4543)
!4546 = !DILocation(line: 2439, column: 92, scope: !4543)
!4547 = !DILocation(line: 2439, column: 111, scope: !4543)
!4548 = !DILocation(line: 2440, column: 62, scope: !4543)
!4549 = !DILocation(line: 2440, column: 79, scope: !4543)
!4550 = !DILocation(line: 2440, column: 96, scope: !4543)
!4551 = !DILocation(line: 2439, column: 29, scope: !4543)
!4552 = !DILocation(line: 2441, column: 25, scope: !4543)
!4553 = !DILocation(line: 2442, column: 29, scope: !4554)
!4554 = distinct !DILexicalBlock(scope: !4094, file: !383, line: 2442, column: 29)
!4555 = !DILocation(line: 2442, column: 29, scope: !4554, atomGroup: 113, atomRank: 2)
!4556 = !DILocation(line: 2442, column: 29, scope: !4554, atomGroup: 113, atomRank: 1)
!4557 = !DILocation(line: 2443, column: 29, scope: !4558)
!4558 = distinct !DILexicalBlock(scope: !4554, file: !383, line: 2442, column: 197)
!4559 = !DILocation(line: 2443, column: 29, scope: !4558, atomGroup: 114, atomRank: 2)
!4560 = !DILocation(line: 2443, column: 29, scope: !4558, atomGroup: 114, atomRank: 1)
!4561 = !DILocation(line: 2444, column: 25, scope: !4558)
!4562 = !DILocation(line: 2447, column: 59, scope: !4093)
!4563 = !DILocation(line: 2447, column: 29, scope: !4093)
!4564 = !DILocation(line: 2447, column: 29, scope: !4093, atomGroup: 116, atomRank: 2)
!4565 = !DILocation(line: 2447, column: 29, scope: !4093, atomGroup: 116, atomRank: 1)
!4566 = !DILocation(line: 2448, column: 33, scope: !4091)
!4567 = !DILocation(line: 2448, column: 46, scope: !4091)
!4568 = !DILocation(line: 2448, column: 46, scope: !4091, atomGroup: 117, atomRank: 2)
!4569 = !DILocation(line: 2448, column: 46, scope: !4091, atomGroup: 117, atomRank: 1)
!4570 = !DILocation(line: 2449, column: 33, scope: !4090)
!4571 = !DILocation(line: 2450, column: 61, scope: !4090)
!4572 = !DILocation(line: 2450, column: 33, scope: !4090)
!4573 = !DILocation(line: 0, scope: !4089)
!4574 = !DILocation(line: 2451, column: 93, scope: !4089, atomGroup: 119, atomRank: 2)
!4575 = !DILocation(line: 2451, column: 262, scope: !4089)
!4576 = !DILocation(line: 2452, column: 29, scope: !4090)
!4577 = !DILocation(line: 2453, column: 29, scope: !4092)
!4578 = !DILocation(line: 2453, column: 29, scope: !4092, atomGroup: 121, atomRank: 2)
!4579 = !DILocation(line: 2453, column: 29, scope: !4092, atomGroup: 121, atomRank: 1)
!4580 = !DILocation(line: 2454, column: 25, scope: !4092)
!4581 = !DILocation(line: 2457, column: 29, scope: !4582)
!4582 = distinct !DILexicalBlock(scope: !4094, file: !383, line: 2457, column: 29)
!4583 = !DILocation(line: 2457, column: 42, scope: !4582)
!4584 = !DILocation(line: 2457, column: 42, scope: !4582, atomGroup: 123, atomRank: 2)
!4585 = !DILocation(line: 2457, column: 42, scope: !4582, atomGroup: 123, atomRank: 1)
!4586 = !DILocation(line: 2458, column: 56, scope: !4587)
!4587 = distinct !DILexicalBlock(scope: !4582, file: !383, line: 2457, column: 47)
!4588 = !DILocation(line: 2458, column: 29, scope: !4587)
!4589 = !DILocation(line: 2459, column: 76, scope: !4587)
!4590 = !DILocation(line: 2459, column: 89, scope: !4587)
!4591 = !DILocation(line: 2459, column: 29, scope: !4587)
!4592 = !DILocation(line: 2460, column: 29, scope: !4587)
!4593 = !DILocation(line: 2461, column: 29, scope: !4587)
!4594 = !DILocation(line: 2463, column: 25, scope: !4094)
!4595 = !DILocation(line: 2463, column: 25, scope: !4094, atomGroup: 124, atomRank: 2)
!4596 = !DILocation(line: 2462, column: 25, scope: !4587)
!4597 = !DILocation(line: 2463, column: 25, scope: !4094, atomGroup: 124, atomRank: 1)
!4598 = !DILocation(line: 2464, column: 25, scope: !4094, atomGroup: 125, atomRank: 1)
!4599 = !DILocation(line: 2467, column: 25, scope: !4094, atomGroup: 127, atomRank: 1)
!4600 = !DILocation(line: 2472, column: 17, scope: !4104)
!4601 = !DILocation(line: 2472, column: 17, scope: !4104, atomGroup: 129, atomRank: 2)
!4602 = !DILocation(line: 2472, column: 184, scope: !4104, atomGroup: 129, atomRank: 1)
!4603 = !DILocation(line: 2473, column: 38, scope: !4102)
!4604 = !DILocation(line: 2473, column: 44, scope: !4102)
!4605 = !DILocation(line: 2473, column: 27, scope: !4102, atomGroup: 132, atomRank: 2)
!4606 = !DILocation(line: 2473, column: 27, scope: !4102, atomGroup: 132, atomRank: 1)
!4607 = !DILocation(line: 0, scope: !4100)
!4608 = !DILocation(line: 2474, column: 81, scope: !4100)
!4609 = !DILocation(line: 2474, column: 218, scope: !4100, atomGroup: 134, atomRank: 2)
!4610 = !DILocation(line: 2474, column: 254, scope: !4100)
!4611 = !DILocation(line: 2475, column: 17, scope: !4101)
!4612 = !DILocation(line: 2476, column: 21, scope: !4613)
!4613 = distinct !DILexicalBlock(scope: !4102, file: !383, line: 2475, column: 24)
!4614 = !DILocation(line: 2476, column: 34, scope: !4613, atomGroup: 136, atomRank: 1)
!4615 = !DILocation(line: 2480, column: 9, scope: !4041)
!4616 = !DILocation(line: 2481, column: 9, scope: !4041)
!4617 = !DILocation(line: 0, scope: !497, inlinedAt: !4618)
!4618 = distinct !DILocation(line: 2482, column: 9, scope: !4041)
!4619 = !DILocation(line: 232, column: 5, scope: !497, inlinedAt: !4618)
!4620 = !DILocation(line: 233, column: 5, scope: !497, inlinedAt: !4618)
!4621 = !DILocation(line: 234, column: 5, scope: !497, inlinedAt: !4618)
!4622 = !DILocation(line: 235, column: 5, scope: !497, inlinedAt: !4618)
!4623 = !DILocation(line: 236, column: 5, scope: !497, inlinedAt: !4618)
!4624 = !DILocation(line: 237, column: 5, scope: !497, inlinedAt: !4618)
!4625 = !DILocation(line: 238, column: 5, scope: !497, inlinedAt: !4618)
!4626 = !DILocation(line: 2483, column: 9, scope: !4041)
!4627 = !DILocation(line: 2484, column: 9, scope: !4041)
!4628 = !DILocation(line: 2485, column: 9, scope: !4041)
!4629 = !DILocation(line: 2486, column: 9, scope: !4041)
!4630 = !DILocation(line: 2487, column: 9, scope: !4041)
!4631 = !DILocation(line: 2488, column: 9, scope: !4041)
!4632 = !DILocation(line: 2489, column: 9, scope: !4041)
!4633 = !DILocation(line: 2490, column: 9, scope: !4041)
!4634 = !DILocation(line: 2491, column: 9, scope: !4041)
!4635 = !DILocation(line: 2492, column: 9, scope: !4041)
!4636 = !DILocation(line: 2493, column: 22, scope: !4637)
!4637 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2493, column: 13)
!4638 = !DILocation(line: 2493, column: 27, scope: !4637, atomGroup: 137, atomRank: 2)
!4639 = !DILocation(line: 2493, column: 36, scope: !4637, atomGroup: 137, atomRank: 1)
!4640 = !DILocation(line: 2494, column: 13, scope: !4641)
!4641 = distinct !DILexicalBlock(scope: !4637, file: !383, line: 2493, column: 51)
!4642 = !DILocation(line: 2495, column: 9, scope: !4641)
!4643 = !DILocation(line: 2496, column: 13, scope: !4111)
!4644 = !DILocation(line: 2496, column: 26, scope: !4111)
!4645 = !DILocation(line: 2496, column: 26, scope: !4111, atomGroup: 139, atomRank: 2)
!4646 = !DILocation(line: 2496, column: 26, scope: !4111, atomGroup: 139, atomRank: 1)
!4647 = !DILocation(line: 2497, column: 13, scope: !4648)
!4648 = distinct !DILexicalBlock(scope: !4111, file: !383, line: 2496, column: 31)
!4649 = !DILocation(line: 2498, column: 25, scope: !4650)
!4650 = distinct !DILexicalBlock(scope: !4648, file: !383, line: 2498, column: 17)
!4651 = !DILocation(line: 2498, column: 23, scope: !4650, atomGroup: 140, atomRank: 2)
!4652 = !DILocation(line: 2498, column: 23, scope: !4650, atomGroup: 140, atomRank: 1)
!4653 = !DILocation(line: 2499, column: 17, scope: !4654)
!4654 = distinct !DILexicalBlock(scope: !4650, file: !383, line: 2498, column: 56)
!4655 = !DILocation(line: 2500, column: 13, scope: !4654)
!4656 = !DILocation(line: 2501, column: 17, scope: !4657)
!4657 = distinct !DILexicalBlock(scope: !4648, file: !383, line: 2501, column: 17)
!4658 = !DILocation(line: 2501, column: 190, scope: !4657)
!4659 = !DILocation(line: 2501, column: 190, scope: !4657, atomGroup: 141, atomRank: 2)
!4660 = !DILocation(line: 2501, column: 190, scope: !4657, atomGroup: 141, atomRank: 1)
!4661 = !DILocation(line: 2502, column: 17, scope: !4662)
!4662 = distinct !DILexicalBlock(scope: !4657, file: !383, line: 2501, column: 204)
!4663 = !DILocation(line: 2503, column: 13, scope: !4662)
!4664 = !DILocation(line: 2504, column: 17, scope: !4665)
!4665 = distinct !DILexicalBlock(scope: !4648, file: !383, line: 2504, column: 17)
!4666 = !DILocation(line: 2504, column: 188, scope: !4665)
!4667 = !DILocation(line: 2504, column: 188, scope: !4665, atomGroup: 142, atomRank: 2)
!4668 = !DILocation(line: 2504, column: 188, scope: !4665, atomGroup: 142, atomRank: 1)
!4669 = !DILocation(line: 2505, column: 17, scope: !4670)
!4670 = distinct !DILexicalBlock(scope: !4665, file: !383, line: 2504, column: 202)
!4671 = !DILocation(line: 2506, column: 13, scope: !4670)
!4672 = !DILocation(line: 2507, column: 17, scope: !4673)
!4673 = distinct !DILexicalBlock(scope: !4648, file: !383, line: 2507, column: 17)
!4674 = !DILocation(line: 2507, column: 188, scope: !4673)
!4675 = !DILocation(line: 2507, column: 188, scope: !4673, atomGroup: 143, atomRank: 2)
!4676 = !DILocation(line: 2507, column: 188, scope: !4673, atomGroup: 143, atomRank: 1)
!4677 = !DILocation(line: 2508, column: 17, scope: !4678)
!4678 = distinct !DILexicalBlock(scope: !4673, file: !383, line: 2507, column: 193)
!4679 = !DILocation(line: 2509, column: 13, scope: !4678)
!4680 = !DILocation(line: 2510, column: 17, scope: !4681)
!4681 = distinct !DILexicalBlock(scope: !4648, file: !383, line: 2510, column: 17)
!4682 = !DILocation(line: 2510, column: 30, scope: !4681)
!4683 = !DILocation(line: 2510, column: 30, scope: !4681, atomGroup: 144, atomRank: 2)
!4684 = !DILocation(line: 2510, column: 30, scope: !4681, atomGroup: 144, atomRank: 1)
!4685 = !DILocation(line: 2511, column: 17, scope: !4686)
!4686 = distinct !DILexicalBlock(scope: !4681, file: !383, line: 2510, column: 35)
!4687 = !DILocation(line: 2512, column: 13, scope: !4686)
!4688 = !DILocation(line: 2514, column: 13, scope: !4110)
!4689 = !DILocation(line: 2515, column: 13, scope: !4110)
!4690 = !DILocation(line: 0, scope: !4108)
!4691 = !DILocation(line: 2516, column: 87, scope: !4108)
!4692 = !DILocation(line: 2516, column: 75, scope: !4108, atomGroup: 146, atomRank: 2)
!4693 = !DILocation(line: 2516, column: 112, scope: !4108)
!4694 = !DILocation(line: 2516, column: 298, scope: !4109)
!4695 = !DILocation(line: 2516, column: 298, scope: !4109, atomGroup: 147, atomRank: 2)
!4696 = !DILocation(line: 2516, column: 298, scope: !4109, atomGroup: 147, atomRank: 1)
!4697 = !DILocation(line: 2517, column: 17, scope: !4698)
!4698 = distinct !DILexicalBlock(scope: !4109, file: !383, line: 2516, column: 312)
!4699 = !DILocation(line: 2518, column: 13, scope: !4698)
!4700 = !DILocation(line: 2523, column: 14, scope: !4701)
!4701 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2523, column: 12)
!4702 = !DILocation(line: 2523, column: 26, scope: !4701)
!4703 = !DILocation(line: 2523, column: 26, scope: !4701, atomGroup: 148, atomRank: 2)
!4704 = !DILocation(line: 2523, column: 29, scope: !4701, atomGroup: 148, atomRank: 1)
!4705 = !DILocation(line: 2523, column: 47, scope: !4701)
!4706 = !DILocation(line: 2523, column: 52, scope: !4701)
!4707 = !DILocation(line: 2523, column: 36, scope: !4701, atomGroup: 149, atomRank: 2)
!4708 = !DILocation(line: 2523, column: 29, scope: !4701, atomGroup: 149, atomRank: 1)
!4709 = !DILocation(line: 2523, column: 126, scope: !4710)
!4710 = distinct !DILexicalBlock(scope: !4701, file: !383, line: 2523, column: 55)
!4711 = !DILocation(line: 2523, column: 97, scope: !4710)
!4712 = !DILocation(line: 2524, column: 14, scope: !4713)
!4713 = distinct !DILexicalBlock(scope: !4041, file: !383, line: 2524, column: 12)
!4714 = !DILocation(line: 2523, column: 134, scope: !4710)
!4715 = !DILocation(line: 2524, column: 26, scope: !4713)
!4716 = !DILocation(line: 2524, column: 26, scope: !4713, atomGroup: 150, atomRank: 2)
!4717 = !DILocation(line: 2524, column: 29, scope: !4713, atomGroup: 150, atomRank: 1)
!4718 = !DILocation(line: 2524, column: 47, scope: !4713)
!4719 = !DILocation(line: 2524, column: 52, scope: !4713)
!4720 = !DILocation(line: 2524, column: 36, scope: !4713, atomGroup: 151, atomRank: 2)
!4721 = !DILocation(line: 2524, column: 29, scope: !4713, atomGroup: 151, atomRank: 1)
!4722 = !DILocation(line: 2524, column: 130, scope: !4723)
!4723 = distinct !DILexicalBlock(scope: !4713, file: !383, line: 2524, column: 55)
!4724 = !DILocation(line: 2524, column: 99, scope: !4723)
!4725 = !DILocation(line: 2524, column: 138, scope: !4723)
!4726 = !DILocation(line: 2526, column: 33, scope: !4041, atomGroup: 152, atomRank: 2)
!4727 = !DILocation(line: 2526, column: 14, scope: !4041)
!4728 = !DILocation(line: 2526, column: 9, scope: !4041)
!4729 = !DILocation(line: 2526, column: 31, scope: !4041, atomGroup: 152, atomRank: 1)
!4730 = !DILocation(line: 2527, column: 13, scope: !4116)
!4731 = !DILocation(line: 2527, column: 26, scope: !4116, atomGroup: 153, atomRank: 2)
!4732 = !DILocation(line: 2527, column: 31, scope: !4116, atomGroup: 153, atomRank: 1)
!4733 = !DILocation(line: 2527, column: 35, scope: !4116)
!4734 = !DILocation(line: 2527, column: 48, scope: !4116)
!4735 = !DILocation(line: 2527, column: 48, scope: !4116, atomGroup: 154, atomRank: 2)
!4736 = !DILocation(line: 2527, column: 53, scope: !4116, atomGroup: 154, atomRank: 1)
!4737 = !DILocation(line: 2527, column: 57, scope: !4116)
!4738 = !DILocation(line: 2527, column: 228, scope: !4116)
!4739 = !DILocation(line: 2527, column: 228, scope: !4116, atomGroup: 155, atomRank: 2)
!4740 = !DILocation(line: 2527, column: 53, scope: !4116, atomGroup: 155, atomRank: 1)
!4741 = !DILocation(line: 2528, column: 40, scope: !4114)
!4742 = !DILocation(line: 2528, column: 246, scope: !4114)
!4743 = !DILocation(line: 2528, column: 253, scope: !4114, atomGroup: 156, atomRank: 2)
!4744 = !DILocation(line: 0, scope: !4114)
!4745 = !DILocation(line: 2528, column: 289, scope: !4114)
!4746 = !DILocation(line: 2529, column: 13, scope: !4115)
!4747 = !DILocation(line: 2529, column: 219, scope: !4115)
!4748 = !DILocation(line: 2529, column: 230, scope: !4115)
!4749 = !DILocation(line: 2529, column: 230, scope: !4115, atomGroup: 158, atomRank: 2)
!4750 = !DILocation(line: 2529, column: 230, scope: !4115, atomGroup: 158, atomRank: 1)
!4751 = !DILocation(line: 2530, column: 9, scope: !4115)
!4752 = !DILocation(line: 2533, column: 13, scope: !4125)
!4753 = !DILocation(line: 2533, column: 26, scope: !4125, atomGroup: 160, atomRank: 2)
!4754 = !DILocation(line: 2533, column: 26, scope: !4125, atomGroup: 160, atomRank: 1)
!4755 = !DILocation(line: 2537, column: 18, scope: !4756)
!4756 = distinct !DILexicalBlock(scope: !4124, file: !383, line: 2537, column: 16)
!4757 = !DILocation(line: 2537, column: 30, scope: !4756)
!4758 = !DILocation(line: 2537, column: 30, scope: !4756, atomGroup: 161, atomRank: 2)
!4759 = !DILocation(line: 2537, column: 16, scope: !4756, atomGroup: 161, atomRank: 1)
!4760 = !DILocation(line: 2537, column: 115, scope: !4761)
!4761 = distinct !DILexicalBlock(scope: !4756, file: !383, line: 2537, column: 34)
!4762 = !DILocation(line: 2537, column: 81, scope: !4761)
!4763 = !DILocation(line: 2539, column: 17, scope: !4123)
!4764 = !DILocation(line: 2537, column: 123, scope: !4761)
!4765 = !DILocation(line: 2539, column: 30, scope: !4123)
!4766 = !DILocation(line: 2539, column: 30, scope: !4123, atomGroup: 162, atomRank: 2)
!4767 = !DILocation(line: 2539, column: 30, scope: !4123, atomGroup: 162, atomRank: 1)
!4768 = !DILocation(line: 2540, column: 17, scope: !4769)
!4769 = distinct !DILexicalBlock(scope: !4123, file: !383, line: 2539, column: 35)
!4770 = !DILocation(line: 2541, column: 17, scope: !4769)
!4771 = !DILocation(line: 2542, column: 17, scope: !4769)
!4772 = !DILocation(line: 0, scope: !1389, inlinedAt: !4773)
!4773 = distinct !DILocation(line: 2543, column: 17, scope: !4769)
!4774 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !4773)
!4775 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !4773)
!4776 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !4773, atomGroup: 1, atomRank: 2)
!4777 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !4773, atomGroup: 1, atomRank: 1)
!4778 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !4773)
!4779 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !4773)
!4780 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !4773)
!4781 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !4773)
!4782 = !DILocation(line: 0, scope: !1395, inlinedAt: !4773)
!4783 = !DILocation(line: 2544, column: 13, scope: !4769)
!4784 = !DILocation(line: 2545, column: 17, scope: !4122)
!4785 = !DILocation(line: 2546, column: 30, scope: !4121)
!4786 = !DILocation(line: 2546, column: 36, scope: !4121, atomGroup: 163, atomRank: 2)
!4787 = !DILocation(line: 2546, column: 36, scope: !4121, atomGroup: 163, atomRank: 1)
!4788 = !DILocation(line: 2547, column: 21, scope: !4789)
!4789 = distinct !DILexicalBlock(scope: !4121, file: !383, line: 2546, column: 42)
!4790 = !DILocation(line: 2548, column: 21, scope: !4789)
!4791 = !DILocation(line: 2549, column: 17, scope: !4789)
!4792 = !DILocation(line: 2549, column: 37, scope: !4120)
!4793 = !DILocation(line: 2549, column: 43, scope: !4120, atomGroup: 164, atomRank: 2)
!4794 = !DILocation(line: 2549, column: 48, scope: !4120, atomGroup: 164, atomRank: 1)
!4795 = !DILocation(line: 2549, column: 51, scope: !4120)
!4796 = !DILocation(line: 2549, column: 51, scope: !4120, atomGroup: 165, atomRank: 2)
!4797 = !DILocation(line: 2549, column: 48, scope: !4120, atomGroup: 165, atomRank: 1)
!4798 = !DILocation(line: 2550, column: 21, scope: !4799)
!4799 = distinct !DILexicalBlock(scope: !4120, file: !383, line: 2549, column: 72)
!4800 = !DILocation(line: 2551, column: 17, scope: !4799)
!4801 = !DILocation(line: 2554, column: 21, scope: !4119)
!4802 = !DILocation(line: 2555, column: 21, scope: !4119)
!4803 = !DILocation(line: 2556, column: 72, scope: !4119)
!4804 = !DILocation(line: 2556, column: 28, scope: !4119, atomGroup: 166, atomRank: 2)
!4805 = !DILocation(line: 0, scope: !4119)
!4806 = !DILocation(line: 2557, column: 34, scope: !4130)
!4807 = !DILocation(line: 2557, column: 40, scope: !4130, atomGroup: 167, atomRank: 2)
!4808 = !DILocation(line: 2557, column: 40, scope: !4130, atomGroup: 167, atomRank: 1)
!4809 = !DILocation(line: 2562, column: 25, scope: !4129)
!4810 = !DILocation(line: 2563, column: 31, scope: !4129)
!4811 = !DILocation(line: 2563, column: 219, scope: !4129)
!4812 = !DILocation(line: 2563, column: 219, scope: !4129, atomGroup: 168, atomRank: 2)
!4813 = !DILocation(line: 0, scope: !4129)
!4814 = !DILocation(line: 2564, column: 43, scope: !4129)
!4815 = !DILocation(line: 2564, column: 43, scope: !4129, atomGroup: 169, atomRank: 2)
!4816 = !DILocation(line: 2565, column: 42, scope: !4129)
!4817 = !DILocation(line: 2565, column: 42, scope: !4129, atomGroup: 170, atomRank: 2)
!4818 = !DILocation(line: 2566, column: 40, scope: !4819)
!4819 = distinct !DILexicalBlock(scope: !4129, file: !383, line: 2566, column: 29)
!4820 = !DILocation(line: 2566, column: 45, scope: !4819, atomGroup: 171, atomRank: 2)
!4821 = !DILocation(line: 0, scope: !4819)
!4822 = !DILocation(line: 2566, column: 45, scope: !4819, atomGroup: 171, atomRank: 1)
!4823 = !DILocation(line: 2567, column: 40, scope: !4824)
!4824 = distinct !DILexicalBlock(scope: !4819, file: !383, line: 2566, column: 51)
!4825 = !DILocation(line: 2567, column: 48, scope: !4824, atomGroup: 172, atomRank: 1)
!4826 = !DILocation(line: 2568, column: 40, scope: !4824)
!4827 = !DILocation(line: 2568, column: 50, scope: !4824, atomGroup: 173, atomRank: 1)
!4828 = !DILocation(line: 2569, column: 25, scope: !4824)
!4829 = !DILocation(line: 2570, column: 100, scope: !4830)
!4830 = distinct !DILexicalBlock(scope: !4819, file: !383, line: 2569, column: 32)
!4831 = !DILocation(line: 2570, column: 50, scope: !4830, atomGroup: 174, atomRank: 2)
!4832 = !DILocation(line: 2570, column: 40, scope: !4830)
!4833 = !DILocation(line: 2570, column: 48, scope: !4830, atomGroup: 174, atomRank: 1)
!4834 = !DILocation(line: 2571, column: 52, scope: !4830, atomGroup: 175, atomRank: 2)
!4835 = !DILocation(line: 2571, column: 40, scope: !4830)
!4836 = !DILocation(line: 2571, column: 50, scope: !4830, atomGroup: 175, atomRank: 1)
!4837 = !DILocation(line: 2574, column: 40, scope: !4135)
!4838 = !DILocation(line: 2574, column: 45, scope: !4135, atomGroup: 176, atomRank: 2)
!4839 = !DILocation(line: 2574, column: 45, scope: !4135, atomGroup: 176, atomRank: 1)
!4840 = !DILocation(line: 2575, column: 57, scope: !4134)
!4841 = !DILocation(line: 2575, column: 241, scope: !4134)
!4842 = !DILocation(line: 2575, column: 245, scope: !4134)
!4843 = !DILocation(line: 2575, column: 39, scope: !4134, atomGroup: 177, atomRank: 2)
!4844 = !DILocation(line: 0, scope: !4134)
!4845 = !DILocation(line: 2577, column: 56, scope: !4138)
!4846 = !DILocation(line: 2577, column: 240, scope: !4138)
!4847 = !DILocation(line: 2577, column: 240, scope: !4138, atomGroup: 178, atomRank: 2)
!4848 = !DILocation(line: 0, scope: !4138)
!4849 = !DILocation(line: 2577, column: 308, scope: !4138)
!4850 = !DILocation(line: 2578, column: 25, scope: !4134)
!4851 = !DILocation(line: 2580, column: 36, scope: !4852)
!4852 = distinct !DILexicalBlock(scope: !4119, file: !383, line: 2580, column: 25)
!4853 = !DILocation(line: 2580, column: 41, scope: !4852, atomGroup: 181, atomRank: 2)
!4854 = !DILocation(line: 2580, column: 41, scope: !4852, atomGroup: 181, atomRank: 1)
!4855 = !DILocation(line: 2581, column: 25, scope: !4856)
!4856 = distinct !DILexicalBlock(scope: !4852, file: !383, line: 2580, column: 47)
!4857 = !DILocation(line: 2582, column: 21, scope: !4856)
!4858 = !DILocation(line: 2583, column: 21, scope: !4119)
!4859 = !DILocation(line: 2589, column: 9, scope: !4144)
!4860 = !DILocation(line: 2590, column: 9, scope: !4144)
!4861 = !DILocation(line: 2591, column: 13, scope: !4143)
!4862 = !DILocation(line: 2591, column: 26, scope: !4143)
!4863 = !DILocation(line: 2591, column: 26, scope: !4143, atomGroup: 183, atomRank: 2)
!4864 = !DILocation(line: 2591, column: 26, scope: !4143, atomGroup: 183, atomRank: 1)
!4865 = !DILocation(line: 0, scope: !4142)
!4866 = !DILocation(line: 2595, column: 34, scope: !4147, atomGroup: 185, atomRank: 2)
!4867 = !DILocation(line: 0, scope: !4147)
!4868 = !DILocation(line: 2597, column: 21, scope: !4152)
!4869 = !DILocation(line: 2597, column: 21, scope: !4152, atomGroup: 186, atomRank: 2)
!4870 = !DILocation(line: 2597, column: 51, scope: !4152, atomGroup: 186, atomRank: 1)
!4871 = !DILocation(line: 2597, column: 67, scope: !4152, atomGroup: 187, atomRank: 1)
!4872 = !DILocation(line: 2598, column: 21, scope: !4152)
!4873 = !DILocation(line: 2598, column: 43, scope: !4152, atomGroup: 189, atomRank: 2)
!4874 = !DILocation(line: 2597, column: 83, scope: !4152, atomGroup: 189, atomRank: 1)
!4875 = !DILocation(line: 2602, column: 54, scope: !4150)
!4876 = !DILocation(line: 2602, column: 75, scope: !4150, atomGroup: 191, atomRank: 3)
!4877 = !DILocation(line: 2602, column: 48, scope: !4150, atomGroup: 191, atomRank: 2)
!4878 = !DILocation(line: 0, scope: !4150)
!4879 = !DILocation(line: 2602, column: 153, scope: !4150)
!4880 = !DILocation(line: 2602, column: 153, scope: !4150, atomGroup: 193, atomRank: 2)
!4881 = !DILocation(line: 2602, column: 185, scope: !4150, atomGroup: 194, atomRank: 2)
!4882 = !DILocation(line: 2602, column: 277, scope: !4150)
!4883 = !DILocation(line: 2603, column: 17, scope: !4151)
!4884 = !DILocation(line: 2606, column: 13, scope: !4142)
!4885 = !DILocation(line: 2607, column: 26, scope: !4160)
!4886 = !DILocation(line: 2607, column: 32, scope: !4160, atomGroup: 196, atomRank: 2)
!4887 = !DILocation(line: 2607, column: 37, scope: !4160, atomGroup: 196, atomRank: 1)
!4888 = !DILocation(line: 2608, column: 50, scope: !4159, atomGroup: 198, atomRank: 2)
!4889 = !DILocation(line: 0, scope: !4159)
!4890 = !DILocation(line: 2610, column: 32, scope: !4159)
!4891 = !DILocation(line: 2610, column: 27, scope: !4159)
!4892 = !DILocation(line: 2610, column: 29, scope: !4159)
!4893 = !DILocation(line: 2610, column: 29, scope: !4159, atomGroup: 199, atomRank: 2)
!4894 = !DILocation(line: 2610, column: 29, scope: !4159, atomGroup: 199, atomRank: 1)
!4895 = !DILocation(line: 2611, column: 13, scope: !4159)
!4896 = !DILocation(line: 2612, column: 17, scope: !4897)
!4897 = distinct !DILexicalBlock(scope: !4160, file: !383, line: 2611, column: 20)
!4898 = !DILocation(line: 2614, column: 17, scope: !4899)
!4899 = distinct !DILexicalBlock(scope: !4142, file: !383, line: 2614, column: 17)
!4900 = !DILocation(line: 2614, column: 30, scope: !4899)
!4901 = !DILocation(line: 2614, column: 30, scope: !4899, atomGroup: 200, atomRank: 2)
!4902 = !DILocation(line: 2614, column: 30, scope: !4899, atomGroup: 200, atomRank: 1)
!4903 = !DILocation(line: 2615, column: 17, scope: !4904)
!4904 = distinct !DILexicalBlock(scope: !4899, file: !383, line: 2614, column: 35)
!4905 = !DILocation(line: 2616, column: 13, scope: !4904)
!4906 = !DILocation(line: 2617, column: 13, scope: !4142)
!4907 = !DILocation(line: 2618, column: 9, scope: !4142)
!4908 = !DILocation(line: 2620, column: 1, scope: !4021, atomGroup: 201, atomRank: 1)
!4909 = !DISubprogram(name: "EftShot_TestBits", scope: !383, file: !383, line: 2251, type: !1156, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4910 = !DISubprogram(name: "Port_LocalCinematicBegin", scope: !383, file: !383, line: 2264, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4911 = !DISubprogram(name: "BtlSuper_GetType", scope: !383, file: !383, line: 2311, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4912 = !DISubprogram(name: "Port_ChangeRequestTechniqueObject", scope: !383, file: !383, line: 2310, type: !4913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4913 = !DISubroutineType(types: !4914)
!4914 = !{null, !5, !5, !5, !5, !5, !5}
!4915 = !DISubprogram(name: "BtlChar_RequestPlaceRelative", scope: !383, file: !383, line: 1774, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4916 = distinct !DISubprogram(name: "Port_RushLoaded", scope: !383, file: !383, line: 2181, type: !211, scopeLine: 2181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4917, keyInstructions: true)
!4917 = !{!4918, !4919, !4920, !4921, !4922, !4923, !4926}
!4918 = !DILocalVariable(name: "chr", arg: 1, scope: !4916, file: !383, line: 2181, type: !11)
!4919 = !DILocalVariable(name: "side", arg: 2, scope: !4916, file: !383, line: 2181, type: !5)
!4920 = !DILocalVariable(name: "level", arg: 3, scope: !4916, file: !383, line: 2181, type: !5)
!4921 = !DILocalVariable(name: "other", scope: !4916, file: !383, line: 2182, type: !216)
!4922 = !DILocalVariable(name: "action", scope: !4916, file: !383, line: 2183, type: !5)
!4923 = !DILocalVariable(name: "__r2l96", scope: !4924, file: !383, line: 2194, type: !5)
!4924 = distinct !DILexicalBlock(scope: !4925, file: !383, line: 2194, column: 10)
!4925 = distinct !DILexicalBlock(scope: !4916, file: !383, line: 2193, column: 9)
!4926 = !DILocalVariable(name: "__r2l97", scope: !4924, file: !383, line: 2194, type: !216)
!4927 = !DILocation(line: 0, scope: !4916)
!4928 = !DILocation(line: 2185, column: 9, scope: !4929)
!4929 = distinct !DILexicalBlock(scope: !4916, file: !383, line: 2185, column: 9)
!4930 = !DILocation(line: 2185, column: 9, scope: !4929, atomGroup: 1, atomRank: 2)
!4931 = !DILocation(line: 2185, column: 9, scope: !4929, atomGroup: 1, atomRank: 1)
!4932 = !DILocation(line: 2188, column: 9, scope: !4933)
!4933 = distinct !DILexicalBlock(scope: !4916, file: !383, line: 2188, column: 9)
!4934 = !DILocation(line: 2188, column: 28, scope: !4933, atomGroup: 3, atomRank: 2)
!4935 = !DILocation(line: 2188, column: 33, scope: !4933, atomGroup: 3, atomRank: 1)
!4936 = !DILocation(line: 2188, column: 49, scope: !4933)
!4937 = !DILocation(line: 2188, column: 41, scope: !4933, atomGroup: 4, atomRank: 2)
!4938 = !DILocation(line: 2188, column: 56, scope: !4933, atomGroup: 4, atomRank: 1)
!4939 = !DILocation(line: 2188, column: 77, scope: !4933)
!4940 = !DILocation(line: 2188, column: 69, scope: !4933, atomGroup: 5, atomRank: 2)
!4941 = !DILocation(line: 2188, column: 56, scope: !4933, atomGroup: 5, atomRank: 1)
!4942 = !DILocation(line: 2191, column: 40, scope: !4916, atomGroup: 7, atomRank: 3)
!4943 = !DILocation(line: 2192, column: 14, scope: !4916, atomGroup: 8, atomRank: 2)
!4944 = !DILocation(line: 2193, column: 28, scope: !4925, atomGroup: 9, atomRank: 1)
!4945 = !DILocation(line: 2194, column: 35, scope: !4924, atomGroup: 13, atomRank: 2)
!4946 = !DILocation(line: 0, scope: !4924)
!4947 = !DILocation(line: 2194, column: 207, scope: !4924)
!4948 = !DILocation(line: 2194, column: 251, scope: !4925, atomGroup: 15, atomRank: 2)
!4949 = !DILocation(line: 2193, column: 89, scope: !4925, atomGroup: 15, atomRank: 1)
!4950 = !DILocation(line: 2195, column: 107, scope: !4951)
!4951 = distinct !DILexicalBlock(scope: !4925, file: !383, line: 2194, column: 260)
!4952 = !DILocation(line: 2195, column: 9, scope: !4951)
!4953 = !DILocation(line: 2196, column: 9, scope: !4951, atomGroup: 16, atomRank: 1)
!4954 = !DILocation(line: 2199, column: 1, scope: !4916, atomGroup: 18, atomRank: 1)
!4955 = !DISubprogram(name: "BtlAct_SetFormRandom", scope: !383, file: !383, line: 1756, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4956 = !DISubprogram(name: "BtlAnim_JumpToEnd", scope: !383, file: !383, line: 1764, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4957 = !DISubprogram(name: "BtlPartner_LinkToOwner", scope: !383, file: !383, line: 1777, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4958 = !DISubprogram(name: "BtlPartner_SetFlag80", scope: !383, file: !383, line: 1778, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4959 = !DISubprogram(name: "BtlPartner_PlayAnim", scope: !383, file: !383, line: 1779, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4960 = !DISubprogram(name: "BtlPartner_StepAnim", scope: !383, file: !383, line: 1780, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4961 = !DISubprogram(name: "BtlChar_ResetUnk1310", scope: !383, file: !383, line: 1775, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4962 = !DISubprogram(name: "BtlMove_BrakeVertical", scope: !383, file: !383, line: 1793, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4963 = !DISubprogram(name: "BtlSuper_GetUnk223", scope: !383, file: !383, line: 1786, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4964 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !383, file: !383, line: 1771, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4965 = !DISubprogram(name: "Port_StoryYamchaWarning", scope: !383, file: !383, line: 2523, type: !4966, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4966 = !DISubroutineType(types: !4967)
!4967 = !{null, !7}
!4968 = !DISubprogram(name: "Port_StoryYamchaFinalShot", scope: !383, file: !383, line: 2524, type: !4966, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4969 = !DISubprogram(name: "Port_StoryYamchaCinematicEnd", scope: !383, file: !383, line: 2537, type: !4966, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4970 = !DISubprogram(name: "BtlChar_AddStageTimer", scope: !383, file: !383, line: 1792, type: !4971, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4971 = !DISubroutineType(types: !4972)
!4972 = !{null, !99}
!4973 = !DISubprogram(name: "BtlChar_IsDead", scope: !383, file: !383, line: 1773, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4974 = !DISubprogram(name: "BtlAct_GetLandingAction", scope: !383, file: !383, line: 1745, type: !211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4975 = !DISubprogram(name: "Port_LocalCinematicsEnabled", scope: !383, file: !383, line: 2596, type: !4976, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4976 = !DISubroutineType(types: !4977)
!4977 = !{!7}
!4978 = !DISubprogram(name: "BtlAct_GetHeight", scope: !383, file: !383, line: 1791, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4979 = !DISubprogram(name: "Port_Dbg3", scope: !383, file: !383, line: 2599, type: !4980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4980 = !DISubroutineType(types: !4981)
!4981 = !{null, !4982, !7, !7, !7, !7}
!4982 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4983, size: 64)
!4983 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !385)
!4984 = !DISubprogram(name: "BtlPartner_Release", scope: !383, file: !383, line: 1781, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4985 = distinct !DISubprogram(name: "BtlAct_SuperRushFlyHandler", scope: !383, file: !383, line: 2628, type: !168, scopeLine: 2628, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4986, keyInstructions: true)
!4986 = !{!4987, !4988, !4989, !4990, !4994, !4995, !4998, !4999, !5002, !5006, !5007, !5010}
!4987 = !DILocalVariable(name: "chr", arg: 1, scope: !4985, file: !383, line: 2628, type: !11)
!4988 = !DILocalVariable(name: "phase", arg: 2, scope: !4985, file: !383, line: 2628, type: !5)
!4989 = !DILocalVariable(name: "slot", scope: !4985, file: !383, line: 2629, type: !5)
!4990 = !DILocalVariable(name: "__r2l134", scope: !4991, file: !383, line: 2641, type: !5)
!4991 = distinct !DILexicalBlock(scope: !4992, file: !383, line: 2641, column: 10)
!4992 = distinct !DILexicalBlock(scope: !4993, file: !383, line: 2631, column: 21)
!4993 = distinct !DILexicalBlock(scope: !4985, file: !383, line: 2631, column: 9)
!4994 = !DILocalVariable(name: "__r2l135", scope: !4991, file: !383, line: 2641, type: !11)
!4995 = !DILocalVariable(name: "lean", scope: !4996, file: !383, line: 2646, type: !99)
!4996 = distinct !DILexicalBlock(scope: !4997, file: !383, line: 2645, column: 21)
!4997 = distinct !DILexicalBlock(scope: !4985, file: !383, line: 2645, column: 9)
!4998 = !DILocalVariable(name: "moving", scope: !4996, file: !383, line: 2647, type: !5)
!4999 = !DILocalVariable(name: "speed", scope: !5000, file: !383, line: 2702, type: !99)
!5000 = distinct !DILexicalBlock(scope: !5001, file: !383, line: 2701, column: 21)
!5001 = distinct !DILexicalBlock(scope: !4996, file: !383, line: 2701, column: 13)
!5002 = !DILocalVariable(name: "__r2l136", scope: !5003, file: !383, line: 2719, type: !99)
!5003 = distinct !DILexicalBlock(scope: !5004, file: !383, line: 2719, column: 14)
!5004 = distinct !DILexicalBlock(scope: !5005, file: !383, line: 2718, column: 178)
!5005 = distinct !DILexicalBlock(scope: !4996, file: !383, line: 2718, column: 13)
!5006 = !DILocalVariable(name: "__r2l137", scope: !5003, file: !383, line: 2719, type: !11)
!5007 = !DILocalVariable(name: "pose", scope: !5008, file: !383, line: 2733, type: !179)
!5008 = distinct !DILexicalBlock(scope: !5009, file: !383, line: 2732, column: 21)
!5009 = distinct !DILexicalBlock(scope: !4985, file: !383, line: 2732, column: 9)
!5010 = !DILocalVariable(name: "stop", scope: !5011, file: !383, line: 2752, type: !5)
!5011 = distinct !DILexicalBlock(scope: !5012, file: !383, line: 2751, column: 25)
!5012 = distinct !DILexicalBlock(scope: !5008, file: !383, line: 2735, column: 155)
!5013 = !DILocation(line: 0, scope: !4985)
!5014 = !DILocation(line: 2629, column: 16, scope: !4985, atomGroup: 1, atomRank: 2)
!5015 = !DILocation(line: 2631, column: 15, scope: !4993, atomGroup: 2, atomRank: 1)
!5016 = !DILocation(line: 2632, column: 196, scope: !4992)
!5017 = !DILocation(line: 2632, column: 203, scope: !4992)
!5018 = !DILocation(line: 2632, column: 9, scope: !4992)
!5019 = !DILocation(line: 2633, column: 9, scope: !4992)
!5020 = !DILocation(line: 0, scope: !983, inlinedAt: !5021)
!5021 = distinct !DILocation(line: 2634, column: 9, scope: !4992)
!5022 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !5021, atomGroup: 1, atomRank: 1)
!5023 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !5021)
!5024 = !DILocation(line: 2635, column: 9, scope: !4992)
!5025 = !DILocation(line: 2636, column: 9, scope: !4992)
!5026 = !DILocation(line: 2637, column: 9, scope: !4992)
!5027 = !DILocation(line: 0, scope: !424, inlinedAt: !5028)
!5028 = distinct !DILocation(line: 2638, column: 9, scope: !4992)
!5029 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !5028, atomGroup: 2, atomRank: 1)
!5030 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !5028)
!5031 = !DILocation(line: 0, scope: !434, inlinedAt: !5032)
!5032 = distinct !DILocation(line: 2639, column: 9, scope: !4992)
!5033 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !5032, atomGroup: 5, atomRank: 1)
!5034 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !5032)
!5035 = !DILocation(line: 194, column: 1, scope: !434, inlinedAt: !5032)
!5036 = !DILocation(line: 179, column: 20, scope: !442, inlinedAt: !5032, atomGroup: 2, atomRank: 1)
!5037 = !DILocation(line: 0, scope: !409, inlinedAt: !5038)
!5038 = distinct !DILocation(line: 2640, column: 9, scope: !4992)
!5039 = !DILocation(line: 143, column: 5, scope: !409, inlinedAt: !5038, atomGroup: 2, atomRank: 1)
!5040 = !DILocation(line: 154, column: 5, scope: !409, inlinedAt: !5038)
!5041 = !DILocation(line: 2641, column: 36, scope: !4991, atomGroup: 3, atomRank: 2)
!5042 = !DILocation(line: 0, scope: !4991)
!5043 = !DILocation(line: 2641, column: 241, scope: !4991)
!5044 = !DILocation(line: 2642, column: 9, scope: !4992)
!5045 = !DILocation(line: 2643, column: 9, scope: !4992)
!5046 = !DILocation(line: 2645, column: 15, scope: !4997, atomGroup: 5, atomRank: 1)
!5047 = !DILocation(line: 0, scope: !4996)
!5048 = !DILocation(line: 2649, column: 17, scope: !4996, atomGroup: 8, atomRank: 2)
!5049 = !DILocation(line: 2649, column: 9, scope: !4996, atomGroup: 8, atomRank: 1)
!5050 = !DILocation(line: 2653, column: 238, scope: !5051)
!5051 = distinct !DILexicalBlock(scope: !4996, file: !383, line: 2649, column: 155)
!5052 = !DILocation(line: 2653, column: 252, scope: !5051)
!5053 = !DILocation(line: 2653, column: 17, scope: !5051)
!5054 = !DILocation(line: 0, scope: !449, inlinedAt: !5055)
!5055 = distinct !DILocation(line: 2654, column: 17, scope: !5051)
!5056 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !5055)
!5057 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !5055)
!5058 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !5055)
!5059 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !5055)
!5060 = !DILocation(line: 0, scope: !455, inlinedAt: !5055)
!5061 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !5055)
!5062 = !DILocation(line: 0, scope: !489, inlinedAt: !5063)
!5063 = distinct !DILocation(line: 2656, column: 17, scope: !5051)
!5064 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !5063)
!5065 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !5063, atomGroup: 1, atomRank: 1)
!5066 = !DILocation(line: 2657, column: 17, scope: !5051, atomGroup: 10, atomRank: 1)
!5067 = !DILocation(line: 2661, column: 238, scope: !5051)
!5068 = !DILocation(line: 2661, column: 252, scope: !5051)
!5069 = !DILocation(line: 2661, column: 17, scope: !5051)
!5070 = !DILocation(line: 0, scope: !449, inlinedAt: !5071)
!5071 = distinct !DILocation(line: 2662, column: 17, scope: !5051)
!5072 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !5071)
!5073 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !5071)
!5074 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !5071)
!5075 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !5071)
!5076 = !DILocation(line: 0, scope: !455, inlinedAt: !5071)
!5077 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !5071)
!5078 = !DILocation(line: 0, scope: !489, inlinedAt: !5079)
!5079 = distinct !DILocation(line: 2664, column: 17, scope: !5051)
!5080 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !5079)
!5081 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !5079, atomGroup: 1, atomRank: 1)
!5082 = !DILocation(line: 2665, column: 17, scope: !5051, atomGroup: 12, atomRank: 1)
!5083 = !DILocation(line: 2669, column: 242, scope: !5084)
!5084 = distinct !DILexicalBlock(scope: !5051, file: !383, line: 2669, column: 21)
!5085 = !DILocation(line: 2669, column: 256, scope: !5084)
!5086 = !DILocation(line: 2669, column: 21, scope: !5084)
!5087 = !DILocation(line: 2669, column: 21, scope: !5084, atomGroup: 13, atomRank: 2)
!5088 = !DILocation(line: 2669, column: 21, scope: !5084, atomGroup: 13, atomRank: 1)
!5089 = !DILocation(line: 2670, column: 21, scope: !5090)
!5090 = distinct !DILexicalBlock(scope: !5084, file: !383, line: 2669, column: 276)
!5091 = !DILocation(line: 2671, column: 21, scope: !5090)
!5092 = !DILocation(line: 2672, column: 17, scope: !5090)
!5093 = !DILocation(line: 0, scope: !489, inlinedAt: !5094)
!5094 = distinct !DILocation(line: 2673, column: 17, scope: !5051)
!5095 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !5094)
!5096 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !5094, atomGroup: 1, atomRank: 1)
!5097 = !DILocation(line: 2674, column: 21, scope: !5098)
!5098 = distinct !DILexicalBlock(scope: !5051, file: !383, line: 2674, column: 21)
!5099 = !DILocation(line: 2674, column: 21, scope: !5098, atomGroup: 14, atomRank: 2)
!5100 = !DILocation(line: 2674, column: 21, scope: !5098, atomGroup: 14, atomRank: 1)
!5101 = !DILocation(line: 2675, column: 21, scope: !5102)
!5102 = distinct !DILexicalBlock(scope: !5098, file: !383, line: 2674, column: 159)
!5103 = !DILocation(line: 2676, column: 17, scope: !5102)
!5104 = !DILocation(line: 2677, column: 24, scope: !5051, atomGroup: 15, atomRank: 2)
!5105 = !DILocation(line: 2678, column: 17, scope: !5051, atomGroup: 16, atomRank: 1)
!5106 = !DILocation(line: 2682, column: 17, scope: !5051)
!5107 = !DILocation(line: 2683, column: 21, scope: !5108)
!5108 = distinct !DILexicalBlock(scope: !5051, file: !383, line: 2683, column: 21)
!5109 = !DILocation(line: 2683, column: 21, scope: !5108, atomGroup: 17, atomRank: 2)
!5110 = !DILocation(line: 2683, column: 21, scope: !5108, atomGroup: 17, atomRank: 1)
!5111 = !DILocation(line: 2684, column: 21, scope: !5112)
!5112 = distinct !DILexicalBlock(scope: !5108, file: !383, line: 2683, column: 159)
!5113 = !DILocation(line: 2685, column: 21, scope: !5112)
!5114 = !DILocation(line: 2686, column: 21, scope: !5112)
!5115 = !DILocation(line: 2687, column: 17, scope: !5112)
!5116 = !DILocation(line: 2695, column: 21, scope: !5117)
!5117 = distinct !DILexicalBlock(scope: !5051, file: !383, line: 2695, column: 21)
!5118 = !DILocation(line: 2695, column: 21, scope: !5117, atomGroup: 21, atomRank: 2)
!5119 = !DILocation(line: 2695, column: 21, scope: !5117, atomGroup: 21, atomRank: 1)
!5120 = !DILocation(line: 2696, column: 21, scope: !5121)
!5121 = distinct !DILexicalBlock(scope: !5117, file: !383, line: 2695, column: 188)
!5122 = !DILocation(line: 2696, column: 34, scope: !5121, atomGroup: 22, atomRank: 1)
!5123 = !DILocation(line: 2697, column: 17, scope: !5121)
!5124 = !DILocation(line: 2698, column: 40, scope: !5051)
!5125 = !DILocation(line: 2698, column: 38, scope: !5051, atomGroup: 23, atomRank: 2)
!5126 = !DILocation(line: 2699, column: 17, scope: !5051, atomGroup: 24, atomRank: 1)
!5127 = !DILocation(line: 2690, column: 17, scope: !5051)
!5128 = !DILocation(line: 2702, column: 25, scope: !5000, atomGroup: 26, atomRank: 2)
!5129 = !DILocation(line: 0, scope: !5000)
!5130 = !DILocation(line: 2704, column: 13, scope: !5000)
!5131 = !DILocation(line: 2705, column: 13, scope: !5000)
!5132 = !DILocation(line: 2706, column: 13, scope: !5000)
!5133 = !DILocation(line: 2707, column: 13, scope: !5000)
!5134 = !DILocation(line: 2708, column: 13, scope: !5000)
!5135 = !DILocation(line: 2709, column: 13, scope: !5000)
!5136 = !DILocation(line: 2710, column: 13, scope: !5000)
!5137 = !DILocation(line: 2711, column: 9, scope: !5000)
!5138 = !DILocation(line: 2712, column: 13, scope: !5139)
!5139 = distinct !DILexicalBlock(scope: !5001, file: !383, line: 2711, column: 16)
!5140 = !DILocation(line: 2714, column: 9, scope: !4996)
!5141 = !DILocation(line: 2715, column: 9, scope: !4996)
!5142 = !DILocation(line: 2716, column: 9, scope: !4996)
!5143 = !DILocation(line: 2717, column: 9, scope: !4996)
!5144 = !DILocation(line: 2718, column: 13, scope: !5005)
!5145 = !DILocation(line: 2718, column: 13, scope: !5005, atomGroup: 27, atomRank: 2)
!5146 = !DILocation(line: 2718, column: 13, scope: !5005, atomGroup: 27, atomRank: 1)
!5147 = !DILocation(line: 2719, column: 40, scope: !5003)
!5148 = !DILocation(line: 2719, column: 224, scope: !5003)
!5149 = !DILocation(line: 2719, column: 230, scope: !5003, atomGroup: 28, atomRank: 2)
!5150 = !DILocation(line: 0, scope: !5003)
!5151 = !DILocation(line: 2719, column: 269, scope: !5003)
!5152 = !DILocation(line: 2720, column: 9, scope: !5004)
!5153 = !DILocation(line: 2721, column: 13, scope: !5154)
!5154 = distinct !DILexicalBlock(scope: !4996, file: !383, line: 2721, column: 13)
!5155 = !DILocation(line: 2721, column: 13, scope: !5154, atomGroup: 30, atomRank: 2)
!5156 = !DILocation(line: 2721, column: 13, scope: !5154, atomGroup: 30, atomRank: 1)
!5157 = !DILocation(line: 2722, column: 13, scope: !5158)
!5158 = distinct !DILexicalBlock(scope: !5154, file: !383, line: 2721, column: 208)
!5159 = !DILocation(line: 2723, column: 13, scope: !5158)
!5160 = !DILocation(line: 2724, column: 13, scope: !5158)
!5161 = !DILocation(line: 2725, column: 17, scope: !5162)
!5162 = distinct !DILexicalBlock(scope: !5158, file: !383, line: 2725, column: 17)
!5163 = !DILocation(line: 2725, column: 17, scope: !5162, atomGroup: 31, atomRank: 2)
!5164 = !DILocation(line: 2725, column: 17, scope: !5162, atomGroup: 31, atomRank: 1)
!5165 = !DILocation(line: 2726, column: 17, scope: !5166)
!5166 = distinct !DILexicalBlock(scope: !5162, file: !383, line: 2725, column: 193)
!5167 = !DILocation(line: 2727, column: 17, scope: !5166)
!5168 = !DILocation(line: 2728, column: 17, scope: !5166)
!5169 = !DILocation(line: 2729, column: 13, scope: !5166)
!5170 = !DILocation(line: 2733, column: 42, scope: !5008, atomGroup: 33, atomRank: 2)
!5171 = !DILocation(line: 0, scope: !5008)
!5172 = !DILocation(line: 2735, column: 17, scope: !5008, atomGroup: 34, atomRank: 2)
!5173 = !DILocation(line: 2735, column: 9, scope: !5008, atomGroup: 34, atomRank: 1)
!5174 = !DILocation(line: 0, scope: !5011)
!5175 = !DILocation(line: 2754, column: 21, scope: !5176)
!5176 = distinct !DILexicalBlock(scope: !5011, file: !383, line: 2754, column: 21)
!5177 = !DILocation(line: 2754, column: 21, scope: !5176, atomGroup: 37, atomRank: 2)
!5178 = !DILocation(line: 2754, column: 21, scope: !5176, atomGroup: 37, atomRank: 1)
!5179 = !DILocation(line: 2755, column: 27, scope: !5180)
!5180 = distinct !DILexicalBlock(scope: !5176, file: !383, line: 2754, column: 189)
!5181 = !DILocation(line: 2755, column: 33, scope: !5180, atomGroup: 38, atomRank: 1)
!5182 = !DILocation(line: 2758, column: 22, scope: !5183)
!5183 = distinct !DILexicalBlock(scope: !5011, file: !383, line: 2758, column: 21)
!5184 = !DILocation(line: 2761, column: 21, scope: !5185, atomGroup: 221, atomRank: 1)
!5185 = distinct !DILexicalBlock(scope: !5011, file: !383, line: 2761, column: 21)
!5186 = !DILocation(line: 2758, column: 22, scope: !5183, atomGroup: 40, atomRank: 2)
!5187 = !DILocation(line: 2761, column: 21, scope: !5185, atomGroup: 42, atomRank: 1)
!5188 = !DILocation(line: 2762, column: 214, scope: !5189)
!5189 = distinct !DILexicalBlock(scope: !5185, file: !383, line: 2761, column: 27)
!5190 = !DILocation(line: 2762, column: 228, scope: !5189)
!5191 = !DILocation(line: 2762, column: 21, scope: !5189)
!5192 = !DILocation(line: 2763, column: 17, scope: !5189)
!5193 = !DILocation(line: 2767, column: 13, scope: !5194)
!5194 = distinct !DILexicalBlock(scope: !5008, file: !383, line: 2767, column: 13)
!5195 = !DILocation(line: 2767, column: 26, scope: !5194, atomGroup: 44, atomRank: 2)
!5196 = !DILocation(line: 2767, column: 26, scope: !5194, atomGroup: 44, atomRank: 1)
!5197 = !DILocation(line: 0, scope: !1389, inlinedAt: !5198)
!5198 = distinct !DILocation(line: 2768, column: 13, scope: !5199)
!5199 = distinct !DILexicalBlock(scope: !5194, file: !383, line: 2767, column: 32)
!5200 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !5198)
!5201 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5198)
!5202 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5198, atomGroup: 1, atomRank: 2)
!5203 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5198, atomGroup: 1, atomRank: 1)
!5204 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !5198)
!5205 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !5198)
!5206 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !5198)
!5207 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !5198)
!5208 = !DILocation(line: 0, scope: !1395, inlinedAt: !5198)
!5209 = !DILocation(line: 2769, column: 9, scope: !5199)
!5210 = !DILocation(line: 2772, column: 9, scope: !5211)
!5211 = distinct !DILexicalBlock(scope: !5212, file: !383, line: 2771, column: 21)
!5212 = distinct !DILexicalBlock(scope: !4985, file: !383, line: 2771, column: 9)
!5213 = !DILocation(line: 2773, column: 5, scope: !5211)
!5214 = !DILocation(line: 2774, column: 1, scope: !4985, atomGroup: 46, atomRank: 1)
!5215 = distinct !DISubprogram(name: "BtlAct_SuperRushFollowHandler", scope: !383, file: !383, line: 2788, type: !168, scopeLine: 2788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5216, keyInstructions: true)
!5216 = !{!5217, !5218, !5219, !5220, !5223, !5224, !5227, !5231, !5232, !5235}
!5217 = !DILocalVariable(name: "chr", arg: 1, scope: !5215, file: !383, line: 2788, type: !11)
!5218 = !DILocalVariable(name: "phase", arg: 2, scope: !5215, file: !383, line: 2788, type: !5)
!5219 = !DILocalVariable(name: "slot", scope: !5215, file: !383, line: 2789, type: !5)
!5220 = !DILocalVariable(name: "lean", scope: !5221, file: !383, line: 2805, type: !99)
!5221 = distinct !DILexicalBlock(scope: !5222, file: !383, line: 2804, column: 21)
!5222 = distinct !DILexicalBlock(scope: !5215, file: !383, line: 2804, column: 9)
!5223 = !DILocalVariable(name: "moving", scope: !5221, file: !383, line: 2806, type: !5)
!5224 = !DILocalVariable(name: "speed", scope: !5225, file: !383, line: 2849, type: !99)
!5225 = distinct !DILexicalBlock(scope: !5226, file: !383, line: 2848, column: 21)
!5226 = distinct !DILexicalBlock(scope: !5221, file: !383, line: 2848, column: 13)
!5227 = !DILocalVariable(name: "__r2l138", scope: !5228, file: !383, line: 2867, type: !99)
!5228 = distinct !DILexicalBlock(scope: !5229, file: !383, line: 2867, column: 14)
!5229 = distinct !DILexicalBlock(scope: !5230, file: !383, line: 2866, column: 178)
!5230 = distinct !DILexicalBlock(scope: !5221, file: !383, line: 2866, column: 13)
!5231 = !DILocalVariable(name: "__r2l139", scope: !5228, file: !383, line: 2867, type: !11)
!5232 = !DILocalVariable(name: "pose", scope: !5233, file: !383, line: 2871, type: !179)
!5233 = distinct !DILexicalBlock(scope: !5234, file: !383, line: 2870, column: 21)
!5234 = distinct !DILexicalBlock(scope: !5215, file: !383, line: 2870, column: 9)
!5235 = !DILocalVariable(name: "stop", scope: !5236, file: !383, line: 2890, type: !5)
!5236 = distinct !DILexicalBlock(scope: !5237, file: !383, line: 2889, column: 25)
!5237 = distinct !DILexicalBlock(scope: !5233, file: !383, line: 2873, column: 155)
!5238 = !DILocation(line: 0, scope: !5215)
!5239 = !DILocation(line: 2789, column: 16, scope: !5215, atomGroup: 1, atomRank: 2)
!5240 = !DILocation(line: 2791, column: 15, scope: !5241, atomGroup: 2, atomRank: 1)
!5241 = distinct !DILexicalBlock(scope: !5215, file: !383, line: 2791, column: 9)
!5242 = !DILocation(line: 2792, column: 196, scope: !5243)
!5243 = distinct !DILexicalBlock(scope: !5241, file: !383, line: 2791, column: 21)
!5244 = !DILocation(line: 2792, column: 203, scope: !5243)
!5245 = !DILocation(line: 2792, column: 9, scope: !5243)
!5246 = !DILocation(line: 2793, column: 9, scope: !5243)
!5247 = !DILocation(line: 0, scope: !983, inlinedAt: !5248)
!5248 = distinct !DILocation(line: 2794, column: 9, scope: !5243)
!5249 = !DILocation(line: 424, column: 20, scope: !990, inlinedAt: !5248, atomGroup: 1, atomRank: 1)
!5250 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !5248)
!5251 = !DILocation(line: 428, column: 1, scope: !983, inlinedAt: !5248)
!5252 = !DILocation(line: 2795, column: 9, scope: !5243)
!5253 = !DILocation(line: 2796, column: 9, scope: !5243)
!5254 = !DILocation(line: 2797, column: 9, scope: !5243)
!5255 = !DILocation(line: 0, scope: !424, inlinedAt: !5256)
!5256 = distinct !DILocation(line: 2798, column: 9, scope: !5243)
!5257 = !DILocation(line: 161, column: 5, scope: !424, inlinedAt: !5256, atomGroup: 2, atomRank: 1)
!5258 = !DILocation(line: 172, column: 5, scope: !424, inlinedAt: !5256)
!5259 = !DILocation(line: 2799, column: 9, scope: !5243)
!5260 = !DILocation(line: 2800, column: 13, scope: !5261)
!5261 = distinct !DILexicalBlock(scope: !5243, file: !383, line: 2800, column: 13)
!5262 = !DILocation(line: 2800, column: 152, scope: !5261, atomGroup: 3, atomRank: 2)
!5263 = !DILocation(line: 2800, column: 152, scope: !5261, atomGroup: 3, atomRank: 1)
!5264 = !DILocation(line: 2801, column: 13, scope: !5265)
!5265 = distinct !DILexicalBlock(scope: !5261, file: !383, line: 2800, column: 161)
!5266 = !DILocation(line: 2802, column: 9, scope: !5265)
!5267 = !DILocation(line: 0, scope: !5221)
!5268 = !DILocation(line: 2808, column: 17, scope: !5221, atomGroup: 7, atomRank: 2)
!5269 = !DILocation(line: 2808, column: 9, scope: !5221, atomGroup: 7, atomRank: 1)
!5270 = !DILocation(line: 2812, column: 17, scope: !5271)
!5271 = distinct !DILexicalBlock(scope: !5221, file: !383, line: 2808, column: 155)
!5272 = !DILocation(line: 2813, column: 238, scope: !5271)
!5273 = !DILocation(line: 2813, column: 252, scope: !5271)
!5274 = !DILocation(line: 2813, column: 17, scope: !5271)
!5275 = !DILocation(line: 2815, column: 17, scope: !5271, atomGroup: 9, atomRank: 1)
!5276 = !DILocation(line: 2819, column: 17, scope: !5271)
!5277 = !DILocation(line: 2820, column: 242, scope: !5278)
!5278 = distinct !DILexicalBlock(scope: !5271, file: !383, line: 2820, column: 21)
!5279 = !DILocation(line: 2820, column: 256, scope: !5278)
!5280 = !DILocation(line: 2820, column: 21, scope: !5278)
!5281 = !DILocation(line: 2820, column: 21, scope: !5278, atomGroup: 10, atomRank: 2)
!5282 = !DILocation(line: 2820, column: 21, scope: !5278, atomGroup: 10, atomRank: 1)
!5283 = !DILocation(line: 2821, column: 21, scope: !5284)
!5284 = distinct !DILexicalBlock(scope: !5278, file: !383, line: 2820, column: 276)
!5285 = !DILocation(line: 2822, column: 21, scope: !5284)
!5286 = !DILocation(line: 2823, column: 17, scope: !5284)
!5287 = !DILocation(line: 2824, column: 24, scope: !5271, atomGroup: 11, atomRank: 2)
!5288 = !DILocation(line: 2825, column: 17, scope: !5271, atomGroup: 12, atomRank: 1)
!5289 = !DILocation(line: 2829, column: 17, scope: !5271)
!5290 = !DILocation(line: 2830, column: 21, scope: !5291)
!5291 = distinct !DILexicalBlock(scope: !5271, file: !383, line: 2830, column: 21)
!5292 = !DILocation(line: 2830, column: 21, scope: !5291, atomGroup: 13, atomRank: 2)
!5293 = !DILocation(line: 2830, column: 21, scope: !5291, atomGroup: 13, atomRank: 1)
!5294 = !DILocation(line: 2831, column: 21, scope: !5295)
!5295 = distinct !DILexicalBlock(scope: !5291, file: !383, line: 2830, column: 159)
!5296 = !DILocation(line: 2832, column: 21, scope: !5295)
!5297 = !DILocation(line: 2833, column: 21, scope: !5295)
!5298 = !DILocation(line: 2834, column: 17, scope: !5295)
!5299 = !DILocation(line: 2842, column: 21, scope: !5300)
!5300 = distinct !DILexicalBlock(scope: !5271, file: !383, line: 2842, column: 21)
!5301 = !DILocation(line: 2842, column: 21, scope: !5300, atomGroup: 17, atomRank: 2)
!5302 = !DILocation(line: 2842, column: 21, scope: !5300, atomGroup: 17, atomRank: 1)
!5303 = !DILocation(line: 2843, column: 21, scope: !5304)
!5304 = distinct !DILexicalBlock(scope: !5300, file: !383, line: 2842, column: 188)
!5305 = !DILocation(line: 2843, column: 34, scope: !5304, atomGroup: 18, atomRank: 1)
!5306 = !DILocation(line: 2844, column: 17, scope: !5304)
!5307 = !DILocation(line: 2845, column: 40, scope: !5271)
!5308 = !DILocation(line: 2845, column: 38, scope: !5271, atomGroup: 19, atomRank: 2)
!5309 = !DILocation(line: 2846, column: 17, scope: !5271, atomGroup: 20, atomRank: 1)
!5310 = !DILocation(line: 2837, column: 17, scope: !5271)
!5311 = !DILocation(line: 2849, column: 25, scope: !5225, atomGroup: 22, atomRank: 2)
!5312 = !DILocation(line: 0, scope: !5225)
!5313 = !DILocation(line: 2851, column: 13, scope: !5225)
!5314 = !DILocation(line: 2852, column: 13, scope: !5225)
!5315 = !DILocation(line: 2853, column: 13, scope: !5225)
!5316 = !DILocation(line: 2854, column: 13, scope: !5225)
!5317 = !DILocation(line: 2855, column: 13, scope: !5225)
!5318 = !DILocation(line: 2856, column: 13, scope: !5225)
!5319 = !DILocation(line: 2857, column: 13, scope: !5225)
!5320 = !DILocation(line: 2858, column: 9, scope: !5225)
!5321 = !DILocation(line: 2859, column: 13, scope: !5322)
!5322 = distinct !DILexicalBlock(scope: !5226, file: !383, line: 2858, column: 16)
!5323 = !DILocation(line: 2861, column: 9, scope: !5221)
!5324 = !DILocation(line: 2862, column: 9, scope: !5221)
!5325 = !DILocation(line: 2863, column: 9, scope: !5221)
!5326 = !DILocation(line: 2864, column: 9, scope: !5221)
!5327 = !DILocation(line: 2865, column: 9, scope: !5221)
!5328 = !DILocation(line: 2866, column: 13, scope: !5230)
!5329 = !DILocation(line: 2866, column: 13, scope: !5230, atomGroup: 23, atomRank: 2)
!5330 = !DILocation(line: 2866, column: 13, scope: !5230, atomGroup: 23, atomRank: 1)
!5331 = !DILocation(line: 2867, column: 40, scope: !5228)
!5332 = !DILocation(line: 2867, column: 224, scope: !5228)
!5333 = !DILocation(line: 2867, column: 230, scope: !5228, atomGroup: 24, atomRank: 2)
!5334 = !DILocation(line: 0, scope: !5228)
!5335 = !DILocation(line: 2867, column: 269, scope: !5228)
!5336 = !DILocation(line: 2868, column: 9, scope: !5229)
!5337 = !DILocation(line: 2871, column: 42, scope: !5233, atomGroup: 27, atomRank: 2)
!5338 = !DILocation(line: 0, scope: !5233)
!5339 = !DILocation(line: 2873, column: 17, scope: !5233, atomGroup: 28, atomRank: 2)
!5340 = !DILocation(line: 2873, column: 9, scope: !5233, atomGroup: 28, atomRank: 1)
!5341 = !DILocation(line: 0, scope: !5236)
!5342 = !DILocation(line: 2892, column: 21, scope: !5343)
!5343 = distinct !DILexicalBlock(scope: !5236, file: !383, line: 2892, column: 21)
!5344 = !DILocation(line: 2892, column: 21, scope: !5343, atomGroup: 31, atomRank: 2)
!5345 = !DILocation(line: 2892, column: 21, scope: !5343, atomGroup: 31, atomRank: 1)
!5346 = !DILocation(line: 2893, column: 27, scope: !5347)
!5347 = distinct !DILexicalBlock(scope: !5343, file: !383, line: 2892, column: 189)
!5348 = !DILocation(line: 2893, column: 33, scope: !5347, atomGroup: 32, atomRank: 1)
!5349 = !DILocation(line: 2896, column: 22, scope: !5350)
!5350 = distinct !DILexicalBlock(scope: !5236, file: !383, line: 2896, column: 21)
!5351 = !DILocation(line: 2899, column: 21, scope: !5352, atomGroup: 223, atomRank: 1)
!5352 = distinct !DILexicalBlock(scope: !5236, file: !383, line: 2899, column: 21)
!5353 = !DILocation(line: 2896, column: 22, scope: !5350, atomGroup: 34, atomRank: 2)
!5354 = !DILocation(line: 2899, column: 21, scope: !5352, atomGroup: 36, atomRank: 1)
!5355 = !DILocation(line: 2900, column: 214, scope: !5356)
!5356 = distinct !DILexicalBlock(scope: !5352, file: !383, line: 2899, column: 27)
!5357 = !DILocation(line: 2900, column: 228, scope: !5356)
!5358 = !DILocation(line: 2900, column: 21, scope: !5356)
!5359 = !DILocation(line: 2901, column: 17, scope: !5356)
!5360 = !DILocation(line: 2905, column: 13, scope: !5361)
!5361 = distinct !DILexicalBlock(scope: !5233, file: !383, line: 2905, column: 13)
!5362 = !DILocation(line: 2905, column: 26, scope: !5361, atomGroup: 38, atomRank: 2)
!5363 = !DILocation(line: 2905, column: 26, scope: !5361, atomGroup: 38, atomRank: 1)
!5364 = !DILocation(line: 0, scope: !1389, inlinedAt: !5365)
!5365 = distinct !DILocation(line: 2906, column: 13, scope: !5366)
!5366 = distinct !DILexicalBlock(scope: !5361, file: !383, line: 2905, column: 32)
!5367 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !5365)
!5368 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5365)
!5369 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5365, atomGroup: 1, atomRank: 2)
!5370 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5365, atomGroup: 1, atomRank: 1)
!5371 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !5365)
!5372 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !5365)
!5373 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !5365)
!5374 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !5365)
!5375 = !DILocation(line: 0, scope: !1395, inlinedAt: !5365)
!5376 = !DILocation(line: 2907, column: 9, scope: !5366)
!5377 = !DILocation(line: 2910, column: 9, scope: !5378)
!5378 = distinct !DILexicalBlock(scope: !5379, file: !383, line: 2909, column: 21)
!5379 = distinct !DILexicalBlock(scope: !5215, file: !383, line: 2909, column: 9)
!5380 = !DILocation(line: 2911, column: 5, scope: !5378)
!5381 = !DILocation(line: 2912, column: 1, scope: !5215, atomGroup: 40, atomRank: 1)
!5382 = distinct !DISubprogram(name: "BtlAct_SuperRushFinishHandler", scope: !383, file: !383, line: 2921, type: !168, scopeLine: 2921, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5383, keyInstructions: true)
!5383 = !{!5384, !5385, !5386, !5387, !5390, !5391}
!5384 = !DILocalVariable(name: "chr", arg: 1, scope: !5382, file: !383, line: 2921, type: !11)
!5385 = !DILocalVariable(name: "phase", arg: 2, scope: !5382, file: !383, line: 2921, type: !5)
!5386 = !DILocalVariable(name: "slot", scope: !5382, file: !383, line: 2922, type: !5)
!5387 = !DILocalVariable(name: "cutOn", scope: !5388, file: !383, line: 2931, type: !5)
!5388 = distinct !DILexicalBlock(scope: !5389, file: !383, line: 2930, column: 21)
!5389 = distinct !DILexicalBlock(scope: !5382, file: !383, line: 2930, column: 9)
!5390 = !DILocalVariable(name: "cutOff", scope: !5388, file: !383, line: 2932, type: !5)
!5391 = !DILocalVariable(name: "pose", scope: !5392, file: !383, line: 2973, type: !179)
!5392 = distinct !DILexicalBlock(scope: !5393, file: !383, line: 2972, column: 52)
!5393 = distinct !DILexicalBlock(scope: !5394, file: !383, line: 2972, column: 13)
!5394 = distinct !DILexicalBlock(scope: !5395, file: !383, line: 2969, column: 21)
!5395 = distinct !DILexicalBlock(scope: !5382, file: !383, line: 2969, column: 9)
!5396 = !DILocation(line: 0, scope: !5382)
!5397 = !DILocation(line: 2922, column: 16, scope: !5382, atomGroup: 1, atomRank: 2)
!5398 = !DILocation(line: 2924, column: 15, scope: !5399, atomGroup: 2, atomRank: 1)
!5399 = distinct !DILexicalBlock(scope: !5382, file: !383, line: 2924, column: 9)
!5400 = !DILocation(line: 2925, column: 196, scope: !5401)
!5401 = distinct !DILexicalBlock(scope: !5399, file: !383, line: 2924, column: 21)
!5402 = !DILocation(line: 2925, column: 210, scope: !5401)
!5403 = !DILocation(line: 2925, column: 9, scope: !5401)
!5404 = !DILocation(line: 2926, column: 9, scope: !5401)
!5405 = !DILocation(line: 2926, column: 193, scope: !5401)
!5406 = !DILocation(line: 2926, column: 199, scope: !5401, atomGroup: 3, atomRank: 1)
!5407 = !DILocation(line: 2927, column: 9, scope: !5401)
!5408 = !DILocation(line: 2927, column: 193, scope: !5401)
!5409 = !DILocation(line: 2927, column: 203, scope: !5401, atomGroup: 4, atomRank: 1)
!5410 = !DILocation(line: 2928, column: 9, scope: !5401)
!5411 = !DILocation(line: 2930, column: 15, scope: !5389, atomGroup: 5, atomRank: 1)
!5412 = !DILocation(line: 2934, column: 13, scope: !5413)
!5413 = distinct !DILexicalBlock(scope: !5388, file: !383, line: 2934, column: 13)
!5414 = !DILocation(line: 2934, column: 13, scope: !5413, atomGroup: 6, atomRank: 2)
!5415 = !DILocation(line: 2934, column: 13, scope: !5413, atomGroup: 6, atomRank: 1)
!5416 = !DILocation(line: 2935, column: 13, scope: !5417)
!5417 = distinct !DILexicalBlock(scope: !5413, file: !383, line: 2934, column: 180)
!5418 = !DILocation(line: 2935, column: 26, scope: !5417, atomGroup: 7, atomRank: 1)
!5419 = !DILocation(line: 2936, column: 9, scope: !5417)
!5420 = !DILocation(line: 2937, column: 9, scope: !5388)
!5421 = !DILocation(line: 2938, column: 9, scope: !5388)
!5422 = !DILocation(line: 0, scope: !497, inlinedAt: !5423)
!5423 = distinct !DILocation(line: 2939, column: 9, scope: !5388)
!5424 = !DILocation(line: 232, column: 5, scope: !497, inlinedAt: !5423)
!5425 = !DILocation(line: 233, column: 5, scope: !497, inlinedAt: !5423)
!5426 = !DILocation(line: 234, column: 5, scope: !497, inlinedAt: !5423)
!5427 = !DILocation(line: 235, column: 5, scope: !497, inlinedAt: !5423)
!5428 = !DILocation(line: 236, column: 5, scope: !497, inlinedAt: !5423)
!5429 = !DILocation(line: 237, column: 5, scope: !497, inlinedAt: !5423)
!5430 = !DILocation(line: 238, column: 5, scope: !497, inlinedAt: !5423)
!5431 = !DILocation(line: 2940, column: 9, scope: !5388)
!5432 = !DILocation(line: 2941, column: 9, scope: !5388)
!5433 = !DILocation(line: 2942, column: 9, scope: !5388)
!5434 = !DILocation(line: 2943, column: 9, scope: !5388)
!5435 = !DILocation(line: 2944, column: 9, scope: !5388)
!5436 = !DILocation(line: 2945, column: 9, scope: !5388)
!5437 = !DILocation(line: 2946, column: 9, scope: !5388)
!5438 = !DILocation(line: 2947, column: 22, scope: !5439)
!5439 = distinct !DILexicalBlock(scope: !5388, file: !383, line: 2947, column: 13)
!5440 = !DILocation(line: 2947, column: 28, scope: !5439, atomGroup: 8, atomRank: 2)
!5441 = !DILocation(line: 2947, column: 28, scope: !5439, atomGroup: 8, atomRank: 1)
!5442 = !DILocation(line: 2948, column: 13, scope: !5443)
!5443 = distinct !DILexicalBlock(scope: !5439, file: !383, line: 2947, column: 34)
!5444 = !DILocation(line: 2949, column: 13, scope: !5443)
!5445 = !DILocation(line: 2950, column: 9, scope: !5443)
!5446 = !DILocation(line: 2951, column: 17, scope: !5388, atomGroup: 9, atomRank: 2)
!5447 = !DILocation(line: 0, scope: !5388)
!5448 = !DILocation(line: 2952, column: 18, scope: !5388, atomGroup: 10, atomRank: 2)
!5449 = !DILocation(line: 2953, column: 19, scope: !5450, atomGroup: 11, atomRank: 2)
!5450 = distinct !DILexicalBlock(scope: !5388, file: !383, line: 2953, column: 13)
!5451 = !DILocation(line: 2953, column: 24, scope: !5450, atomGroup: 11, atomRank: 1)
!5452 = !DILocation(line: 2954, column: 22, scope: !5453)
!5453 = distinct !DILexicalBlock(scope: !5454, file: !383, line: 2954, column: 17)
!5454 = distinct !DILexicalBlock(scope: !5450, file: !383, line: 2953, column: 40)
!5455 = !DILocation(line: 2954, column: 34, scope: !5453, atomGroup: 13, atomRank: 2)
!5456 = !DILocation(line: 2954, column: 34, scope: !5453, atomGroup: 13, atomRank: 1)
!5457 = !DILocation(line: 2955, column: 17, scope: !5458)
!5458 = distinct !DILexicalBlock(scope: !5453, file: !383, line: 2954, column: 44)
!5459 = !DILocation(line: 2957, column: 22, scope: !5460)
!5460 = distinct !DILexicalBlock(scope: !5454, file: !383, line: 2957, column: 17)
!5461 = !DILocation(line: 2956, column: 13, scope: !5458)
!5462 = !DILocation(line: 2957, column: 34, scope: !5460, atomGroup: 14, atomRank: 2)
!5463 = !DILocation(line: 2957, column: 34, scope: !5460, atomGroup: 14, atomRank: 1)
!5464 = !DILocation(line: 2958, column: 17, scope: !5465)
!5465 = distinct !DILexicalBlock(scope: !5460, file: !383, line: 2957, column: 45)
!5466 = !DILocation(line: 2959, column: 13, scope: !5465)
!5467 = !DILocation(line: 2963, column: 13, scope: !5468)
!5468 = distinct !DILexicalBlock(scope: !5469, file: !383, line: 2963, column: 13)
!5469 = distinct !DILexicalBlock(scope: !5470, file: !383, line: 2962, column: 21)
!5470 = distinct !DILexicalBlock(scope: !5382, file: !383, line: 2962, column: 9)
!5471 = !DILocation(line: 2963, column: 26, scope: !5468, atomGroup: 16, atomRank: 2)
!5472 = !DILocation(line: 2963, column: 26, scope: !5468, atomGroup: 16, atomRank: 1)
!5473 = !DILocation(line: 2964, column: 13, scope: !5474)
!5474 = distinct !DILexicalBlock(scope: !5468, file: !383, line: 2963, column: 32)
!5475 = !DILocation(line: 2965, column: 13, scope: !5474)
!5476 = !DILocation(line: 0, scope: !1389, inlinedAt: !5477)
!5477 = distinct !DILocation(line: 2966, column: 13, scope: !5474)
!5478 = !DILocation(line: 588, column: 9, scope: !1395, inlinedAt: !5477)
!5479 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5477)
!5480 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5477, atomGroup: 1, atomRank: 2)
!5481 = !DILocation(line: 588, column: 37, scope: !1395, inlinedAt: !5477, atomGroup: 1, atomRank: 1)
!5482 = !DILocation(line: 589, column: 9, scope: !1400, inlinedAt: !5477)
!5483 = !DILocation(line: 590, column: 9, scope: !1400, inlinedAt: !5477)
!5484 = !DILocation(line: 591, column: 9, scope: !1400, inlinedAt: !5477)
!5485 = !DILocation(line: 593, column: 5, scope: !1400, inlinedAt: !5477)
!5486 = !DILocation(line: 0, scope: !1395, inlinedAt: !5477)
!5487 = !DILocation(line: 2967, column: 9, scope: !5474)
!5488 = !DILocation(line: 2970, column: 9, scope: !5394)
!5489 = !DILocation(line: 2971, column: 9, scope: !5394)
!5490 = !DILocation(line: 2972, column: 13, scope: !5393)
!5491 = !DILocation(line: 2972, column: 35, scope: !5393, atomGroup: 18, atomRank: 2)
!5492 = !DILocation(line: 2972, column: 35, scope: !5393, atomGroup: 18, atomRank: 1)
!5493 = !DILocation(line: 2975, column: 13, scope: !5392)
!5494 = !DILocation(line: 2976, column: 20, scope: !5392, atomGroup: 19, atomRank: 2)
!5495 = !DILocation(line: 0, scope: !5392)
!5496 = !DILocation(line: 2977, column: 54, scope: !5392)
!5497 = !DILocation(line: 2977, column: 27, scope: !5392, atomGroup: 20, atomRank: 2)
!5498 = !DILocation(line: 2977, column: 23, scope: !5392)
!5499 = !DILocation(line: 2977, column: 25, scope: !5392, atomGroup: 20, atomRank: 1)
!5500 = !DILocation(line: 2978, column: 13, scope: !5392)
!5501 = !DILocation(line: 2979, column: 9, scope: !5392)
!5502 = !DILocation(line: 2980, column: 13, scope: !5503)
!5503 = distinct !DILexicalBlock(scope: !5393, file: !383, line: 2979, column: 16)
!5504 = !DILocation(line: 2983, column: 1, scope: !5382, atomGroup: 21, atomRank: 1)
!5505 = !DISubprogram(name: "BtlSuper_GetFrames22C", scope: !383, file: !383, line: 1788, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5506 = !DISubprogram(name: "BtlSuper_GetFrames238", scope: !383, file: !383, line: 1789, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5507 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !383, file: !383, line: 1790, type: !5508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5508 = !DISubroutineType(types: !5509)
!5509 = !{!99, !5}
!5510 = distinct !DISubprogram(name: "BtlAct_SuperRushCaughtHandler", scope: !383, file: !383, line: 2993, type: !168, scopeLine: 2993, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5511, keyInstructions: true)
!5511 = !{!5512, !5513, !5514, !5515, !5520, !5523, !5524, !5525, !5529, !5531, !5532}
!5512 = !DILocalVariable(name: "chr", arg: 1, scope: !5510, file: !383, line: 2993, type: !11)
!5513 = !DILocalVariable(name: "phase", arg: 2, scope: !5510, file: !383, line: 2993, type: !5)
!5514 = !DILocalVariable(name: "slot", scope: !5510, file: !383, line: 2994, type: !5)
!5515 = !DILocalVariable(name: "next", scope: !5516, file: !383, line: 3044, type: !5)
!5516 = distinct !DILexicalBlock(scope: !5517, file: !383, line: 3043, column: 32)
!5517 = distinct !DILexicalBlock(scope: !5518, file: !383, line: 3043, column: 13)
!5518 = distinct !DILexicalBlock(scope: !5519, file: !383, line: 3037, column: 21)
!5519 = distinct !DILexicalBlock(scope: !5510, file: !383, line: 3037, column: 9)
!5520 = !DILocalVariable(name: "yaw", scope: !5521, file: !383, line: 3050, type: !99)
!5521 = distinct !DILexicalBlock(scope: !5522, file: !383, line: 3049, column: 38)
!5522 = distinct !DILexicalBlock(scope: !5516, file: !383, line: 3049, column: 17)
!5523 = !DILocalVariable(name: "addYaw", scope: !5521, file: !383, line: 3051, type: !99)
!5524 = !DILocalVariable(name: "pitch", scope: !5521, file: !383, line: 3052, type: !99)
!5525 = !DILocalVariable(name: "yaw", scope: !5526, file: !383, line: 3067, type: !99)
!5526 = distinct !DILexicalBlock(scope: !5527, file: !383, line: 3066, column: 43)
!5527 = distinct !DILexicalBlock(scope: !5528, file: !383, line: 3066, column: 21)
!5528 = distinct !DILexicalBlock(scope: !5522, file: !383, line: 3065, column: 20)
!5529 = !DILocalVariable(name: "__r2l140", scope: !5530, file: !383, line: 3069, type: !99)
!5530 = distinct !DILexicalBlock(scope: !5526, file: !383, line: 3069, column: 22)
!5531 = !DILocalVariable(name: "__r2l141", scope: !5530, file: !383, line: 3069, type: !99)
!5532 = !DILocalVariable(name: "__r2l142", scope: !5530, file: !383, line: 3069, type: !11)
!5533 = !DILocation(line: 0, scope: !5510)
!5534 = !DILocation(line: 2994, column: 16, scope: !5510, atomGroup: 1, atomRank: 2)
!5535 = !DILocation(line: 2996, column: 15, scope: !5536, atomGroup: 2, atomRank: 1)
!5536 = distinct !DILexicalBlock(scope: !5510, file: !383, line: 2996, column: 9)
!5537 = !DILocation(line: 2997, column: 196, scope: !5538)
!5538 = distinct !DILexicalBlock(scope: !5536, file: !383, line: 2996, column: 21)
!5539 = !DILocation(line: 2997, column: 210, scope: !5538)
!5540 = !DILocation(line: 2997, column: 9, scope: !5538)
!5541 = !DILocation(line: 2998, column: 9, scope: !5538)
!5542 = !DILocation(line: 2998, column: 193, scope: !5538)
!5543 = !DILocation(line: 2998, column: 199, scope: !5538, atomGroup: 3, atomRank: 1)
!5544 = !DILocation(line: 2999, column: 9, scope: !5538)
!5545 = !DILocation(line: 2999, column: 193, scope: !5538)
!5546 = !DILocation(line: 2999, column: 203, scope: !5538, atomGroup: 4, atomRank: 1)
!5547 = !DILocation(line: 3000, column: 22, scope: !5548)
!5548 = distinct !DILexicalBlock(scope: !5538, file: !383, line: 3000, column: 13)
!5549 = !DILocation(line: 3000, column: 28, scope: !5548, atomGroup: 5, atomRank: 2)
!5550 = !DILocation(line: 3000, column: 28, scope: !5548, atomGroup: 5, atomRank: 1)
!5551 = !DILocation(line: 3001, column: 13, scope: !5552)
!5552 = distinct !DILexicalBlock(scope: !5548, file: !383, line: 3000, column: 34)
!5553 = !DILocation(line: 3002, column: 9, scope: !5552)
!5554 = !DILocation(line: 3003, column: 22, scope: !5555)
!5555 = distinct !DILexicalBlock(scope: !5538, file: !383, line: 3003, column: 13)
!5556 = !DILocation(line: 3003, column: 28, scope: !5555, atomGroup: 6, atomRank: 2)
!5557 = !DILocation(line: 3003, column: 28, scope: !5555, atomGroup: 6, atomRank: 1)
!5558 = !DILocation(line: 3004, column: 13, scope: !5559)
!5559 = distinct !DILexicalBlock(scope: !5555, file: !383, line: 3003, column: 34)
!5560 = !DILocation(line: 3005, column: 13, scope: !5559)
!5561 = !DILocation(line: 3006, column: 9, scope: !5559)
!5562 = !DILocation(line: 3009, column: 22, scope: !5563)
!5563 = distinct !DILexicalBlock(scope: !5564, file: !383, line: 3009, column: 13)
!5564 = distinct !DILexicalBlock(scope: !5565, file: !383, line: 3008, column: 21)
!5565 = distinct !DILexicalBlock(scope: !5510, file: !383, line: 3008, column: 9)
!5566 = !DILocation(line: 3009, column: 28, scope: !5563, atomGroup: 8, atomRank: 2)
!5567 = !DILocation(line: 3009, column: 28, scope: !5563, atomGroup: 8, atomRank: 1)
!5568 = !DILocation(line: 3010, column: 13, scope: !5569)
!5569 = distinct !DILexicalBlock(scope: !5563, file: !383, line: 3009, column: 34)
!5570 = !DILocation(line: 3011, column: 9, scope: !5569)
!5571 = !DILocation(line: 3011, column: 20, scope: !5572)
!5572 = distinct !DILexicalBlock(scope: !5563, file: !383, line: 3011, column: 20)
!5573 = !DILocation(line: 3011, column: 20, scope: !5572, atomGroup: 9, atomRank: 2)
!5574 = !DILocation(line: 3011, column: 20, scope: !5572, atomGroup: 9, atomRank: 1)
!5575 = !DILocation(line: 3012, column: 13, scope: !5576)
!5576 = distinct !DILexicalBlock(scope: !5572, file: !383, line: 3011, column: 187)
!5577 = !DILocation(line: 3012, column: 26, scope: !5576, atomGroup: 10, atomRank: 1)
!5578 = !DILocation(line: 3013, column: 9, scope: !5576)
!5579 = !DILocation(line: 3014, column: 9, scope: !5564)
!5580 = !DILocation(line: 3015, column: 9, scope: !5564)
!5581 = !DILocation(line: 0, scope: !497, inlinedAt: !5582)
!5582 = distinct !DILocation(line: 3016, column: 9, scope: !5564)
!5583 = !DILocation(line: 232, column: 5, scope: !497, inlinedAt: !5582)
!5584 = !DILocation(line: 233, column: 5, scope: !497, inlinedAt: !5582)
!5585 = !DILocation(line: 234, column: 5, scope: !497, inlinedAt: !5582)
!5586 = !DILocation(line: 235, column: 5, scope: !497, inlinedAt: !5582)
!5587 = !DILocation(line: 236, column: 5, scope: !497, inlinedAt: !5582)
!5588 = !DILocation(line: 237, column: 5, scope: !497, inlinedAt: !5582)
!5589 = !DILocation(line: 238, column: 5, scope: !497, inlinedAt: !5582)
!5590 = !DILocation(line: 3017, column: 9, scope: !5564)
!5591 = !DILocation(line: 3018, column: 9, scope: !5564)
!5592 = !DILocation(line: 3019, column: 9, scope: !5564)
!5593 = !DILocation(line: 3020, column: 22, scope: !5594)
!5594 = distinct !DILexicalBlock(scope: !5564, file: !383, line: 3020, column: 13)
!5595 = !DILocation(line: 3020, column: 28, scope: !5594, atomGroup: 11, atomRank: 2)
!5596 = !DILocation(line: 0, scope: !5594)
!5597 = !DILocation(line: 3020, column: 28, scope: !5594, atomGroup: 11, atomRank: 1)
!5598 = !DILocation(line: 3030, column: 13, scope: !5599)
!5599 = distinct !DILexicalBlock(scope: !5594, file: !383, line: 3025, column: 16)
!5600 = !DILocation(line: 3032, column: 22, scope: !5601)
!5601 = distinct !DILexicalBlock(scope: !5564, file: !383, line: 3032, column: 13)
!5602 = !DILocation(line: 3032, column: 28, scope: !5601, atomGroup: 12, atomRank: 2)
!5603 = !DILocation(line: 3032, column: 28, scope: !5601, atomGroup: 12, atomRank: 1)
!5604 = !DILocation(line: 3033, column: 13, scope: !5605)
!5605 = distinct !DILexicalBlock(scope: !5601, file: !383, line: 3032, column: 34)
!5606 = !DILocation(line: 3034, column: 13, scope: !5605)
!5607 = !DILocation(line: 3035, column: 9, scope: !5605)
!5608 = !DILocation(line: 3038, column: 22, scope: !5609)
!5609 = distinct !DILexicalBlock(scope: !5518, file: !383, line: 3038, column: 13)
!5610 = !DILocation(line: 3038, column: 28, scope: !5609, atomGroup: 14, atomRank: 2)
!5611 = !DILocation(line: 3038, column: 28, scope: !5609, atomGroup: 14, atomRank: 1)
!5612 = !DILocation(line: 3039, column: 18, scope: !5613)
!5613 = distinct !DILexicalBlock(scope: !5614, file: !383, line: 3039, column: 17)
!5614 = distinct !DILexicalBlock(scope: !5609, file: !383, line: 3038, column: 34)
!5615 = !DILocation(line: 3039, column: 18, scope: !5613, atomGroup: 15, atomRank: 2)
!5616 = !DILocation(line: 3039, column: 17, scope: !5613, atomGroup: 15, atomRank: 1)
!5617 = !DILocation(line: 3040, column: 17, scope: !5618)
!5618 = distinct !DILexicalBlock(scope: !5613, file: !383, line: 3039, column: 186)
!5619 = !DILocation(line: 3040, column: 30, scope: !5618, atomGroup: 16, atomRank: 1)
!5620 = !DILocation(line: 3041, column: 13, scope: !5618)
!5621 = !DILocation(line: 3043, column: 13, scope: !5517)
!5622 = !DILocation(line: 3043, column: 26, scope: !5517, atomGroup: 17, atomRank: 2)
!5623 = !DILocation(line: 3043, column: 26, scope: !5517, atomGroup: 17, atomRank: 1)
!5624 = !DILocation(line: 3046, column: 13, scope: !5516)
!5625 = !DILocation(line: 3047, column: 13, scope: !5516)
!5626 = !DILocation(line: 3048, column: 64, scope: !5516)
!5627 = !DILocation(line: 3048, column: 20, scope: !5516, atomGroup: 18, atomRank: 2)
!5628 = !DILocation(line: 0, scope: !5516)
!5629 = !DILocation(line: 3049, column: 26, scope: !5522)
!5630 = !DILocation(line: 3049, column: 32, scope: !5522, atomGroup: 19, atomRank: 2)
!5631 = !DILocation(line: 3049, column: 32, scope: !5522, atomGroup: 19, atomRank: 1)
!5632 = !DILocation(line: 3054, column: 17, scope: !5521)
!5633 = !DILocation(line: 3055, column: 23, scope: !5521, atomGroup: 20, atomRank: 2)
!5634 = !DILocation(line: 0, scope: !5521)
!5635 = !DILocation(line: 3056, column: 35, scope: !5521)
!5636 = !DILocation(line: 3056, column: 35, scope: !5521, atomGroup: 21, atomRank: 2)
!5637 = !DILocation(line: 3057, column: 34, scope: !5521)
!5638 = !DILocation(line: 3057, column: 34, scope: !5521, atomGroup: 22, atomRank: 2)
!5639 = !DILocation(line: 3058, column: 32, scope: !5640)
!5640 = distinct !DILexicalBlock(scope: !5521, file: !383, line: 3058, column: 21)
!5641 = !DILocation(line: 3058, column: 37, scope: !5640, atomGroup: 23, atomRank: 2)
!5642 = !DILocation(line: 0, scope: !5640)
!5643 = !DILocation(line: 3058, column: 37, scope: !5640, atomGroup: 23, atomRank: 1)
!5644 = !DILocation(line: 3059, column: 32, scope: !5645)
!5645 = distinct !DILexicalBlock(scope: !5640, file: !383, line: 3058, column: 43)
!5646 = !DILocation(line: 3059, column: 40, scope: !5645, atomGroup: 24, atomRank: 1)
!5647 = !DILocation(line: 3060, column: 32, scope: !5645)
!5648 = !DILocation(line: 3060, column: 42, scope: !5645, atomGroup: 25, atomRank: 1)
!5649 = !DILocation(line: 3061, column: 17, scope: !5645)
!5650 = !DILocation(line: 3062, column: 92, scope: !5651)
!5651 = distinct !DILexicalBlock(scope: !5640, file: !383, line: 3061, column: 24)
!5652 = !DILocation(line: 3062, column: 42, scope: !5651, atomGroup: 26, atomRank: 2)
!5653 = !DILocation(line: 3062, column: 32, scope: !5651)
!5654 = !DILocation(line: 3062, column: 40, scope: !5651, atomGroup: 26, atomRank: 1)
!5655 = !DILocation(line: 3063, column: 44, scope: !5651, atomGroup: 27, atomRank: 2)
!5656 = !DILocation(line: 3063, column: 32, scope: !5651)
!5657 = !DILocation(line: 3063, column: 42, scope: !5651, atomGroup: 27, atomRank: 1)
!5658 = !DILocation(line: 3066, column: 32, scope: !5527)
!5659 = !DILocation(line: 3066, column: 37, scope: !5527, atomGroup: 28, atomRank: 2)
!5660 = !DILocation(line: 3066, column: 37, scope: !5527, atomGroup: 28, atomRank: 1)
!5661 = !DILocation(line: 3067, column: 49, scope: !5526)
!5662 = !DILocation(line: 3067, column: 233, scope: !5526)
!5663 = !DILocation(line: 3067, column: 237, scope: !5526)
!5664 = !DILocation(line: 3067, column: 31, scope: !5526, atomGroup: 29, atomRank: 2)
!5665 = !DILocation(line: 0, scope: !5526)
!5666 = !DILocation(line: 3069, column: 48, scope: !5530)
!5667 = !DILocation(line: 3069, column: 232, scope: !5530)
!5668 = !DILocation(line: 3069, column: 232, scope: !5530, atomGroup: 30, atomRank: 2)
!5669 = !DILocation(line: 0, scope: !5530)
!5670 = !DILocation(line: 3069, column: 300, scope: !5530)
!5671 = !DILocation(line: 3070, column: 17, scope: !5526)
!5672 = !DILocation(line: 3072, column: 28, scope: !5673)
!5673 = distinct !DILexicalBlock(scope: !5516, file: !383, line: 3072, column: 17)
!5674 = !DILocation(line: 3072, column: 33, scope: !5673, atomGroup: 33, atomRank: 2)
!5675 = !DILocation(line: 3072, column: 33, scope: !5673, atomGroup: 33, atomRank: 1)
!5676 = !DILocation(line: 3073, column: 17, scope: !5677)
!5677 = distinct !DILexicalBlock(scope: !5673, file: !383, line: 3072, column: 39)
!5678 = !DILocation(line: 3074, column: 13, scope: !5677)
!5679 = !DILocation(line: 3075, column: 13, scope: !5516)
!5680 = !DILocation(line: 3076, column: 9, scope: !5516)
!5681 = !DILocation(line: 3079, column: 9, scope: !5682)
!5682 = distinct !DILexicalBlock(scope: !5683, file: !383, line: 3078, column: 21)
!5683 = distinct !DILexicalBlock(scope: !5510, file: !383, line: 3078, column: 9)
!5684 = !DILocation(line: 3080, column: 5, scope: !5682)
!5685 = !DILocation(line: 3081, column: 1, scope: !5510, atomGroup: 35, atomRank: 1)
!5686 = !DISubprogram(name: "BtlOpp_GetTargetYaw", scope: !383, file: !383, line: 1746, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5687 = distinct !DISubprogram(name: "BtlAct_UltimateStartHandler", scope: !383, file: !383, line: 3088, type: !171, scopeLine: 3088, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5688, keyInstructions: true)
!5688 = !{!5689, !5690, !5691, !5692, !5698}
!5689 = !DILocalVariable(name: "chr", arg: 1, scope: !5687, file: !383, line: 3088, type: !11)
!5690 = !DILocalVariable(name: "phase", arg: 2, scope: !5687, file: !383, line: 3088, type: !5)
!5691 = !DILocalVariable(name: "slot", scope: !5687, file: !383, line: 3089, type: !5)
!5692 = !DILocalVariable(name: "__r2l143", scope: !5693, file: !383, line: 3127, type: !5)
!5693 = distinct !DILexicalBlock(scope: !5694, file: !383, line: 3127, column: 14)
!5694 = distinct !DILexicalBlock(scope: !5695, file: !383, line: 3126, column: 181)
!5695 = distinct !DILexicalBlock(scope: !5696, file: !383, line: 3126, column: 13)
!5696 = distinct !DILexicalBlock(scope: !5697, file: !383, line: 3125, column: 21)
!5697 = distinct !DILexicalBlock(scope: !5687, file: !383, line: 3125, column: 9)
!5698 = !DILocalVariable(name: "__r2l144", scope: !5693, file: !383, line: 3127, type: !11)
!5699 = !DILocation(line: 0, scope: !5687)
!5700 = !DILocation(line: 3089, column: 16, scope: !5687, atomGroup: 1, atomRank: 2)
!5701 = !DILocation(line: 3091, column: 15, scope: !5702, atomGroup: 2, atomRank: 1)
!5702 = distinct !DILexicalBlock(scope: !5687, file: !383, line: 3091, column: 9)
!5703 = !DILocation(line: 3092, column: 9, scope: !5704)
!5704 = distinct !DILexicalBlock(scope: !5702, file: !383, line: 3091, column: 21)
!5705 = !DILocation(line: 3093, column: 9, scope: !5704)
!5706 = !DILocation(line: 0, scope: !983, inlinedAt: !5707)
!5707 = distinct !DILocation(line: 3094, column: 9, scope: !5704)
!5708 = !DILocation(line: 427, column: 5, scope: !983, inlinedAt: !5707)
!5709 = !DILocation(line: 3095, column: 9, scope: !5704)
!5710 = !DILocation(line: 3096, column: 9, scope: !5704)
!5711 = !DILocation(line: 3097, column: 9, scope: !5704)
!5712 = !DILocation(line: 0, scope: !434, inlinedAt: !5713)
!5713 = distinct !DILocation(line: 3098, column: 9, scope: !5704)
!5714 = !DILocation(line: 182, column: 5, scope: !434, inlinedAt: !5713, atomGroup: 5, atomRank: 1)
!5715 = !DILocation(line: 193, column: 5, scope: !434, inlinedAt: !5713)
!5716 = !DILocation(line: 3099, column: 9, scope: !5704)
!5717 = !DILocation(line: 3100, column: 9, scope: !5704)
!5718 = !DILocation(line: 3100, column: 193, scope: !5704)
!5719 = !DILocation(line: 3100, column: 199, scope: !5704, atomGroup: 3, atomRank: 1)
!5720 = !DILocation(line: 3101, column: 9, scope: !5704)
!5721 = !DILocation(line: 3101, column: 193, scope: !5704)
!5722 = !DILocation(line: 3101, column: 203, scope: !5704, atomGroup: 4, atomRank: 1)
!5723 = !DILocation(line: 3102, column: 9, scope: !5704)
!5724 = !DILocation(line: 3104, column: 15, scope: !5725, atomGroup: 5, atomRank: 1)
!5725 = distinct !DILexicalBlock(scope: !5687, file: !383, line: 3104, column: 9)
!5726 = !DILocation(line: 3105, column: 9, scope: !5727)
!5727 = distinct !DILexicalBlock(scope: !5725, file: !383, line: 3104, column: 21)
!5728 = !DILocation(line: 0, scope: !489, inlinedAt: !5729)
!5729 = distinct !DILocation(line: 3106, column: 9, scope: !5727)
!5730 = !DILocation(line: 227, column: 10, scope: !489, inlinedAt: !5729)
!5731 = !DILocation(line: 227, column: 21, scope: !489, inlinedAt: !5729, atomGroup: 1, atomRank: 1)
!5732 = !DILocation(line: 3107, column: 9, scope: !5727)
!5733 = !DILocation(line: 3108, column: 9, scope: !5727)
!5734 = !DILocation(line: 3109, column: 9, scope: !5727)
!5735 = !DILocation(line: 0, scope: !449, inlinedAt: !5736)
!5736 = distinct !DILocation(line: 3110, column: 9, scope: !5727)
!5737 = !DILocation(line: 203, column: 9, scope: !458, inlinedAt: !5736)
!5738 = !DILocation(line: 204, column: 9, scope: !458, inlinedAt: !5736)
!5739 = !DILocation(line: 205, column: 9, scope: !458, inlinedAt: !5736)
!5740 = !DILocation(line: 206, column: 9, scope: !458, inlinedAt: !5736)
!5741 = !DILocation(line: 0, scope: !455, inlinedAt: !5736)
!5742 = !DILocation(line: 211, column: 5, scope: !449, inlinedAt: !5736)
!5743 = !DILocation(line: 3111, column: 13, scope: !5744)
!5744 = distinct !DILexicalBlock(scope: !5727, file: !383, line: 3111, column: 13)
!5745 = !DILocation(line: 3111, column: 35, scope: !5744, atomGroup: 6, atomRank: 2)
!5746 = !DILocation(line: 3111, column: 35, scope: !5744, atomGroup: 6, atomRank: 1)
!5747 = !DILocation(line: 3112, column: 13, scope: !5748)
!5748 = distinct !DILexicalBlock(scope: !5744, file: !383, line: 3111, column: 45)
!5749 = !DILocation(line: 3113, column: 9, scope: !5748)
!5750 = !DILocation(line: 3114, column: 13, scope: !5751)
!5751 = distinct !DILexicalBlock(scope: !5727, file: !383, line: 3114, column: 13)
!5752 = !DILocation(line: 3114, column: 13, scope: !5751, atomGroup: 7, atomRank: 2)
!5753 = !DILocation(line: 3114, column: 13, scope: !5751, atomGroup: 7, atomRank: 1)
!5754 = !DILocation(line: 3115, column: 13, scope: !5755)
!5755 = distinct !DILexicalBlock(scope: !5751, file: !383, line: 3114, column: 208)
!5756 = !DILocation(line: 3116, column: 13, scope: !5755)
!5757 = !DILocation(line: 3117, column: 13, scope: !5755)
!5758 = !DILocation(line: 3118, column: 17, scope: !5759)
!5759 = distinct !DILexicalBlock(scope: !5755, file: !383, line: 3118, column: 17)
!5760 = !DILocation(line: 3118, column: 17, scope: !5759, atomGroup: 8, atomRank: 2)
!5761 = !DILocation(line: 3118, column: 17, scope: !5759, atomGroup: 8, atomRank: 1)
!5762 = !DILocation(line: 3119, column: 17, scope: !5763)
!5763 = distinct !DILexicalBlock(scope: !5759, file: !383, line: 3118, column: 193)
!5764 = !DILocation(line: 3120, column: 17, scope: !5763)
!5765 = !DILocation(line: 3121, column: 17, scope: !5763)
!5766 = !DILocation(line: 3122, column: 13, scope: !5763)
!5767 = !DILocation(line: 3126, column: 13, scope: !5695)
!5768 = !DILocation(line: 3126, column: 13, scope: !5695, atomGroup: 10, atomRank: 2)
!5769 = !DILocation(line: 3126, column: 13, scope: !5695, atomGroup: 10, atomRank: 1)
!5770 = !DILocation(line: 3127, column: 40, scope: !5693, atomGroup: 11, atomRank: 2)
!5771 = !DILocation(line: 0, scope: !5693)
!5772 = !DILocation(line: 3127, column: 94, scope: !5693)
!5773 = !DILocation(line: 3128, column: 9, scope: !5694)
!5774 = !DILocation(line: 3130, column: 1, scope: !5687, atomGroup: 13, atomRank: 1)
!5775 = !DISubprogram(name: "BtlAct_GetQueued", scope: !383, file: !383, line: 1710, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5776 = distinct !DISubprogram(name: "BtlAct_ClashStruggleHandler", scope: !383, file: !383, line: 3145, type: !168, scopeLine: 3145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5777, keyInstructions: true)
!5777 = !{!5778, !5779, !5780, !5781, !5784, !5787, !5788, !5790, !5791, !5792}
!5778 = !DILocalVariable(name: "chr", arg: 1, scope: !5776, file: !383, line: 3145, type: !11)
!5779 = !DILocalVariable(name: "phase", arg: 2, scope: !5776, file: !383, line: 3145, type: !5)
!5780 = !DILocalVariable(name: "slot", scope: !5776, file: !383, line: 3146, type: !5)
!5781 = !DILocalVariable(name: "anim", scope: !5782, file: !383, line: 3149, type: !5)
!5782 = distinct !DILexicalBlock(scope: !5783, file: !383, line: 3148, column: 21)
!5783 = distinct !DILexicalBlock(scope: !5776, file: !383, line: 3148, column: 9)
!5784 = !DILocalVariable(name: "up", scope: !5785, file: !383, line: 3181, type: !5)
!5785 = distinct !DILexicalBlock(scope: !5786, file: !383, line: 3180, column: 21)
!5786 = distinct !DILexicalBlock(scope: !5776, file: !383, line: 3180, column: 9)
!5787 = !DILocalVariable(name: "down", scope: !5785, file: !383, line: 3182, type: !5)
!5788 = !DILocalVariable(name: "__r2l145", scope: !5789, file: !383, line: 3209, type: !100)
!5789 = distinct !DILexicalBlock(scope: !5785, file: !383, line: 3209, column: 10)
!5790 = !DILocalVariable(name: "__r2l146", scope: !5789, file: !383, line: 3209, type: !100)
!5791 = !DILocalVariable(name: "__r2l147", scope: !5789, file: !383, line: 3209, type: !99)
!5792 = !DILocalVariable(name: "__r2l148", scope: !5789, file: !383, line: 3209, type: !11)
!5793 = !DILocation(line: 0, scope: !5776)
!5794 = !DILocation(line: 3146, column: 16, scope: !5776, atomGroup: 1, atomRank: 2)
!5795 = !DILocation(line: 3148, column: 15, scope: !5783, atomGroup: 2, atomRank: 1)
!5796 = !DILocation(line: 3149, column: 28, scope: !5782)
!5797 = !DILocation(line: 3149, column: 42, scope: !5782, atomGroup: 3, atomRank: 2)
!5798 = !DILocation(line: 0, scope: !5782)
!5799 = !DILocation(line: 3151, column: 13, scope: !5800)
!5800 = distinct !DILexicalBlock(scope: !5782, file: !383, line: 3151, column: 13)
!5801 = !DILocation(line: 3151, column: 194, scope: !5800, atomGroup: 4, atomRank: 2)
!5802 = !DILocation(line: 3151, column: 194, scope: !5800, atomGroup: 4, atomRank: 1)
!5803 = !DILocation(line: 3154, column: 9, scope: !5782)
!5804 = !DILocation(line: 3155, column: 9, scope: !5782)
!5805 = !DILocation(line: 3156, column: 9, scope: !5782)
!5806 = !DILocation(line: 3157, column: 9, scope: !5782)
!5807 = !DILocation(line: 3158, column: 27, scope: !5782)
!5808 = !DILocation(line: 3158, column: 56, scope: !5782, atomGroup: 6, atomRank: 2)
!5809 = !DILocation(line: 3158, column: 14, scope: !5782)
!5810 = !DILocation(line: 3158, column: 25, scope: !5782, atomGroup: 6, atomRank: 1)
!5811 = !DILocation(line: 3159, column: 13, scope: !5812)
!5812 = distinct !DILexicalBlock(scope: !5782, file: !383, line: 3159, column: 13)
!5813 = !DILocation(line: 3159, column: 13, scope: !5812, atomGroup: 7, atomRank: 2)
!5814 = !DILocation(line: 3159, column: 13, scope: !5812, atomGroup: 7, atomRank: 1)
!5815 = !DILocation(line: 3161, column: 20, scope: !5816)
!5816 = distinct !DILexicalBlock(scope: !5812, file: !383, line: 3161, column: 20)
!5817 = !DILocation(line: 3161, column: 20, scope: !5816, atomGroup: 9, atomRank: 2)
!5818 = !DILocation(line: 3161, column: 20, scope: !5816, atomGroup: 9, atomRank: 1)
!5819 = !DILocation(line: 3163, column: 20, scope: !5820)
!5820 = distinct !DILexicalBlock(scope: !5816, file: !383, line: 3163, column: 20)
!5821 = !DILocation(line: 3163, column: 20, scope: !5820, atomGroup: 11, atomRank: 2)
!5822 = !DILocation(line: 3163, column: 20, scope: !5820, atomGroup: 11, atomRank: 1)
!5823 = !DILocation(line: 0, scope: !5812)
!5824 = !DILocation(line: 3166, column: 13, scope: !5825)
!5825 = distinct !DILexicalBlock(scope: !5782, file: !383, line: 3166, column: 13)
!5826 = !DILocation(line: 3166, column: 13, scope: !5825, atomGroup: 13, atomRank: 2)
!5827 = !DILocation(line: 3166, column: 13, scope: !5825, atomGroup: 13, atomRank: 1)
!5828 = !DILocation(line: 3167, column: 29, scope: !5829)
!5829 = distinct !DILexicalBlock(scope: !5825, file: !383, line: 3166, column: 185)
!5830 = !DILocation(line: 3167, column: 29, scope: !5829, atomGroup: 14, atomRank: 2)
!5831 = !DILocation(line: 3168, column: 9, scope: !5829)
!5832 = !DILocation(line: 3168, column: 20, scope: !5833)
!5833 = distinct !DILexicalBlock(scope: !5825, file: !383, line: 3168, column: 20)
!5834 = !DILocation(line: 3168, column: 20, scope: !5833, atomGroup: 15, atomRank: 2)
!5835 = !DILocation(line: 3168, column: 20, scope: !5833, atomGroup: 15, atomRank: 1)
!5836 = !DILocation(line: 3169, column: 29, scope: !5837)
!5837 = distinct !DILexicalBlock(scope: !5833, file: !383, line: 3168, column: 192)
!5838 = !DILocation(line: 3169, column: 29, scope: !5837, atomGroup: 16, atomRank: 2)
!5839 = !DILocation(line: 3170, column: 9, scope: !5837)
!5840 = !DILocation(line: 3170, column: 20, scope: !5841)
!5841 = distinct !DILexicalBlock(scope: !5833, file: !383, line: 3170, column: 20)
!5842 = !DILocation(line: 3170, column: 20, scope: !5841, atomGroup: 17, atomRank: 2)
!5843 = !DILocation(line: 3175, column: 98, scope: !5844)
!5844 = distinct !DILexicalBlock(scope: !5845, file: !383, line: 3175, column: 17)
!5845 = distinct !DILexicalBlock(scope: !5776, file: !383, line: 3175, column: 8)
!5846 = !DILocation(line: 3170, column: 20, scope: !5841, atomGroup: 17, atomRank: 1)
!5847 = !DILocation(line: 3171, column: 29, scope: !5848, atomGroup: 18, atomRank: 2)
!5848 = distinct !DILexicalBlock(scope: !5841, file: !383, line: 3170, column: 192)
!5849 = !DILocation(line: 3172, column: 9, scope: !5848)
!5850 = !DILocation(line: 0, scope: !5825)
!5851 = !DILocation(line: 3175, column: 86, scope: !5844)
!5852 = !DILocation(line: 3175, column: 62, scope: !5844)
!5853 = !DILocation(line: 3180, column: 15, scope: !5786, atomGroup: 20, atomRank: 1)
!5854 = !DILocation(line: 0, scope: !5785)
!5855 = !DILocation(line: 3184, column: 9, scope: !5785)
!5856 = !DILocation(line: 3185, column: 17, scope: !5785, atomGroup: 23, atomRank: 2)
!5857 = !DILocation(line: 3185, column: 9, scope: !5785, atomGroup: 23, atomRank: 1)
!5858 = !DILocation(line: 3189, column: 30, scope: !5859)
!5859 = distinct !DILexicalBlock(scope: !5785, file: !383, line: 3185, column: 155)
!5860 = !DILocation(line: 3189, column: 44, scope: !5859, atomGroup: 24, atomRank: 2)
!5861 = !DILocation(line: 3190, column: 46, scope: !5859, atomGroup: 25, atomRank: 2)
!5862 = !DILocation(line: 3191, column: 17, scope: !5859, atomGroup: 26, atomRank: 1)
!5863 = !DILocation(line: 3197, column: 16, scope: !5864, atomGroup: 30, atomRank: 2)
!5864 = distinct !DILexicalBlock(scope: !5785, file: !383, line: 3197, column: 13)
!5865 = !DILocation(line: 3197, column: 21, scope: !5864, atomGroup: 30, atomRank: 1)
!5866 = !DILocation(line: 3197, column: 39, scope: !5864)
!5867 = !DILocation(line: 3197, column: 210, scope: !5864)
!5868 = !DILocation(line: 3197, column: 210, scope: !5864, atomGroup: 32, atomRank: 2)
!5869 = !DILocation(line: 3197, column: 34, scope: !5864, atomGroup: 32, atomRank: 1)
!5870 = !DILocation(line: 3198, column: 13, scope: !5871)
!5871 = distinct !DILexicalBlock(scope: !5864, file: !383, line: 3197, column: 221)
!5872 = !DILocation(line: 3199, column: 9, scope: !5871)
!5873 = !DILocation(line: 3200, column: 9, scope: !5785)
!5874 = !DILocation(line: 3201, column: 9, scope: !5785)
!5875 = !DILocation(line: 3202, column: 9, scope: !5785)
!5876 = !DILocation(line: 3203, column: 9, scope: !5785)
!5877 = !DILocation(line: 3204, column: 9, scope: !5785)
!5878 = !DILocation(line: 3205, column: 9, scope: !5785)
!5879 = !DILocation(line: 3206, column: 9, scope: !5785)
!5880 = !DILocation(line: 3207, column: 9, scope: !5785)
!5881 = !DILocation(line: 3208, column: 9, scope: !5785)
!5882 = !DILocation(line: 0, scope: !5789)
!5883 = !DILocation(line: 3209, column: 134, scope: !5789)
!5884 = !DILocation(line: 3209, column: 322, scope: !5789)
!5885 = !DILocation(line: 3209, column: 324, scope: !5789)
!5886 = !DILocation(line: 3209, column: 116, scope: !5789, atomGroup: 35, atomRank: 2)
!5887 = !DILocation(line: 3209, column: 373, scope: !5789)
!5888 = !DILocation(line: 3210, column: 9, scope: !5785)
!5889 = !DILocation(line: 3211, column: 9, scope: !5785)
!5890 = !DILocation(line: 3212, column: 9, scope: !5785)
!5891 = !DILocation(line: 3213, column: 9, scope: !5785)
!5892 = !DILocation(line: 3214, column: 9, scope: !5785)
!5893 = !DILocation(line: 3215, column: 9, scope: !5785)
!5894 = !DILocation(line: 3216, column: 18, scope: !5895)
!5895 = distinct !DILexicalBlock(scope: !5785, file: !383, line: 3216, column: 13)
!5896 = !DILocation(line: 3216, column: 30, scope: !5895, atomGroup: 37, atomRank: 2)
!5897 = !DILocation(line: 3216, column: 38, scope: !5895, atomGroup: 37, atomRank: 1)
!5898 = !DILocation(line: 3216, column: 41, scope: !5895)
!5899 = !DILocation(line: 3216, column: 41, scope: !5895, atomGroup: 38, atomRank: 2)
!5900 = !DILocation(line: 3218, column: 13, scope: !5895, atomGroup: 38, atomRank: 1)
!5901 = !DILocation(line: 3218, column: 40, scope: !5895)
!5902 = !DILocation(line: 3218, column: 52, scope: !5895)
!5903 = !DILocation(line: 3218, column: 16, scope: !5895)
!5904 = !DILocation(line: 3218, column: 16, scope: !5895, atomGroup: 39, atomRank: 2)
!5905 = !DILocation(line: 3218, column: 13, scope: !5895, atomGroup: 39, atomRank: 1)
!5906 = !DILocation(line: 3221, column: 18, scope: !5907)
!5907 = distinct !DILexicalBlock(scope: !5895, file: !383, line: 3220, column: 11)
!5908 = !DILocation(line: 3221, column: 28, scope: !5907)
!5909 = !DILocation(line: 3221, column: 28, scope: !5907, atomGroup: 40, atomRank: 2)
!5910 = !DILocation(line: 3221, column: 28, scope: !5907, atomGroup: 40, atomRank: 1)
!5911 = !DILocation(line: 3223, column: 32, scope: !5907)
!5912 = !DILocation(line: 3223, column: 79, scope: !5907)
!5913 = !DILocation(line: 3223, column: 13, scope: !5907)
!5914 = !DILocation(line: 3225, column: 9, scope: !5907)
!5915 = !DILocation(line: 3228, column: 13, scope: !5916)
!5916 = distinct !DILexicalBlock(scope: !5917, file: !383, line: 3228, column: 13)
!5917 = distinct !DILexicalBlock(scope: !5918, file: !383, line: 3227, column: 21)
!5918 = distinct !DILexicalBlock(scope: !5776, file: !383, line: 3227, column: 9)
!5919 = !DILocation(line: 3228, column: 13, scope: !5916, atomGroup: 42, atomRank: 2)
!5920 = !DILocation(line: 3228, column: 13, scope: !5916, atomGroup: 42, atomRank: 1)
!5921 = !DILocation(line: 3229, column: 13, scope: !5922)
!5922 = distinct !DILexicalBlock(scope: !5916, file: !383, line: 3228, column: 181)
!5923 = !DILocation(line: 3230, column: 9, scope: !5922)
!5924 = !DILocation(line: 3231, column: 13, scope: !5925)
!5925 = distinct !DILexicalBlock(scope: !5917, file: !383, line: 3231, column: 13)
!5926 = !DILocation(line: 3231, column: 13, scope: !5925, atomGroup: 43, atomRank: 2)
!5927 = !DILocation(line: 3231, column: 13, scope: !5925, atomGroup: 43, atomRank: 1)
!5928 = !DILocation(line: 3232, column: 13, scope: !5929)
!5929 = distinct !DILexicalBlock(scope: !5925, file: !383, line: 3231, column: 181)
!5930 = !DILocation(line: 3233, column: 9, scope: !5929)
!5931 = !DILocation(line: 3234, column: 13, scope: !5932)
!5932 = distinct !DILexicalBlock(scope: !5917, file: !383, line: 3234, column: 13)
!5933 = !DILocation(line: 3234, column: 13, scope: !5932, atomGroup: 44, atomRank: 2)
!5934 = !DILocation(line: 3234, column: 13, scope: !5932, atomGroup: 44, atomRank: 1)
!5935 = !DILocation(line: 3235, column: 175, scope: !5936)
!5936 = distinct !DILexicalBlock(scope: !5932, file: !383, line: 3234, column: 181)
!5937 = !DILocation(line: 3235, column: 13, scope: !5936)
!5938 = !DILocation(line: 3236, column: 9, scope: !5936)
!5939 = !DILocation(line: 3239, column: 9, scope: !5940)
!5940 = distinct !DILexicalBlock(scope: !5941, file: !383, line: 3238, column: 21)
!5941 = distinct !DILexicalBlock(scope: !5776, file: !383, line: 3238, column: 9)
!5942 = !DILocation(line: 3240, column: 9, scope: !5940)
!5943 = !DILocation(line: 3242, column: 28, scope: !5940)
!5944 = !DILocation(line: 3242, column: 58, scope: !5940)
!5945 = !DILocation(line: 3242, column: 75, scope: !5940)
!5946 = !DILocation(line: 3242, column: 9, scope: !5940)
!5947 = !DILocation(line: 3244, column: 25, scope: !5940, atomGroup: 46, atomRank: 1)
!5948 = !DILocation(line: 3245, column: 5, scope: !5940)
!5949 = !DILocation(line: 3246, column: 1, scope: !5776, atomGroup: 47, atomRank: 1)
!5950 = !DISubprogram(name: "BtlSuper_GetUnk1E", scope: !383, file: !383, line: 1749, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5951 = !DISubprogram(name: "Port_ClashCpuReset", scope: !383, file: !383, line: 3175, type: !1387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5952 = !DISubprogram(name: "Port_ClashCpuPoint", scope: !383, file: !383, line: 3178, type: !5953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5953 = !DISubroutineType(types: !5954)
!5954 = !{!7, !7, !7, !7}
!5955 = !DISubprogram(name: "Port_ClashLog", scope: !383, file: !383, line: 3223, type: !4976, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!5956 = distinct !DISubprogram(name: "BtlAct_ClashLostHandler", scope: !383, file: !383, line: 3256, type: !168, scopeLine: 3256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5957, keyInstructions: true)
!5957 = !{!5958, !5959, !5960, !5961, !5967, !5968, !5969, !5973, !5977, !5978, !5979}
!5958 = !DILocalVariable(name: "chr", arg: 1, scope: !5956, file: !383, line: 3256, type: !11)
!5959 = !DILocalVariable(name: "phase", arg: 2, scope: !5956, file: !383, line: 3256, type: !5)
!5960 = !DILocalVariable(name: "step", scope: !5956, file: !383, line: 3257, type: !1412)
!5961 = !DILocalVariable(name: "__r2l149", scope: !5962, file: !383, line: 3264, type: !100)
!5962 = distinct !DILexicalBlock(scope: !5963, file: !383, line: 3264, column: 14)
!5963 = distinct !DILexicalBlock(scope: !5964, file: !383, line: 3263, column: 21)
!5964 = distinct !DILexicalBlock(scope: !5965, file: !383, line: 3263, column: 12)
!5965 = distinct !DILexicalBlock(scope: !5966, file: !383, line: 3262, column: 52)
!5966 = distinct !DILexicalBlock(scope: !5956, file: !383, line: 3262, column: 8)
!5967 = !DILocalVariable(name: "__r2l150", scope: !5962, file: !383, line: 3264, type: !7)
!5968 = !DILocalVariable(name: "__r2l151", scope: !5962, file: !383, line: 3264, type: !11)
!5969 = !DILocalVariable(name: "team", scope: !5970, file: !383, line: 3274, type: !7)
!5970 = distinct !DILexicalBlock(scope: !5971, file: !383, line: 3274, column: 9)
!5971 = distinct !DILexicalBlock(scope: !5972, file: !383, line: 3271, column: 21)
!5972 = distinct !DILexicalBlock(scope: !5956, file: !383, line: 3271, column: 9)
!5973 = !DILocalVariable(name: "__r2l152", scope: !5974, file: !383, line: 3328, type: !100)
!5974 = distinct !DILexicalBlock(scope: !5975, file: !383, line: 3328, column: 10)
!5975 = distinct !DILexicalBlock(scope: !5976, file: !383, line: 3283, column: 21)
!5976 = distinct !DILexicalBlock(scope: !5956, file: !383, line: 3283, column: 9)
!5977 = !DILocalVariable(name: "__r2l153", scope: !5974, file: !383, line: 3328, type: !100)
!5978 = !DILocalVariable(name: "__r2l154", scope: !5974, file: !383, line: 3328, type: !99)
!5979 = !DILocalVariable(name: "__r2l155", scope: !5974, file: !383, line: 3328, type: !11)
!5980 = !DILocation(line: 0, scope: !5956)
!5981 = !DILocation(line: 3257, column: 39, scope: !5956)
!5982 = !DILocation(line: 3257, column: 34, scope: !5956, atomGroup: 1, atomRank: 3)
!5983 = !DILocation(line: 3257, column: 33, scope: !5956, atomGroup: 1, atomRank: 2)
!5984 = !DILocation(line: 3262, column: 43, scope: !5966)
!5985 = !DILocation(line: 3262, column: 11, scope: !5966)
!5986 = !DILocation(line: 3262, column: 11, scope: !5966, atomGroup: 2, atomRank: 2)
!5987 = !DILocation(line: 3262, column: 8, scope: !5966, atomGroup: 2, atomRank: 1)
!5988 = !DILocation(line: 3263, column: 17, scope: !5964, atomGroup: 3, atomRank: 1)
!5989 = !DILocation(line: 3263, column: 78, scope: !5963)
!5990 = !DILocation(line: 3263, column: 78, scope: !5963, atomGroup: 4, atomRank: 2)
!5991 = !DILocation(line: 3263, column: 78, scope: !5963, atomGroup: 4, atomRank: 1)
!5992 = !DILocation(line: 3263, column: 83, scope: !5963)
!5993 = !DILocation(line: 3263, column: 95, scope: !5963, atomGroup: 5, atomRank: 1)
!5994 = !DILocation(line: 0, scope: !5962)
!5995 = !DILocation(line: 3264, column: 80, scope: !5962)
!5996 = !DILocation(line: 3264, column: 80, scope: !5962, atomGroup: 7, atomRank: 2)
!5997 = !DILocation(line: 3264, column: 148, scope: !5962)
!5998 = !DILocation(line: 3264, column: 356, scope: !5963)
!5999 = !DILocation(line: 3265, column: 17, scope: !6000, atomGroup: 9, atomRank: 1)
!6000 = distinct !DILexicalBlock(scope: !5965, file: !383, line: 3265, column: 12)
!6001 = !DILocation(line: 3265, column: 22, scope: !6002)
!6002 = distinct !DILexicalBlock(scope: !6000, file: !383, line: 3265, column: 21)
!6003 = !DILocation(line: 3265, column: 312, scope: !6002)
!6004 = !DILocation(line: 3266, column: 17, scope: !6005, atomGroup: 10, atomRank: 1)
!6005 = distinct !DILexicalBlock(scope: !5965, file: !383, line: 3266, column: 12)
!6006 = !DILocation(line: 3266, column: 22, scope: !6007)
!6007 = distinct !DILexicalBlock(scope: !6005, file: !383, line: 3266, column: 21)
!6008 = !DILocation(line: 3266, column: 196, scope: !6007)
!6009 = !DILocation(line: 3266, column: 370, scope: !6007)
!6010 = !DILocation(line: 3267, column: 17, scope: !6011, atomGroup: 11, atomRank: 1)
!6011 = distinct !DILexicalBlock(scope: !5965, file: !383, line: 3267, column: 12)
!6012 = !DILocation(line: 3267, column: 22, scope: !6013)
!6013 = distinct !DILexicalBlock(scope: !6011, file: !383, line: 3267, column: 21)
!6014 = !DILocation(line: 3267, column: 161, scope: !6013)
!6015 = !DILocation(line: 3267, column: 356, scope: !6013)
!6016 = !DILocation(line: 3267, column: 393, scope: !6013)
!6017 = !DILocation(line: 3271, column: 15, scope: !5972, atomGroup: 13, atomRank: 1)
!6018 = !DILocation(line: 3272, column: 9, scope: !5971)
!6019 = !DILocation(line: 3274, column: 60, scope: !5970)
!6020 = !DILocation(line: 3274, column: 45, scope: !5970, atomGroup: 14, atomRank: 2)
!6021 = !DILocation(line: 0, scope: !5970)
!6022 = !DILocation(line: 3274, column: 266, scope: !5970)
!6023 = !DILocation(line: 3274, column: 260, scope: !5970)
!6024 = !DILocation(line: 3274, column: 68, scope: !5970)
!6025 = !DILocation(line: 3278, column: 13, scope: !6026)
!6026 = distinct !DILexicalBlock(scope: !5971, file: !383, line: 3278, column: 13)
!6027 = !DILocation(line: 3278, column: 219, scope: !6026)
!6028 = !DILocation(line: 3278, column: 227, scope: !6026, atomGroup: 15, atomRank: 2)
!6029 = !DILocation(line: 3278, column: 227, scope: !6026, atomGroup: 15, atomRank: 1)
!6030 = !DILocation(line: 3279, column: 26, scope: !6031)
!6031 = distinct !DILexicalBlock(scope: !6026, file: !383, line: 3278, column: 233)
!6032 = !DILocation(line: 3279, column: 26, scope: !6031, atomGroup: 16, atomRank: 2)
!6033 = !DILocation(line: 3279, column: 26, scope: !6031, atomGroup: 16, atomRank: 1)
!6034 = !DILocation(line: 3280, column: 13, scope: !6031)
!6035 = !DILocation(line: 3281, column: 9, scope: !6031)
!6036 = !DILocation(line: 3284, column: 14, scope: !6037)
!6037 = distinct !DILexicalBlock(scope: !5975, file: !383, line: 3284, column: 13)
!6038 = !DILocation(line: 3284, column: 27, scope: !6037)
!6039 = !DILocation(line: 3284, column: 27, scope: !6037, atomGroup: 18, atomRank: 2)
!6040 = !DILocation(line: 3284, column: 32, scope: !6037, atomGroup: 18, atomRank: 1)
!6041 = !DILocation(line: 3284, column: 40, scope: !6037)
!6042 = !DILocation(line: 3284, column: 52, scope: !6037, atomGroup: 19, atomRank: 2)
!6043 = !DILocation(line: 3284, column: 32, scope: !6037, atomGroup: 19, atomRank: 1)
!6044 = !DILocation(line: 3285, column: 13, scope: !6045)
!6045 = distinct !DILexicalBlock(scope: !6037, file: !383, line: 3284, column: 58)
!6046 = !DILocation(line: 3286, column: 41, scope: !6045)
!6047 = !DILocation(line: 3286, column: 59, scope: !6045)
!6048 = !DILocation(line: 3286, column: 76, scope: !6045)
!6049 = !DILocation(line: 3286, column: 95, scope: !6045)
!6050 = !DILocation(line: 3286, column: 112, scope: !6045)
!6051 = !DILocation(line: 3287, column: 46, scope: !6045)
!6052 = !DILocation(line: 3287, column: 63, scope: !6045)
!6053 = !DILocation(line: 3286, column: 13, scope: !6045)
!6054 = !DILocation(line: 3288, column: 9, scope: !6045)
!6055 = !DILocation(line: 3289, column: 13, scope: !6056)
!6056 = distinct !DILexicalBlock(scope: !5975, file: !383, line: 3289, column: 13)
!6057 = !DILocation(line: 3289, column: 13, scope: !6056, atomGroup: 20, atomRank: 2)
!6058 = !DILocation(line: 3289, column: 13, scope: !6056, atomGroup: 20, atomRank: 1)
!6059 = !DILocation(line: 3290, column: 26, scope: !6060)
!6060 = distinct !DILexicalBlock(scope: !6056, file: !383, line: 3289, column: 180)
!6061 = !DILocation(line: 3290, column: 26, scope: !6060, atomGroup: 21, atomRank: 2)
!6062 = !DILocation(line: 3290, column: 26, scope: !6060, atomGroup: 21, atomRank: 1)
!6063 = !DILocation(line: 3294, column: 13, scope: !6060)
!6064 = !DILocation(line: 3296, column: 9, scope: !6060)
!6065 = !DILocation(line: 3297, column: 13, scope: !6066)
!6066 = distinct !DILexicalBlock(scope: !5975, file: !383, line: 3297, column: 13)
!6067 = !DILocation(line: 3297, column: 26, scope: !6066)
!6068 = !DILocation(line: 3297, column: 26, scope: !6066, atomGroup: 22, atomRank: 2)
!6069 = !DILocation(line: 3297, column: 26, scope: !6066, atomGroup: 22, atomRank: 1)
!6070 = !DILocation(line: 3298, column: 30, scope: !6071)
!6071 = distinct !DILexicalBlock(scope: !6072, file: !383, line: 3298, column: 17)
!6072 = distinct !DILexicalBlock(scope: !6066, file: !383, line: 3297, column: 31)
!6073 = !DILocation(line: 3298, column: 30, scope: !6071, atomGroup: 23, atomRank: 2)
!6074 = !DILocation(line: 3298, column: 30, scope: !6071, atomGroup: 23, atomRank: 1)
!6075 = !DILocation(line: 3299, column: 25, scope: !6076, atomGroup: 24, atomRank: 2)
!6076 = distinct !DILexicalBlock(scope: !6071, file: !383, line: 3298, column: 35)
!6077 = !DILocation(line: 3299, column: 17, scope: !6076, atomGroup: 24, atomRank: 1)
!6078 = !DILocation(line: 3301, column: 56, scope: !6079)
!6079 = distinct !DILexicalBlock(scope: !6080, file: !383, line: 3301, column: 29)
!6080 = distinct !DILexicalBlock(scope: !6076, file: !383, line: 3299, column: 32)
!6081 = !DILocation(line: 3301, column: 29, scope: !6079)
!6082 = !DILocation(line: 3301, column: 29, scope: !6079, atomGroup: 25, atomRank: 2)
!6083 = !DILocation(line: 3301, column: 29, scope: !6079, atomGroup: 25, atomRank: 1)
!6084 = !DILocation(line: 3302, column: 29, scope: !6085)
!6085 = distinct !DILexicalBlock(scope: !6079, file: !383, line: 3301, column: 65)
!6086 = !DILocation(line: 3303, column: 53, scope: !6085)
!6087 = !DILocation(line: 3303, column: 29, scope: !6085)
!6088 = !DILocation(line: 3304, column: 29, scope: !6085)
!6089 = !DILocation(line: 3304, column: 29, scope: !6085, atomGroup: 26, atomRank: 2)
!6090 = !DILocation(line: 3304, column: 29, scope: !6085, atomGroup: 26, atomRank: 1)
!6091 = !DILocation(line: 3305, column: 25, scope: !6085)
!6092 = !DILocation(line: 3308, column: 25, scope: !6080)
!6093 = !DILocation(line: 3309, column: 25, scope: !6080)
!6094 = !DILocation(line: 3310, column: 48, scope: !6080)
!6095 = !DILocation(line: 3310, column: 25, scope: !6080)
!6096 = !DILocation(line: 3311, column: 25, scope: !6080)
!6097 = !DILocation(line: 3312, column: 25, scope: !6080)
!6098 = !DILocation(line: 3313, column: 25, scope: !6080)
!6099 = !DILocation(line: 3313, column: 38, scope: !6080, atomGroup: 28, atomRank: 1)
!6100 = !DILocation(line: 3314, column: 25, scope: !6080, atomGroup: 29, atomRank: 1)
!6101 = !DILocation(line: 3317, column: 17, scope: !6102)
!6102 = distinct !DILexicalBlock(scope: !6071, file: !383, line: 3316, column: 20)
!6103 = !DILocation(line: 3317, column: 30, scope: !6102, atomGroup: 30, atomRank: 1)
!6104 = !DILocation(line: 3320, column: 9, scope: !5975)
!6105 = !DILocation(line: 3321, column: 9, scope: !5975)
!6106 = !DILocation(line: 3322, column: 9, scope: !5975)
!6107 = !DILocation(line: 3323, column: 9, scope: !5975)
!6108 = !DILocation(line: 3324, column: 9, scope: !5975)
!6109 = !DILocation(line: 3325, column: 9, scope: !5975)
!6110 = !DILocation(line: 3326, column: 9, scope: !5975)
!6111 = !DILocation(line: 3327, column: 9, scope: !5975)
!6112 = !DILocation(line: 0, scope: !5974)
!6113 = !DILocation(line: 3328, column: 134, scope: !5974)
!6114 = !DILocation(line: 3328, column: 322, scope: !5974)
!6115 = !DILocation(line: 3328, column: 324, scope: !5974)
!6116 = !DILocation(line: 3328, column: 116, scope: !5974, atomGroup: 33, atomRank: 2)
!6117 = !DILocation(line: 3328, column: 373, scope: !5974)
!6118 = !DILocation(line: 3329, column: 9, scope: !5975)
!6119 = !DILocation(line: 3330, column: 9, scope: !5975)
!6120 = !DILocation(line: 3331, column: 9, scope: !5975)
!6121 = !DILocation(line: 3332, column: 9, scope: !5975)
!6122 = !DILocation(line: 3333, column: 9, scope: !5975)
!6123 = !DILocation(line: 3334, column: 14, scope: !5975)
!6124 = !DILocation(line: 3334, column: 25, scope: !5975, atomGroup: 35, atomRank: 1)
!6125 = !DILocation(line: 3336, column: 15, scope: !6126, atomGroup: 36, atomRank: 1)
!6126 = distinct !DILexicalBlock(scope: !5956, file: !383, line: 3336, column: 9)
!6127 = !DILocation(line: 3337, column: 13, scope: !6128)
!6128 = distinct !DILexicalBlock(scope: !6129, file: !383, line: 3337, column: 13)
!6129 = distinct !DILexicalBlock(scope: !6126, file: !383, line: 3336, column: 21)
!6130 = !DILocation(line: 3337, column: 26, scope: !6128, atomGroup: 37, atomRank: 2)
!6131 = !DILocation(line: 3337, column: 26, scope: !6128, atomGroup: 37, atomRank: 1)
!6132 = !DILocation(line: 3338, column: 13, scope: !6133)
!6133 = distinct !DILexicalBlock(scope: !6128, file: !383, line: 3337, column: 32)
!6134 = !DILocation(line: 3339, column: 13, scope: !6133)
!6135 = !DILocation(line: 3340, column: 13, scope: !6133)
!6136 = !DILocation(line: 3341, column: 9, scope: !6133)
!6137 = !DILocation(line: 3345, column: 9, scope: !6138)
!6138 = distinct !DILexicalBlock(scope: !6139, file: !383, line: 3343, column: 21)
!6139 = distinct !DILexicalBlock(scope: !5956, file: !383, line: 3343, column: 9)
!6140 = !DILocation(line: 3347, column: 9, scope: !6138)
!6141 = !DILocation(line: 3348, column: 9, scope: !6138)
!6142 = !DILocation(line: 3349, column: 5, scope: !6138)
!6143 = !DILocation(line: 3350, column: 1, scope: !5956, atomGroup: 39, atomRank: 1)
!6144 = !DISubprogram(name: "BtlAct_IsAirMotion", scope: !383, file: !383, line: 3263, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6145 = !DISubprogram(name: "Port_Team", scope: !383, file: !383, line: 3274, type: !1141, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6146 = !DISubprogram(name: "BtlAnim_EnableHandle", scope: !383, file: !383, line: 1765, type: !174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6147 = distinct !DISubprogram(name: "BtlAct_SuperLaunchedUpHandler", scope: !383, file: !383, line: 3356, type: !171, scopeLine: 3356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6148, keyInstructions: true)
!6148 = !{!6149, !6150, !6151}
!6149 = !DILocalVariable(name: "chr", arg: 1, scope: !6147, file: !383, line: 3356, type: !11)
!6150 = !DILocalVariable(name: "phase", arg: 2, scope: !6147, file: !383, line: 3356, type: !5)
!6151 = !DILocalVariable(name: "slot", scope: !6147, file: !383, line: 3357, type: !5)
!6152 = !DILocation(line: 0, scope: !6147)
!6153 = !DILocation(line: 3357, column: 16, scope: !6147, atomGroup: 1, atomRank: 2)
!6154 = !DILocation(line: 3359, column: 15, scope: !6155, atomGroup: 2, atomRank: 1)
!6155 = distinct !DILexicalBlock(scope: !6147, file: !383, line: 3359, column: 9)
!6156 = !DILocation(line: 3360, column: 196, scope: !6157)
!6157 = distinct !DILexicalBlock(scope: !6155, file: !383, line: 3359, column: 21)
!6158 = !DILocation(line: 3360, column: 210, scope: !6157)
!6159 = !DILocation(line: 3360, column: 9, scope: !6157)
!6160 = !DILocation(line: 3362, column: 15, scope: !6161, atomGroup: 3, atomRank: 1)
!6161 = distinct !DILexicalBlock(scope: !6147, file: !383, line: 3362, column: 9)
!6162 = !DILocation(line: 3363, column: 13, scope: !6163)
!6163 = distinct !DILexicalBlock(scope: !6164, file: !383, line: 3363, column: 13)
!6164 = distinct !DILexicalBlock(scope: !6161, file: !383, line: 3362, column: 21)
!6165 = !DILocation(line: 3363, column: 13, scope: !6163, atomGroup: 4, atomRank: 2)
!6166 = !DILocation(line: 3363, column: 13, scope: !6163, atomGroup: 4, atomRank: 1)
!6167 = !DILocation(line: 3364, column: 13, scope: !6168)
!6168 = distinct !DILexicalBlock(scope: !6163, file: !383, line: 3363, column: 180)
!6169 = !DILocation(line: 3365, column: 9, scope: !6168)
!6170 = !DILocation(line: 3366, column: 9, scope: !6164)
!6171 = !DILocation(line: 3367, column: 9, scope: !6164)
!6172 = !DILocation(line: 3368, column: 9, scope: !6164)
!6173 = !DILocation(line: 3369, column: 9, scope: !6164)
!6174 = !DILocation(line: 3370, column: 9, scope: !6164)
!6175 = !DILocation(line: 3371, column: 9, scope: !6164)
!6176 = !DILocation(line: 3372, column: 5, scope: !6164)
!6177 = !DILocation(line: 3373, column: 1, scope: !6147, atomGroup: 5, atomRank: 1)
!6178 = !DISubprogram(name: "BtlMove_MoveVertical", scope: !383, file: !383, line: 1748, type: !162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6179 = distinct !DISubprogram(name: "BtlAct_ChangeRandomCharaHandler", scope: !383, file: !383, line: 3380, type: !171, scopeLine: 3380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6180, keyInstructions: true)
!6180 = !{!6181, !6182, !6183}
!6181 = !DILocalVariable(name: "chr", arg: 1, scope: !6179, file: !383, line: 3380, type: !11)
!6182 = !DILocalVariable(name: "phase", arg: 2, scope: !6179, file: !383, line: 3380, type: !5)
!6183 = !DILocalVariable(name: "step", scope: !6179, file: !383, line: 3381, type: !1412)
!6184 = !DILocation(line: 0, scope: !6179)
!6185 = !DILocation(line: 3381, column: 34, scope: !6179, atomGroup: 1, atomRank: 3)
!6186 = !DILocation(line: 3381, column: 33, scope: !6179, atomGroup: 1, atomRank: 2)
!6187 = !DILocation(line: 3383, column: 15, scope: !6188, atomGroup: 2, atomRank: 2)
!6188 = distinct !DILexicalBlock(scope: !6179, file: !383, line: 3383, column: 9)
!6189 = !DILocation(line: 3383, column: 15, scope: !6188, atomGroup: 2, atomRank: 1)
!6190 = !DILocation(line: 3384, column: 17, scope: !6191, atomGroup: 3, atomRank: 2)
!6191 = distinct !DILexicalBlock(scope: !6188, file: !383, line: 3383, column: 21)
!6192 = !DILocation(line: 3384, column: 9, scope: !6191, atomGroup: 3, atomRank: 1)
!6193 = !DILocation(line: 3386, column: 17, scope: !6194)
!6194 = distinct !DILexicalBlock(scope: !6191, file: !383, line: 3384, column: 24)
!6195 = !DILocation(line: 3387, column: 17, scope: !6194)
!6196 = !DILocation(line: 3388, column: 45, scope: !6194)
!6197 = !DILocation(line: 3388, column: 63, scope: !6194)
!6198 = !DILocation(line: 3388, column: 80, scope: !6194)
!6199 = !DILocation(line: 3388, column: 99, scope: !6194)
!6200 = !DILocation(line: 3389, column: 50, scope: !6194)
!6201 = !DILocation(line: 3389, column: 67, scope: !6194)
!6202 = !DILocation(line: 3389, column: 84, scope: !6194)
!6203 = !DILocation(line: 3388, column: 17, scope: !6194)
!6204 = !DILocation(line: 3390, column: 17, scope: !6194)
!6205 = !DILocation(line: 3390, column: 17, scope: !6194, atomGroup: 4, atomRank: 2)
!6206 = !DILocation(line: 3390, column: 17, scope: !6194, atomGroup: 4, atomRank: 1)
!6207 = !DILocation(line: 3391, column: 17, scope: !6194, atomGroup: 5, atomRank: 1)
!6208 = !DILocation(line: 3393, column: 48, scope: !6209)
!6209 = distinct !DILexicalBlock(scope: !6194, file: !383, line: 3393, column: 21)
!6210 = !DILocation(line: 3393, column: 21, scope: !6209)
!6211 = !DILocation(line: 3393, column: 21, scope: !6209, atomGroup: 6, atomRank: 2)
!6212 = !DILocation(line: 3393, column: 21, scope: !6209, atomGroup: 6, atomRank: 1)
!6213 = !DILocation(line: 3394, column: 45, scope: !6214)
!6214 = distinct !DILexicalBlock(scope: !6209, file: !383, line: 3393, column: 57)
!6215 = !DILocation(line: 3394, column: 21, scope: !6214)
!6216 = !DILocation(line: 3395, column: 21, scope: !6214)
!6217 = !DILocation(line: 3396, column: 21, scope: !6214)
!6218 = !DILocation(line: 3396, column: 21, scope: !6214, atomGroup: 7, atomRank: 2)
!6219 = !DILocation(line: 3396, column: 21, scope: !6214, atomGroup: 7, atomRank: 1)
!6220 = !DILocation(line: 3397, column: 17, scope: !6214)
!6221 = !DILocation(line: 3400, column: 40, scope: !6194)
!6222 = !DILocation(line: 3400, column: 17, scope: !6194)
!6223 = !DILocation(line: 3401, column: 17, scope: !6194)
!6224 = !DILocation(line: 3402, column: 17, scope: !6194)
!6225 = !DILocation(line: 3403, column: 17, scope: !6194)
!6226 = !DILocation(line: 3404, column: 17, scope: !6194, atomGroup: 9, atomRank: 1)
!6227 = !DILocation(line: 3406, column: 9, scope: !6191)
!6228 = !DILocation(line: 3407, column: 9, scope: !6191)
!6229 = !DILocation(line: 3408, column: 9, scope: !6191)
!6230 = !DILocation(line: 3409, column: 9, scope: !6191)
!6231 = !DILocation(line: 3410, column: 9, scope: !6191)
!6232 = !DILocation(line: 3411, column: 9, scope: !6191)
!6233 = !DILocation(line: 3412, column: 9, scope: !6191)
!6234 = !DILocation(line: 3413, column: 9, scope: !6191)
!6235 = !DILocation(line: 3414, column: 9, scope: !6191)
!6236 = !DILocation(line: 3415, column: 9, scope: !6191)
!6237 = !DILocation(line: 3416, column: 9, scope: !6191)
!6238 = !DILocation(line: 3417, column: 9, scope: !6191)
!6239 = !DILocation(line: 3418, column: 5, scope: !6191)
!6240 = !DILocation(line: 3419, column: 1, scope: !6179, atomGroup: 10, atomRank: 1)
!6241 = distinct !DISubprogram(name: "BtlActThrow_SetupDamage", scope: !383, file: !383, line: 3427, type: !168, scopeLine: 3427, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6242, keyInstructions: true)
!6242 = !{!6243, !6244, !6245, !6246, !6247, !6248, !6249, !6250, !6251, !6252, !6253, !6254}
!6243 = !DILocalVariable(name: "chr", arg: 1, scope: !6241, file: !383, line: 3427, type: !11)
!6244 = !DILocalVariable(name: "extraHit", arg: 2, scope: !6241, file: !383, line: 3427, type: !5)
!6245 = !DILocalVariable(name: "obj", scope: !6241, file: !383, line: 3428, type: !344)
!6246 = !DILocalVariable(name: "damage", scope: !6241, file: !383, line: 3429, type: !5)
!6247 = !DILocalVariable(name: "rem", scope: !6241, file: !383, line: 3430, type: !5)
!6248 = !DILocalVariable(name: "immune", scope: !6241, file: !383, line: 3431, type: !5)
!6249 = !DILocalVariable(name: "drainKi", scope: !6241, file: !383, line: 3432, type: !5)
!6250 = !DILocalVariable(name: "drainHealth", scope: !6241, file: !383, line: 3433, type: !5)
!6251 = !DILocalVariable(name: "from", scope: !6241, file: !383, line: 3434, type: !5)
!6252 = !DILocalVariable(name: "to", scope: !6241, file: !383, line: 3435, type: !5)
!6253 = !DILocalVariable(name: "span", scope: !6241, file: !383, line: 3436, type: !5)
!6254 = !DILocalVariable(name: "up", scope: !6255, file: !383, line: 3452, type: !5)
!6255 = distinct !DILexicalBlock(scope: !6256, file: !383, line: 3451, column: 14)
!6256 = distinct !DILexicalBlock(scope: !6241, file: !383, line: 3451, column: 9)
!6257 = !DILocation(line: 0, scope: !6241)
!6258 = !DILocation(line: 3428, column: 36, scope: !6241, atomGroup: 1, atomRank: 2)
!6259 = !DILocation(line: 3438, column: 233, scope: !6241)
!6260 = !DILocation(line: 3438, column: 23, scope: !6241, atomGroup: 2, atomRank: 2)
!6261 = !DILocation(line: 3438, column: 10, scope: !6241)
!6262 = !DILocation(line: 3438, column: 16, scope: !6241)
!6263 = !DILocation(line: 3439, column: 9, scope: !6264, atomGroup: 3, atomRank: 2)
!6264 = distinct !DILexicalBlock(scope: !6241, file: !383, line: 3439, column: 9)
!6265 = !DILocation(line: 3439, column: 9, scope: !6264, atomGroup: 3, atomRank: 1)
!6266 = !DILocation(line: 3442, column: 14, scope: !6241, atomGroup: 5, atomRank: 2)
!6267 = !DILocation(line: 3443, column: 21, scope: !6241, atomGroup: 6, atomRank: 1)
!6268 = !DILocation(line: 3444, column: 16, scope: !6241)
!6269 = !DILocation(line: 3444, column: 22, scope: !6241, atomGroup: 7, atomRank: 1)
!6270 = !DILocation(line: 3445, column: 46, scope: !6241)
!6271 = !DILocation(line: 3445, column: 51, scope: !6241)
!6272 = !DILocation(line: 3445, column: 32, scope: !6241, atomGroup: 8, atomRank: 2)
!6273 = !DILocation(line: 3445, column: 16, scope: !6241)
!6274 = !DILocation(line: 3445, column: 23, scope: !6241, atomGroup: 8, atomRank: 1)
!6275 = !DILocation(line: 3446, column: 16, scope: !6241)
!6276 = !DILocation(line: 3447, column: 16, scope: !6277, atomGroup: 10, atomRank: 2)
!6277 = distinct !DILexicalBlock(scope: !6241, file: !383, line: 3447, column: 9)
!6278 = !DILocation(line: 3447, column: 16, scope: !6277, atomGroup: 10, atomRank: 1)
!6279 = !DILocation(line: 3450, column: 29, scope: !6241, atomGroup: 12, atomRank: 2)
!6280 = !DILocation(line: 3451, column: 9, scope: !6256, atomGroup: 13, atomRank: 2)
!6281 = !DILocation(line: 3451, column: 9, scope: !6256, atomGroup: 13, atomRank: 1)
!6282 = !DILocation(line: 3452, column: 36, scope: !6255)
!6283 = !DILocation(line: 3452, column: 42, scope: !6255, atomGroup: 14, atomRank: 2)
!6284 = !DILocation(line: 0, scope: !6255)
!6285 = !DILocation(line: 3454, column: 13, scope: !6286)
!6286 = distinct !DILexicalBlock(scope: !6255, file: !383, line: 3454, column: 13)
!6287 = !DILocation(line: 3454, column: 29, scope: !6286)
!6288 = !DILocation(line: 3454, column: 27, scope: !6286)
!6289 = !DILocation(line: 3454, column: 47, scope: !6286)
!6290 = !DILocation(line: 3454, column: 45, scope: !6286, atomGroup: 15, atomRank: 2)
!6291 = !DILocation(line: 3454, column: 45, scope: !6286, atomGroup: 15, atomRank: 1)
!6292 = !DILocation(line: 3455, column: 31, scope: !6293, atomGroup: 16, atomRank: 1)
!6293 = distinct !DILexicalBlock(scope: !6286, file: !383, line: 3454, column: 64)
!6294 = !DILocation(line: 3456, column: 9, scope: !6293)
!6295 = !DILocation(line: 3458, column: 16, scope: !6241)
!6296 = !DILocation(line: 3458, column: 22, scope: !6241, atomGroup: 17, atomRank: 1)
!6297 = !DILocation(line: 3459, column: 16, scope: !6241)
!6298 = !DILocation(line: 3459, column: 28, scope: !6241, atomGroup: 18, atomRank: 1)
!6299 = !DILocation(line: 3460, column: 16, scope: !6241)
!6300 = !DILocation(line: 3460, column: 32, scope: !6241, atomGroup: 19, atomRank: 1)
!6301 = !DILocation(line: 3461, column: 16, scope: !6241)
!6302 = !DILocation(line: 3461, column: 22, scope: !6241, atomGroup: 20, atomRank: 1)
!6303 = !DILocation(line: 3462, column: 16, scope: !6241)
!6304 = !DILocation(line: 3462, column: 24, scope: !6241, atomGroup: 21, atomRank: 1)
!6305 = !DILocation(line: 3463, column: 16, scope: !6241)
!6306 = !DILocation(line: 3463, column: 28, scope: !6241, atomGroup: 22, atomRank: 1)
!6307 = !DILocation(line: 3464, column: 16, scope: !6241)
!6308 = !DILocation(line: 3464, column: 26, scope: !6241, atomGroup: 23, atomRank: 1)
!6309 = !DILocation(line: 3465, column: 16, scope: !6241)
!6310 = !DILocation(line: 3465, column: 24, scope: !6241, atomGroup: 24, atomRank: 1)
!6311 = !DILocation(line: 3466, column: 14, scope: !6241)
!6312 = !DILocation(line: 3466, column: 165, scope: !6241, atomGroup: 25, atomRank: 2)
!6313 = !DILocation(line: 3467, column: 10, scope: !6314, atomGroup: 26, atomRank: 2)
!6314 = distinct !DILexicalBlock(scope: !6241, file: !383, line: 3467, column: 9)
!6315 = !DILocation(line: 3467, column: 9, scope: !6314, atomGroup: 26, atomRank: 1)
!6316 = !DILocation(line: 3468, column: 23, scope: !6317, atomGroup: 27, atomRank: 2)
!6317 = distinct !DILexicalBlock(scope: !6314, file: !383, line: 3467, column: 18)
!6318 = !DILocation(line: 3469, column: 19, scope: !6317, atomGroup: 28, atomRank: 2)
!6319 = !DILocation(line: 3470, column: 25, scope: !6320, atomGroup: 29, atomRank: 2)
!6320 = distinct !DILexicalBlock(scope: !6317, file: !383, line: 3470, column: 13)
!6321 = !DILocation(line: 3470, column: 29, scope: !6320, atomGroup: 29, atomRank: 1)
!6322 = !DILocation(line: 3471, column: 20, scope: !6323, atomGroup: 31, atomRank: 2)
!6323 = distinct !DILexicalBlock(scope: !6320, file: !383, line: 3470, column: 45)
!6324 = !DILocation(line: 3472, column: 18, scope: !6323, atomGroup: 32, atomRank: 2)
!6325 = !DILocation(line: 3473, column: 24, scope: !6323)
!6326 = !DILocation(line: 3473, column: 32, scope: !6323, atomGroup: 33, atomRank: 2)
!6327 = !DILocation(line: 3474, column: 22, scope: !6328, atomGroup: 34, atomRank: 1)
!6328 = distinct !DILexicalBlock(scope: !6323, file: !383, line: 3474, column: 17)
!6329 = !DILocation(line: 3477, column: 30, scope: !6323, atomGroup: 36, atomRank: 1)
!6330 = !DILocation(line: 3478, column: 36, scope: !6323, atomGroup: 37, atomRank: 1)
!6331 = !DILocation(line: 3479, column: 54, scope: !6323)
!6332 = !DILocation(line: 3479, column: 61, scope: !6323, atomGroup: 38, atomRank: 2)
!6333 = !DILocation(line: 3479, column: 40, scope: !6323, atomGroup: 38, atomRank: 1)
!6334 = !DILocation(line: 3480, column: 30, scope: !6323, atomGroup: 39, atomRank: 1)
!6335 = !DILocation(line: 3481, column: 32, scope: !6323, atomGroup: 40, atomRank: 1)
!6336 = !DILocation(line: 3482, column: 46, scope: !6323)
!6337 = !DILocation(line: 3482, column: 53, scope: !6323, atomGroup: 41, atomRank: 2)
!6338 = !DILocation(line: 3482, column: 36, scope: !6323, atomGroup: 41, atomRank: 1)
!6339 = !DILocation(line: 3483, column: 34, scope: !6323, atomGroup: 42, atomRank: 1)
!6340 = !DILocation(line: 3484, column: 32, scope: !6323, atomGroup: 43, atomRank: 1)
!6341 = !DILocation(line: 3485, column: 9, scope: !6323)
!6342 = !DILocation(line: 3487, column: 1, scope: !6241, atomGroup: 44, atomRank: 1)
!6343 = !DISubprogram(name: "BtlAtk_GetDamage", scope: !383, file: !383, line: 1767, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6344 = !DISubprogram(name: "BtlAtk_GetThrowParamC", scope: !383, file: !383, line: 1768, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6345 = !DISubprogram(name: "BtlAtk_GetThrowParamE", scope: !383, file: !383, line: 1769, type: !9, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6346 = distinct !DISubprogram(name: "BtlActThrow_TurnByRootYaw", scope: !383, file: !383, line: 3490, type: !174, scopeLine: 3490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6347, keyInstructions: true)
!6347 = !{!6348, !6349, !6350, !6351, !6359, !6360, !6361, !6362, !6363, !6370, !6372, !6374, !6375}
!6348 = !DILocalVariable(name: "chr", arg: 1, scope: !6346, file: !383, line: 3490, type: !11)
!6349 = !DILocalVariable(name: "anim", scope: !6346, file: !383, line: 3491, type: !353)
!6350 = !DILocalVariable(name: "track", scope: !6346, file: !383, line: 3492, type: !371)
!6351 = !DILocalVariable(name: "q", scope: !6346, file: !383, line: 3493, type: !6352)
!6352 = !DIDerivedType(tag: DW_TAG_typedef, name: "Quat", file: !185, line: 21, baseType: !6353)
!6353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Quat", file: !185, line: 16, size: 128, elements: !6354)
!6354 = !{!6355, !6356, !6357, !6358}
!6355 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6353, file: !185, line: 17, baseType: !100, size: 32)
!6356 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6353, file: !185, line: 18, baseType: !100, size: 32, offset: 32)
!6357 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !6353, file: !185, line: 19, baseType: !100, size: 32, offset: 64)
!6358 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !6353, file: !185, line: 20, baseType: !100, size: 32, offset: 96)
!6359 = !DILocalVariable(name: "euler", scope: !6346, file: !383, line: 3494, type: !184)
!6360 = !DILocalVariable(name: "yaw", scope: !6346, file: !383, line: 3495, type: !99)
!6361 = !DILocalVariable(name: "count", scope: !6346, file: !383, line: 3496, type: !5)
!6362 = !DILocalVariable(name: "packed", scope: !6346, file: !383, line: 3497, type: !368)
!6363 = !DILocalVariable(name: "key", scope: !6364, file: !383, line: 3506, type: !379)
!6364 = distinct !DILexicalBlock(scope: !6365, file: !383, line: 3505, column: 42)
!6365 = distinct !DILexicalBlock(scope: !6366, file: !383, line: 3505, column: 17)
!6366 = distinct !DILexicalBlock(scope: !6367, file: !383, line: 3504, column: 24)
!6367 = distinct !DILexicalBlock(scope: !6368, file: !383, line: 3504, column: 13)
!6368 = distinct !DILexicalBlock(scope: !6369, file: !383, line: 3500, column: 44)
!6369 = distinct !DILexicalBlock(scope: !6346, file: !383, line: 3500, column: 9)
!6370 = !DILocalVariable(name: "key", scope: !6371, file: !383, line: 3510, type: !379)
!6371 = distinct !DILexicalBlock(scope: !6365, file: !383, line: 3509, column: 20)
!6372 = !DILocalVariable(name: "__r2l156", scope: !6373, file: !383, line: 3518, type: !100)
!6373 = distinct !DILexicalBlock(scope: !6368, file: !383, line: 3518, column: 10)
!6374 = !DILocalVariable(name: "__r2l157", scope: !6373, file: !383, line: 3518, type: !99)
!6375 = !DILocalVariable(name: "__r2l158", scope: !6373, file: !383, line: 3518, type: !11)
!6376 = distinct !DIAssignID()
!6377 = !DILocation(line: 0, scope: !6346)
!6378 = distinct !DIAssignID()
!6379 = !DILocation(line: 3493, column: 5, scope: !6346)
!6380 = !DILocation(line: 3494, column: 5, scope: !6346)
!6381 = !DILocation(line: 3499, column: 12, scope: !6346)
!6382 = !DILocation(line: 3499, column: 194, scope: !6346)
!6383 = !DILocation(line: 3499, column: 194, scope: !6346, atomGroup: 1, atomRank: 2)
!6384 = !DILocation(line: 3500, column: 14, scope: !6369, atomGroup: 2, atomRank: 2)
!6385 = !DILocation(line: 3500, column: 19, scope: !6369, atomGroup: 2, atomRank: 1)
!6386 = !DILocation(line: 3500, column: 28, scope: !6369)
!6387 = !DILocation(line: 3500, column: 38, scope: !6369, atomGroup: 3, atomRank: 2)
!6388 = !DILocation(line: 3500, column: 19, scope: !6369, atomGroup: 3, atomRank: 1)
!6389 = !DILocation(line: 3500, column: 22, scope: !6369)
!6390 = !DILocation(line: 3502, column: 75, scope: !6368, atomGroup: 5, atomRank: 2)
!6391 = !DILocation(line: 3503, column: 24, scope: !6368)
!6392 = !DILocation(line: 3503, column: 24, scope: !6368, atomGroup: 6, atomRank: 3)
!6393 = !DILocation(line: 3504, column: 19, scope: !6367, atomGroup: 7, atomRank: 2)
!6394 = !DILocation(line: 3504, column: 19, scope: !6367, atomGroup: 7, atomRank: 1)
!6395 = !DILocation(line: 3505, column: 30, scope: !6365)
!6396 = !DILocation(line: 3505, column: 36, scope: !6365)
!6397 = !DILocation(line: 3505, column: 17, scope: !6365, atomGroup: 8, atomRank: 2)
!6398 = !DILocation(line: 0, scope: !6365)
!6399 = !DILocation(line: 3514, column: 13, scope: !6366)
!6400 = !DILocation(line: 3515, column: 13, scope: !6366)
!6401 = !DILocation(line: 3516, column: 25, scope: !6366)
!6402 = !DILocation(line: 3516, column: 25, scope: !6366, atomGroup: 13, atomRank: 2)
!6403 = !DILocation(line: 3517, column: 9, scope: !6366)
!6404 = !DILocation(line: 0, scope: !6368)
!6405 = !DILocation(line: 0, scope: !6373)
!6406 = !DILocation(line: 3518, column: 87, scope: !6373)
!6407 = !DILocation(line: 3518, column: 271, scope: !6373)
!6408 = !DILocation(line: 3518, column: 275, scope: !6373)
!6409 = !DILocation(line: 3518, column: 69, scope: !6373, atomGroup: 15, atomRank: 2)
!6410 = !DILocation(line: 3518, column: 314, scope: !6373)
!6411 = !DILocation(line: 3519, column: 5, scope: !6368)
!6412 = !DILocation(line: 3520, column: 1, scope: !6346)
!6413 = !DILocation(line: 3520, column: 1, scope: !6346, atomGroup: 17, atomRank: 1)
!6414 = !DISubprogram(name: "Quat_Unpack", scope: !185, file: !185, line: 45, type: !6415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6415 = !DISubroutineType(types: !6416)
!6416 = !{null, !6417, !368}
!6417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6352, size: 64)
!6418 = !DISubprogram(name: "Quat_ToEuler", scope: !185, file: !185, line: 49, type: !6419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6419 = !DISubroutineType(types: !6420)
!6420 = !{null, !553, !6417}

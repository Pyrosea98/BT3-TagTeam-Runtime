; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.anon = type { %struct.Vec4, %struct.Vec4, i32, i32 }
%struct.Quat = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.BtlCtlPathPoint = type { float, float, float, [36 x i8] }

@D_002EC2A0 = external global %struct.Vec4, align 4
@.str = private unnamed_addr constant [17 x i8] c"local_cinematics\00", align 1, !dbg !0
@sLocalCinematic = internal global [16 x %struct.anon] zeroinitializer, align 16, !dbg !7
@sLocalPlacementPending = internal unnamed_addr global [16 x i8] zeroinitializer, align 16, !dbg !193
@gGsFrame = external local_unnamed_addr global i32, align 4
@sLocalPlacementFrame = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !190
@sLocalPlacementShift = internal global [16 x %struct.Vec4] zeroinitializer, align 16, !dbg !187
@BtlChar_PlaceRelative.trace = internal unnamed_addr global i32 -1, align 4, !dbg !26
@.str.1 = private unnamed_addr constant [29 x i8] c"BT3_CINEMATIC_POSITION_TRACE\00", align 1, !dbg !165
@.str.2 = private unnamed_addr constant [16 x i8] c"relative before\00", align 1, !dbg !170
@.str.3 = private unnamed_addr constant [30 x i8] c"relative destination xyz bits\00", align 1, !dbg !175
@gBtlChars = external local_unnamed_addr global i32, align 4
@gPortClash = external local_unnamed_addr global [2 x i32], align 4
@sGrabPartner = internal unnamed_addr global [16 x i8] zeroinitializer, align 16, !dbg !196
@sGrabInterrupted = internal unnamed_addr global [16 x i8] zeroinitializer, align 16, !dbg !198
@.str.4 = private unnamed_addr constant [30 x i8] c"case06 bypass stage placement\00", align 1, !dbg !180
@.str.5 = private unnamed_addr constant [33 x i8] c"red ribbon dragon fist placement\00", align 1, !dbg !182
@.str.6 = private unnamed_addr constant [41 x i8] c"local cinematic anchor frame caster step\00", align 1, !dbg !200

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ObjToPose(ptr noundef %0) local_unnamed_addr #0 !dbg !220 {
  %2 = alloca %struct.Quat, align 4, !DIAssignID !320
    #dbg_assign(i1 poison, !316, !DIExpression(), !320, ptr %2, !DIExpression(), !321)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !322
    #dbg_assign(i1 poison, !317, !DIExpression(), !322, ptr %3, !DIExpression(), !323)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !324
    #dbg_assign(i1 poison, !319, !DIExpression(), !324, ptr %4, !DIExpression(), !323)
    #dbg_value(ptr %0, !222, !DIExpression(), !321)
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !325
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !326
    #dbg_value(ptr addrspace(271) %6, !223, !DIExpression(), !321)
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !327
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !328
    #dbg_value(ptr addrspace(271) %8, !292, !DIExpression(), !321)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !329
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !330
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !330
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !331
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !332
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef %7, ptr noundef %10) #7, !dbg !333
  call void @Port_GiantRootPosition(ptr noundef %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #7, !dbg !334
  call void @Vec4_Sub(ptr noundef %7, ptr noundef nonnull %4, ptr noundef %10) #7, !dbg !335
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !336
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !336
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !337
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !338
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2400, !dbg !339
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !340
  call void @Vec4_Copy(ptr noundef %12, ptr noundef %14) #7, !dbg !341
  %15 = call ptr @BtlObj_GetNode(ptr noundef %5, i32 noundef 0) #7, !dbg !342
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !343
    #dbg_value(ptr addrspace(271) %16, !294, !DIExpression(), !321)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !344
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !346
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !346
  br i1 %17, label %27, label %20, !dbg !347

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 144, !dbg !348
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !350
  call void @Vec4_Copy(ptr noundef %19, ptr noundef %22) #7, !dbg !351
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 160, !dbg !352
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !353
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %24) #7, !dbg !354
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !355
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !356
  call void @Quat_ToEuler(ptr noundef %26, ptr noundef nonnull %2) #7, !dbg !357
  br label %30, !dbg !358

27:                                               ; preds = %1
  call void @Vec4_SetZeroW1(ptr noundef %19) #7, !dbg !359
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !361
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !362
  call void @Vec4_SetZero(ptr noundef %29) #7, !dbg !363
  br label %30

30:                                               ; preds = %27, %20
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !364
  ret void, !dbg !365
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !370 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !374 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local void @Port_GiantRootPosition(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !384 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !385 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !388 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !392 dso_local void @Quat_ToEuler(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PoseToObj(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !400 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !412
    #dbg_assign(i1 poison, !406, !DIExpression(), !412, ptr %3, !DIExpression(), !413)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !414
    #dbg_assign(i1 poison, !407, !DIExpression(), !414, ptr %4, !DIExpression(), !413)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !415
    #dbg_assign(i1 poison, !408, !DIExpression(), !415, ptr %5, !DIExpression(), !413)
    #dbg_value(ptr %0, !404, !DIExpression(), !413)
    #dbg_value(i32 %1, !405, !DIExpression(), !413)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !416
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !417
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !418
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !419
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !420
    #dbg_value(ptr addrspace(271) %7, !409, !DIExpression(), !413)
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !421
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !422
    #dbg_value(ptr addrspace(271) %9, !410, !DIExpression(), !413)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2384, !dbg !423
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !424
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %11) #7, !dbg !425
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !426
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !427
  call void @Vec4_Add(ptr noundef %11, ptr noundef %8, ptr noundef %13) #7, !dbg !428
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2400, !dbg !429
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !430
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !431
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !432
  call void @Vec4_Copy(ptr noundef %15, ptr noundef %17) #7, !dbg !433
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2440, !dbg !434
  %19 = load float, ptr %18, align 4, !dbg !435
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2592, !dbg !436
  store float %19, ptr addrspace(271) %20, align 4, !dbg !437
  %21 = call float @Port_GiantScale(ptr noundef %6) #7, !dbg !438
  %22 = load float, ptr addrspace(271) %20, align 4, !dbg !440
  %23 = fmul float %21, %22, !dbg !441
  store float %23, ptr addrspace(271) %20, align 4, !dbg !442
  %24 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 43) #7, !dbg !443
  %25 = icmp ne i32 %24, 0, !dbg !445
    #dbg_value(i1 %25, !411, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !413)
  %26 = icmp ne i32 %1, 0, !dbg !446
  %27 = select i1 %26, i1 %25, i1 false, !dbg !448
    #dbg_value(i1 %27, !411, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !413)
  br i1 %27, label %37, label %28, !dbg !450

28:                                               ; preds = %2
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #7, !dbg !451
  call void @Mtx_RotateY(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef 0x400921FB40000000) #7, !dbg !453
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2404, !dbg !454
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !454
  call void @Mtx_RotateY(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %30) #7, !dbg !455
  %31 = load float, ptr addrspace(271) %14, align 4, !dbg !456
  call void @Mtx_RotateX(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %31) #7, !dbg !457
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2408, !dbg !458
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !458
  call void @Mtx_RotateZ(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %33) #7, !dbg !459
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !460
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !461
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef %35) #7, !dbg !462
  %36 = load float, ptr addrspace(271) %20, align 4, !dbg !463
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %36) #7, !dbg !464
  call void @Vec4_Sub(ptr noundef %11, ptr noundef %11, ptr noundef nonnull %5) #7, !dbg !465
  br label %37, !dbg !466

37:                                               ; preds = %28, %2
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %11, ptr noundef nonnull %3) #7, !dbg !467
  %38 = call float @Vec3_Length(ptr noundef nonnull %4) #7, !dbg !468
  %39 = fcmp olt float %38, 0x3F50624DC0000000, !dbg !470
  br i1 %39, label %40, label %41, !dbg !471

40:                                               ; preds = %37
  call void @Vec4_Copy(ptr noundef %11, ptr noundef nonnull %3) #7, !dbg !472
  br label %41, !dbg !474

41:                                               ; preds = %40, %37
  call void @BtlObjXf_Update(ptr noundef %6) #7, !dbg !475
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !476
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !476
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !476
  ret void, !dbg !477
}

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local float @Port_GiantScale(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !484 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !491 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !492 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !493 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !496 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !499 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !502 dso_local void @BtlObjXf_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ApplyRootYaw(ptr noundef %0) local_unnamed_addr #0 !dbg !505 {
    #dbg_value(ptr %0, !507, !DIExpression(), !512)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !513
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !514
    #dbg_value(ptr addrspace(271) %3, !508, !DIExpression(), !512)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 51) #7, !dbg !515
  %5 = icmp eq i32 %4, 0, !dbg !516
  br i1 %5, label %21, label %6, !dbg !517

6:                                                ; preds = %1
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 148) #7, !dbg !518
  %8 = icmp eq i32 %7, 0, !dbg !519
  br i1 %8, label %9, label %21, !dbg !520

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !521
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !522
    #dbg_value(float %11, !509, !DIExpression(), !523)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !524
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !524
  %14 = fadd float %11, %13, !dbg !525
  %15 = tail call float @BtlUtil_WrapAngle(float noundef %14) #7, !dbg !526
  store float %15, ptr addrspace(271) %12, align 4, !dbg !527
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !528
  store float %15, ptr addrspace(271) %16, align 4, !dbg !529
  %17 = tail call float @Mathf_Cos(float noundef %11) #7, !dbg !530
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !531
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !532
  %20 = fmul float %17, %19, !dbg !533
  store float %20, ptr addrspace(271) %18, align 4, !dbg !534
  br label %21, !dbg !535

21:                                               ; preds = %9, %6, %1
  ret void, !dbg !536
}

; Function Attrs: noimplicitfloat
declare !dbg !537 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !540 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateLean(ptr noundef %0) local_unnamed_addr #0 !dbg !542 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !548
    #dbg_assign(i1 poison, !547, !DIExpression(), !548, ptr %2, !DIExpression(), !549)
    #dbg_value(ptr %0, !544, !DIExpression(), !549)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !550
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !551
    #dbg_value(ptr addrspace(271) %4, !545, !DIExpression(), !549)
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !552
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !553
    #dbg_value(ptr addrspace(271) %6, !546, !DIExpression(), !549)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !554
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !555
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !555
  %9 = fneg float %8, !dbg !556
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !557
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !557
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %9, float noundef 0.000000e+00, float noundef %11, float noundef 0.000000e+00) #7, !dbg !558
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3360, !dbg !559
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !560
  call void @Quat_FromEuler(ptr noundef %13, ptr noundef nonnull %2) #7, !dbg !561
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !562
  ret void, !dbg !563
}

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local void @Quat_FromEuler(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_Place(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !570 {
    #dbg_value(ptr %0, !574, !DIExpression(), !580)
    #dbg_value(ptr %1, !575, !DIExpression(), !580)
    #dbg_value(ptr %2, !576, !DIExpression(), !580)
    #dbg_value(i32 %3, !577, !DIExpression(), !580)
  %5 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !581
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !582
    #dbg_value(ptr addrspace(271) %6, !578, !DIExpression(), !580)
  %7 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !583
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !584
    #dbg_value(ptr addrspace(271) %8, !579, !DIExpression(), !580)
  tail call void @Vec4_Copy(ptr noundef %5, ptr noundef %1) #7, !dbg !585
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !586
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !587
  tail call void @Vec4_Copy(ptr noundef %10, ptr noundef %2) #7, !dbg !588
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !589
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !590
  tail call void @Vec4_Copy(ptr noundef %12, ptr noundef nonnull @D_002EC2A0) #7, !dbg !591
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !592
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !593
  tail call void @Vec4_Copy(ptr noundef %14, ptr noundef nonnull @D_002EC2A0) #7, !dbg !594
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !595
  %16 = load float, ptr %15, align 4, !dbg !596
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148, !dbg !597
  store float %16, ptr addrspace(271) %17, align 4, !dbg !598
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !599
  store float 0.000000e+00, ptr addrspace(271) %18, align 4, !dbg !600
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !601
  store float 0.000000e+00, ptr addrspace(271) %19, align 4, !dbg !602
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 156, !dbg !603
  store float 0.000000e+00, ptr addrspace(271) %20, align 4, !dbg !604
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2384, !dbg !605
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !606
  tail call void @Vec4_Copy(ptr noundef %22, ptr noundef %1) #7, !dbg !607
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2416, !dbg !608
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !609
  tail call void @Vec4_Copy(ptr noundef %24, ptr noundef %1) #7, !dbg !610
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2400, !dbg !611
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !612
  tail call void @Vec4_Copy(ptr noundef %26, ptr noundef %2) #7, !dbg !613
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2596, !dbg !614
  store i32 %3, ptr addrspace(271) %27, align 4, !dbg !615
  %28 = load float, ptr %1, align 4, !dbg !616
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 1056, !dbg !617
  store float %28, ptr %29, align 4, !dbg !618
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !619
  %31 = load float, ptr %30, align 4, !dbg !619
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !620
  %33 = load i32, ptr %32, align 4, !dbg !620
  %34 = tail call float @BtlCharApi_GetHeight(i32 noundef %33) #7, !dbg !621
  %35 = fsub float %31, %34, !dbg !622
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 1060, !dbg !623
  store float %35, ptr %36, align 4, !dbg !624
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !625
  %38 = load float, ptr %37, align 4, !dbg !626
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 1064, !dbg !627
  store float %38, ptr %39, align 4, !dbg !628
  %40 = load float, ptr %15, align 4, !dbg !629
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !630
  store float %40, ptr %41, align 4, !dbg !631
  %42 = tail call float @Mathf_Sin(float noundef %40) #7, !dbg !632
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !633
  store float %42, ptr addrspace(271) %43, align 4, !dbg !634
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !635
  store float 0.000000e+00, ptr addrspace(271) %44, align 4, !dbg !636
  %45 = load float, ptr %15, align 4, !dbg !637
  %46 = tail call float @Mathf_Cos(float noundef %45) #7, !dbg !638
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 136, !dbg !639
  store float %46, ptr addrspace(271) %47, align 4, !dbg !640
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 140, !dbg !641
  store float 0.000000e+00, ptr addrspace(271) %48, align 4, !dbg !642
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #7, !dbg !643
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #7, !dbg !644
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #7, !dbg !645
  tail call void @BtlObjBody_Reset(ptr noundef %7) #7, !dbg !646
  ret void, !dbg !647
}

; Function Attrs: noimplicitfloat
declare !dbg !648 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !651 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !652 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local void @BtlObjBody_Reset(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceAtStart(ptr noundef %0) local_unnamed_addr #0 !dbg !654 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !664
    #dbg_assign(i1 poison, !657, !DIExpression(), !664, ptr %2, !DIExpression(), !665)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !666
    #dbg_assign(i1 poison, !658, !DIExpression(), !666, ptr %3, !DIExpression(), !665)
    #dbg_value(ptr %0, !656, !DIExpression(), !665)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !667
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !668
  %4 = load i32, ptr %0, align 4, !dbg !669
  %5 = call i32 @BtlStage_GetStartPlace(i32 noundef %4, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef 0) #7, !dbg !670
    #dbg_value(i32 %5, !659, !DIExpression(), !671)
    #dbg_value(ptr %3, !661, !DIExpression(), !671)
    #dbg_value(ptr %2, !662, !DIExpression(), !671)
    #dbg_value(ptr %0, !663, !DIExpression(), !671)
  call void @BtlChar_Place(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef %5) #9, !dbg !672
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !673
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !673
  ret void, !dbg !674
}

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local i32 @BtlStage_GetStartPlace(i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceRestart(ptr noundef %0) local_unnamed_addr #0 !dbg !678 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !690
    #dbg_assign(i1 poison, !681, !DIExpression(), !690, ptr %2, !DIExpression(), !691)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !692
    #dbg_assign(i1 poison, !682, !DIExpression(), !692, ptr %3, !DIExpression(), !691)
    #dbg_value(ptr %0, !680, !DIExpression(), !691)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !693
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !694
  %4 = load i32, ptr %0, align 4, !dbg !695
  %5 = tail call i32 @Port_TeamShotVisibility(i32 noundef %4) #7, !dbg !697
  %6 = icmp eq i32 %5, 1, !dbg !698
  br i1 %6, label %13, label %7, !dbg !699

7:                                                ; preds = %1
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 243) #7, !dbg !700
  %9 = icmp eq i32 %8, 0, !dbg !701
  br i1 %9, label %13, label %10, !dbg !702

10:                                               ; preds = %7
  %11 = load i32, ptr %0, align 4, !dbg !703
  %12 = call i32 @BtlStage_GetStartPlace(i32 noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef 1) #7, !dbg !704
    #dbg_value(i32 %12, !683, !DIExpression(), !705)
    #dbg_value(ptr %3, !687, !DIExpression(), !705)
    #dbg_value(ptr %2, !688, !DIExpression(), !705)
    #dbg_value(ptr %0, !689, !DIExpression(), !705)
  call void @BtlChar_Place(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef %12) #9, !dbg !706
  br label %13, !dbg !707

13:                                               ; preds = %7, %10, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !708
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !708
  ret void, !dbg !709
}

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local i32 @Port_TeamShotVisibility(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceCenter(ptr noundef %0) local_unnamed_addr #0 !dbg !713 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !725
    #dbg_assign(i1 poison, !716, !DIExpression(), !725, ptr %2, !DIExpression(), !726)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !727
    #dbg_assign(i1 poison, !717, !DIExpression(), !727, ptr %3, !DIExpression(), !726)
    #dbg_value(ptr %0, !715, !DIExpression(), !726)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !728
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !729
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 244) #7, !dbg !730
  %5 = icmp eq i32 %4, 0, !dbg !731
  br i1 %5, label %8, label %6, !dbg !732

6:                                                ; preds = %1
  %7 = call i32 @BtlStage_GetPlace(ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !733
    #dbg_value(i32 %7, !718, !DIExpression(), !734)
    #dbg_value(ptr %3, !722, !DIExpression(), !734)
    #dbg_value(ptr %2, !723, !DIExpression(), !734)
    #dbg_value(ptr %0, !724, !DIExpression(), !734)
  call void @BtlChar_Place(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef %7) #9, !dbg !735
  br label %8, !dbg !736

8:                                                ; preds = %6, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !737
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !737
  ret void, !dbg !738
}

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local i32 @BtlStage_GetPlace(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_LocalCinematicsEnabled() local_unnamed_addr #0 !dbg !742 {
  %1 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 0) #7, !dbg !745
  %2 = icmp eq i32 %1, 1, !dbg !746
  br i1 %2, label %3, label %13, !dbg !747

3:                                                ; preds = %0
  %4 = tail call i32 @Battle_GetMode() #7, !dbg !748
  %5 = icmp eq i32 %4, 1, !dbg !749
  br i1 %5, label %13, label %6, !dbg !750

6:                                                ; preds = %3
  %7 = tail call i32 @Port_NetActive() #7, !dbg !751
  %8 = icmp eq i32 %7, 0, !dbg !752
  br i1 %8, label %9, label %13, !dbg !753

9:                                                ; preds = %6
  %10 = tail call i32 @BattleReplay_IsActive() #7, !dbg !754
  %11 = icmp eq i32 %10, 0, !dbg !755
  %12 = zext i1 %11 to i32, !dbg !756
  br label %13

13:                                               ; preds = %9, %6, %3, %0
  %14 = phi i32 [ 0, %6 ], [ 0, %3 ], [ 0, %0 ], [ %12, %9 ], !dbg !757
  ret i32 %14, !dbg !758
}

; Function Attrs: noimplicitfloat
declare !dbg !759 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !764 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !767 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !768 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_LocalCinematicBegin(ptr noundef %0) local_unnamed_addr #0 !dbg !769 {
    #dbg_value(ptr %0, !771, !DIExpression(), !773)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !774
  %3 = load i32, ptr %2, align 4, !dbg !775
    #dbg_value(i32 %3, !772, !DIExpression(), !773)
  %4 = icmp ugt i32 %3, 15, !dbg !776
  br i1 %4, label %31, label %5, !dbg !778

5:                                                ; preds = %1
  %6 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 0) #7, !dbg !779
  %7 = icmp eq i32 %6, 1, !dbg !781
  br i1 %7, label %8, label %14, !dbg !782

8:                                                ; preds = %5
  %9 = tail call i32 @Battle_GetMode() #7, !dbg !783
  %10 = icmp eq i32 %9, 1, !dbg !784
  br i1 %10, label %14, label %11, !dbg !785

11:                                               ; preds = %8
  %12 = tail call i32 @Port_NetActive() #7, !dbg !786
  %13 = icmp eq i32 %12, 0, !dbg !787
  br i1 %13, label %20, label %14, !dbg !788

14:                                               ; preds = %11, %8, %5
  %15 = zext nneg i32 %3 to i64, !dbg !789
  %16 = getelementptr inbounds nuw %struct.anon, ptr @sLocalCinematic, i64 %15, !dbg !789
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !790
  store i32 0, ptr %17, align 8, !dbg !791
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 36, !dbg !792
  store i32 0, ptr %18, align 4, !dbg !793
  %19 = getelementptr inbounds nuw i8, ptr @sLocalPlacementPending, i64 %15, !dbg !794
  store i8 0, ptr %19, align 1, !dbg !795
  br label %31, !dbg !796

20:                                               ; preds = %11
  %21 = tail call i32 @BattleReplay_IsActive() #7, !dbg !798
  %22 = icmp eq i32 %21, 0, !dbg !799
  %23 = zext i1 %22 to i32, !dbg !800
  %24 = zext nneg i32 %3 to i64, !dbg !789
  %25 = getelementptr inbounds nuw %struct.anon, ptr @sLocalCinematic, i64 %24, !dbg !789
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 32, !dbg !790
  store i32 %23, ptr %26, align 8, !dbg !801
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 36, !dbg !792
  store i32 0, ptr %27, align 4, !dbg !802
  %28 = getelementptr inbounds nuw i8, ptr @sLocalPlacementPending, i64 %24, !dbg !794
  store i8 0, ptr %28, align 1, !dbg !803
  br i1 %22, label %29, label %31, !dbg !804

29:                                               ; preds = %20
  %30 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !805
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %25, ptr noundef nonnull align 4 dereferenceable(16) %30, i64 16, i1 false), !dbg !806
  br label %31, !dbg !807

31:                                               ; preds = %14, %20, %29, %1
  ret void, !dbg !808
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceRelative(ptr noundef %0) local_unnamed_addr #0 !dbg !28 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !809
    #dbg_assign(i1 poison, !139, !DIExpression(), !809, ptr %2, !DIExpression(), !810)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !811
    #dbg_assign(i1 poison, !140, !DIExpression(), !811, ptr %3, !DIExpression(), !810)
    #dbg_value(ptr %0, !138, !DIExpression(), !810)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !812
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !813
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 246) #7, !dbg !814
  %5 = icmp eq i32 %4, 0, !dbg !815
  br i1 %5, label %63, label %6, !dbg !816

6:                                                ; preds = %1
  %7 = call i32 @BtlStage_GetPlace(ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !817
    #dbg_value(i32 %7, !141, !DIExpression(), !818)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3696, !dbg !819
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %8) #7, !dbg !820
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !821
  %10 = load i32, ptr %9, align 4, !dbg !822
    #dbg_value(i32 %10, !144, !DIExpression(), !823)
  %11 = icmp ult i32 %10, 16, !dbg !824
  br i1 %11, label %12, label %28, !dbg !825

12:                                               ; preds = %6
  %13 = zext nneg i32 %10 to i64, !dbg !826
  %14 = getelementptr inbounds nuw i8, ptr @sLocalPlacementPending, i64 %13, !dbg !826
  %15 = load i8, ptr %14, align 1, !dbg !826
  %16 = icmp eq i8 %15, 0, !dbg !827
  br i1 %16, label %28, label %17, !dbg !828

17:                                               ; preds = %12
  store i8 0, ptr %14, align 1, !dbg !829
  %18 = load i32, ptr @gGsFrame, align 4, !dbg !830
  %19 = getelementptr inbounds nuw i32, ptr @sLocalPlacementFrame, i64 %13, !dbg !831
  %20 = load i32, ptr %19, align 4, !dbg !831
  %21 = sub i32 %18, %20, !dbg !832
  %22 = icmp ult i32 %21, 2, !dbg !833
  br i1 %22, label %23, label %28, !dbg !834

23:                                               ; preds = %17
  %24 = getelementptr inbounds nuw %struct.Vec4, ptr @sLocalPlacementShift, i64 %13, !dbg !835
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %24) #7, !dbg !836
  %25 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %2) #7, !dbg !837
    #dbg_value(i32 %25, !147, !DIExpression(), !838)
  %26 = icmp slt i32 %25, 0, !dbg !839
  %27 = select i1 %26, i32 %7, i32 %25, !dbg !839
    #dbg_value(i32 %27, !141, !DIExpression(), !818)
  br label %28, !dbg !841

28:                                               ; preds = %17, %23, %12, %6
  %29 = phi i32 [ %27, %23 ], [ %7, %17 ], [ %7, %12 ], [ %7, %6 ], !dbg !818
    #dbg_value(i32 %29, !141, !DIExpression(), !818)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !842
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %30) #7, !dbg !843
  call void @BtlUtil_WrapAngles(ptr noundef nonnull %3, ptr noundef nonnull %3) #7, !dbg !844
  %31 = load i32, ptr @BtlChar_PlaceRelative.trace, align 4, !dbg !845
  %32 = icmp slt i32 %31, 0, !dbg !847
  br i1 %32, label %33, label %37, !dbg !848

33:                                               ; preds = %28
  %34 = call ptr @getenv(ptr noundef nonnull @.str.1) #7, !dbg !849
  %35 = icmp ne ptr %34, null, !dbg !850
  %36 = zext i1 %35 to i32, !dbg !851
  store i32 %36, ptr @BtlChar_PlaceRelative.trace, align 4, !dbg !852
  br label %37, !dbg !853

37:                                               ; preds = %33, %28
  %38 = phi i32 [ %36, %33 ], [ %31, %28 ], !dbg !854
  %39 = icmp eq i32 %38, 0, !dbg !855
  br i1 %39, label %62, label %40, !dbg !856

40:                                               ; preds = %37
  %41 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !857
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !858
    #dbg_value(ptr addrspace(271) %42, !152, !DIExpression(), !859)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !860
  %44 = load i32, ptr %43, align 4, !dbg !860
  %45 = load float, ptr addrspace(271) %42, align 4, !dbg !861
  %46 = fmul float %45, 1.000000e+02, !dbg !862
  %47 = fptosi float %46 to i32, !dbg !863
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !864
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !864
  %50 = fmul float %49, 1.000000e+02, !dbg !865
  %51 = fptosi float %50 to i32, !dbg !866
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !867
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !867
  %54 = fmul float %53, 1.000000e+02, !dbg !868
  %55 = fptosi float %54 to i32, !dbg !869
  call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %44, i32 noundef %47, i32 noundef %51, i32 noundef %55) #7, !dbg !870
  %56 = load i32, ptr %2, align 4, !dbg !871
    #dbg_value(float poison, !158, !DIExpression(), !859)
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !872
  %58 = load i32, ptr %57, align 4, !dbg !873
    #dbg_value(float poison, !163, !DIExpression(), !859)
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !874
  %60 = load i32, ptr %59, align 4, !dbg !875
    #dbg_value(float poison, !164, !DIExpression(), !859)
  %61 = load i32, ptr %43, align 4, !dbg !876
  call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %61, i32 noundef %56, i32 noundef %58, i32 noundef %60) #7, !dbg !877
  br label %62, !dbg !878

62:                                               ; preds = %40, %37
  call void @BtlChar_Place(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef %29) #9, !dbg !879
  br label %63, !dbg !880

63:                                               ; preds = %62, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !881
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !881
  ret void, !dbg !882
}

; Function Attrs: noimplicitfloat
declare !dbg !883 dso_local i32 @BtlStage_FindZoneNear(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !886 dso_local void @BtlUtil_WrapAngles(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !887 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !891 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceOnPath(ptr noundef %0) local_unnamed_addr #0 !dbg !894 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !940
    #dbg_assign(i1 poison, !897, !DIExpression(), !940, ptr %2, !DIExpression(), !941)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !942
    #dbg_assign(i1 poison, !899, !DIExpression(), !942, ptr %3, !DIExpression(), !941)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !943
    #dbg_assign(i1 poison, !900, !DIExpression(), !943, ptr %4, !DIExpression(), !941)
    #dbg_value(ptr %0, !896, !DIExpression(), !941)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !944
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !945
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !946
  %5 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !947
    #dbg_value(ptr addrspace(271) %5, !901, !DIExpression(DW_OP_plus_uconst, 124, DW_OP_stack_value), !941)
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 248) #7, !dbg !948
  %7 = icmp eq i32 %6, 0, !dbg !949
  br i1 %7, label %75, label %8, !dbg !950

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !951
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !951
  %11 = tail call ptr @BtlStage_GetPath(i32 noundef %10) #7, !dbg !952
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !953
    #dbg_value(ptr addrspace(271) %12, !903, !DIExpression(), !954)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !955
  br i1 %13, label %75, label %14, !dbg !956

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !957
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !957
  %17 = load i32, ptr addrspace(271) %12, align 4, !dbg !958
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !959
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !959
  %20 = sub nsw i32 %17, %19, !dbg !960
  %21 = srem i32 %16, %20, !dbg !961
    #dbg_value(!DIArgList(i32 %21, i32 %19), !924, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !962)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !963
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !964
    #dbg_value(ptr addrspace(271) %23, !927, !DIExpression(), !962)
  %24 = getelementptr %struct.BtlCtlPathPoint, ptr addrspace(271) %23, i32 %21, !dbg !965
  %25 = getelementptr %struct.BtlCtlPathPoint, ptr addrspace(271) %24, i32 %19, !dbg !965
    #dbg_value(ptr addrspace(271) %25, !928, !DIExpression(), !962)
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !966
  %27 = load float, ptr addrspace(271) %23, align 4, !dbg !967
  %28 = fsub float %26, %27, !dbg !968
    #dbg_value(float %28, !898, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !941)
    #dbg_value(float poison, !898, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !941)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !969
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !969
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !970
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !970
  %33 = fsub float %30, %32, !dbg !971
    #dbg_value(float %33, !898, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !941)
    #dbg_value(float 0.000000e+00, !898, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !941)
  store float %33, ptr %2, align 4, !dbg !972, !DIAssignID !973
    #dbg_assign(float %33, !897, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !973, ptr %2, !DIExpression(), !941)
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !974
  store float 0.000000e+00, ptr %34, align 4, !dbg !975, !DIAssignID !976
    #dbg_assign(float 0.000000e+00, !897, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !976, ptr %34, !DIExpression(), !941)
  %35 = fneg float %28, !dbg !977
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !978
  store float %35, ptr %36, align 4, !dbg !979, !DIAssignID !980
    #dbg_assign(float %35, !897, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !980, ptr %36, !DIExpression(), !941)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !981
  store float 0.000000e+00, ptr %37, align 4, !dbg !982, !DIAssignID !983
    #dbg_assign(float 0.000000e+00, !897, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !983, ptr %37, !DIExpression(), !941)
  %38 = call float @Vec3_Length(ptr noundef nonnull %2) #7, !dbg !984
    #dbg_value(float %38, !929, !DIExpression(), !962)
  %39 = fcmp uge float %38, 0x3F50624DC0000000, !dbg !985
  br i1 %39, label %40, label %75, !dbg !987

40:                                               ; preds = %14
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !988
    #dbg_value(float 3.000000e+01, !930, !DIExpression(), !962)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !989
  %43 = load i32, ptr %42, align 4, !dbg !989
  %44 = call float @BtlCharApi_GetRadius(i32 noundef %43) #7, !dbg !990
  %45 = fadd float %44, 3.000000e+01, !dbg !991
  %46 = fdiv float %45, %38, !dbg !992
    #dbg_value(float %46, !931, !DIExpression(), !993)
    #dbg_value(ptr %2, !933, !DIExpression(), !993)
    #dbg_value(ptr %2, !934, !DIExpression(), !993)
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %46) #7, !dbg !994
  %47 = load float, ptr addrspace(271) %25, align 4, !dbg !995
  store float %47, ptr %3, align 4, !dbg !996, !DIAssignID !997
    #dbg_assign(float %47, !899, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !997, ptr %3, !DIExpression(), !941)
  %48 = load float, ptr addrspace(271) %41, align 4, !dbg !998
  %49 = load i32, ptr %42, align 4, !dbg !999
  %50 = call float @BtlCharApi_GetCenterHeight(i32 noundef %49) #7, !dbg !1000
  %51 = fadd float %48, %50, !dbg !1001
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1002
  store float %51, ptr %52, align 4, !dbg !1003, !DIAssignID !1004
    #dbg_assign(float %51, !899, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1004, ptr %52, !DIExpression(), !941)
  %53 = load float, ptr addrspace(271) %29, align 4, !dbg !1005
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1006
  store float %53, ptr %54, align 4, !dbg !1007, !DIAssignID !1008
    #dbg_assign(float %53, !899, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1008, ptr %54, !DIExpression(), !941)
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1009
  store float 1.000000e+00, ptr %55, align 4, !dbg !1010, !DIAssignID !1011
    #dbg_assign(float 1.000000e+00, !899, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1011, ptr %55, !DIExpression(), !941)
  store float 0.000000e+00, ptr %4, align 4, !dbg !1012, !DIAssignID !1013
    #dbg_assign(float 0.000000e+00, !900, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1013, ptr %4, !DIExpression(), !941)
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1014
    #dbg_assign(float 0.000000e+00, !900, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1015, ptr %56, !DIExpression(), !941)
  %57 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1016
  store float 0.000000e+00, ptr %57, align 4, !dbg !1017, !DIAssignID !1018
    #dbg_assign(float 0.000000e+00, !900, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1018, ptr %57, !DIExpression(), !941)
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1019
  store float 0.000000e+00, ptr %58, align 4, !dbg !1020, !DIAssignID !1021
    #dbg_assign(float 0.000000e+00, !900, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1021, ptr %58, !DIExpression(), !941)
  %59 = load i32, ptr %0, align 4, !dbg !1022
  %60 = load i32, ptr @gPortClash, align 4, !dbg !1024
  %61 = icmp eq i32 %59, %60, !dbg !1025
  br i1 %61, label %62, label %66, !dbg !1026

62:                                               ; preds = %40
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %2) #7, !dbg !1027
  %63 = load float, ptr %2, align 4, !dbg !1029
  %64 = load float, ptr %36, align 4, !dbg !1030
  %65 = call float @Port_atan2f(float noundef %63, float noundef %64) #7, !dbg !1031
    #dbg_assign(float %65, !900, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1032, ptr %56, !DIExpression(), !941)
  br label %72, !dbg !1033

66:                                               ; preds = %40
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %2) #7, !dbg !1034
  %67 = load float, ptr %2, align 4, !dbg !1036
  %68 = fneg float %67, !dbg !1037
  %69 = load float, ptr %36, align 4, !dbg !1038
  %70 = fneg float %69, !dbg !1039
  %71 = call float @Port_atan2f(float noundef %68, float noundef %70) #7, !dbg !1040
    #dbg_assign(float %71, !900, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1032, ptr %56, !DIExpression(), !941)
  br label %72

72:                                               ; preds = %66, %62
  %73 = phi float [ %71, %66 ], [ %65, %62 ], !dbg !1041
  store float %73, ptr %56, align 4, !dbg !1041, !DIAssignID !1032
  %74 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %3) #7, !dbg !1042
    #dbg_value(i32 %74, !935, !DIExpression(), !1043)
    #dbg_value(ptr %4, !937, !DIExpression(), !1043)
    #dbg_value(ptr %3, !938, !DIExpression(), !1043)
    #dbg_value(ptr %0, !939, !DIExpression(), !1043)
  call void @BtlChar_Place(ptr noundef nonnull %0, ptr noundef nonnull %3, ptr noundef nonnull %4, i32 noundef %74) #9, !dbg !1044
  br label %75

75:                                               ; preds = %72, %8, %1, %14
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1045
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1045
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1045
  ret void, !dbg !1046
}

; Function Attrs: noimplicitfloat
declare !dbg !1047 dso_local ptr @BtlStage_GetPath(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1051 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local float @BtlCharApi_GetCenterHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1053 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceCenterHigh(ptr noundef %0) local_unnamed_addr #0 !dbg !1056 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1065
    #dbg_assign(i1 poison, !1059, !DIExpression(), !1065, ptr %2, !DIExpression(), !1066)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1067
    #dbg_assign(i1 poison, !1060, !DIExpression(), !1067, ptr %3, !DIExpression(), !1066)
    #dbg_value(ptr %0, !1058, !DIExpression(), !1066)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1068
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1069
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 247) #7, !dbg !1070
  %5 = icmp eq i32 %4, 0, !dbg !1071
  br i1 %5, label %15, label %6, !dbg !1072

6:                                                ; preds = %1
  %7 = call i32 @BtlStage_GetPlace(ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !1073
    #dbg_value(i32 %7, !1061, !DIExpression(), !1074)
  %8 = call float @BtlStage_GetTop() #7, !dbg !1075
    #dbg_value(float %8, !1064, !DIExpression(), !1074)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1076
  %10 = load i32, ptr %9, align 4, !dbg !1076
  %11 = call float @BtlCharApi_GetHeight(i32 noundef %10) #7, !dbg !1077
  %12 = fmul float %11, 5.000000e-01, !dbg !1078
  %13 = fadd float %8, %12, !dbg !1079
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1080
  store float %13, ptr %14, align 4, !dbg !1081, !DIAssignID !1082
    #dbg_assign(float %13, !1059, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1082, ptr %14, !DIExpression(), !1066)
  call void @BtlChar_Place(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef %7) #9, !dbg !1083
  br label %15, !dbg !1084

15:                                               ; preds = %6, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1085
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1085
  ret void, !dbg !1086
}

; Function Attrs: noimplicitfloat
declare !dbg !1087 dso_local float @BtlStage_GetTop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlChar_PlaceSaved(ptr noundef %0) local_unnamed_addr #0 !dbg !1090 {
    #dbg_value(ptr %0, !1094, !DIExpression(), !1095)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 245) #7, !dbg !1096
  %3 = icmp eq i32 %2, 0, !dbg !1098
  br i1 %3, label %24, label %4, !dbg !1099

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4768, !dbg !1100
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4784, !dbg !1102
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4800, !dbg !1103
  %8 = load i32, ptr %7, align 4, !dbg !1103
  tail call void @BtlChar_Place(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull %6, i32 noundef %8) #9, !dbg !1104
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4804, !dbg !1105
  %10 = load i32, ptr %9, align 4, !dbg !1105
  %11 = icmp eq i32 %10, 0, !dbg !1107
  br i1 %11, label %13, label %12, !dbg !1108

12:                                               ; preds = %4
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 15) #7, !dbg !1109
  br label %14, !dbg !1111

13:                                               ; preds = %4
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 15) #7, !dbg !1112
  br label %14

14:                                               ; preds = %13, %12
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4808, !dbg !1114
  %16 = load i32, ptr %15, align 4, !dbg !1114
  %17 = icmp eq i32 %16, 0, !dbg !1116
  br i1 %17, label %19, label %18, !dbg !1117

18:                                               ; preds = %14
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #7, !dbg !1118
  br label %20, !dbg !1120

19:                                               ; preds = %14
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 14) #7, !dbg !1121
  br label %20

20:                                               ; preds = %19, %18
  %21 = load i32, ptr %9, align 4, !dbg !1123
  %22 = icmp eq i32 %21, 0, !dbg !1125
  br i1 %22, label %24, label %23, !dbg !1126

23:                                               ; preds = %20
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 16) #7, !dbg !1127
  br label %24, !dbg !1129

24:                                               ; preds = %20, %23, %1
  ret i32 undef, !dbg !1130
}

; Function Attrs: noimplicitfloat
declare !dbg !1131 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1132 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PlaceWarp(ptr noundef %0) local_unnamed_addr #0 !dbg !1133 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1147
    #dbg_assign(i1 poison, !1136, !DIExpression(), !1147, ptr %2, !DIExpression(), !1148)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1149
    #dbg_assign(i1 poison, !1137, !DIExpression(), !1149, ptr %3, !DIExpression(), !1148)
    #dbg_value(ptr %0, !1135, !DIExpression(), !1148)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1150
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1151
    #dbg_value(i32 0, !1138, !DIExpression(), !1148)
  %4 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #7, !dbg !1152
  switch i32 %4, label %27 [
    i32 4, label %5
    i32 7, label %5
    i32 8, label %5
    i32 9, label %5
    i32 10, label %5
  ], !dbg !1153

5:                                                ; preds = %1, %1, %1, %1, %1
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !1154
    #dbg_value(ptr %6, !1140, !DIExpression(), !1155)
    #dbg_value(ptr %2, !1143, !DIExpression(), !1155)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %6) #7, !dbg !1156
  %7 = call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !1157
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1158
    #dbg_value(ptr %8, !1144, !DIExpression(), !1159)
    #dbg_value(ptr %3, !1146, !DIExpression(), !1159)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %8) #7, !dbg !1160
  %9 = call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !1161
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2596, !dbg !1162
  %11 = load i32, ptr %10, align 4, !dbg !1163
    #dbg_value(i32 %11, !1139, !DIExpression(), !1148)
  %12 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 252) #7, !dbg !1164
  %13 = icmp eq i32 %12, 0, !dbg !1166
  br i1 %13, label %14, label %17, !dbg !1167

14:                                               ; preds = %5
    #dbg_value(i32 poison, !1138, !DIExpression(), !1148)
    #dbg_value(i32 %11, !1139, !DIExpression(), !1148)
  %15 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 253) #7, !dbg !1168
  %16 = icmp eq i32 %15, 0, !dbg !1170
  br i1 %16, label %27, label %22, !dbg !1171

17:                                               ; preds = %5
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 252) #7, !dbg !1172
    #dbg_value(i32 1, !1138, !DIExpression(), !1148)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 5472, !dbg !1174
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %18) #7, !dbg !1175
  %19 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %2) #7, !dbg !1176
    #dbg_value(i32 poison, !1138, !DIExpression(), !1148)
    #dbg_value(i32 %19, !1139, !DIExpression(), !1148)
  %20 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 253) #7, !dbg !1168
  %21 = icmp eq i32 %20, 0, !dbg !1177
  br i1 %21, label %25, label %22, !dbg !1178

22:                                               ; preds = %17, %14
  %23 = phi i32 [ %19, %17 ], [ %11, %14 ]
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 253) #7, !dbg !1179
    #dbg_value(i32 1, !1138, !DIExpression(), !1148)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 5488, !dbg !1181
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %24) #7, !dbg !1182
  br label %25, !dbg !1183

25:                                               ; preds = %17, %22
  %26 = phi i32 [ %23, %22 ], [ %19, %17 ]
  call void @BtlChar_Place(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef %26) #9, !dbg !1185
  br label %27, !dbg !1187

27:                                               ; preds = %14, %25, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1188
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1188
  ret void, !dbg !1189
}

; Function Attrs: noimplicitfloat
declare !dbg !1190 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlChar_GetSpacing(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1191 {
    #dbg_value(ptr %0, !1195, !DIExpression(), !1198)
    #dbg_value(i32 %1, !1196, !DIExpression(), !1198)
    #dbg_value(float 0.000000e+00, !1197, !DIExpression(), !1198)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1199
  %4 = load i32, ptr %3, align 4, !dbg !1199
  %5 = tail call float @BtlCharApi_GetHeight(i32 noundef %4) #7, !dbg !1200
  %6 = fadd float %5, 0.000000e+00, !dbg !1201
    #dbg_value(float %6, !1197, !DIExpression(), !1198)
  %7 = tail call float @BtlOpp_GetHeight(ptr noundef %0) #7, !dbg !1202
  %8 = fadd float %6, %7, !dbg !1203
    #dbg_value(float %8, !1197, !DIExpression(), !1198)
  switch i32 %1, label %20 [
    i32 0, label %9
    i32 1, label %16
    i32 2, label %18
  ], !dbg !1204

9:                                                ; preds = %2
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 19) #7, !dbg !1205
  %11 = icmp eq i32 %10, 0, !dbg !1208
  br i1 %11, label %14, label %12, !dbg !1209

12:                                               ; preds = %9
  %13 = fadd float %8, 4.000000e+01, !dbg !1210
    #dbg_value(float %13, !1197, !DIExpression(), !1198)
  br label %20, !dbg !1212

14:                                               ; preds = %9
  %15 = fadd float %8, 3.000000e+01, !dbg !1213
    #dbg_value(float %15, !1197, !DIExpression(), !1198)
  br label %20

16:                                               ; preds = %2
  %17 = fadd float %8, 3.000000e+01, !dbg !1215
    #dbg_value(float %17, !1197, !DIExpression(), !1198)
  br label %20, !dbg !1216

18:                                               ; preds = %2
  %19 = fadd float %8, 3.000000e+01, !dbg !1217
    #dbg_value(float %19, !1197, !DIExpression(), !1198)
  br label %20, !dbg !1218

20:                                               ; preds = %12, %14, %2, %18, %16
  %21 = phi float [ %8, %2 ], [ %13, %12 ], [ %15, %14 ], [ %17, %16 ], [ %19, %18 ], !dbg !1198
    #dbg_value(float %21, !1197, !DIExpression(), !1198)
  ret float %21, !dbg !1219
}

; Function Attrs: noimplicitfloat
declare !dbg !1220 dso_local float @BtlOpp_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_GrabThirdParty(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1223 {
    #dbg_value(i32 %0, !1227, !DIExpression(), !1229)
    #dbg_value(i32 %1, !1228, !DIExpression(), !1229)
  %3 = icmp sgt i32 %0, -1, !dbg !1230
  br i1 %3, label %4, label %21, !dbg !1231

4:                                                ; preds = %2
  %5 = tail call i32 @BtlChar_GetCount() #7, !dbg !1232
  %6 = icmp sge i32 %0, %5, !dbg !1233
  %7 = icmp ugt i32 %1, 15, !dbg !1234
  %8 = or i1 %7, %6, !dbg !1234
  %9 = icmp eq i32 %0, %1
  %10 = or i1 %9, %8, !dbg !1234
  br i1 %10, label %21, label %11, !dbg !1234

11:                                               ; preds = %4
  %12 = zext nneg i32 %1 to i64, !dbg !1235
  %13 = getelementptr inbounds nuw i8, ptr @sGrabPartner, i64 %12, !dbg !1235
  %14 = load i8, ptr %13, align 1, !dbg !1235
  %15 = icmp eq i8 %14, 0, !dbg !1236
  br i1 %15, label %21, label %16, !dbg !1237

16:                                               ; preds = %11
  %17 = zext i8 %14 to i32, !dbg !1235
  %18 = add nuw nsw i32 %0, 1, !dbg !1238
  %19 = icmp ne i32 %18, %17, !dbg !1239
  %20 = zext i1 %19 to i32, !dbg !1240
  br label %21

21:                                               ; preds = %16, %11, %4, %2
  %22 = phi i32 [ 0, %11 ], [ 0, %4 ], [ 0, %2 ], [ %20, %16 ], !dbg !1229
  ret i32 %22, !dbg !1241
}

; Function Attrs: noimplicitfloat
declare !dbg !1242 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_GrabInterrupted(i32 noundef %0) local_unnamed_addr #4 !dbg !1243 {
    #dbg_value(i32 %0, !1247, !DIExpression(), !1248)
  %2 = icmp ult i32 %0, 16, !dbg !1249
  br i1 %2, label %3, label %9, !dbg !1250

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !1251
  %5 = getelementptr inbounds nuw i8, ptr @sGrabInterrupted, i64 %4, !dbg !1251
  %6 = load i8, ptr %5, align 1, !dbg !1251
  %7 = icmp ne i8 %6, 0, !dbg !1252
  %8 = zext i1 %7 to i32, !dbg !1253
  br label %9

9:                                                ; preds = %3, %1
  %10 = phi i32 [ 0, %1 ], [ %8, %3 ], !dbg !1248
  ret i32 %10, !dbg !1254
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_GrabClearInterruption(i32 noundef %0) local_unnamed_addr #5 !dbg !1255 {
    #dbg_value(i32 %0, !1259, !DIExpression(), !1260)
  %2 = icmp ult i32 %0, 16, !dbg !1261
  br i1 %2, label %3, label %6, !dbg !1263

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !1264
  %5 = getelementptr inbounds nuw i8, ptr @sGrabInterrupted, i64 %4, !dbg !1264
  store i8 0, ptr %5, align 1, !dbg !1265
  br label %6, !dbg !1264

6:                                                ; preds = %3, %1
  ret void, !dbg !1266
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_GrabRecoil(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1267 {
    #dbg_value(i32 %0, !1271, !DIExpression(), !1277)
    #dbg_value(i32 %1, !1272, !DIExpression(), !1277)
    #dbg_value(i32 %2, !1273, !DIExpression(), !1277)
    #dbg_value(float %3, !1274, !DIExpression(), !1277)
    #dbg_value(i32 %0, !1227, !DIExpression(), !1278)
    #dbg_value(i32 %1, !1228, !DIExpression(), !1278)
  %5 = icmp sgt i32 %0, -1, !dbg !1281
  br i1 %5, label %6, label %47, !dbg !1282

6:                                                ; preds = %4
  %7 = tail call i32 @BtlChar_GetCount() #7, !dbg !1283
  %8 = icmp sge i32 %0, %7, !dbg !1284
  %9 = icmp ugt i32 %1, 15, !dbg !1285
  %10 = or i1 %9, %8, !dbg !1285
  %11 = icmp eq i32 %0, %1
  %12 = or i1 %11, %10, !dbg !1285
  br i1 %12, label %47, label %13, !dbg !1285

13:                                               ; preds = %6
  %14 = zext nneg i32 %1 to i64, !dbg !1286
  %15 = getelementptr inbounds nuw i8, ptr @sGrabPartner, i64 %14, !dbg !1286
  %16 = load i8, ptr %15, align 1, !dbg !1286
  %17 = icmp eq i8 %16, 0, !dbg !1287
  %18 = zext i8 %16 to i32
  %19 = add nuw nsw i32 %0, 1
  %20 = icmp eq i32 %19, %18
  %21 = select i1 %17, i1 true, i1 %20, !dbg !1288
  br i1 %21, label %47, label %22, !dbg !1288

22:                                               ; preds = %13
    #dbg_value(i32 %1, !1247, !DIExpression(), !1289)
  %23 = getelementptr inbounds nuw i8, ptr @sGrabInterrupted, i64 %14, !dbg !1291
  %24 = load i8, ptr %23, align 1, !dbg !1291
  %25 = icmp ne i8 %24, 0, !dbg !1292
  %26 = icmp slt i32 %2, 3
  %27 = or i1 %26, %25, !dbg !1293
  br i1 %27, label %47, label %28, !dbg !1293

28:                                               ; preds = %22
  %29 = fcmp une float %3, 0.000000e+00, !dbg !1294
  %30 = icmp eq i32 %2, 7
  %31 = or i1 %30, %29, !dbg !1296
  %32 = add nsw i32 %2, -10
  %33 = icmp ult i32 %32, 10
  %34 = select i1 %31, i1 true, i1 %33, !dbg !1296
  br i1 %34, label %36, label %35, !dbg !1296

35:                                               ; preds = %28
  switch i32 %2, label %47 [
    i32 40, label %36
    i32 39, label %36
    i32 38, label %36
    i32 37, label %36
    i32 33, label %36
    i32 32, label %36
    i32 31, label %36
  ], !dbg !1297

36:                                               ; preds = %35, %35, %35, %35, %35, %35, %35, %28
  %37 = add nsw i32 %18, -1, !dbg !1298
    #dbg_value(i32 %37, !1275, !DIExpression(), !1277)
  %38 = tail call ptr @BtlChar_Get(i32 noundef %1) #7, !dbg !1299
  %39 = tail call i32 @BtlAct_GetCurrent(ptr noundef %38) #7, !dbg !1300
    #dbg_value(i32 %39, !1301, !DIExpression(), !1304)
  %40 = and i32 %39, -3, !dbg !1306
  %41 = icmp ne i32 %40, 184, !dbg !1306
  %42 = icmp ne i32 %39, 188, !dbg !1306
  %43 = and i1 %42, %41, !dbg !1307
  %44 = select i1 %43, i32 %1, i32 %37, !dbg !1308
    #dbg_value(i32 %44, !1276, !DIExpression(), !1277)
  tail call void @Port_GrabDiscardDamage(i32 noundef %44) #7, !dbg !1309
  store i8 1, ptr %23, align 1, !dbg !1310
  %45 = zext nneg i32 %37 to i64, !dbg !1311
  %46 = getelementptr inbounds nuw i8, ptr @sGrabInterrupted, i64 %45, !dbg !1311
  store i8 1, ptr %46, align 1, !dbg !1312
  br label %47, !dbg !1313

47:                                               ; preds = %4, %6, %13, %35, %22, %36
  ret void, !dbg !1314
}

; Function Attrs: noimplicitfloat
declare !dbg !1315 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1318 dso_local void @Port_GrabDiscardDamage(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateHold() local_unnamed_addr #0 !dbg !1319 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !1349
    #dbg_assign(i1 poison, !1323, !DIExpression(), !1349, ptr %1, !DIExpression(), !1350)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1351
    #dbg_assign(i1 poison, !1324, !DIExpression(), !1351, ptr %2, !DIExpression(), !1350)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1352
    #dbg_assign(i1 poison, !1325, !DIExpression(), !1352, ptr %3, !DIExpression(), !1350)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !1353
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1354
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1355
    #dbg_value(ptr addrspace(271) null, !1326, !DIExpression(), !1350)
    #dbg_value(ptr addrspace(271) null, !1328, !DIExpression(), !1350)
    #dbg_value(i64 0, !1356, !DIExpression(), !1367)
  store i8 0, ptr @sGrabPartner, align 16, !dbg !1369
    #dbg_value(i64 1, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 1), align 1, !dbg !1371
    #dbg_value(i64 2, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 2), align 2, !dbg !1372
    #dbg_value(i64 3, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 3), align 1, !dbg !1373
    #dbg_value(i64 4, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 4), align 4, !dbg !1374
    #dbg_value(i64 5, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 5), align 1, !dbg !1375
    #dbg_value(i64 6, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 6), align 2, !dbg !1376
    #dbg_value(i64 7, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 7), align 1, !dbg !1377
    #dbg_value(i64 8, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 8), align 8, !dbg !1378
    #dbg_value(i64 9, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 9), align 1, !dbg !1379
    #dbg_value(i64 10, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 10), align 2, !dbg !1380
    #dbg_value(i64 11, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 11), align 1, !dbg !1381
    #dbg_value(i64 12, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 12), align 4, !dbg !1382
    #dbg_value(i64 13, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 13), align 1, !dbg !1383
    #dbg_value(i64 14, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 14), align 2, !dbg !1384
    #dbg_value(i64 15, !1356, !DIExpression(), !1367)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @sGrabPartner, i64 15), align 1, !dbg !1385
    #dbg_value(i32 0, !1356, !DIExpression(), !1367)
  %4 = tail call i32 @BtlChar_GetCount() #7, !dbg !1386
  %5 = icmp sgt i32 %4, 0, !dbg !1387
  br i1 %5, label %6, label %57, !dbg !1388

6:                                                ; preds = %0, %50
  %7 = phi i64 [ %51, %50 ], [ 0, %0 ]
    #dbg_value(i64 %7, !1356, !DIExpression(), !1367)
  %8 = trunc nuw nsw i64 %7 to i32, !dbg !1389
  %9 = tail call ptr @BtlChar_Get(i32 noundef %8) #7, !dbg !1389
    #dbg_value(ptr addrspace(271) poison, !1359, !DIExpression(), !1390)
  %10 = tail call i32 @BtlAct_GetCurrent(ptr noundef %9) #7, !dbg !1391
    #dbg_value(i32 %10, !1362, !DIExpression(), !1390)
  switch i32 %10, label %50 [
    i32 187, label %11
    i32 185, label %11
    i32 183, label %11
  ], !dbg !1392

11:                                               ; preds = %6, %6, %6
  %12 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %9) #7, !dbg !1394
    #dbg_value(i32 %12, !1363, !DIExpression(), !1390)
  %13 = icmp slt i32 %12, 0, !dbg !1395
  br i1 %13, label %50, label %14, !dbg !1397

14:                                               ; preds = %11
  %15 = tail call i32 @BtlChar_GetCount() #7, !dbg !1398
  %16 = icmp sge i32 %12, %15, !dbg !1399
  %17 = icmp samesign ugt i32 %12, 15
  %18 = or i1 %17, %16, !dbg !1400
  br i1 %18, label %50, label %19, !dbg !1400

19:                                               ; preds = %14
  %20 = tail call i32 @Port_StoryHeld(i32 noundef %8) #7, !dbg !1401
  %21 = icmp eq i32 %20, 0, !dbg !1402
  br i1 %21, label %22, label %50, !dbg !1403

22:                                               ; preds = %19
  %23 = tail call i32 @Port_StoryHeld(i32 noundef %12) #7, !dbg !1404
  %24 = icmp eq i32 %23, 0, !dbg !1405
  br i1 %24, label %25, label %50, !dbg !1406

25:                                               ; preds = %22
  %26 = tail call ptr @BtlChar_Get(i32 noundef %12) #7, !dbg !1407
  %27 = tail call i32 @BtlAct_GetCurrent(ptr noundef %26) #7, !dbg !1409
  %28 = add nuw nsw i32 %10, 1, !dbg !1410
  %29 = icmp eq i32 %27, %28, !dbg !1411
  br i1 %29, label %30, label %50, !dbg !1412

30:                                               ; preds = %25
  %31 = tail call ptr @BtlChar_Get(i32 noundef %12) #7, !dbg !1413
  %32 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %31) #7, !dbg !1414
  %33 = zext i32 %32 to i64, !dbg !1415
  %34 = icmp eq i64 %7, %33, !dbg !1415
  br i1 %34, label %35, label %50, !dbg !1416

35:                                               ; preds = %30
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef %9, i32 noundef 139) #7, !dbg !1417
  %37 = icmp eq i32 %36, 0, !dbg !1418
  br i1 %37, label %50, label %38, !dbg !1419

38:                                               ; preds = %35
  %39 = tail call ptr @BtlChar_Get(i32 noundef %12) #7, !dbg !1420
    #dbg_value(ptr %39, !1364, !DIExpression(), !1421)
  %40 = tail call i32 @BtlChar_TestFlag(ptr noundef %39, i32 noundef 151) #7, !dbg !1422
  %41 = icmp eq i32 %40, 0, !dbg !1423
  br i1 %41, label %50, label %42, !dbg !1424

42:                                               ; preds = %38
  %43 = trunc nuw nsw i32 %12 to i8, !dbg !1425
  %44 = add nuw nsw i8 %43, 1, !dbg !1425
  %45 = getelementptr inbounds nuw i8, ptr @sGrabPartner, i64 %7, !dbg !1426
  store i8 %44, ptr %45, align 1, !dbg !1427
  %46 = trunc nuw nsw i64 %7 to i8, !dbg !1428
  %47 = add nuw nsw i8 %46, 1, !dbg !1428
  %48 = zext nneg i32 %12 to i64, !dbg !1429
  %49 = getelementptr inbounds nuw i8, ptr @sGrabPartner, i64 %48, !dbg !1429
  store i8 %47, ptr %49, align 1, !dbg !1430
  br label %50, !dbg !1431

50:                                               ; preds = %42, %38, %35, %30, %25, %22, %19, %14, %11, %6
  %51 = add nuw nsw i64 %7, 1, !dbg !1432
    #dbg_value(i64 %51, !1356, !DIExpression(), !1367)
  %52 = tail call i32 @BtlChar_GetCount() #7, !dbg !1386
  %53 = sext i32 %52 to i64, !dbg !1433
  %54 = icmp slt i64 %51, %53, !dbg !1433
  %55 = icmp samesign ult i64 %7, 15, !dbg !1434
  %56 = select i1 %54, i1 %55, i1 false, !dbg !1434
  br i1 %56, label %6, label %57, !dbg !1435, !llvm.loop !1436

57:                                               ; preds = %50, %0
    #dbg_value(i32 0, !1329, !DIExpression(), !1350)
    #dbg_value(ptr addrspace(271) null, !1326, !DIExpression(), !1350)
    #dbg_value(ptr addrspace(271) null, !1328, !DIExpression(), !1350)
  %58 = tail call i32 @BtlChar_GetCount() #7, !dbg !1439
  %59 = icmp sgt i32 %58, 0, !dbg !1440
  br i1 %59, label %60, label %121, !dbg !1441

60:                                               ; preds = %57, %75
  %61 = phi ptr addrspace(271) [ %77, %75 ], [ null, %57 ]
  %62 = phi ptr addrspace(271) [ %76, %75 ], [ null, %57 ]
  %63 = phi i32 [ %78, %75 ], [ 0, %57 ]
    #dbg_value(ptr addrspace(271) %61, !1326, !DIExpression(), !1350)
    #dbg_value(ptr addrspace(271) %62, !1328, !DIExpression(), !1350)
    #dbg_value(i32 %63, !1329, !DIExpression(), !1350)
  %64 = tail call ptr @BtlChar_Get(i32 noundef %63) #7, !dbg !1442
    #dbg_value(ptr addrspace(271) poison, !1330, !DIExpression(), !1443)
  %65 = tail call i32 @BtlChar_IsFrozen(ptr noundef %64) #7, !dbg !1444
  %66 = icmp eq i32 %65, 0, !dbg !1446
  br i1 %66, label %67, label %75, !dbg !1447

67:                                               ; preds = %60
  %68 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !1448
    #dbg_value(ptr addrspace(271) %68, !1330, !DIExpression(), !1443)
  %69 = tail call i32 @BtlChar_TestFlag(ptr noundef %64, i32 noundef 139) #7, !dbg !1449
  %70 = icmp eq i32 %69, 0, !dbg !1452
  %71 = select i1 %70, ptr addrspace(271) %62, ptr addrspace(271) %68, !dbg !1453
    #dbg_value(ptr addrspace(271) %71, !1328, !DIExpression(), !1350)
  %72 = tail call i32 @BtlChar_TestFlag(ptr noundef %64, i32 noundef 151) #7, !dbg !1454
  %73 = icmp eq i32 %72, 0, !dbg !1456
  %74 = select i1 %73, ptr addrspace(271) %61, ptr addrspace(271) %68, !dbg !1457
  br label %75, !dbg !1457

75:                                               ; preds = %67, %60
  %76 = phi ptr addrspace(271) [ %62, %60 ], [ %71, %67 ], !dbg !1350
  %77 = phi ptr addrspace(271) [ %61, %60 ], [ %74, %67 ], !dbg !1350
    #dbg_value(ptr addrspace(271) %77, !1326, !DIExpression(), !1350)
    #dbg_value(ptr addrspace(271) %76, !1328, !DIExpression(), !1350)
  %78 = add nuw nsw i32 %63, 1, !dbg !1458
    #dbg_value(i32 %78, !1329, !DIExpression(), !1350)
  %79 = tail call i32 @BtlChar_GetCount() #7, !dbg !1439
  %80 = icmp slt i32 %78, %79, !dbg !1459
  br i1 %80, label %60, label %81, !dbg !1460, !llvm.loop !1461

81:                                               ; preds = %75
  %82 = icmp eq ptr addrspace(271) %76, null, !dbg !1464
  %83 = icmp eq ptr addrspace(271) %77, null
  %84 = icmp eq ptr addrspace(271) %76, %77
  %85 = or i1 %83, %84, !dbg !1465
  %86 = select i1 %82, i1 true, i1 %85, !dbg !1465
  br i1 %86, label %121, label %87, !dbg !1465

87:                                               ; preds = %81
  %88 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1466
  %89 = tail call ptr @BtlChar_GetObj(ptr noundef %88) #7, !dbg !1467
    #dbg_value(ptr addrspace(271) poison, !1333, !DIExpression(), !1468)
  %90 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1469
  %91 = tail call ptr @BtlChar_GetObj(ptr noundef %90) #7, !dbg !1470
  %92 = addrspacecast ptr %91 to ptr addrspace(271), !dbg !1471
    #dbg_value(ptr addrspace(271) %92, !1336, !DIExpression(), !1468)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 3252, !dbg !1472
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !1473
    #dbg_value(i32 %94, !1337, !DIExpression(), !1468)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 12, !dbg !1474
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1474
  call void @BtlCharApi_GetNodePos(i32 noundef %96, i32 noundef 52, ptr noundef nonnull %1) #7, !dbg !1475
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 12, !dbg !1476
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1476
  call void @BtlCharApi_GetNodePos(i32 noundef %98, i32 noundef %94, ptr noundef nonnull %2) #7, !dbg !1477
  %99 = call i32 @BtlChar_TestFlag(ptr noundef %88, i32 noundef 155) #7, !dbg !1478
  %100 = icmp eq i32 %99, 0, !dbg !1479
  br i1 %100, label %111, label %101, !dbg !1480

101:                                              ; preds = %87
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %1) #7, !dbg !1481
  %102 = call i32 @BtlChar_TestFlag(ptr noundef %90, i32 noundef 52) #7, !dbg !1482
  %103 = icmp eq i32 %102, 0, !dbg !1484
  br i1 %103, label %108, label %104, !dbg !1485

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 3204, !dbg !1486
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !1486
  %107 = fsub float 1.000000e+00, %106, !dbg !1488
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %107) #7, !dbg !1489
  br label %108, !dbg !1490

108:                                              ; preds = %104, %101
    #dbg_value(ptr %3, !1338, !DIExpression(), !1491)
  %109 = call ptr @BtlChar_GetPos(ptr noundef %88) #7, !dbg !1492
    #dbg_value(ptr %109, !1342, !DIExpression(), !1491)
  %110 = call ptr @BtlChar_GetPos(ptr noundef %88) #7, !dbg !1493
    #dbg_value(ptr %110, !1343, !DIExpression(), !1491)
  call void @Vec4_Add(ptr noundef %110, ptr noundef %109, ptr noundef nonnull %3) #7, !dbg !1494
  call void @BtlChar_PoseToObj(ptr noundef %88, i32 noundef 0) #9, !dbg !1495
  call void @BtlObjPose_CalcMatrices(ptr noundef %89) #7, !dbg !1496
  call void @BtlChar_ObjToPose(ptr noundef %88) #9, !dbg !1497
  br label %121, !dbg !1498

111:                                              ; preds = %87
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %1, ptr noundef nonnull %2) #7, !dbg !1499
  %112 = call i32 @BtlChar_TestFlag(ptr noundef %90, i32 noundef 52) #7, !dbg !1500
  %113 = icmp eq i32 %112, 0, !dbg !1502
  br i1 %113, label %118, label %114, !dbg !1503

114:                                              ; preds = %111
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 3204, !dbg !1504
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !1504
  %117 = fsub float 1.000000e+00, %116, !dbg !1506
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %117) #7, !dbg !1507
  br label %118, !dbg !1508

118:                                              ; preds = %114, %111
    #dbg_value(ptr %3, !1344, !DIExpression(), !1509)
  %119 = call ptr @BtlChar_GetPos(ptr noundef %90) #7, !dbg !1510
    #dbg_value(ptr %119, !1347, !DIExpression(), !1509)
  %120 = call ptr @BtlChar_GetPos(ptr noundef %90) #7, !dbg !1511
    #dbg_value(ptr %120, !1348, !DIExpression(), !1509)
  call void @Vec4_Add(ptr noundef %120, ptr noundef %119, ptr noundef nonnull %3) #7, !dbg !1512
  call void @BtlChar_PoseToObj(ptr noundef %90, i32 noundef 0) #9, !dbg !1513
  call void @BtlObjPose_CalcMatrices(ptr noundef %91) #7, !dbg !1514
  call void @BtlChar_ObjToPose(ptr noundef %90) #9, !dbg !1515
  call void @BtlChar_SetFlag(ptr noundef %90, i32 noundef 35) #7, !dbg !1516
  br label %121

121:                                              ; preds = %57, %108, %118, %81
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1517
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1517
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !1517
  ret void, !dbg !1518
}

; Function Attrs: noimplicitfloat
declare !dbg !1519 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1520 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1523 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SavePlacement(ptr noundef %0) local_unnamed_addr #0 !dbg !1524 {
    #dbg_value(ptr %0, !1526, !DIExpression(), !1534)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !1535
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1536
    #dbg_value(ptr addrspace(271) %3, !1527, !DIExpression(), !1534)
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !1537
    #dbg_value(ptr %4, !1528, !DIExpression(), !1538)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4768, !dbg !1539
    #dbg_value(ptr %5, !1530, !DIExpression(), !1538)
  tail call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %4) #7, !dbg !1540
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !1541
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1542
    #dbg_value(ptr %7, !1531, !DIExpression(), !1543)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4784, !dbg !1544
    #dbg_value(ptr %8, !1533, !DIExpression(), !1543)
  tail call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %7) #7, !dbg !1545
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4880, !dbg !1546
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4000, !dbg !1547
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1547
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1548
  tail call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %12) #7, !dbg !1549
  %13 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !1550
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 2596, !dbg !1551
  %15 = load i32, ptr %14, align 4, !dbg !1552
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4800, !dbg !1553
  store i32 %15, ptr %16, align 4, !dbg !1554
  %17 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #7, !dbg !1555
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4804, !dbg !1556
  store i32 %17, ptr %18, align 4, !dbg !1557
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #7, !dbg !1558
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4808, !dbg !1559
  store i32 %19, ptr %20, align 4, !dbg !1560
  ret void, !dbg !1561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SetSavedPlacement(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !1562 {
    #dbg_value(ptr %0, !1566, !DIExpression(), !1572)
    #dbg_value(ptr %1, !1567, !DIExpression(), !1572)
    #dbg_value(ptr %2, !1568, !DIExpression(), !1572)
    #dbg_value(ptr %3, !1569, !DIExpression(), !1572)
    #dbg_value(i32 %4, !1570, !DIExpression(), !1572)
    #dbg_value(i32 %5, !1571, !DIExpression(), !1572)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4768, !dbg !1573
  tail call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %1) #7, !dbg !1574
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4784, !dbg !1575
  tail call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %2) #7, !dbg !1576
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4880, !dbg !1577
  tail call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %3) #7, !dbg !1578
  %10 = tail call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef %1) #7, !dbg !1579
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4800, !dbg !1580
  store i32 %10, ptr %11, align 4, !dbg !1581
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4804, !dbg !1582
  store i32 %4, ptr %12, align 4, !dbg !1583
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4808, !dbg !1584
  store i32 %5, ptr %13, align 4, !dbg !1585
  ret void, !dbg !1586
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SetUnk1310(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1587 {
    #dbg_value(ptr %0, !1591, !DIExpression(), !1593)
    #dbg_value(ptr %1, !1592, !DIExpression(), !1593)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4880, !dbg !1594
  tail call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !1595
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 85) #7, !dbg !1596
  ret void, !dbg !1597
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ResetUnk1310(ptr noundef %0) local_unnamed_addr #0 !dbg !1598 {
    #dbg_value(ptr %0, !1600, !DIExpression(), !1602)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !1603
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1604
    #dbg_value(ptr addrspace(271) %3, !1601, !DIExpression(), !1602)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4880, !dbg !1605
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4000, !dbg !1606
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1606
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1607
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %7) #7, !dbg !1608
  ret void, !dbg !1609
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_RequestPlaceRelative(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1610 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1624
    #dbg_assign(i1 poison, !1625, !DIExpression(), !1624, ptr %5, !DIExpression(), !1636)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1640
    #dbg_value(ptr %0, !1614, !DIExpression(), !1641)
    #dbg_value(i32 %1, !1615, !DIExpression(), !1641)
    #dbg_value(i32 %2, !1616, !DIExpression(), !1641)
    #dbg_value(i32 %3, !1617, !DIExpression(), !1641)
    #dbg_value(ptr addrspace(271) poison, !1618, !DIExpression(), !1641)
  %7 = icmp eq i32 %3, 0, !dbg !1642
  br i1 %7, label %8, label %11, !dbg !1644

8:                                                ; preds = %4
  %9 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %0) #7, !dbg !1645
  %10 = tail call ptr @BtlChar_Get(i32 noundef %9) #7, !dbg !1647
    #dbg_value(ptr addrspace(271) poison, !1618, !DIExpression(), !1641)
  br label %11, !dbg !1648

11:                                               ; preds = %8, %4
  %12 = phi ptr [ %0, %4 ], [ %10, %8 ]
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1641
    #dbg_value(ptr addrspace(271) %13, !1618, !DIExpression(), !1641)
  %14 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 0) #7, !dbg !1649
  %15 = icmp eq i32 %14, 1, !dbg !1651
  br i1 %15, label %16, label %22, !dbg !1652

16:                                               ; preds = %11
  %17 = tail call i32 @Battle_GetMode() #7, !dbg !1653
  %18 = icmp eq i32 %17, 1, !dbg !1654
  br i1 %18, label %22, label %19, !dbg !1655

19:                                               ; preds = %16
  %20 = tail call i32 @Port_NetActive() #7, !dbg !1656
  %21 = icmp eq i32 %20, 0, !dbg !1657
  br i1 %21, label %26, label %22, !dbg !1658

22:                                               ; preds = %19, %16, %11
    #dbg_value(i32 0, !1619, !DIExpression(), !1659)
  %23 = icmp ne ptr addrspace(271) %13, null
  %24 = add nsw i32 %1, -2
  %25 = icmp ult i32 %24, 3
  br label %38, !dbg !1660

26:                                               ; preds = %19
  %27 = tail call i32 @BattleReplay_IsActive() #7, !dbg !1661
  %28 = icmp eq i32 %27, 0, !dbg !1662
    #dbg_value(i1 %28, !1619, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1659)
  %29 = icmp ne ptr addrspace(271) %13, null
  %30 = select i1 %28, i1 %29, i1 false, !dbg !1663
  %31 = add nsw i32 %1, -2
  %32 = icmp ult i32 %31, 3
  %33 = select i1 %30, i1 %32, i1 false, !dbg !1663
  br i1 %33, label %34, label %38, !dbg !1663

34:                                               ; preds = %26
  %35 = tail call i32 @BtlSuper_GetId(ptr noundef %12, i32 noundef %1) #7, !dbg !1664
    #dbg_value(i32 %35, !1621, !DIExpression(), !1659)
  %36 = icmp sgt i32 %35, -1, !dbg !1665
    #dbg_value(i1 %36, !1622, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1659)
  br i1 %36, label %37, label %38, !dbg !1666

37:                                               ; preds = %34
  switch i32 %35, label %38 [
    i32 698, label %46
    i32 614, label %46
    i32 616, label %46
  ], !dbg !1667

38:                                               ; preds = %34, %26, %22, %37
  %39 = phi i1 [ false, %34 ], [ false, %22 ], [ false, %26 ], [ true, %37 ]
  %40 = phi i32 [ %35, %34 ], [ -1, %22 ], [ -1, %26 ], [ %35, %37 ]
  %41 = phi i1 [ true, %34 ], [ %23, %22 ], [ %29, %26 ], [ true, %37 ]
  %42 = phi i1 [ true, %34 ], [ %25, %22 ], [ %32, %26 ], [ true, %37 ]
    #dbg_value(i1 false, !1623, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1659)
  %43 = icmp ult i32 %2, 5, !dbg !1668
  %44 = and i1 %43, %39, !dbg !1670
  %45 = select i1 %41, i1 %42, i1 false, !dbg !1671
  br label %48, !dbg !1674

46:                                               ; preds = %37, %37, %37
    #dbg_value(i1 true, !1623, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1659)
  %47 = icmp ult i32 %2, 5, !dbg !1675
  br i1 %47, label %106, label %48, !dbg !1676

48:                                               ; preds = %38, %46
  %49 = phi i1 [ %45, %38 ], [ true, %46 ]
  %50 = phi i32 [ %40, %38 ], [ %35, %46 ]
  %51 = phi i1 [ %44, %38 ], [ false, %46 ]
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 3696, !dbg !1677
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !1678
  tail call void @BtlSuper_GetStagePlacement(ptr noundef %12, i32 noundef %1, i32 noundef %2, ptr noundef nonnull %52, ptr noundef nonnull %53) #7, !dbg !1679
  %54 = add i32 %2, -1
  %55 = icmp ult i32 %54, 2
  %56 = and i1 %55, %49, !dbg !1671
  br i1 %56, label %57, label %71, !dbg !1671

57:                                               ; preds = %48
  %58 = tail call i32 @Battle_GetStage() #7, !dbg !1680
  %59 = tail call i32 @PortStages_ImportedArena(i32 noundef %58) #7, !dbg !1681
  %60 = icmp eq i32 %59, 2, !dbg !1682
  br i1 %60, label %61, label %71, !dbg !1683

61:                                               ; preds = %57
  %62 = tail call i32 @BtlSuper_GetId(ptr noundef %12, i32 noundef %1) #7, !dbg !1684
  %63 = icmp eq i32 %62, 710, !dbg !1685
  br i1 %63, label %64, label %71, !dbg !1686

64:                                               ; preds = %61
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 3700, !dbg !1687
  %66 = load float, ptr %65, align 4, !dbg !1689
  %67 = fadd float %66, -6.500000e+01, !dbg !1690
  store float %67, ptr %65, align 4, !dbg !1691
  %68 = load i32, ptr @gGsFrame, align 4, !dbg !1692
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1693
  %70 = load i32, ptr %69, align 4, !dbg !1693
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.5, i32 noundef %68, i32 noundef %70, i32 noundef %2, i32 noundef 65) #7, !dbg !1694
  br label %71, !dbg !1695

71:                                               ; preds = %64, %61, %57, %48
  br i1 %51, label %72, label %114, !dbg !1670

72:                                               ; preds = %71
    #dbg_assign(i1 poison, !1635, !DIExpression(), !1640, ptr %6, !DIExpression(), !1636)
    #dbg_value(ptr %0, !1630, !DIExpression(), !1636)
    #dbg_value(ptr %12, !1631, !DIExpression(), !1636)
    #dbg_value(i32 %2, !1632, !DIExpression(), !1636)
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1696
  %74 = load i32, ptr %73, align 4, !dbg !1697
    #dbg_value(i32 %74, !1633, !DIExpression(), !1636)
  %75 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1698
  %76 = load i32, ptr %75, align 4, !dbg !1699
    #dbg_value(i32 %76, !1634, !DIExpression(), !1636)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1700
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1700
  %77 = icmp ugt i32 %74, 15, !dbg !1701
  %78 = icmp ugt i32 %76, 15
  %79 = select i1 %77, i1 true, i1 %78, !dbg !1703
  br i1 %79, label %103, label %80, !dbg !1703

80:                                               ; preds = %72
  %81 = zext nneg i32 %76 to i64, !dbg !1704
  %82 = getelementptr inbounds nuw %struct.anon, ptr @sLocalCinematic, i64 %81, !dbg !1704
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 32, !dbg !1706
  %84 = load i32, ptr %83, align 8, !dbg !1706
  %85 = icmp eq i32 %84, 0, !dbg !1707
  br i1 %85, label %103, label %86, !dbg !1708

86:                                               ; preds = %80
  %87 = getelementptr inbounds nuw i8, ptr %82, i64 36, !dbg !1709
  %88 = load i32, ptr %87, align 4, !dbg !1709
  %89 = icmp eq i32 %88, 0, !dbg !1711
  br i1 %89, label %90, label %95, !dbg !1712

90:                                               ; preds = %86
  %91 = call i32 @BtlStage_GetPlace(ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !1713
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %52) #7, !dbg !1715
  %92 = getelementptr inbounds nuw i8, ptr %82, i64 16, !dbg !1716
  call void @Vec4_Sub(ptr noundef nonnull %92, ptr noundef nonnull %82, ptr noundef nonnull %5) #7, !dbg !1717
  %93 = getelementptr inbounds nuw i8, ptr %82, i64 28, !dbg !1718
  store float 0.000000e+00, ptr %93, align 4, !dbg !1719
  store i32 1, ptr %87, align 4, !dbg !1720
  %94 = load i32, ptr @gGsFrame, align 4, !dbg !1721
  call void @Port_Dbg3(ptr noundef nonnull @.str.6, i32 noundef %94, i32 noundef %76, i32 noundef range(i32 0, 5) %2, i32 noundef 0) #7, !dbg !1722
  br label %95, !dbg !1723

95:                                               ; preds = %90, %86
  %96 = zext nneg i32 %74 to i64, !dbg !1724
  %97 = getelementptr inbounds nuw %struct.Vec4, ptr @sLocalPlacementShift, i64 %96, !dbg !1724
  %98 = getelementptr inbounds nuw i8, ptr %82, i64 16, !dbg !1725
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %97, ptr noundef nonnull align 8 dereferenceable(16) %98, i64 16, i1 false), !dbg !1726
  %99 = load i32, ptr @gGsFrame, align 4, !dbg !1727
  %100 = getelementptr inbounds nuw i32, ptr @sLocalPlacementFrame, i64 %96, !dbg !1728
  store i32 %99, ptr %100, align 4, !dbg !1729
  %101 = getelementptr inbounds nuw i8, ptr @sLocalPlacementPending, i64 %96, !dbg !1730
  store i8 1, ptr %101, align 1, !dbg !1731
  %102 = load i32, ptr %73, align 4, !dbg !1732
  br label %103, !dbg !1733

103:                                              ; preds = %72, %80, %95
  %104 = phi i32 [ %74, %72 ], [ %74, %80 ], [ %102, %95 ], !dbg !1732
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1733
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1733
  %105 = load i32, ptr @gGsFrame, align 4, !dbg !1734
  call void @Port_Case06BlendPhase(i32 noundef %104, i32 noundef %105, i32 noundef %50, i32 noundef %2, i32 noundef %3) #7, !dbg !1735
  br label %114, !dbg !1736

106:                                              ; preds = %46
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1737
  %108 = load i32, ptr %107, align 4, !dbg !1737
  %109 = load i32, ptr @gGsFrame, align 4, !dbg !1739
  tail call void @Port_Case06BlendPhase(i32 noundef %108, i32 noundef %109, i32 noundef %35, i32 noundef %2, i32 noundef %3) #7, !dbg !1740
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1741
  %111 = load i32, ptr %110, align 4, !dbg !1741
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !1742
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1742
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.4, i32 noundef %111, i32 noundef %113, i32 noundef %1, i32 noundef %2) #7, !dbg !1743
  br label %115

114:                                              ; preds = %71, %103
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 246) #7, !dbg !1744
  br label %115, !dbg !1745

115:                                              ; preds = %106, %114
  ret void, !dbg !1746
}

; Function Attrs: noimplicitfloat
declare !dbg !1747 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1748 dso_local i32 @BtlSuper_GetId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1749 dso_local void @Port_Case06BlendPhase(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1752 dso_local void @BtlSuper_GetStagePlacement(ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1755 dso_local i32 @PortStages_ImportedArena(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1756 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_RequestPlaceOnPath(ptr noundef %0) local_unnamed_addr #0 !dbg !1757 {
    #dbg_value(ptr %0, !1759, !DIExpression(), !1760)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 248) #7, !dbg !1761
  ret void, !dbg !1762
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlChar_ClearSnapshots(ptr noundef writeonly captures(none) initializes((960, 964)) %0) local_unnamed_addr #6 !dbg !1763 {
    #dbg_value(ptr %0, !1765, !DIExpression(), !1766)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !1767
  store i32 0, ptr %2, align 4, !dbg !1768
  ret void, !dbg !1769
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_Snapshot(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1770 {
    #dbg_value(ptr %0, !1772, !DIExpression(), !1776)
    #dbg_value(ptr %1, !1773, !DIExpression(), !1776)
    #dbg_value(ptr %2, !1774, !DIExpression(), !1776)
    #dbg_value(i32 %3, !1775, !DIExpression(), !1776)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1777
  %6 = sext i32 %3 to i64, !dbg !1778
  %7 = getelementptr inbounds %struct.Vec4, ptr %5, i64 %6, !dbg !1778
  tail call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %1) #7, !dbg !1779
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 848, !dbg !1780
  %9 = getelementptr inbounds %struct.Vec4, ptr %8, i64 %6, !dbg !1781
  tail call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %2) #7, !dbg !1782
  %10 = shl nuw i32 1, %3, !dbg !1783
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !1784
  %12 = load i32, ptr %11, align 4, !dbg !1785
  %13 = or i32 %12, %10, !dbg !1786
  store i32 %13, ptr %11, align 4, !dbg !1787
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 832, !dbg !1788
  tail call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %1) #7, !dbg !1789
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 944, !dbg !1790
  tail call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %2) #7, !dbg !1791
  %16 = load i32, ptr %11, align 4, !dbg !1792
  %17 = or i32 %16, 64, !dbg !1793
  store i32 %17, ptr %11, align 4, !dbg !1794
  ret void, !dbg !1795
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_Snapshot(i32 noundef %0) local_unnamed_addr #0 !dbg !1796 {
    #dbg_value(i32 %0, !1800, !DIExpression(), !1806)
    #dbg_value(i32 0, !1801, !DIExpression(), !1806)
  %2 = tail call i32 @BtlChar_GetCount() #7, !dbg !1807
  %3 = icmp sgt i32 %2, 0, !dbg !1808
  br i1 %3, label %4, label %28, !dbg !1809

4:                                                ; preds = %1
  %5 = sext i32 %0 to i64
  %6 = shl nuw i32 1, %0
  br label %7, !dbg !1809

7:                                                ; preds = %4, %7
  %8 = phi i32 [ 0, %4 ], [ %25, %7 ]
    #dbg_value(i32 %8, !1801, !DIExpression(), !1806)
  %9 = tail call ptr @BtlChar_Get(i32 noundef %8) #7, !dbg !1810
    #dbg_value(ptr addrspace(271) poison, !1802, !DIExpression(), !1811)
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %9) #7, !dbg !1812
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1813
    #dbg_value(ptr addrspace(271) %11, !1805, !DIExpression(), !1811)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1814
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1815
    #dbg_value(ptr %9, !1772, !DIExpression(), !1816)
    #dbg_value(ptr %10, !1773, !DIExpression(), !1816)
    #dbg_value(ptr %13, !1774, !DIExpression(), !1816)
    #dbg_value(i32 %0, !1775, !DIExpression(), !1816)
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 736, !dbg !1818
  %15 = getelementptr inbounds %struct.Vec4, ptr %14, i64 %5, !dbg !1819
  tail call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %10) #7, !dbg !1820
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 848, !dbg !1821
  %17 = getelementptr inbounds %struct.Vec4, ptr %16, i64 %5, !dbg !1822
  tail call void @Vec4_Copy(ptr noundef nonnull %17, ptr noundef %13) #7, !dbg !1823
  %18 = getelementptr inbounds nuw i8, ptr %9, i64 960, !dbg !1824
  %19 = load i32, ptr %18, align 4, !dbg !1825
  %20 = or i32 %19, %6, !dbg !1826
  store i32 %20, ptr %18, align 4, !dbg !1827
  %21 = getelementptr inbounds nuw i8, ptr %9, i64 832, !dbg !1828
  tail call void @Vec4_Copy(ptr noundef nonnull %21, ptr noundef %10) #7, !dbg !1829
  %22 = getelementptr inbounds nuw i8, ptr %9, i64 944, !dbg !1830
  tail call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef %13) #7, !dbg !1831
  %23 = load i32, ptr %18, align 4, !dbg !1832
  %24 = or i32 %23, 64, !dbg !1833
  store i32 %24, ptr %18, align 4, !dbg !1834
  %25 = add nuw nsw i32 %8, 1, !dbg !1835
    #dbg_value(i32 %25, !1801, !DIExpression(), !1806)
  %26 = tail call i32 @BtlChar_GetCount() #7, !dbg !1807
  %27 = icmp slt i32 %25, %26, !dbg !1836
  br i1 %27, label %7, label %28, !dbg !1837, !llvm.loop !1838

28:                                               ; preds = %7, %1
  ret void, !dbg !1841
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_GetSnapPos(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1842 {
    #dbg_value(ptr %0, !1846, !DIExpression(), !1854)
    #dbg_value(ptr %1, !1847, !DIExpression(), !1854)
    #dbg_value(i32 %2, !1848, !DIExpression(), !1854)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !1855
  %5 = load i32, ptr %4, align 4, !dbg !1855
  %6 = shl nuw i32 1, %2, !dbg !1856
  %7 = and i32 %5, %6, !dbg !1857
  %8 = icmp eq i32 %7, 0, !dbg !1858
  br i1 %8, label %13, label %9, !dbg !1859

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1860
  %11 = sext i32 %2 to i64, !dbg !1862
  %12 = getelementptr inbounds %struct.Vec4, ptr %10, i64 %11, !dbg !1862
  br label %15, !dbg !1863

13:                                               ; preds = %3
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !1864
    #dbg_value(ptr %14, !1849, !DIExpression(), !1865)
    #dbg_value(ptr %1, !1853, !DIExpression(), !1865)
  br label %15

15:                                               ; preds = %13, %9
  %16 = phi ptr [ %14, %13 ], [ %12, %9 ]
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %16) #7, !dbg !1866
  ret void, !dbg !1867
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_GetSnapRot(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1868 {
    #dbg_value(ptr %0, !1870, !DIExpression(), !1878)
    #dbg_value(ptr %1, !1871, !DIExpression(), !1878)
    #dbg_value(i32 %2, !1872, !DIExpression(), !1878)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !1879
  %5 = load i32, ptr %4, align 4, !dbg !1879
  %6 = shl nuw i32 1, %2, !dbg !1880
  %7 = and i32 %5, %6, !dbg !1881
  %8 = icmp eq i32 %7, 0, !dbg !1882
  br i1 %8, label %13, label %9, !dbg !1883

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 848, !dbg !1884
  %11 = sext i32 %2 to i64, !dbg !1886
  %12 = getelementptr inbounds %struct.Vec4, ptr %10, i64 %11, !dbg !1886
  br label %16, !dbg !1887

13:                                               ; preds = %3
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !1888
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !1889
    #dbg_value(ptr %15, !1873, !DIExpression(), !1890)
    #dbg_value(ptr %1, !1877, !DIExpression(), !1890)
  br label %16

16:                                               ; preds = %13, %9
  %17 = phi ptr [ %15, %13 ], [ %12, %9 ]
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %17) #7, !dbg !1891
  ret void, !dbg !1892
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_GetSnapDelta(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1893 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1903
    #dbg_assign(i1 poison, !1901, !DIExpression(), !1903, ptr %5, !DIExpression(), !1904)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1905
    #dbg_assign(i1 poison, !1902, !DIExpression(), !1905, ptr %6, !DIExpression(), !1904)
    #dbg_value(ptr %0, !1897, !DIExpression(), !1904)
    #dbg_value(ptr %1, !1898, !DIExpression(), !1904)
    #dbg_value(i32 %2, !1899, !DIExpression(), !1904)
    #dbg_value(i32 %3, !1900, !DIExpression(), !1904)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1906
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1907
    #dbg_value(ptr %0, !1846, !DIExpression(), !1908)
    #dbg_value(ptr %5, !1847, !DIExpression(), !1908)
    #dbg_value(i32 %2, !1848, !DIExpression(), !1908)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !1910
  %8 = load i32, ptr %7, align 4, !dbg !1910
  %9 = shl nuw i32 1, %2, !dbg !1911
  %10 = and i32 %8, %9, !dbg !1912
  %11 = icmp eq i32 %10, 0, !dbg !1913
  br i1 %11, label %16, label %12, !dbg !1914

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1915
  %14 = sext i32 %2 to i64, !dbg !1916
  %15 = getelementptr inbounds %struct.Vec4, ptr %13, i64 %14, !dbg !1916
  br label %18, !dbg !1917

16:                                               ; preds = %4
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !1918
    #dbg_value(ptr %17, !1849, !DIExpression(), !1919)
    #dbg_value(ptr %5, !1853, !DIExpression(), !1919)
  br label %18

18:                                               ; preds = %12, %16
  %19 = phi ptr [ %17, %16 ], [ %15, %12 ]
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %19) #7, !dbg !1920
    #dbg_value(ptr %0, !1846, !DIExpression(), !1921)
    #dbg_value(ptr %6, !1847, !DIExpression(), !1921)
    #dbg_value(i32 %3, !1848, !DIExpression(), !1921)
  %20 = load i32, ptr %7, align 4, !dbg !1923
  %21 = shl nuw i32 1, %3, !dbg !1924
  %22 = and i32 %20, %21, !dbg !1925
  %23 = icmp eq i32 %22, 0, !dbg !1926
  br i1 %23, label %28, label %24, !dbg !1927

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1928
  %26 = sext i32 %3 to i64, !dbg !1929
  %27 = getelementptr inbounds %struct.Vec4, ptr %25, i64 %26, !dbg !1929
  br label %30, !dbg !1930

28:                                               ; preds = %18
  %29 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !1931
    #dbg_value(ptr %29, !1849, !DIExpression(), !1932)
    #dbg_value(ptr %6, !1853, !DIExpression(), !1932)
  br label %30

30:                                               ; preds = %24, %28
  %31 = phi ptr [ %29, %28 ], [ %27, %24 ]
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %31) #7, !dbg !1933
  call void @Vec4_Sub(ptr noundef %1, ptr noundef nonnull %6, ptr noundef nonnull %5) #7, !dbg !1934
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1935
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1935
  ret void, !dbg !1936
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_GetMoveSince(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1937 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1947
    #dbg_assign(i1 poison, !1942, !DIExpression(), !1947, ptr %4, !DIExpression(), !1948)
    #dbg_value(ptr %0, !1939, !DIExpression(), !1948)
    #dbg_value(ptr %1, !1940, !DIExpression(), !1948)
    #dbg_value(i32 %2, !1941, !DIExpression(), !1948)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1949
    #dbg_value(ptr %0, !1846, !DIExpression(), !1950)
    #dbg_value(ptr %4, !1847, !DIExpression(), !1950)
    #dbg_value(i32 %2, !1848, !DIExpression(), !1950)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 960, !dbg !1952
  %6 = load i32, ptr %5, align 4, !dbg !1952
  %7 = shl nuw i32 1, %2, !dbg !1953
  %8 = and i32 %6, %7, !dbg !1954
  %9 = icmp eq i32 %8, 0, !dbg !1955
  br i1 %9, label %14, label %10, !dbg !1956

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1957
  %12 = sext i32 %2 to i64, !dbg !1958
  %13 = getelementptr inbounds %struct.Vec4, ptr %11, i64 %12, !dbg !1958
  br label %16, !dbg !1959

14:                                               ; preds = %3
  %15 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !1960
    #dbg_value(ptr %15, !1849, !DIExpression(), !1961)
    #dbg_value(ptr %4, !1853, !DIExpression(), !1961)
  br label %16

16:                                               ; preds = %10, %14
  %17 = phi ptr [ %15, %14 ], [ %13, %10 ]
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %17) #7, !dbg !1962
    #dbg_value(ptr %4, !1943, !DIExpression(), !1963)
  %18 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !1964
    #dbg_value(ptr %18, !1945, !DIExpression(), !1963)
    #dbg_value(ptr %1, !1946, !DIExpression(), !1963)
  call void @Vec4_Sub(ptr noundef %1, ptr noundef %18, ptr noundef nonnull %4) #7, !dbg !1965
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1966
  ret void, !dbg !1967
}

; Function Attrs: noimplicitfloat
declare !dbg !1968 dso_local i32 @Port_StoryHeld(i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!212, !213, !214, !215, !216, !217, !218}
!llvm.ident = !{!219}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 244, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_char_ctl_d.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 17)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "sLocalCinematic", scope: !9, file: !2, line: 236, type: !205, isLocal: true, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C89, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !25, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!11 = !{!12, !22, !24}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !14, line: 13, baseType: !15)
!14 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !14, line: 8, size: 128, elements: !16)
!16 = !{!17, !19, !20, !21}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !15, file: !14, line: 9, baseType: !18, size: 32)
!18 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !15, file: !14, line: 10, baseType: !18, size: 32, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !15, file: !14, line: 11, baseType: !18, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !15, file: !14, line: 12, baseType: !18, size: 32, offset: 96)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !23, line: 18, baseType: !24)
!23 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!24 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!25 = !{!0, !26, !165, !170, !175, !180, !182, !7, !187, !190, !193, !196, !198, !200}
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(name: "trace", scope: !28, file: !2, line: 311, type: !38, isLocal: true, isDefinition: true)
!28 = distinct !DISubprogram(name: "BtlChar_PlaceRelative", scope: !2, file: !2, line: 283, type: !29, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !137, keyInstructions: true)
!29 = !DISubroutineType(types: !30)
!30 = !{null, !31}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlChr", file: !33, line: 204, baseType: !34)
!33 = !DIFile(filename: "include/battle/btl_char_ctl.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlChr", file: !33, line: 171, size: 45056, elements: !35)
!35 = !{!36, !39, !40, !41, !42, !68, !72, !76, !77, !78, !82, !86, !90, !91, !95, !96, !97, !98, !99, !103, !104, !105, !106, !107, !108, !112, !113, !117, !118, !119, !123, !133}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !34, file: !33, line: 172, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !23, line: 17, baseType: !38)
!38 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !34, file: !33, line: 173, baseType: !37, size: 32, offset: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !34, file: !33, line: 174, baseType: !37, size: 32, offset: 64)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !34, file: !33, line: 175, baseType: !37, size: 32, offset: 96)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !34, file: !33, line: 176, baseType: !43, size: 1920, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlPose", file: !33, line: 109, baseType: !44)
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlPose", file: !33, line: 92, size: 1920, elements: !45)
!45 = !{!46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !57, !58, !59, !60, !61, !62}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !44, file: !33, line: 93, baseType: !13, size: 128)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !44, file: !33, line: 94, baseType: !13, size: 128, offset: 128)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !44, file: !33, line: 95, baseType: !13, size: 128, offset: 256)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !44, file: !33, line: 96, baseType: !13, size: 128, offset: 384)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !44, file: !33, line: 97, baseType: !13, size: 128, offset: 512)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "rootPos", scope: !44, file: !33, line: 98, baseType: !13, size: 128, offset: 640)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "rootRot", scope: !44, file: !33, line: 99, baseType: !13, size: 128, offset: 768)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !44, file: !33, line: 100, baseType: !13, size: 128, offset: 896)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !44, file: !33, line: 101, baseType: !13, size: 128, offset: 1024)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !44, file: !33, line: 102, baseType: !56, size: 32, offset: 1152)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !23, line: 21, baseType: !18)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "heading", scope: !44, file: !33, line: 103, baseType: !56, size: 32, offset: 1184)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !44, file: !33, line: 104, baseType: !56, size: 32, offset: 1216)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !44, file: !33, line: 105, baseType: !56, size: 32, offset: 1248)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "leanX", scope: !44, file: !33, line: 106, baseType: !56, size: 32, offset: 1280)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "leanZ", scope: !44, file: !33, line: 107, baseType: !56, size: 32, offset: 1312)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !44, file: !33, line: 108, baseType: !63, size: 576, offset: 1344)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 576, elements: !66)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !23, line: 14, baseType: !65)
!65 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!66 = !{!67}
!67 = !DISubrange(count: 72)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !34, file: !33, line: 177, baseType: !69, size: 3840, offset: 2048)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 3840, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 480)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "snapPos", scope: !34, file: !33, line: 178, baseType: !73, size: 896, offset: 5888)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 896, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 7)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "snapRot", scope: !34, file: !33, line: 179, baseType: !73, size: 896, offset: 6784)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "snapMask", scope: !34, file: !33, line: 180, baseType: !22, size: 32, offset: 7680)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C4", scope: !34, file: !33, line: 181, baseType: !79, size: 736, offset: 7712)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 736, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 92)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "camEye", scope: !34, file: !33, line: 182, baseType: !83, size: 96, offset: 8448)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 96, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 3)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk42C", scope: !34, file: !33, line: 183, baseType: !87, size: 928, offset: 8544)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 928, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 116)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "camYaw", scope: !34, file: !33, line: 184, baseType: !56, size: 32, offset: 9472)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !34, file: !33, line: 185, baseType: !92, size: 10016, offset: 9504)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 10016, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 1252)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !34, file: !33, line: 186, baseType: !56, size: 32, offset: 19520)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk98C", scope: !34, file: !33, line: 187, baseType: !92, size: 10016, offset: 19552)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "relPos", scope: !34, file: !33, line: 188, baseType: !13, size: 128, offset: 29568)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "relRot", scope: !34, file: !33, line: 189, baseType: !13, size: 128, offset: 29696)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unkE90", scope: !34, file: !33, line: 190, baseType: !100, size: 8320, offset: 29824)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 8320, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 1040)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "savedPos", scope: !34, file: !33, line: 191, baseType: !13, size: 128, offset: 38144)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "savedRot", scope: !34, file: !33, line: 192, baseType: !13, size: 128, offset: 38272)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "savedArea", scope: !34, file: !33, line: 193, baseType: !37, size: 32, offset: 38400)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "savedFlagF", scope: !34, file: !33, line: 194, baseType: !37, size: 32, offset: 38432)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "savedFlagE", scope: !34, file: !33, line: 195, baseType: !37, size: 32, offset: 38464)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk12CC", scope: !34, file: !33, line: 196, baseType: !109, size: 544, offset: 38496)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 544, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 68)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk1310", scope: !34, file: !33, line: 197, baseType: !13, size: 128, offset: 39040)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk1320", scope: !34, file: !33, line: 198, baseType: !114, size: 4608, offset: 39168)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 4608, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 576)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "warpPos", scope: !34, file: !33, line: 199, baseType: !13, size: 128, offset: 43776)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "warpRot", scope: !34, file: !33, line: 200, baseType: !13, size: 128, offset: 43904)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk1580", scope: !34, file: !33, line: 201, baseType: !120, size: 256, offset: 44032)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 256, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "look", scope: !34, file: !33, line: 202, baseType: !124, size: 384, offset: 44288)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlLook", file: !33, line: 168, baseType: !125)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlLook", file: !33, line: 161, size: 384, elements: !126)
!126 = !{!127, !128, !129, !130, !131, !132}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !125, file: !33, line: 162, baseType: !13, size: 128)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !125, file: !33, line: 163, baseType: !13, size: 128, offset: 128)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !125, file: !33, line: 164, baseType: !56, size: 32, offset: 256)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !125, file: !33, line: 165, baseType: !37, size: 32, offset: 288)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "tracking", scope: !125, file: !33, line: 166, baseType: !37, size: 32, offset: 320)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "snap", scope: !125, file: !33, line: 167, baseType: !37, size: 32, offset: 352)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk15D0", scope: !34, file: !33, line: 203, baseType: !134, size: 384, offset: 44672)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 384, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 48)
!137 = !{!138, !139, !140, !141, !144, !147, !152, !158, !163, !164}
!138 = !DILocalVariable(name: "chr", arg: 1, scope: !28, file: !2, line: 283, type: !31)
!139 = !DILocalVariable(name: "pos", scope: !28, file: !2, line: 284, type: !13)
!140 = !DILocalVariable(name: "rot", scope: !28, file: !2, line: 285, type: !13)
!141 = !DILocalVariable(name: "area", scope: !142, file: !2, line: 288, type: !37)
!142 = distinct !DILexicalBlock(scope: !143, file: !2, line: 287, column: 38)
!143 = distinct !DILexicalBlock(scope: !28, file: !2, line: 287, column: 9)
!144 = !DILocalVariable(name: "object", scope: !145, file: !2, line: 294, type: !146)
!145 = distinct !DILexicalBlock(scope: !142, file: !2, line: 292, column: 9)
!146 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!147 = !DILocalVariable(name: "localArea", scope: !148, file: !2, line: 298, type: !37)
!148 = distinct !DILexicalBlock(scope: !149, file: !2, line: 297, column: 67)
!149 = distinct !DILexicalBlock(scope: !150, file: !2, line: 297, column: 21)
!150 = distinct !DILexicalBlock(scope: !151, file: !2, line: 295, column: 69)
!151 = distinct !DILexicalBlock(scope: !145, file: !2, line: 295, column: 17)
!152 = !DILocalVariable(name: "before", scope: !153, file: !2, line: 317, type: !156)
!153 = distinct !DILexicalBlock(scope: !154, file: !2, line: 316, column: 24)
!154 = distinct !DILexicalBlock(scope: !155, file: !2, line: 316, column: 17)
!155 = distinct !DILexicalBlock(scope: !142, file: !2, line: 310, column: 9)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!158 = !DILocalVariable(name: "x", scope: !153, file: !2, line: 319, type: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !28, file: !2, line: 319, size: 32, elements: !160)
!160 = !{!161, !162}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !159, file: !2, line: 319, baseType: !56, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !159, file: !2, line: 319, baseType: !37, size: 32)
!163 = !DILocalVariable(name: "y", scope: !153, file: !2, line: 319, type: !159)
!164 = !DILocalVariable(name: "z", scope: !153, file: !2, line: 319, type: !159)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(scope: null, file: !2, line: 315, type: !167, isLocal: true, isDefinition: true)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 232, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 29)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !2, line: 318, type: !172, isLocal: true, isDefinition: true)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !173)
!173 = !{!174}
!174 = !DISubrange(count: 16)
!175 = !DIGlobalVariableExpression(var: !176, expr: !DIExpression())
!176 = distinct !DIGlobalVariable(scope: null, file: !2, line: 320, type: !177, isLocal: true, isDefinition: true)
!177 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 240, elements: !178)
!178 = !{!179}
!179 = !DISubrange(count: 30)
!180 = !DIGlobalVariableExpression(var: !181, expr: !DIExpression())
!181 = distinct !DIGlobalVariable(scope: null, file: !2, line: 662, type: !177, isLocal: true, isDefinition: true)
!182 = !DIGlobalVariableExpression(var: !183, expr: !DIExpression())
!183 = distinct !DIGlobalVariable(scope: null, file: !2, line: 675, type: !184, isLocal: true, isDefinition: true)
!184 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 264, elements: !185)
!185 = !{!186}
!186 = !DISubrange(count: 33)
!187 = !DIGlobalVariableExpression(var: !188, expr: !DIExpression())
!188 = distinct !DIGlobalVariable(name: "sLocalPlacementShift", scope: !9, file: !2, line: 237, type: !189, isLocal: true, isDefinition: true)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2048, elements: !173)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(name: "sLocalPlacementFrame", scope: !9, file: !2, line: 238, type: !192, isLocal: true, isDefinition: true)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 512, elements: !173)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(name: "sLocalPlacementPending", scope: !9, file: !2, line: 239, type: !195, isLocal: true, isDefinition: true)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 128, elements: !173)
!196 = !DIGlobalVariableExpression(var: !197, expr: !DIExpression())
!197 = distinct !DIGlobalVariable(name: "sGrabPartner", scope: !9, file: !2, line: 483, type: !195, isLocal: true, isDefinition: true)
!198 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression())
!199 = distinct !DIGlobalVariable(name: "sGrabInterrupted", scope: !9, file: !2, line: 484, type: !195, isLocal: true, isDefinition: true)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(scope: null, file: !2, line: 275, type: !202, isLocal: true, isDefinition: true)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 41)
!205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !206, size: 5120, elements: !173)
!206 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2, line: 231, size: 320, elements: !207)
!207 = !{!208, !209, !210, !211}
!208 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !206, file: !2, line: 232, baseType: !13, size: 128)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "shift", scope: !206, file: !2, line: 233, baseType: !13, size: 128, offset: 128)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "initialized", scope: !206, file: !2, line: 234, baseType: !38, size: 32, offset: 256)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "anchored", scope: !206, file: !2, line: 235, baseType: !38, size: 32, offset: 288)
!212 = !{i32 7, !"Dwarf Version", i32 4}
!213 = !{i32 2, !"Debug Info Version", i32 3}
!214 = !{i32 1, !"wchar_size", i32 2}
!215 = !{i32 8, !"PIC Level", i32 2}
!216 = !{i32 7, !"uwtable", i32 2}
!217 = !{i32 1, !"MaxTLSAlign", i32 65536}
!218 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!219 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!220 = distinct !DISubprogram(name: "BtlChar_ObjToPose", scope: !2, file: !2, line: 77, type: !29, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !221, keyInstructions: true)
!221 = !{!222, !223, !292, !294, !316, !317, !319}
!222 = !DILocalVariable(name: "chr", arg: 1, scope: !220, file: !2, line: 77, type: !31)
!223 = !DILocalVariable(name: "obj", scope: !220, file: !2, line: 78, type: !224)
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !225, size: 32)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlObj", file: !33, line: 155, baseType: !226)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlObj", file: !33, line: 133, size: 32032, elements: !227)
!227 = !{!228, !232, !248, !252, !253, !254, !255, !259, !260, !261, !265, !266, !270, !271, !275, !283, !284, !285, !286, !287, !291}
!228 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !226, file: !33, line: 134, baseType: !229, size: 18944)
!229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 18944, elements: !230)
!230 = !{!231}
!231 = !DISubrange(count: 2368)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !226, file: !33, line: 135, baseType: !233, size: 32, offset: 18944)
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 32)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlParam", file: !33, line: 130, baseType: !235)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlParam", file: !33, line: 123, size: 6824, elements: !236)
!236 = !{!237, !241, !242, !243, !244, !247}
!237 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !235, file: !33, line: 124, baseType: !238, size: 6784)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 6784, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 848)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "headYawMax", scope: !235, file: !33, line: 125, baseType: !64, size: 8, offset: 6784)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "headUpMax", scope: !235, file: !33, line: 126, baseType: !64, size: 8, offset: 6792)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "headDownMax", scope: !235, file: !33, line: 127, baseType: !64, size: 8, offset: 6800)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "neckPitch", scope: !235, file: !33, line: 128, baseType: !245, size: 8, offset: 6808)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !23, line: 13, baseType: !246)
!246 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "headPitch", scope: !235, file: !33, line: 129, baseType: !245, size: 8, offset: 6816)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk944", scope: !226, file: !33, line: 136, baseType: !249, size: 96, offset: 18976)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 96, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 12)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !226, file: !33, line: 137, baseType: !13, size: 128, offset: 19072)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !226, file: !33, line: 138, baseType: !13, size: 128, offset: 19200)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "outPos", scope: !226, file: !33, line: 139, baseType: !13, size: 128, offset: 19328)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "unk980", scope: !226, file: !33, line: 140, baseType: !256, size: 1280, offset: 19456)
!256 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 1280, elements: !257)
!257 = !{!258}
!258 = !DISubrange(count: 160)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !226, file: !33, line: 141, baseType: !56, size: 32, offset: 20736)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "area", scope: !226, file: !33, line: 142, baseType: !37, size: 32, offset: 20768)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unkA28", scope: !226, file: !33, line: 143, baseType: !262, size: 4832, offset: 20800)
!262 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 4832, elements: !263)
!263 = !{!264}
!264 = !DISubrange(count: 604)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "unkC84", scope: !226, file: !33, line: 144, baseType: !56, size: 32, offset: 25632)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unkC88", scope: !226, file: !33, line: 145, baseType: !267, size: 352, offset: 25664)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 352, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 44)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "holdNode", scope: !226, file: !33, line: 146, baseType: !37, size: 32, offset: 26016)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unkCB8", scope: !226, file: !33, line: 147, baseType: !272, size: 832, offset: 26048)
!272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 832, elements: !273)
!273 = !{!274}
!274 = !DISubrange(count: 104)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "lean", scope: !226, file: !33, line: 148, baseType: !276, size: 128, offset: 26880)
!276 = !DIDerivedType(tag: DW_TAG_typedef, name: "Quat", file: !14, line: 21, baseType: !277)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Quat", file: !14, line: 16, size: 128, elements: !278)
!278 = !{!279, !280, !281, !282}
!279 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !277, file: !14, line: 17, baseType: !18, size: 32)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !277, file: !14, line: 18, baseType: !18, size: 32, offset: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !277, file: !14, line: 19, baseType: !18, size: 32, offset: 64)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !277, file: !14, line: 20, baseType: !18, size: 32, offset: 96)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "headRot", scope: !226, file: !33, line: 149, baseType: !276, size: 128, offset: 27008)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "neckRot", scope: !226, file: !33, line: 150, baseType: !276, size: 128, offset: 27136)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "headBlend", scope: !226, file: !33, line: 151, baseType: !56, size: 32, offset: 27264)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "neckBlend", scope: !226, file: !33, line: 152, baseType: !56, size: 32, offset: 27296)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !226, file: !33, line: 153, baseType: !288, size: 4672, offset: 27328)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 4672, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 584)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA0", scope: !226, file: !33, line: 154, baseType: !12, size: 32, offset: 32000)
!292 = !DILocalVariable(name: "pose", scope: !220, file: !2, line: 79, type: !293)
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!294 = !DILocalVariable(name: "node", scope: !220, file: !2, line: 80, type: !295)
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlNode", file: !33, line: 120, baseType: !297)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlNode", file: !33, line: 112, size: 1408, elements: !298)
!298 = !{!299, !300, !301, !305, !306, !314, !315}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !297, file: !33, line: 113, baseType: !37, size: 32)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !297, file: !33, line: 114, baseType: !22, size: 32, offset: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !297, file: !33, line: 115, baseType: !302, size: 448, offset: 64)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 448, elements: !303)
!303 = !{!304}
!304 = !DISubrange(count: 56)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !297, file: !33, line: 116, baseType: !13, size: 128, offset: 512)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !297, file: !33, line: 117, baseType: !307, size: 512, offset: 640)
!307 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !14, line: 27, baseType: !308)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !14, line: 25, size: 512, elements: !309)
!309 = !{!310}
!310 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !308, file: !14, line: 26, baseType: !311, size: 512)
!311 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 512, elements: !312)
!312 = !{!313, !313}
!313 = !DISubrange(count: 4)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !297, file: !33, line: 118, baseType: !13, size: 128, offset: 1152)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !297, file: !33, line: 119, baseType: !276, size: 128, offset: 1280)
!316 = !DILocalVariable(name: "q", scope: !220, file: !2, line: 81, type: !276)
!317 = !DILocalVariable(name: "anchor", scope: !318, file: !2, line: 84, type: !13)
!318 = distinct !DILexicalBlock(scope: !220, file: !2, line: 84, column: 5)
!319 = !DILocalVariable(name: "root", scope: !318, file: !2, line: 84, type: !13)
!320 = distinct !DIAssignID()
!321 = !DILocation(line: 0, scope: !220)
!322 = distinct !DIAssignID()
!323 = !DILocation(line: 0, scope: !318)
!324 = distinct !DIAssignID()
!325 = !DILocation(line: 78, column: 38, scope: !220, atomGroup: 1, atomRank: 3)
!326 = !DILocation(line: 78, column: 38, scope: !220, atomGroup: 1, atomRank: 2)
!327 = !DILocation(line: 79, column: 40, scope: !220, atomGroup: 2, atomRank: 3)
!328 = !DILocation(line: 79, column: 40, scope: !220, atomGroup: 2, atomRank: 2)
!329 = !DILocation(line: 81, column: 5, scope: !220)
!330 = !DILocation(line: 84, column: 72, scope: !318)
!331 = !DILocation(line: 85, column: 41, scope: !318)
!332 = !DILocation(line: 85, column: 34, scope: !318)
!333 = !DILocation(line: 85, column: 6, scope: !318)
!334 = !DILocation(line: 85, column: 47, scope: !318)
!335 = !DILocation(line: 85, column: 89, scope: !318)
!336 = !DILocation(line: 85, column: 128, scope: !220)
!337 = !DILocation(line: 89, column: 22, scope: !220)
!338 = !DILocation(line: 89, column: 15, scope: !220)
!339 = !DILocation(line: 89, column: 33, scope: !220)
!340 = !DILocation(line: 89, column: 27, scope: !220)
!341 = !DILocation(line: 89, column: 5, scope: !220)
!342 = !DILocation(line: 90, column: 12, scope: !220, atomGroup: 3, atomRank: 3)
!343 = !DILocation(line: 90, column: 12, scope: !220, atomGroup: 3, atomRank: 2)
!344 = !DILocation(line: 91, column: 14, scope: !345, atomGroup: 4, atomRank: 2)
!345 = distinct !DILexicalBlock(scope: !220, file: !2, line: 91, column: 9)
!346 = !DILocation(line: 0, scope: !345)
!347 = !DILocation(line: 91, column: 14, scope: !345, atomGroup: 4, atomRank: 1)
!348 = !DILocation(line: 92, column: 42, scope: !349)
!349 = distinct !DILexicalBlock(scope: !345, file: !2, line: 91, column: 20)
!350 = !DILocation(line: 92, column: 35, scope: !349)
!351 = !DILocation(line: 92, column: 9, scope: !349)
!352 = !DILocation(line: 93, column: 78, scope: !349)
!353 = !DILocation(line: 93, column: 47, scope: !349)
!354 = !DILocation(line: 93, column: 9, scope: !349)
!355 = !DILocation(line: 94, column: 29, scope: !349)
!356 = !DILocation(line: 94, column: 22, scope: !349)
!357 = !DILocation(line: 94, column: 9, scope: !349)
!358 = !DILocation(line: 95, column: 5, scope: !349)
!359 = !DILocation(line: 96, column: 9, scope: !360)
!360 = distinct !DILexicalBlock(scope: !345, file: !2, line: 95, column: 12)
!361 = !DILocation(line: 97, column: 29, scope: !360)
!362 = !DILocation(line: 97, column: 22, scope: !360)
!363 = !DILocation(line: 97, column: 9, scope: !360)
!364 = !DILocation(line: 99, column: 1, scope: !220)
!365 = !DILocation(line: 99, column: 1, scope: !220, atomGroup: 5, atomRank: 1)
!366 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 49, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubroutineType(types: !368)
!368 = !{!369, !31}
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !225, size: 64)
!370 = !DISubprogram(name: "BtlChar_GetPos", scope: !2, file: !2, line: 50, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!371 = !DISubroutineType(types: !372)
!372 = !{!373, !31}
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!374 = !DISubprogram(name: "Vec4_Add", scope: !2, file: !2, line: 32, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!375 = !DISubroutineType(types: !376)
!376 = !{null, !377, !377, !377}
!377 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!378 = !DISubprogram(name: "Port_GiantRootPosition", scope: !2, file: !2, line: 84, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !381, !377, !383}
!381 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !382, size: 64)
!382 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!384 = !DISubprogram(name: "Vec4_Sub", scope: !2, file: !2, line: 33, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!385 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 31, type: !386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!386 = !DISubroutineType(types: !387)
!387 = !{null, !377, !377}
!388 = !DISubprogram(name: "BtlObj_GetNode", scope: !2, file: !2, line: 74, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!389 = !DISubroutineType(types: !390)
!390 = !{!391, !369, !37}
!391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 64)
!392 = !DISubprogram(name: "Quat_ToEuler", scope: !14, file: !14, line: 49, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!393 = !DISubroutineType(types: !394)
!394 = !{null, !377, !395}
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 64)
!396 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !2, file: !2, line: 41, type: !397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !377}
!399 = !DISubprogram(name: "Vec4_SetZero", scope: !2, file: !2, line: 42, type: !397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = distinct !DISubprogram(name: "BtlChar_PoseToObj", scope: !2, file: !2, line: 102, type: !401, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !403, keyInstructions: true)
!401 = !DISubroutineType(types: !402)
!402 = !{null, !31, !37}
!403 = !{!404, !405, !406, !407, !408, !409, !410, !411}
!404 = !DILocalVariable(name: "chr", arg: 1, scope: !400, file: !2, line: 102, type: !31)
!405 = !DILocalVariable(name: "keepRoot", arg: 2, scope: !400, file: !2, line: 102, type: !37)
!406 = !DILocalVariable(name: "old", scope: !400, file: !2, line: 103, type: !13)
!407 = !DILocalVariable(name: "m", scope: !400, file: !2, line: 104, type: !307)
!408 = !DILocalVariable(name: "v", scope: !400, file: !2, line: 105, type: !13)
!409 = !DILocalVariable(name: "obj", scope: !400, file: !2, line: 106, type: !224)
!410 = !DILocalVariable(name: "pose", scope: !400, file: !2, line: 107, type: !293)
!411 = !DILocalVariable(name: "apply", scope: !400, file: !2, line: 108, type: !37)
!412 = distinct !DIAssignID()
!413 = !DILocation(line: 0, scope: !400)
!414 = distinct !DIAssignID()
!415 = distinct !DIAssignID()
!416 = !DILocation(line: 103, column: 5, scope: !400)
!417 = !DILocation(line: 104, column: 5, scope: !400)
!418 = !DILocation(line: 105, column: 5, scope: !400)
!419 = !DILocation(line: 106, column: 38, scope: !400, atomGroup: 1, atomRank: 3)
!420 = !DILocation(line: 106, column: 38, scope: !400, atomGroup: 1, atomRank: 2)
!421 = !DILocation(line: 107, column: 40, scope: !400, atomGroup: 2, atomRank: 3)
!422 = !DILocation(line: 107, column: 40, scope: !400, atomGroup: 2, atomRank: 2)
!423 = !DILocation(line: 110, column: 27, scope: !400)
!424 = !DILocation(line: 110, column: 21, scope: !400)
!425 = !DILocation(line: 110, column: 5, scope: !400)
!426 = !DILocation(line: 111, column: 44, scope: !400)
!427 = !DILocation(line: 111, column: 37, scope: !400)
!428 = !DILocation(line: 111, column: 5, scope: !400)
!429 = !DILocation(line: 112, column: 21, scope: !400)
!430 = !DILocation(line: 112, column: 15, scope: !400)
!431 = !DILocation(line: 112, column: 33, scope: !400)
!432 = !DILocation(line: 112, column: 26, scope: !400)
!433 = !DILocation(line: 112, column: 5, scope: !400)
!434 = !DILocation(line: 113, column: 23, scope: !400)
!435 = !DILocation(line: 113, column: 23, scope: !400, atomGroup: 3, atomRank: 2)
!436 = !DILocation(line: 113, column: 10, scope: !400)
!437 = !DILocation(line: 113, column: 16, scope: !400, atomGroup: 3, atomRank: 1)
!438 = !DILocation(line: 115, column: 60, scope: !439)
!439 = distinct !DILexicalBlock(scope: !400, file: !2, line: 115, column: 5)
!440 = !DILocation(line: 115, column: 58, scope: !439)
!441 = !DILocation(line: 115, column: 58, scope: !439, atomGroup: 4, atomRank: 2)
!442 = !DILocation(line: 115, column: 58, scope: !439, atomGroup: 4, atomRank: 1)
!443 = !DILocation(line: 117, column: 9, scope: !444)
!444 = distinct !DILexicalBlock(scope: !400, file: !2, line: 117, column: 9)
!445 = !DILocation(line: 117, column: 9, scope: !444, atomGroup: 5, atomRank: 2)
!446 = !DILocation(line: 122, column: 18, scope: !447, atomGroup: 8, atomRank: 2)
!447 = distinct !DILexicalBlock(scope: !400, file: !2, line: 122, column: 9)
!448 = !DILocation(line: 125, column: 9, scope: !449, atomGroup: 10, atomRank: 2)
!449 = distinct !DILexicalBlock(scope: !400, file: !2, line: 125, column: 9)
!450 = !DILocation(line: 125, column: 9, scope: !449, atomGroup: 10, atomRank: 1)
!451 = !DILocation(line: 126, column: 9, scope: !452)
!452 = distinct !DILexicalBlock(scope: !449, file: !2, line: 125, column: 16)
!453 = !DILocation(line: 127, column: 9, scope: !452)
!454 = !DILocation(line: 128, column: 38, scope: !452)
!455 = !DILocation(line: 128, column: 9, scope: !452)
!456 = !DILocation(line: 129, column: 38, scope: !452)
!457 = !DILocation(line: 129, column: 9, scope: !452)
!458 = !DILocation(line: 130, column: 38, scope: !452)
!459 = !DILocation(line: 130, column: 9, scope: !452)
!460 = !DILocation(line: 131, column: 36, scope: !452)
!461 = !DILocation(line: 131, column: 29, scope: !452)
!462 = !DILocation(line: 131, column: 9, scope: !452)
!463 = !DILocation(line: 132, column: 33, scope: !452)
!464 = !DILocation(line: 132, column: 9, scope: !452)
!465 = !DILocation(line: 133, column: 9, scope: !452)
!466 = !DILocation(line: 134, column: 5, scope: !452)
!467 = !DILocation(line: 135, column: 5, scope: !400)
!468 = !DILocation(line: 136, column: 9, scope: !469)
!469 = distinct !DILexicalBlock(scope: !400, file: !2, line: 136, column: 9)
!470 = !DILocation(line: 136, column: 49, scope: !469, atomGroup: 11, atomRank: 2)
!471 = !DILocation(line: 136, column: 49, scope: !469, atomGroup: 11, atomRank: 1)
!472 = !DILocation(line: 137, column: 9, scope: !473)
!473 = distinct !DILexicalBlock(scope: !469, file: !2, line: 136, column: 66)
!474 = !DILocation(line: 138, column: 5, scope: !473)
!475 = !DILocation(line: 139, column: 5, scope: !400)
!476 = !DILocation(line: 140, column: 1, scope: !400)
!477 = !DILocation(line: 140, column: 1, scope: !400, atomGroup: 12, atomRank: 1)
!478 = !DISubprogram(name: "Port_GiantScale", scope: !2, file: !2, line: 115, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{!18, !381}
!481 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 52, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = !DISubroutineType(types: !483)
!483 = !{!37, !31, !37}
!484 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !2, file: !2, line: 36, type: !485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!485 = !DISubroutineType(types: !486)
!486 = !{null, !487}
!487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !307, size: 64)
!488 = !DISubprogram(name: "Mtx_RotateY", scope: !2, file: !2, line: 40, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !487, !487, !56}
!491 = !DISubprogram(name: "Mtx_RotateX", scope: !2, file: !2, line: 39, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!492 = !DISubprogram(name: "Mtx_RotateZ", scope: !2, file: !2, line: 38, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!493 = !DISubprogram(name: "Mtx_MulVec4", scope: !2, file: !2, line: 37, type: !494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!494 = !DISubroutineType(types: !495)
!495 = !{null, !377, !487, !377}
!496 = !DISubprogram(name: "Vec4_Scale", scope: !2, file: !2, line: 34, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!497 = !DISubroutineType(types: !498)
!498 = !{null, !377, !377, !56}
!499 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 35, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DISubroutineType(types: !501)
!501 = !{!56, !377}
!502 = !DISubprogram(name: "BtlObjXf_Update", scope: !2, file: !2, line: 72, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubroutineType(types: !504)
!504 = !{null, !369}
!505 = distinct !DISubprogram(name: "BtlChar_ApplyRootYaw", scope: !2, file: !2, line: 145, type: !29, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !506, keyInstructions: true)
!506 = !{!507, !508, !509}
!507 = !DILocalVariable(name: "chr", arg: 1, scope: !505, file: !2, line: 145, type: !31)
!508 = !DILocalVariable(name: "pose", scope: !505, file: !2, line: 146, type: !293)
!509 = !DILocalVariable(name: "yaw", scope: !510, file: !2, line: 149, type: !56)
!510 = distinct !DILexicalBlock(scope: !511, file: !2, line: 148, column: 70)
!511 = distinct !DILexicalBlock(scope: !505, file: !2, line: 148, column: 9)
!512 = !DILocation(line: 0, scope: !505)
!513 = !DILocation(line: 146, column: 40, scope: !505, atomGroup: 1, atomRank: 3)
!514 = !DILocation(line: 146, column: 40, scope: !505, atomGroup: 1, atomRank: 2)
!515 = !DILocation(line: 148, column: 9, scope: !511)
!516 = !DILocation(line: 148, column: 9, scope: !511, atomGroup: 2, atomRank: 2)
!517 = !DILocation(line: 148, column: 37, scope: !511, atomGroup: 2, atomRank: 1)
!518 = !DILocation(line: 148, column: 41, scope: !511)
!519 = !DILocation(line: 148, column: 41, scope: !511, atomGroup: 3, atomRank: 2)
!520 = !DILocation(line: 148, column: 37, scope: !511, atomGroup: 3, atomRank: 1)
!521 = !DILocation(line: 149, column: 33, scope: !510)
!522 = !DILocation(line: 149, column: 33, scope: !510, atomGroup: 4, atomRank: 2)
!523 = !DILocation(line: 0, scope: !510)
!524 = !DILocation(line: 151, column: 73, scope: !510)
!525 = !DILocation(line: 151, column: 61, scope: !510)
!526 = !DILocation(line: 151, column: 39, scope: !510, atomGroup: 5, atomRank: 2)
!527 = !DILocation(line: 151, column: 37, scope: !510, atomGroup: 6, atomRank: 1)
!528 = !DILocation(line: 151, column: 15, scope: !510)
!529 = !DILocation(line: 151, column: 23, scope: !510, atomGroup: 5, atomRank: 1)
!530 = !DILocation(line: 152, column: 24, scope: !510)
!531 = !DILocation(line: 152, column: 15, scope: !510)
!532 = !DILocation(line: 152, column: 21, scope: !510)
!533 = !DILocation(line: 152, column: 21, scope: !510, atomGroup: 7, atomRank: 2)
!534 = !DILocation(line: 152, column: 21, scope: !510, atomGroup: 7, atomRank: 1)
!535 = !DILocation(line: 153, column: 5, scope: !510)
!536 = !DILocation(line: 154, column: 1, scope: !505, atomGroup: 8, atomRank: 1)
!537 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !2, file: !2, line: 56, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!538 = !DISubroutineType(types: !539)
!539 = !{!56, !56}
!540 = !DISubprogram(name: "Mathf_Cos", scope: !541, file: !541, line: 15, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!541 = !DIFile(filename: "include/sys/mathf.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!542 = distinct !DISubprogram(name: "BtlChar_UpdateLean", scope: !2, file: !2, line: 157, type: !29, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !543, keyInstructions: true)
!543 = !{!544, !545, !546, !547}
!544 = !DILocalVariable(name: "chr", arg: 1, scope: !542, file: !2, line: 157, type: !31)
!545 = !DILocalVariable(name: "pose", scope: !542, file: !2, line: 158, type: !293)
!546 = !DILocalVariable(name: "obj", scope: !542, file: !2, line: 159, type: !224)
!547 = !DILocalVariable(name: "angles", scope: !542, file: !2, line: 160, type: !13)
!548 = distinct !DIAssignID()
!549 = !DILocation(line: 0, scope: !542)
!550 = !DILocation(line: 158, column: 40, scope: !542, atomGroup: 1, atomRank: 3)
!551 = !DILocation(line: 158, column: 40, scope: !542, atomGroup: 1, atomRank: 2)
!552 = !DILocation(line: 159, column: 38, scope: !542, atomGroup: 2, atomRank: 3)
!553 = !DILocation(line: 159, column: 38, scope: !542, atomGroup: 2, atomRank: 2)
!554 = !DILocation(line: 160, column: 5, scope: !542)
!555 = !DILocation(line: 162, column: 30, scope: !542)
!556 = !DILocation(line: 162, column: 23, scope: !542)
!557 = !DILocation(line: 162, column: 51, scope: !542)
!558 = !DILocation(line: 162, column: 5, scope: !542)
!559 = !DILocation(line: 163, column: 26, scope: !542)
!560 = !DILocation(line: 163, column: 20, scope: !542)
!561 = !DILocation(line: 163, column: 5, scope: !542)
!562 = !DILocation(line: 164, column: 1, scope: !542)
!563 = !DILocation(line: 164, column: 1, scope: !542, atomGroup: 3, atomRank: 1)
!564 = !DISubprogram(name: "Vec4_Set", scope: !2, file: !2, line: 30, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !377, !56, !56, !56, !56}
!567 = !DISubprogram(name: "Quat_FromEuler", scope: !14, file: !14, line: 47, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubroutineType(types: !569)
!569 = !{null, !395, !377}
!570 = distinct !DISubprogram(name: "BtlChar_Place", scope: !2, file: !2, line: 167, type: !571, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !573, keyInstructions: true)
!571 = !DISubroutineType(types: !572)
!572 = !{null, !31, !377, !377, !37}
!573 = !{!574, !575, !576, !577, !578, !579}
!574 = !DILocalVariable(name: "chr", arg: 1, scope: !570, file: !2, line: 167, type: !31)
!575 = !DILocalVariable(name: "pos", arg: 2, scope: !570, file: !2, line: 167, type: !377)
!576 = !DILocalVariable(name: "rot", arg: 3, scope: !570, file: !2, line: 167, type: !377)
!577 = !DILocalVariable(name: "area", arg: 4, scope: !570, file: !2, line: 167, type: !37)
!578 = !DILocalVariable(name: "pose", scope: !570, file: !2, line: 168, type: !293)
!579 = !DILocalVariable(name: "obj", scope: !570, file: !2, line: 169, type: !224)
!580 = !DILocation(line: 0, scope: !570)
!581 = !DILocation(line: 168, column: 40, scope: !570, atomGroup: 1, atomRank: 3)
!582 = !DILocation(line: 168, column: 40, scope: !570, atomGroup: 1, atomRank: 2)
!583 = !DILocation(line: 169, column: 38, scope: !570, atomGroup: 2, atomRank: 3)
!584 = !DILocation(line: 169, column: 38, scope: !570, atomGroup: 2, atomRank: 2)
!585 = !DILocation(line: 171, column: 5, scope: !570)
!586 = !DILocation(line: 172, column: 22, scope: !570)
!587 = !DILocation(line: 172, column: 15, scope: !570)
!588 = !DILocation(line: 172, column: 5, scope: !570)
!589 = !DILocation(line: 173, column: 22, scope: !570)
!590 = !DILocation(line: 173, column: 15, scope: !570)
!591 = !DILocation(line: 173, column: 5, scope: !570)
!592 = !DILocation(line: 174, column: 22, scope: !570)
!593 = !DILocation(line: 174, column: 15, scope: !570)
!594 = !DILocation(line: 174, column: 5, scope: !570)
!595 = !DILocation(line: 175, column: 26, scope: !570)
!596 = !DILocation(line: 175, column: 26, scope: !570, atomGroup: 3, atomRank: 2)
!597 = !DILocation(line: 175, column: 11, scope: !570)
!598 = !DILocation(line: 175, column: 19, scope: !570, atomGroup: 3, atomRank: 1)
!599 = !DILocation(line: 176, column: 11, scope: !570)
!600 = !DILocation(line: 176, column: 17, scope: !570, atomGroup: 4, atomRank: 1)
!601 = !DILocation(line: 177, column: 11, scope: !570)
!602 = !DILocation(line: 177, column: 17, scope: !570, atomGroup: 5, atomRank: 1)
!603 = !DILocation(line: 178, column: 11, scope: !570)
!604 = !DILocation(line: 178, column: 17, scope: !570, atomGroup: 6, atomRank: 1)
!605 = !DILocation(line: 179, column: 21, scope: !570)
!606 = !DILocation(line: 179, column: 15, scope: !570)
!607 = !DILocation(line: 179, column: 5, scope: !570)
!608 = !DILocation(line: 180, column: 21, scope: !570)
!609 = !DILocation(line: 180, column: 15, scope: !570)
!610 = !DILocation(line: 180, column: 5, scope: !570)
!611 = !DILocation(line: 181, column: 21, scope: !570)
!612 = !DILocation(line: 181, column: 15, scope: !570)
!613 = !DILocation(line: 181, column: 5, scope: !570)
!614 = !DILocation(line: 182, column: 10, scope: !570)
!615 = !DILocation(line: 182, column: 15, scope: !570, atomGroup: 7, atomRank: 1)
!616 = !DILocation(line: 183, column: 27, scope: !570, atomGroup: 8, atomRank: 2)
!617 = !DILocation(line: 183, column: 10, scope: !570)
!618 = !DILocation(line: 183, column: 20, scope: !570, atomGroup: 8, atomRank: 1)
!619 = !DILocation(line: 184, column: 27, scope: !570)
!620 = !DILocation(line: 184, column: 57, scope: !570)
!621 = !DILocation(line: 184, column: 31, scope: !570)
!622 = !DILocation(line: 184, column: 29, scope: !570, atomGroup: 9, atomRank: 2)
!623 = !DILocation(line: 184, column: 5, scope: !570)
!624 = !DILocation(line: 184, column: 20, scope: !570, atomGroup: 9, atomRank: 1)
!625 = !DILocation(line: 185, column: 27, scope: !570)
!626 = !DILocation(line: 185, column: 27, scope: !570, atomGroup: 10, atomRank: 2)
!627 = !DILocation(line: 185, column: 5, scope: !570)
!628 = !DILocation(line: 185, column: 20, scope: !570, atomGroup: 10, atomRank: 1)
!629 = !DILocation(line: 186, column: 24, scope: !570, atomGroup: 11, atomRank: 2)
!630 = !DILocation(line: 186, column: 10, scope: !570)
!631 = !DILocation(line: 186, column: 17, scope: !570, atomGroup: 11, atomRank: 1)
!632 = !DILocation(line: 187, column: 19, scope: !570, atomGroup: 12, atomRank: 2)
!633 = !DILocation(line: 187, column: 11, scope: !570)
!634 = !DILocation(line: 187, column: 17, scope: !570, atomGroup: 12, atomRank: 1)
!635 = !DILocation(line: 188, column: 15, scope: !570)
!636 = !DILocation(line: 188, column: 17, scope: !570, atomGroup: 13, atomRank: 1)
!637 = !DILocation(line: 189, column: 34, scope: !570)
!638 = !DILocation(line: 189, column: 19, scope: !570, atomGroup: 14, atomRank: 2)
!639 = !DILocation(line: 189, column: 15, scope: !570)
!640 = !DILocation(line: 189, column: 17, scope: !570, atomGroup: 14, atomRank: 1)
!641 = !DILocation(line: 190, column: 15, scope: !570)
!642 = !DILocation(line: 190, column: 17, scope: !570, atomGroup: 15, atomRank: 1)
!643 = !DILocation(line: 191, column: 5, scope: !570)
!644 = !DILocation(line: 192, column: 5, scope: !570)
!645 = !DILocation(line: 193, column: 5, scope: !570)
!646 = !DILocation(line: 194, column: 5, scope: !570)
!647 = !DILocation(line: 195, column: 1, scope: !570, atomGroup: 16, atomRank: 1)
!648 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 61, type: !649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!649 = !DISubroutineType(types: !650)
!650 = !{!56, !37}
!651 = !DISubprogram(name: "Mathf_Sin", scope: !541, file: !541, line: 13, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!652 = !DISubprogram(name: "BtlChar_SetFlag", scope: !2, file: !2, line: 53, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!653 = !DISubprogram(name: "BtlObjBody_Reset", scope: !2, file: !2, line: 71, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = distinct !DISubprogram(name: "BtlChar_PlaceAtStart", scope: !2, file: !2, line: 198, type: !29, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !655, keyInstructions: true)
!655 = !{!656, !657, !658, !659, !661, !662, !663}
!656 = !DILocalVariable(name: "chr", arg: 1, scope: !654, file: !2, line: 198, type: !31)
!657 = !DILocalVariable(name: "pos", scope: !654, file: !2, line: 199, type: !13)
!658 = !DILocalVariable(name: "rot", scope: !654, file: !2, line: 200, type: !13)
!659 = !DILocalVariable(name: "__r2l1", scope: !660, file: !2, line: 202, type: !37)
!660 = distinct !DILexicalBlock(scope: !654, file: !2, line: 202, column: 6)
!661 = !DILocalVariable(name: "__r2l2", scope: !660, file: !2, line: 202, type: !377)
!662 = !DILocalVariable(name: "__r2l3", scope: !660, file: !2, line: 202, type: !377)
!663 = !DILocalVariable(name: "__r2l4", scope: !660, file: !2, line: 202, type: !31)
!664 = distinct !DIAssignID()
!665 = !DILocation(line: 0, scope: !654)
!666 = distinct !DIAssignID()
!667 = !DILocation(line: 199, column: 5, scope: !654)
!668 = !DILocation(line: 200, column: 5, scope: !654)
!669 = !DILocation(line: 202, column: 58, scope: !660)
!670 = !DILocation(line: 202, column: 30, scope: !660, atomGroup: 1, atomRank: 2)
!671 = !DILocation(line: 0, scope: !660)
!672 = !DILocation(line: 202, column: 169, scope: !660)
!673 = !DILocation(line: 203, column: 1, scope: !654)
!674 = !DILocation(line: 203, column: 1, scope: !654, atomGroup: 5, atomRank: 1)
!675 = !DISubprogram(name: "BtlStage_GetStartPlace", scope: !2, file: !2, line: 69, type: !676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubroutineType(types: !677)
!677 = !{!37, !37, !377, !377, !37}
!678 = distinct !DISubprogram(name: "BtlChar_PlaceRestart", scope: !2, file: !2, line: 206, type: !29, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !679, keyInstructions: true)
!679 = !{!680, !681, !682, !683, !687, !688, !689}
!680 = !DILocalVariable(name: "chr", arg: 1, scope: !678, file: !2, line: 206, type: !31)
!681 = !DILocalVariable(name: "pos", scope: !678, file: !2, line: 207, type: !13)
!682 = !DILocalVariable(name: "rot", scope: !678, file: !2, line: 208, type: !13)
!683 = !DILocalVariable(name: "__r2l5", scope: !684, file: !2, line: 215, type: !37)
!684 = distinct !DILexicalBlock(scope: !685, file: !2, line: 215, column: 10)
!685 = distinct !DILexicalBlock(scope: !686, file: !2, line: 214, column: 38)
!686 = distinct !DILexicalBlock(scope: !678, file: !2, line: 214, column: 9)
!687 = !DILocalVariable(name: "__r2l6", scope: !684, file: !2, line: 215, type: !377)
!688 = !DILocalVariable(name: "__r2l7", scope: !684, file: !2, line: 215, type: !377)
!689 = !DILocalVariable(name: "__r2l8", scope: !684, file: !2, line: 215, type: !31)
!690 = distinct !DIAssignID()
!691 = !DILocation(line: 0, scope: !678)
!692 = distinct !DIAssignID()
!693 = !DILocation(line: 207, column: 5, scope: !678)
!694 = !DILocation(line: 208, column: 5, scope: !678)
!695 = !DILocation(line: 212, column: 38, scope: !696)
!696 = distinct !DILexicalBlock(scope: !678, file: !2, line: 212, column: 9)
!697 = !DILocation(line: 212, column: 9, scope: !696)
!698 = !DILocation(line: 212, column: 46, scope: !696, atomGroup: 1, atomRank: 2)
!699 = !DILocation(line: 212, column: 46, scope: !696, atomGroup: 1, atomRank: 1)
!700 = !DILocation(line: 214, column: 9, scope: !686)
!701 = !DILocation(line: 214, column: 9, scope: !686, atomGroup: 3, atomRank: 2)
!702 = !DILocation(line: 214, column: 9, scope: !686, atomGroup: 3, atomRank: 1)
!703 = !DILocation(line: 215, column: 62, scope: !684)
!704 = !DILocation(line: 215, column: 34, scope: !684, atomGroup: 4, atomRank: 2)
!705 = !DILocation(line: 0, scope: !684)
!706 = !DILocation(line: 215, column: 173, scope: !684)
!707 = !DILocation(line: 216, column: 5, scope: !685)
!708 = !DILocation(line: 217, column: 1, scope: !678)
!709 = !DILocation(line: 217, column: 1, scope: !678, atomGroup: 8, atomRank: 1)
!710 = !DISubprogram(name: "Port_TeamShotVisibility", scope: !2, file: !2, line: 211, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubroutineType(types: !712)
!712 = !{!37, !37}
!713 = distinct !DISubprogram(name: "BtlChar_PlaceCenter", scope: !2, file: !2, line: 220, type: !29, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !714, keyInstructions: true)
!714 = !{!715, !716, !717, !718, !722, !723, !724}
!715 = !DILocalVariable(name: "chr", arg: 1, scope: !713, file: !2, line: 220, type: !31)
!716 = !DILocalVariable(name: "pos", scope: !713, file: !2, line: 221, type: !13)
!717 = !DILocalVariable(name: "rot", scope: !713, file: !2, line: 222, type: !13)
!718 = !DILocalVariable(name: "__r2l9", scope: !719, file: !2, line: 225, type: !37)
!719 = distinct !DILexicalBlock(scope: !720, file: !2, line: 225, column: 10)
!720 = distinct !DILexicalBlock(scope: !721, file: !2, line: 224, column: 38)
!721 = distinct !DILexicalBlock(scope: !713, file: !2, line: 224, column: 9)
!722 = !DILocalVariable(name: "__r2l10", scope: !719, file: !2, line: 225, type: !377)
!723 = !DILocalVariable(name: "__r2l11", scope: !719, file: !2, line: 225, type: !377)
!724 = !DILocalVariable(name: "__r2l12", scope: !719, file: !2, line: 225, type: !31)
!725 = distinct !DIAssignID()
!726 = !DILocation(line: 0, scope: !713)
!727 = distinct !DIAssignID()
!728 = !DILocation(line: 221, column: 5, scope: !713)
!729 = !DILocation(line: 222, column: 5, scope: !713)
!730 = !DILocation(line: 224, column: 9, scope: !721)
!731 = !DILocation(line: 224, column: 9, scope: !721, atomGroup: 1, atomRank: 2)
!732 = !DILocation(line: 224, column: 9, scope: !721, atomGroup: 1, atomRank: 1)
!733 = !DILocation(line: 225, column: 34, scope: !719, atomGroup: 2, atomRank: 2)
!734 = !DILocation(line: 0, scope: !719)
!735 = !DILocation(line: 225, column: 155, scope: !719)
!736 = !DILocation(line: 226, column: 5, scope: !720)
!737 = !DILocation(line: 227, column: 1, scope: !713)
!738 = !DILocation(line: 227, column: 1, scope: !713, atomGroup: 6, atomRank: 1)
!739 = !DISubprogram(name: "BtlStage_GetPlace", scope: !2, file: !2, line: 70, type: !740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubroutineType(types: !741)
!741 = !{!37, !377, !377}
!742 = distinct !DISubprogram(name: "Port_LocalCinematicsEnabled", scope: !2, file: !2, line: 241, type: !743, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!743 = !DISubroutineType(types: !744)
!744 = !{!38}
!745 = !DILocation(line: 244, column: 12, scope: !742)
!746 = !DILocation(line: 244, column: 48, scope: !742, atomGroup: 2, atomRank: 2)
!747 = !DILocation(line: 244, column: 53, scope: !742, atomGroup: 2, atomRank: 1)
!748 = !DILocation(line: 244, column: 56, scope: !742)
!749 = !DILocation(line: 244, column: 73, scope: !742, atomGroup: 3, atomRank: 2)
!750 = !DILocation(line: 244, column: 78, scope: !742, atomGroup: 3, atomRank: 1)
!751 = !DILocation(line: 245, column: 13, scope: !742)
!752 = !DILocation(line: 245, column: 13, scope: !742, atomGroup: 4, atomRank: 2)
!753 = !DILocation(line: 245, column: 30, scope: !742, atomGroup: 4, atomRank: 1)
!754 = !DILocation(line: 245, column: 34, scope: !742)
!755 = !DILocation(line: 245, column: 33, scope: !742)
!756 = !DILocation(line: 245, column: 30, scope: !742, atomGroup: 1, atomRank: 2)
!757 = !DILocation(line: 0, scope: !742)
!758 = !DILocation(line: 244, column: 5, scope: !742, atomGroup: 1, atomRank: 1)
!759 = !DISubprogram(name: "Port_Setting", scope: !2, file: !2, line: 242, type: !760, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!760 = !DISubroutineType(types: !761)
!761 = !{!38, !762, !38}
!762 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !763, size: 64)
!763 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!764 = !DISubprogram(name: "Battle_GetMode", scope: !2, file: !2, line: 243, type: !765, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!765 = !DISubroutineType(types: !766)
!766 = !{!37}
!767 = !DISubprogram(name: "Port_NetActive", scope: !2, file: !2, line: 243, type: !743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = !DISubprogram(name: "BattleReplay_IsActive", scope: !2, file: !2, line: 243, type: !743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!769 = distinct !DISubprogram(name: "Port_LocalCinematicBegin", scope: !2, file: !2, line: 248, type: !29, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !770, keyInstructions: true)
!770 = !{!771, !772}
!771 = !DILocalVariable(name: "chr", arg: 1, scope: !769, file: !2, line: 248, type: !31)
!772 = !DILocalVariable(name: "object", scope: !769, file: !2, line: 249, type: !146)
!773 = !DILocation(line: 0, scope: !769)
!774 = !DILocation(line: 249, column: 29, scope: !769)
!775 = !DILocation(line: 249, column: 29, scope: !769, atomGroup: 1, atomRank: 2)
!776 = !DILocation(line: 250, column: 21, scope: !777, atomGroup: 2, atomRank: 2)
!777 = distinct !DILexicalBlock(scope: !769, file: !2, line: 250, column: 9)
!778 = !DILocation(line: 250, column: 21, scope: !777, atomGroup: 2, atomRank: 1)
!779 = !DILocation(line: 244, column: 12, scope: !742, inlinedAt: !780)
!780 = distinct !DILocation(line: 252, column: 43, scope: !769)
!781 = !DILocation(line: 244, column: 48, scope: !742, inlinedAt: !780, atomGroup: 2, atomRank: 2)
!782 = !DILocation(line: 244, column: 53, scope: !742, inlinedAt: !780, atomGroup: 2, atomRank: 1)
!783 = !DILocation(line: 244, column: 56, scope: !742, inlinedAt: !780)
!784 = !DILocation(line: 244, column: 73, scope: !742, inlinedAt: !780, atomGroup: 3, atomRank: 2)
!785 = !DILocation(line: 244, column: 78, scope: !742, inlinedAt: !780, atomGroup: 3, atomRank: 1)
!786 = !DILocation(line: 245, column: 13, scope: !742, inlinedAt: !780)
!787 = !DILocation(line: 245, column: 13, scope: !742, inlinedAt: !780, atomGroup: 4, atomRank: 2)
!788 = !DILocation(line: 245, column: 30, scope: !742, inlinedAt: !780, atomGroup: 4, atomRank: 1)
!789 = !DILocation(line: 252, column: 5, scope: !769)
!790 = !DILocation(line: 252, column: 29, scope: !769)
!791 = !DILocation(line: 252, column: 41, scope: !769, atomGroup: 39, atomRank: 1)
!792 = !DILocation(line: 253, column: 29, scope: !769)
!793 = !DILocation(line: 253, column: 38, scope: !769, atomGroup: 40, atomRank: 1)
!794 = !DILocation(line: 254, column: 5, scope: !769)
!795 = !DILocation(line: 254, column: 36, scope: !769, atomGroup: 41, atomRank: 1)
!796 = !DILocation(line: 255, column: 9, scope: !797, atomGroup: 42, atomRank: 1)
!797 = distinct !DILexicalBlock(scope: !769, file: !2, line: 255, column: 9)
!798 = !DILocation(line: 245, column: 34, scope: !742, inlinedAt: !780)
!799 = !DILocation(line: 245, column: 33, scope: !742, inlinedAt: !780)
!800 = !DILocation(line: 245, column: 30, scope: !742, inlinedAt: !780, atomGroup: 1, atomRank: 2)
!801 = !DILocation(line: 252, column: 41, scope: !769, atomGroup: 4, atomRank: 1)
!802 = !DILocation(line: 253, column: 38, scope: !769, atomGroup: 5, atomRank: 1)
!803 = !DILocation(line: 254, column: 36, scope: !769, atomGroup: 6, atomRank: 1)
!804 = !DILocation(line: 255, column: 9, scope: !797, atomGroup: 7, atomRank: 1)
!805 = !DILocation(line: 256, column: 42, scope: !797)
!806 = !DILocation(line: 256, column: 63, scope: !797, atomGroup: 8, atomRank: 1)
!807 = !DILocation(line: 256, column: 9, scope: !797)
!808 = !DILocation(line: 257, column: 1, scope: !769, atomGroup: 9, atomRank: 1)
!809 = distinct !DIAssignID()
!810 = !DILocation(line: 0, scope: !28)
!811 = distinct !DIAssignID()
!812 = !DILocation(line: 284, column: 5, scope: !28)
!813 = !DILocation(line: 285, column: 5, scope: !28)
!814 = !DILocation(line: 287, column: 9, scope: !143)
!815 = !DILocation(line: 287, column: 9, scope: !143, atomGroup: 1, atomRank: 2)
!816 = !DILocation(line: 287, column: 9, scope: !143, atomGroup: 1, atomRank: 1)
!817 = !DILocation(line: 288, column: 20, scope: !142, atomGroup: 2, atomRank: 2)
!818 = !DILocation(line: 0, scope: !142)
!819 = !DILocation(line: 290, column: 36, scope: !142)
!820 = !DILocation(line: 290, column: 9, scope: !142)
!821 = !DILocation(line: 294, column: 37, scope: !145)
!822 = !DILocation(line: 294, column: 37, scope: !145, atomGroup: 3, atomRank: 2)
!823 = !DILocation(line: 0, scope: !145)
!824 = !DILocation(line: 295, column: 29, scope: !151, atomGroup: 4, atomRank: 2)
!825 = !DILocation(line: 295, column: 34, scope: !151, atomGroup: 4, atomRank: 1)
!826 = !DILocation(line: 295, column: 37, scope: !151)
!827 = !DILocation(line: 295, column: 37, scope: !151, atomGroup: 5, atomRank: 2)
!828 = !DILocation(line: 295, column: 34, scope: !151, atomGroup: 5, atomRank: 1)
!829 = !DILocation(line: 296, column: 48, scope: !150, atomGroup: 6, atomRank: 1)
!830 = !DILocation(line: 297, column: 21, scope: !149)
!831 = !DILocation(line: 297, column: 32, scope: !149)
!832 = !DILocation(line: 297, column: 30, scope: !149)
!833 = !DILocation(line: 297, column: 61, scope: !149, atomGroup: 7, atomRank: 2)
!834 = !DILocation(line: 297, column: 61, scope: !149, atomGroup: 7, atomRank: 1)
!835 = !DILocation(line: 299, column: 43, scope: !148)
!836 = !DILocation(line: 299, column: 21, scope: !148)
!837 = !DILocation(line: 300, column: 33, scope: !148, atomGroup: 8, atomRank: 2)
!838 = !DILocation(line: 0, scope: !148)
!839 = !DILocation(line: 301, column: 35, scope: !840, atomGroup: 9, atomRank: 1)
!840 = distinct !DILexicalBlock(scope: !148, file: !2, line: 301, column: 25)
!841 = !DILocation(line: 303, column: 17, scope: !148)
!842 = !DILocation(line: 307, column: 36, scope: !142)
!843 = !DILocation(line: 307, column: 9, scope: !142)
!844 = !DILocation(line: 308, column: 9, scope: !142)
!845 = !DILocation(line: 314, column: 17, scope: !846)
!846 = distinct !DILexicalBlock(scope: !155, file: !2, line: 314, column: 17)
!847 = !DILocation(line: 314, column: 23, scope: !846, atomGroup: 11, atomRank: 2)
!848 = !DILocation(line: 314, column: 23, scope: !846, atomGroup: 11, atomRank: 1)
!849 = !DILocation(line: 315, column: 25, scope: !846)
!850 = !DILocation(line: 315, column: 64, scope: !846, atomGroup: 12, atomRank: 3)
!851 = !DILocation(line: 315, column: 64, scope: !846, atomGroup: 12, atomRank: 2)
!852 = !DILocation(line: 315, column: 23, scope: !846, atomGroup: 12, atomRank: 1)
!853 = !DILocation(line: 315, column: 17, scope: !846)
!854 = !DILocation(line: 316, column: 17, scope: !154)
!855 = !DILocation(line: 316, column: 17, scope: !154, atomGroup: 13, atomRank: 2)
!856 = !DILocation(line: 316, column: 17, scope: !154, atomGroup: 13, atomRank: 1)
!857 = !DILocation(line: 317, column: 55, scope: !153)
!858 = !DILocation(line: 317, column: 54, scope: !153, atomGroup: 14, atomRank: 2)
!859 = !DILocation(line: 0, scope: !153)
!860 = !DILocation(line: 318, column: 51, scope: !153)
!861 = !DILocation(line: 318, column: 65, scope: !153)
!862 = !DILocation(line: 318, column: 67, scope: !153)
!863 = !DILocation(line: 318, column: 57, scope: !153)
!864 = !DILocation(line: 318, column: 82, scope: !153)
!865 = !DILocation(line: 318, column: 84, scope: !153)
!866 = !DILocation(line: 318, column: 74, scope: !153)
!867 = !DILocation(line: 318, column: 99, scope: !153)
!868 = !DILocation(line: 318, column: 101, scope: !153)
!869 = !DILocation(line: 318, column: 91, scope: !153)
!870 = !DILocation(line: 318, column: 17, scope: !153)
!871 = !DILocation(line: 319, column: 53, scope: !153, atomGroup: 15, atomRank: 2)
!872 = !DILocation(line: 319, column: 66, scope: !153)
!873 = !DILocation(line: 319, column: 66, scope: !153, atomGroup: 16, atomRank: 2)
!874 = !DILocation(line: 319, column: 79, scope: !153)
!875 = !DILocation(line: 319, column: 79, scope: !153, atomGroup: 17, atomRank: 2)
!876 = !DILocation(line: 320, column: 65, scope: !153)
!877 = !DILocation(line: 320, column: 17, scope: !153)
!878 = !DILocation(line: 321, column: 13, scope: !153)
!879 = !DILocation(line: 324, column: 9, scope: !142)
!880 = !DILocation(line: 325, column: 5, scope: !142)
!881 = !DILocation(line: 326, column: 1, scope: !28)
!882 = !DILocation(line: 326, column: 1, scope: !28, atomGroup: 18, atomRank: 1)
!883 = !DISubprogram(name: "BtlStage_FindZoneNear", scope: !2, file: !2, line: 66, type: !884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!884 = !DISubroutineType(types: !885)
!885 = !{!37, !37, !377}
!886 = !DISubprogram(name: "BtlUtil_WrapAngles", scope: !2, file: !2, line: 57, type: !386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!887 = !DISubprogram(name: "getenv", scope: !2, file: !2, line: 312, type: !888, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!888 = !DISubroutineType(types: !889)
!889 = !{!890, !762}
!890 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!891 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 313, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = !DISubroutineType(types: !893)
!893 = !{null, !762, !38, !38, !38, !38}
!894 = distinct !DISubprogram(name: "BtlChar_PlaceOnPath", scope: !2, file: !2, line: 338, type: !29, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !895, keyInstructions: true)
!895 = !{!896, !897, !898, !899, !900, !901, !903, !924, !927, !928, !929, !930, !931, !933, !934, !935, !937, !938, !939}
!896 = !DILocalVariable(name: "chr", arg: 1, scope: !894, file: !2, line: 338, type: !31)
!897 = !DILocalVariable(name: "side", scope: !894, file: !2, line: 339, type: !13)
!898 = !DILocalVariable(name: "delta", scope: !894, file: !2, line: 340, type: !13)
!899 = !DILocalVariable(name: "pos", scope: !894, file: !2, line: 341, type: !13)
!900 = !DILocalVariable(name: "rot", scope: !894, file: !2, line: 342, type: !13)
!901 = !DILocalVariable(name: "work", scope: !894, file: !2, line: 343, type: !902)
!902 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!903 = !DILocalVariable(name: "path", scope: !904, file: !2, line: 346, type: !906)
!904 = distinct !DILexicalBlock(scope: !905, file: !2, line: 345, column: 38)
!905 = distinct !DILexicalBlock(scope: !894, file: !2, line: 345, column: 9)
!906 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !907, size: 32)
!907 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlPath", file: !33, line: 216, baseType: !908)
!908 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlPath", file: !33, line: 212, size: 96, elements: !909)
!909 = !{!910, !911, !923}
!910 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !908, file: !33, line: 213, baseType: !37, size: 32)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !908, file: !33, line: 214, baseType: !912, size: 32, offset: 32)
!912 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !913, size: 32)
!913 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCtlPathPoint", file: !33, line: 210, baseType: !914)
!914 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCtlPathPoint", file: !33, line: 207, size: 384, elements: !915)
!915 = !{!916, !917, !918, !919}
!916 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !914, file: !33, line: 208, baseType: !56, size: 32)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !914, file: !33, line: 208, baseType: !56, size: 32, offset: 32)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !914, file: !33, line: 208, baseType: !56, size: 32, offset: 64)
!919 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !914, file: !33, line: 209, baseType: !920, size: 288, offset: 96)
!920 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 288, elements: !921)
!921 = !{!922}
!922 = !DISubrange(count: 36)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !908, file: !33, line: 215, baseType: !37, size: 32, offset: 64)
!924 = !DILocalVariable(name: "index", scope: !925, file: !2, line: 349, type: !37)
!925 = distinct !DILexicalBlock(scope: !926, file: !2, line: 348, column: 24)
!926 = distinct !DILexicalBlock(scope: !904, file: !2, line: 348, column: 13)
!927 = !DILocalVariable(name: "first", scope: !925, file: !2, line: 350, type: !912)
!928 = !DILocalVariable(name: "point", scope: !925, file: !2, line: 351, type: !912)
!929 = !DILocalVariable(name: "len", scope: !925, file: !2, line: 352, type: !56)
!930 = !DILocalVariable(name: "margin", scope: !925, file: !2, line: 353, type: !56)
!931 = !DILocalVariable(name: "__r2l13", scope: !932, file: !2, line: 368, type: !56)
!932 = distinct !DILexicalBlock(scope: !925, file: !2, line: 368, column: 14)
!933 = !DILocalVariable(name: "__r2l14", scope: !932, file: !2, line: 368, type: !377)
!934 = !DILocalVariable(name: "__r2l15", scope: !932, file: !2, line: 368, type: !377)
!935 = !DILocalVariable(name: "__r2l16", scope: !936, file: !2, line: 384, type: !37)
!936 = distinct !DILexicalBlock(scope: !925, file: !2, line: 384, column: 14)
!937 = !DILocalVariable(name: "__r2l17", scope: !936, file: !2, line: 384, type: !377)
!938 = !DILocalVariable(name: "__r2l18", scope: !936, file: !2, line: 384, type: !377)
!939 = !DILocalVariable(name: "__r2l19", scope: !936, file: !2, line: 384, type: !31)
!940 = distinct !DIAssignID()
!941 = !DILocation(line: 0, scope: !894)
!942 = distinct !DIAssignID()
!943 = distinct !DIAssignID()
!944 = !DILocation(line: 339, column: 5, scope: !894)
!945 = !DILocation(line: 341, column: 5, scope: !894)
!946 = !DILocation(line: 342, column: 5, scope: !894)
!947 = !DILocation(line: 343, column: 33, scope: !894)
!948 = !DILocation(line: 345, column: 9, scope: !905)
!949 = !DILocation(line: 345, column: 9, scope: !905, atomGroup: 2, atomRank: 2)
!950 = !DILocation(line: 345, column: 9, scope: !905, atomGroup: 2, atomRank: 1)
!951 = !DILocation(line: 346, column: 61, scope: !904)
!952 = !DILocation(line: 346, column: 44, scope: !904, atomGroup: 3, atomRank: 3)
!953 = !DILocation(line: 346, column: 44, scope: !904, atomGroup: 3, atomRank: 2)
!954 = !DILocation(line: 0, scope: !904)
!955 = !DILocation(line: 348, column: 18, scope: !926, atomGroup: 4, atomRank: 2)
!956 = !DILocation(line: 348, column: 18, scope: !926, atomGroup: 4, atomRank: 1)
!957 = !DILocation(line: 349, column: 25, scope: !925)
!958 = !DILocation(line: 349, column: 42, scope: !925)
!959 = !DILocation(line: 349, column: 56, scope: !925)
!960 = !DILocation(line: 349, column: 48, scope: !925)
!961 = !DILocation(line: 349, column: 33, scope: !925)
!962 = !DILocation(line: 0, scope: !925)
!963 = !DILocation(line: 350, column: 60, scope: !925)
!964 = !DILocation(line: 350, column: 60, scope: !925, atomGroup: 6, atomRank: 2)
!965 = !DILocation(line: 351, column: 55, scope: !925, atomGroup: 7, atomRank: 2)
!966 = !DILocation(line: 355, column: 30, scope: !925)
!967 = !DILocation(line: 355, column: 41, scope: !925)
!968 = !DILocation(line: 355, column: 32, scope: !925, atomGroup: 8, atomRank: 2)
!969 = !DILocation(line: 357, column: 30, scope: !925)
!970 = !DILocation(line: 357, column: 41, scope: !925)
!971 = !DILocation(line: 357, column: 32, scope: !925, atomGroup: 10, atomRank: 2)
!972 = !DILocation(line: 359, column: 20, scope: !925, atomGroup: 12, atomRank: 1)
!973 = distinct !DIAssignID()
!974 = !DILocation(line: 360, column: 18, scope: !925)
!975 = !DILocation(line: 360, column: 20, scope: !925, atomGroup: 13, atomRank: 1)
!976 = distinct !DIAssignID()
!977 = !DILocation(line: 361, column: 22, scope: !925, atomGroup: 14, atomRank: 2)
!978 = !DILocation(line: 361, column: 18, scope: !925)
!979 = !DILocation(line: 361, column: 20, scope: !925, atomGroup: 14, atomRank: 1)
!980 = distinct !DIAssignID()
!981 = !DILocation(line: 362, column: 18, scope: !925)
!982 = !DILocation(line: 362, column: 20, scope: !925, atomGroup: 15, atomRank: 1)
!983 = distinct !DIAssignID()
!984 = !DILocation(line: 363, column: 19, scope: !925, atomGroup: 16, atomRank: 2)
!985 = !DILocation(line: 364, column: 21, scope: !986, atomGroup: 17, atomRank: 2)
!986 = distinct !DILexicalBlock(scope: !925, file: !2, line: 364, column: 17)
!987 = !DILocation(line: 364, column: 21, scope: !986, atomGroup: 17, atomRank: 1)
!988 = !DILocation(line: 356, column: 30, scope: !925)
!989 = !DILocation(line: 368, column: 66, scope: !932)
!990 = !DILocation(line: 368, column: 40, scope: !932)
!991 = !DILocation(line: 368, column: 73, scope: !932)
!992 = !DILocation(line: 368, column: 83, scope: !932, atomGroup: 20, atomRank: 2)
!993 = !DILocation(line: 0, scope: !932)
!994 = !DILocation(line: 368, column: 153, scope: !932)
!995 = !DILocation(line: 369, column: 28, scope: !925, atomGroup: 23, atomRank: 2)
!996 = !DILocation(line: 369, column: 19, scope: !925, atomGroup: 23, atomRank: 1)
!997 = distinct !DIAssignID()
!998 = !DILocation(line: 370, column: 28, scope: !925)
!999 = !DILocation(line: 370, column: 64, scope: !925)
!1000 = !DILocation(line: 370, column: 32, scope: !925)
!1001 = !DILocation(line: 370, column: 30, scope: !925, atomGroup: 24, atomRank: 2)
!1002 = !DILocation(line: 370, column: 17, scope: !925)
!1003 = !DILocation(line: 370, column: 19, scope: !925, atomGroup: 24, atomRank: 1)
!1004 = distinct !DIAssignID()
!1005 = !DILocation(line: 371, column: 28, scope: !925, atomGroup: 25, atomRank: 2)
!1006 = !DILocation(line: 371, column: 17, scope: !925)
!1007 = !DILocation(line: 371, column: 19, scope: !925, atomGroup: 25, atomRank: 1)
!1008 = distinct !DIAssignID()
!1009 = !DILocation(line: 372, column: 17, scope: !925)
!1010 = !DILocation(line: 372, column: 19, scope: !925, atomGroup: 26, atomRank: 1)
!1011 = distinct !DIAssignID()
!1012 = !DILocation(line: 373, column: 19, scope: !925, atomGroup: 27, atomRank: 1)
!1013 = distinct !DIAssignID()
!1014 = !DILocation(line: 374, column: 17, scope: !925)
!1015 = distinct !DIAssignID()
!1016 = !DILocation(line: 375, column: 17, scope: !925)
!1017 = !DILocation(line: 375, column: 19, scope: !925, atomGroup: 29, atomRank: 1)
!1018 = distinct !DIAssignID()
!1019 = !DILocation(line: 376, column: 17, scope: !925)
!1020 = !DILocation(line: 376, column: 19, scope: !925, atomGroup: 30, atomRank: 1)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 377, column: 22, scope: !1023)
!1023 = distinct !DILexicalBlock(scope: !925, file: !2, line: 377, column: 17)
!1024 = !DILocation(line: 377, column: 32, scope: !1023)
!1025 = !DILocation(line: 377, column: 29, scope: !1023, atomGroup: 31, atomRank: 2)
!1026 = !DILocation(line: 377, column: 29, scope: !1023, atomGroup: 31, atomRank: 1)
!1027 = !DILocation(line: 378, column: 17, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 377, column: 47)
!1029 = !DILocation(line: 379, column: 42, scope: !1028)
!1030 = !DILocation(line: 379, column: 50, scope: !1028)
!1031 = !DILocation(line: 379, column: 25, scope: !1028, atomGroup: 32, atomRank: 2)
!1032 = distinct !DIAssignID()
!1033 = !DILocation(line: 380, column: 13, scope: !1028)
!1034 = !DILocation(line: 381, column: 17, scope: !1035)
!1035 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 380, column: 20)
!1036 = !DILocation(line: 382, column: 43, scope: !1035)
!1037 = !DILocation(line: 382, column: 37, scope: !1035)
!1038 = !DILocation(line: 382, column: 52, scope: !1035)
!1039 = !DILocation(line: 382, column: 46, scope: !1035)
!1040 = !DILocation(line: 382, column: 25, scope: !1035, atomGroup: 33, atomRank: 2)
!1041 = !DILocation(line: 0, scope: !1023)
!1042 = !DILocation(line: 384, column: 39, scope: !936, atomGroup: 34, atomRank: 2)
!1043 = !DILocation(line: 0, scope: !936)
!1044 = !DILocation(line: 384, column: 162, scope: !936)
!1045 = !DILocation(line: 387, column: 1, scope: !894)
!1046 = !DILocation(line: 387, column: 1, scope: !894, atomGroup: 38, atomRank: 1)
!1047 = !DISubprogram(name: "BtlStage_GetPath", scope: !2, file: !2, line: 68, type: !1048, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1048 = !DISubroutineType(types: !1049)
!1049 = !{!1050, !37}
!1050 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !907, size: 64)
!1051 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !2, file: !2, line: 63, type: !649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1052 = !DISubprogram(name: "BtlCharApi_GetCenterHeight", scope: !2, file: !2, line: 62, type: !649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = !DISubprogram(name: "Port_atan2f", scope: !2, file: !2, line: 28, type: !1054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{!18, !56, !56}
!1056 = distinct !DISubprogram(name: "BtlChar_PlaceCenterHigh", scope: !2, file: !2, line: 390, type: !29, scopeLine: 390, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1057, keyInstructions: true)
!1057 = !{!1058, !1059, !1060, !1061, !1064}
!1058 = !DILocalVariable(name: "chr", arg: 1, scope: !1056, file: !2, line: 390, type: !31)
!1059 = !DILocalVariable(name: "pos", scope: !1056, file: !2, line: 391, type: !13)
!1060 = !DILocalVariable(name: "rot", scope: !1056, file: !2, line: 392, type: !13)
!1061 = !DILocalVariable(name: "area", scope: !1062, file: !2, line: 395, type: !37)
!1062 = distinct !DILexicalBlock(scope: !1063, file: !2, line: 394, column: 38)
!1063 = distinct !DILexicalBlock(scope: !1056, file: !2, line: 394, column: 9)
!1064 = !DILocalVariable(name: "y", scope: !1062, file: !2, line: 396, type: !56)
!1065 = distinct !DIAssignID()
!1066 = !DILocation(line: 0, scope: !1056)
!1067 = distinct !DIAssignID()
!1068 = !DILocation(line: 391, column: 5, scope: !1056)
!1069 = !DILocation(line: 392, column: 5, scope: !1056)
!1070 = !DILocation(line: 394, column: 9, scope: !1063)
!1071 = !DILocation(line: 394, column: 9, scope: !1063, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 394, column: 9, scope: !1063, atomGroup: 1, atomRank: 1)
!1073 = !DILocation(line: 395, column: 20, scope: !1062, atomGroup: 2, atomRank: 2)
!1074 = !DILocation(line: 0, scope: !1062)
!1075 = !DILocation(line: 396, column: 17, scope: !1062, atomGroup: 3, atomRank: 2)
!1076 = !DILocation(line: 398, column: 47, scope: !1062)
!1077 = !DILocation(line: 398, column: 21, scope: !1062)
!1078 = !DILocation(line: 398, column: 54, scope: !1062)
!1079 = !DILocation(line: 398, column: 19, scope: !1062, atomGroup: 4, atomRank: 2)
!1080 = !DILocation(line: 398, column: 13, scope: !1062)
!1081 = !DILocation(line: 398, column: 15, scope: !1062, atomGroup: 4, atomRank: 1)
!1082 = distinct !DIAssignID()
!1083 = !DILocation(line: 399, column: 9, scope: !1062)
!1084 = !DILocation(line: 400, column: 5, scope: !1062)
!1085 = !DILocation(line: 401, column: 1, scope: !1056)
!1086 = !DILocation(line: 401, column: 1, scope: !1056, atomGroup: 5, atomRank: 1)
!1087 = !DISubprogram(name: "BtlStage_GetTop", scope: !2, file: !2, line: 67, type: !1088, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!56}
!1090 = distinct !DISubprogram(name: "BtlChar_PlaceSaved", scope: !2, file: !2, line: 404, type: !1091, scopeLine: 404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1093, keyInstructions: true)
!1091 = !DISubroutineType(types: !1092)
!1092 = !{!37, !31}
!1093 = !{!1094}
!1094 = !DILocalVariable(name: "chr", arg: 1, scope: !1090, file: !2, line: 404, type: !31)
!1095 = !DILocation(line: 0, scope: !1090)
!1096 = !DILocation(line: 405, column: 9, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1090, file: !2, line: 405, column: 9)
!1098 = !DILocation(line: 405, column: 9, scope: !1097, atomGroup: 1, atomRank: 2)
!1099 = !DILocation(line: 405, column: 9, scope: !1097, atomGroup: 1, atomRank: 1)
!1100 = !DILocation(line: 406, column: 34, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !1097, file: !2, line: 405, column: 38)
!1102 = !DILocation(line: 406, column: 50, scope: !1101)
!1103 = !DILocation(line: 406, column: 65, scope: !1101)
!1104 = !DILocation(line: 406, column: 9, scope: !1101)
!1105 = !DILocation(line: 407, column: 18, scope: !1106)
!1106 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 407, column: 13)
!1107 = !DILocation(line: 407, column: 13, scope: !1106, atomGroup: 2, atomRank: 2)
!1108 = !DILocation(line: 407, column: 13, scope: !1106, atomGroup: 2, atomRank: 1)
!1109 = !DILocation(line: 408, column: 13, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !1106, file: !2, line: 407, column: 30)
!1111 = !DILocation(line: 409, column: 9, scope: !1110)
!1112 = !DILocation(line: 410, column: 13, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1106, file: !2, line: 409, column: 16)
!1114 = !DILocation(line: 412, column: 18, scope: !1115)
!1115 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 412, column: 13)
!1116 = !DILocation(line: 412, column: 13, scope: !1115, atomGroup: 3, atomRank: 2)
!1117 = !DILocation(line: 412, column: 13, scope: !1115, atomGroup: 3, atomRank: 1)
!1118 = !DILocation(line: 413, column: 13, scope: !1119)
!1119 = distinct !DILexicalBlock(scope: !1115, file: !2, line: 412, column: 30)
!1120 = !DILocation(line: 414, column: 9, scope: !1119)
!1121 = !DILocation(line: 415, column: 13, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1115, file: !2, line: 414, column: 16)
!1123 = !DILocation(line: 417, column: 18, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 417, column: 13)
!1125 = !DILocation(line: 417, column: 13, scope: !1124, atomGroup: 4, atomRank: 2)
!1126 = !DILocation(line: 417, column: 13, scope: !1124, atomGroup: 4, atomRank: 1)
!1127 = !DILocation(line: 418, column: 13, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1124, file: !2, line: 417, column: 30)
!1129 = !DILocation(line: 419, column: 9, scope: !1128)
!1130 = !DILocation(line: 421, column: 1, scope: !1090, atomGroup: 5, atomRank: 1)
!1131 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !2, file: !2, line: 54, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1132 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 55, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1133 = distinct !DISubprogram(name: "BtlChar_PlaceWarp", scope: !2, file: !2, line: 424, type: !29, scopeLine: 424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1134, keyInstructions: true)
!1134 = !{!1135, !1136, !1137, !1138, !1139, !1140, !1143, !1144, !1146}
!1135 = !DILocalVariable(name: "chr", arg: 1, scope: !1133, file: !2, line: 424, type: !31)
!1136 = !DILocalVariable(name: "pos", scope: !1133, file: !2, line: 425, type: !13)
!1137 = !DILocalVariable(name: "rot", scope: !1133, file: !2, line: 426, type: !13)
!1138 = !DILocalVariable(name: "changed", scope: !1133, file: !2, line: 427, type: !37)
!1139 = !DILocalVariable(name: "area", scope: !1133, file: !2, line: 428, type: !37)
!1140 = !DILocalVariable(name: "__r2l20", scope: !1141, file: !2, line: 436, type: !377)
!1141 = distinct !DILexicalBlock(scope: !1142, file: !2, line: 436, column: 10)
!1142 = distinct !DILexicalBlock(scope: !1133, file: !2, line: 430, column: 37)
!1143 = !DILocalVariable(name: "__r2l21", scope: !1141, file: !2, line: 436, type: !377)
!1144 = !DILocalVariable(name: "__r2l22", scope: !1145, file: !2, line: 437, type: !377)
!1145 = distinct !DILexicalBlock(scope: !1142, file: !2, line: 437, column: 10)
!1146 = !DILocalVariable(name: "__r2l23", scope: !1145, file: !2, line: 437, type: !377)
!1147 = distinct !DIAssignID()
!1148 = !DILocation(line: 0, scope: !1133)
!1149 = distinct !DIAssignID()
!1150 = !DILocation(line: 425, column: 5, scope: !1133)
!1151 = !DILocation(line: 426, column: 5, scope: !1133)
!1152 = !DILocation(line: 430, column: 13, scope: !1133, atomGroup: 2, atomRank: 2)
!1153 = !DILocation(line: 430, column: 5, scope: !1133, atomGroup: 2, atomRank: 1)
!1154 = !DILocation(line: 436, column: 36, scope: !1141)
!1155 = !DILocation(line: 0, scope: !1141)
!1156 = !DILocation(line: 436, column: 93, scope: !1141)
!1157 = !DILocation(line: 437, column: 36, scope: !1145)
!1158 = !DILocation(line: 437, column: 57, scope: !1145, atomGroup: 5, atomRank: 2)
!1159 = !DILocation(line: 0, scope: !1145)
!1160 = !DILocation(line: 437, column: 93, scope: !1145)
!1161 = !DILocation(line: 438, column: 16, scope: !1142)
!1162 = !DILocation(line: 438, column: 37, scope: !1142)
!1163 = !DILocation(line: 438, column: 37, scope: !1142, atomGroup: 7, atomRank: 2)
!1164 = !DILocation(line: 439, column: 13, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1142, file: !2, line: 439, column: 13)
!1166 = !DILocation(line: 439, column: 13, scope: !1165, atomGroup: 8, atomRank: 2)
!1167 = !DILocation(line: 439, column: 13, scope: !1165, atomGroup: 8, atomRank: 1)
!1168 = !DILocation(line: 445, column: 13, scope: !1169)
!1169 = distinct !DILexicalBlock(scope: !1142, file: !2, line: 445, column: 13)
!1170 = !DILocation(line: 445, column: 13, scope: !1169, atomGroup: 11, atomRank: 2)
!1171 = !DILocation(line: 445, column: 13, scope: !1169, atomGroup: 11, atomRank: 1)
!1172 = !DILocation(line: 440, column: 13, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1165, file: !2, line: 439, column: 42)
!1174 = !DILocation(line: 442, column: 35, scope: !1173)
!1175 = !DILocation(line: 442, column: 13, scope: !1173)
!1176 = !DILocation(line: 443, column: 20, scope: !1173, atomGroup: 10, atomRank: 2)
!1177 = !DILocation(line: 445, column: 13, scope: !1169, atomGroup: 44, atomRank: 2)
!1178 = !DILocation(line: 445, column: 13, scope: !1169, atomGroup: 44, atomRank: 1)
!1179 = !DILocation(line: 446, column: 13, scope: !1180)
!1180 = distinct !DILexicalBlock(scope: !1169, file: !2, line: 445, column: 42)
!1181 = !DILocation(line: 448, column: 35, scope: !1180)
!1182 = !DILocation(line: 448, column: 13, scope: !1180)
!1183 = !DILocation(line: 450, column: 13, scope: !1184, atomGroup: 43, atomRank: 1)
!1184 = distinct !DILexicalBlock(scope: !1142, file: !2, line: 450, column: 13)
!1185 = !DILocation(line: 451, column: 13, scope: !1186)
!1186 = distinct !DILexicalBlock(scope: !1184, file: !2, line: 450, column: 22)
!1187 = !DILocation(line: 452, column: 9, scope: !1186)
!1188 = !DILocation(line: 455, column: 1, scope: !1133)
!1189 = !DILocation(line: 455, column: 1, scope: !1133, atomGroup: 15, atomRank: 1)
!1190 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 60, type: !1091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1191 = distinct !DISubprogram(name: "BtlChar_GetSpacing", scope: !2, file: !2, line: 458, type: !1192, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1194, keyInstructions: true)
!1192 = !DISubroutineType(types: !1193)
!1193 = !{!56, !31, !37}
!1194 = !{!1195, !1196, !1197}
!1195 = !DILocalVariable(name: "chr", arg: 1, scope: !1191, file: !2, line: 458, type: !31)
!1196 = !DILocalVariable(name: "mode", arg: 2, scope: !1191, file: !2, line: 458, type: !37)
!1197 = !DILocalVariable(name: "r", scope: !1191, file: !2, line: 459, type: !56)
!1198 = !DILocation(line: 0, scope: !1191)
!1199 = !DILocation(line: 461, column: 36, scope: !1191)
!1200 = !DILocation(line: 461, column: 10, scope: !1191)
!1201 = !DILocation(line: 461, column: 7, scope: !1191, atomGroup: 2, atomRank: 2)
!1202 = !DILocation(line: 462, column: 10, scope: !1191)
!1203 = !DILocation(line: 462, column: 7, scope: !1191, atomGroup: 3, atomRank: 2)
!1204 = !DILocation(line: 463, column: 5, scope: !1191, atomGroup: 4, atomRank: 1)
!1205 = !DILocation(line: 465, column: 13, scope: !1206)
!1206 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 465, column: 13)
!1207 = distinct !DILexicalBlock(scope: !1191, file: !2, line: 463, column: 19)
!1208 = !DILocation(line: 465, column: 13, scope: !1206, atomGroup: 5, atomRank: 2)
!1209 = !DILocation(line: 465, column: 13, scope: !1206, atomGroup: 5, atomRank: 1)
!1210 = !DILocation(line: 466, column: 15, scope: !1211, atomGroup: 6, atomRank: 2)
!1211 = distinct !DILexicalBlock(scope: !1206, file: !2, line: 465, column: 42)
!1212 = !DILocation(line: 467, column: 9, scope: !1211)
!1213 = !DILocation(line: 468, column: 15, scope: !1214, atomGroup: 7, atomRank: 2)
!1214 = distinct !DILexicalBlock(scope: !1206, file: !2, line: 467, column: 16)
!1215 = !DILocation(line: 472, column: 11, scope: !1207, atomGroup: 9, atomRank: 2)
!1216 = !DILocation(line: 473, column: 9, scope: !1207, atomGroup: 10, atomRank: 1)
!1217 = !DILocation(line: 475, column: 11, scope: !1207, atomGroup: 11, atomRank: 2)
!1218 = !DILocation(line: 476, column: 9, scope: !1207, atomGroup: 12, atomRank: 1)
!1219 = !DILocation(line: 478, column: 5, scope: !1191, atomGroup: 14, atomRank: 1)
!1220 = !DISubprogram(name: "BtlOpp_GetHeight", scope: !2, file: !2, line: 59, type: !1221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1221 = !DISubroutineType(types: !1222)
!1222 = !{!56, !31}
!1223 = distinct !DISubprogram(name: "Port_GrabThirdParty", scope: !2, file: !2, line: 518, type: !1224, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1226, keyInstructions: true)
!1224 = !DISubroutineType(types: !1225)
!1225 = !{!38, !38, !38}
!1226 = !{!1227, !1228}
!1227 = !DILocalVariable(name: "source", arg: 1, scope: !1223, file: !2, line: 518, type: !38)
!1228 = !DILocalVariable(name: "target", arg: 2, scope: !1223, file: !2, line: 518, type: !38)
!1229 = !DILocation(line: 0, scope: !1223)
!1230 = !DILocation(line: 519, column: 19, scope: !1223, atomGroup: 2, atomRank: 2)
!1231 = !DILocation(line: 519, column: 24, scope: !1223, atomGroup: 2, atomRank: 1)
!1232 = !DILocation(line: 519, column: 36, scope: !1223)
!1233 = !DILocation(line: 519, column: 34, scope: !1223, atomGroup: 3, atomRank: 2)
!1234 = !DILocation(line: 519, column: 55, scope: !1223, atomGroup: 3, atomRank: 1)
!1235 = !DILocation(line: 521, column: 12, scope: !1223)
!1236 = !DILocation(line: 521, column: 12, scope: !1223, atomGroup: 7, atomRank: 2)
!1237 = !DILocation(line: 521, column: 33, scope: !1223, atomGroup: 7, atomRank: 1)
!1238 = !DILocation(line: 521, column: 67, scope: !1223)
!1239 = !DILocation(line: 521, column: 57, scope: !1223)
!1240 = !DILocation(line: 521, column: 33, scope: !1223, atomGroup: 1, atomRank: 2)
!1241 = !DILocation(line: 519, column: 5, scope: !1223, atomGroup: 1, atomRank: 1)
!1242 = !DISubprogram(name: "BtlChar_GetCount", scope: !2, file: !2, line: 47, type: !765, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1243 = distinct !DISubprogram(name: "Port_GrabInterrupted", scope: !2, file: !2, line: 524, type: !1244, scopeLine: 524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1246, keyInstructions: true)
!1244 = !DISubroutineType(types: !1245)
!1245 = !{!38, !38}
!1246 = !{!1247}
!1247 = !DILocalVariable(name: "actor", arg: 1, scope: !1243, file: !2, line: 524, type: !38)
!1248 = !DILocation(line: 0, scope: !1243)
!1249 = !DILocation(line: 525, column: 28, scope: !1243, atomGroup: 2, atomRank: 2)
!1250 = !DILocation(line: 525, column: 33, scope: !1243, atomGroup: 2, atomRank: 1)
!1251 = !DILocation(line: 525, column: 36, scope: !1243)
!1252 = !DILocation(line: 525, column: 33, scope: !1243)
!1253 = !DILocation(line: 525, column: 33, scope: !1243, atomGroup: 1, atomRank: 2)
!1254 = !DILocation(line: 525, column: 5, scope: !1243, atomGroup: 1, atomRank: 1)
!1255 = distinct !DISubprogram(name: "Port_GrabClearInterruption", scope: !2, file: !2, line: 528, type: !1256, scopeLine: 528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1258, keyInstructions: true)
!1256 = !DISubroutineType(types: !1257)
!1257 = !{null, !38}
!1258 = !{!1259}
!1259 = !DILocalVariable(name: "actor", arg: 1, scope: !1255, file: !2, line: 528, type: !38)
!1260 = !DILocation(line: 0, scope: !1255)
!1261 = !DILocation(line: 529, column: 25, scope: !1262, atomGroup: 1, atomRank: 2)
!1262 = distinct !DILexicalBlock(scope: !1255, file: !2, line: 529, column: 9)
!1263 = !DILocation(line: 529, column: 25, scope: !1262, atomGroup: 1, atomRank: 1)
!1264 = !DILocation(line: 530, column: 9, scope: !1262)
!1265 = !DILocation(line: 530, column: 33, scope: !1262, atomGroup: 2, atomRank: 1)
!1266 = !DILocation(line: 531, column: 1, scope: !1255, atomGroup: 3, atomRank: 1)
!1267 = distinct !DISubprogram(name: "Port_GrabRecoil", scope: !2, file: !2, line: 533, type: !1268, scopeLine: 533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1270, keyInstructions: true)
!1268 = !DISubroutineType(types: !1269)
!1269 = !{null, !38, !38, !38, !18}
!1270 = !{!1271, !1272, !1273, !1274, !1275, !1276}
!1271 = !DILocalVariable(name: "source", arg: 1, scope: !1267, file: !2, line: 533, type: !38)
!1272 = !DILocalVariable(name: "target", arg: 2, scope: !1267, file: !2, line: 533, type: !38)
!1273 = !DILocalVariable(name: "reaction", arg: 3, scope: !1267, file: !2, line: 533, type: !38)
!1274 = !DILocalVariable(name: "push", arg: 4, scope: !1267, file: !2, line: 533, type: !18)
!1275 = !DILocalVariable(name: "other", scope: !1267, file: !2, line: 535, type: !38)
!1276 = !DILocalVariable(name: "thrower", scope: !1267, file: !2, line: 535, type: !38)
!1277 = !DILocation(line: 0, scope: !1267)
!1278 = !DILocation(line: 0, scope: !1223, inlinedAt: !1279)
!1279 = distinct !DILocation(line: 537, column: 10, scope: !1280)
!1280 = distinct !DILexicalBlock(scope: !1267, file: !2, line: 537, column: 9)
!1281 = !DILocation(line: 519, column: 19, scope: !1223, inlinedAt: !1279, atomGroup: 2, atomRank: 2)
!1282 = !DILocation(line: 519, column: 24, scope: !1223, inlinedAt: !1279, atomGroup: 2, atomRank: 1)
!1283 = !DILocation(line: 519, column: 36, scope: !1223, inlinedAt: !1279)
!1284 = !DILocation(line: 519, column: 34, scope: !1223, inlinedAt: !1279, atomGroup: 3, atomRank: 2)
!1285 = !DILocation(line: 519, column: 55, scope: !1223, inlinedAt: !1279, atomGroup: 3, atomRank: 1)
!1286 = !DILocation(line: 521, column: 12, scope: !1223, inlinedAt: !1279)
!1287 = !DILocation(line: 521, column: 12, scope: !1223, inlinedAt: !1279, atomGroup: 7, atomRank: 2)
!1288 = !DILocation(line: 521, column: 33, scope: !1223, inlinedAt: !1279, atomGroup: 7, atomRank: 1)
!1289 = !DILocation(line: 0, scope: !1243, inlinedAt: !1290)
!1290 = distinct !DILocation(line: 537, column: 49, scope: !1280)
!1291 = !DILocation(line: 525, column: 36, scope: !1243, inlinedAt: !1290)
!1292 = !DILocation(line: 525, column: 33, scope: !1243, inlinedAt: !1290)
!1293 = !DILocation(line: 537, column: 78, scope: !1280, atomGroup: 2, atomRank: 1)
!1294 = !DILocation(line: 541, column: 14, scope: !1295, atomGroup: 5, atomRank: 2)
!1295 = distinct !DILexicalBlock(scope: !1267, file: !2, line: 541, column: 9)
!1296 = !DILocation(line: 541, column: 24, scope: !1295, atomGroup: 5, atomRank: 1)
!1297 = !DILocation(line: 542, column: 82, scope: !1295, atomGroup: 9, atomRank: 1)
!1298 = !DILocation(line: 545, column: 34, scope: !1267, atomGroup: 16, atomRank: 2)
!1299 = !DILocation(line: 546, column: 52, scope: !1267)
!1300 = !DILocation(line: 546, column: 34, scope: !1267)
!1301 = !DILocalVariable(name: "action", arg: 1, scope: !1302, file: !2, line: 486, type: !38)
!1302 = distinct !DISubprogram(name: "grab_victim_action", scope: !2, file: !2, line: 486, type: !1244, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1303, keyInstructions: true)
!1303 = !{!1301}
!1304 = !DILocation(line: 0, scope: !1302, inlinedAt: !1305)
!1305 = distinct !DILocation(line: 546, column: 15, scope: !1267)
!1306 = !DILocation(line: 487, column: 27, scope: !1302, inlinedAt: !1305, atomGroup: 2, atomRank: 1)
!1307 = !DILocation(line: 546, column: 15, scope: !1267, atomGroup: 18, atomRank: 2)
!1308 = !DILocation(line: 546, column: 15, scope: !1267, atomGroup: 18, atomRank: 1)
!1309 = !DILocation(line: 547, column: 5, scope: !1267)
!1310 = !DILocation(line: 548, column: 30, scope: !1267, atomGroup: 19, atomRank: 1)
!1311 = !DILocation(line: 549, column: 5, scope: !1267)
!1312 = !DILocation(line: 549, column: 29, scope: !1267, atomGroup: 20, atomRank: 1)
!1313 = !DILocation(line: 550, column: 1, scope: !1267)
!1314 = !DILocation(line: 550, column: 1, scope: !1267, atomGroup: 21, atomRank: 1)
!1315 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 48, type: !1316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1316 = !DISubroutineType(types: !1317)
!1317 = !{!31, !37}
!1318 = !DISubprogram(name: "Port_GrabDiscardDamage", scope: !2, file: !2, line: 534, type: !1256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1319 = distinct !DISubprogram(name: "BtlChars_UpdateHold", scope: !2, file: !2, line: 554, type: !1320, scopeLine: 554, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1322, keyInstructions: true)
!1320 = !DISubroutineType(types: !1321)
!1321 = !{null}
!1322 = !{!1323, !1324, !1325, !1326, !1328, !1329, !1330, !1333, !1336, !1337, !1338, !1342, !1343, !1344, !1347, !1348}
!1323 = !DILocalVariable(name: "holderPos", scope: !1319, file: !2, line: 555, type: !13)
!1324 = !DILocalVariable(name: "heldPos", scope: !1319, file: !2, line: 556, type: !13)
!1325 = !DILocalVariable(name: "delta", scope: !1319, file: !2, line: 557, type: !13)
!1326 = !DILocalVariable(name: "held", scope: !1319, file: !2, line: 558, type: !1327)
!1327 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!1328 = !DILocalVariable(name: "holder", scope: !1319, file: !2, line: 559, type: !1327)
!1329 = !DILocalVariable(name: "i", scope: !1319, file: !2, line: 560, type: !37)
!1330 = !DILocalVariable(name: "chr", scope: !1331, file: !2, line: 566, type: !1327)
!1331 = distinct !DILexicalBlock(scope: !1332, file: !2, line: 565, column: 46)
!1332 = distinct !DILexicalBlock(scope: !1319, file: !2, line: 565, column: 5)
!1333 = !DILocalVariable(name: "holderObj", scope: !1334, file: !2, line: 578, type: !224)
!1334 = distinct !DILexicalBlock(scope: !1335, file: !2, line: 577, column: 53)
!1335 = distinct !DILexicalBlock(scope: !1319, file: !2, line: 577, column: 9)
!1336 = !DILocalVariable(name: "heldObj", scope: !1334, file: !2, line: 579, type: !224)
!1337 = !DILocalVariable(name: "node", scope: !1334, file: !2, line: 580, type: !37)
!1338 = !DILocalVariable(name: "__r2l25", scope: !1339, file: !2, line: 589, type: !377)
!1339 = distinct !DILexicalBlock(scope: !1340, file: !2, line: 589, column: 14)
!1340 = distinct !DILexicalBlock(scope: !1341, file: !2, line: 584, column: 45)
!1341 = distinct !DILexicalBlock(scope: !1334, file: !2, line: 584, column: 13)
!1342 = !DILocalVariable(name: "__r2l26", scope: !1339, file: !2, line: 589, type: !377)
!1343 = !DILocalVariable(name: "__r2l27", scope: !1339, file: !2, line: 589, type: !377)
!1344 = !DILocalVariable(name: "__r2l28", scope: !1345, file: !2, line: 598, type: !377)
!1345 = distinct !DILexicalBlock(scope: !1346, file: !2, line: 598, column: 14)
!1346 = distinct !DILexicalBlock(scope: !1341, file: !2, line: 593, column: 16)
!1347 = !DILocalVariable(name: "__r2l29", scope: !1345, file: !2, line: 598, type: !377)
!1348 = !DILocalVariable(name: "__r2l30", scope: !1345, file: !2, line: 598, type: !377)
!1349 = distinct !DIAssignID()
!1350 = !DILocation(line: 0, scope: !1319)
!1351 = distinct !DIAssignID()
!1352 = distinct !DIAssignID()
!1353 = !DILocation(line: 555, column: 5, scope: !1319)
!1354 = !DILocation(line: 556, column: 5, scope: !1319)
!1355 = !DILocation(line: 557, column: 5, scope: !1319)
!1356 = !DILocalVariable(name: "i", scope: !1357, file: !2, line: 492, type: !38)
!1357 = distinct !DISubprogram(name: "grab_snapshot", scope: !2, file: !2, line: 490, type: !1320, scopeLine: 490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1358, keyInstructions: true)
!1358 = !{!1356, !1359, !1362, !1363, !1364}
!1359 = !DILocalVariable(name: "chr", scope: !1360, file: !2, line: 497, type: !1327)
!1360 = distinct !DILexicalBlock(scope: !1361, file: !2, line: 496, column: 56)
!1361 = distinct !DILexicalBlock(scope: !1357, file: !2, line: 496, column: 5)
!1362 = !DILocalVariable(name: "action", scope: !1360, file: !2, line: 498, type: !38)
!1363 = !DILocalVariable(name: "victim", scope: !1360, file: !2, line: 499, type: !38)
!1364 = !DILocalVariable(name: "__r2l24", scope: !1365, file: !2, line: 511, type: !31)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !2, line: 511, column: 15)
!1366 = distinct !DILexicalBlock(scope: !1360, file: !2, line: 510, column: 13)
!1367 = !DILocation(line: 0, scope: !1357, inlinedAt: !1368)
!1368 = distinct !DILocation(line: 563, column: 5, scope: !1319)
!1369 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 4, atomRank: 1)
!1370 = distinct !DILexicalBlock(scope: !1357, file: !2, line: 494, column: 5)
!1371 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 50, atomRank: 1)
!1372 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 54, atomRank: 1)
!1373 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 58, atomRank: 1)
!1374 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 62, atomRank: 1)
!1375 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 66, atomRank: 1)
!1376 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 70, atomRank: 1)
!1377 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 74, atomRank: 1)
!1378 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 78, atomRank: 1)
!1379 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 82, atomRank: 1)
!1380 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 86, atomRank: 1)
!1381 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 90, atomRank: 1)
!1382 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 94, atomRank: 1)
!1383 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 98, atomRank: 1)
!1384 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 102, atomRank: 1)
!1385 = !DILocation(line: 495, column: 25, scope: !1370, inlinedAt: !1368, atomGroup: 106, atomRank: 1)
!1386 = !DILocation(line: 496, column: 21, scope: !1361, inlinedAt: !1368)
!1387 = !DILocation(line: 496, column: 19, scope: !1361, inlinedAt: !1368, atomGroup: 48, atomRank: 2)
!1388 = !DILocation(line: 496, column: 5, scope: !1357, inlinedAt: !1368, atomGroup: 49, atomRank: 1)
!1389 = !DILocation(line: 497, column: 42, scope: !1360, inlinedAt: !1368, atomGroup: 10, atomRank: 3)
!1390 = !DILocation(line: 0, scope: !1360, inlinedAt: !1368)
!1391 = !DILocation(line: 498, column: 22, scope: !1360, inlinedAt: !1368, atomGroup: 11, atomRank: 2)
!1392 = !DILocation(line: 501, column: 28, scope: !1393, inlinedAt: !1368, atomGroup: 12, atomRank: 1)
!1393 = distinct !DILexicalBlock(scope: !1360, file: !2, line: 501, column: 13)
!1394 = !DILocation(line: 503, column: 18, scope: !1360, inlinedAt: !1368, atomGroup: 16, atomRank: 2)
!1395 = !DILocation(line: 504, column: 20, scope: !1396, inlinedAt: !1368, atomGroup: 17, atomRank: 2)
!1396 = distinct !DILexicalBlock(scope: !1360, file: !2, line: 504, column: 13)
!1397 = !DILocation(line: 504, column: 24, scope: !1396, inlinedAt: !1368, atomGroup: 17, atomRank: 1)
!1398 = !DILocation(line: 504, column: 37, scope: !1396, inlinedAt: !1368)
!1399 = !DILocation(line: 504, column: 34, scope: !1396, inlinedAt: !1368, atomGroup: 18, atomRank: 2)
!1400 = !DILocation(line: 504, column: 56, scope: !1396, inlinedAt: !1368, atomGroup: 18, atomRank: 1)
!1401 = !DILocation(line: 505, column: 13, scope: !1396, inlinedAt: !1368)
!1402 = !DILocation(line: 505, column: 13, scope: !1396, inlinedAt: !1368, atomGroup: 20, atomRank: 2)
!1403 = !DILocation(line: 505, column: 31, scope: !1396, inlinedAt: !1368, atomGroup: 20, atomRank: 1)
!1404 = !DILocation(line: 505, column: 34, scope: !1396, inlinedAt: !1368)
!1405 = !DILocation(line: 505, column: 34, scope: !1396, inlinedAt: !1368, atomGroup: 21, atomRank: 2)
!1406 = !DILocation(line: 505, column: 31, scope: !1396, inlinedAt: !1368, atomGroup: 21, atomRank: 1)
!1407 = !DILocation(line: 507, column: 31, scope: !1408, inlinedAt: !1368)
!1408 = distinct !DILexicalBlock(scope: !1360, file: !2, line: 507, column: 13)
!1409 = !DILocation(line: 507, column: 13, scope: !1408, inlinedAt: !1368)
!1410 = !DILocation(line: 507, column: 62, scope: !1408, inlinedAt: !1368)
!1411 = !DILocation(line: 507, column: 52, scope: !1408, inlinedAt: !1368, atomGroup: 23, atomRank: 2)
!1412 = !DILocation(line: 507, column: 66, scope: !1408, inlinedAt: !1368, atomGroup: 23, atomRank: 1)
!1413 = !DILocation(line: 508, column: 30, scope: !1408, inlinedAt: !1368)
!1414 = !DILocation(line: 508, column: 13, scope: !1408, inlinedAt: !1368)
!1415 = !DILocation(line: 508, column: 51, scope: !1408, inlinedAt: !1368, atomGroup: 24, atomRank: 2)
!1416 = !DILocation(line: 507, column: 66, scope: !1408, inlinedAt: !1368, atomGroup: 24, atomRank: 1)
!1417 = !DILocation(line: 510, column: 14, scope: !1366, inlinedAt: !1368)
!1418 = !DILocation(line: 510, column: 14, scope: !1366, inlinedAt: !1368, atomGroup: 26, atomRank: 2)
!1419 = !DILocation(line: 510, column: 42, scope: !1366, inlinedAt: !1368, atomGroup: 26, atomRank: 1)
!1420 = !DILocation(line: 511, column: 40, scope: !1365, inlinedAt: !1368, atomGroup: 27, atomRank: 2)
!1421 = !DILocation(line: 0, scope: !1365, inlinedAt: !1368)
!1422 = !DILocation(line: 511, column: 62, scope: !1365, inlinedAt: !1368)
!1423 = !DILocation(line: 511, column: 14, scope: !1366, inlinedAt: !1368, atomGroup: 28, atomRank: 2)
!1424 = !DILocation(line: 510, column: 42, scope: !1366, inlinedAt: !1368, atomGroup: 28, atomRank: 1)
!1425 = !DILocation(line: 513, column: 27, scope: !1360, inlinedAt: !1368, atomGroup: 30, atomRank: 2)
!1426 = !DILocation(line: 513, column: 9, scope: !1360, inlinedAt: !1368)
!1427 = !DILocation(line: 513, column: 25, scope: !1360, inlinedAt: !1368, atomGroup: 30, atomRank: 1)
!1428 = !DILocation(line: 514, column: 32, scope: !1360, inlinedAt: !1368, atomGroup: 31, atomRank: 2)
!1429 = !DILocation(line: 514, column: 9, scope: !1360, inlinedAt: !1368)
!1430 = !DILocation(line: 514, column: 30, scope: !1360, inlinedAt: !1368, atomGroup: 31, atomRank: 1)
!1431 = !DILocation(line: 515, column: 5, scope: !1361, inlinedAt: !1368)
!1432 = !DILocation(line: 496, column: 51, scope: !1361, inlinedAt: !1368, atomGroup: 32, atomRank: 2)
!1433 = !DILocation(line: 496, column: 19, scope: !1361, inlinedAt: !1368, atomGroup: 8, atomRank: 2)
!1434 = !DILocation(line: 496, column: 40, scope: !1361, inlinedAt: !1368, atomGroup: 8, atomRank: 1)
!1435 = !DILocation(line: 496, column: 5, scope: !1357, inlinedAt: !1368, atomGroup: 9, atomRank: 1)
!1436 = distinct !{!1436, !1437, !1438}
!1437 = !DILocation(line: 496, column: 5, scope: !1357, inlinedAt: !1368)
!1438 = !DILocation(line: 515, column: 5, scope: !1357, inlinedAt: !1368)
!1439 = !DILocation(line: 565, column: 21, scope: !1332)
!1440 = !DILocation(line: 565, column: 19, scope: !1332, atomGroup: 110, atomRank: 1)
!1441 = !DILocation(line: 565, column: 5, scope: !1319, atomGroup: 111, atomRank: 1)
!1442 = !DILocation(line: 566, column: 42, scope: !1331, atomGroup: 6, atomRank: 3)
!1443 = !DILocation(line: 0, scope: !1331)
!1444 = !DILocation(line: 568, column: 14, scope: !1445)
!1445 = distinct !DILexicalBlock(scope: !1331, file: !2, line: 568, column: 13)
!1446 = !DILocation(line: 568, column: 14, scope: !1445, atomGroup: 7, atomRank: 2)
!1447 = !DILocation(line: 568, column: 13, scope: !1445, atomGroup: 7, atomRank: 1)
!1448 = !DILocation(line: 566, column: 42, scope: !1331, atomGroup: 6, atomRank: 2)
!1449 = !DILocation(line: 569, column: 17, scope: !1450)
!1450 = distinct !DILexicalBlock(scope: !1451, file: !2, line: 569, column: 17)
!1451 = distinct !DILexicalBlock(scope: !1445, file: !2, line: 568, column: 37)
!1452 = !DILocation(line: 569, column: 17, scope: !1450, atomGroup: 8, atomRank: 2)
!1453 = !DILocation(line: 569, column: 17, scope: !1450, atomGroup: 8, atomRank: 1)
!1454 = !DILocation(line: 572, column: 17, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1451, file: !2, line: 572, column: 17)
!1456 = !DILocation(line: 572, column: 17, scope: !1455, atomGroup: 10, atomRank: 2)
!1457 = !DILocation(line: 572, column: 17, scope: !1455, atomGroup: 10, atomRank: 1)
!1458 = !DILocation(line: 565, column: 42, scope: !1332, atomGroup: 12, atomRank: 2)
!1459 = !DILocation(line: 565, column: 19, scope: !1332, atomGroup: 4, atomRank: 1)
!1460 = !DILocation(line: 565, column: 5, scope: !1319, atomGroup: 5, atomRank: 1)
!1461 = distinct !{!1461, !1462, !1463}
!1462 = !DILocation(line: 565, column: 5, scope: !1319)
!1463 = !DILocation(line: 576, column: 5, scope: !1319)
!1464 = !DILocation(line: 577, column: 16, scope: !1335, atomGroup: 14, atomRank: 2)
!1465 = !DILocation(line: 577, column: 21, scope: !1335, atomGroup: 14, atomRank: 1)
!1466 = !DILocation(line: 578, column: 63, scope: !1334)
!1467 = !DILocation(line: 578, column: 48, scope: !1334, atomGroup: 17, atomRank: 3)
!1468 = !DILocation(line: 0, scope: !1334)
!1469 = !DILocation(line: 579, column: 61, scope: !1334)
!1470 = !DILocation(line: 579, column: 46, scope: !1334, atomGroup: 18, atomRank: 3)
!1471 = !DILocation(line: 579, column: 46, scope: !1334, atomGroup: 18, atomRank: 2)
!1472 = !DILocation(line: 580, column: 29, scope: !1334)
!1473 = !DILocation(line: 580, column: 29, scope: !1334, atomGroup: 19, atomRank: 2)
!1474 = !DILocation(line: 582, column: 39, scope: !1334)
!1475 = !DILocation(line: 582, column: 9, scope: !1334)
!1476 = !DILocation(line: 583, column: 37, scope: !1334)
!1477 = !DILocation(line: 583, column: 9, scope: !1334)
!1478 = !DILocation(line: 584, column: 13, scope: !1341)
!1479 = !DILocation(line: 584, column: 13, scope: !1341, atomGroup: 20, atomRank: 2)
!1480 = !DILocation(line: 584, column: 13, scope: !1341, atomGroup: 20, atomRank: 1)
!1481 = !DILocation(line: 585, column: 13, scope: !1340)
!1482 = !DILocation(line: 586, column: 17, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1340, file: !2, line: 586, column: 17)
!1484 = !DILocation(line: 586, column: 17, scope: !1483, atomGroup: 21, atomRank: 2)
!1485 = !DILocation(line: 586, column: 17, scope: !1483, atomGroup: 21, atomRank: 1)
!1486 = !DILocation(line: 587, column: 69, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1483, file: !2, line: 586, column: 47)
!1488 = !DILocation(line: 587, column: 58, scope: !1487)
!1489 = !DILocation(line: 587, column: 17, scope: !1487)
!1490 = !DILocation(line: 588, column: 13, scope: !1487)
!1491 = !DILocation(line: 0, scope: !1339)
!1492 = !DILocation(line: 589, column: 72, scope: !1339)
!1493 = !DILocation(line: 589, column: 126, scope: !1339)
!1494 = !DILocation(line: 589, column: 156, scope: !1339)
!1495 = !DILocation(line: 590, column: 13, scope: !1340)
!1496 = !DILocation(line: 591, column: 13, scope: !1340)
!1497 = !DILocation(line: 592, column: 13, scope: !1340)
!1498 = !DILocation(line: 593, column: 9, scope: !1340)
!1499 = !DILocation(line: 594, column: 13, scope: !1346)
!1500 = !DILocation(line: 595, column: 17, scope: !1501)
!1501 = distinct !DILexicalBlock(scope: !1346, file: !2, line: 595, column: 17)
!1502 = !DILocation(line: 595, column: 17, scope: !1501, atomGroup: 25, atomRank: 2)
!1503 = !DILocation(line: 595, column: 17, scope: !1501, atomGroup: 25, atomRank: 1)
!1504 = !DILocation(line: 596, column: 69, scope: !1505)
!1505 = distinct !DILexicalBlock(scope: !1501, file: !2, line: 595, column: 47)
!1506 = !DILocation(line: 596, column: 58, scope: !1505)
!1507 = !DILocation(line: 596, column: 17, scope: !1505)
!1508 = !DILocation(line: 597, column: 13, scope: !1505)
!1509 = !DILocation(line: 0, scope: !1345)
!1510 = !DILocation(line: 598, column: 72, scope: !1345)
!1511 = !DILocation(line: 598, column: 124, scope: !1345)
!1512 = !DILocation(line: 598, column: 152, scope: !1345)
!1513 = !DILocation(line: 599, column: 13, scope: !1346)
!1514 = !DILocation(line: 600, column: 13, scope: !1346)
!1515 = !DILocation(line: 601, column: 13, scope: !1346)
!1516 = !DILocation(line: 602, column: 13, scope: !1346)
!1517 = !DILocation(line: 605, column: 1, scope: !1319)
!1518 = !DILocation(line: 605, column: 1, scope: !1319, atomGroup: 29, atomRank: 1)
!1519 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !2, file: !2, line: 51, type: !1091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1520 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !2, file: !2, line: 64, type: !1521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1521 = !DISubroutineType(types: !1522)
!1522 = !{null, !37, !37, !377}
!1523 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !2, file: !2, line: 73, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1524 = distinct !DISubprogram(name: "BtlChar_SavePlacement", scope: !2, file: !2, line: 608, type: !29, scopeLine: 608, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1525, keyInstructions: true)
!1525 = !{!1526, !1527, !1528, !1530, !1531, !1533}
!1526 = !DILocalVariable(name: "chr", arg: 1, scope: !1524, file: !2, line: 608, type: !31)
!1527 = !DILocalVariable(name: "obj", scope: !1524, file: !2, line: 609, type: !224)
!1528 = !DILocalVariable(name: "__r2l31", scope: !1529, file: !2, line: 611, type: !377)
!1529 = distinct !DILexicalBlock(scope: !1524, file: !2, line: 611, column: 6)
!1530 = !DILocalVariable(name: "__r2l32", scope: !1529, file: !2, line: 611, type: !377)
!1531 = !DILocalVariable(name: "__r2l33", scope: !1532, file: !2, line: 612, type: !377)
!1532 = distinct !DILexicalBlock(scope: !1524, file: !2, line: 612, column: 6)
!1533 = !DILocalVariable(name: "__r2l34", scope: !1532, file: !2, line: 612, type: !377)
!1534 = !DILocation(line: 0, scope: !1524)
!1535 = !DILocation(line: 609, column: 38, scope: !1524, atomGroup: 1, atomRank: 3)
!1536 = !DILocation(line: 609, column: 38, scope: !1524, atomGroup: 1, atomRank: 2)
!1537 = !DILocation(line: 611, column: 32, scope: !1529)
!1538 = !DILocation(line: 0, scope: !1529)
!1539 = !DILocation(line: 611, column: 88, scope: !1529, atomGroup: 3, atomRank: 2)
!1540 = !DILocation(line: 611, column: 99, scope: !1529)
!1541 = !DILocation(line: 612, column: 32, scope: !1532)
!1542 = !DILocation(line: 612, column: 53, scope: !1532, atomGroup: 4, atomRank: 2)
!1543 = !DILocation(line: 0, scope: !1532)
!1544 = !DILocation(line: 612, column: 88, scope: !1532, atomGroup: 5, atomRank: 2)
!1545 = !DILocation(line: 612, column: 99, scope: !1532)
!1546 = !DILocation(line: 613, column: 21, scope: !1524)
!1547 = !DILocation(line: 613, column: 35, scope: !1524)
!1548 = !DILocation(line: 613, column: 30, scope: !1524)
!1549 = !DILocation(line: 613, column: 5, scope: !1524)
!1550 = !DILocation(line: 614, column: 22, scope: !1524)
!1551 = !DILocation(line: 614, column: 43, scope: !1524)
!1552 = !DILocation(line: 614, column: 43, scope: !1524, atomGroup: 6, atomRank: 2)
!1553 = !DILocation(line: 614, column: 10, scope: !1524)
!1554 = !DILocation(line: 614, column: 20, scope: !1524, atomGroup: 6, atomRank: 1)
!1555 = !DILocation(line: 615, column: 23, scope: !1524, atomGroup: 7, atomRank: 2)
!1556 = !DILocation(line: 615, column: 10, scope: !1524)
!1557 = !DILocation(line: 615, column: 21, scope: !1524, atomGroup: 7, atomRank: 1)
!1558 = !DILocation(line: 616, column: 23, scope: !1524, atomGroup: 8, atomRank: 2)
!1559 = !DILocation(line: 616, column: 10, scope: !1524)
!1560 = !DILocation(line: 616, column: 21, scope: !1524, atomGroup: 8, atomRank: 1)
!1561 = !DILocation(line: 617, column: 1, scope: !1524, atomGroup: 9, atomRank: 1)
!1562 = distinct !DISubprogram(name: "BtlChar_SetSavedPlacement", scope: !2, file: !2, line: 620, type: !1563, scopeLine: 620, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1565, keyInstructions: true)
!1563 = !DISubroutineType(types: !1564)
!1564 = !{null, !31, !377, !377, !377, !37, !37}
!1565 = !{!1566, !1567, !1568, !1569, !1570, !1571}
!1566 = !DILocalVariable(name: "chr", arg: 1, scope: !1562, file: !2, line: 620, type: !31)
!1567 = !DILocalVariable(name: "pos", arg: 2, scope: !1562, file: !2, line: 620, type: !377)
!1568 = !DILocalVariable(name: "rot", arg: 3, scope: !1562, file: !2, line: 620, type: !377)
!1569 = !DILocalVariable(name: "unk1310", arg: 4, scope: !1562, file: !2, line: 620, type: !377)
!1570 = !DILocalVariable(name: "flagF", arg: 5, scope: !1562, file: !2, line: 620, type: !37)
!1571 = !DILocalVariable(name: "flagE", arg: 6, scope: !1562, file: !2, line: 620, type: !37)
!1572 = !DILocation(line: 0, scope: !1562)
!1573 = !DILocation(line: 621, column: 21, scope: !1562)
!1574 = !DILocation(line: 621, column: 5, scope: !1562)
!1575 = !DILocation(line: 622, column: 21, scope: !1562)
!1576 = !DILocation(line: 622, column: 5, scope: !1562)
!1577 = !DILocation(line: 623, column: 21, scope: !1562)
!1578 = !DILocation(line: 623, column: 5, scope: !1562)
!1579 = !DILocation(line: 624, column: 22, scope: !1562, atomGroup: 1, atomRank: 2)
!1580 = !DILocation(line: 624, column: 10, scope: !1562)
!1581 = !DILocation(line: 624, column: 20, scope: !1562, atomGroup: 1, atomRank: 1)
!1582 = !DILocation(line: 625, column: 10, scope: !1562)
!1583 = !DILocation(line: 625, column: 21, scope: !1562, atomGroup: 2, atomRank: 1)
!1584 = !DILocation(line: 626, column: 10, scope: !1562)
!1585 = !DILocation(line: 626, column: 21, scope: !1562, atomGroup: 3, atomRank: 1)
!1586 = !DILocation(line: 627, column: 1, scope: !1562, atomGroup: 4, atomRank: 1)
!1587 = distinct !DISubprogram(name: "BtlChar_SetUnk1310", scope: !2, file: !2, line: 630, type: !1588, scopeLine: 630, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1590, keyInstructions: true)
!1588 = !DISubroutineType(types: !1589)
!1589 = !{null, !31, !377}
!1590 = !{!1591, !1592}
!1591 = !DILocalVariable(name: "chr", arg: 1, scope: !1587, file: !2, line: 630, type: !31)
!1592 = !DILocalVariable(name: "v", arg: 2, scope: !1587, file: !2, line: 630, type: !377)
!1593 = !DILocation(line: 0, scope: !1587)
!1594 = !DILocation(line: 631, column: 21, scope: !1587)
!1595 = !DILocation(line: 631, column: 5, scope: !1587)
!1596 = !DILocation(line: 632, column: 5, scope: !1587)
!1597 = !DILocation(line: 633, column: 1, scope: !1587, atomGroup: 1, atomRank: 1)
!1598 = distinct !DISubprogram(name: "BtlChar_ResetUnk1310", scope: !2, file: !2, line: 636, type: !29, scopeLine: 636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1599, keyInstructions: true)
!1599 = !{!1600, !1601}
!1600 = !DILocalVariable(name: "chr", arg: 1, scope: !1598, file: !2, line: 636, type: !31)
!1601 = !DILocalVariable(name: "obj", scope: !1598, file: !2, line: 637, type: !224)
!1602 = !DILocation(line: 0, scope: !1598)
!1603 = !DILocation(line: 637, column: 38, scope: !1598, atomGroup: 1, atomRank: 3)
!1604 = !DILocation(line: 637, column: 38, scope: !1598, atomGroup: 1, atomRank: 2)
!1605 = !DILocation(line: 639, column: 21, scope: !1598)
!1606 = !DILocation(line: 639, column: 35, scope: !1598)
!1607 = !DILocation(line: 639, column: 30, scope: !1598)
!1608 = !DILocation(line: 639, column: 5, scope: !1598)
!1609 = !DILocation(line: 640, column: 1, scope: !1598, atomGroup: 2, atomRank: 1)
!1610 = distinct !DISubprogram(name: "BtlChar_RequestPlaceRelative", scope: !2, file: !2, line: 643, type: !1611, scopeLine: 643, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1613, keyInstructions: true)
!1611 = !DISubroutineType(types: !1612)
!1612 = !{null, !31, !37, !37, !37}
!1613 = !{!1614, !1615, !1616, !1617, !1618, !1619, !1621, !1622, !1623}
!1614 = !DILocalVariable(name: "chr", arg: 1, scope: !1610, file: !2, line: 643, type: !31)
!1615 = !DILocalVariable(name: "arg1", arg: 2, scope: !1610, file: !2, line: 643, type: !37)
!1616 = !DILocalVariable(name: "arg2", arg: 3, scope: !1610, file: !2, line: 643, type: !37)
!1617 = !DILocalVariable(name: "self", arg: 4, scope: !1610, file: !2, line: 643, type: !37)
!1618 = !DILocalVariable(name: "target", scope: !1610, file: !2, line: 644, type: !1327)
!1619 = !DILocalVariable(name: "local", scope: !1620, file: !2, line: 653, type: !146)
!1620 = distinct !DILexicalBlock(scope: !1610, file: !2, line: 650, column: 5)
!1621 = !DILocalVariable(name: "id", scope: !1620, file: !2, line: 654, type: !146)
!1622 = !DILocalVariable(name: "global", scope: !1620, file: !2, line: 656, type: !146)
!1623 = !DILocalVariable(name: "profile", scope: !1620, file: !2, line: 657, type: !146)
!1624 = distinct !DIAssignID()
!1625 = !DILocalVariable(name: "anchor", scope: !1626, file: !2, line: 264, type: !13)
!1626 = distinct !DISubprogram(name: "local_cinematic_queue", scope: !2, file: !2, line: 259, type: !1627, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1629, keyInstructions: true)
!1627 = !DISubroutineType(types: !1628)
!1628 = !{null, !31, !31, !38}
!1629 = !{!1630, !1631, !1632, !1633, !1634, !1625, !1635}
!1630 = !DILocalVariable(name: "chr", arg: 1, scope: !1626, file: !2, line: 259, type: !31)
!1631 = !DILocalVariable(name: "caster", arg: 2, scope: !1626, file: !2, line: 259, type: !31)
!1632 = !DILocalVariable(name: "level", arg: 3, scope: !1626, file: !2, line: 259, type: !38)
!1633 = !DILocalVariable(name: "object", scope: !1626, file: !2, line: 262, type: !146)
!1634 = !DILocalVariable(name: "owner", scope: !1626, file: !2, line: 263, type: !146)
!1635 = !DILocalVariable(name: "rotation", scope: !1626, file: !2, line: 264, type: !13)
!1636 = !DILocation(line: 0, scope: !1626, inlinedAt: !1637)
!1637 = distinct !DILocation(line: 681, column: 13, scope: !1638)
!1638 = distinct !DILexicalBlock(scope: !1639, file: !2, line: 678, column: 38)
!1639 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 678, column: 13)
!1640 = distinct !DIAssignID()
!1641 = !DILocation(line: 0, scope: !1610)
!1642 = !DILocation(line: 646, column: 10, scope: !1643, atomGroup: 2, atomRank: 2)
!1643 = distinct !DILexicalBlock(scope: !1610, file: !2, line: 646, column: 9)
!1644 = !DILocation(line: 646, column: 9, scope: !1643, atomGroup: 2, atomRank: 1)
!1645 = !DILocation(line: 647, column: 30, scope: !1646)
!1646 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 646, column: 16)
!1647 = !DILocation(line: 647, column: 18, scope: !1646, atomGroup: 3, atomRank: 3)
!1648 = !DILocation(line: 648, column: 5, scope: !1646)
!1649 = !DILocation(line: 244, column: 12, scope: !742, inlinedAt: !1650)
!1650 = distinct !DILocation(line: 653, column: 27, scope: !1620)
!1651 = !DILocation(line: 244, column: 48, scope: !742, inlinedAt: !1650, atomGroup: 2, atomRank: 2)
!1652 = !DILocation(line: 244, column: 53, scope: !742, inlinedAt: !1650, atomGroup: 2, atomRank: 1)
!1653 = !DILocation(line: 244, column: 56, scope: !742, inlinedAt: !1650)
!1654 = !DILocation(line: 244, column: 73, scope: !742, inlinedAt: !1650, atomGroup: 3, atomRank: 2)
!1655 = !DILocation(line: 244, column: 78, scope: !742, inlinedAt: !1650, atomGroup: 3, atomRank: 1)
!1656 = !DILocation(line: 245, column: 13, scope: !742, inlinedAt: !1650)
!1657 = !DILocation(line: 245, column: 13, scope: !742, inlinedAt: !1650, atomGroup: 4, atomRank: 2)
!1658 = !DILocation(line: 245, column: 30, scope: !742, inlinedAt: !1650, atomGroup: 4, atomRank: 1)
!1659 = !DILocation(line: 0, scope: !1620)
!1660 = !DILocation(line: 654, column: 31, scope: !1620, atomGroup: 115, atomRank: 1)
!1661 = !DILocation(line: 245, column: 34, scope: !742, inlinedAt: !1650)
!1662 = !DILocation(line: 245, column: 33, scope: !742, inlinedAt: !1650)
!1663 = !DILocation(line: 654, column: 31, scope: !1620, atomGroup: 6, atomRank: 1)
!1664 = !DILocation(line: 655, column: 24, scope: !1620)
!1665 = !DILocation(line: 656, column: 31, scope: !1620, atomGroup: 10, atomRank: 2)
!1666 = !DILocation(line: 657, column: 36, scope: !1620, atomGroup: 12, atomRank: 1)
!1667 = !DILocation(line: 657, column: 50, scope: !1620, atomGroup: 13, atomRank: 1)
!1668 = !DILocation(line: 658, column: 23, scope: !1669, atomGroup: 118, atomRank: 2)
!1669 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 658, column: 13)
!1670 = !DILocation(line: 678, column: 20, scope: !1639, atomGroup: 25, atomRank: 1)
!1671 = !DILocation(line: 670, column: 24, scope: !1672, atomGroup: 18, atomRank: 1)
!1672 = distinct !DILexicalBlock(scope: !1673, file: !2, line: 670, column: 17)
!1673 = distinct !DILexicalBlock(scope: !1620, file: !2, line: 666, column: 9)
!1674 = !DILocation(line: 658, column: 27, scope: !1669, atomGroup: 118, atomRank: 1)
!1675 = !DILocation(line: 658, column: 23, scope: !1669, atomGroup: 15, atomRank: 2)
!1676 = !DILocation(line: 658, column: 27, scope: !1669, atomGroup: 15, atomRank: 1)
!1677 = !DILocation(line: 665, column: 62, scope: !1620)
!1678 = !DILocation(line: 665, column: 76, scope: !1620)
!1679 = !DILocation(line: 665, column: 9, scope: !1620)
!1680 = !DILocation(line: 671, column: 42, scope: !1672)
!1681 = !DILocation(line: 671, column: 17, scope: !1672)
!1682 = !DILocation(line: 671, column: 61, scope: !1672, atomGroup: 22, atomRank: 2)
!1683 = !DILocation(line: 671, column: 66, scope: !1672, atomGroup: 22, atomRank: 1)
!1684 = !DILocation(line: 672, column: 17, scope: !1672)
!1685 = !DILocation(line: 672, column: 46, scope: !1672, atomGroup: 23, atomRank: 2)
!1686 = !DILocation(line: 671, column: 66, scope: !1672, atomGroup: 23, atomRank: 1)
!1687 = !DILocation(line: 674, column: 29, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1672, file: !2, line: 672, column: 54)
!1689 = !DILocation(line: 674, column: 31, scope: !1688)
!1690 = !DILocation(line: 674, column: 31, scope: !1688, atomGroup: 24, atomRank: 2)
!1691 = !DILocation(line: 674, column: 31, scope: !1688, atomGroup: 24, atomRank: 1)
!1692 = !DILocation(line: 675, column: 63, scope: !1688)
!1693 = !DILocation(line: 675, column: 78, scope: !1688)
!1694 = !DILocation(line: 675, column: 17, scope: !1688)
!1695 = !DILocation(line: 676, column: 13, scope: !1688)
!1696 = !DILocation(line: 262, column: 29, scope: !1626, inlinedAt: !1637)
!1697 = !DILocation(line: 262, column: 29, scope: !1626, inlinedAt: !1637, atomGroup: 1, atomRank: 2)
!1698 = !DILocation(line: 263, column: 31, scope: !1626, inlinedAt: !1637)
!1699 = !DILocation(line: 263, column: 31, scope: !1626, inlinedAt: !1637, atomGroup: 2, atomRank: 2)
!1700 = !DILocation(line: 264, column: 5, scope: !1626, inlinedAt: !1637)
!1701 = !DILocation(line: 265, column: 21, scope: !1702, inlinedAt: !1637, atomGroup: 3, atomRank: 2)
!1702 = distinct !DILexicalBlock(scope: !1626, file: !2, line: 265, column: 9)
!1703 = !DILocation(line: 265, column: 27, scope: !1702, inlinedAt: !1637, atomGroup: 3, atomRank: 1)
!1704 = !DILocation(line: 267, column: 10, scope: !1705, inlinedAt: !1637)
!1705 = distinct !DILexicalBlock(scope: !1626, file: !2, line: 267, column: 9)
!1706 = !DILocation(line: 267, column: 33, scope: !1705, inlinedAt: !1637)
!1707 = !DILocation(line: 267, column: 10, scope: !1705, inlinedAt: !1637, atomGroup: 7, atomRank: 2)
!1708 = !DILocation(line: 267, column: 9, scope: !1705, inlinedAt: !1637, atomGroup: 7, atomRank: 1)
!1709 = !DILocation(line: 269, column: 33, scope: !1710, inlinedAt: !1637)
!1710 = distinct !DILexicalBlock(scope: !1626, file: !2, line: 269, column: 9)
!1711 = !DILocation(line: 269, column: 10, scope: !1710, inlinedAt: !1637, atomGroup: 9, atomRank: 2)
!1712 = !DILocation(line: 269, column: 9, scope: !1710, inlinedAt: !1637, atomGroup: 9, atomRank: 1)
!1713 = !DILocation(line: 270, column: 9, scope: !1714, inlinedAt: !1637)
!1714 = distinct !DILexicalBlock(scope: !1710, file: !2, line: 269, column: 43)
!1715 = !DILocation(line: 271, column: 9, scope: !1714, inlinedAt: !1637)
!1716 = !DILocation(line: 272, column: 42, scope: !1714, inlinedAt: !1637)
!1717 = !DILocation(line: 272, column: 9, scope: !1714, inlinedAt: !1637)
!1718 = !DILocation(line: 273, column: 38, scope: !1714, inlinedAt: !1637)
!1719 = !DILocation(line: 273, column: 40, scope: !1714, inlinedAt: !1637, atomGroup: 10, atomRank: 1)
!1720 = !DILocation(line: 274, column: 41, scope: !1714, inlinedAt: !1637, atomGroup: 11, atomRank: 1)
!1721 = !DILocation(line: 275, column: 63, scope: !1714, inlinedAt: !1637)
!1722 = !DILocation(line: 275, column: 9, scope: !1714, inlinedAt: !1637)
!1723 = !DILocation(line: 276, column: 5, scope: !1714, inlinedAt: !1637)
!1724 = !DILocation(line: 277, column: 5, scope: !1626, inlinedAt: !1637)
!1725 = !DILocation(line: 277, column: 59, scope: !1626, inlinedAt: !1637)
!1726 = !DILocation(line: 277, column: 59, scope: !1626, inlinedAt: !1637, atomGroup: 12, atomRank: 1)
!1727 = !DILocation(line: 278, column: 36, scope: !1626, inlinedAt: !1637, atomGroup: 13, atomRank: 2)
!1728 = !DILocation(line: 278, column: 5, scope: !1626, inlinedAt: !1637)
!1729 = !DILocation(line: 278, column: 34, scope: !1626, inlinedAt: !1637, atomGroup: 13, atomRank: 1)
!1730 = !DILocation(line: 279, column: 5, scope: !1626, inlinedAt: !1637)
!1731 = !DILocation(line: 279, column: 36, scope: !1626, inlinedAt: !1637, atomGroup: 14, atomRank: 1)
!1732 = !DILocation(line: 682, column: 40, scope: !1638)
!1733 = !DILocation(line: 280, column: 1, scope: !1626, inlinedAt: !1637)
!1734 = !DILocation(line: 682, column: 47, scope: !1638)
!1735 = !DILocation(line: 682, column: 13, scope: !1638)
!1736 = !DILocation(line: 683, column: 9, scope: !1638)
!1737 = !DILocation(line: 661, column: 40, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1669, file: !2, line: 658, column: 39)
!1739 = !DILocation(line: 661, column: 47, scope: !1738)
!1740 = !DILocation(line: 661, column: 13, scope: !1738)
!1741 = !DILocation(line: 662, column: 61, scope: !1738)
!1742 = !DILocation(line: 662, column: 75, scope: !1738)
!1743 = !DILocation(line: 662, column: 13, scope: !1738)
!1744 = !DILocation(line: 688, column: 5, scope: !1610)
!1745 = !DILocation(line: 689, column: 1, scope: !1610)
!1746 = !DILocation(line: 689, column: 1, scope: !1610, atomGroup: 27, atomRank: 1)
!1747 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !2, file: !2, line: 58, type: !1091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1748 = !DISubprogram(name: "BtlSuper_GetId", scope: !2, file: !2, line: 651, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1749 = !DISubprogram(name: "Port_Case06BlendPhase", scope: !2, file: !2, line: 659, type: !1750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1750 = !DISubroutineType(types: !1751)
!1751 = !{null, !38, !24, !38, !38, !38}
!1752 = !DISubprogram(name: "BtlSuper_GetStagePlacement", scope: !2, file: !2, line: 65, type: !1753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1753 = !DISubroutineType(types: !1754)
!1754 = !{null, !31, !37, !37, !377, !377}
!1755 = !DISubprogram(name: "PortStages_ImportedArena", scope: !2, file: !2, line: 667, type: !1244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1756 = !DISubprogram(name: "Battle_GetStage", scope: !2, file: !2, line: 667, type: !743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1757 = distinct !DISubprogram(name: "BtlChar_RequestPlaceOnPath", scope: !2, file: !2, line: 692, type: !29, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1758, keyInstructions: true)
!1758 = !{!1759}
!1759 = !DILocalVariable(name: "chr", arg: 1, scope: !1757, file: !2, line: 692, type: !31)
!1760 = !DILocation(line: 0, scope: !1757)
!1761 = !DILocation(line: 693, column: 5, scope: !1757)
!1762 = !DILocation(line: 694, column: 1, scope: !1757, atomGroup: 1, atomRank: 1)
!1763 = distinct !DISubprogram(name: "BtlChar_ClearSnapshots", scope: !2, file: !2, line: 697, type: !29, scopeLine: 697, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1764, keyInstructions: true)
!1764 = !{!1765}
!1765 = !DILocalVariable(name: "chr", arg: 1, scope: !1763, file: !2, line: 697, type: !31)
!1766 = !DILocation(line: 0, scope: !1763)
!1767 = !DILocation(line: 698, column: 10, scope: !1763)
!1768 = !DILocation(line: 698, column: 19, scope: !1763, atomGroup: 1, atomRank: 1)
!1769 = !DILocation(line: 699, column: 1, scope: !1763, atomGroup: 2, atomRank: 1)
!1770 = distinct !DISubprogram(name: "BtlChar_Snapshot", scope: !2, file: !2, line: 702, type: !571, scopeLine: 702, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1771, keyInstructions: true)
!1771 = !{!1772, !1773, !1774, !1775}
!1772 = !DILocalVariable(name: "chr", arg: 1, scope: !1770, file: !2, line: 702, type: !31)
!1773 = !DILocalVariable(name: "pos", arg: 2, scope: !1770, file: !2, line: 702, type: !377)
!1774 = !DILocalVariable(name: "rot", arg: 3, scope: !1770, file: !2, line: 702, type: !377)
!1775 = !DILocalVariable(name: "n", arg: 4, scope: !1770, file: !2, line: 702, type: !37)
!1776 = !DILocation(line: 0, scope: !1770)
!1777 = !DILocation(line: 703, column: 21, scope: !1770)
!1778 = !DILocation(line: 703, column: 16, scope: !1770)
!1779 = !DILocation(line: 703, column: 5, scope: !1770)
!1780 = !DILocation(line: 704, column: 21, scope: !1770)
!1781 = !DILocation(line: 704, column: 16, scope: !1770)
!1782 = !DILocation(line: 704, column: 5, scope: !1770)
!1783 = !DILocation(line: 705, column: 24, scope: !1770)
!1784 = !DILocation(line: 705, column: 10, scope: !1770)
!1785 = !DILocation(line: 705, column: 19, scope: !1770)
!1786 = !DILocation(line: 705, column: 19, scope: !1770, atomGroup: 1, atomRank: 2)
!1787 = !DILocation(line: 705, column: 19, scope: !1770, atomGroup: 1, atomRank: 1)
!1788 = !DILocation(line: 706, column: 16, scope: !1770)
!1789 = !DILocation(line: 706, column: 5, scope: !1770)
!1790 = !DILocation(line: 707, column: 16, scope: !1770)
!1791 = !DILocation(line: 707, column: 5, scope: !1770)
!1792 = !DILocation(line: 708, column: 19, scope: !1770)
!1793 = !DILocation(line: 708, column: 19, scope: !1770, atomGroup: 2, atomRank: 2)
!1794 = !DILocation(line: 708, column: 19, scope: !1770, atomGroup: 2, atomRank: 1)
!1795 = !DILocation(line: 709, column: 1, scope: !1770, atomGroup: 3, atomRank: 1)
!1796 = distinct !DISubprogram(name: "BtlChars_Snapshot", scope: !2, file: !2, line: 712, type: !1797, scopeLine: 712, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1799, keyInstructions: true)
!1797 = !DISubroutineType(types: !1798)
!1798 = !{null, !37}
!1799 = !{!1800, !1801, !1802, !1805}
!1800 = !DILocalVariable(name: "n", arg: 1, scope: !1796, file: !2, line: 712, type: !37)
!1801 = !DILocalVariable(name: "i", scope: !1796, file: !2, line: 713, type: !37)
!1802 = !DILocalVariable(name: "chr", scope: !1803, file: !2, line: 716, type: !1327)
!1803 = distinct !DILexicalBlock(scope: !1804, file: !2, line: 715, column: 46)
!1804 = distinct !DILexicalBlock(scope: !1796, file: !2, line: 715, column: 5)
!1805 = !DILocalVariable(name: "pose", scope: !1803, file: !2, line: 717, type: !293)
!1806 = !DILocation(line: 0, scope: !1796)
!1807 = !DILocation(line: 715, column: 21, scope: !1804)
!1808 = !DILocation(line: 715, column: 19, scope: !1804, atomGroup: 119, atomRank: 1)
!1809 = !DILocation(line: 715, column: 5, scope: !1796, atomGroup: 120, atomRank: 1)
!1810 = !DILocation(line: 716, column: 42, scope: !1803, atomGroup: 4, atomRank: 3)
!1811 = !DILocation(line: 0, scope: !1803)
!1812 = !DILocation(line: 717, column: 44, scope: !1803, atomGroup: 5, atomRank: 3)
!1813 = !DILocation(line: 717, column: 44, scope: !1803, atomGroup: 5, atomRank: 2)
!1814 = !DILocation(line: 719, column: 50, scope: !1803)
!1815 = !DILocation(line: 719, column: 43, scope: !1803)
!1816 = !DILocation(line: 0, scope: !1770, inlinedAt: !1817)
!1817 = distinct !DILocation(line: 719, column: 9, scope: !1803)
!1818 = !DILocation(line: 703, column: 21, scope: !1770, inlinedAt: !1817)
!1819 = !DILocation(line: 703, column: 16, scope: !1770, inlinedAt: !1817)
!1820 = !DILocation(line: 703, column: 5, scope: !1770, inlinedAt: !1817)
!1821 = !DILocation(line: 704, column: 21, scope: !1770, inlinedAt: !1817)
!1822 = !DILocation(line: 704, column: 16, scope: !1770, inlinedAt: !1817)
!1823 = !DILocation(line: 704, column: 5, scope: !1770, inlinedAt: !1817)
!1824 = !DILocation(line: 705, column: 10, scope: !1770, inlinedAt: !1817)
!1825 = !DILocation(line: 705, column: 19, scope: !1770, inlinedAt: !1817)
!1826 = !DILocation(line: 705, column: 19, scope: !1770, inlinedAt: !1817, atomGroup: 1, atomRank: 2)
!1827 = !DILocation(line: 705, column: 19, scope: !1770, inlinedAt: !1817, atomGroup: 1, atomRank: 1)
!1828 = !DILocation(line: 706, column: 16, scope: !1770, inlinedAt: !1817)
!1829 = !DILocation(line: 706, column: 5, scope: !1770, inlinedAt: !1817)
!1830 = !DILocation(line: 707, column: 16, scope: !1770, inlinedAt: !1817)
!1831 = !DILocation(line: 707, column: 5, scope: !1770, inlinedAt: !1817)
!1832 = !DILocation(line: 708, column: 19, scope: !1770, inlinedAt: !1817)
!1833 = !DILocation(line: 708, column: 19, scope: !1770, inlinedAt: !1817, atomGroup: 2, atomRank: 2)
!1834 = !DILocation(line: 708, column: 19, scope: !1770, inlinedAt: !1817, atomGroup: 2, atomRank: 1)
!1835 = !DILocation(line: 715, column: 42, scope: !1804, atomGroup: 6, atomRank: 2)
!1836 = !DILocation(line: 715, column: 19, scope: !1804, atomGroup: 2, atomRank: 1)
!1837 = !DILocation(line: 715, column: 5, scope: !1796, atomGroup: 3, atomRank: 1)
!1838 = distinct !{!1838, !1839, !1840}
!1839 = !DILocation(line: 715, column: 5, scope: !1796)
!1840 = !DILocation(line: 720, column: 5, scope: !1796)
!1841 = !DILocation(line: 721, column: 1, scope: !1796, atomGroup: 8, atomRank: 1)
!1842 = distinct !DISubprogram(name: "BtlChar_GetSnapPos", scope: !2, file: !2, line: 724, type: !1843, scopeLine: 724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1845, keyInstructions: true)
!1843 = !DISubroutineType(types: !1844)
!1844 = !{null, !31, !377, !37}
!1845 = !{!1846, !1847, !1848, !1849, !1853}
!1846 = !DILocalVariable(name: "chr", arg: 1, scope: !1842, file: !2, line: 724, type: !31)
!1847 = !DILocalVariable(name: "out", arg: 2, scope: !1842, file: !2, line: 724, type: !377)
!1848 = !DILocalVariable(name: "n", arg: 3, scope: !1842, file: !2, line: 724, type: !37)
!1849 = !DILocalVariable(name: "__r2l35", scope: !1850, file: !2, line: 728, type: !377)
!1850 = distinct !DILexicalBlock(scope: !1851, file: !2, line: 728, column: 10)
!1851 = distinct !DILexicalBlock(scope: !1852, file: !2, line: 727, column: 12)
!1852 = distinct !DILexicalBlock(scope: !1842, file: !2, line: 725, column: 9)
!1853 = !DILocalVariable(name: "__r2l36", scope: !1850, file: !2, line: 728, type: !377)
!1854 = !DILocation(line: 0, scope: !1842)
!1855 = !DILocation(line: 725, column: 14, scope: !1852)
!1856 = !DILocation(line: 725, column: 28, scope: !1852)
!1857 = !DILocation(line: 725, column: 23, scope: !1852)
!1858 = !DILocation(line: 725, column: 23, scope: !1852, atomGroup: 1, atomRank: 2)
!1859 = !DILocation(line: 725, column: 23, scope: !1852, atomGroup: 1, atomRank: 1)
!1860 = !DILocation(line: 726, column: 30, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1852, file: !2, line: 725, column: 35)
!1862 = !DILocation(line: 726, column: 25, scope: !1861)
!1863 = !DILocation(line: 727, column: 5, scope: !1861)
!1864 = !DILocation(line: 728, column: 36, scope: !1850)
!1865 = !DILocation(line: 0, scope: !1850)
!1866 = !DILocation(line: 0, scope: !1852)
!1867 = !DILocation(line: 730, column: 1, scope: !1842, atomGroup: 4, atomRank: 1)
!1868 = distinct !DISubprogram(name: "BtlChar_GetSnapRot", scope: !2, file: !2, line: 733, type: !1843, scopeLine: 733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1869, keyInstructions: true)
!1869 = !{!1870, !1871, !1872, !1873, !1877}
!1870 = !DILocalVariable(name: "chr", arg: 1, scope: !1868, file: !2, line: 733, type: !31)
!1871 = !DILocalVariable(name: "out", arg: 2, scope: !1868, file: !2, line: 733, type: !377)
!1872 = !DILocalVariable(name: "n", arg: 3, scope: !1868, file: !2, line: 733, type: !37)
!1873 = !DILocalVariable(name: "__r2l37", scope: !1874, file: !2, line: 737, type: !377)
!1874 = distinct !DILexicalBlock(scope: !1875, file: !2, line: 737, column: 10)
!1875 = distinct !DILexicalBlock(scope: !1876, file: !2, line: 736, column: 12)
!1876 = distinct !DILexicalBlock(scope: !1868, file: !2, line: 734, column: 9)
!1877 = !DILocalVariable(name: "__r2l38", scope: !1874, file: !2, line: 737, type: !377)
!1878 = !DILocation(line: 0, scope: !1868)
!1879 = !DILocation(line: 734, column: 14, scope: !1876)
!1880 = !DILocation(line: 734, column: 28, scope: !1876)
!1881 = !DILocation(line: 734, column: 23, scope: !1876)
!1882 = !DILocation(line: 734, column: 23, scope: !1876, atomGroup: 1, atomRank: 2)
!1883 = !DILocation(line: 734, column: 23, scope: !1876, atomGroup: 1, atomRank: 1)
!1884 = !DILocation(line: 735, column: 30, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1876, file: !2, line: 734, column: 35)
!1886 = !DILocation(line: 735, column: 25, scope: !1885)
!1887 = !DILocation(line: 736, column: 5, scope: !1885)
!1888 = !DILocation(line: 737, column: 36, scope: !1874)
!1889 = !DILocation(line: 737, column: 57, scope: !1874, atomGroup: 2, atomRank: 2)
!1890 = !DILocation(line: 0, scope: !1874)
!1891 = !DILocation(line: 0, scope: !1876)
!1892 = !DILocation(line: 739, column: 1, scope: !1868, atomGroup: 4, atomRank: 1)
!1893 = distinct !DISubprogram(name: "BtlChar_GetSnapDelta", scope: !2, file: !2, line: 742, type: !1894, scopeLine: 742, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1896, keyInstructions: true)
!1894 = !DISubroutineType(types: !1895)
!1895 = !{null, !31, !377, !37, !37}
!1896 = !{!1897, !1898, !1899, !1900, !1901, !1902}
!1897 = !DILocalVariable(name: "chr", arg: 1, scope: !1893, file: !2, line: 742, type: !31)
!1898 = !DILocalVariable(name: "out", arg: 2, scope: !1893, file: !2, line: 742, type: !377)
!1899 = !DILocalVariable(name: "from", arg: 3, scope: !1893, file: !2, line: 742, type: !37)
!1900 = !DILocalVariable(name: "to", arg: 4, scope: !1893, file: !2, line: 742, type: !37)
!1901 = !DILocalVariable(name: "a", scope: !1893, file: !2, line: 743, type: !13)
!1902 = !DILocalVariable(name: "b", scope: !1893, file: !2, line: 744, type: !13)
!1903 = distinct !DIAssignID()
!1904 = !DILocation(line: 0, scope: !1893)
!1905 = distinct !DIAssignID()
!1906 = !DILocation(line: 743, column: 5, scope: !1893)
!1907 = !DILocation(line: 744, column: 5, scope: !1893)
!1908 = !DILocation(line: 0, scope: !1842, inlinedAt: !1909)
!1909 = distinct !DILocation(line: 746, column: 5, scope: !1893)
!1910 = !DILocation(line: 725, column: 14, scope: !1852, inlinedAt: !1909)
!1911 = !DILocation(line: 725, column: 28, scope: !1852, inlinedAt: !1909)
!1912 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1909)
!1913 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1909, atomGroup: 1, atomRank: 2)
!1914 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1909, atomGroup: 1, atomRank: 1)
!1915 = !DILocation(line: 726, column: 30, scope: !1861, inlinedAt: !1909)
!1916 = !DILocation(line: 726, column: 25, scope: !1861, inlinedAt: !1909)
!1917 = !DILocation(line: 727, column: 5, scope: !1861, inlinedAt: !1909)
!1918 = !DILocation(line: 728, column: 36, scope: !1850, inlinedAt: !1909)
!1919 = !DILocation(line: 0, scope: !1850, inlinedAt: !1909)
!1920 = !DILocation(line: 0, scope: !1852, inlinedAt: !1909)
!1921 = !DILocation(line: 0, scope: !1842, inlinedAt: !1922)
!1922 = distinct !DILocation(line: 747, column: 5, scope: !1893)
!1923 = !DILocation(line: 725, column: 14, scope: !1852, inlinedAt: !1922)
!1924 = !DILocation(line: 725, column: 28, scope: !1852, inlinedAt: !1922)
!1925 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1922)
!1926 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1922, atomGroup: 1, atomRank: 2)
!1927 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1922, atomGroup: 1, atomRank: 1)
!1928 = !DILocation(line: 726, column: 30, scope: !1861, inlinedAt: !1922)
!1929 = !DILocation(line: 726, column: 25, scope: !1861, inlinedAt: !1922)
!1930 = !DILocation(line: 727, column: 5, scope: !1861, inlinedAt: !1922)
!1931 = !DILocation(line: 728, column: 36, scope: !1850, inlinedAt: !1922)
!1932 = !DILocation(line: 0, scope: !1850, inlinedAt: !1922)
!1933 = !DILocation(line: 0, scope: !1852, inlinedAt: !1922)
!1934 = !DILocation(line: 748, column: 5, scope: !1893)
!1935 = !DILocation(line: 749, column: 1, scope: !1893)
!1936 = !DILocation(line: 749, column: 1, scope: !1893, atomGroup: 1, atomRank: 1)
!1937 = distinct !DISubprogram(name: "BtlChar_GetMoveSince", scope: !2, file: !2, line: 752, type: !1843, scopeLine: 752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1938, keyInstructions: true)
!1938 = !{!1939, !1940, !1941, !1942, !1943, !1945, !1946}
!1939 = !DILocalVariable(name: "chr", arg: 1, scope: !1937, file: !2, line: 752, type: !31)
!1940 = !DILocalVariable(name: "out", arg: 2, scope: !1937, file: !2, line: 752, type: !377)
!1941 = !DILocalVariable(name: "n", arg: 3, scope: !1937, file: !2, line: 752, type: !37)
!1942 = !DILocalVariable(name: "a", scope: !1937, file: !2, line: 753, type: !13)
!1943 = !DILocalVariable(name: "__r2l39", scope: !1944, file: !2, line: 756, type: !377)
!1944 = distinct !DILexicalBlock(scope: !1937, file: !2, line: 756, column: 6)
!1945 = !DILocalVariable(name: "__r2l40", scope: !1944, file: !2, line: 756, type: !377)
!1946 = !DILocalVariable(name: "__r2l41", scope: !1944, file: !2, line: 756, type: !377)
!1947 = distinct !DIAssignID()
!1948 = !DILocation(line: 0, scope: !1937)
!1949 = !DILocation(line: 753, column: 5, scope: !1937)
!1950 = !DILocation(line: 0, scope: !1842, inlinedAt: !1951)
!1951 = distinct !DILocation(line: 755, column: 5, scope: !1937)
!1952 = !DILocation(line: 725, column: 14, scope: !1852, inlinedAt: !1951)
!1953 = !DILocation(line: 725, column: 28, scope: !1852, inlinedAt: !1951)
!1954 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1951)
!1955 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1951, atomGroup: 1, atomRank: 2)
!1956 = !DILocation(line: 725, column: 23, scope: !1852, inlinedAt: !1951, atomGroup: 1, atomRank: 1)
!1957 = !DILocation(line: 726, column: 30, scope: !1861, inlinedAt: !1951)
!1958 = !DILocation(line: 726, column: 25, scope: !1861, inlinedAt: !1951)
!1959 = !DILocation(line: 727, column: 5, scope: !1861, inlinedAt: !1951)
!1960 = !DILocation(line: 728, column: 36, scope: !1850, inlinedAt: !1951)
!1961 = !DILocation(line: 0, scope: !1850, inlinedAt: !1951)
!1962 = !DILocation(line: 0, scope: !1852, inlinedAt: !1951)
!1963 = !DILocation(line: 0, scope: !1944)
!1964 = !DILocation(line: 756, column: 60, scope: !1944)
!1965 = !DILocation(line: 756, column: 116, scope: !1944)
!1966 = !DILocation(line: 757, column: 1, scope: !1937)
!1967 = !DILocation(line: 757, column: 1, scope: !1937, atomGroup: 4, atomRank: 1)
!1968 = !DISubprogram(name: "Port_StoryHeld", scope: !2, file: !2, line: 491, type: !1244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

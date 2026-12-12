; ModuleID = '/src/port/build/gen/src/src/battle/eft_s.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_s.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%union.EftVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftTVec = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftSTexEntry = type { i64, i64 }
%struct.EftSScr = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftSClipVtx = type { [4 x float], [4 x float], [4 x float] }
%struct.EftArcChain = type { %union.EftVec, %union.EftVec, %union.EftVec, %union.EftVec, %union.EftVec, %union.EftVec, i32, i32, i32, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, [2 x i32] }
%struct.EftRayArg = type { %struct.EftTVec, [4 x i32], float, float, float, float, float, i32, i32, i32, i32, i32, i32, i32, i32, [3 x i32] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftTIVec = type { i32, i32, i32, i32 }
%struct.EftTClipVtx = type { %struct.EftTVec, %struct.EftTVec, %struct.EftTVec }

@D_002C3E18 = external global [6 x i32], align 16
@gEftChain = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@__const.EftChain_DrawStrandClipped.uv = private unnamed_addr constant [4 x %union.EftVec] [%union.EftVec { %struct.anon { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 } }, %union.EftVec { %struct.anon { float 0.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00 } }, %union.EftVec { %struct.anon { float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 } }, %union.EftVec { %struct.anon { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00 } }], align 16
@gEftChainList = external local_unnamed_addr global i32, align 4
@D_002C3E48 = external global [6 x i32], align 16
@gEftRay = external local_unnamed_addr global i32, align 4
@gEftRayClass = external global [6 x i32], align 16
@__const.EftRay_DrawRays.base = private unnamed_addr constant [4 x %struct.EftTVec] [%struct.EftTVec { float -1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, %struct.EftTVec { float 1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, %struct.EftTVec { float -1.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, %struct.EftTVec { float 1.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }], align 16
@gOtZ = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !386 {
    #dbg_value(ptr %0, !408, !DIExpression(), !409)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !410
  ret void, !dbg !411
}

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_PostUpdateCb(ptr noundef %0) local_unnamed_addr #0 !dbg !413 {
    #dbg_value(ptr %0, !415, !DIExpression(), !416)
  tail call void @EftKiObj_PostUpdate(ptr noundef %0) #10, !dbg !417
  ret void, !dbg !418
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_PostUpdate(ptr noundef %0) local_unnamed_addr #0 !dbg !419 {
    #dbg_value(ptr %0, !421, !DIExpression(), !423)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !424
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !425
    #dbg_value(ptr addrspace(271) %3, !422, !DIExpression(), !423)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !426
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !426
  %6 = and i32 %5, 64, !dbg !428
  %7 = icmp eq i32 %6, 0, !dbg !429
  br i1 %7, label %18, label %8, !dbg !430

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 18, !dbg !431
  %10 = load i16, ptr addrspace(271) %9, align 2, !dbg !431
  %11 = sext i16 %10 to i32, !dbg !434
  %12 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %11, i32 noundef 0) #9, !dbg !435
  %13 = icmp eq i32 %12, 0, !dbg !436
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !437
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !437
  br i1 %13, label %16, label %17, !dbg !438

16:                                               ; preds = %8
  tail call void @EftObj_SetVisible(i32 noundef %15, i32 noundef 1) #9, !dbg !439
  br label %21, !dbg !441

17:                                               ; preds = %8
  tail call void @EftObj_SetVisible(i32 noundef %15, i32 noundef 0) #9, !dbg !442
  br label %21

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !444
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !444
  tail call void @EftObj_SetVisible(i32 noundef %20, i32 noundef 0) #9, !dbg !446
  br label %21

21:                                               ; preds = %16, %17, %18
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !447
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !447
  %24 = icmp eq i32 %23, -1, !dbg !449
  br i1 %24, label %64, label %25, !dbg !450

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !451
  %27 = load i32, ptr %26, align 4, !dbg !451
  %28 = and i32 %27, 63, !dbg !454
  %29 = icmp eq i32 %28, 0, !dbg !455
  br i1 %29, label %42, label %30, !dbg !456

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 212, !dbg !457
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !459
  %32 = load i32, ptr addrspace(271) %4, align 16, !dbg !460
  %33 = and i32 %32, 16, !dbg !462
  %34 = icmp eq i32 %33, 0, !dbg !463
  br i1 %34, label %35, label %64, !dbg !464

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !465
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !467
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !468
  tail call void @Vec3_Copy(ptr noundef %37, ptr noundef nonnull %38) #9, !dbg !469
  tail call void @EftKiObj_Break(ptr noundef nonnull %0, ptr noundef %37) #10, !dbg !470
  %39 = load i32, ptr addrspace(271) %4, align 16, !dbg !471
  %40 = and i32 %39, -209, !dbg !472
  %41 = or disjoint i32 %40, 16, !dbg !472
  store i32 %41, ptr addrspace(271) %4, align 16, !dbg !473
  br label %64, !dbg !474

42:                                               ; preds = %25
  %43 = and i32 %27, 192, !dbg !475
  %44 = icmp eq i32 %43, 0, !dbg !477
  br i1 %44, label %64, label %45, !dbg !478

45:                                               ; preds = %42
  %46 = load i32, ptr addrspace(271) %4, align 16, !dbg !479
  %47 = and i32 %46, 4, !dbg !482
  %48 = icmp eq i32 %47, 0, !dbg !483
  br i1 %48, label %49, label %64, !dbg !484

49:                                               ; preds = %45
  %50 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !485
  tail call void @EftKiObj_Turn(ptr noundef nonnull %0, ptr noundef %50) #9, !dbg !487
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !488
  %52 = load float, ptr %51, align 16, !dbg !489
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !490
  store float %52, ptr addrspace(271) %53, align 16, !dbg !491
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !492
  %55 = load float, ptr %54, align 4, !dbg !493
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !494
  store float %55, ptr addrspace(271) %56, align 4, !dbg !495
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !496
  %58 = load float, ptr %57, align 8, !dbg !497
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !498
  store float %58, ptr addrspace(271) %59, align 8, !dbg !499
  %60 = load i32, ptr addrspace(271) %4, align 16, !dbg !500
  %61 = or i32 %60, 32, !dbg !501
  store i32 %61, ptr addrspace(271) %4, align 16, !dbg !502
  %62 = load i32, ptr %26, align 4, !dbg !503
  %63 = and i32 %62, -193, !dbg !504
  store i32 %63, ptr %26, align 4, !dbg !505
  br label %64, !dbg !506

64:                                               ; preds = %35, %30, %45, %49, %42, %21
  ret void, !dbg !507
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_DrawCb(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !508 {
    #dbg_value(ptr %0, !510, !DIExpression(), !511)
  tail call void @EftKiObj_Draw(ptr noundef %0) #10, !dbg !512
  ret void, !dbg !513
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !514 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !527
    #dbg_assign(i1 poison, !517, !DIExpression(), !527, ptr %2, !DIExpression(), !528)
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !529
    #dbg_assign(i1 poison, !518, !DIExpression(), !529, ptr %3, !DIExpression(), !528)
  %4 = alloca %union.EftVec, align 16, !DIAssignID !530
    #dbg_assign(i1 poison, !519, !DIExpression(), !530, ptr %4, !DIExpression(), !528)
    #dbg_value(ptr %0, !516, !DIExpression(), !528)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !531
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !532
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !533
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !534
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !535
    #dbg_value(ptr addrspace(271) %6, !520, !DIExpression(), !528)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 300, !dbg !536
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !536
  %9 = icmp eq i32 %8, -1, !dbg !537
  br i1 %9, label %32, label %10, !dbg !538

10:                                               ; preds = %1
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #9, !dbg !539
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #9, !dbg !540
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224, !dbg !541
  %12 = load float, ptr addrspace(271) %11, align 16, !dbg !542
  store float %12, ptr %3, align 4, !dbg !543, !DIAssignID !544
    #dbg_assign(float %12, !518, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !544, ptr %3, !DIExpression(), !528)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !545
  store float %12, ptr %13, align 4, !dbg !546, !DIAssignID !547
    #dbg_assign(float %12, !518, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !547, ptr %13, !DIExpression(), !528)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !548
  store float %12, ptr %14, align 4, !dbg !549, !DIAssignID !550
    #dbg_assign(float %12, !518, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !550, ptr %14, !DIExpression(), !528)
  call void @Mtx_Mul(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %3) #9, !dbg !551
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 232, !dbg !552
  %16 = load float, ptr addrspace(271) %15, align 8, !dbg !552
  %17 = fneg float %16, !dbg !553
  %18 = call float @EftMath_WrapAngle(float noundef %17) #9, !dbg !554
    #dbg_value(float %18, !521, !DIExpression(), !555)
    #dbg_value(ptr %2, !525, !DIExpression(), !555)
    #dbg_value(ptr %2, !526, !DIExpression(), !555)
  call void @Mtx_RotateX(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %18) #9, !dbg !556
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !557
  %20 = load float, ptr addrspace(271) %19, align 16, !dbg !558
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !559
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !559
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !560
  %24 = load float, ptr addrspace(271) %23, align 8, !dbg !560
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %20, float noundef %22, float noundef %24, float noundef 1.000000e+00) #9, !dbg !561
  call void @Mtx_SetTrans(ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !562
  %25 = load i32, ptr addrspace(271) %7, align 4, !dbg !563
  call void @EftObj_SetMtx(i32 noundef %25, ptr noundef nonnull %2) #9, !dbg !564
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !565
  %27 = load i16, ptr addrspace(271) %26, align 16, !dbg !565
  %28 = sext i16 %27 to i32, !dbg !567
  %29 = call i32 @BtlScene_IsEffectHidden(i32 noundef %28, i32 noundef 0) #9, !dbg !568
  %30 = icmp eq i32 %29, 0, !dbg !569
  br i1 %30, label %31, label %32, !dbg !570

31:                                               ; preds = %10
  call void @EftKiObj_DrawFrags(ptr noundef nonnull %0) #10, !dbg !571
  br label %32, !dbg !573

32:                                               ; preds = %10, %31, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !574
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !574
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !574
  ret void, !dbg !575
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObjMgr_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !576 {
    #dbg_value(ptr %0, !581, !DIExpression(), !609)
    #dbg_value(ptr %1, !582, !DIExpression(), !609)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !610
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !611
    #dbg_value(ptr addrspace(271) %4, !583, !DIExpression(), !609)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !612
    #dbg_value(i64 88, !603, !DIExpression(), !613)
  %5 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !614
    #dbg_value(i32 %5, !605, !DIExpression(), !613)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 88) #9, !dbg !615
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !616
  store ptr addrspace(271) %7, ptr addrspace(271) %4, align 4, !dbg !617
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 88) #9, !dbg !618
  %9 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !619
    #dbg_value(ptr addrspace(271) %9, !601, !DIExpression(), !609)
  %10 = load i32, ptr %1, align 4, !dbg !620
  %11 = tail call ptr @BtlScene_GetCharPackEntry(i32 noundef %10, i32 noundef 3) #9, !dbg !621
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !622
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !623
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !624
  %14 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %11, i32 noundef 1) #9, !dbg !625
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !626
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !627
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 4, !dbg !628
  %17 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !629
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !630
  %19 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %18, i32 noundef 2) #9, !dbg !631
    #dbg_value(ptr %19, !606, !DIExpression(), !632)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !633
    #dbg_value(ptr addrspace(271) %20, !608, !DIExpression(), !632)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !634
  tail call void @EftTexSet_Load4(ptr noundef %21, ptr noundef %19) #9, !dbg !635
  %22 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 10, i32 noundef 480) #9, !dbg !636
    #dbg_value(ptr addrspace(271) poison, !602, !DIExpression(), !609)
  %23 = load i32, ptr %1, align 4, !dbg !637
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !638
  %25 = load i32, ptr %24, align 4, !dbg !638
  tail call void @EftChar_SetList(i32 noundef %23, i32 noundef %25, ptr noundef %22) #9, !dbg !639
  ret void, !dbg !640
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !647 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !650 dso_local ptr @BtlScene_GetCharPackEntry(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !656 dso_local void @EftTexSet_Load4(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !659 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !662 dso_local void @EftChar_SetList(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObjMgr_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !665 {
    #dbg_value(ptr %0, !667, !DIExpression(), !674)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !675
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !676
    #dbg_value(ptr addrspace(271) %3, !668, !DIExpression(), !674)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !677
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !678
  br i1 %5, label %9, label %6, !dbg !679

6:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !669, !DIExpression(), !680)
  %7 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !681
    #dbg_value(i32 %7, !673, !DIExpression(), !680)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !682
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #9, !dbg !683
  store ptr addrspace(271) null, ptr addrspace(271) %3, align 4, !dbg !684
  br label %9, !dbg !685

9:                                                ; preds = %6, %1
  ret void, !dbg !686
}

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftKiObjMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !690 {
    #dbg_value(ptr %0, !692, !DIExpression(), !694)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !695
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !696
    #dbg_value(ptr addrspace(271) %3, !693, !DIExpression(), !694)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !697
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !698
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !699
  ret void, !dbg !700
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Create(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !701 {
    #dbg_value(ptr %0, !705, !DIExpression(DW_OP_deref), !707)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !708
  %3 = load i16, ptr %2, align 2, !dbg !708
  %4 = sext i16 %3 to i32, !dbg !709
  %5 = tail call ptr @EftChar_GetList(i32 noundef %4, i32 noundef 1) #9, !dbg !710
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !711
    #dbg_value(ptr addrspace(271) %6, !706, !DIExpression(), !707)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !712
  br i1 %7, label %10, label %8, !dbg !714

8:                                                ; preds = %1
  %9 = tail call ptr @BtlTaskList_AddTail(ptr noundef %5, ptr noundef nonnull @D_002C3E18, ptr noundef nonnull %0) #9, !dbg !715
  br label %10, !dbg !717

10:                                               ; preds = %8, %1
  ret void, !dbg !718
}

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local ptr @EftChar_GetList(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !720 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftKiObj_SetBlock(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !723 {
    #dbg_value(ptr %0, !728, !DIExpression(), !730)
    #dbg_value(ptr %1, !729, !DIExpression(), !730)
  %3 = icmp eq ptr %0, null, !dbg !731
  br i1 %3, label %17, label %4, !dbg !733

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 16, !dbg !734
  %6 = and i8 %5, 1, !dbg !735
  %7 = icmp eq i8 %6, 0, !dbg !736
  br i1 %7, label %8, label %17, !dbg !737

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !738
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !738
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !739
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftKiObj_Update to ptr addrspace(271)), !dbg !740
  br i1 %12, label %13, label %17, !dbg !741

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !742
  %15 = load ptr addrspace(271), ptr %14, align 8, !dbg !742
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 144, !dbg !744
  %p32fix.1 = addrspacecast ptr addrspace(271) %16 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.1, ptr noundef nonnull align 8 dereferenceable(64) %1, i64 64, i1 false), !dbg !745
  br label %17, !dbg !746

17:                                               ; preds = %13, %8, %4, %2
  ret void, !dbg !747
}

; Function Attrs: noimplicitfloat
declare dso_local void @EftKiObj_Update(ptr noundef) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftKiObj_Step(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !748 {
    #dbg_value(ptr %0, !752, !DIExpression(), !755)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !756
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !757
    #dbg_value(ptr addrspace(271) %3, !753, !DIExpression(), !755)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 244, !dbg !758
  %5 = load i16, ptr addrspace(271) %4, align 4, !dbg !759
  %6 = add i16 %5, 1, !dbg !760
  store i16 %6, ptr addrspace(271) %4, align 4, !dbg !761
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !762
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !762
  %9 = icmp eq i32 %8, -1, !dbg !764
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !755
  br i1 %9, label %12, label %14, !dbg !765

12:                                               ; preds = %1
  %13 = or i32 %11, 8, !dbg !766
  store i32 %13, ptr addrspace(271) %10, align 16, !dbg !768
  br label %14, !dbg !769

14:                                               ; preds = %1, %12
  %15 = phi i32 [ %13, %12 ], [ %11, %1 ], !dbg !770
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !770
  %17 = and i32 %15, 16, !dbg !772
  %18 = icmp eq i32 %17, 0, !dbg !773
  br i1 %18, label %19, label %41, !dbg !774

19:                                               ; preds = %14
  %20 = and i32 %15, 2, !dbg !775
  %21 = icmp eq i32 %20, 0, !dbg !778
  br i1 %21, label %28, label %22, !dbg !779

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !780
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !782
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !783
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !784
  tail call void @Vec4_Copy(ptr noundef %24, ptr noundef %26) #9, !dbg !785
  %27 = load i32, ptr addrspace(271) %16, align 16, !dbg !786
  br label %28, !dbg !787

28:                                               ; preds = %19, %22
  %29 = phi i32 [ %27, %22 ], [ %15, %19 ], !dbg !786
  %30 = or i32 %29, 2, !dbg !788
  store i32 %30, ptr addrspace(271) %16, align 16, !dbg !789
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !790
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !791
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !792
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !793
  tail call void @Vec3_Add(ptr noundef %32, ptr noundef %32, ptr noundef %34) #9, !dbg !794
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !795
  %36 = load float, ptr addrspace(271) %35, align 16, !dbg !795
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !796
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !797
  %39 = fadd float %36, %38, !dbg !798
  store float %39, ptr addrspace(271) %37, align 4, !dbg !799
  %40 = load i16, ptr addrspace(271) %4, align 4, !dbg !800
  br label %41, !dbg !801

41:                                               ; preds = %28, %14
  %42 = phi i16 [ %40, %28 ], [ %6, %14 ], !dbg !800
    #dbg_value(i32 360, !754, !DIExpression(), !755)
  %43 = sext i16 %42 to i32, !dbg !802
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236, !dbg !803
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !803
  %46 = fptosi float %45 to i32, !dbg !804
  %47 = mul nsw i32 %46, %43, !dbg !805
  %48 = srem i32 %47, 360, !dbg !806
  %49 = sitofp i32 %48 to float, !dbg !807
  %50 = fmul float %49, 0x400921FB40000000, !dbg !808
  %51 = fdiv float %50, 1.800000e+02, !dbg !809
  %52 = tail call float @EftMath_WrapAngle(float noundef %51) #9, !dbg !810
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !811
  store float %52, ptr addrspace(271) %53, align 8, !dbg !812
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 468, !dbg !813
  %55 = load i16, ptr addrspace(271) %54, align 4, !dbg !813
  %56 = icmp slt i16 %55, 1, !dbg !815
  br i1 %56, label %57, label %60, !dbg !816

57:                                               ; preds = %41
  %58 = load i32, ptr addrspace(271) %16, align 16, !dbg !817
  %59 = or i32 %58, 8, !dbg !819
  store i32 %59, ptr addrspace(271) %16, align 16, !dbg !820
  br label %60, !dbg !821

60:                                               ; preds = %57, %41
  tail call void @EftKiObj_StepFrags(ptr noundef nonnull %0) #10, !dbg !822
  ret i32 0, !dbg !823
}

; Function Attrs: noimplicitfloat
declare !dbg !824 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !827 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_StepFrags(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !833 {
    #dbg_value(ptr %0, !835, !DIExpression(), !840)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !841
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !842
    #dbg_value(ptr addrspace(271) %3, !836, !DIExpression(), !840)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !843
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !843
  %6 = and i32 %5, 256, !dbg !845
  %7 = icmp eq i32 %6, 0, !dbg !846
  br i1 %7, label %57, label %8, !dbg !847

8:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %3, !837, !DIExpression(DW_OP_plus_uconst, 304, DW_OP_stack_value), !840)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 468, !dbg !848
  %10 = load i16, ptr addrspace(271) %9, align 4, !dbg !850
  %11 = add i16 %10, -1, !dbg !851
  store i16 %11, ptr addrspace(271) %9, align 4, !dbg !852
  %12 = icmp slt i16 %11, 1, !dbg !853
  br i1 %12, label %13, label %15, !dbg !855

13:                                               ; preds = %8
  store i16 0, ptr addrspace(271) %9, align 4, !dbg !856
  %14 = and i32 %5, -257, !dbg !858
  store i32 %14, ptr addrspace(271) %4, align 16, !dbg !859
  br label %57, !dbg !860

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 304, !dbg !861
    #dbg_value(ptr addrspace(271) %16, !837, !DIExpression(), !840)
    #dbg_value(i32 0, !839, !DIExpression(), !840)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240
    #dbg_value(i32 0, !839, !DIExpression(), !840)
    #dbg_value(ptr addrspace(271) %16, !837, !DIExpression(), !840)
  %18 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !862
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !866
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !867
  tail call void @Vec3_Add(ptr noundef %18, ptr noundef %18, ptr noundef %20) #9, !dbg !868
  %21 = load float, ptr addrspace(271) %17, align 16, !dbg !869
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 324, !dbg !870
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !871
  %24 = fadd float %21, %23, !dbg !872
  store float %24, ptr addrspace(271) %22, align 4, !dbg !873
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !874
    #dbg_value(ptr addrspace(271) %25, !837, !DIExpression(), !840)
    #dbg_value(i32 1, !839, !DIExpression(), !840)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !862
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 352, !dbg !866
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !867
  tail call void @Vec3_Add(ptr noundef %26, ptr noundef %26, ptr noundef %28) #9, !dbg !868
  %29 = load float, ptr addrspace(271) %17, align 16, !dbg !869
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 356, !dbg !870
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !871
  %32 = fadd float %29, %31, !dbg !875
  store float %32, ptr addrspace(271) %30, align 4, !dbg !876
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !877
    #dbg_value(ptr addrspace(271) %33, !837, !DIExpression(), !840)
    #dbg_value(i32 2, !839, !DIExpression(), !840)
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !862
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !866
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !867
  tail call void @Vec3_Add(ptr noundef %34, ptr noundef %34, ptr noundef %36) #9, !dbg !868
  %37 = load float, ptr addrspace(271) %17, align 16, !dbg !869
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 388, !dbg !870
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !871
  %40 = fadd float %37, %39, !dbg !878
  store float %40, ptr addrspace(271) %38, align 4, !dbg !879
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !880
    #dbg_value(ptr addrspace(271) %41, !837, !DIExpression(), !840)
    #dbg_value(i32 3, !839, !DIExpression(), !840)
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !862
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 416, !dbg !866
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !867
  tail call void @Vec3_Add(ptr noundef %42, ptr noundef %42, ptr noundef %44) #9, !dbg !868
  %45 = load float, ptr addrspace(271) %17, align 16, !dbg !869
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 420, !dbg !870
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !871
  %48 = fadd float %45, %47, !dbg !881
  store float %48, ptr addrspace(271) %46, align 4, !dbg !882
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !883
    #dbg_value(ptr addrspace(271) %49, !837, !DIExpression(), !840)
    #dbg_value(i32 4, !839, !DIExpression(), !840)
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !862
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !866
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !867
  tail call void @Vec3_Add(ptr noundef %50, ptr noundef %50, ptr noundef %52) #9, !dbg !868
  %53 = load float, ptr addrspace(271) %17, align 16, !dbg !869
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 452, !dbg !870
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !871
  %56 = fadd float %53, %55, !dbg !884
  store float %56, ptr addrspace(271) %54, align 4, !dbg !885
    #dbg_value(ptr addrspace(271) %49, !837, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !840)
    #dbg_value(i32 5, !839, !DIExpression(), !840)
  br label %57, !dbg !886

57:                                               ; preds = %15, %13, %1
  ret void, !dbg !886
}

; Function Attrs: noimplicitfloat
declare !dbg !887 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !890 dso_local void @EftObj_SetVisible(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !893 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_Break(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !894 {
    #dbg_value(ptr %0, !899, !DIExpression(), !904)
    #dbg_value(ptr %1, !900, !DIExpression(), !904)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !905
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !906
    #dbg_value(ptr addrspace(271) %4, !901, !DIExpression(), !904)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 304, !dbg !907
    #dbg_value(ptr addrspace(271) %5, !902, !DIExpression(), !904)
    #dbg_value(i32 0, !903, !DIExpression(), !904)
  br label %6, !dbg !908

6:                                                ; preds = %2, %6
  %7 = phi i32 [ 0, %2 ], [ %36, %6 ]
  %8 = phi ptr addrspace(271) [ %5, %2 ], [ %35, %6 ]
    #dbg_value(i32 %7, !903, !DIExpression(), !904)
    #dbg_value(ptr addrspace(271) %8, !902, !DIExpression(), !904)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !909
  tail call void @Vec4_Copy(ptr noundef %9, ptr noundef %1) #9, !dbg !912
  %10 = tail call i32 @Port_Rand() #9, !dbg !913
  %11 = sitofp i32 %10 to float, !dbg !914
  %12 = fdiv float %11, 0x41DFFFFFE0000000, !dbg !915
  %13 = fmul float %12, 2.000000e+00, !dbg !916
  %14 = fadd float %13, -1.000000e+00, !dbg !917
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !918
  store float %14, ptr addrspace(271) %15, align 16, !dbg !919
  %16 = tail call i32 @Port_Rand() #9, !dbg !920
  %17 = sitofp i32 %16 to float, !dbg !921
  %18 = fdiv float %17, 0xC1DFFFFFE0000000, !dbg !922
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !923
  store float %18, ptr addrspace(271) %19, align 4, !dbg !924
  %20 = tail call i32 @Port_Rand() #9, !dbg !925
  %21 = sitofp i32 %20 to float, !dbg !926
  %22 = fdiv float %21, 0x41DFFFFFE0000000, !dbg !927
  %23 = fmul float %22, 2.000000e+00, !dbg !928
  %24 = fadd float %23, -1.000000e+00, !dbg !929
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !930
  store float %24, ptr addrspace(271) %25, align 8, !dbg !931
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !932
  store float 1.000000e+00, ptr addrspace(271) %26, align 4, !dbg !933
  %27 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !934
  tail call void @Vec3_Normalize(ptr noundef %27, ptr noundef %27) #9, !dbg !935
  tail call void @Vec3_Scale(ptr noundef %27, ptr noundef %27, float noundef 4.000000e+00) #9, !dbg !936
  %28 = load float, ptr addrspace(271) %19, align 4, !dbg !937
  %29 = fmul float %28, 0x3FF4CCCCC0000000, !dbg !938
  store float %29, ptr addrspace(271) %19, align 4, !dbg !939
  %30 = tail call i32 @Port_Rand() #9, !dbg !940
  %31 = sitofp i32 %30 to float, !dbg !941
  %32 = fdiv float %31, 0x41DFFFFFE0000000, !dbg !942
  %33 = fmul float %32, 5.000000e-01, !dbg !943
  %34 = fadd float %33, 5.000000e-01, !dbg !944
  store float %34, ptr addrspace(271) %26, align 4, !dbg !945
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !946
    #dbg_value(ptr addrspace(271) %35, !902, !DIExpression(), !904)
  %36 = add nuw nsw i32 %7, 1, !dbg !947
    #dbg_value(i32 %36, !903, !DIExpression(), !904)
  %37 = icmp eq i32 %36, 5, !dbg !948
  br i1 %37, label %38, label %6, !dbg !949, !llvm.loop !950

38:                                               ; preds = %6
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !953
  %40 = load i32, ptr addrspace(271) %39, align 16, !dbg !954
  %41 = or i32 %40, 256, !dbg !955
  store i32 %41, ptr addrspace(271) %39, align 16, !dbg !956
  ret void, !dbg !957
}

; Function Attrs: noimplicitfloat
declare !dbg !958 dso_local void @EftKiObj_Turn(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !965 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !968 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !971 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !974 dso_local void @Mtx_SetTrans(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !977 dso_local void @EftObj_SetMtx(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftKiObj_DrawFrags(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !980 {
    #dbg_value(ptr %0, !982, !DIExpression(), !986)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !987
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !988
    #dbg_value(ptr addrspace(271) %3, !983, !DIExpression(), !986)
    #dbg_value(ptr addrspace(271) %3, !984, !DIExpression(DW_OP_plus_uconst, 304, DW_OP_stack_value), !986)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !989
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !989
  %6 = and i32 %5, 256, !dbg !991
  %7 = icmp eq i32 %6, 0, !dbg !992
  br i1 %7, label %34, label %8, !dbg !993

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 304, !dbg !994
    #dbg_value(ptr addrspace(271) %9, !984, !DIExpression(), !986)
    #dbg_value(i32 0, !985, !DIExpression(), !986)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 464
  br label %13, !dbg !995

13:                                               ; preds = %8, %13
  %14 = phi i32 [ 0, %8 ], [ %31, %13 ]
  %15 = phi ptr addrspace(271) [ %9, %8 ], [ %32, %13 ]
    #dbg_value(i32 %14, !985, !DIExpression(), !986)
    #dbg_value(ptr addrspace(271) %15, !984, !DIExpression(), !986)
  %16 = load float, ptr addrspace(271) %15, align 16, !dbg !997
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !1000
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !1000
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !1001
  %20 = load float, ptr addrspace(271) %19, align 8, !dbg !1001
  %21 = load float, ptr addrspace(271) %10, align 8, !dbg !1002
  %22 = load float, ptr addrspace(271) %11, align 16, !dbg !1003
  %23 = fmul float %22, 0x3FD9999980000000, !dbg !1004
  %24 = fmul float %23, 4.096000e+03, !dbg !1005
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 28, !dbg !1006
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1006
  %27 = fmul float %26, %24, !dbg !1007
  %28 = fptoui float %27 to i32, !dbg !1008
  %29 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !1009
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1010
  tail call void @EftSpr_DrawRot(i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef -128, float noundef %16, float noundef %18, float noundef %20, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %21, i32 noundef 0, i32 noundef 0, i32 noundef 64, i32 noundef 64, i32 noundef 0, i32 noundef %28, i32 noundef 0, i32 noundef 0, ptr noundef %30) #9, !dbg !1011
  %31 = add nuw nsw i32 %14, 1, !dbg !1012
    #dbg_value(i32 %31, !985, !DIExpression(), !986)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !1013
    #dbg_value(ptr addrspace(271) %32, !984, !DIExpression(), !986)
  %33 = icmp eq i32 %31, 5, !dbg !1014
  br i1 %33, label %34, label %13, !dbg !1015, !llvm.loop !1016

34:                                               ; preds = %13, %1
  ret void, !dbg !1019
}

; Function Attrs: noimplicitfloat
declare !dbg !1020 dso_local i32 @Port_Rand() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1022 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1025 dso_local void @EftSpr_DrawRot(i8 noundef, i8 noundef, i8 noundef, i8 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftChain_SetTex(ptr noundef writeonly captures(none) initializes((36, 40), (3808, 3840)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !1028 {
    #dbg_value(ptr %0, !1241, !DIExpression(), !1245)
    #dbg_value(ptr %1, !1242, !DIExpression(), !1245)
    #dbg_value(i32 %2, !1243, !DIExpression(), !1245)
    #dbg_value(i32 %3, !1244, !DIExpression(), !1245)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3808, !dbg !1246
  %6 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1247
  %7 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %6, i32 %2, !dbg !1247
  %p32fix.2 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef align 16 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !1248
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !1249
  %9 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %6, i32 %3, !dbg !1250
  %p32fix.3 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef align 16 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !1251
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1252
  store i32 %3, ptr %10, align 4, !dbg !1253
  ret void, !dbg !1254
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_BuildTex(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1255 {
    #dbg_value(ptr %0, !1259, !DIExpression(), !1262)
    #dbg_value(ptr %1, !1260, !DIExpression(), !1262)
    #dbg_value(i32 1, !1261, !DIExpression(), !1262)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1263
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !1263
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !1265
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1265
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1266
  %8 = load i32, ptr %7, align 4, !dbg !1266
  %9 = shl nuw i32 1, %8, !dbg !1267
  %10 = and i32 %9, %6, !dbg !1268
  %11 = icmp eq i32 %10, 0, !dbg !1269
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3840, !dbg !1270
  br i1 %11, label %13, label %30, !dbg !1271

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3808, !dbg !1272
  %15 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %14, i32 noundef 1, i32 noundef 0) #9, !dbg !1274
  store i64 %15, ptr %12, align 16, !dbg !1275
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !1276
  %17 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %16) #9, !dbg !1277
  %18 = shl i64 %17, 37, !dbg !1278
  %19 = load i64, ptr %12, align 16, !dbg !1279
  %20 = or i64 %19, %18, !dbg !1280
  store i64 %20, ptr %12, align 16, !dbg !1281
  %21 = load ptr addrspace(271), ptr %3, align 16, !dbg !1282
  %22 = load i32, ptr %7, align 4, !dbg !1283
  %23 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %21, i32 %22, !dbg !1284
  store i64 %20, ptr addrspace(271) %23, align 16, !dbg !1285
  %24 = load i32, ptr %7, align 4, !dbg !1286
  %25 = shl nuw i32 1, %24, !dbg !1287
  %26 = load ptr addrspace(271), ptr %3, align 16, !dbg !1288
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 260, !dbg !1289
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1290
  %29 = or i32 %28, %25, !dbg !1291
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !1292
  br label %33, !dbg !1293

30:                                               ; preds = %2
  %31 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %4, i32 %8, !dbg !1294
  %32 = load i64, ptr addrspace(271) %31, align 16, !dbg !1296
  store i64 %32, ptr %12, align 16, !dbg !1297
  br label %33

33:                                               ; preds = %30, %13
  ret void, !dbg !1298
}

; Function Attrs: noimplicitfloat
declare !dbg !1299 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1302 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_SetKey(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1305 {
    #dbg_value(ptr %0, !1310, !DIExpression(), !1319)
    #dbg_value(ptr %1, !1311, !DIExpression(), !1319)
    #dbg_value(i32 %2, !1312, !DIExpression(), !1319)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1320
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !1321
    #dbg_value(ptr addrspace(271) %5, !1316, !DIExpression(), !1319)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1322
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1323
    #dbg_value(ptr addrspace(271) %7, !1317, !DIExpression(), !1319)
  %8 = getelementptr inbounds %union.EftVec, ptr addrspace(271) %5, i32 %2, !dbg !1324
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1325
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %9) #9, !dbg !1326
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1327
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !1328
  %12 = getelementptr inbounds %union.EftVec, ptr addrspace(271) %11, i32 %2, !dbg !1329
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1330
  tail call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef %13) #9, !dbg !1331
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1332
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !1333
  %16 = getelementptr inbounds %union.EftVec, ptr addrspace(271) %15, i32 %2, !dbg !1334
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1335
  tail call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %17) #9, !dbg !1336
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1337
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1338
  %20 = getelementptr inbounds %union.EftVec, ptr addrspace(271) %19, i32 %2, !dbg !1339
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1340
  tail call void @Vec4_Copy(ptr noundef nonnull %18, ptr noundef %21) #9, !dbg !1341
    #dbg_value(i32 0, !1318, !DIExpression(), !1319)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192
  %23 = getelementptr inbounds [2 x float], ptr addrspace(271) %22, i32 %2
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216
  %25 = getelementptr inbounds [2 x float], ptr addrspace(271) %24, i32 %2
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240
  %27 = getelementptr inbounds [2 x float], ptr addrspace(271) %26, i32 %2
    #dbg_value(i64 0, !1318, !DIExpression(), !1319)
  %28 = load float, ptr addrspace(271) %23, align 4, !dbg !1342
    #dbg_value(float %28, !1313, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
  %29 = load float, ptr addrspace(271) %25, align 4, !dbg !1345
    #dbg_value(float %29, !1314, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
  %30 = load float, ptr addrspace(271) %27, align 4, !dbg !1346
    #dbg_value(float %30, !1315, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
    #dbg_value(i64 1, !1318, !DIExpression(), !1319)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !1347
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1348
    #dbg_value(float %32, !1313, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !1349
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !1350
    #dbg_value(float %34, !1314, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1351
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !1352
    #dbg_value(float %36, !1315, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
    #dbg_value(i64 2, !1318, !DIExpression(), !1319)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1353
  store float %28, ptr %37, align 16, !dbg !1354
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1355
  store float %29, ptr %38, align 4, !dbg !1356
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1357
  store float %30, ptr %39, align 8, !dbg !1358
  %40 = fsub float %32, %28, !dbg !1359
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !1360
  store float %40, ptr %41, align 4, !dbg !1361
  %42 = fsub float %34, %29, !dbg !1362
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1363
  store float %42, ptr %43, align 16, !dbg !1364
  %44 = fsub float %36, %30, !dbg !1365
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !1366
  store float %44, ptr %45, align 4, !dbg !1367
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 264, !dbg !1368
  %47 = getelementptr inbounds float, ptr addrspace(271) %46, i32 %2, !dbg !1369
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !1369
  %49 = fmul float %48, 3.000000e+01, !dbg !1370
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !1371
  store float %49, ptr %50, align 8, !dbg !1372
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !1373
  %52 = getelementptr inbounds float, ptr addrspace(271) %51, i32 %2, !dbg !1374
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !1374
  %54 = fmul float %53, 3.000000e+01, !dbg !1375
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !1376
  store float %54, ptr %55, align 4, !dbg !1377
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1378
  %57 = getelementptr inbounds float, ptr addrspace(271) %56, i32 %2, !dbg !1379
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !1379
  %59 = fmul float %58, 0x400921FB40000000, !dbg !1380
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1381
  store float %59, ptr %60, align 16, !dbg !1382
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !1383
  %62 = getelementptr inbounds float, ptr addrspace(271) %61, i32 %2, !dbg !1384
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !1384
  %64 = fmul float %63, 0x400921FB40000000, !dbg !1385
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !1386
  store float %64, ptr %65, align 4, !dbg !1387
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !1388
  %67 = getelementptr inbounds float, ptr addrspace(271) %66, i32 %2, !dbg !1389
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1389
  %69 = fmul float %68, 0x400921FB40000000, !dbg !1390
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !1391
  store float %69, ptr %70, align 8, !dbg !1392
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 68, !dbg !1393
  %72 = getelementptr inbounds float, ptr addrspace(271) %71, i32 %2, !dbg !1394
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !1394
  %74 = fmul float %73, 0x400921FB40000000, !dbg !1395
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !1396
  store float %74, ptr %75, align 4, !dbg !1397
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !1398
  %77 = getelementptr inbounds float, ptr addrspace(271) %76, i32 %2, !dbg !1399
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !1399
  %79 = fmul float %78, 0x400921FB40000000, !dbg !1400
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1401
  store float %79, ptr %80, align 16, !dbg !1402
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 92, !dbg !1403
  %82 = getelementptr inbounds float, ptr addrspace(271) %81, i32 %2, !dbg !1404
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !1404
  %84 = fmul float %83, 0x400921FB40000000, !dbg !1405
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1406
  store float %84, ptr %85, align 4, !dbg !1407
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 104, !dbg !1408
  %87 = getelementptr inbounds float, ptr addrspace(271) %86, i32 %2, !dbg !1409
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !1410
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1411
  store float %88, ptr %89, align 8, !dbg !1412
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 116, !dbg !1413
  %91 = getelementptr inbounds float, ptr addrspace(271) %90, i32 %2, !dbg !1414
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !1415
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !1416
  store float %92, ptr %93, align 4, !dbg !1417
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 128, !dbg !1418
  %95 = getelementptr inbounds float, ptr addrspace(271) %94, i32 %2, !dbg !1419
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !1420
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1421
  store float %96, ptr %97, align 16, !dbg !1422
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 140, !dbg !1423
  %99 = getelementptr inbounds float, ptr addrspace(271) %98, i32 %2, !dbg !1424
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !1424
  %101 = fmul float %100, 3.000000e+01, !dbg !1425
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1426
  store float %101, ptr %102, align 4, !dbg !1427
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !1428
  %104 = getelementptr inbounds float, ptr addrspace(271) %103, i32 %2, !dbg !1429
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !1429
  %106 = fmul float %105, 3.000000e+01, !dbg !1430
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !1431
  store float %106, ptr %107, align 8, !dbg !1432
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !1433
  %109 = getelementptr inbounds float, ptr addrspace(271) %108, i32 %2, !dbg !1434
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1435
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !1436
  store float %110, ptr %111, align 4, !dbg !1437
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176, !dbg !1438
  %113 = getelementptr inbounds float, ptr addrspace(271) %112, i32 %2, !dbg !1439
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !1440
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1441
  store float %114, ptr %115, align 16, !dbg !1442
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 188, !dbg !1443
  %117 = getelementptr inbounds float, ptr addrspace(271) %116, i32 %2, !dbg !1444
  %118 = load float, ptr addrspace(271) %117, align 4, !dbg !1445
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !1446
  store float %118, ptr %119, align 4, !dbg !1447
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !1448
  %121 = getelementptr inbounds float, ptr addrspace(271) %120, i32 %2, !dbg !1449
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !1450
    #dbg_value(float %122, !1313, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 212, !dbg !1451
  %124 = getelementptr inbounds float, ptr addrspace(271) %123, i32 %2, !dbg !1452
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !1453
    #dbg_value(float %125, !1313, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1319)
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1454
  store float %122, ptr %126, align 8, !dbg !1455
  %127 = fsub float %125, %122, !dbg !1456
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !1457
  store float %127, ptr %128, align 4, !dbg !1458
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 224, !dbg !1459
  %130 = getelementptr inbounds float, ptr addrspace(271) %129, i32 %2, !dbg !1460
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !1460
  %132 = fmul float %131, 3.000000e+01, !dbg !1461
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1462
  store float %132, ptr %133, align 16, !dbg !1463
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 236, !dbg !1464
  %135 = getelementptr inbounds float, ptr addrspace(271) %134, i32 %2, !dbg !1465
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !1466
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1467
  store float %136, ptr %137, align 4, !dbg !1468
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 248, !dbg !1469
  %139 = getelementptr inbounds float, ptr addrspace(271) %138, i32 %2, !dbg !1470
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1471
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1472
  store float %140, ptr %141, align 8, !dbg !1473
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 260, !dbg !1474
  %143 = getelementptr inbounds float, ptr addrspace(271) %142, i32 %2, !dbg !1475
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !1476
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !1477
  store float %144, ptr %145, align 4, !dbg !1478
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 272, !dbg !1479
  %147 = getelementptr inbounds float, ptr addrspace(271) %146, i32 %2, !dbg !1480
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !1481
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1482
  store float %148, ptr %149, align 16, !dbg !1483
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 284, !dbg !1484
  %151 = getelementptr inbounds float, ptr addrspace(271) %150, i32 %2, !dbg !1485
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !1486
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1487
  store float %152, ptr %153, align 4, !dbg !1488
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 296, !dbg !1489
  %155 = getelementptr inbounds float, ptr addrspace(271) %154, i32 %2, !dbg !1490
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !1491
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1492
  store float %156, ptr %157, align 8, !dbg !1493
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 308, !dbg !1494
  %159 = getelementptr inbounds float, ptr addrspace(271) %158, i32 %2, !dbg !1495
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !1496
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1497
  store float %160, ptr %161, align 4, !dbg !1498
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 320, !dbg !1499
  %163 = getelementptr inbounds float, ptr addrspace(271) %162, i32 %2, !dbg !1500
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !1501
  %165 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1502
  store float %164, ptr %165, align 16, !dbg !1503
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 332, !dbg !1504
  %167 = getelementptr inbounds float, ptr addrspace(271) %166, i32 %2, !dbg !1505
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !1506
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1507
  store float %168, ptr %169, align 4, !dbg !1508
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 344, !dbg !1509
  %171 = getelementptr inbounds float, ptr addrspace(271) %170, i32 %2, !dbg !1510
  %172 = load float, ptr addrspace(271) %171, align 4, !dbg !1511
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1512
  store float %172, ptr %173, align 8, !dbg !1513
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 356, !dbg !1514
  %175 = getelementptr inbounds float, ptr addrspace(271) %174, i32 %2, !dbg !1515
  %176 = load float, ptr addrspace(271) %175, align 4, !dbg !1516
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1517
  store float %176, ptr %177, align 4, !dbg !1518
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 368, !dbg !1519
  %179 = getelementptr inbounds float, ptr addrspace(271) %178, i32 %2, !dbg !1520
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !1520
  %181 = fmul float %180, 0x400921FB40000000, !dbg !1521
  %182 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1522
  store float %181, ptr %182, align 16, !dbg !1523
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 380, !dbg !1524
  %184 = getelementptr inbounds float, ptr addrspace(271) %183, i32 %2, !dbg !1525
  %185 = load float, ptr addrspace(271) %184, align 4, !dbg !1525
  %186 = fmul float %185, 0x400921FB40000000, !dbg !1526
  %187 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1527
  store float %186, ptr %187, align 4, !dbg !1528
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 392, !dbg !1529
  %189 = getelementptr inbounds float, ptr addrspace(271) %188, i32 %2, !dbg !1530
  %190 = load float, ptr addrspace(271) %189, align 4, !dbg !1530
  %191 = fmul float %190, 0x400921FB40000000, !dbg !1531
  %192 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1532
  store float %191, ptr %192, align 8, !dbg !1533
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 404, !dbg !1534
  %194 = getelementptr inbounds float, ptr addrspace(271) %193, i32 %2, !dbg !1535
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !1535
  %196 = fmul float %195, 0x400921FB40000000, !dbg !1536
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1537
  store float %196, ptr %197, align 4, !dbg !1538
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 416, !dbg !1539
  %199 = getelementptr inbounds float, ptr addrspace(271) %198, i32 %2, !dbg !1540
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !1540
  %201 = fmul float %200, 0x400921FB40000000, !dbg !1541
  %202 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1542
  store float %201, ptr %202, align 16, !dbg !1543
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 428, !dbg !1544
  %204 = getelementptr inbounds float, ptr addrspace(271) %203, i32 %2, !dbg !1545
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !1545
  %206 = fmul float %205, 0x400921FB40000000, !dbg !1546
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !1547
  store float %206, ptr %207, align 4, !dbg !1548
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 440, !dbg !1549
  %209 = getelementptr inbounds float, ptr addrspace(271) %208, i32 %2, !dbg !1550
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !1550
  %211 = fmul float %210, 0x400921FB40000000, !dbg !1551
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !1552
  store float %211, ptr %212, align 8, !dbg !1553
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 452, !dbg !1554
  %214 = getelementptr inbounds float, ptr addrspace(271) %213, i32 %2, !dbg !1555
  %215 = load float, ptr addrspace(271) %214, align 4, !dbg !1555
  %216 = fmul float %215, 0x400921FB40000000, !dbg !1556
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !1557
  store float %216, ptr %217, align 4, !dbg !1558
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 464, !dbg !1559
  %219 = getelementptr inbounds float, ptr addrspace(271) %218, i32 %2, !dbg !1560
  %220 = load float, ptr addrspace(271) %219, align 4, !dbg !1560
  %221 = fmul float %220, 3.000000e+01, !dbg !1561
  %222 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1562
  store float %221, ptr %222, align 16, !dbg !1563
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 476, !dbg !1564
  %224 = getelementptr inbounds float, ptr addrspace(271) %223, i32 %2, !dbg !1565
  %225 = load float, ptr addrspace(271) %224, align 4, !dbg !1565
  %226 = fmul float %225, 3.000000e+01, !dbg !1566
  %227 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !1567
  store float %226, ptr %227, align 4, !dbg !1568
  ret void, !dbg !1569
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_BlendKeys(ptr noundef %0) local_unnamed_addr #0 !dbg !1570 {
  %2 = alloca %union.EftVec, align 16, !DIAssignID !1588
    #dbg_assign(i1 poison, !1575, !DIExpression(), !1588, ptr %2, !DIExpression(), !1589)
    #dbg_value(ptr %0, !1574, !DIExpression(), !1589)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1590
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1591
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1592
    #dbg_value(ptr addrspace(271) %4, !1579, !DIExpression(), !1589)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1593
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1594
    #dbg_value(ptr addrspace(271) %6, !1581, !DIExpression(), !1589)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1595
  %8 = load ptr addrspace(271), ptr %7, align 8, !dbg !1596
    #dbg_value(ptr addrspace(271) %8, !1582, !DIExpression(), !1589)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3752, !dbg !1597
  %10 = load float, ptr %9, align 8, !dbg !1598
    #dbg_value(float %10, !1583, !DIExpression(), !1589)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3760, !dbg !1599
  %12 = load float, ptr %11, align 16, !dbg !1600
    #dbg_value(float %12, !1584, !DIExpression(), !1589)
  %13 = fcmp olt float %10, %12, !dbg !1601
  br i1 %13, label %14, label %16, !dbg !1603

14:                                               ; preds = %1
  %15 = fdiv float %10, %12, !dbg !1604
    #dbg_value(float %15, !1583, !DIExpression(), !1589)
    #dbg_value(i32 0, !1585, !DIExpression(), !1589)
    #dbg_value(i32 1, !1586, !DIExpression(), !1589)
  br label %22, !dbg !1606

16:                                               ; preds = %1
  %17 = fsub float %10, %12, !dbg !1607
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3756, !dbg !1609
  %19 = load float, ptr %18, align 4, !dbg !1609
  %20 = fsub float %19, %12, !dbg !1610
  %21 = fdiv float %17, %20, !dbg !1611
    #dbg_value(float %21, !1583, !DIExpression(), !1589)
    #dbg_value(i32 1, !1585, !DIExpression(), !1589)
    #dbg_value(i32 2, !1586, !DIExpression(), !1589)
  br label %22

22:                                               ; preds = %16, %14
  %23 = phi float [ %15, %14 ], [ %21, %16 ], !dbg !1612
  %24 = phi i32 [ 0, %14 ], [ 1, %16 ], !dbg !1612
  %25 = phi i32 [ 1, %14 ], [ 2, %16 ], !dbg !1612
    #dbg_value(i64 poison, !1586, !DIExpression(), !1589)
    #dbg_value(i64 poison, !1585, !DIExpression(), !1589)
    #dbg_value(float %23, !1583, !DIExpression(), !1589)
  %26 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %8, i32 %25, !dbg !1613
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1614
  %28 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %8, i32 %24, !dbg !1615
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1616
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %27, ptr noundef %29) #9, !dbg !1617
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %23) #9, !dbg !1618
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef %29, ptr noundef nonnull %2) #9, !dbg !1619
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !1620
  %31 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %30, i32 %25, !dbg !1621
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1622
  %33 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %30, i32 %24, !dbg !1623
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1624
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %32, ptr noundef %34) #9, !dbg !1625
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %23) #9, !dbg !1626
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1627
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1628
  call void @Vec4_Add(ptr noundef %36, ptr noundef %34, ptr noundef nonnull %2) #9, !dbg !1629
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !1630
  %38 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %37, i32 %25, !dbg !1631
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1632
  %40 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %37, i32 %24, !dbg !1633
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1634
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %39, ptr noundef %41) #9, !dbg !1635
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %23) #9, !dbg !1636
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !1637
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1638
  call void @Vec4_Add(ptr noundef %43, ptr noundef %41, ptr noundef nonnull %2) #9, !dbg !1639
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144, !dbg !1640
  %45 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %44, i32 %25, !dbg !1641
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1642
  %47 = getelementptr inbounds nuw %union.EftVec, ptr addrspace(271) %44, i32 %24, !dbg !1643
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1644
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %46, ptr noundef %48) #9, !dbg !1645
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %23) #9, !dbg !1646
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !1647
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1648
  call void @Vec4_Add(ptr noundef %50, ptr noundef %48, ptr noundef nonnull %2) #9, !dbg !1649
    #dbg_value(i32 0, !1587, !DIExpression(), !1589)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 192
  %52 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %51, i32 %25
  %53 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %51, i32 %24
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 216
  %55 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %54, i32 %25
  %56 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %54, i32 %24
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 240
  %58 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %57, i32 %25
  %59 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %57, i32 %24
    #dbg_value(i64 0, !1587, !DIExpression(), !1589)
  %60 = load float, ptr addrspace(271) %52, align 4, !dbg !1650
  %61 = load float, ptr addrspace(271) %53, align 4, !dbg !1653
  %62 = fsub float %60, %61, !dbg !1654
    #dbg_assign(float %62, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1655, ptr %2, !DIExpression(), !1589)
  %63 = load float, ptr addrspace(271) %55, align 4, !dbg !1656
  %64 = load float, ptr addrspace(271) %56, align 4, !dbg !1657
  %65 = fsub float %63, %64, !dbg !1658
    #dbg_assign(float %65, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1659, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %66 = load float, ptr addrspace(271) %58, align 4, !dbg !1660
  %67 = load float, ptr addrspace(271) %59, align 4, !dbg !1661
  %68 = fsub float %66, %67, !dbg !1662
    #dbg_assign(float %68, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1663, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %69 = fmul float %23, %62, !dbg !1664
  %70 = fadd float %69, %61, !dbg !1665
    #dbg_value(float %70, !1576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1589)
  %71 = fmul float %23, %65, !dbg !1666
  %72 = fadd float %71, %64, !dbg !1667
    #dbg_value(float %72, !1577, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1589)
  %73 = fmul float %23, %68, !dbg !1668
  %74 = fadd float %73, %67, !dbg !1669
    #dbg_value(float %74, !1578, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1589)
    #dbg_value(i64 1, !1587, !DIExpression(), !1589)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !1650
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !1650
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !1653
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !1653
  %79 = fsub float %76, %78, !dbg !1670
    #dbg_assign(float %79, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1655, ptr %2, !DIExpression(), !1589)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !1656
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !1656
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !1657
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !1657
  %84 = fsub float %81, %83, !dbg !1671
    #dbg_assign(float %84, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1659, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !1660
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !1660
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1661
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !1661
  %89 = fsub float %86, %88, !dbg !1672
    #dbg_assign(float %89, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1663, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %90 = fmul float %23, %79, !dbg !1664
  %91 = fadd float %90, %78, !dbg !1673
    #dbg_value(float %91, !1576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1589)
  %92 = fmul float %23, %84, !dbg !1666
  %93 = fadd float %92, %83, !dbg !1674
    #dbg_value(float %93, !1577, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1589)
  %94 = fmul float %23, %89, !dbg !1668
  %95 = fadd float %94, %88, !dbg !1675
    #dbg_value(float %95, !1578, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1589)
    #dbg_value(i64 2, !1587, !DIExpression(), !1589)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1676
  store float %70, ptr addrspace(271) %96, align 16, !dbg !1677
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !1678
  store float %72, ptr addrspace(271) %97, align 4, !dbg !1679
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1680
  store float %74, ptr addrspace(271) %98, align 8, !dbg !1681
  %99 = fsub float %91, %70, !dbg !1682
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !1683
  store float %99, ptr addrspace(271) %100, align 4, !dbg !1684
  %101 = fsub float %93, %72, !dbg !1685
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1686
  store float %101, ptr addrspace(271) %102, align 16, !dbg !1687
  %103 = fsub float %95, %74, !dbg !1688
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1689
  store float %103, ptr addrspace(271) %104, align 4, !dbg !1690
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 264, !dbg !1691
  %106 = getelementptr inbounds nuw float, ptr addrspace(271) %105, i32 %25, !dbg !1692
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !1692
  %108 = getelementptr inbounds nuw float, ptr addrspace(271) %105, i32 %24, !dbg !1693
  %109 = load float, ptr addrspace(271) %108, align 4, !dbg !1693
  %110 = fsub float %107, %109, !dbg !1694
    #dbg_assign(float %110, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1695, ptr %2, !DIExpression(), !1589)
  %111 = fmul float %23, %110, !dbg !1696
  %112 = fadd float %109, %111, !dbg !1697
  %113 = fmul float %112, 3.000000e+01, !dbg !1698
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1699
  store float %113, ptr addrspace(271) %114, align 8, !dbg !1700
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1701
  %116 = getelementptr inbounds nuw float, ptr addrspace(271) %115, i32 %25, !dbg !1702
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !1702
  %118 = getelementptr inbounds nuw float, ptr addrspace(271) %115, i32 %24, !dbg !1703
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !1703
  %120 = fsub float %117, %119, !dbg !1704
    #dbg_assign(float %120, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1705, ptr %2, !DIExpression(), !1589)
  %121 = fmul float %23, %120, !dbg !1706
  %122 = fadd float %119, %121, !dbg !1707
  %123 = fmul float %122, 3.000000e+01, !dbg !1708
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !1709
  store float %123, ptr addrspace(271) %124, align 4, !dbg !1710
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !1711
  %126 = getelementptr inbounds nuw float, ptr addrspace(271) %125, i32 %25, !dbg !1712
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !1712
  %128 = getelementptr inbounds nuw float, ptr addrspace(271) %125, i32 %24, !dbg !1713
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !1713
  %130 = fsub float %127, %129, !dbg !1714
    #dbg_assign(float %130, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1715, ptr %2, !DIExpression(), !1589)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !1716
  %132 = getelementptr inbounds nuw float, ptr addrspace(271) %131, i32 %24, !dbg !1717
    #dbg_assign(float poison, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1718, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %133 = fmul float %23, %130, !dbg !1719
  %134 = fadd float %133, %129, !dbg !1720
  %135 = fmul float %134, 0x400921FB40000000, !dbg !1721
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1722
  store float %135, ptr addrspace(271) %136, align 16, !dbg !1723
  %137 = load float, ptr addrspace(271) %132, align 4, !dbg !1724
  %138 = fadd float %133, %137, !dbg !1725
  %139 = fmul float %138, 0x400921FB40000000, !dbg !1726
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !1727
  store float %139, ptr addrspace(271) %140, align 4, !dbg !1728
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !1729
  %142 = getelementptr inbounds nuw float, ptr addrspace(271) %141, i32 %25, !dbg !1730
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !1730
  %144 = getelementptr inbounds nuw float, ptr addrspace(271) %141, i32 %24, !dbg !1731
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !1731
  %146 = fsub float %143, %145, !dbg !1732
    #dbg_assign(float %146, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1733, ptr %2, !DIExpression(), !1589)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !1734
  %148 = getelementptr inbounds nuw float, ptr addrspace(271) %147, i32 %24, !dbg !1735
    #dbg_assign(float poison, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1736, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %149 = fmul float %23, %146, !dbg !1737
  %150 = fadd float %149, %145, !dbg !1738
  %151 = fmul float %150, 0x400921FB40000000, !dbg !1739
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !1740
  store float %151, ptr addrspace(271) %152, align 8, !dbg !1741
  %153 = load float, ptr addrspace(271) %148, align 4, !dbg !1742
  %154 = fadd float %149, %153, !dbg !1743
  %155 = fmul float %154, 0x400921FB40000000, !dbg !1744
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !1745
  store float %155, ptr addrspace(271) %156, align 4, !dbg !1746
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !1747
  %158 = getelementptr inbounds nuw float, ptr addrspace(271) %157, i32 %25, !dbg !1748
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !1748
  %160 = getelementptr inbounds nuw float, ptr addrspace(271) %157, i32 %24, !dbg !1749
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !1749
  %162 = fsub float %159, %161, !dbg !1750
    #dbg_assign(float %162, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1751, ptr %2, !DIExpression(), !1589)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 92, !dbg !1752
  %164 = getelementptr inbounds nuw float, ptr addrspace(271) %163, i32 %24, !dbg !1753
    #dbg_assign(float poison, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1754, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %165 = fmul float %23, %162, !dbg !1755
  %166 = fadd float %165, %161, !dbg !1756
  %167 = fmul float %166, 0x400921FB40000000, !dbg !1757
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1758
  store float %167, ptr addrspace(271) %168, align 16, !dbg !1759
  %169 = load float, ptr addrspace(271) %164, align 4, !dbg !1760
  %170 = fadd float %165, %169, !dbg !1761
  %171 = fmul float %170, 0x400921FB40000000, !dbg !1762
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !1763
  store float %171, ptr addrspace(271) %172, align 4, !dbg !1764
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !1765
  %174 = getelementptr inbounds nuw float, ptr addrspace(271) %173, i32 %25, !dbg !1766
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !1766
  %176 = getelementptr inbounds nuw float, ptr addrspace(271) %173, i32 %24, !dbg !1767
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !1767
  %178 = fsub float %175, %177, !dbg !1768
    #dbg_assign(float %178, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1769, ptr %2, !DIExpression(), !1589)
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !1770
  %180 = getelementptr inbounds nuw float, ptr addrspace(271) %179, i32 %25, !dbg !1771
  %181 = load float, ptr addrspace(271) %180, align 4, !dbg !1771
  %182 = getelementptr inbounds nuw float, ptr addrspace(271) %179, i32 %24, !dbg !1772
  %183 = load float, ptr addrspace(271) %182, align 4, !dbg !1772
  %184 = fsub float %181, %183, !dbg !1773
    #dbg_assign(float %184, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1774, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !1775
  %186 = getelementptr inbounds nuw float, ptr addrspace(271) %185, i32 %25, !dbg !1776
  %187 = load float, ptr addrspace(271) %186, align 4, !dbg !1776
  %188 = getelementptr inbounds nuw float, ptr addrspace(271) %185, i32 %24, !dbg !1777
  %189 = load float, ptr addrspace(271) %188, align 4, !dbg !1777
  %190 = fsub float %187, %189, !dbg !1778
    #dbg_assign(float %190, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1779, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %191 = fmul float %23, %178, !dbg !1780
  %192 = fadd float %191, %177, !dbg !1781
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !1782
  store float %192, ptr addrspace(271) %193, align 8, !dbg !1783
  %194 = load float, ptr addrspace(271) %182, align 4, !dbg !1784
  %195 = fmul float %23, %184, !dbg !1785
  %196 = fadd float %195, %194, !dbg !1786
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 124, !dbg !1787
  store float %196, ptr addrspace(271) %197, align 4, !dbg !1788
  %198 = load float, ptr addrspace(271) %188, align 4, !dbg !1789
  %199 = fmul float %23, %190, !dbg !1790
  %200 = fadd float %199, %198, !dbg !1791
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !1792
  store float %200, ptr addrspace(271) %201, align 16, !dbg !1793
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 140, !dbg !1794
  %203 = getelementptr inbounds nuw float, ptr addrspace(271) %202, i32 %25, !dbg !1795
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !1795
  %205 = getelementptr inbounds nuw float, ptr addrspace(271) %202, i32 %24, !dbg !1796
  %206 = load float, ptr addrspace(271) %205, align 4, !dbg !1796
  %207 = fsub float %204, %206, !dbg !1797
    #dbg_assign(float %207, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1798, ptr %2, !DIExpression(), !1589)
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !1799
  %209 = getelementptr inbounds nuw float, ptr addrspace(271) %208, i32 %25, !dbg !1800
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !1800
  %211 = getelementptr inbounds nuw float, ptr addrspace(271) %208, i32 %24, !dbg !1801
  %212 = load float, ptr addrspace(271) %211, align 4, !dbg !1801
  %213 = fsub float %210, %212, !dbg !1802
    #dbg_assign(float %213, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1803, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 164, !dbg !1804
  %215 = getelementptr inbounds nuw float, ptr addrspace(271) %214, i32 %25, !dbg !1805
  %216 = load float, ptr addrspace(271) %215, align 4, !dbg !1805
  %217 = getelementptr inbounds nuw float, ptr addrspace(271) %214, i32 %24, !dbg !1806
  %218 = load float, ptr addrspace(271) %217, align 4, !dbg !1806
  %219 = fsub float %216, %218, !dbg !1807
    #dbg_assign(float %219, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1808, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %220 = fmul float %23, %207, !dbg !1809
  %221 = fadd float %220, %206, !dbg !1810
  %222 = fmul float %221, 3.000000e+01, !dbg !1811
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !1812
  store float %222, ptr addrspace(271) %223, align 4, !dbg !1813
  %224 = load float, ptr addrspace(271) %211, align 4, !dbg !1814
  %225 = fmul float %23, %213, !dbg !1815
  %226 = fadd float %225, %224, !dbg !1816
  %227 = fmul float %226, 3.000000e+01, !dbg !1817
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !1818
  store float %227, ptr addrspace(271) %228, align 8, !dbg !1819
  %229 = load float, ptr addrspace(271) %217, align 4, !dbg !1820
  %230 = fmul float %23, %219, !dbg !1821
  %231 = fadd float %230, %229, !dbg !1822
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 140, !dbg !1823
  store float %231, ptr addrspace(271) %232, align 4, !dbg !1824
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 176, !dbg !1825
  %234 = getelementptr inbounds nuw float, ptr addrspace(271) %233, i32 %25, !dbg !1826
  %235 = load float, ptr addrspace(271) %234, align 4, !dbg !1826
  %236 = getelementptr inbounds nuw float, ptr addrspace(271) %233, i32 %24, !dbg !1827
  %237 = load float, ptr addrspace(271) %236, align 4, !dbg !1827
  %238 = fsub float %235, %237, !dbg !1828
    #dbg_assign(float %238, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1829, ptr %2, !DIExpression(), !1589)
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 188, !dbg !1830
  %240 = getelementptr inbounds nuw float, ptr addrspace(271) %239, i32 %25, !dbg !1831
  %241 = load float, ptr addrspace(271) %240, align 4, !dbg !1831
  %242 = getelementptr inbounds nuw float, ptr addrspace(271) %239, i32 %24, !dbg !1832
  %243 = load float, ptr addrspace(271) %242, align 4, !dbg !1832
  %244 = fsub float %241, %243, !dbg !1833
    #dbg_assign(float %244, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1834, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %245 = fmul float %23, %238, !dbg !1835
  %246 = fadd float %245, %237, !dbg !1836
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !1837
  store float %246, ptr addrspace(271) %247, align 16, !dbg !1838
  %248 = load float, ptr addrspace(271) %242, align 4, !dbg !1839
  %249 = fmul float %23, %244, !dbg !1840
  %250 = fadd float %249, %248, !dbg !1841
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !1842
  store float %250, ptr addrspace(271) %251, align 4, !dbg !1843
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !1844
  %253 = getelementptr inbounds nuw float, ptr addrspace(271) %252, i32 %25, !dbg !1845
  %254 = load float, ptr addrspace(271) %253, align 4, !dbg !1845
  %255 = getelementptr inbounds nuw float, ptr addrspace(271) %252, i32 %24, !dbg !1846
  %256 = load float, ptr addrspace(271) %255, align 4, !dbg !1846
  %257 = fsub float %254, %256, !dbg !1847
    #dbg_assign(float %257, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1848, ptr %2, !DIExpression(), !1589)
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 212, !dbg !1849
  %259 = getelementptr inbounds nuw float, ptr addrspace(271) %258, i32 %25, !dbg !1850
  %260 = load float, ptr addrspace(271) %259, align 4, !dbg !1850
  %261 = getelementptr inbounds nuw float, ptr addrspace(271) %258, i32 %24, !dbg !1851
  %262 = load float, ptr addrspace(271) %261, align 4, !dbg !1851
  %263 = fsub float %260, %262, !dbg !1852
    #dbg_assign(float %263, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1853, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224, !dbg !1854
  %265 = getelementptr inbounds nuw float, ptr addrspace(271) %264, i32 %25, !dbg !1855
  %266 = load float, ptr addrspace(271) %265, align 4, !dbg !1855
  %267 = getelementptr inbounds nuw float, ptr addrspace(271) %264, i32 %24, !dbg !1856
  %268 = load float, ptr addrspace(271) %267, align 4, !dbg !1856
  %269 = fsub float %266, %268, !dbg !1857
    #dbg_assign(float %269, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1858, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %270 = fmul float %23, %257, !dbg !1859
  %271 = fadd float %270, %256, !dbg !1860
    #dbg_value(float %271, !1576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1589)
  %272 = fmul float %23, %263, !dbg !1861
  %273 = fadd float %272, %262, !dbg !1862
    #dbg_value(float %273, !1576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1589)
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !1863
  store float %271, ptr addrspace(271) %274, align 8, !dbg !1864
  %275 = fsub float %273, %271, !dbg !1865
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !1866
  store float %275, ptr addrspace(271) %276, align 4, !dbg !1867
  %277 = load float, ptr addrspace(271) %267, align 4, !dbg !1868
  %278 = fmul float %23, %269, !dbg !1869
  %279 = fadd float %278, %277, !dbg !1870
  %280 = fmul float %279, 3.000000e+01, !dbg !1871
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !1872
  store float %280, ptr addrspace(271) %281, align 16, !dbg !1873
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 236, !dbg !1874
  %283 = getelementptr inbounds nuw float, ptr addrspace(271) %282, i32 %25, !dbg !1875
  %284 = load float, ptr addrspace(271) %283, align 4, !dbg !1875
  %285 = getelementptr inbounds nuw float, ptr addrspace(271) %282, i32 %24, !dbg !1876
  %286 = load float, ptr addrspace(271) %285, align 4, !dbg !1876
  %287 = fsub float %284, %286, !dbg !1877
    #dbg_assign(float %287, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1878, ptr %2, !DIExpression(), !1589)
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 248, !dbg !1879
  %289 = getelementptr inbounds nuw float, ptr addrspace(271) %288, i32 %25, !dbg !1880
  %290 = load float, ptr addrspace(271) %289, align 4, !dbg !1880
  %291 = getelementptr inbounds nuw float, ptr addrspace(271) %288, i32 %24, !dbg !1881
  %292 = load float, ptr addrspace(271) %291, align 4, !dbg !1881
  %293 = fsub float %290, %292, !dbg !1882
    #dbg_assign(float %293, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1883, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %294 = load float, ptr addrspace(271) %186, align 4, !dbg !1884
  %295 = load float, ptr addrspace(271) %188, align 4, !dbg !1885
  %296 = fsub float %294, %295, !dbg !1886
    #dbg_assign(float %296, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1887, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %297 = fmul float %23, %287, !dbg !1888
  %298 = fadd float %297, %286, !dbg !1889
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !1890
  store float %298, ptr addrspace(271) %299, align 4, !dbg !1891
  %300 = load float, ptr addrspace(271) %291, align 4, !dbg !1892
  %301 = fmul float %23, %293, !dbg !1893
  %302 = fadd float %301, %300, !dbg !1894
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !1895
  store float %302, ptr addrspace(271) %303, align 8, !dbg !1896
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 260, !dbg !1897
  %305 = getelementptr inbounds nuw float, ptr addrspace(271) %304, i32 %24, !dbg !1898
  %306 = load float, ptr addrspace(271) %305, align 4, !dbg !1898
  %307 = fmul float %23, %296, !dbg !1899
  %308 = fadd float %307, %306, !dbg !1900
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 172, !dbg !1901
  store float %308, ptr addrspace(271) %309, align 4, !dbg !1902
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 272, !dbg !1903
  %311 = getelementptr inbounds nuw float, ptr addrspace(271) %310, i32 %25, !dbg !1904
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !1904
  %313 = getelementptr inbounds nuw float, ptr addrspace(271) %310, i32 %24, !dbg !1905
  %314 = load float, ptr addrspace(271) %313, align 4, !dbg !1905
  %315 = fsub float %312, %314, !dbg !1906
    #dbg_assign(float %315, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1907, ptr %2, !DIExpression(), !1589)
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 284, !dbg !1908
  %317 = getelementptr inbounds nuw float, ptr addrspace(271) %316, i32 %25, !dbg !1909
  %318 = load float, ptr addrspace(271) %317, align 4, !dbg !1909
  %319 = getelementptr inbounds nuw float, ptr addrspace(271) %316, i32 %24, !dbg !1910
  %320 = load float, ptr addrspace(271) %319, align 4, !dbg !1910
  %321 = fsub float %318, %320, !dbg !1911
    #dbg_assign(float %321, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1912, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 296, !dbg !1913
  %323 = getelementptr inbounds nuw float, ptr addrspace(271) %322, i32 %25, !dbg !1914
  %324 = load float, ptr addrspace(271) %323, align 4, !dbg !1914
  %325 = getelementptr inbounds nuw float, ptr addrspace(271) %322, i32 %24, !dbg !1915
  %326 = load float, ptr addrspace(271) %325, align 4, !dbg !1915
  %327 = fsub float %324, %326, !dbg !1916
    #dbg_assign(float %327, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1917, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 308, !dbg !1918
  %329 = getelementptr inbounds nuw float, ptr addrspace(271) %328, i32 %25, !dbg !1919
  %330 = load float, ptr addrspace(271) %329, align 4, !dbg !1919
  %331 = getelementptr inbounds nuw float, ptr addrspace(271) %328, i32 %24, !dbg !1920
  %332 = load float, ptr addrspace(271) %331, align 4, !dbg !1920
  %333 = fsub float %330, %332, !dbg !1921
    #dbg_assign(float %333, !1575, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1922, ptr %2, !DIExpression(DW_OP_plus_uconst, 12), !1589)
  %334 = fmul float %23, %315, !dbg !1923
  %335 = fadd float %334, %314, !dbg !1924
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !1925
  store float %335, ptr addrspace(271) %336, align 16, !dbg !1926
  %337 = load float, ptr addrspace(271) %319, align 4, !dbg !1927
  %338 = fmul float %23, %321, !dbg !1928
  %339 = fadd float %338, %337, !dbg !1929
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !1930
  store float %339, ptr addrspace(271) %340, align 4, !dbg !1931
  %341 = load float, ptr addrspace(271) %325, align 4, !dbg !1932
  %342 = fmul float %23, %327, !dbg !1933
  %343 = fadd float %342, %341, !dbg !1934
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !1935
  store float %343, ptr addrspace(271) %344, align 8, !dbg !1936
  %345 = load float, ptr addrspace(271) %331, align 4, !dbg !1937
  %346 = fmul float %23, %333, !dbg !1938
  %347 = fadd float %346, %345, !dbg !1939
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 188, !dbg !1940
  store float %347, ptr addrspace(271) %348, align 4, !dbg !1941
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 320, !dbg !1942
  %350 = getelementptr inbounds nuw float, ptr addrspace(271) %349, i32 %25, !dbg !1943
  %351 = load float, ptr addrspace(271) %350, align 4, !dbg !1943
  %352 = getelementptr inbounds nuw float, ptr addrspace(271) %349, i32 %24, !dbg !1944
  %353 = load float, ptr addrspace(271) %352, align 4, !dbg !1944
  %354 = fsub float %351, %353, !dbg !1945
    #dbg_assign(float %354, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1946, ptr %2, !DIExpression(), !1589)
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 332, !dbg !1947
  %356 = getelementptr inbounds nuw float, ptr addrspace(271) %355, i32 %25, !dbg !1948
  %357 = load float, ptr addrspace(271) %356, align 4, !dbg !1948
  %358 = getelementptr inbounds nuw float, ptr addrspace(271) %355, i32 %24, !dbg !1949
  %359 = load float, ptr addrspace(271) %358, align 4, !dbg !1949
  %360 = fsub float %357, %359, !dbg !1950
    #dbg_assign(float %360, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1951, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %361 = fmul float %23, %354, !dbg !1952
  %362 = fadd float %361, %353, !dbg !1953
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !1954
  store float %362, ptr addrspace(271) %363, align 16, !dbg !1955
  %364 = load float, ptr addrspace(271) %358, align 4, !dbg !1956
  %365 = fmul float %23, %360, !dbg !1957
  %366 = fadd float %365, %364, !dbg !1958
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 196, !dbg !1959
  store float %366, ptr addrspace(271) %367, align 4, !dbg !1960
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 344, !dbg !1961
  %369 = getelementptr inbounds nuw float, ptr addrspace(271) %368, i32 %25, !dbg !1962
  %370 = load float, ptr addrspace(271) %369, align 4, !dbg !1962
  %371 = getelementptr inbounds nuw float, ptr addrspace(271) %368, i32 %24, !dbg !1963
  %372 = load float, ptr addrspace(271) %371, align 4, !dbg !1963
  %373 = fsub float %370, %372, !dbg !1964
    #dbg_assign(float %373, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1965, ptr %2, !DIExpression(), !1589)
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 356, !dbg !1966
  %375 = getelementptr inbounds nuw float, ptr addrspace(271) %374, i32 %25, !dbg !1967
  %376 = load float, ptr addrspace(271) %375, align 4, !dbg !1967
  %377 = getelementptr inbounds nuw float, ptr addrspace(271) %374, i32 %24, !dbg !1968
  %378 = load float, ptr addrspace(271) %377, align 4, !dbg !1968
  %379 = fsub float %376, %378, !dbg !1969
    #dbg_assign(float %379, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1970, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %380 = fmul float %23, %373, !dbg !1971
  %381 = fadd float %380, %372, !dbg !1972
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !1973
  store float %381, ptr addrspace(271) %382, align 8, !dbg !1974
  %383 = load float, ptr addrspace(271) %377, align 4, !dbg !1975
  %384 = fmul float %23, %379, !dbg !1976
  %385 = fadd float %384, %383, !dbg !1977
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !1978
  store float %385, ptr addrspace(271) %386, align 4, !dbg !1979
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 368, !dbg !1980
  %388 = getelementptr inbounds nuw float, ptr addrspace(271) %387, i32 %25, !dbg !1981
  %389 = load float, ptr addrspace(271) %388, align 4, !dbg !1981
  %390 = getelementptr inbounds nuw float, ptr addrspace(271) %387, i32 %24, !dbg !1982
  %391 = load float, ptr addrspace(271) %390, align 4, !dbg !1982
  %392 = fsub float %389, %391, !dbg !1983
    #dbg_assign(float %392, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1984, ptr %2, !DIExpression(), !1589)
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 380, !dbg !1985
  %394 = getelementptr inbounds nuw float, ptr addrspace(271) %393, i32 %25, !dbg !1986
  %395 = load float, ptr addrspace(271) %394, align 4, !dbg !1986
  %396 = getelementptr inbounds nuw float, ptr addrspace(271) %393, i32 %24, !dbg !1987
  %397 = load float, ptr addrspace(271) %396, align 4, !dbg !1987
  %398 = fsub float %395, %397, !dbg !1988
    #dbg_assign(float %398, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1989, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 392, !dbg !1990
  %400 = getelementptr inbounds nuw float, ptr addrspace(271) %399, i32 %25, !dbg !1991
  %401 = load float, ptr addrspace(271) %400, align 4, !dbg !1991
  %402 = getelementptr inbounds nuw float, ptr addrspace(271) %399, i32 %24, !dbg !1992
  %403 = load float, ptr addrspace(271) %402, align 4, !dbg !1992
  %404 = fsub float %401, %403, !dbg !1993
    #dbg_assign(float %404, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1994, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 404, !dbg !1995
  %406 = getelementptr inbounds nuw float, ptr addrspace(271) %405, i32 %25, !dbg !1996
  %407 = load float, ptr addrspace(271) %406, align 4, !dbg !1996
  %408 = getelementptr inbounds nuw float, ptr addrspace(271) %405, i32 %24, !dbg !1997
  %409 = load float, ptr addrspace(271) %408, align 4, !dbg !1997
  %410 = fsub float %407, %409, !dbg !1998
    #dbg_assign(float %410, !1575, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1999, ptr %2, !DIExpression(DW_OP_plus_uconst, 12), !1589)
  %411 = fmul float %23, %392, !dbg !2000
  %412 = fadd float %411, %391, !dbg !2001
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !2002
  store float %412, ptr addrspace(271) %413, align 16, !dbg !2003
  %414 = load float, ptr addrspace(271) %396, align 4, !dbg !2004
  %415 = fmul float %23, %398, !dbg !2005
  %416 = fadd float %415, %414, !dbg !2006
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !2007
  store float %416, ptr addrspace(271) %417, align 4, !dbg !2008
  %418 = load float, ptr addrspace(271) %402, align 4, !dbg !2009
  %419 = fmul float %23, %404, !dbg !2010
  %420 = fadd float %419, %418, !dbg !2011
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !2012
  store float %420, ptr addrspace(271) %421, align 8, !dbg !2013
  %422 = load float, ptr addrspace(271) %408, align 4, !dbg !2014
  %423 = fmul float %23, %410, !dbg !2015
  %424 = fadd float %423, %422, !dbg !2016
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 220, !dbg !2017
  store float %424, ptr addrspace(271) %425, align 4, !dbg !2018
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 416, !dbg !2019
  %427 = getelementptr inbounds nuw float, ptr addrspace(271) %426, i32 %25, !dbg !2020
  %428 = load float, ptr addrspace(271) %427, align 4, !dbg !2020
  %429 = getelementptr inbounds nuw float, ptr addrspace(271) %426, i32 %24, !dbg !2021
  %430 = load float, ptr addrspace(271) %429, align 4, !dbg !2021
  %431 = fsub float %428, %430, !dbg !2022
    #dbg_assign(float %431, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2023, ptr %2, !DIExpression(), !1589)
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 428, !dbg !2024
  %433 = getelementptr inbounds nuw float, ptr addrspace(271) %432, i32 %25, !dbg !2025
  %434 = load float, ptr addrspace(271) %433, align 4, !dbg !2025
  %435 = getelementptr inbounds nuw float, ptr addrspace(271) %432, i32 %24, !dbg !2026
  %436 = load float, ptr addrspace(271) %435, align 4, !dbg !2026
  %437 = fsub float %434, %436, !dbg !2027
    #dbg_assign(float %437, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2028, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 440, !dbg !2029
  %439 = getelementptr inbounds nuw float, ptr addrspace(271) %438, i32 %25, !dbg !2030
  %440 = load float, ptr addrspace(271) %439, align 4, !dbg !2030
  %441 = getelementptr inbounds nuw float, ptr addrspace(271) %438, i32 %24, !dbg !2031
  %442 = load float, ptr addrspace(271) %441, align 4, !dbg !2031
  %443 = fsub float %440, %442, !dbg !2032
    #dbg_assign(float %443, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2033, ptr %2, !DIExpression(DW_OP_plus_uconst, 8), !1589)
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 452, !dbg !2034
  %445 = getelementptr inbounds nuw float, ptr addrspace(271) %444, i32 %25, !dbg !2035
  %446 = load float, ptr addrspace(271) %445, align 4, !dbg !2035
  %447 = getelementptr inbounds nuw float, ptr addrspace(271) %444, i32 %24, !dbg !2036
  %448 = load float, ptr addrspace(271) %447, align 4, !dbg !2036
  %449 = fsub float %446, %448, !dbg !2037
    #dbg_assign(float %449, !1575, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2038, ptr %2, !DIExpression(DW_OP_plus_uconst, 12), !1589)
  %450 = fmul float %23, %431, !dbg !2039
  %451 = fadd float %450, %430, !dbg !2040
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !2041
  store float %451, ptr addrspace(271) %452, align 16, !dbg !2042
  %453 = load float, ptr addrspace(271) %435, align 4, !dbg !2043
  %454 = fmul float %23, %437, !dbg !2044
  %455 = fadd float %454, %453, !dbg !2045
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !2046
  store float %455, ptr addrspace(271) %456, align 4, !dbg !2047
  %457 = load float, ptr addrspace(271) %441, align 4, !dbg !2048
  %458 = fmul float %23, %443, !dbg !2049
  %459 = fadd float %458, %457, !dbg !2050
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !2051
  store float %459, ptr addrspace(271) %460, align 8, !dbg !2052
  %461 = load float, ptr addrspace(271) %447, align 4, !dbg !2053
  %462 = fmul float %23, %449, !dbg !2054
  %463 = fadd float %462, %461, !dbg !2055
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !2056
  store float %463, ptr addrspace(271) %464, align 4, !dbg !2057
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 464, !dbg !2058
  %466 = getelementptr inbounds nuw float, ptr addrspace(271) %465, i32 %25, !dbg !2059
  %467 = load float, ptr addrspace(271) %466, align 4, !dbg !2059
  %468 = getelementptr inbounds nuw float, ptr addrspace(271) %465, i32 %24, !dbg !2060
  %469 = load float, ptr addrspace(271) %468, align 4, !dbg !2060
  %470 = fsub float %467, %469, !dbg !2061
    #dbg_assign(float %470, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2062, ptr %2, !DIExpression(), !1589)
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 476, !dbg !2063
  %472 = getelementptr inbounds nuw float, ptr addrspace(271) %471, i32 %25, !dbg !2064
  %473 = load float, ptr addrspace(271) %472, align 4, !dbg !2064
  %474 = getelementptr inbounds nuw float, ptr addrspace(271) %471, i32 %24, !dbg !2065
  %475 = load float, ptr addrspace(271) %474, align 4, !dbg !2065
  %476 = fsub float %473, %475, !dbg !2066
    #dbg_assign(float %476, !1575, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2067, ptr %2, !DIExpression(DW_OP_plus_uconst, 4), !1589)
  %477 = fmul float %23, %470, !dbg !2068
  %478 = fadd float %477, %469, !dbg !2069
  %479 = fmul float %478, 3.000000e+01, !dbg !2070
  %480 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !2071
  store float %479, ptr addrspace(271) %480, align 16, !dbg !2072
  %481 = load float, ptr addrspace(271) %474, align 4, !dbg !2073
  %482 = fmul float %23, %476, !dbg !2074
  %483 = fadd float %482, %481, !dbg !2075
  %484 = fmul float %483, 3.000000e+01, !dbg !2076
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 244, !dbg !2077
  store float %484, ptr addrspace(271) %485, align 4, !dbg !2078
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2079
  ret void, !dbg !2080
}

; Function Attrs: noimplicitfloat
declare !dbg !2081 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2082 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2083 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftChain_AllocNodes(ptr noundef writeonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2084 {
    #dbg_value(ptr %0, !2089, !DIExpression(), !2096)
    #dbg_value(i32 %1, !2090, !DIExpression(), !2096)
    #dbg_value(i32 0, !2091, !DIExpression(), !2096)
    #dbg_value(ptr addrspace(271) null, !2092, !DIExpression(), !2096)
    #dbg_value(i32 0, !2093, !DIExpression(), !2096)
  %3 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !2097
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2098
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2099
    #dbg_value(i32 %5, !2094, !DIExpression(), !2096)
    #dbg_value(i32 0, !2091, !DIExpression(), !2096)
    #dbg_value(i32 0, !2093, !DIExpression(), !2096)
    #dbg_value(ptr addrspace(271) null, !2092, !DIExpression(), !2096)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 96
  br label %7, !dbg !2100

7:                                                ; preds = %2, %44
  %8 = phi ptr addrspace(271) [ %3, %2 ], [ %46, %44 ], !dbg !2101
  %9 = phi i32 [ 0, %2 ], [ %48, %44 ]
  %10 = phi i32 [ %5, %2 ], [ %50, %44 ]
  %11 = phi i32 [ 0, %2 ], [ %51, %44 ]
  %12 = phi ptr addrspace(271) [ null, %2 ], [ %47, %44 ]
    #dbg_value(i32 %9, !2091, !DIExpression(), !2096)
    #dbg_value(i32 %10, !2094, !DIExpression(), !2096)
    #dbg_value(i32 %11, !2093, !DIExpression(), !2096)
    #dbg_value(ptr addrspace(271) %12, !2092, !DIExpression(), !2096)
  %13 = mul i32 %10, 96, !dbg !2104
  %14 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2105
  %15 = ptrtoint ptr addrspace(271) %14 to i32, !dbg !2106
  %16 = add i32 %13, %15, !dbg !2107
  %17 = inttoptr i32 %16 to ptr addrspace(271), !dbg !2108
    #dbg_value(ptr addrspace(271) %17, !2095, !DIExpression(), !2096)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !2109
  %19 = load i32, ptr addrspace(271) %18, align 16, !dbg !2109
  %20 = icmp eq i32 %19, 0, !dbg !2111
  br i1 %20, label %23, label %21, !dbg !2112

21:                                               ; preds = %7
  %22 = add nsw i32 %10, 1, !dbg !2113
  br label %44, !dbg !2112

23:                                               ; preds = %7
  %24 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2114
  %25 = tail call ptr @memset(ptr noundef %24, i32 noundef 0, i32 noundef 96) #9, !dbg !2116
  %26 = icmp eq ptr addrspace(271) %12, null, !dbg !2117
  br i1 %26, label %27, label %28, !dbg !2119

27:                                               ; preds = %23
  store ptr addrspace(271) %17, ptr %6, align 16, !dbg !2120
  br label %30, !dbg !2122

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 84, !dbg !2123
  store ptr addrspace(271) %17, ptr addrspace(271) %29, align 4, !dbg !2125
  br label %30

30:                                               ; preds = %28, %27
  %31 = add nsw i32 %10, 1, !dbg !2126
  %32 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !2127
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !2128
  store i32 %31, ptr addrspace(271) %33, align 4, !dbg !2129
    #dbg_value(ptr addrspace(271) %17, !2092, !DIExpression(), !2096)
  %34 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !2130
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !2132
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2132
  %37 = icmp sgt i32 %36, 499, !dbg !2133
  br i1 %37, label %38, label %40, !dbg !2134

38:                                               ; preds = %30
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !2135
  %39 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !2101
  br label %40, !dbg !2137

40:                                               ; preds = %38, %30
  %41 = phi ptr addrspace(271) [ %39, %38 ], [ %34, %30 ]
  %42 = add nsw i32 %9, 1, !dbg !2138
    #dbg_value(i32 %42, !2091, !DIExpression(), !2096)
  %43 = icmp slt i32 %42, %1, !dbg !2139
  br i1 %43, label %44, label %53, !dbg !2141

44:                                               ; preds = %21, %40
  %45 = phi i32 [ %22, %21 ], [ %31, %40 ], !dbg !2113
  %46 = phi ptr addrspace(271) [ %8, %21 ], [ %41, %40 ]
  %47 = phi ptr addrspace(271) [ %12, %21 ], [ %17, %40 ], !dbg !2096
  %48 = phi i32 [ %9, %21 ], [ %42, %40 ], !dbg !2096
    #dbg_value(i32 %48, !2091, !DIExpression(), !2096)
    #dbg_value(ptr addrspace(271) %47, !2092, !DIExpression(), !2096)
    #dbg_value(i32 %45, !2094, !DIExpression(), !2096)
  %49 = icmp sgt i32 %10, 498, !dbg !2142
  %50 = select i1 %49, i32 0, i32 %45, !dbg !2144
    #dbg_value(i32 %50, !2094, !DIExpression(), !2096)
  %51 = add nuw nsw i32 %11, 1, !dbg !2145
    #dbg_value(i32 %51, !2093, !DIExpression(), !2096)
  %52 = icmp eq i32 %51, 500, !dbg !2146
  br i1 %52, label %53, label %7, !dbg !2147, !llvm.loop !2148

53:                                               ; preds = %40, %44
  %54 = phi i32 [ %42, %40 ], [ %48, %44 ], !dbg !2096
    #dbg_value(i32 %54, !2091, !DIExpression(), !2096)
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !2151
  store i32 %54, ptr %55, align 4, !dbg !2152
  ret i32 1, !dbg !2153
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftChain_FreeNodes(ptr noundef captures(none) %0) local_unnamed_addr #6 !dbg !2154 {
    #dbg_value(ptr %0, !2158, !DIExpression(), !2162)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2163
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2164
    #dbg_value(ptr addrspace(271) %3, !2159, !DIExpression(), !2162)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2165
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2166
  br i1 %5, label %12, label %6, !dbg !2167

6:                                                ; preds = %1, %6
  %7 = phi ptr addrspace(271) [ %10, %6 ], [ %4, %1 ]
    #dbg_value(ptr addrspace(271) %7, !2161, !DIExpression(), !2162)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 84, !dbg !2168
    #dbg_value(ptr addrspace(271) %8, !2159, !DIExpression(), !2162)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !2170
  store i32 0, ptr addrspace(271) %9, align 16, !dbg !2171
  %10 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2165
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2172
  br i1 %11, label %12, label %6, !dbg !2173, !llvm.loop !2174

12:                                               ; preds = %6, %1
  store ptr addrspace(271) null, ptr %2, align 16, !dbg !2177
  ret void, !dbg !2178
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_InitStrand(ptr noundef readonly captures(none) %0, ptr noundef initializes((172, 176)) %1) local_unnamed_addr #0 !dbg !2179 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !2198
    #dbg_assign(i1 poison, !2185, !DIExpression(), !2198, ptr %3, !DIExpression(), !2199)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2200
    #dbg_assign(i1 poison, !2186, !DIExpression(), !2200, ptr %4, !DIExpression(), !2199)
  %5 = alloca %union.EftVec, align 16, !DIAssignID !2201
    #dbg_assign(i1 poison, !2187, !DIExpression(), !2201, ptr %5, !DIExpression(), !2199)
  %6 = alloca %union.EftVec, align 16, !DIAssignID !2202
    #dbg_assign(i1 poison, !2188, !DIExpression(), !2202, ptr %6, !DIExpression(), !2199)
  %7 = alloca %union.EftVec, align 16, !DIAssignID !2203
    #dbg_assign(i1 poison, !2189, !DIExpression(), !2203, ptr %7, !DIExpression(), !2199)
    #dbg_value(ptr %0, !2183, !DIExpression(), !2199)
    #dbg_value(ptr %1, !2184, !DIExpression(), !2199)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2204
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2205
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2206
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2207
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !2208
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2209
  %9 = load ptr addrspace(271), ptr %8, align 8, !dbg !2210
    #dbg_value(ptr addrspace(271) %9, !2190, !DIExpression(), !2199)
    #dbg_value(ptr addrspace(271) %9, !2192, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2199)
    #dbg_value(i32 0, !2195, !DIExpression(), !2199)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 240, !dbg !2211
  %11 = load float, ptr addrspace(271) %10, align 16, !dbg !2211
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 244, !dbg !2212
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2212
  %14 = tail call i32 @Port_Rand() #9, !dbg !2213
  %15 = sitofp i32 %14 to float, !dbg !2214
  %16 = fdiv float %15, 0x41DFFFFFE0000000, !dbg !2215
  %17 = fmul float %13, %16, !dbg !2216
  %18 = fadd float %11, %17, !dbg !2217
    #dbg_value(float %18, !2196, !DIExpression(), !2199)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 248, !dbg !2218
  %20 = load float, ptr addrspace(271) %19, align 8, !dbg !2218
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 252, !dbg !2219
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2219
  %23 = tail call i32 @Port_Rand() #9, !dbg !2220
  %24 = sitofp i32 %23 to float, !dbg !2221
  %25 = fdiv float %24, 0x41DFFFFFE0000000, !dbg !2222
  %26 = fmul float %22, %25, !dbg !2223
  %27 = fadd float %20, %26, !dbg !2224
    #dbg_value(float %27, !2197, !DIExpression(), !2199)
  %28 = fsub float %27, %18, !dbg !2225
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2226
  %30 = load i32, ptr %29, align 4, !dbg !2226
  %31 = sitofp i32 %30 to float, !dbg !2227
  %32 = fdiv float %28, %31, !dbg !2228
    #dbg_value(float %32, !2197, !DIExpression(), !2199)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !2229
  store float %32, ptr %33, align 4, !dbg !2230
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !2231
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2231
    #dbg_value(float poison, !2196, !DIExpression(), !2199)
  %36 = fmul float %35, %32, !dbg !2232
    #dbg_value(float %36, !2197, !DIExpression(), !2199)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #9, !dbg !2233
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2234
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !2235
    #dbg_value(ptr addrspace(271) %38, !2194, !DIExpression(), !2199)
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2236
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !2237
  br i1 %40, label %156, label %41, !dbg !2238

41:                                               ; preds = %2
  %42 = fmul float %18, %35, !dbg !2239
    #dbg_value(float %42, !2196, !DIExpression(), !2199)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 136
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 140
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 144
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3712
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3648
  %48 = addrspacecast ptr addrspace(271) %47 to ptr
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 256
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 208
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 212
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 148
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 152
  br label %56, !dbg !2238

56:                                               ; preds = %41, %140
  %57 = phi ptr addrspace(271) [ %39, %41 ], [ %154, %140 ]
  %58 = phi float [ %42, %41 ], [ %143, %140 ]
  %59 = phi i32 [ 0, %41 ], [ %144, %140 ]
    #dbg_value(float %58, !2196, !DIExpression(), !2199)
    #dbg_value(i32 %59, !2195, !DIExpression(), !2199)
    #dbg_value(ptr addrspace(271) %57, !2193, !DIExpression(), !2199)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 64, !dbg !2240
  %61 = load i32, ptr addrspace(271) %60, align 16, !dbg !2242
  %62 = or i32 %61, 1, !dbg !2243
  store i32 %62, ptr addrspace(271) %60, align 16, !dbg !2244
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !2245
  %63 = load float, ptr %43, align 8, !dbg !2246
  call void @Mtx_RotateX(ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %63) #9, !dbg !2247
  %64 = load float, ptr %44, align 4, !dbg !2248
  call void @Mtx_RotateY(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %64) #9, !dbg !2249
  %65 = load float, ptr %45, align 16, !dbg !2250
  call void @Mtx_RotateZ(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %65) #9, !dbg !2251
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #9, !dbg !2252
  %66 = load i32, ptr addrspace(271) %46, align 16, !dbg !2253
  %67 = and i32 %66, 32, !dbg !2255
  %68 = icmp eq i32 %67, 0, !dbg !2256
  br i1 %68, label %70, label %69, !dbg !2257

69:                                               ; preds = %56
  call void @Mtx_MulVec4(ptr noundef nonnull %5, ptr noundef %48, ptr noundef nonnull %5) #9, !dbg !2258
  br label %70, !dbg !2260

70:                                               ; preds = %69, %56
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 76, !dbg !2261
  store float %58, ptr addrspace(271) %71, align 4, !dbg !2262
  %72 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2263
  call void @Vec3_Scale(ptr noundef %72, ptr noundef nonnull %5, float noundef %58) #9, !dbg !2264
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !2265
  store float 1.000000e+00, ptr addrspace(271) %73, align 4, !dbg !2266
  %74 = icmp eq i32 %59, 0, !dbg !2267
  br i1 %74, label %75, label %79, !dbg !2269

75:                                               ; preds = %70
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !2270
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2272
  call void @Vec4_Set(ptr noundef %77, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !2273
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80, !dbg !2274
  store float 0.000000e+00, ptr addrspace(271) %78, align 16, !dbg !2275
  br label %115, !dbg !2276

79:                                               ; preds = %70
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef %72, ptr noundef nonnull %7) #9, !dbg !2277
  store float 1.000000e+00, ptr %49, align 4, !dbg !2279, !DIAssignID !2280
    #dbg_assign(float 1.000000e+00, !2188, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2280, ptr %49, !DIExpression(), !2199)
  %80 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %6) #9, !dbg !2281
  %81 = call float @Port_sqrtf(float noundef %80) #9, !dbg !2282
  %82 = load float, ptr addrspace(271) %50, align 16, !dbg !2283
  %83 = fmul float %81, %82, !dbg !2284
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80, !dbg !2285
  store float %83, ptr addrspace(271) %84, align 16, !dbg !2286
  %85 = call i32 @Port_Rand() #9, !dbg !2287
  %86 = sitofp i32 %85 to float, !dbg !2288
  %87 = fdiv float %86, 0x41DFFFFFE0000000, !dbg !2289
  %88 = call i32 @Port_Rand() #9, !dbg !2290
  %89 = sitofp i32 %88 to float, !dbg !2291
  %90 = fdiv float %89, 0x41DFFFFFE0000000, !dbg !2292
  %91 = fsub float %87, %90, !dbg !2293
  %92 = fmul float %83, %91, !dbg !2294
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !2295
  store float %92, ptr addrspace(271) %93, align 16, !dbg !2296
  %94 = load float, ptr addrspace(271) %84, align 16, !dbg !2297
  %95 = call i32 @Port_Rand() #9, !dbg !2298
  %96 = sitofp i32 %95 to float, !dbg !2299
  %97 = fdiv float %96, 0x41DFFFFFE0000000, !dbg !2300
  %98 = call i32 @Port_Rand() #9, !dbg !2301
  %99 = sitofp i32 %98 to float, !dbg !2302
  %100 = fdiv float %99, 0x41DFFFFFE0000000, !dbg !2303
  %101 = fsub float %97, %100, !dbg !2304
  %102 = fmul float %94, %101, !dbg !2305
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 20, !dbg !2306
  store float %102, ptr addrspace(271) %103, align 4, !dbg !2307
  %104 = load float, ptr addrspace(271) %84, align 16, !dbg !2308
  %105 = call i32 @Port_Rand() #9, !dbg !2309
  %106 = sitofp i32 %105 to float, !dbg !2310
  %107 = fdiv float %106, 0x41DFFFFFE0000000, !dbg !2311
  %108 = call i32 @Port_Rand() #9, !dbg !2312
  %109 = sitofp i32 %108 to float, !dbg !2313
  %110 = fdiv float %109, 0x41DFFFFFE0000000, !dbg !2314
  %111 = fsub float %107, %110, !dbg !2315
  %112 = fmul float %104, %111, !dbg !2316
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 24, !dbg !2317
  store float %112, ptr addrspace(271) %113, align 8, !dbg !2318
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 28, !dbg !2319
  store float 1.000000e+00, ptr addrspace(271) %114, align 4, !dbg !2320
  br label %115

115:                                              ; preds = %79, %75
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %72) #9, !dbg !2321
  %116 = load float, ptr addrspace(271) %51, align 16, !dbg !2322
  %117 = load float, ptr addrspace(271) %52, align 4, !dbg !2323
  %118 = call i32 @Port_Rand() #9, !dbg !2324
  %119 = sitofp i32 %118 to float, !dbg !2325
  %120 = fdiv float %119, 0x41DFFFFFE0000000, !dbg !2326
  %121 = fmul float %117, %120, !dbg !2327
  %122 = fadd float %116, %121, !dbg !2328
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 68, !dbg !2329
  store float %122, ptr addrspace(271) %123, align 4, !dbg !2330
  %124 = load float, ptr addrspace(271) %51, align 16, !dbg !2331
  %125 = load float, ptr addrspace(271) %52, align 4, !dbg !2332
  %126 = call i32 @Port_Rand() #9, !dbg !2333
  %127 = sitofp i32 %126 to float, !dbg !2334
  %128 = fdiv float %127, 0x41DFFFFFE0000000, !dbg !2335
  %129 = fmul float %125, %128, !dbg !2336
  %130 = fadd float %124, %129, !dbg !2337
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 72, !dbg !2338
  store float %130, ptr addrspace(271) %131, align 8, !dbg !2339
  br i1 %74, label %136, label %132, !dbg !2340

132:                                              ; preds = %115
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 84, !dbg !2342
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !2342
  %135 = icmp eq ptr addrspace(271) %134, null, !dbg !2343
  br i1 %135, label %136, label %140, !dbg !2344

136:                                              ; preds = %132, %115
  %137 = load float, ptr addrspace(271) %123, align 4, !dbg !2345
  %138 = fmul float %137, 0x3FC9999980000000, !dbg !2347
  store float %138, ptr addrspace(271) %123, align 4, !dbg !2348
  %139 = fmul float %130, 0x3FC9999980000000, !dbg !2349
  store float %139, ptr addrspace(271) %131, align 8, !dbg !2350
  br label %140, !dbg !2351

140:                                              ; preds = %136, %132
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 48, !dbg !2352
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !2353
  call void @Vec4_Copy(ptr noundef %142, ptr noundef nonnull %53) #9, !dbg !2354
  %143 = fadd float %36, %58, !dbg !2355
    #dbg_value(float %143, !2196, !DIExpression(), !2199)
  %144 = add nuw nsw i32 %59, 1, !dbg !2356
    #dbg_value(i32 %144, !2195, !DIExpression(), !2199)
  %145 = load float, ptr %54, align 4, !dbg !2357
  %146 = load float, ptr %43, align 8, !dbg !2358
  %147 = fadd float %145, %146, !dbg !2359
  store float %147, ptr %43, align 8, !dbg !2360
  %148 = call float @EftMath_WrapAngle(float noundef %147) #9, !dbg !2361
  store float %148, ptr %43, align 8, !dbg !2362
  %149 = load float, ptr %55, align 8, !dbg !2363
  %150 = load float, ptr %44, align 4, !dbg !2364
  %151 = fadd float %149, %150, !dbg !2365
  store float %151, ptr %44, align 4, !dbg !2366
  %152 = call float @EftMath_WrapAngle(float noundef %151) #9, !dbg !2367
  store float %152, ptr %44, align 4, !dbg !2368
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 84, !dbg !2369
    #dbg_value(ptr addrspace(271) %153, !2194, !DIExpression(), !2199)
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !2236
  %155 = icmp eq ptr addrspace(271) %154, null, !dbg !2370
  br i1 %155, label %156, label %56, !dbg !2371, !llvm.loop !2372

156:                                              ; preds = %140, %2
  %157 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2375
  call void @Vec3_Copy(ptr noundef nonnull %157, ptr noundef nonnull %6) #9, !dbg !2376
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2377
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2377
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2377
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2377
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2377
  ret void, !dbg !2378
}

; Function Attrs: noimplicitfloat
declare !dbg !2379 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2380 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2381 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2384 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2385 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2388 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_UpdateStrand(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2391 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !2407
    #dbg_assign(i1 poison, !2395, !DIExpression(), !2407, ptr %3, !DIExpression(), !2408)
  %4 = alloca %union.EftVec, align 16, !DIAssignID !2409
    #dbg_assign(i1 poison, !2396, !DIExpression(), !2409, ptr %4, !DIExpression(), !2408)
  %5 = alloca %union.EftVec, align 16, !DIAssignID !2410
    #dbg_assign(i1 poison, !2397, !DIExpression(), !2410, ptr %5, !DIExpression(), !2408)
  %6 = alloca %union.EftVec, align 16, !DIAssignID !2411
    #dbg_assign(i1 poison, !2398, !DIExpression(), !2411, ptr %6, !DIExpression(), !2408)
    #dbg_value(ptr %0, !2393, !DIExpression(), !2408)
    #dbg_value(ptr %1, !2394, !DIExpression(), !2408)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2412
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2413
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2414
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2415
    #dbg_value(ptr addrspace(271) poison, !2399, !DIExpression(), !2408)
    #dbg_value(ptr addrspace(271) poison, !2400, !DIExpression(), !2408)
    #dbg_value(ptr addrspace(271) poison, !2401, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2408)
    #dbg_value(i32 0, !2405, !DIExpression(), !2408)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2416
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2417
    #dbg_value(ptr addrspace(271) %8, !2404, !DIExpression(), !2408)
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2418
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2419
  br i1 %10, label %169, label %11, !dbg !2420

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2421
  %13 = load ptr addrspace(271), ptr %12, align 8, !dbg !2422
    #dbg_value(ptr addrspace(271) %13, !2399, !DIExpression(), !2408)
    #dbg_value(ptr addrspace(271) %13, !2401, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2408)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 52, !dbg !2423
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2424
    #dbg_value(ptr addrspace(271) %15, !2400, !DIExpression(), !2408)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 108
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 104
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 136
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 140
  %22 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 256
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 156
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 160
  %26 = addrspacecast ptr addrspace(271) %13 to ptr
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 168
  br label %29, !dbg !2420

29:                                               ; preds = %11, %165
  %30 = phi ptr addrspace(271) [ %9, %11 ], [ %167, %165 ]
  %31 = phi i32 [ 0, %11 ], [ %166, %165 ]
    #dbg_value(i32 %31, !2405, !DIExpression(), !2408)
    #dbg_value(ptr addrspace(271) %30, !2402, !DIExpression(), !2408)
  %32 = uitofp nneg i32 %31 to float, !dbg !2425
    #dbg_value(float %32, !2406, !DIExpression(), !2408)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 84, !dbg !2427
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2428
    #dbg_value(ptr addrspace(271) %34, !2403, !DIExpression(), !2408)
  %35 = load float, ptr %16, align 4, !dbg !2429
  %36 = fcmp ogt float %35, %32, !dbg !2431
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 64, !dbg !2432
  %38 = load i32, ptr addrspace(271) %37, align 16, !dbg !2432
  %39 = and i32 %38, -3, !dbg !2433
  %40 = select i1 %36, i32 2, i32 0, !dbg !2433
  %41 = or disjoint i32 %39, %40, !dbg !2433
  store i32 %41, ptr addrspace(271) %37, align 16, !dbg !2432
  %42 = load i32, ptr %17, align 8, !dbg !2434
  %43 = and i32 %42, 2, !dbg !2436
  %44 = icmp eq i32 %43, 0, !dbg !2437
  br i1 %44, label %139, label %45, !dbg !2438

45:                                               ; preds = %29
  %46 = load i8, ptr addrspace(271) %18, align 4, !dbg !2439
  %47 = icmp eq i8 %46, 1, !dbg !2442
  br i1 %47, label %48, label %105, !dbg !2443

48:                                               ; preds = %45
  %49 = icmp eq ptr addrspace(271) %34, null, !dbg !2444
  %50 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2447
  br i1 %49, label %57, label %51, !dbg !2448

51:                                               ; preds = %48
  %52 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !2449
  call void @Vec4_Copy(ptr noundef %50, ptr noundef %52) #9, !dbg !2451
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2452
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !2453
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !2454
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !2455
  call void @Vec4_Copy(ptr noundef %54, ptr noundef %56) #9, !dbg !2456
  br label %139, !dbg !2457

57:                                               ; preds = %48
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %50) #9, !dbg !2458
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !2460
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #9, !dbg !2461
  %58 = load float, ptr %20, align 8, !dbg !2462
  call void @Mtx_RotateX(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %58) #9, !dbg !2463
  %59 = load float, ptr %21, align 4, !dbg !2464
  call void @Mtx_RotateY(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %59) #9, !dbg !2465
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !2466
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 76, !dbg !2467
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !2467
  call void @Vec3_Scale(ptr noundef %50, ptr noundef nonnull %6, float noundef %61) #9, !dbg !2468
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !2469
  store float 1.000000e+00, ptr addrspace(271) %62, align 4, !dbg !2470
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef %50) #9, !dbg !2471
  store float 1.000000e+00, ptr %22, align 4, !dbg !2472, !DIAssignID !2473
    #dbg_assign(float 1.000000e+00, !2397, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2473, ptr %22, !DIExpression(), !2408)
  %63 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !2474
  %64 = call float @Port_sqrtf(float noundef %63) #9, !dbg !2475
  %65 = load float, ptr addrspace(271) %23, align 16, !dbg !2476
  %66 = fmul float %64, %65, !dbg !2477
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 80, !dbg !2478
  store float %66, ptr addrspace(271) %67, align 16, !dbg !2479
  %68 = call i32 @Port_Rand() #9, !dbg !2480
  %69 = sitofp i32 %68 to float, !dbg !2481
  %70 = fdiv float %69, 0x41DFFFFFE0000000, !dbg !2482
  %71 = call i32 @Port_Rand() #9, !dbg !2483
  %72 = sitofp i32 %71 to float, !dbg !2484
  %73 = fdiv float %72, 0x41DFFFFFE0000000, !dbg !2485
  %74 = fsub float %70, %73, !dbg !2486
  %75 = fmul float %66, %74, !dbg !2487
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2488
  store float %75, ptr addrspace(271) %76, align 16, !dbg !2489
  %77 = load float, ptr addrspace(271) %67, align 16, !dbg !2490
  %78 = call i32 @Port_Rand() #9, !dbg !2491
  %79 = sitofp i32 %78 to float, !dbg !2492
  %80 = fdiv float %79, 0x41DFFFFFE0000000, !dbg !2493
  %81 = call i32 @Port_Rand() #9, !dbg !2494
  %82 = sitofp i32 %81 to float, !dbg !2495
  %83 = fdiv float %82, 0x41DFFFFFE0000000, !dbg !2496
  %84 = fsub float %80, %83, !dbg !2497
  %85 = fmul float %77, %84, !dbg !2498
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 20, !dbg !2499
  store float %85, ptr addrspace(271) %86, align 4, !dbg !2500
  %87 = load float, ptr addrspace(271) %67, align 16, !dbg !2501
  %88 = call i32 @Port_Rand() #9, !dbg !2502
  %89 = sitofp i32 %88 to float, !dbg !2503
  %90 = fdiv float %89, 0x41DFFFFFE0000000, !dbg !2504
  %91 = call i32 @Port_Rand() #9, !dbg !2505
  %92 = sitofp i32 %91 to float, !dbg !2506
  %93 = fdiv float %92, 0x41DFFFFFE0000000, !dbg !2507
  %94 = fsub float %90, %93, !dbg !2508
  %95 = fmul float %87, %94, !dbg !2509
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !2510
  store float %95, ptr addrspace(271) %96, align 8, !dbg !2511
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 28, !dbg !2512
  store float 1.000000e+00, ptr addrspace(271) %97, align 4, !dbg !2513
  %98 = load float, ptr %24, align 4, !dbg !2514
  %99 = load float, ptr %20, align 8, !dbg !2515
  %100 = fadd float %98, %99, !dbg !2516
  store float %100, ptr %20, align 8, !dbg !2517
  %101 = call float @EftMath_WrapAngle(float noundef %100) #9, !dbg !2518
  %102 = load float, ptr %25, align 16, !dbg !2519
  %103 = fadd float %101, %102, !dbg !2520
  store float %103, ptr %21, align 4, !dbg !2521
  %104 = call float @EftMath_WrapAngle(float noundef %103) #9, !dbg !2522
  store float %104, ptr %21, align 4, !dbg !2523
  br label %139

105:                                              ; preds = %45
  %106 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2524
  call void @Vec3_Add(ptr noundef %106, ptr noundef %106, ptr noundef nonnull %19) #9, !dbg !2526
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 80, !dbg !2527
  %108 = load float, ptr addrspace(271) %107, align 16, !dbg !2527
  %109 = call i32 @Port_Rand() #9, !dbg !2528
  %110 = sitofp i32 %109 to float, !dbg !2529
  %111 = fdiv float %110, 0x41DFFFFFE0000000, !dbg !2530
  %112 = call i32 @Port_Rand() #9, !dbg !2531
  %113 = sitofp i32 %112 to float, !dbg !2532
  %114 = fdiv float %113, 0x41DFFFFFE0000000, !dbg !2533
  %115 = fsub float %111, %114, !dbg !2534
  %116 = fmul float %108, %115, !dbg !2535
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2536
  store float %116, ptr addrspace(271) %117, align 16, !dbg !2537
  %118 = load float, ptr addrspace(271) %107, align 16, !dbg !2538
  %119 = call i32 @Port_Rand() #9, !dbg !2539
  %120 = sitofp i32 %119 to float, !dbg !2540
  %121 = fdiv float %120, 0x41DFFFFFE0000000, !dbg !2541
  %122 = call i32 @Port_Rand() #9, !dbg !2542
  %123 = sitofp i32 %122 to float, !dbg !2543
  %124 = fdiv float %123, 0x41DFFFFFE0000000, !dbg !2544
  %125 = fsub float %121, %124, !dbg !2545
  %126 = fmul float %118, %125, !dbg !2546
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 20, !dbg !2547
  store float %126, ptr addrspace(271) %127, align 4, !dbg !2548
  %128 = load float, ptr addrspace(271) %107, align 16, !dbg !2549
  %129 = call i32 @Port_Rand() #9, !dbg !2550
  %130 = sitofp i32 %129 to float, !dbg !2551
  %131 = fdiv float %130, 0x41DFFFFFE0000000, !dbg !2552
  %132 = call i32 @Port_Rand() #9, !dbg !2553
  %133 = sitofp i32 %132 to float, !dbg !2554
  %134 = fdiv float %133, 0x41DFFFFFE0000000, !dbg !2555
  %135 = fsub float %131, %134, !dbg !2556
  %136 = fmul float %128, %135, !dbg !2557
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !2558
  store float %136, ptr addrspace(271) %137, align 8, !dbg !2559
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 28, !dbg !2560
  store float 1.000000e+00, ptr addrspace(271) %138, align 4, !dbg !2561
  br label %139

139:                                              ; preds = %29, %105, %57, %51
  %140 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2562
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !2563
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !2564
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2565
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !2566
  call void @Vec3_Add4(ptr noundef %142, ptr noundef %26, ptr noundef nonnull %1, ptr noundef %140, ptr noundef %144) #9, !dbg !2567
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 44, !dbg !2568
  store float 1.000000e+00, ptr addrspace(271) %145, align 4, !dbg !2569
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 48, !dbg !2570
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !2571
  call void @Vec4_Copy(ptr noundef %147, ptr noundef nonnull %27) #9, !dbg !2572
  %148 = load float, ptr %28, align 8, !dbg !2573
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 60, !dbg !2574
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !2575
  %151 = fmul float %148, %150, !dbg !2576
  %152 = fcmp ogt float %151, 2.550000e+02, !dbg !2577
  %153 = select i1 %152, float 2.550000e+02, float %151, !dbg !2579
  store float %153, ptr addrspace(271) %149, align 4, !dbg !2580
  %154 = load i8, ptr addrspace(271) %18, align 4, !dbg !2581
  switch i8 %154, label %165 [
    i8 0, label %155
    i8 2, label %155
  ], !dbg !2583

155:                                              ; preds = %139, %139
  %156 = load float, ptr %16, align 4, !dbg !2584
  %157 = fadd float %156, -1.000000e+00, !dbg !2587
  %158 = fcmp ugt float %157, %32, !dbg !2588
  br i1 %158, label %159, label %162, !dbg !2589

159:                                              ; preds = %155
  %160 = fadd float %156, -2.000000e+00, !dbg !2590
  %161 = fcmp ugt float %160, %32, !dbg !2592
  br i1 %161, label %165, label %162, !dbg !2593

162:                                              ; preds = %159, %155
  %163 = phi float [ 0.000000e+00, %155 ], [ 5.000000e-01, %159 ]
  %164 = fmul float %153, %163, !dbg !2594
  store float %164, ptr addrspace(271) %149, align 4, !dbg !2594
  br label %165, !dbg !2595

165:                                              ; preds = %162, %139, %159
  %166 = add nuw nsw i32 %31, 1, !dbg !2595
    #dbg_value(ptr addrspace(271) %33, !2404, !DIExpression(), !2408)
    #dbg_value(i32 %166, !2405, !DIExpression(), !2408)
  %167 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2418
  %168 = icmp eq ptr addrspace(271) %167, null, !dbg !2596
  br i1 %168, label %169, label %29, !dbg !2597, !llvm.loop !2598

169:                                              ; preds = %165, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2601
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2601
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2601
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2601
  ret void, !dbg !2602
}

; Function Attrs: noimplicitfloat
declare !dbg !2603 dso_local void @Vec3_Add4(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_DrawStrand(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !2606 {
  %4 = alloca [4 x %union.EftVec], align 16, !DIAssignID !2653
    #dbg_assign(i1 poison, !2613, !DIExpression(), !2653, ptr %4, !DIExpression(), !2654)
  %5 = alloca [4 x %union.EftVec], align 16, !DIAssignID !2655
    #dbg_assign(i1 poison, !2615, !DIExpression(), !2655, ptr %5, !DIExpression(), !2654)
  %6 = alloca [2 x %union.EftVec], align 16, !DIAssignID !2656
    #dbg_assign(i1 poison, !2616, !DIExpression(), !2656, ptr %6, !DIExpression(), !2654)
  %7 = alloca [4 x %union.EftVec], align 16, !DIAssignID !2657
    #dbg_assign(i1 poison, !2618, !DIExpression(), !2657, ptr %7, !DIExpression(), !2654)
  %8 = alloca %union.EftVec, align 16, !DIAssignID !2658
    #dbg_assign(i1 poison, !2619, !DIExpression(), !2658, ptr %8, !DIExpression(), !2654)
  %9 = alloca %union.EftVec, align 16, !DIAssignID !2659
    #dbg_assign(i1 poison, !2620, !DIExpression(), !2659, ptr %9, !DIExpression(), !2654)
  %10 = alloca %union.EftVec, align 16, !DIAssignID !2660
    #dbg_assign(i1 poison, !2621, !DIExpression(), !2660, ptr %10, !DIExpression(), !2654)
  %11 = alloca %union.EftVec, align 16, !DIAssignID !2661
    #dbg_assign(i1 poison, !2622, !DIExpression(), !2661, ptr %11, !DIExpression(), !2654)
  %12 = alloca %union.EftVec, align 16, !DIAssignID !2662
    #dbg_assign(i1 poison, !2623, !DIExpression(), !2662, ptr %12, !DIExpression(), !2654)
  %13 = alloca [4 x %struct.EftSScr], align 16, !DIAssignID !2663
    #dbg_assign(i1 poison, !2624, !DIExpression(), !2663, ptr %13, !DIExpression(), !2654)
  %14 = alloca [4 x i32], align 16, !DIAssignID !2664
    #dbg_assign(i1 poison, !2633, !DIExpression(), !2664, ptr %14, !DIExpression(), !2654)
  %15 = alloca [4 x i32], align 16, !DIAssignID !2665
    #dbg_assign(i1 poison, !2635, !DIExpression(), !2665, ptr %15, !DIExpression(), !2654)
    #dbg_value(ptr %0, !2610, !DIExpression(), !2654)
    #dbg_value(ptr %1, !2611, !DIExpression(), !2654)
    #dbg_value(ptr %2, !2612, !DIExpression(), !2654)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2666
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftChain_DrawStrandClipped.uv, i64 64, i1 false), !dbg !2667, !DIAssignID !2668
    #dbg_assign(i1 poison, !2613, !DIExpression(), !2668, ptr %4, !DIExpression(), !2654)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2669
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2670
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !2671
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !2672
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !2673
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !2674
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !2675
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !2676
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !2677
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !2678
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !2679
    #dbg_value(i32 1, !2637, !DIExpression(), !2654)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2680
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !2681
    #dbg_value(ptr addrspace(271) %17, !2636, !DIExpression(), !2654)
  %18 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2682
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 544, !dbg !2683
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2684
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %20) #9, !dbg !2685
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !2686
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !2687
    #dbg_value(ptr addrspace(271) %22, !2638, !DIExpression(), !2654)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2688
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !2689
  br i1 %24, label %329, label %25, !dbg !2690

25:                                               ; preds = %3
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 164
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 6
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %33 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %34 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 48
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 56
  %37 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 24
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 3712
  %40 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %41 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %42 = getelementptr inbounds nuw i8, ptr %14, i64 12
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %46 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %47 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 12
  %49 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %50 = getelementptr inbounds nuw i8, ptr %7, i64 40
  %51 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %52 = getelementptr inbounds nuw i8, ptr %7, i64 56
  %53 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %54 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %55 = getelementptr inbounds nuw i8, ptr %7, i64 36
  %56 = getelementptr inbounds nuw i8, ptr %7, i64 52
  %57 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %58 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 36
  %60 = getelementptr inbounds nuw i8, ptr %13, i64 52
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 3840
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 28
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 44
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %67 = getelementptr inbounds nuw i8, ptr %13, i64 60
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 48
  %69 = getelementptr inbounds nuw i8, ptr %13, i64 56
  %70 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 24
  br label %72, !dbg !2690

72:                                               ; preds = %25, %325
  %73 = phi ptr addrspace(271) [ %23, %25 ], [ %327, %325 ]
  %74 = phi i32 [ 1, %25 ], [ %326, %325 ]
    #dbg_value(i32 %74, !2637, !DIExpression(), !2654)
    #dbg_value(ptr addrspace(271) %73, !2639, !DIExpression(), !2654)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 84, !dbg !2691
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !2692
    #dbg_value(ptr addrspace(271) %76, !2640, !DIExpression(), !2654)
  %77 = icmp eq ptr addrspace(271) %76, null, !dbg !2693
  br i1 %77, label %329, label %78, !dbg !2694

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 64, !dbg !2695
  %80 = load i32, ptr addrspace(271) %79, align 16, !dbg !2695
  %81 = and i32 %80, 2, !dbg !2696
  %82 = icmp eq i32 %81, 0, !dbg !2697
  br i1 %82, label %325, label %83, !dbg !2698

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 32, !dbg !2699
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !2700
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 32, !dbg !2701
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !2702
  call void @Vec3_Sub(ptr noundef nonnull %9, ptr noundef %85, ptr noundef %87) #9, !dbg !2703
  call void @Vec3_Sub(ptr noundef nonnull %10, ptr noundef %87, ptr noundef nonnull %8) #9, !dbg !2704
  call void @Vec3_Cross(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #9, !dbg !2705
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %9) #9, !dbg !2706
  %88 = icmp eq i32 %74, 0, !dbg !2707
  br i1 %88, label %98, label %89, !dbg !2709

89:                                               ; preds = %83
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 68, !dbg !2710
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !2710
  %92 = load float, ptr %26, align 4, !dbg !2712
  %93 = fmul float %91, %92, !dbg !2713
  call void @Vec3_Scale(ptr noundef nonnull %11, ptr noundef nonnull %9, float noundef %93) #9, !dbg !2714
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 72, !dbg !2715
  %95 = load float, ptr addrspace(271) %94, align 8, !dbg !2715
  %96 = load float, ptr %26, align 4, !dbg !2716
  %97 = fmul float %95, %96, !dbg !2717
  call void @Vec3_Scale(ptr noundef nonnull %12, ptr noundef nonnull %9, float noundef %97) #9, !dbg !2718
  call void @Vec3_Add(ptr noundef nonnull %5, ptr noundef %87, ptr noundef nonnull %11) #9, !dbg !2719
  call void @Vec3_Sub(ptr noundef nonnull %27, ptr noundef %87, ptr noundef nonnull %12) #9, !dbg !2720
  br label %99, !dbg !2721

98:                                               ; preds = %83
  call void @Vec3_Copy(ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !2722
  call void @Vec3_Copy(ptr noundef nonnull %27, ptr noundef nonnull %28) #9, !dbg !2724
  br label %99

99:                                               ; preds = %98, %89
    #dbg_value(i32 0, !2637, !DIExpression(), !2654)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 68, !dbg !2725
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !2725
  %102 = load float, ptr %26, align 4, !dbg !2726
  %103 = fmul float %101, %102, !dbg !2727
  call void @Vec3_Scale(ptr noundef nonnull %11, ptr noundef nonnull %9, float noundef %103) #9, !dbg !2728
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 72, !dbg !2729
  %105 = load float, ptr addrspace(271) %104, align 8, !dbg !2729
  %106 = load float, ptr %26, align 4, !dbg !2730
  %107 = fmul float %105, %106, !dbg !2731
  call void @Vec3_Scale(ptr noundef nonnull %12, ptr noundef nonnull %9, float noundef %107) #9, !dbg !2732
  call void @Vec3_Add(ptr noundef nonnull %29, ptr noundef %85, ptr noundef nonnull %11) #9, !dbg !2733
  call void @Vec3_Sub(ptr noundef nonnull %30, ptr noundef %85, ptr noundef nonnull %12) #9, !dbg !2734
  call void @Vec3_Copy(ptr noundef nonnull %6, ptr noundef nonnull %29) #9, !dbg !2735
  call void @Vec3_Copy(ptr noundef nonnull %28, ptr noundef nonnull %30) #9, !dbg !2736
  %108 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %13, ptr noundef nonnull %5, i32 noundef 4) #9, !dbg !2737
  %109 = icmp eq i32 %108, 0, !dbg !2738
  br i1 %109, label %325, label %110, !dbg !2739

110:                                              ; preds = %99
  %111 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2740
    #dbg_value(ptr addrspace(271) %111, !2641, !DIExpression(), !2654)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 144, !dbg !2741
  store ptr addrspace(271) %112, ptr @gOtCur, align 4, !dbg !2742
  %113 = icmp eq ptr addrspace(271) %111, null, !dbg !2743
  br i1 %113, label %329, label %114, !dbg !2745

114:                                              ; preds = %110
  %115 = load i8, ptr addrspace(271) %31, align 2, !dbg !2746
  %116 = icmp ult i8 %115, 2, !dbg !2748
  %117 = select i1 %116, i64 92, i64 604, !dbg !2749
  %118 = select i1 %116, i64 18599481537995104, i64 18599481537995120, !dbg !2749
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 32, !dbg !2750
  store i64 %117, ptr addrspace(271) %119, align 8, !dbg !2750
  store i32 536870920, ptr addrspace(271) %111, align 8, !dbg !2750
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 8, !dbg !2750
  store i32 268435456, ptr addrspace(271) %120, align 8, !dbg !2750
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 12, !dbg !2750
  store i32 1342177288, ptr addrspace(271) %121, align 4, !dbg !2750
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 16, !dbg !2750
  store i64 -2017612633061949439, ptr addrspace(271) %122, align 8, !dbg !2750
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 24, !dbg !2750
  store i64 %118, ptr addrspace(271) %123, align 8, !dbg !2750
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 4, !dbg !2750
  store i32 0, ptr addrspace(271) %124, align 4, !dbg !2750
    #dbg_value(i64 0, !2643, !DIExpression(), !2654)
  %125 = load i32, ptr %62, align 4, !dbg !2751
  %126 = sitofp i32 %125 to float, !dbg !2752
  %127 = fdiv float 1.000000e+00, %126, !dbg !2753
    #dbg_value(float %127, !2644, !DIExpression(), !2754)
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %4, float noundef %127) #9, !dbg !2755
    #dbg_value(i64 1, !2643, !DIExpression(), !2654)
  %128 = load i32, ptr %63, align 4, !dbg !2751
  %129 = sitofp i32 %128 to float, !dbg !2752
  %130 = fdiv float 1.000000e+00, %129, !dbg !2756
    #dbg_value(float %130, !2644, !DIExpression(), !2754)
  call void @Vec3_Scale(ptr noundef nonnull %44, ptr noundef nonnull %64, float noundef %130) #9, !dbg !2755
    #dbg_value(i64 2, !2643, !DIExpression(), !2654)
  %131 = load i32, ptr %65, align 4, !dbg !2751
  %132 = sitofp i32 %131 to float, !dbg !2752
  %133 = fdiv float 1.000000e+00, %132, !dbg !2757
    #dbg_value(float %133, !2644, !DIExpression(), !2754)
  call void @Vec3_Scale(ptr noundef nonnull %49, ptr noundef nonnull %66, float noundef %133) #9, !dbg !2755
    #dbg_value(i64 3, !2643, !DIExpression(), !2654)
  %134 = load i32, ptr %67, align 4, !dbg !2751
  %135 = sitofp i32 %134 to float, !dbg !2752
  %136 = fdiv float 1.000000e+00, %135, !dbg !2758
    #dbg_value(float %136, !2644, !DIExpression(), !2754)
  call void @Vec3_Scale(ptr noundef nonnull %51, ptr noundef nonnull %68, float noundef %136) #9, !dbg !2755
    #dbg_value(i64 4, !2643, !DIExpression(), !2654)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 48, !dbg !2759
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !2760
  call void @Vec4_ToInt(ptr noundef nonnull %14, ptr noundef %138) #9, !dbg !2761
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 48, !dbg !2762
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !2763
  call void @Vec4_ToInt(ptr noundef nonnull %15, ptr noundef %140) #9, !dbg !2764
  %141 = load i32, ptr %32, align 8, !dbg !2765
  %142 = load i32, ptr %34, align 8, !dbg !2766
  %143 = load i32, ptr %36, align 8, !dbg !2767
  %144 = load i32, ptr %38, align 8, !dbg !2768
  %145 = add i32 %142, %141, !dbg !2769
  %146 = add i32 %145, %143, !dbg !2770
  %147 = add i32 %146, %144, !dbg !2771
  %148 = ashr i32 %147, 10, !dbg !2772
    #dbg_value(i32 %148, !2642, !DIExpression(), !2654)
  %149 = load i32, ptr %39, align 16, !dbg !2773
  %150 = and i32 %149, 16, !dbg !2775
  %151 = icmp eq i32 %150, 0, !dbg !2776
  br i1 %151, label %153, label %152, !dbg !2777

152:                                              ; preds = %114
    #dbg_value(i64 3, !2643, !DIExpression(), !2654)
  store i32 16777215, ptr %69, align 8, !dbg !2778
    #dbg_value(i64 2, !2643, !DIExpression(), !2654)
  store i32 16777215, ptr %70, align 8, !dbg !2782
    #dbg_value(i64 1, !2643, !DIExpression(), !2654)
  store i32 16777215, ptr %71, align 8, !dbg !2783
    #dbg_value(i64 0, !2643, !DIExpression(), !2654)
  store i32 16777215, ptr %32, align 8, !dbg !2784
    #dbg_value(i64 -1, !2643, !DIExpression(), !2654)
  br label %153, !dbg !2785

153:                                              ; preds = %152, %114
  %154 = load i32, ptr %14, align 16, !dbg !2785
  %155 = trunc i32 %154 to i8, !dbg !2786
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 48, !dbg !2787
  store i8 %155, ptr addrspace(271) %156, align 8, !dbg !2788
  %157 = load i32, ptr %40, align 4, !dbg !2789
  %158 = trunc i32 %157 to i8, !dbg !2790
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 49, !dbg !2791
  store i8 %158, ptr addrspace(271) %159, align 1, !dbg !2792
  %160 = load i32, ptr %41, align 8, !dbg !2793
  %161 = trunc i32 %160 to i8, !dbg !2794
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 50, !dbg !2795
  store i8 %161, ptr addrspace(271) %162, align 2, !dbg !2796
  %163 = load i32, ptr %42, align 4, !dbg !2797
  %164 = trunc i32 %163 to i8, !dbg !2798
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 51, !dbg !2799
  store i8 %164, ptr addrspace(271) %165, align 1, !dbg !2800
  %166 = load float, ptr %43, align 8, !dbg !2801
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 52, !dbg !2802
  store float %166, ptr addrspace(271) %167, align 4, !dbg !2803
  %168 = load i32, ptr %14, align 16, !dbg !2804
  %169 = trunc i32 %168 to i8, !dbg !2805
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 72, !dbg !2806
  store i8 %169, ptr addrspace(271) %170, align 8, !dbg !2807
  %171 = load i32, ptr %40, align 4, !dbg !2808
  %172 = trunc i32 %171 to i8, !dbg !2809
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 73, !dbg !2810
  store i8 %172, ptr addrspace(271) %173, align 1, !dbg !2811
  %174 = load i32, ptr %41, align 8, !dbg !2812
  %175 = trunc i32 %174 to i8, !dbg !2813
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 74, !dbg !2814
  store i8 %175, ptr addrspace(271) %176, align 2, !dbg !2815
  %177 = load i32, ptr %42, align 4, !dbg !2816
  %178 = trunc i32 %177 to i8, !dbg !2817
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 75, !dbg !2818
  store i8 %178, ptr addrspace(271) %179, align 1, !dbg !2819
  %180 = load float, ptr %45, align 8, !dbg !2820
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 76, !dbg !2821
  store float %180, ptr addrspace(271) %181, align 4, !dbg !2822
  %182 = load i32, ptr %15, align 16, !dbg !2823
  %183 = trunc i32 %182 to i8, !dbg !2824
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 96, !dbg !2825
  store i8 %183, ptr addrspace(271) %184, align 8, !dbg !2826
  %185 = load i32, ptr %46, align 4, !dbg !2827
  %186 = trunc i32 %185 to i8, !dbg !2828
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 97, !dbg !2829
  store i8 %186, ptr addrspace(271) %187, align 1, !dbg !2830
  %188 = load i32, ptr %47, align 8, !dbg !2831
  %189 = trunc i32 %188 to i8, !dbg !2832
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 98, !dbg !2833
  store i8 %189, ptr addrspace(271) %190, align 2, !dbg !2834
  %191 = load i32, ptr %48, align 4, !dbg !2835
  %192 = trunc i32 %191 to i8, !dbg !2836
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 99, !dbg !2837
  store i8 %192, ptr addrspace(271) %193, align 1, !dbg !2838
  %194 = load float, ptr %50, align 8, !dbg !2839
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 100, !dbg !2840
  store float %194, ptr addrspace(271) %195, align 4, !dbg !2841
  %196 = load i32, ptr %15, align 16, !dbg !2842
  %197 = trunc i32 %196 to i8, !dbg !2843
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 120, !dbg !2844
  store i8 %197, ptr addrspace(271) %198, align 8, !dbg !2845
  %199 = load i32, ptr %46, align 4, !dbg !2846
  %200 = trunc i32 %199 to i8, !dbg !2847
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 121, !dbg !2848
  store i8 %200, ptr addrspace(271) %201, align 1, !dbg !2849
  %202 = load i32, ptr %47, align 8, !dbg !2850
  %203 = trunc i32 %202 to i8, !dbg !2851
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 122, !dbg !2852
  store i8 %203, ptr addrspace(271) %204, align 2, !dbg !2853
  %205 = load i32, ptr %48, align 4, !dbg !2854
  %206 = trunc i32 %205 to i8, !dbg !2855
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 123, !dbg !2856
  store i8 %206, ptr addrspace(271) %207, align 1, !dbg !2857
  %208 = load float, ptr %52, align 8, !dbg !2858
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 124, !dbg !2859
  store float %208, ptr addrspace(271) %209, align 4, !dbg !2860
  %210 = load float, ptr %7, align 16, !dbg !2861
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 56, !dbg !2862
  store float %210, ptr addrspace(271) %211, align 8, !dbg !2863
  %212 = load float, ptr %53, align 4, !dbg !2864
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 60, !dbg !2865
  store float %212, ptr addrspace(271) %213, align 4, !dbg !2866
  %214 = load float, ptr %44, align 16, !dbg !2867
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 80, !dbg !2868
  store float %214, ptr addrspace(271) %215, align 8, !dbg !2869
  %216 = load float, ptr %54, align 4, !dbg !2870
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 84, !dbg !2871
  store float %216, ptr addrspace(271) %217, align 4, !dbg !2872
  %218 = load float, ptr %49, align 16, !dbg !2873
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 104, !dbg !2874
  store float %218, ptr addrspace(271) %219, align 8, !dbg !2875
  %220 = load float, ptr %55, align 4, !dbg !2876
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 108, !dbg !2877
  store float %220, ptr addrspace(271) %221, align 4, !dbg !2878
  %222 = load float, ptr %51, align 16, !dbg !2879
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 128, !dbg !2880
  store float %222, ptr addrspace(271) %223, align 8, !dbg !2881
  %224 = load float, ptr %56, align 4, !dbg !2882
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 132, !dbg !2883
  store float %224, ptr addrspace(271) %225, align 4, !dbg !2884
  %226 = load i32, ptr %13, align 16, !dbg !2885
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 64, !dbg !2886
  %228 = load i64, ptr addrspace(271) %227, align 8, !dbg !2887
  %229 = and i32 %226, 65535, !dbg !2887
  %230 = zext nneg i32 %229 to i64, !dbg !2887
  %231 = and i64 %228, -65536, !dbg !2887
  %232 = or disjoint i64 %231, %230, !dbg !2888
  store i64 %232, ptr addrspace(271) %227, align 8, !dbg !2889
  %233 = load i32, ptr %57, align 4, !dbg !2890
  %234 = shl i32 %233, 16, !dbg !2891
  %235 = zext i32 %234 to i64, !dbg !2891
  %236 = and i64 %232, -4294901761, !dbg !2891
  %237 = or disjoint i64 %236, %235, !dbg !2892
  store i64 %237, ptr addrspace(271) %227, align 8, !dbg !2893
  %238 = load i32, ptr %32, align 8, !dbg !2894
  %239 = and i32 %238, 16777215, !dbg !2895
  %240 = zext nneg i32 %239 to i64, !dbg !2895
  %241 = shl nuw nsw i64 %240, 32, !dbg !2895
  %242 = and i64 %237, 4294967295, !dbg !2895
  %243 = or disjoint i64 %241, %242, !dbg !2896
  %244 = or disjoint i64 %243, -72057594037927936, !dbg !2897
  store i64 %244, ptr addrspace(271) %227, align 8, !dbg !2898
  %245 = load i32, ptr %37, align 16, !dbg !2899
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 88, !dbg !2900
  %247 = load i64, ptr addrspace(271) %246, align 8, !dbg !2901
  %248 = and i32 %245, 65535, !dbg !2901
  %249 = zext nneg i32 %248 to i64, !dbg !2901
  %250 = and i64 %247, -65536, !dbg !2901
  %251 = or disjoint i64 %250, %249, !dbg !2902
  store i64 %251, ptr addrspace(271) %246, align 8, !dbg !2903
  %252 = load i32, ptr %58, align 4, !dbg !2904
  %253 = shl i32 %252, 16, !dbg !2905
  %254 = zext i32 %253 to i64, !dbg !2905
  %255 = and i64 %251, -4294901761, !dbg !2905
  %256 = or disjoint i64 %255, %254, !dbg !2906
  store i64 %256, ptr addrspace(271) %246, align 8, !dbg !2907
  %257 = load i32, ptr %38, align 8, !dbg !2908
  %258 = and i32 %257, 16777215, !dbg !2909
  %259 = zext nneg i32 %258 to i64, !dbg !2909
  %260 = shl nuw nsw i64 %259, 32, !dbg !2909
  %261 = and i64 %256, 4294967295, !dbg !2909
  %262 = or disjoint i64 %260, %261, !dbg !2910
  %263 = or disjoint i64 %262, -72057594037927936, !dbg !2911
  store i64 %263, ptr addrspace(271) %246, align 8, !dbg !2912
  %264 = load i32, ptr %33, align 16, !dbg !2913
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 112, !dbg !2914
  %266 = load i64, ptr addrspace(271) %265, align 8, !dbg !2915
  %267 = and i32 %264, 65535, !dbg !2915
  %268 = zext nneg i32 %267 to i64, !dbg !2915
  %269 = and i64 %266, -65536, !dbg !2915
  %270 = or disjoint i64 %269, %268, !dbg !2916
  store i64 %270, ptr addrspace(271) %265, align 8, !dbg !2917
  %271 = load i32, ptr %59, align 4, !dbg !2918
  %272 = shl i32 %271, 16, !dbg !2919
  %273 = zext i32 %272 to i64, !dbg !2919
  %274 = and i64 %270, -4294901761, !dbg !2919
  %275 = or disjoint i64 %274, %273, !dbg !2920
  store i64 %275, ptr addrspace(271) %265, align 8, !dbg !2921
  %276 = load i32, ptr %34, align 8, !dbg !2922
  %277 = and i32 %276, 16777215, !dbg !2923
  %278 = zext nneg i32 %277 to i64, !dbg !2923
  %279 = shl nuw nsw i64 %278, 32, !dbg !2923
  %280 = and i64 %275, 4294967295, !dbg !2923
  %281 = or disjoint i64 %279, %280, !dbg !2924
  %282 = or disjoint i64 %281, -72057594037927936, !dbg !2925
  store i64 %282, ptr addrspace(271) %265, align 8, !dbg !2926
  %283 = load i32, ptr %35, align 16, !dbg !2927
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 136, !dbg !2928
  %285 = load i64, ptr addrspace(271) %284, align 8, !dbg !2929
  %286 = and i32 %283, 65535, !dbg !2929
  %287 = zext nneg i32 %286 to i64, !dbg !2929
  %288 = and i64 %285, -65536, !dbg !2929
  %289 = or disjoint i64 %288, %287, !dbg !2930
  store i64 %289, ptr addrspace(271) %284, align 8, !dbg !2931
  %290 = load i32, ptr %60, align 4, !dbg !2932
  %291 = shl i32 %290, 16, !dbg !2933
  %292 = zext i32 %291 to i64, !dbg !2933
  %293 = and i64 %289, -4294901761, !dbg !2933
  %294 = or disjoint i64 %293, %292, !dbg !2934
  store i64 %294, ptr addrspace(271) %284, align 8, !dbg !2935
  %295 = load i32, ptr %36, align 8, !dbg !2936
  %296 = and i32 %295, 16777215, !dbg !2937
  %297 = zext nneg i32 %296 to i64, !dbg !2937
  %298 = shl nuw nsw i64 %297, 32, !dbg !2937
  %299 = and i64 %294, 4294967295, !dbg !2937
  %300 = or disjoint i64 %298, %299, !dbg !2938
  %301 = or disjoint i64 %300, -72057594037927936, !dbg !2939
  store i64 %301, ptr addrspace(271) %284, align 8, !dbg !2940
  %302 = load i64, ptr %61, align 16, !dbg !2941
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 40, !dbg !2942
  store i64 %302, ptr addrspace(271) %303, align 8, !dbg !2943
  %304 = load i8, ptr addrspace(271) %31, align 2, !dbg !2944
  %305 = zext i8 %304 to i32, !dbg !2945
    #dbg_value(ptr poison, !2946, !DIExpression(), !2961)
    #dbg_value(i32 %148, !2952, !DIExpression(), !2961)
    #dbg_value(i32 poison, !2953, !DIExpression(), !2961)
  %306 = icmp slt i32 %148, 0, !dbg !2963
  br i1 %306, label %307, label %309, !dbg !2965

307:                                              ; preds = %153
  %308 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2966
    #dbg_value(ptr addrspace(271) %321, !2954, !DIExpression(), !2961)
  br label %316, !dbg !2968

309:                                              ; preds = %153
  %310 = icmp samesign ugt i32 %148, 4095, !dbg !2969
  %311 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2971
    #dbg_value(ptr addrspace(271) %321, !2954, !DIExpression(), !2961)
  br i1 %310, label %312, label %314, !dbg !2972

312:                                              ; preds = %309
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 65520, !dbg !2973
  br label %316, !dbg !2975

314:                                              ; preds = %309
  %315 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %311, i32 %148, !dbg !2976
  br label %316

316:                                              ; preds = %307, %312, %314
  %317 = phi ptr addrspace(271) [ %313, %312 ], [ %315, %314 ], [ %308, %307 ]
  %318 = icmp ugt i8 %304, 1, !dbg !2978
  %319 = add nsw i32 %305, -2
  %320 = select i1 %318, i32 %319, i32 %305, !dbg !2980
    #dbg_value(i32 %320, !2953, !DIExpression(), !2961)
  %321 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %317, i32 %320, !dbg !2981
    #dbg_value(ptr addrspace(271) %321, !2954, !DIExpression(), !2961)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 4, !dbg !2982
  %323 = load ptr addrspace(271), ptr addrspace(271) %322, align 4, !dbg !2982
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 4, !dbg !2983
  store ptr addrspace(271) %111, ptr addrspace(271) %324, align 4, !dbg !2984
  store ptr addrspace(271) %111, ptr addrspace(271) %322, align 4, !dbg !2985
  br label %325, !dbg !2986

325:                                              ; preds = %78, %316, %99
  %326 = phi i32 [ %74, %78 ], [ 0, %99 ], [ 0, %316 ]
  %327 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !2688
    #dbg_value(i32 %326, !2637, !DIExpression(), !2654)
    #dbg_value(ptr addrspace(271) %75, !2638, !DIExpression(), !2654)
  %328 = icmp eq ptr addrspace(271) %327, null, !dbg !2987
  br i1 %328, label %329, label %72, !dbg !2988, !llvm.loop !2989

329:                                              ; preds = %72, %110, %325, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2992
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2992
  ret void, !dbg !2993
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !2994 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2995 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2998 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_DrawStrandClipped(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !3001 {
  %4 = alloca [4 x %union.EftVec], align 16, !DIAssignID !3031
    #dbg_assign(i1 poison, !3006, !DIExpression(), !3031, ptr %4, !DIExpression(), !3032)
  %5 = alloca [4 x %union.EftVec], align 16, !DIAssignID !3033
    #dbg_assign(i1 poison, !3007, !DIExpression(), !3033, ptr %5, !DIExpression(), !3032)
  %6 = alloca [2 x %union.EftVec], align 16, !DIAssignID !3034
    #dbg_assign(i1 poison, !3008, !DIExpression(), !3034, ptr %6, !DIExpression(), !3032)
  %7 = alloca %union.EftVec, align 16, !DIAssignID !3035
    #dbg_assign(i1 poison, !3009, !DIExpression(), !3035, ptr %7, !DIExpression(), !3032)
  %8 = alloca %union.EftVec, align 16, !DIAssignID !3036
    #dbg_assign(i1 poison, !3010, !DIExpression(), !3036, ptr %8, !DIExpression(), !3032)
  %9 = alloca %union.EftVec, align 16, !DIAssignID !3037
    #dbg_assign(i1 poison, !3011, !DIExpression(), !3037, ptr %9, !DIExpression(), !3032)
  %10 = alloca %union.EftVec, align 16, !DIAssignID !3038
    #dbg_assign(i1 poison, !3012, !DIExpression(), !3038, ptr %10, !DIExpression(), !3032)
  %11 = alloca %union.EftVec, align 16, !DIAssignID !3039
    #dbg_assign(i1 poison, !3013, !DIExpression(), !3039, ptr %11, !DIExpression(), !3032)
  %12 = alloca [4 x %union.EftVec], align 16, !DIAssignID !3040
    #dbg_assign(i1 poison, !3014, !DIExpression(), !3040, ptr %12, !DIExpression(), !3032)
  %13 = alloca [9 x %struct.EftSClipVtx], align 16, !DIAssignID !3041
    #dbg_assign(i1 poison, !3015, !DIExpression(), !3041, ptr %13, !DIExpression(), !3032)
    #dbg_value(ptr %0, !3003, !DIExpression(), !3032)
    #dbg_value(ptr %1, !3004, !DIExpression(), !3032)
    #dbg_value(ptr %2, !3005, !DIExpression(), !3032)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3042
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftChain_DrawStrandClipped.uv, i64 64, i1 false), !dbg !3043, !DIAssignID !3044
    #dbg_assign(i1 poison, !3006, !DIExpression(), !3044, ptr %4, !DIExpression(), !3032)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3045
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3046
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3047
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3048
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3049
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !3050
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !3051
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !3052
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !3053
    #dbg_value(i32 1, !3026, !DIExpression(), !3032)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3054
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3055
    #dbg_value(ptr addrspace(271) %15, !3025, !DIExpression(), !3032)
  %16 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3056
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 544, !dbg !3057
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3058
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %18) #9, !dbg !3059
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !3060
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !3061
    #dbg_value(ptr addrspace(271) %20, !3027, !DIExpression(), !3032)
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !3062
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !3064
  br i1 %22, label %97, label %23, !dbg !3065

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 164
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %26 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %29 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %30 = getelementptr inbounds nuw i8, ptr %12, i64 32
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 48
  %32 = getelementptr inbounds nuw i8, ptr %13, i64 48
  %33 = getelementptr inbounds nuw i8, ptr %13, i64 96
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 6
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 3712
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 3840
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 48
  br label %40, !dbg !3065

40:                                               ; preds = %23, %93
  %41 = phi ptr addrspace(271) [ %21, %23 ], [ %94, %93 ]
  %42 = phi i32 [ 1, %23 ], [ %95, %93 ]
    #dbg_value(i32 %42, !3026, !DIExpression(), !3032)
    #dbg_value(ptr addrspace(271) %41, !3028, !DIExpression(), !3032)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 84, !dbg !3066
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !3068
    #dbg_value(ptr addrspace(271) %44, !3029, !DIExpression(), !3032)
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !3069
  br i1 %45, label %97, label %46, !dbg !3071

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 64, !dbg !3072
  %48 = load i32, ptr addrspace(271) %47, align 16, !dbg !3072
  %49 = and i32 %48, 2, !dbg !3073
  %50 = icmp eq i32 %49, 0, !dbg !3074
  br i1 %50, label %93, label %51, !dbg !3075

51:                                               ; preds = %46
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !3076
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !3078
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 32, !dbg !3079
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !3080
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef %53, ptr noundef %55) #9, !dbg !3081
  call void @Vec3_Sub(ptr noundef nonnull %9, ptr noundef %55, ptr noundef nonnull %7) #9, !dbg !3082
  call void @Vec3_Cross(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %9) #9, !dbg !3083
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #9, !dbg !3084
  %56 = icmp eq i32 %42, 0, !dbg !3085
  br i1 %56, label %66, label %57, !dbg !3087

57:                                               ; preds = %51
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 68, !dbg !3088
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !3088
  %60 = load float, ptr %24, align 4, !dbg !3090
  %61 = fmul float %59, %60, !dbg !3091
  call void @Vec3_Scale(ptr noundef nonnull %10, ptr noundef nonnull %8, float noundef %61) #9, !dbg !3092
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 72, !dbg !3093
  %63 = load float, ptr addrspace(271) %62, align 8, !dbg !3093
  %64 = load float, ptr %24, align 4, !dbg !3094
  %65 = fmul float %63, %64, !dbg !3095
  call void @Vec3_Scale(ptr noundef nonnull %11, ptr noundef nonnull %8, float noundef %65) #9, !dbg !3096
  call void @Vec3_Add(ptr noundef nonnull %5, ptr noundef %55, ptr noundef nonnull %10) #9, !dbg !3097
  call void @Vec3_Sub(ptr noundef nonnull %25, ptr noundef %55, ptr noundef nonnull %11) #9, !dbg !3098
  br label %67, !dbg !3099

66:                                               ; preds = %51
  call void @Vec3_Copy(ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !3100
  call void @Vec3_Copy(ptr noundef nonnull %25, ptr noundef nonnull %26) #9, !dbg !3102
  br label %67

67:                                               ; preds = %66, %57
    #dbg_value(i32 0, !3026, !DIExpression(), !3032)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 68, !dbg !3103
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !3103
  %70 = load float, ptr %24, align 4, !dbg !3104
  %71 = fmul float %69, %70, !dbg !3105
  call void @Vec3_Scale(ptr noundef nonnull %10, ptr noundef nonnull %8, float noundef %71) #9, !dbg !3106
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 72, !dbg !3107
  %73 = load float, ptr addrspace(271) %72, align 8, !dbg !3107
  %74 = load float, ptr %24, align 4, !dbg !3108
  %75 = fmul float %73, %74, !dbg !3109
  call void @Vec3_Scale(ptr noundef nonnull %11, ptr noundef nonnull %8, float noundef %75) #9, !dbg !3110
  call void @Vec3_Add(ptr noundef nonnull %27, ptr noundef %53, ptr noundef nonnull %10) #9, !dbg !3111
  call void @Vec3_Sub(ptr noundef nonnull %28, ptr noundef %53, ptr noundef nonnull %11) #9, !dbg !3112
  call void @Vec3_Copy(ptr noundef nonnull %6, ptr noundef nonnull %27) #9, !dbg !3113
  call void @Vec3_Copy(ptr noundef nonnull %26, ptr noundef nonnull %28) #9, !dbg !3114
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 48, !dbg !3115
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !3116
  call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef %77) #9, !dbg !3117
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef %77) #9, !dbg !3118
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !3119
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !3120
  call void @Vec4_Copy(ptr noundef nonnull %30, ptr noundef %79) #9, !dbg !3121
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef %79) #9, !dbg !3122
    #dbg_value(i64 0, !3030, !DIExpression(), !3032)
  call void @ClipVtx_Set(ptr noundef nonnull %13, ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %12) #9, !dbg !3123
  call void @ClipVtx_Set(ptr noundef nonnull %32, ptr noundef nonnull %25, ptr noundef nonnull %37, ptr noundef nonnull %29) #9, !dbg !3126
  call void @ClipVtx_Set(ptr noundef nonnull %33, ptr noundef nonnull %27, ptr noundef nonnull %38, ptr noundef nonnull %30) #9, !dbg !3127
  %80 = load i8, ptr addrspace(271) %34, align 2, !dbg !3128
  %81 = zext i8 %80 to i32, !dbg !3129
  %82 = load i32, ptr %35, align 16, !dbg !3130
  %83 = lshr i32 %82, 4, !dbg !3131
  %84 = and i32 %83, 1, !dbg !3132
  %85 = load i64, ptr %36, align 16, !dbg !3133
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %13, i32 noundef %81, i32 noundef 0, i32 noundef 0, i32 noundef %84, i32 noundef 0, i64 noundef %85, float noundef 1.000000e+00) #9, !dbg !3134
    #dbg_value(i64 1, !3030, !DIExpression(), !3032)
  call void @ClipVtx_Set(ptr noundef nonnull %13, ptr noundef nonnull %25, ptr noundef nonnull %37, ptr noundef nonnull %29) #9, !dbg !3123
  call void @ClipVtx_Set(ptr noundef nonnull %32, ptr noundef nonnull %27, ptr noundef nonnull %38, ptr noundef nonnull %30) #9, !dbg !3126
  call void @ClipVtx_Set(ptr noundef nonnull %33, ptr noundef nonnull %28, ptr noundef nonnull %39, ptr noundef nonnull %31) #9, !dbg !3127
  %86 = load i8, ptr addrspace(271) %34, align 2, !dbg !3128
  %87 = zext i8 %86 to i32, !dbg !3129
  %88 = load i32, ptr %35, align 16, !dbg !3130
  %89 = lshr i32 %88, 4, !dbg !3131
  %90 = and i32 %89, 1, !dbg !3132
  %91 = load i64, ptr %36, align 16, !dbg !3133
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %13, i32 noundef %87, i32 noundef 0, i32 noundef 0, i32 noundef %90, i32 noundef 0, i64 noundef %91, float noundef 1.000000e+00) #9, !dbg !3134
    #dbg_value(i64 2, !3030, !DIExpression(), !3032)
  %92 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !3062
  br label %93, !dbg !3062

93:                                               ; preds = %67, %46
  %94 = phi ptr addrspace(271) [ %92, %67 ], [ %44, %46 ], !dbg !3062
  %95 = phi i32 [ 0, %67 ], [ %42, %46 ], !dbg !3032
    #dbg_value(i32 %95, !3026, !DIExpression(), !3032)
    #dbg_value(ptr addrspace(271) %43, !3027, !DIExpression(), !3032)
  %96 = icmp eq ptr addrspace(271) %94, null, !dbg !3135
  br i1 %96, label %97, label %40, !dbg !3136, !llvm.loop !3137

97:                                               ; preds = %40, %93, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !3140
  ret void, !dbg !3141
}

; Function Attrs: noimplicitfloat
declare !dbg !3142 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3145 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftChain_StartStrand(ptr noundef readonly captures(none) %0, ptr noundef initializes((96, 100)) %1) local_unnamed_addr #0 !dbg !3148 {
    #dbg_value(ptr %0, !3152, !DIExpression(), !3165)
    #dbg_value(ptr %1, !3153, !DIExpression(), !3165)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3166
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !3167
    #dbg_value(ptr addrspace(271) %4, !3154, !DIExpression(), !3165)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !3168
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3169
    #dbg_value(ptr addrspace(271) %6, !3155, !DIExpression(), !3165)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3170
    #dbg_value(ptr addrspace(271) %7, !3156, !DIExpression(), !3165)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !3171
  store ptr addrspace(271) null, ptr %8, align 16, !dbg !3172
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3728, !dbg !3173
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !3173
    #dbg_value(ptr %1, !2089, !DIExpression(), !3174)
    #dbg_value(i32 %10, !2090, !DIExpression(), !3174)
    #dbg_value(i32 0, !2091, !DIExpression(), !3174)
    #dbg_value(ptr addrspace(271) null, !2092, !DIExpression(), !3174)
    #dbg_value(i32 0, !2093, !DIExpression(), !3174)
  %11 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !3176
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !3177
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3178
    #dbg_value(i32 %13, !2094, !DIExpression(), !3174)
  br label %14, !dbg !3179

14:                                               ; preds = %51, %2
  %15 = phi ptr addrspace(271) [ %11, %2 ], [ %53, %51 ], !dbg !3180
  %16 = phi i32 [ 0, %2 ], [ %55, %51 ]
  %17 = phi i32 [ %13, %2 ], [ %57, %51 ]
  %18 = phi i32 [ 0, %2 ], [ %58, %51 ]
  %19 = phi ptr addrspace(271) [ null, %2 ], [ %54, %51 ]
    #dbg_value(i32 %16, !2091, !DIExpression(), !3174)
    #dbg_value(i32 %17, !2094, !DIExpression(), !3174)
    #dbg_value(i32 %18, !2093, !DIExpression(), !3174)
    #dbg_value(ptr addrspace(271) %19, !2092, !DIExpression(), !3174)
  %20 = mul i32 %17, 96, !dbg !3181
  %21 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !3182
  %22 = ptrtoint ptr addrspace(271) %21 to i32, !dbg !3183
  %23 = add i32 %20, %22, !dbg !3184
  %24 = inttoptr i32 %23 to ptr addrspace(271), !dbg !3185
    #dbg_value(ptr addrspace(271) %24, !2095, !DIExpression(), !3174)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !3186
  %26 = load i32, ptr addrspace(271) %25, align 16, !dbg !3186
  %27 = icmp eq i32 %26, 0, !dbg !3187
  br i1 %27, label %30, label %28, !dbg !3188

28:                                               ; preds = %14
  %29 = add nsw i32 %17, 1, !dbg !3189
  br label %51, !dbg !3188

30:                                               ; preds = %14
  %31 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3190
  %32 = tail call ptr @memset(ptr noundef %31, i32 noundef 0, i32 noundef 96) #9, !dbg !3191
  %33 = icmp eq ptr addrspace(271) %19, null, !dbg !3192
  br i1 %33, label %34, label %35, !dbg !3193

34:                                               ; preds = %30
  store ptr addrspace(271) %24, ptr %8, align 16, !dbg !3194
  br label %37, !dbg !3195

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 84, !dbg !3196
  store ptr addrspace(271) %24, ptr addrspace(271) %36, align 4, !dbg !3197
  br label %37

37:                                               ; preds = %35, %34
  %38 = add nsw i32 %17, 1, !dbg !3198
  %39 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !3199
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !3200
  store i32 %38, ptr addrspace(271) %40, align 4, !dbg !3201
    #dbg_value(ptr addrspace(271) %24, !2092, !DIExpression(), !3174)
  %41 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !3202
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !3203
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !3203
  %44 = icmp sgt i32 %43, 499, !dbg !3204
  br i1 %44, label %45, label %47, !dbg !3205

45:                                               ; preds = %37
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !3206
  %46 = load ptr addrspace(271), ptr @gEftChain, align 4, !dbg !3180
  br label %47, !dbg !3207

47:                                               ; preds = %45, %37
  %48 = phi ptr addrspace(271) [ %46, %45 ], [ %41, %37 ]
  %49 = add nsw i32 %16, 1, !dbg !3208
    #dbg_value(i32 %49, !2091, !DIExpression(), !3174)
  %50 = icmp slt i32 %49, %10, !dbg !3209
  br i1 %50, label %51, label %60, !dbg !3210

51:                                               ; preds = %47, %28
  %52 = phi i32 [ %29, %28 ], [ %38, %47 ], !dbg !3189
  %53 = phi ptr addrspace(271) [ %15, %28 ], [ %48, %47 ]
  %54 = phi ptr addrspace(271) [ %19, %28 ], [ %24, %47 ], !dbg !3174
  %55 = phi i32 [ %16, %28 ], [ %49, %47 ], !dbg !3174
    #dbg_value(i32 %55, !2091, !DIExpression(), !3174)
    #dbg_value(ptr addrspace(271) %54, !2092, !DIExpression(), !3174)
    #dbg_value(i32 %52, !2094, !DIExpression(), !3174)
  %56 = icmp sgt i32 %17, 498, !dbg !3211
  %57 = select i1 %56, i32 0, i32 %52, !dbg !3212
    #dbg_value(i32 %57, !2094, !DIExpression(), !3174)
  %58 = add nuw nsw i32 %18, 1, !dbg !3213
    #dbg_value(i32 %58, !2093, !DIExpression(), !3174)
  %59 = icmp eq i32 %58, 500, !dbg !3214
  br i1 %59, label %60, label %14, !dbg !3215, !llvm.loop !3216

60:                                               ; preds = %47, %51
  %61 = phi i32 [ %49, %47 ], [ %55, %51 ], !dbg !3174
    #dbg_value(i32 %61, !2091, !DIExpression(), !3174)
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !3219
  store i32 %61, ptr %62, align 4, !dbg !3220
  %63 = icmp slt i32 %61, 3, !dbg !3221
  br i1 %63, label %64, label %75, !dbg !3223

64:                                               ; preds = %60
    #dbg_value(ptr %1, !2158, !DIExpression(), !3224)
  %65 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3227
    #dbg_value(ptr addrspace(271) %65, !2159, !DIExpression(), !3224)
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !3228
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !3229
  br i1 %67, label %74, label %68, !dbg !3230

68:                                               ; preds = %64, %68
  %69 = phi ptr addrspace(271) [ %72, %68 ], [ %66, %64 ]
    #dbg_value(ptr addrspace(271) %69, !2161, !DIExpression(), !3224)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 84, !dbg !3231
    #dbg_value(ptr addrspace(271) %70, !2159, !DIExpression(), !3224)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !3232
  store i32 0, ptr addrspace(271) %71, align 16, !dbg !3233
  %72 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !3228
  %73 = icmp eq ptr addrspace(271) %72, null, !dbg !3234
  br i1 %73, label %74, label %68, !dbg !3235, !llvm.loop !3236

74:                                               ; preds = %68, %64
  store ptr addrspace(271) null, ptr %8, align 16, !dbg !3239
  br label %336, !dbg !3240

75:                                               ; preds = %60
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !3241
  %77 = load i32, ptr %76, align 8, !dbg !3242
  %78 = or i32 %77, 1, !dbg !3243
  store i32 %78, ptr %76, align 8, !dbg !3244
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 196, !dbg !3245
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !3245
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !3246
  %82 = load float, ptr addrspace(271) %81, align 8, !dbg !3246
  %83 = tail call i32 @Port_Rand() #9, !dbg !3247
  %84 = sitofp i32 %83 to float, !dbg !3248
  %85 = fdiv float %84, 0x41DFFFFFE0000000, !dbg !3249
  %86 = fmul float %82, %85, !dbg !3250
  %87 = fadd float %80, %86, !dbg !3251
    #dbg_value(float %87, !3158, !DIExpression(), !3165)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !3252
  store float 0.000000e+00, ptr %88, align 16, !dbg !3253
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !3254
  store float %87, ptr %89, align 4, !dbg !3255
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !3256
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !3256
  %92 = fmul float %91, %87, !dbg !3257
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !3258
  store float %92, ptr %93, align 4, !dbg !3259
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !3260
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !3260
  %96 = fmul float %87, %95, !dbg !3261
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !3262
  store float %96, ptr %97, align 16, !dbg !3263
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 308, !dbg !3264
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !3264
  %100 = fsub float %87, %99, !dbg !3265
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !3266
  store float %100, ptr %101, align 4, !dbg !3267
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !3268
  %103 = load float, ptr addrspace(271) %102, align 16, !dbg !3268
  %104 = fcmp ugt float %103, 0.000000e+00, !dbg !3270
  br i1 %104, label %108, label %105, !dbg !3271

105:                                              ; preds = %75
  %106 = load i32, ptr %76, align 8, !dbg !3272
  %107 = or i32 %106, 4, !dbg !3274
  store i32 %107, ptr %76, align 8, !dbg !3275
  br label %114, !dbg !3276

108:                                              ; preds = %75
  %109 = load i32, ptr %62, align 4, !dbg !3277
  %110 = sitofp i32 %109 to float, !dbg !3279
  %111 = fdiv float %110, %103, !dbg !3280
    #dbg_value(float %111, !3157, !DIExpression(), !3165)
  %112 = fsub float %87, %111, !dbg !3281
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !3282
  store float %112, ptr %113, align 8, !dbg !3283
  br label %114

114:                                              ; preds = %108, %105
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !3284
  store float 0.000000e+00, ptr %115, align 4, !dbg !3285
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !3286
  store float 1.000000e+00, ptr %116, align 4, !dbg !3287
  %117 = tail call i32 @Port_Rand() #9, !dbg !3288
  %118 = sitofp i32 %117 to float, !dbg !3289
  %119 = fdiv float %118, 0x41DFFFFFE0000000, !dbg !3290
    #dbg_value(float %119, !3157, !DIExpression(), !3165)
  %120 = load float, ptr addrspace(271) %7, align 16, !dbg !3291
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3292
  %122 = load float, ptr addrspace(271) %121, align 16, !dbg !3293
  %123 = fmul float %122, %119, !dbg !3294
  %124 = fadd float %120, %123, !dbg !3295
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !3296
  store float %124, ptr %125, align 16, !dbg !3297
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !3298
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !3298
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !3299
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !3299
  %130 = fmul float %119, %129, !dbg !3300
  %131 = fadd float %127, %130, !dbg !3301
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !3302
  store float %131, ptr %132, align 4, !dbg !3303
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !3304
  %134 = load float, ptr addrspace(271) %133, align 8, !dbg !3304
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !3305
  %136 = load float, ptr addrspace(271) %135, align 8, !dbg !3305
  %137 = fmul float %119, %136, !dbg !3306
  %138 = fadd float %134, %137, !dbg !3307
  %139 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !3308
  store float %138, ptr %139, align 8, !dbg !3309
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !3310
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !3310
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !3311
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !3311
  %144 = fmul float %119, %143, !dbg !3312
  %145 = fadd float %141, %144, !dbg !3313
  %146 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !3314
  store float %145, ptr %146, align 4, !dbg !3315
  %147 = tail call i32 @Port_Rand() #9, !dbg !3316
  %148 = sitofp i32 %147 to float, !dbg !3317
  %149 = fdiv float %148, 0x41DFFFFFE0000000, !dbg !3318
    #dbg_value(float %149, !3157, !DIExpression(), !3165)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !3319
  %151 = load float, ptr addrspace(271) %150, align 16, !dbg !3320
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !3321
  %153 = load float, ptr addrspace(271) %152, align 16, !dbg !3322
  %154 = fmul float %153, %149, !dbg !3323
  %155 = fadd float %151, %154, !dbg !3324
  %156 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !3325
  store float %155, ptr %156, align 16, !dbg !3326
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !3327
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !3327
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !3328
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !3328
  %161 = fmul float %149, %160, !dbg !3329
  %162 = fadd float %158, %161, !dbg !3330
  %163 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !3331
  store float %162, ptr %163, align 4, !dbg !3332
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !3333
  %165 = load float, ptr addrspace(271) %164, align 8, !dbg !3333
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !3334
  %167 = load float, ptr addrspace(271) %166, align 8, !dbg !3334
  %168 = fmul float %149, %167, !dbg !3335
  %169 = fadd float %165, %168, !dbg !3336
  %170 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !3337
  store float %169, ptr %170, align 8, !dbg !3338
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !3339
  %172 = load float, ptr addrspace(271) %171, align 4, !dbg !3339
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 124, !dbg !3340
  %174 = load float, ptr addrspace(271) %173, align 4, !dbg !3340
  %175 = fmul float %149, %174, !dbg !3341
  %176 = fadd float %172, %175, !dbg !3342
  %177 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !3343
  store float %176, ptr %177, align 4, !dbg !3344
  tail call void @Vec4_Sub(ptr noundef nonnull %156, ptr noundef nonnull %156, ptr noundef nonnull %125) #9, !dbg !3345
  %178 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3346
  tail call void @Vec4_Copy(ptr noundef nonnull %178, ptr noundef nonnull %125) #9, !dbg !3347
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3348
  %180 = load i8, ptr addrspace(271) %179, align 4, !dbg !3348
  %181 = icmp eq i8 %180, 2, !dbg !3349
  br i1 %181, label %182, label %209, !dbg !3350

182:                                              ; preds = %114
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !3351
  %184 = load float, ptr addrspace(271) %183, align 16, !dbg !3351
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !3352
  %186 = load float, ptr addrspace(271) %185, align 4, !dbg !3352
  %187 = tail call i32 @Port_Rand() #9, !dbg !3353
  %188 = sitofp i32 %187 to float, !dbg !3354
  %189 = fdiv float %188, 0x41DFFFFFE0000000, !dbg !3355
  %190 = fmul float %186, %189, !dbg !3356
  %191 = fadd float %184, %190, !dbg !3357
    #dbg_value(float %191, !3161, !DIExpression(), !3358)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !3359
  %193 = load float, ptr addrspace(271) %192, align 16, !dbg !3359
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !3360
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !3360
  %196 = tail call i32 @Port_Rand() #9, !dbg !3361
  %197 = sitofp i32 %196 to float, !dbg !3362
  %198 = fdiv float %197, 0x41DFFFFFE0000000, !dbg !3363
  %199 = fmul float %195, %198, !dbg !3364
  %200 = fadd float %193, %199, !dbg !3365
    #dbg_value(float %200, !3164, !DIExpression(), !3358)
  %201 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !3366
  store float %191, ptr %201, align 8, !dbg !3367
  %202 = tail call float @EftMath_WrapAngle(float noundef %191) #9, !dbg !3368
  store float %202, ptr %201, align 8, !dbg !3369
  %203 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !3370
  store float 0.000000e+00, ptr %203, align 4, !dbg !3371
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3804, !dbg !3372
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !3373
  %206 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !3374
  store float %205, ptr %206, align 16, !dbg !3375
  %207 = fadd float %200, %205, !dbg !3376
  store float %207, ptr addrspace(271) %204, align 4, !dbg !3377
  %208 = tail call float @EftMath_WrapAngle(float noundef %207) #9, !dbg !3378
  store float %208, ptr addrspace(271) %204, align 4, !dbg !3379
  br label %224, !dbg !3380

209:                                              ; preds = %114
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3772, !dbg !3381
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3724, !dbg !3383
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !3383
  %213 = getelementptr inbounds float, ptr addrspace(271) %210, i32 %212, !dbg !3384
  %214 = load float, ptr addrspace(271) %213, align 4, !dbg !3385
  %215 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !3386
  store float %214, ptr %215, align 8, !dbg !3387
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3788, !dbg !3388
  %217 = load i32, ptr addrspace(271) %211, align 4, !dbg !3389
  %218 = getelementptr inbounds float, ptr addrspace(271) %216, i32 %217, !dbg !3390
  %219 = load float, ptr addrspace(271) %218, align 4, !dbg !3391
  %220 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !3392
  store float %219, ptr %220, align 4, !dbg !3393
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3804, !dbg !3394
  %222 = load float, ptr addrspace(271) %221, align 4, !dbg !3395
  %223 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !3396
  store float %222, ptr %223, align 16, !dbg !3397
  br label %224

224:                                              ; preds = %209, %182
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3724, !dbg !3398
  %226 = load i32, ptr addrspace(271) %225, align 4, !dbg !3398
  %227 = and i32 %226, 1, !dbg !3400
  %228 = icmp eq i32 %227, 0, !dbg !3401
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 272, !dbg !3402
  %230 = load float, ptr addrspace(271) %229, align 16, !dbg !3402
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !3402
  %232 = load float, ptr addrspace(271) %231, align 4, !dbg !3402
  %233 = tail call i32 @Port_Rand() #9, !dbg !3402
  %234 = sitofp i32 %233 to float, !dbg !3402
  %235 = fdiv float %234, 0x41DFFFFFE0000000, !dbg !3402
  %236 = fmul float %232, %235, !dbg !3402
  %237 = fadd float %230, %236, !dbg !3402
  br i1 %228, label %238, label %249, !dbg !3403

238:                                              ; preds = %224
  %239 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !3404
  store float %237, ptr %239, align 4, !dbg !3406
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !3407
  %241 = load float, ptr addrspace(271) %240, align 8, !dbg !3407
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 284, !dbg !3408
  %243 = load float, ptr addrspace(271) %242, align 4, !dbg !3408
  %244 = tail call i32 @Port_Rand() #9, !dbg !3409
  %245 = sitofp i32 %244 to float, !dbg !3410
  %246 = fdiv float %245, 0x41DFFFFFE0000000, !dbg !3411
  %247 = fmul float %243, %246, !dbg !3412
  %248 = fadd float %241, %247, !dbg !3413
  br label %262, !dbg !3414

249:                                              ; preds = %224
  %250 = fneg float %237, !dbg !3415
  %251 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !3417
  store float %250, ptr %251, align 4, !dbg !3418
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !3419
  %253 = load float, ptr addrspace(271) %252, align 8, !dbg !3419
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 284, !dbg !3420
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !3420
  %256 = tail call i32 @Port_Rand() #9, !dbg !3421
  %257 = sitofp i32 %256 to float, !dbg !3422
  %258 = fdiv float %257, 0x41DFFFFFE0000000, !dbg !3423
  %259 = fmul float %255, %258, !dbg !3424
  %260 = fadd float %253, %259, !dbg !3425
  %261 = fneg float %260, !dbg !3426
  br label %262

262:                                              ; preds = %249, %238
  %263 = phi float [ %248, %238 ], [ %261, %249 ], !dbg !3402
  %264 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !3402
  store float %263, ptr %264, align 8, !dbg !3402
  tail call void @EftChain_InitStrand(ptr noundef %0, ptr noundef nonnull %1) #10, !dbg !3427
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !3428
  %266 = load float, ptr addrspace(271) %265, align 16, !dbg !3428
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 292, !dbg !3429
  %268 = load float, ptr addrspace(271) %267, align 4, !dbg !3429
  %269 = tail call i32 @Port_Rand() #9, !dbg !3430
  %270 = sitofp i32 %269 to float, !dbg !3431
  %271 = fdiv float %270, 0x41DFFFFFE0000000, !dbg !3432
  %272 = fmul float %268, %271, !dbg !3433
  %273 = fadd float %266, %272, !dbg !3434
    #dbg_value(float %273, !3159, !DIExpression(), !3165)
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !3435
  %275 = load float, ptr addrspace(271) %274, align 8, !dbg !3435
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !3436
  %277 = load float, ptr addrspace(271) %276, align 4, !dbg !3436
  %278 = tail call i32 @Port_Rand() #9, !dbg !3437
  %279 = sitofp i32 %278 to float, !dbg !3438
  %280 = fdiv float %279, 0x41DFFFFFE0000000, !dbg !3439
  %281 = fmul float %277, %280, !dbg !3440
  %282 = fadd float %275, %281, !dbg !3441
    #dbg_value(float %282, !3160, !DIExpression(), !3165)
  %283 = load i32, ptr addrspace(271) %225, align 4, !dbg !3442
  %284 = and i32 %283, 1, !dbg !3444
  %285 = icmp eq i32 %284, 0, !dbg !3445
  %286 = fneg float %273, !dbg !3446
  %287 = fneg float %282, !dbg !3446
  %288 = select i1 %285, float %273, float %286, !dbg !3446
  %289 = select i1 %285, float %282, float %287, !dbg !3446
  %290 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !3447
  store float %288, ptr %290, align 4, !dbg !3447
  %291 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !3447
  store float %289, ptr %291, align 16, !dbg !3447
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !3448
  %293 = load float, ptr addrspace(271) %292, align 8, !dbg !3448
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 268, !dbg !3449
  %295 = load float, ptr addrspace(271) %294, align 4, !dbg !3449
  %296 = tail call i32 @Port_Rand() #9, !dbg !3450
  %297 = sitofp i32 %296 to float, !dbg !3451
  %298 = fdiv float %297, 0x41DFFFFFE0000000, !dbg !3452
  %299 = fmul float %295, %298, !dbg !3453
  %300 = fadd float %293, %299, !dbg !3454
    #dbg_value(float %300, !3157, !DIExpression(), !3165)
  %301 = load float, ptr %290, align 4, !dbg !3455
  %302 = fmul float %301, %300, !dbg !3456
  store float %302, ptr %290, align 4, !dbg !3457
  %303 = load float, ptr %291, align 16, !dbg !3458
  %304 = fmul float %303, %300, !dbg !3459
  store float %304, ptr %291, align 16, !dbg !3460
  %305 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3461
  tail call void @Vec3_Scale(ptr noundef nonnull %305, ptr noundef nonnull %305, float noundef %300) #9, !dbg !3462
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5, !dbg !3463
  %307 = load i8, ptr addrspace(271) %306, align 1, !dbg !3464
  switch i8 %307, label %315 [
    i8 0, label %312
    i8 1, label %308
  ], !dbg !3465

308:                                              ; preds = %262
  %309 = tail call i32 @Port_Rand() #9, !dbg !3466
  %310 = and i32 %309, 1, !dbg !3469
  %311 = icmp eq i32 %310, 0, !dbg !3470
  br i1 %311, label %312, label %315, !dbg !3471

312:                                              ; preds = %308, %262
  %313 = load i32, ptr %76, align 8, !dbg !3472
  %314 = or i32 %313, 256, !dbg !3472
  store i32 %314, ptr %76, align 8, !dbg !3472
  br label %315, !dbg !3473

315:                                              ; preds = %312, %308, %262
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 304, !dbg !3473
  %317 = load float, ptr addrspace(271) %316, align 16, !dbg !3474
  %318 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !3475
  store float %317, ptr %318, align 8, !dbg !3476
  %319 = fcmp ugt float %317, 0.000000e+00, !dbg !3477
  br i1 %319, label %323, label %320, !dbg !3479

320:                                              ; preds = %315
  %321 = load i32, ptr %76, align 8, !dbg !3480
  %322 = or i32 %321, 16, !dbg !3482
  store i32 %322, ptr %76, align 8, !dbg !3483
  br label %323, !dbg !3484

323:                                              ; preds = %320, %315
  %324 = load float, ptr addrspace(271) %98, align 4, !dbg !3485
  %325 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !3486
  store float %324, ptr %325, align 4, !dbg !3487
  %326 = fcmp ugt float %324, 0.000000e+00, !dbg !3488
  br i1 %326, label %330, label %327, !dbg !3490

327:                                              ; preds = %323
  %328 = load i32, ptr %76, align 8, !dbg !3491
  %329 = or i32 %328, 32, !dbg !3493
  store i32 %329, ptr %76, align 8, !dbg !3494
  br label %332, !dbg !3495

330:                                              ; preds = %323
  %331 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !3496
  store float %324, ptr %331, align 4, !dbg !3498
  br label %332

332:                                              ; preds = %330, %327
  tail call void @Vec3_Scale(ptr noundef nonnull %305, ptr noundef nonnull %305, float noundef 1.000000e+00) #9, !dbg !3499
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3720, !dbg !3500
  %334 = load i32, ptr addrspace(271) %333, align 8, !dbg !3501
  %335 = add nsw i32 %334, 1, !dbg !3502
  store i32 %335, ptr addrspace(271) %333, align 8, !dbg !3503
  br label %336, !dbg !3504

336:                                              ; preds = %332, %74
  %337 = phi i32 [ 0, %74 ], [ 1, %332 ], !dbg !3165
  ret i32 %337, !dbg !3505
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_UpdateStrands(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3506 {
    #dbg_value(ptr %0, !3508, !DIExpression(), !3518)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3519
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3520
    #dbg_value(ptr addrspace(271) %3, !3509, !DIExpression(), !3518)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3521
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3522
    #dbg_value(ptr addrspace(271) %5, !3510, !DIExpression(), !3518)
    #dbg_value(ptr addrspace(271) %3, !3511, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !3518)
    #dbg_value(i32 0, !3514, !DIExpression(), !3518)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3720
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 188
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 216
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 220
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 140
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 136
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148
  br label %22, !dbg !3523

22:                                               ; preds = %1, %277
  %23 = phi i32 [ 0, %1 ], [ %278, %277 ]
    #dbg_value(i32 %23, !3514, !DIExpression(), !3518)
  %24 = getelementptr inbounds nuw %struct.EftArcChain, ptr addrspace(271) %6, i32 %23, !dbg !3524
    #dbg_value(ptr addrspace(271) %24, !3512, !DIExpression(), !3518)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 104, !dbg !3527
  %26 = load i32, ptr addrspace(271) %25, align 8, !dbg !3527
  %27 = and i32 %26, 1, !dbg !3529
  %28 = icmp eq i32 %27, 0, !dbg !3530
  br i1 %28, label %277, label %29, !dbg !3531

29:                                               ; preds = %22
  %30 = and i32 %26, 8, !dbg !3532
  %31 = icmp eq i32 %30, 0, !dbg !3535
  br i1 %31, label %32, label %262, !dbg !3536

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 112, !dbg !3537
  %34 = load float, ptr addrspace(271) %33, align 16, !dbg !3537
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 116, !dbg !3539
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !3539
  %37 = fdiv float %34, %36, !dbg !3540
    #dbg_value(float %37, !3515, !DIExpression(), !3518)
  %38 = fcmp ogt float %37, 1.000000e+00, !dbg !3541
  %39 = select i1 %38, float 1.000000e+00, float %37, !dbg !3543
    #dbg_value(float %39, !3515, !DIExpression(), !3518)
  %40 = and i32 %26, 64, !dbg !3544
  %41 = icmp eq i32 %40, 0, !dbg !3546
  br i1 %41, label %42, label %48, !dbg !3547

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 124, !dbg !3548
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !3548
  %45 = fcmp ugt float %44, %34, !dbg !3549
  br i1 %45, label %48, label %46, !dbg !3550

46:                                               ; preds = %42
  %47 = or disjoint i32 %26, 64, !dbg !3551
  store i32 %47, ptr addrspace(271) %25, align 8, !dbg !3553
  br label %48, !dbg !3554

48:                                               ; preds = %46, %42, %32
  %49 = phi i32 [ %47, %46 ], [ %26, %42 ], [ %26, %32 ], !dbg !3555
  %50 = and i32 %49, 2, !dbg !3557
  %51 = icmp eq i32 %50, 0, !dbg !3558
  br i1 %51, label %52, label %63, !dbg !3559

52:                                               ; preds = %48
  %53 = load float, ptr addrspace(271) %8, align 4, !dbg !3560
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 108, !dbg !3562
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !3563
  %56 = fadd float %53, %55, !dbg !3564
  store float %56, ptr addrspace(271) %54, align 4, !dbg !3565
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 100, !dbg !3566
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !3566
  %59 = sitofp i32 %58 to float, !dbg !3568
  %60 = fcmp ult float %56, %59, !dbg !3569
  br i1 %60, label %63, label %61, !dbg !3570

61:                                               ; preds = %52
  store float %59, ptr addrspace(271) %54, align 4, !dbg !3571
  %62 = or disjoint i32 %49, 2, !dbg !3573
  store i32 %62, ptr addrspace(271) %25, align 8, !dbg !3574
  br label %63, !dbg !3575

63:                                               ; preds = %52, %61, %48
  %64 = phi i32 [ %49, %52 ], [ %62, %61 ], [ %49, %48 ], !dbg !3576
  %65 = and i32 %64, 4, !dbg !3578
  %66 = icmp eq i32 %65, 0, !dbg !3579
  br i1 %66, label %67, label %79, !dbg !3580

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 120, !dbg !3581
  %69 = load float, ptr addrspace(271) %68, align 8, !dbg !3581
  %70 = fcmp ugt float %69, %34, !dbg !3582
  br i1 %70, label %79, label %71, !dbg !3583

71:                                               ; preds = %67
  %72 = load float, ptr addrspace(271) %9, align 16, !dbg !3584
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 108, !dbg !3586
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !3587
  %75 = fsub float %74, %72, !dbg !3588
  store float %75, ptr addrspace(271) %73, align 4, !dbg !3589
  %76 = fcmp ugt float %75, 0.000000e+00, !dbg !3590
  br i1 %76, label %79, label %77, !dbg !3592

77:                                               ; preds = %71
  store float 0.000000e+00, ptr addrspace(271) %73, align 4, !dbg !3593
  %78 = or disjoint i32 %64, 4, !dbg !3595
  store i32 %78, ptr addrspace(271) %25, align 8, !dbg !3596
  br label %79, !dbg !3597

79:                                               ; preds = %71, %77, %67, %63
  %80 = phi i32 [ %64, %71 ], [ %78, %77 ], [ %64, %67 ], [ %64, %63 ], !dbg !3598
  %81 = and i32 %80, 128, !dbg !3600
  %82 = icmp eq i32 %81, 0, !dbg !3601
  br i1 %82, label %83, label %93, !dbg !3602

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 128, !dbg !3603
  %85 = load float, ptr addrspace(271) %84, align 16, !dbg !3603
  %86 = fcmp ugt float %85, %34, !dbg !3606
  br i1 %86, label %96, label %87, !dbg !3607

87:                                               ; preds = %83
  %88 = load float, ptr addrspace(271) %10, align 8, !dbg !3608
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 164, !dbg !3610
  store float %88, ptr addrspace(271) %89, align 4, !dbg !3611
  %90 = load float, ptr addrspace(271) %11, align 4, !dbg !3612
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 168, !dbg !3613
  store float %90, ptr addrspace(271) %91, align 8, !dbg !3614
  %92 = or disjoint i32 %80, 128, !dbg !3615
  store i32 %92, ptr addrspace(271) %25, align 8, !dbg !3616
  br label %96, !dbg !3617

93:                                               ; preds = %79
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 164, !dbg !3618
  store float 1.000000e+00, ptr addrspace(271) %94, align 4, !dbg !3620
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 168, !dbg !3621
  store float 1.000000e+00, ptr addrspace(271) %95, align 8, !dbg !3622
  br label %96

96:                                               ; preds = %83, %87, %93
  %97 = phi i32 [ %80, %83 ], [ %92, %87 ], [ %80, %93 ]
  %98 = load i32, ptr addrspace(271) %5, align 16, !dbg !3623
  %99 = and i32 %98, 4, !dbg !3625
  %100 = icmp eq i32 %99, 0, !dbg !3626
  br i1 %100, label %129, label %101, !dbg !3627

101:                                              ; preds = %96
  %102 = load float, ptr addrspace(271) %12, align 16, !dbg !3628
  %103 = fcmp ogt float %102, 0.000000e+00, !dbg !3629
  br i1 %103, label %104, label %129, !dbg !3630

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 192, !dbg !3631
  %106 = load float, ptr addrspace(271) %105, align 16, !dbg !3631
  %107 = fdiv float %106, %102, !dbg !3633
    #dbg_value(float %107, !3516, !DIExpression(), !3518)
  %108 = load float, ptr addrspace(271) %13, align 8, !dbg !3634
  %109 = load float, ptr addrspace(271) %14, align 4, !dbg !3635
  %110 = fmul float %107, %109, !dbg !3636
  %111 = fadd float %108, %110, !dbg !3637
    #dbg_value(float %111, !3517, !DIExpression(), !3518)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 164, !dbg !3638
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !3639
  %114 = fmul float %113, %111, !dbg !3640
  store float %114, ptr addrspace(271) %112, align 4, !dbg !3641
  %115 = and i32 %97, 1024, !dbg !3642
  %116 = icmp eq i32 %115, 0, !dbg !3644
  br i1 %116, label %117, label %122, !dbg !3645

117:                                              ; preds = %104
  %118 = fadd float %106, 1.000000e+00, !dbg !3646
  store float %118, ptr addrspace(271) %105, align 16, !dbg !3648
  %119 = fcmp ugt float %102, %118, !dbg !3649
  br i1 %119, label %129, label %120, !dbg !3651

120:                                              ; preds = %117
  store float %102, ptr addrspace(271) %105, align 16, !dbg !3652
  %121 = or disjoint i32 %97, 1024, !dbg !3654
  br label %127, !dbg !3655

122:                                              ; preds = %104
  %123 = fadd float %106, -1.000000e+00, !dbg !3656
  store float %123, ptr addrspace(271) %105, align 16, !dbg !3658
  %124 = fcmp ugt float %123, 0.000000e+00, !dbg !3659
  br i1 %124, label %129, label %125, !dbg !3661

125:                                              ; preds = %122
  store float 0.000000e+00, ptr addrspace(271) %105, align 16, !dbg !3662
  %126 = and i32 %97, -1025, !dbg !3664
  br label %127, !dbg !3665

127:                                              ; preds = %125, %120
  %128 = phi i32 [ %121, %120 ], [ %126, %125 ]
  store i32 %128, ptr addrspace(271) %25, align 8, !dbg !3666
  br label %129, !dbg !3667

129:                                              ; preds = %127, %117, %122, %101, %96
  %130 = phi i32 [ %97, %101 ], [ %97, %117 ], [ %97, %96 ], [ %97, %122 ], [ %128, %127 ], !dbg !3669
  %131 = and i32 %130, 256, !dbg !3667
  %132 = icmp eq i32 %131, 0, !dbg !3670
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !3671
  %134 = addrspacecast ptr addrspace(271) %133 to ptr, !dbg !3671
  br i1 %132, label %140, label %135, !dbg !3672

135:                                              ; preds = %129
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 80, !dbg !3673
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !3675
  tail call void @Vec4_Scale(ptr noundef %134, ptr noundef %137, float noundef %39) #9, !dbg !3676
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !3677
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !3678
  tail call void @Vec4_Add(ptr noundef %134, ptr noundef %134, ptr noundef %139) #9, !dbg !3679
  br label %143, !dbg !3680

140:                                              ; preds = %129
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !3681
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !3683
  tail call void @Vec4_Copy(ptr noundef %134, ptr noundef %142) #9, !dbg !3684
  br label %143

143:                                              ; preds = %140, %135
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !3685
  tail call void @Vec4_Clamp(ptr noundef %134, ptr noundef %134, float noundef 0.000000e+00, float noundef 2.550000e+02) #9, !dbg !3686
  %145 = load i32, ptr addrspace(271) %25, align 8, !dbg !3687
  %146 = and i32 %145, 16, !dbg !3689
  %147 = icmp eq i32 %146, 0, !dbg !3690
  br i1 %147, label %148, label %162, !dbg !3691

148:                                              ; preds = %143
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 176, !dbg !3692
  %150 = load float, ptr addrspace(271) %149, align 16, !dbg !3692
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 184, !dbg !3694
  %152 = load float, ptr addrspace(271) %151, align 8, !dbg !3694
    #dbg_value(float poison, !3516, !DIExpression(), !3518)
  %153 = fadd float %150, 1.000000e+00, !dbg !3695
  store float %153, ptr addrspace(271) %149, align 16, !dbg !3696
  %154 = fcmp ugt float %152, %153, !dbg !3697
  br i1 %154, label %157, label %155, !dbg !3699

155:                                              ; preds = %148
  %156 = or disjoint i32 %145, 16, !dbg !3700
  store i32 %156, ptr addrspace(271) %25, align 8, !dbg !3702
  br label %162, !dbg !3703

157:                                              ; preds = %148
  %158 = fdiv float %150, %152, !dbg !3704
    #dbg_value(float %158, !3516, !DIExpression(), !3518)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !3705
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !3707
  %161 = fmul float %158, %160, !dbg !3708
  store float %161, ptr addrspace(271) %159, align 4, !dbg !3709
  br label %162

162:                                              ; preds = %155, %157, %143
  %163 = phi i32 [ %156, %155 ], [ %145, %157 ], [ %145, %143 ]
  %164 = load float, ptr addrspace(271) %33, align 16, !dbg !3710
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 132, !dbg !3712
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !3712
  %167 = fcmp ult float %164, %166, !dbg !3713
  br i1 %167, label %188, label %168, !dbg !3714

168:                                              ; preds = %162
  %169 = and i32 %163, 32, !dbg !3715
  %170 = icmp eq i32 %169, 0, !dbg !3718
  br i1 %170, label %171, label %186, !dbg !3719

171:                                              ; preds = %168
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 180, !dbg !3720
  %173 = load float, ptr addrspace(271) %172, align 4, !dbg !3720
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 188, !dbg !3722
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !3722
    #dbg_value(float poison, !3516, !DIExpression(), !3518)
  %176 = fadd float %173, -1.000000e+00, !dbg !3723
  store float %176, ptr addrspace(271) %172, align 4, !dbg !3724
  %177 = fcmp ugt float %176, 0.000000e+00, !dbg !3725
  br i1 %177, label %178, label %183, !dbg !3727

178:                                              ; preds = %171
  %179 = fdiv float %173, %175, !dbg !3728
    #dbg_value(float %179, !3516, !DIExpression(), !3518)
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !3729
  %181 = load float, ptr addrspace(271) %180, align 4, !dbg !3731
  %182 = fmul float %179, %181, !dbg !3732
  store float %182, ptr addrspace(271) %180, align 4, !dbg !3733
  br label %188, !dbg !3734

183:                                              ; preds = %171
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !3735
  store float 0.000000e+00, ptr addrspace(271) %184, align 4, !dbg !3737
  %185 = or disjoint i32 %163, 32, !dbg !3738
  store i32 %185, ptr addrspace(271) %25, align 8, !dbg !3739
  br label %188

186:                                              ; preds = %168
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !3740
  store float 0.000000e+00, ptr addrspace(271) %187, align 4, !dbg !3742
  br label %188

188:                                              ; preds = %186, %183, %178, %162
  %189 = phi i32 [ %163, %186 ], [ %185, %183 ], [ %163, %178 ], [ %163, %162 ]
  %190 = load i32, ptr addrspace(271) %5, align 16, !dbg !3743
  %191 = and i32 %190, 8, !dbg !3745
  %192 = icmp eq i32 %191, 0, !dbg !3746
  br i1 %192, label %232, label %193, !dbg !3747

193:                                              ; preds = %188
  %194 = load float, ptr addrspace(271) %15, align 8, !dbg !3748
  %195 = fcmp ogt float %194, 0.000000e+00, !dbg !3749
  br i1 %195, label %196, label %232, !dbg !3750

196:                                              ; preds = %193
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 196, !dbg !3751
  %198 = load float, ptr addrspace(271) %197, align 4, !dbg !3751
  %199 = fdiv float %198, %194, !dbg !3753
    #dbg_value(float %199, !3516, !DIExpression(), !3518)
  %200 = load float, ptr addrspace(271) %16, align 16, !dbg !3754
  %201 = load float, ptr addrspace(271) %17, align 4, !dbg !3755
  %202 = fmul float %199, %201, !dbg !3756
  %203 = fadd float %200, %202, !dbg !3757
    #dbg_value(float %203, !3517, !DIExpression(), !3518)
  %204 = load float, ptr addrspace(271) %144, align 16, !dbg !3758
  %205 = fmul float %204, %203, !dbg !3759
  store float %205, ptr addrspace(271) %144, align 16, !dbg !3760
  %206 = load float, ptr addrspace(271) %18, align 4, !dbg !3761
  %207 = load float, ptr addrspace(271) %19, align 16, !dbg !3762
  %208 = fmul float %199, %207, !dbg !3763
  %209 = fadd float %206, %208, !dbg !3764
    #dbg_value(float %209, !3517, !DIExpression(), !3518)
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 52, !dbg !3765
  %211 = load float, ptr addrspace(271) %210, align 4, !dbg !3766
  %212 = fmul float %211, %209, !dbg !3767
  store float %212, ptr addrspace(271) %210, align 4, !dbg !3768
  %213 = load float, ptr addrspace(271) %20, align 8, !dbg !3769
  %214 = load float, ptr addrspace(271) %21, align 4, !dbg !3770
  %215 = fmul float %199, %214, !dbg !3771
  %216 = fadd float %213, %215, !dbg !3772
    #dbg_value(float %216, !3517, !DIExpression(), !3518)
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 56, !dbg !3773
  %218 = load float, ptr addrspace(271) %217, align 8, !dbg !3774
  %219 = fmul float %218, %216, !dbg !3775
  store float %219, ptr addrspace(271) %217, align 8, !dbg !3776
  %220 = and i32 %189, 512, !dbg !3777
  %221 = icmp eq i32 %220, 0, !dbg !3779
  br i1 %221, label %222, label %227, !dbg !3780

222:                                              ; preds = %196
  %223 = fadd float %198, 1.000000e+00, !dbg !3781
  store float %223, ptr addrspace(271) %197, align 4, !dbg !3783
  %224 = fcmp ugt float %194, %223, !dbg !3784
  br i1 %224, label %232, label %225, !dbg !3786

225:                                              ; preds = %222
  store float %194, ptr addrspace(271) %197, align 4, !dbg !3787
  %226 = or disjoint i32 %189, 512, !dbg !3789
  br label %232, !dbg !3790

227:                                              ; preds = %196
  %228 = fadd float %198, -1.000000e+00, !dbg !3791
  store float %228, ptr addrspace(271) %197, align 4, !dbg !3793
  %229 = fcmp ugt float %228, 0.000000e+00, !dbg !3794
  br i1 %229, label %232, label %230, !dbg !3796

230:                                              ; preds = %227
  store float 0.000000e+00, ptr addrspace(271) %197, align 4, !dbg !3797
  %231 = and i32 %189, -513, !dbg !3799
  br label %232, !dbg !3800

232:                                              ; preds = %225, %222, %230, %227, %193, %188
  %233 = phi i32 [ %226, %225 ], [ %189, %222 ], [ %231, %230 ], [ %189, %227 ], [ %189, %193 ], [ %189, %188 ]
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 60, !dbg !3801
  %235 = load float, ptr addrspace(271) %234, align 4, !dbg !3801
  %236 = fcmp ugt float %235, 0.000000e+00, !dbg !3803
  br i1 %236, label %237, label %245, !dbg !3804

237:                                              ; preds = %232
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 164, !dbg !3805
  %239 = load float, ptr addrspace(271) %238, align 4, !dbg !3805
  %240 = fcmp ugt float %239, 0.000000e+00, !dbg !3806
  br i1 %240, label %241, label %245, !dbg !3807

241:                                              ; preds = %237
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 168, !dbg !3808
  %243 = load float, ptr addrspace(271) %242, align 8, !dbg !3808
  %244 = fcmp ugt float %243, 0.000000e+00, !dbg !3809
  br i1 %244, label %247, label %245, !dbg !3810

245:                                              ; preds = %241, %237, %232
  %246 = and i32 %233, -2049, !dbg !3811
  br label %249, !dbg !3813

247:                                              ; preds = %241
  %248 = or i32 %233, 2048, !dbg !3814
  br label %249

249:                                              ; preds = %247, %245
  %250 = phi i32 [ %248, %247 ], [ %246, %245 ], !dbg !3816
  store i32 %250, ptr addrspace(271) %25, align 8, !dbg !3816
  %251 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3817
  tail call void @EftChain_UpdateStrand(ptr noundef %0, ptr noundef %251) #10, !dbg !3818
  %252 = load float, ptr addrspace(271) %33, align 16, !dbg !3819
  %253 = fadd float %252, 1.000000e+00, !dbg !3820
  store float %253, ptr addrspace(271) %33, align 16, !dbg !3821
  %254 = load float, ptr addrspace(271) %35, align 4, !dbg !3822
  %255 = fcmp ugt float %254, %253, !dbg !3824
  br i1 %255, label %277, label %256, !dbg !3825

256:                                              ; preds = %249
  %257 = load float, ptr addrspace(271) %234, align 4, !dbg !3826
  %258 = fcmp ugt float %257, 0.000000e+00, !dbg !3829
  br i1 %258, label %277, label %259, !dbg !3830

259:                                              ; preds = %256
  %260 = load i32, ptr addrspace(271) %25, align 8, !dbg !3831
  %261 = or i32 %260, 8, !dbg !3833
  store i32 %261, ptr addrspace(271) %25, align 8, !dbg !3834
  br label %277, !dbg !3835

262:                                              ; preds = %29
  %263 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3836
    #dbg_value(ptr %263, !2158, !DIExpression(), !3838)
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 96, !dbg !3840
  %265 = addrspacecast ptr %264 to ptr addrspace(271), !dbg !3841
    #dbg_value(ptr addrspace(271) %265, !2159, !DIExpression(), !3838)
  %266 = load ptr addrspace(271), ptr addrspace(271) %265, align 4, !dbg !3842
  %267 = icmp eq ptr addrspace(271) %266, null, !dbg !3843
  br i1 %267, label %274, label %268, !dbg !3844

268:                                              ; preds = %262, %268
  %269 = phi ptr addrspace(271) [ %272, %268 ], [ %266, %262 ]
    #dbg_value(ptr addrspace(271) %269, !2161, !DIExpression(), !3838)
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 84, !dbg !3845
    #dbg_value(ptr addrspace(271) %270, !2159, !DIExpression(), !3838)
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 64, !dbg !3846
  store i32 0, ptr addrspace(271) %271, align 16, !dbg !3847
  %272 = load ptr addrspace(271), ptr addrspace(271) %270, align 4, !dbg !3842
  %273 = icmp eq ptr addrspace(271) %272, null, !dbg !3848
  br i1 %273, label %274, label %268, !dbg !3849, !llvm.loop !3850

274:                                              ; preds = %268, %262
  store ptr addrspace(271) null, ptr %264, align 16, !dbg !3853
  store i32 0, ptr addrspace(271) %25, align 8, !dbg !3854
  %275 = load i32, ptr addrspace(271) %7, align 8, !dbg !3855
  %276 = add nsw i32 %275, -1, !dbg !3856
  store i32 %276, ptr addrspace(271) %7, align 8, !dbg !3857
  br label %277

277:                                              ; preds = %22, %249, %259, %256, %274
  %278 = add nuw nsw i32 %23, 1, !dbg !3858
    #dbg_value(i32 %278, !3514, !DIExpression(), !3518)
  %279 = icmp eq i32 %278, 16, !dbg !3859
  br i1 %279, label %280, label %22, !dbg !3860, !llvm.loop !3861

280:                                              ; preds = %277
  ret void, !dbg !3864
}

; Function Attrs: noimplicitfloat
declare !dbg !3865 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_DrawStrands(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3868 {
    #dbg_value(ptr %0, !3870, !DIExpression(), !3875)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3876
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3877
    #dbg_value(ptr addrspace(271) %3, !3871, !DIExpression(), !3875)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3878
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3879
    #dbg_value(ptr addrspace(271) %5, !3872, !DIExpression(), !3875)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !3880
    #dbg_value(ptr addrspace(271) %6, !3873, !DIExpression(), !3875)
    #dbg_value(i32 0, !3874, !DIExpression(), !3875)
  %7 = addrspacecast ptr addrspace(271) %3 to ptr
  br label %8, !dbg !3881

8:                                                ; preds = %1, %22
  %9 = phi i32 [ 0, %1 ], [ %23, %22 ]
  %10 = phi ptr addrspace(271) [ %6, %1 ], [ %24, %22 ]
    #dbg_value(i32 %9, !3874, !DIExpression(), !3875)
    #dbg_value(ptr addrspace(271) %10, !3873, !DIExpression(), !3875)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 104, !dbg !3882
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !3882
  %13 = and i32 %12, 2049, !dbg !3886
  %14 = icmp eq i32 %13, 0, !dbg !3887
  br i1 %14, label %22, label %15, !dbg !3888

15:                                               ; preds = %8
  %16 = load i32, ptr addrspace(271) %5, align 16, !dbg !3889
  %17 = and i32 %16, 2, !dbg !3892
  %18 = icmp eq i32 %17, 0, !dbg !3893
  %19 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3894
  br i1 %18, label %21, label %20, !dbg !3895

20:                                               ; preds = %15
  tail call void @EftChain_DrawStrandClipped(ptr noundef %7, ptr noundef %7, ptr noundef %19) #10, !dbg !3896
  br label %22, !dbg !3898

21:                                               ; preds = %15
  tail call void @EftChain_DrawStrand(ptr noundef %7, ptr noundef %7, ptr noundef %19) #10, !dbg !3899
  br label %22

22:                                               ; preds = %8, %21, %20
  %23 = add nuw nsw i32 %9, 1, !dbg !3901
    #dbg_value(i32 %23, !3874, !DIExpression(), !3875)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 208, !dbg !3902
    #dbg_value(ptr addrspace(271) %24, !3873, !DIExpression(), !3875)
  %25 = icmp eq i32 %23, 16, !dbg !3903
  br i1 %25, label %26, label %8, !dbg !3904, !llvm.loop !3905

26:                                               ; preds = %22
  ret void, !dbg !3908
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_Spawn(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3909 {
    #dbg_value(ptr %0, !3911, !DIExpression(), !3921)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3922
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3923
    #dbg_value(ptr addrspace(271) %3, !3912, !DIExpression(), !3921)
    #dbg_value(ptr addrspace(271) %3, !3913, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !3921)
    #dbg_value(ptr addrspace(271) poison, !3914, !DIExpression(), !3921)
    #dbg_value(i32 0, !3915, !DIExpression(), !3921)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3740, !dbg !3924
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !3924
  %6 = fcmp ugt float %5, 0.000000e+00, !dbg !3926
  br i1 %6, label %181, label %7, !dbg !3927

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3928
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3929
    #dbg_value(ptr addrspace(271) %9, !3914, !DIExpression(), !3921)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 9
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3724
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3772
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3788
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 424
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 632
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 736
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 840
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 944
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1048
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1152
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1256
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1464
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1568
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1672
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1776
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1880
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1984
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2088
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2192
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2296
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2400
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2504
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2608
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2712
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2816
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2920
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3024
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3128
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3232
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3336
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3440
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3544
  br label %52, !dbg !3930

52:                                               ; preds = %7, %176
    #dbg_value(i32 0, !3915, !DIExpression(), !3921)
  %53 = load i8, ptr addrspace(271) %10, align 8, !dbg !3932
  %54 = zext i8 %53 to i32, !dbg !3934
    #dbg_value(i32 %54, !3917, !DIExpression(), !3921)
  %55 = load i8, ptr addrspace(271) %11, align 1, !dbg !3935
  %56 = icmp ugt i8 %55, 1, !dbg !3937
  br i1 %56, label %57, label %63, !dbg !3938

57:                                               ; preds = %52
  %58 = tail call i32 @Port_Rand() #9, !dbg !3939
  %59 = load i8, ptr addrspace(271) %11, align 1, !dbg !3941
  %60 = zext i8 %59 to i32, !dbg !3942
  %61 = srem i32 %58, %60, !dbg !3943
  %62 = add nsw i32 %61, %54, !dbg !3944
    #dbg_value(i32 %62, !3917, !DIExpression(), !3921)
  br label %63, !dbg !3945

63:                                               ; preds = %57, %52
  %64 = phi i32 [ %62, %57 ], [ %54, %52 ], !dbg !3946
    #dbg_value(i32 %64, !3917, !DIExpression(), !3921)
    #dbg_value(i32 0, !3915, !DIExpression(), !3921)
  %65 = icmp sgt i32 %64, 0, !dbg !3947
  br i1 %65, label %66, label %176, !dbg !3949

66:                                               ; preds = %63, %157
  %67 = phi i32 [ %174, %157 ], [ %64, %63 ]
    #dbg_value(i32 %67, !3917, !DIExpression(), !3921)
    #dbg_value(i32 0, !3918, !DIExpression(), !3921)
  %68 = load i32, ptr addrspace(271) %21, align 8, !dbg !3950
  %69 = icmp eq i32 %68, 0, !dbg !3955
    #dbg_value(i32 0, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %69, label %119, label %70, !dbg !3956

70:                                               ; preds = %66
    #dbg_value(i32 1, !3918, !DIExpression(), !3921)
  %71 = load i32, ptr addrspace(271) %23, align 8, !dbg !3950
  %72 = icmp eq i32 %71, 0, !dbg !3957
    #dbg_value(i32 1, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %72, label %119, label %73, !dbg !3958

73:                                               ; preds = %70
    #dbg_value(i32 2, !3918, !DIExpression(), !3921)
  %74 = load i32, ptr addrspace(271) %25, align 8, !dbg !3950
  %75 = icmp eq i32 %74, 0, !dbg !3959
    #dbg_value(i32 2, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %75, label %119, label %76, !dbg !3960

76:                                               ; preds = %73
    #dbg_value(i32 3, !3918, !DIExpression(), !3921)
  %77 = load i32, ptr addrspace(271) %27, align 8, !dbg !3950
  %78 = icmp eq i32 %77, 0, !dbg !3961
    #dbg_value(i32 3, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %78, label %119, label %79, !dbg !3962

79:                                               ; preds = %76
    #dbg_value(i32 4, !3918, !DIExpression(), !3921)
  %80 = load i32, ptr addrspace(271) %29, align 8, !dbg !3950
  %81 = icmp eq i32 %80, 0, !dbg !3963
    #dbg_value(i32 4, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %81, label %119, label %82, !dbg !3964

82:                                               ; preds = %79
    #dbg_value(i32 5, !3918, !DIExpression(), !3921)
  %83 = load i32, ptr addrspace(271) %31, align 8, !dbg !3950
  %84 = icmp eq i32 %83, 0, !dbg !3965
    #dbg_value(i32 5, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %84, label %119, label %85, !dbg !3966

85:                                               ; preds = %82
    #dbg_value(i32 6, !3918, !DIExpression(), !3921)
  %86 = load i32, ptr addrspace(271) %33, align 8, !dbg !3950
  %87 = icmp eq i32 %86, 0, !dbg !3967
    #dbg_value(i32 6, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %87, label %119, label %88, !dbg !3968

88:                                               ; preds = %85
    #dbg_value(i32 7, !3918, !DIExpression(), !3921)
  %89 = load i32, ptr addrspace(271) %35, align 8, !dbg !3950
  %90 = icmp eq i32 %89, 0, !dbg !3969
    #dbg_value(i32 7, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %90, label %119, label %91, !dbg !3970

91:                                               ; preds = %88
    #dbg_value(i32 8, !3918, !DIExpression(), !3921)
  %92 = load i32, ptr addrspace(271) %37, align 8, !dbg !3950
  %93 = icmp eq i32 %92, 0, !dbg !3971
    #dbg_value(i32 8, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %93, label %119, label %94, !dbg !3972

94:                                               ; preds = %91
    #dbg_value(i32 9, !3918, !DIExpression(), !3921)
  %95 = load i32, ptr addrspace(271) %39, align 8, !dbg !3950
  %96 = icmp eq i32 %95, 0, !dbg !3973
    #dbg_value(i32 9, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %96, label %119, label %97, !dbg !3974

97:                                               ; preds = %94
    #dbg_value(i32 10, !3918, !DIExpression(), !3921)
  %98 = load i32, ptr addrspace(271) %41, align 8, !dbg !3950
  %99 = icmp eq i32 %98, 0, !dbg !3975
    #dbg_value(i32 10, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %99, label %119, label %100, !dbg !3976

100:                                              ; preds = %97
    #dbg_value(i32 11, !3918, !DIExpression(), !3921)
  %101 = load i32, ptr addrspace(271) %43, align 8, !dbg !3950
  %102 = icmp eq i32 %101, 0, !dbg !3977
    #dbg_value(i32 11, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %102, label %119, label %103, !dbg !3978

103:                                              ; preds = %100
    #dbg_value(i32 12, !3918, !DIExpression(), !3921)
  %104 = load i32, ptr addrspace(271) %45, align 8, !dbg !3950
  %105 = icmp eq i32 %104, 0, !dbg !3979
    #dbg_value(i32 12, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %105, label %119, label %106, !dbg !3980

106:                                              ; preds = %103
    #dbg_value(i32 13, !3918, !DIExpression(), !3921)
  %107 = load i32, ptr addrspace(271) %47, align 8, !dbg !3950
  %108 = icmp eq i32 %107, 0, !dbg !3981
    #dbg_value(i32 13, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %108, label %119, label %109, !dbg !3982

109:                                              ; preds = %106
    #dbg_value(i32 14, !3918, !DIExpression(), !3921)
  %110 = load i32, ptr addrspace(271) %49, align 8, !dbg !3950
  %111 = icmp eq i32 %110, 0, !dbg !3983
    #dbg_value(i32 14, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %111, label %119, label %112, !dbg !3984

112:                                              ; preds = %109
    #dbg_value(i32 15, !3918, !DIExpression(), !3921)
  %113 = load i32, ptr addrspace(271) %51, align 8, !dbg !3950
  %114 = icmp eq i32 %113, 0, !dbg !3985
    #dbg_value(i32 15, !3918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3921)
  br i1 %114, label %119, label %115, !dbg !3986

115:                                              ; preds = %112
    #dbg_value(i32 poison, !3918, !DIExpression(), !3921)
    #dbg_value(i32 poison, !3915, !DIExpression(), !3921)
  %116 = load float, ptr addrspace(271) %20, align 4, !dbg !3987
  %117 = load float, ptr addrspace(271) %4, align 4, !dbg !3988
  %118 = fadd float %116, %117, !dbg !3989
  store float %118, ptr addrspace(271) %4, align 4, !dbg !3990
  br label %181, !dbg !3991

119:                                              ; preds = %112, %109, %106, %103, %100, %97, %94, %91, %88, %85, %82, %79, %76, %73, %70, %66
  %120 = phi ptr addrspace(271) [ %12, %66 ], [ %22, %70 ], [ %24, %73 ], [ %26, %76 ], [ %28, %79 ], [ %30, %82 ], [ %32, %85 ], [ %34, %88 ], [ %36, %91 ], [ %38, %94 ], [ %40, %97 ], [ %42, %100 ], [ %44, %103 ], [ %46, %106 ], [ %48, %109 ], [ %50, %112 ], !dbg !3992
    #dbg_value(ptr addrspace(271) %120, !3916, !DIExpression(), !3921)
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !3993
  %122 = tail call ptr @memset(ptr noundef %121, i32 noundef 0, i32 noundef 208) #9, !dbg !3995
    #dbg_value(i32 poison, !3915, !DIExpression(), !3921)
  %123 = tail call i32 @EftChain_StartStrand(ptr noundef %0, ptr noundef %121) #10, !dbg !3996
  %124 = icmp eq i32 %123, 0, !dbg !3998
  br i1 %124, label %176, label %125, !dbg !3999

125:                                              ; preds = %119
  %126 = load float, ptr addrspace(271) %13, align 16, !dbg !4000
  %127 = load float, ptr addrspace(271) %14, align 4, !dbg !4001
  %128 = tail call i32 @Port_Rand() #9, !dbg !4002
  %129 = sitofp i32 %128 to float, !dbg !4003
  %130 = fdiv float %129, 0x41DFFFFFE0000000, !dbg !4004
  %131 = fmul float %127, %130, !dbg !4005
  %132 = fadd float %126, %131, !dbg !4006
    #dbg_value(float %132, !3919, !DIExpression(), !3921)
  %133 = load float, ptr addrspace(271) %15, align 8, !dbg !4007
  %134 = load float, ptr addrspace(271) %16, align 4, !dbg !4008
  %135 = tail call i32 @Port_Rand() #9, !dbg !4009
  %136 = sitofp i32 %135 to float, !dbg !4010
  %137 = fdiv float %136, 0x41DFFFFFE0000000, !dbg !4011
  %138 = fmul float %134, %137, !dbg !4012
  %139 = fadd float %133, %138, !dbg !4013
    #dbg_value(float %139, !3920, !DIExpression(), !3921)
  %140 = load i32, ptr addrspace(271) %17, align 4, !dbg !4014
  %141 = and i32 %140, 1, !dbg !4016
  %142 = icmp eq i32 %141, 0, !dbg !4017
  %143 = getelementptr inbounds float, ptr addrspace(271) %18, i32 %140, !dbg !4018
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !4018
  br i1 %142, label %145, label %151, !dbg !4019

145:                                              ; preds = %125
  %146 = fadd float %132, %144, !dbg !4020
  store float %146, ptr addrspace(271) %143, align 4, !dbg !4022
  %147 = load i32, ptr addrspace(271) %17, align 4, !dbg !4023
  %148 = getelementptr inbounds float, ptr addrspace(271) %19, i32 %147, !dbg !4024
  %149 = load float, ptr addrspace(271) %148, align 4, !dbg !4025
  %150 = fadd float %139, %149, !dbg !4026
  store float %150, ptr addrspace(271) %148, align 4, !dbg !4027
  br label %157, !dbg !4028

151:                                              ; preds = %125
  %152 = fsub float %144, %132, !dbg !4029
  store float %152, ptr addrspace(271) %143, align 4, !dbg !4031
  %153 = load i32, ptr addrspace(271) %17, align 4, !dbg !4032
  %154 = getelementptr inbounds float, ptr addrspace(271) %19, i32 %153, !dbg !4033
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !4034
  %156 = fsub float %155, %139, !dbg !4035
  store float %156, ptr addrspace(271) %154, align 4, !dbg !4036
  br label %157

157:                                              ; preds = %151, %145
  %158 = load i32, ptr addrspace(271) %17, align 4, !dbg !4037
  %159 = getelementptr inbounds float, ptr addrspace(271) %18, i32 %158, !dbg !4038
  %160 = load float, ptr addrspace(271) %159, align 4, !dbg !4038
  %161 = tail call float @EftMath_WrapAngle(float noundef %160) #9, !dbg !4039
  %162 = load i32, ptr addrspace(271) %17, align 4, !dbg !4040
  %163 = getelementptr inbounds float, ptr addrspace(271) %18, i32 %162, !dbg !4041
  store float %161, ptr addrspace(271) %163, align 4, !dbg !4042
  %164 = load i32, ptr addrspace(271) %17, align 4, !dbg !4043
  %165 = getelementptr inbounds float, ptr addrspace(271) %19, i32 %164, !dbg !4044
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !4044
  %167 = tail call float @EftMath_WrapAngle(float noundef %166) #9, !dbg !4045
  %168 = load i32, ptr addrspace(271) %17, align 4, !dbg !4046
  %169 = getelementptr inbounds float, ptr addrspace(271) %19, i32 %168, !dbg !4047
  store float %167, ptr addrspace(271) %169, align 4, !dbg !4048
  %170 = load i32, ptr addrspace(271) %17, align 4, !dbg !4049
  %171 = add nsw i32 %170, 1, !dbg !4050
  %172 = icmp sgt i32 %170, 2, !dbg !4051
  %173 = select i1 %172, i32 0, i32 %171, !dbg !4053
  store i32 %173, ptr addrspace(271) %17, align 4, !dbg !4054
  %174 = add nsw i32 %67, -1, !dbg !4055
    #dbg_value(i32 0, !3915, !DIExpression(), !3921)
    #dbg_value(i32 %174, !3917, !DIExpression(), !3921)
  %175 = icmp sgt i32 %67, 1, !dbg !4056
  br i1 %175, label %66, label %176, !dbg !4057, !llvm.loop !4058

176:                                              ; preds = %157, %119, %63
    #dbg_value(i32 poison, !3915, !DIExpression(), !3921)
  %177 = load float, ptr addrspace(271) %20, align 4, !dbg !3987
  %178 = load float, ptr addrspace(271) %4, align 4, !dbg !3988
  %179 = fadd float %177, %178, !dbg !4061
  store float %179, ptr addrspace(271) %4, align 4, !dbg !4062
  %180 = fcmp ugt float %179, 0.000000e+00, !dbg !4063
  br i1 %180, label %181, label %52, !dbg !4064, !llvm.loop !4065

181:                                              ; preds = %176, %115, %1
  ret void, !dbg !4067
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4068 {
    #dbg_value(ptr %0, !4073, !DIExpression(), !4079)
    #dbg_value(ptr %1, !4074, !DIExpression(), !4079)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4080
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !4081
    #dbg_value(ptr addrspace(271) %4, !4075, !DIExpression(), !4079)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !4082
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4083
    #dbg_value(ptr addrspace(271) %6, !4076, !DIExpression(), !4079)
    #dbg_value(ptr addrspace(271) %4, !4077, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !4079)
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4084
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 3856) #9, !dbg !4085
  %p32fix.4 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(64) %p32fix.4, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !4086
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3712, !dbg !4087
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !4088
  %11 = or i32 %10, 1, !dbg !4089
  store i32 %11, ptr addrspace(271) %9, align 16, !dbg !4090
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !4091
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !4091
  %14 = icmp eq i8 %13, 2, !dbg !4093
  br i1 %14, label %19, label %15, !dbg !4094

15:                                               ; preds = %2
  %16 = load i32, ptr addrspace(271) %6, align 16, !dbg !4095
  %17 = and i32 %16, 16, !dbg !4096
  %18 = icmp eq i32 %17, 0, !dbg !4097
  br i1 %18, label %21, label %19, !dbg !4098

19:                                               ; preds = %15, %2
  %20 = or i32 %10, 33, !dbg !4099
  store i32 %20, ptr addrspace(271) %9, align 16, !dbg !4101
  br label %21, !dbg !4102

21:                                               ; preds = %19, %15
  %22 = phi i32 [ %20, %19 ], [ %11, %15 ]
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !4103
  %24 = load float, ptr %23, align 8, !dbg !4104
    #dbg_value(float %24, !4078, !DIExpression(), !4079)
  %25 = fcmp ugt float %24, 0.000000e+00, !dbg !4105
  br i1 %25, label %28, label %26, !dbg !4107

26:                                               ; preds = %21
  %27 = or i32 %22, 8, !dbg !4108
  store i32 %27, ptr addrspace(271) %9, align 16, !dbg !4110
  br label %32, !dbg !4111

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3732, !dbg !4112
  store float 0.000000e+00, ptr addrspace(271) %29, align 4, !dbg !4114
  %30 = fmul float %24, 3.000000e+01, !dbg !4115
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3736, !dbg !4116
  store float %30, ptr addrspace(271) %31, align 8, !dbg !4117
  br label %32

32:                                               ; preds = %28, %26
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !4118
  tail call void @Vec3_Clamp(ptr noundef nonnull %33, ptr noundef nonnull %33, float noundef -1.000000e+00, float noundef 1.000000e+00) #9, !dbg !4119
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !4120
  %35 = load float, ptr %34, align 4, !dbg !4120
  %36 = fneg float %35, !dbg !4121
  %37 = tail call float @Mathf_Asin(float noundef %36) #9, !dbg !4122
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3764, !dbg !4123
  store float %37, ptr addrspace(271) %38, align 4, !dbg !4124
  %39 = load float, ptr %33, align 16, !dbg !4125
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !4126
  %41 = load float, ptr %40, align 8, !dbg !4126
  %42 = tail call float @Port_atan2f(float noundef %39, float noundef %41) #9, !dbg !4127
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3768, !dbg !4128
  store float %42, ptr addrspace(271) %43, align 8, !dbg !4129
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3648, !dbg !4130
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !4131
  tail call void @Mtx_StoreIdentity(ptr noundef %45) #9, !dbg !4132
  %46 = load float, ptr addrspace(271) %38, align 4, !dbg !4133
  tail call void @Mtx_RotateX(ptr noundef %45, ptr noundef %45, float noundef %46) #9, !dbg !4134
  %47 = load float, ptr addrspace(271) %43, align 8, !dbg !4135
  tail call void @Mtx_RotateY(ptr noundef %45, ptr noundef %45, float noundef %47) #9, !dbg !4136
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3772, !dbg !4137
  store float 0.000000e+00, ptr addrspace(271) %48, align 4, !dbg !4138
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3788, !dbg !4139
  store float 0.000000e+00, ptr addrspace(271) %49, align 4, !dbg !4140
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3776, !dbg !4141
  store float 0x400921FB40000000, ptr addrspace(271) %50, align 8, !dbg !4142
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3792, !dbg !4143
  store float 0.000000e+00, ptr addrspace(271) %51, align 8, !dbg !4144
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3780, !dbg !4145
  store float 0.000000e+00, ptr addrspace(271) %52, align 4, !dbg !4146
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3796, !dbg !4147
  store float 0x400921FB40000000, ptr addrspace(271) %53, align 4, !dbg !4148
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3784, !dbg !4149
  store float 0x400921FB40000000, ptr addrspace(271) %54, align 8, !dbg !4150
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3800, !dbg !4151
  store float 0x400921FB40000000, ptr addrspace(271) %55, align 8, !dbg !4152
  %56 = load i32, ptr addrspace(271) %6, align 16, !dbg !4153
  %57 = and i32 %56, 1, !dbg !4155
  %58 = icmp eq i32 %57, 0, !dbg !4156
  br i1 %58, label %68, label %59, !dbg !4157

59:                                               ; preds = %32
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !4158
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !4158
  %62 = fmul float %61, 3.000000e+01, !dbg !4160
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3756, !dbg !4161
  store float %62, ptr addrspace(271) %63, align 4, !dbg !4162
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !4163
  %65 = load float, ptr addrspace(271) %64, align 16, !dbg !4163
  %66 = fmul float %62, %65, !dbg !4164
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3760, !dbg !4165
  store float %66, ptr addrspace(271) %67, align 16, !dbg !4166
  br label %68, !dbg !4167

68:                                               ; preds = %32, %59
  %69 = phi i32 [ 0, %59 ], [ 2, %32 ]
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !4168
    #dbg_value(ptr addrspace(271) %70, !4077, !DIExpression(), !4079)
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !4169
  tail call void @EftChain_SetKey(ptr noundef %71, ptr noundef %7, i32 noundef %69) #10, !dbg !4169
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !4170
  %73 = load float, ptr addrspace(271) %72, align 8, !dbg !4171
  %74 = fptosi float %73 to i32, !dbg !4172
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3728, !dbg !4173
  store i32 %74, ptr addrspace(271) %75, align 16, !dbg !4174
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !4175
  %77 = load ptr addrspace(271), ptr %76, align 16, !dbg !4175
  %78 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !4176
  %79 = load i32, ptr %78, align 4, !dbg !4176
    #dbg_value(ptr %7, !1241, !DIExpression(), !4177)
    #dbg_value(ptr poison, !1242, !DIExpression(), !4177)
    #dbg_value(i32 %79, !1243, !DIExpression(), !4177)
    #dbg_value(i32 %79, !1244, !DIExpression(), !4177)
  %80 = getelementptr inbounds nuw i8, ptr %7, i64 3808, !dbg !4179
  %81 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %77, i32 %79, !dbg !4180
  %p32fix.5 = addrspacecast ptr addrspace(271) %81 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %80, ptr noundef readonly align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !4181
  %82 = getelementptr inbounds nuw i8, ptr %7, i64 3824, !dbg !4182
  %p32fix.6 = addrspacecast ptr addrspace(271) %81 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %82, ptr noundef readonly align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !4183
  %83 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !4184
  store i32 %79, ptr %83, align 4, !dbg !4185
  ret void, !dbg !4186
}

; Function Attrs: noimplicitfloat
declare !dbg !4187 dso_local void @Vec3_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !4188 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !4189 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftChain_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !4192 {
    #dbg_value(ptr %0, !4194, !DIExpression(), !4198)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4199
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !4200
    #dbg_value(ptr addrspace(271) %3, !4195, !DIExpression(), !4198)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3712, !dbg !4201
  store i32 0, ptr addrspace(271) %4, align 16, !dbg !4202
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !4203
    #dbg_value(ptr addrspace(271) %5, !4196, !DIExpression(), !4198)
    #dbg_value(i32 0, !4197, !DIExpression(), !4198)
  br label %6, !dbg !4204

6:                                                ; preds = %1, %20
  %7 = phi i32 [ 0, %1 ], [ %23, %20 ]
  %8 = phi ptr addrspace(271) [ %5, %1 ], [ %22, %20 ]
    #dbg_value(i32 %7, !4197, !DIExpression(), !4198)
    #dbg_value(ptr addrspace(271) %8, !4196, !DIExpression(), !4198)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4205
    #dbg_value(ptr %9, !2158, !DIExpression(), !4208)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 96, !dbg !4210
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !4211
    #dbg_value(ptr addrspace(271) %11, !2159, !DIExpression(), !4208)
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !4212
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4213
  br i1 %13, label %20, label %14, !dbg !4214

14:                                               ; preds = %6, %14
  %15 = phi ptr addrspace(271) [ %18, %14 ], [ %12, %6 ]
    #dbg_value(ptr addrspace(271) %15, !2161, !DIExpression(), !4208)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 84, !dbg !4215
    #dbg_value(ptr addrspace(271) %16, !2159, !DIExpression(), !4208)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !4216
  store i32 0, ptr addrspace(271) %17, align 16, !dbg !4217
  %18 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !4212
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !4218
  br i1 %19, label %20, label %14, !dbg !4219, !llvm.loop !4220

20:                                               ; preds = %14, %6
  store ptr addrspace(271) null, ptr %10, align 16, !dbg !4223
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 104, !dbg !4224
  store i32 0, ptr addrspace(271) %21, align 8, !dbg !4225
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 208, !dbg !4226
    #dbg_value(ptr addrspace(271) %22, !4196, !DIExpression(), !4198)
  %23 = add nuw nsw i32 %7, 1, !dbg !4227
    #dbg_value(i32 %23, !4197, !DIExpression(), !4198)
  %24 = icmp eq i32 %23, 16, !dbg !4228
  br i1 %24, label %25, label %6, !dbg !4229, !llvm.loop !4230

25:                                               ; preds = %20
  ret void, !dbg !4233
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_Update(ptr noundef %0) #0 !dbg !4234 {
    #dbg_value(ptr %0, !4236, !DIExpression(), !4242)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4243
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !4244
    #dbg_value(ptr addrspace(271) %3, !4237, !DIExpression(), !4242)
    #dbg_value(i32 0, !4238, !DIExpression(), !4242)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !4245
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4246
    #dbg_value(ptr addrspace(271) %5, !4239, !DIExpression(), !4242)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !4247
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !4247
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3716, !dbg !4249
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !4249
  %10 = zext i8 %9 to i32, !dbg !4250
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %7, i32 noundef %10) #9, !dbg !4251
  %12 = icmp eq i32 %11, 0, !dbg !4252
  br i1 %12, label %16, label %13, !dbg !4253

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3712
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !4254
  br label %153, !dbg !4253

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3744, !dbg !4256
  %18 = load float, ptr addrspace(271) %17, align 16, !dbg !4256
  %19 = fcmp ugt float %18, 0.000000e+00, !dbg !4259
  br i1 %19, label %68, label %20, !dbg !4260

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !4261
    #dbg_value(ptr addrspace(271) %21, !4240, !DIExpression(), !4242)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3712, !dbg !4263
  %23 = load i32, ptr addrspace(271) %22, align 16, !dbg !4263
  %24 = and i32 %23, 2, !dbg !4265
  %25 = icmp eq i32 %24, 0, !dbg !4266
  br i1 %25, label %30, label %26, !dbg !4267

26:                                               ; preds = %20
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3748, !dbg !4268
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !4268
  %29 = fcmp ogt float %28, 0.000000e+00, !dbg !4269
  br i1 %29, label %30, label %37, !dbg !4270

30:                                               ; preds = %26, %20
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3740, !dbg !4271
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !4271
  %33 = fcmp ugt float %32, 0.000000e+00, !dbg !4274
  br i1 %33, label %35, label %34, !dbg !4275

34:                                               ; preds = %30
  tail call void @EftChain_Spawn(ptr noundef nonnull %0) #10, !dbg !4276
  br label %37, !dbg !4278

35:                                               ; preds = %30
  %36 = fadd float %32, -1.000000e+00, !dbg !4279
  store float %36, ptr addrspace(271) %31, align 4, !dbg !4281
  br label %37

37:                                               ; preds = %34, %35, %26
  tail call void @EftChain_UpdateStrands(ptr noundef nonnull %0) #10, !dbg !4282
  %38 = load i32, ptr addrspace(271) %5, align 16, !dbg !4283
  %39 = and i32 %38, 1, !dbg !4285
  %40 = icmp eq i32 %39, 0, !dbg !4286
  br i1 %40, label %55, label %41, !dbg !4287

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3752, !dbg !4288
  %43 = load float, ptr addrspace(271) %42, align 8, !dbg !4288
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3756, !dbg !4289
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !4289
  %46 = fcmp ugt float %43, %45, !dbg !4290
  br i1 %46, label %55, label %47, !dbg !4291

47:                                               ; preds = %41
  %48 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4292
  tail call void @EftChain_BlendKeys(ptr noundef %48) #10, !dbg !4294
  %49 = load float, ptr addrspace(271) %42, align 8, !dbg !4295
  %50 = fadd float %49, 1.000000e+00, !dbg !4296
  store float %50, ptr addrspace(271) %42, align 8, !dbg !4297
  %51 = load float, ptr addrspace(271) %44, align 4, !dbg !4298
  %52 = fcmp ugt float %51, %50, !dbg !4300
  br i1 %52, label %55, label %53, !dbg !4301

53:                                               ; preds = %47
  %54 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4302
  tail call void @EftChain_SetKey(ptr noundef %54, ptr noundef %48, i32 noundef 2) #10, !dbg !4304
  br label %55, !dbg !4305

55:                                               ; preds = %47, %53, %41, %37
  %56 = load i32, ptr addrspace(271) %22, align 16, !dbg !4306
  %57 = and i32 %56, 8, !dbg !4308
  %58 = icmp eq i32 %57, 0, !dbg !4309
  br i1 %58, label %59, label %72, !dbg !4310

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3732, !dbg !4311
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !4313
  %62 = fadd float %61, 1.000000e+00, !dbg !4314
  store float %62, ptr addrspace(271) %60, align 4, !dbg !4315
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3736, !dbg !4316
  %64 = load float, ptr addrspace(271) %63, align 8, !dbg !4316
  %65 = fcmp ugt float %64, %62, !dbg !4318
  br i1 %65, label %72, label %66, !dbg !4319

66:                                               ; preds = %59
  %67 = or i32 %56, 2, !dbg !4320
  store i32 %67, ptr addrspace(271) %22, align 16, !dbg !4322
  br label %72, !dbg !4323

68:                                               ; preds = %16
  %69 = fadd float %18, -1.000000e+00, !dbg !4324
  store float %69, ptr addrspace(271) %17, align 16, !dbg !4326
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3712
  %71 = load i32, ptr addrspace(271) %70, align 16, !dbg !4327
  br label %72

72:                                               ; preds = %55, %66, %59, %68
  %73 = phi i32 [ %56, %55 ], [ %67, %66 ], [ %56, %59 ], [ %71, %68 ], !dbg !4327
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3712, !dbg !4327
  %75 = and i32 %73, 2, !dbg !4329
  %76 = icmp eq i32 %75, 0, !dbg !4330
  br i1 %76, label %153, label %77, !dbg !4331

77:                                               ; preds = %72
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3748, !dbg !4332
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !4332
  %80 = fcmp ogt float %79, 0.000000e+00, !dbg !4335
  br i1 %80, label %81, label %83, !dbg !4336

81:                                               ; preds = %77
  %82 = fadd float %79, -1.000000e+00, !dbg !4337
  store float %82, ptr addrspace(271) %78, align 4, !dbg !4339
  br label %83, !dbg !4340

83:                                               ; preds = %81, %77
  %84 = phi float [ %82, %81 ], [ %79, %77 ], !dbg !4341
  %85 = fcmp ugt float %84, 0.000000e+00, !dbg !4343
  br i1 %85, label %153, label %86, !dbg !4344

86:                                               ; preds = %83
    #dbg_value(i32 0, !4241, !DIExpression(), !4242)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 424, !dbg !4345
  %88 = load i32, ptr addrspace(271) %87, align 8, !dbg !4345
  %89 = icmp eq i32 %88, 0, !dbg !4350
    #dbg_value(i32 0, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %89, label %90, label %153, !dbg !4351

90:                                               ; preds = %86
    #dbg_value(i32 1, !4241, !DIExpression(), !4242)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 632, !dbg !4345
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !4345
  %93 = icmp eq i32 %92, 0, !dbg !4352
    #dbg_value(i32 1, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %93, label %94, label %153, !dbg !4353

94:                                               ; preds = %90
    #dbg_value(i32 2, !4241, !DIExpression(), !4242)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 840, !dbg !4345
  %96 = load i32, ptr addrspace(271) %95, align 8, !dbg !4345
  %97 = icmp eq i32 %96, 0, !dbg !4354
    #dbg_value(i32 2, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %97, label %98, label %153, !dbg !4355

98:                                               ; preds = %94
    #dbg_value(i32 3, !4241, !DIExpression(), !4242)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1048, !dbg !4345
  %100 = load i32, ptr addrspace(271) %99, align 8, !dbg !4345
  %101 = icmp eq i32 %100, 0, !dbg !4356
    #dbg_value(i32 3, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %101, label %102, label %153, !dbg !4357

102:                                              ; preds = %98
    #dbg_value(i32 4, !4241, !DIExpression(), !4242)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1256, !dbg !4345
  %104 = load i32, ptr addrspace(271) %103, align 8, !dbg !4345
  %105 = icmp eq i32 %104, 0, !dbg !4358
    #dbg_value(i32 4, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %105, label %106, label %153, !dbg !4359

106:                                              ; preds = %102
    #dbg_value(i32 5, !4241, !DIExpression(), !4242)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1464, !dbg !4345
  %108 = load i32, ptr addrspace(271) %107, align 8, !dbg !4345
  %109 = icmp eq i32 %108, 0, !dbg !4360
    #dbg_value(i32 5, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %109, label %110, label %153, !dbg !4361

110:                                              ; preds = %106
    #dbg_value(i32 6, !4241, !DIExpression(), !4242)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1672, !dbg !4345
  %112 = load i32, ptr addrspace(271) %111, align 8, !dbg !4345
  %113 = icmp eq i32 %112, 0, !dbg !4362
    #dbg_value(i32 6, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %113, label %114, label %153, !dbg !4363

114:                                              ; preds = %110
    #dbg_value(i32 7, !4241, !DIExpression(), !4242)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1880, !dbg !4345
  %116 = load i32, ptr addrspace(271) %115, align 8, !dbg !4345
  %117 = icmp eq i32 %116, 0, !dbg !4364
    #dbg_value(i32 7, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %117, label %118, label %153, !dbg !4365

118:                                              ; preds = %114
    #dbg_value(i32 8, !4241, !DIExpression(), !4242)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2088, !dbg !4345
  %120 = load i32, ptr addrspace(271) %119, align 8, !dbg !4345
  %121 = icmp eq i32 %120, 0, !dbg !4366
    #dbg_value(i32 8, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %121, label %122, label %153, !dbg !4367

122:                                              ; preds = %118
    #dbg_value(i32 9, !4241, !DIExpression(), !4242)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2296, !dbg !4345
  %124 = load i32, ptr addrspace(271) %123, align 8, !dbg !4345
  %125 = icmp eq i32 %124, 0, !dbg !4368
    #dbg_value(i32 9, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %125, label %126, label %153, !dbg !4369

126:                                              ; preds = %122
    #dbg_value(i32 10, !4241, !DIExpression(), !4242)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2504, !dbg !4345
  %128 = load i32, ptr addrspace(271) %127, align 8, !dbg !4345
  %129 = icmp eq i32 %128, 0, !dbg !4370
    #dbg_value(i32 10, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %129, label %130, label %153, !dbg !4371

130:                                              ; preds = %126
    #dbg_value(i32 11, !4241, !DIExpression(), !4242)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2712, !dbg !4345
  %132 = load i32, ptr addrspace(271) %131, align 8, !dbg !4345
  %133 = icmp eq i32 %132, 0, !dbg !4372
    #dbg_value(i32 11, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %133, label %134, label %153, !dbg !4373

134:                                              ; preds = %130
    #dbg_value(i32 12, !4241, !DIExpression(), !4242)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2920, !dbg !4345
  %136 = load i32, ptr addrspace(271) %135, align 8, !dbg !4345
  %137 = icmp eq i32 %136, 0, !dbg !4374
    #dbg_value(i32 12, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %137, label %138, label %153, !dbg !4375

138:                                              ; preds = %134
    #dbg_value(i32 13, !4241, !DIExpression(), !4242)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3128, !dbg !4345
  %140 = load i32, ptr addrspace(271) %139, align 8, !dbg !4345
  %141 = icmp eq i32 %140, 0, !dbg !4376
    #dbg_value(i32 13, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %141, label %142, label %153, !dbg !4377

142:                                              ; preds = %138
    #dbg_value(i32 14, !4241, !DIExpression(), !4242)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3336, !dbg !4345
  %144 = load i32, ptr addrspace(271) %143, align 8, !dbg !4345
  %145 = icmp eq i32 %144, 0, !dbg !4378
    #dbg_value(i32 14, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %145, label %146, label %153, !dbg !4379

146:                                              ; preds = %142
    #dbg_value(i32 15, !4241, !DIExpression(), !4242)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3544, !dbg !4345
  %148 = load i32, ptr addrspace(271) %147, align 8, !dbg !4345
  %149 = icmp eq i32 %148, 0, !dbg !4380
    #dbg_value(i32 15, !4241, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4242)
  br i1 %149, label %150, label %153, !dbg !4381

150:                                              ; preds = %146
    #dbg_value(i32 16, !4241, !DIExpression(), !4242)
  %151 = load i32, ptr addrspace(271) %74, align 16, !dbg !4382
  %152 = or i32 %151, 4, !dbg !4385
  store i32 %152, ptr addrspace(271) %74, align 16, !dbg !4386
  br label %153, !dbg !4387

153:                                              ; preds = %86, %90, %94, %98, %102, %106, %110, %114, %118, %122, %126, %130, %134, %138, %142, %146, %13, %72, %150, %83
  %154 = phi i32 [ %15, %13 ], [ %73, %83 ], [ %73, %72 ], [ %152, %150 ], [ %73, %146 ], [ %73, %142 ], [ %73, %138 ], [ %73, %134 ], [ %73, %130 ], [ %73, %126 ], [ %73, %122 ], [ %73, %118 ], [ %73, %114 ], [ %73, %110 ], [ %73, %106 ], [ %73, %102 ], [ %73, %98 ], [ %73, %94 ], [ %73, %90 ], [ %73, %86 ], !dbg !4254
  %155 = and i32 %154, 4, !dbg !4388
  %156 = icmp eq i32 %155, 0, !dbg !4389
  br i1 %156, label %158, label %157, !dbg !4390

157:                                              ; preds = %153
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !4391
  br label %190, !dbg !4393

158:                                              ; preds = %153
  %159 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4394
    #dbg_value(ptr %159, !1259, !DIExpression(), !4396)
    #dbg_value(ptr %159, !1260, !DIExpression(), !4396)
    #dbg_value(i32 1, !1261, !DIExpression(), !4396)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 48, !dbg !4398
  %161 = load ptr addrspace(271), ptr %160, align 16, !dbg !4398
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 260, !dbg !4399
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !4399
  %164 = getelementptr inbounds nuw i8, ptr %159, i64 36, !dbg !4400
  %165 = load i32, ptr %164, align 4, !dbg !4400
  %166 = shl nuw i32 1, %165, !dbg !4401
  %167 = and i32 %166, %163, !dbg !4402
  %168 = icmp eq i32 %167, 0, !dbg !4403
  %169 = getelementptr inbounds nuw i8, ptr %159, i64 3840, !dbg !4404
  br i1 %168, label %170, label %187, !dbg !4405

170:                                              ; preds = %158
  %171 = getelementptr inbounds nuw i8, ptr %159, i64 3808, !dbg !4406
  %172 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %171, i32 noundef 1, i32 noundef 0) #9, !dbg !4407
  store i64 %172, ptr %169, align 16, !dbg !4408
  %173 = getelementptr inbounds nuw i8, ptr %159, i64 3824, !dbg !4409
  %174 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %173) #9, !dbg !4410
  %175 = shl i64 %174, 37, !dbg !4411
  %176 = load i64, ptr %169, align 16, !dbg !4412
  %177 = or i64 %176, %175, !dbg !4413
  store i64 %177, ptr %169, align 16, !dbg !4414
  %178 = load ptr addrspace(271), ptr %160, align 16, !dbg !4415
  %179 = load i32, ptr %164, align 4, !dbg !4416
  %180 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %178, i32 %179, !dbg !4417
  store i64 %177, ptr addrspace(271) %180, align 16, !dbg !4418
  %181 = load i32, ptr %164, align 4, !dbg !4419
  %182 = shl nuw i32 1, %181, !dbg !4420
  %183 = load ptr addrspace(271), ptr %160, align 16, !dbg !4421
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 260, !dbg !4422
  %185 = load i32, ptr addrspace(271) %184, align 4, !dbg !4423
  %186 = or i32 %185, %182, !dbg !4424
  store i32 %186, ptr addrspace(271) %184, align 4, !dbg !4425
  br label %190, !dbg !4426

187:                                              ; preds = %158
  %188 = getelementptr inbounds %struct.EftSTexEntry, ptr addrspace(271) %161, i32 %165, !dbg !4427
  %189 = load i64, ptr addrspace(271) %188, align 16, !dbg !4428
  store i64 %189, ptr %169, align 16, !dbg !4429
  br label %190

190:                                              ; preds = %187, %170, %157
  ret void, !dbg !4430
}

; Function Attrs: noimplicitfloat
declare !dbg !4431 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftChain_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4432 {
    #dbg_value(ptr %0, !4434, !DIExpression(), !4435)
  ret void, !dbg !4436
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !4437 {
    #dbg_value(ptr %0, !4439, !DIExpression(), !4440)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !4441
  ret void, !dbg !4442
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChain_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4443 {
    #dbg_value(ptr %0, !4445, !DIExpression(), !4448)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4449
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4450
    #dbg_value(ptr addrspace(271) %3, !4446, !DIExpression(), !4448)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !4451
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !4451
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3716, !dbg !4453
  %7 = load i8, ptr addrspace(271) %6, align 4, !dbg !4453
  %8 = zext i8 %7 to i32, !dbg !4454
  %9 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %5, i32 noundef %8) #9, !dbg !4455
  %10 = icmp eq i32 %9, 0, !dbg !4456
  br i1 %10, label %11, label %48, !dbg !4457

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3712, !dbg !4458
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4458
  %14 = and i32 %13, 16, !dbg !4460
  %15 = icmp eq i32 %14, 0, !dbg !4461
  br i1 %15, label %20, label %16, !dbg !4462

16:                                               ; preds = %11
  %17 = load i32, ptr addrspace(271) %4, align 16, !dbg !4463
  %18 = tail call i32 @BtlScene_IsCharInView(i32 noundef %17) #9, !dbg !4466
  %19 = icmp eq i32 %18, 0, !dbg !4467
  br i1 %19, label %48, label %20, !dbg !4468

20:                                               ; preds = %16, %11
  tail call void @Vu0Cur_Push() #9, !dbg !4469
  %21 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4470
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 320, !dbg !4471
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4472
  tail call void @Vu0Cur_LoadMtx(ptr noundef %23) #9, !dbg !4473
    #dbg_value(ptr %0, !3870, !DIExpression(), !4474)
  %24 = load ptr addrspace(271), ptr %2, align 8, !dbg !4476
    #dbg_value(ptr addrspace(271) %24, !3871, !DIExpression(), !4474)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 52, !dbg !4477
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !4478
    #dbg_value(ptr addrspace(271) %26, !3872, !DIExpression(), !4474)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 320, !dbg !4479
    #dbg_value(ptr addrspace(271) %27, !3873, !DIExpression(), !4474)
    #dbg_value(i32 0, !3874, !DIExpression(), !4474)
  %28 = addrspacecast ptr addrspace(271) %24 to ptr
  br label %29, !dbg !4480

29:                                               ; preds = %43, %20
  %30 = phi i32 [ 0, %20 ], [ %44, %43 ]
  %31 = phi ptr addrspace(271) [ %27, %20 ], [ %45, %43 ]
    #dbg_value(i32 %30, !3874, !DIExpression(), !4474)
    #dbg_value(ptr addrspace(271) %31, !3873, !DIExpression(), !4474)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 104, !dbg !4481
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !4481
  %34 = and i32 %33, 2049, !dbg !4482
  %35 = icmp eq i32 %34, 0, !dbg !4483
  br i1 %35, label %43, label %36, !dbg !4484

36:                                               ; preds = %29
  %37 = load i32, ptr addrspace(271) %26, align 16, !dbg !4485
  %38 = and i32 %37, 2, !dbg !4486
  %39 = icmp eq i32 %38, 0, !dbg !4487
  %40 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !4488
  br i1 %39, label %42, label %41, !dbg !4489

41:                                               ; preds = %36
  tail call void @EftChain_DrawStrandClipped(ptr noundef %28, ptr noundef %28, ptr noundef %40) #10, !dbg !4490
  br label %43, !dbg !4491

42:                                               ; preds = %36
  tail call void @EftChain_DrawStrand(ptr noundef %28, ptr noundef %28, ptr noundef %40) #10, !dbg !4492
  br label %43

43:                                               ; preds = %42, %41, %29
  %44 = add nuw nsw i32 %30, 1, !dbg !4493
    #dbg_value(i32 %44, !3874, !DIExpression(), !4474)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 208, !dbg !4494
    #dbg_value(ptr addrspace(271) %45, !3873, !DIExpression(), !4474)
  %46 = icmp eq i32 %44, 16, !dbg !4495
  br i1 %46, label %47, label %29, !dbg !4496, !llvm.loop !4497

47:                                               ; preds = %43
  tail call void @Vu0Cur_Pop() #9, !dbg !4500
  br label %48, !dbg !4501

48:                                               ; preds = %16, %1, %47
  ret void, !dbg !4502
}

; Function Attrs: noimplicitfloat
declare !dbg !4503 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !4506 dso_local void @Vu0Cur_Push() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !4509 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !4510 dso_local void @Vu0Cur_Pop() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChainMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !4511 {
    #dbg_value(ptr %0, !4513, !DIExpression(), !4519)
    #dbg_value(i64 8, !4514, !DIExpression(), !4520)
  %2 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !4521
    #dbg_value(i32 %2, !4516, !DIExpression(), !4520)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 8) #9, !dbg !4522
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4523
  store ptr addrspace(271) %4, ptr addrspace(271) addrspacecast (ptr @gEftChain to ptr addrspace(271)), align 4, !dbg !4524
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 8) #9, !dbg !4525
  %6 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !4526
    #dbg_value(i32 %6, !4517, !DIExpression(), !4527)
  %7 = tail call ptr @BtlPool_Alloc(i32 noundef %6, i32 noundef 48000) #9, !dbg !4528
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !4529
  %9 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftChain to ptr addrspace(271)), align 4, !dbg !4530
  store ptr addrspace(271) %8, ptr addrspace(271) %9, align 4, !dbg !4531
  %10 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftChain to ptr addrspace(271)), align 4, !dbg !4532
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4533
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4534
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 48000) #9, !dbg !4535
  %14 = tail call ptr addrspace(271) @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 10, i32 noundef 3856) #9, !dbg !4536
  store ptr addrspace(271) %14, ptr @gEftChainList, align 4, !dbg !4537
  ret void, !dbg !4538
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftChainMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !4539 {
    #dbg_value(ptr %0, !4541, !DIExpression(), !4548)
  %2 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftChain to ptr addrspace(271)), align 4, !dbg !4549
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !4550
    #dbg_value(ptr addrspace(271) %3, !4542, !DIExpression(), !4551)
  %4 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !4552
    #dbg_value(i32 %4, !4544, !DIExpression(), !4551)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4553
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #9, !dbg !4554
  %6 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftChain to ptr addrspace(271)), align 4, !dbg !4555
    #dbg_value(ptr addrspace(271) %6, !4545, !DIExpression(), !4556)
  %7 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !4557
    #dbg_value(i32 %7, !4547, !DIExpression(), !4556)
  %8 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4558
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #9, !dbg !4559
  store ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @gEftChain to ptr addrspace(271)), align 4, !dbg !4560
  ret void, !dbg !4561
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftChainMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4562 {
    #dbg_value(ptr %0, !4564, !DIExpression(), !4565)
  ret void, !dbg !4566
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftChainMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4567 {
    #dbg_value(ptr %0, !4569, !DIExpression(), !4570)
  ret void, !dbg !4571
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftChain_Create(ptr dead_on_return noundef %0) local_unnamed_addr #0 !dbg !4572 {
    #dbg_value(ptr %0, !4576, !DIExpression(DW_OP_deref), !4577)
  %2 = load ptr addrspace(271), ptr @gEftChainList, align 4, !dbg !4578
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4578
  %4 = tail call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %3, ptr noundef nonnull @D_002C3E48, ptr noundef %0) #9, !dbg !4579
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4580
  ret ptr %5, !dbg !4581
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #3 !dbg !4582 {
    #dbg_value(ptr %0, !4586, !DIExpression(), !4588)
  %2 = icmp eq ptr %0, null, !dbg !4589
  br i1 %2, label %19, label %3, !dbg !4591

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4592
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4592
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4594
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4595
  br i1 %7, label %8, label %19, !dbg !4596

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4597
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4598
    #dbg_value(ptr addrspace(271) %10, !4587, !DIExpression(), !4588)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !4599
  br i1 %11, label %19, label %12, !dbg !4601

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3712, !dbg !4602
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !4602
  %15 = and i32 %14, 1, !dbg !4604
  %16 = icmp eq i32 %15, 0, !dbg !4605
  br i1 %16, label %19, label %17, !dbg !4606

17:                                               ; preds = %12
  %18 = or i32 %14, 2, !dbg !4607
  store i32 %18, ptr addrspace(271) %13, align 16, !dbg !4608
  br label %19, !dbg !4609

19:                                               ; preds = %12, %8, %3, %1, %17
  %20 = phi i32 [ 0, %1 ], [ 0, %3 ], [ 1, %17 ], [ 0, %8 ], [ 0, %12 ], !dbg !4588
  ret i32 %20, !dbg !4610
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #3 !dbg !4611 {
    #dbg_value(ptr %0, !4613, !DIExpression(), !4615)
  %2 = icmp eq ptr %0, null, !dbg !4616
  br i1 %2, label %19, label %3, !dbg !4618

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4619
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4619
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4621
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4622
  br i1 %7, label %8, label %19, !dbg !4623

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4624
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4625
    #dbg_value(ptr addrspace(271) %10, !4614, !DIExpression(), !4615)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !4626
  br i1 %11, label %19, label %12, !dbg !4628

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3712, !dbg !4629
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !4629
  %15 = and i32 %14, 1, !dbg !4631
  %16 = icmp eq i32 %15, 0, !dbg !4632
  br i1 %16, label %19, label %17, !dbg !4633

17:                                               ; preds = %12
  %18 = or i32 %14, 4, !dbg !4634
  store i32 %18, ptr addrspace(271) %13, align 16, !dbg !4635
  br label %19, !dbg !4636

19:                                               ; preds = %12, %8, %3, %1, %17
  %20 = phi i32 [ 0, %1 ], [ 0, %3 ], [ 1, %17 ], [ 0, %8 ], [ 0, %12 ], !dbg !4615
  ret i32 %20, !dbg !4637
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !4638 {
    #dbg_value(ptr %0, !4640, !DIExpression(), !4642)
  %2 = icmp eq ptr %0, null, !dbg !4643
  br i1 %2, label %16, label %3, !dbg !4645

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4646
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4646
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4648
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4649
  br i1 %7, label %8, label %16, !dbg !4650

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4651
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4652
    #dbg_value(ptr addrspace(271) %10, !4641, !DIExpression(), !4642)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !4653
  br i1 %11, label %16, label %12, !dbg !4655

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3712, !dbg !4656
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !4656
  %15 = and i32 %14, 1, !dbg !4658
  br label %16, !dbg !4642

16:                                               ; preds = %12, %8, %3, %1
  %17 = phi i32 [ 0, %1 ], [ 0, %3 ], [ %15, %12 ], [ 0, %8 ], !dbg !4642
  ret i32 %17, !dbg !4659
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4660 {
    #dbg_value(ptr %0, !4664, !DIExpression(), !4667)
    #dbg_value(ptr %1, !4665, !DIExpression(), !4667)
  %3 = icmp eq ptr %0, null, !dbg !4668
  br i1 %3, label %18, label %4, !dbg !4670

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4671
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4671
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4673
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4674
  br i1 %8, label %9, label %18, !dbg !4675

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4676
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4677
    #dbg_value(ptr addrspace(271) %11, !4666, !DIExpression(), !4667)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4678
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4678
  %14 = and i32 %13, 1, !dbg !4680
  %15 = icmp eq i32 %14, 0, !dbg !4681
  br i1 %15, label %18, label %16, !dbg !4682

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4683
  tail call void @Vec3_Copy(ptr noundef %17, ptr noundef %1) #9, !dbg !4684
  br label %18, !dbg !4685

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !4667
  ret i32 %19, !dbg !4686
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftChain_Warp(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4687 {
    #dbg_value(ptr %0, !4689, !DIExpression(), !4703)
    #dbg_value(ptr %1, !4690, !DIExpression(), !4703)
  %3 = icmp eq ptr %0, null, !dbg !4704
  br i1 %3, label %47, label %4, !dbg !4706

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4707
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4707
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4709
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4710
  br i1 %8, label %9, label %47, !dbg !4711

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4712
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4713
    #dbg_value(ptr addrspace(271) %11, !4691, !DIExpression(), !4703)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4714
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4714
  %14 = and i32 %13, 1, !dbg !4716
  %15 = icmp eq i32 %14, 0, !dbg !4717
  br i1 %15, label %47, label %16, !dbg !4718

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4719
  tail call void @Vec3_Copy(ptr noundef %17, ptr noundef %1) #9, !dbg !4720
    #dbg_value(ptr addrspace(271) %11, !4692, !DIExpression(), !4703)
    #dbg_value(i32 0, !4693, !DIExpression(), !4703)
  br label %18, !dbg !4721

18:                                               ; preds = %16, %43
  %19 = phi ptr addrspace(271) [ %11, %16 ], [ %45, %43 ]
  %20 = phi i32 [ 0, %16 ], [ %44, %43 ]
    #dbg_value(ptr addrspace(271) %19, !4692, !DIExpression(), !4703)
    #dbg_value(i32 %20, !4693, !DIExpression(), !4703)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 320, !dbg !4722
    #dbg_value(ptr addrspace(271) %21, !4694, !DIExpression(), !4723)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 424, !dbg !4724
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4724
  %24 = and i32 %23, 1, !dbg !4725
  %25 = icmp eq i32 %24, 0, !dbg !4726
  br i1 %25, label %43, label %26, !dbg !4727

26:                                               ; preds = %18
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 416, !dbg !4728
    #dbg_value(ptr addrspace(271) %27, !4699, !DIExpression(), !4729)
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !4730
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !4731
  br i1 %29, label %43, label %30, !dbg !4732

30:                                               ; preds = %26
  %31 = addrspacecast ptr addrspace(271) %21 to ptr
  br label %32, !dbg !4732

32:                                               ; preds = %30, %32
  %33 = phi ptr addrspace(271) [ %28, %30 ], [ %41, %32 ]
    #dbg_value(ptr addrspace(271) %33, !4698, !DIExpression(), !4723)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !4733
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !4735
  %36 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !4736
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !4737
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !4738
  tail call void @Vec3_Add4(ptr noundef %35, ptr noundef %17, ptr noundef %31, ptr noundef %36, ptr noundef %38) #9, !dbg !4739
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 44, !dbg !4740
  store float 1.000000e+00, ptr addrspace(271) %39, align 4, !dbg !4741
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 84, !dbg !4742
    #dbg_value(ptr addrspace(271) %40, !4699, !DIExpression(), !4729)
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !4730
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !4743
  br i1 %42, label %43, label %32, !dbg !4744, !llvm.loop !4745

43:                                               ; preds = %32, %26, %18
  %44 = add nuw nsw i32 %20, 1, !dbg !4748
    #dbg_value(i32 %44, !4693, !DIExpression(), !4703)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 208, !dbg !4749
    #dbg_value(ptr addrspace(271) %45, !4692, !DIExpression(), !4703)
  %46 = icmp eq i32 %44, 16, !dbg !4750
  br i1 %46, label %47, label %18, !dbg !4751, !llvm.loop !4752

47:                                               ; preds = %43, %9, %4, %2
  %48 = phi i32 [ 0, %2 ], [ 0, %9 ], [ 0, %4 ], [ 1, %43 ], !dbg !4703
  ret i32 %48, !dbg !4755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !4756 {
    #dbg_value(ptr %0, !4758, !DIExpression(), !4761)
    #dbg_value(ptr %1, !4759, !DIExpression(), !4761)
  %3 = icmp eq ptr %0, null, !dbg !4762
  br i1 %3, label %33, label %4, !dbg !4764

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4765
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4765
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4767
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4768
  br i1 %8, label %9, label %33, !dbg !4769

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4770
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4771
    #dbg_value(ptr addrspace(271) %11, !4760, !DIExpression(), !4761)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4772
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4772
  %14 = and i32 %13, 1, !dbg !4774
  %15 = icmp eq i32 %14, 0, !dbg !4775
  br i1 %15, label %33, label %16, !dbg !4776

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !4777
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4778
  tail call void @Vec3_Copy(ptr noundef %18, ptr noundef %1) #9, !dbg !4779
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !4780
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !4780
  %21 = fneg float %20, !dbg !4781
  %22 = tail call float @Mathf_Asin(float noundef %21) #9, !dbg !4782
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3764, !dbg !4783
  store float %22, ptr addrspace(271) %23, align 4, !dbg !4784
  %24 = load float, ptr addrspace(271) %17, align 16, !dbg !4785
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !4786
  %26 = load float, ptr addrspace(271) %25, align 8, !dbg !4786
  %27 = tail call float @Port_atan2f(float noundef %24, float noundef %26) #9, !dbg !4787
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3768, !dbg !4788
  store float %27, ptr addrspace(271) %28, align 8, !dbg !4789
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3648, !dbg !4790
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4791
  tail call void @Mtx_StoreIdentity(ptr noundef %30) #9, !dbg !4792
  %31 = load float, ptr addrspace(271) %23, align 4, !dbg !4793
  tail call void @Mtx_RotateX(ptr noundef %30, ptr noundef %30, float noundef %31) #9, !dbg !4794
  %32 = load float, ptr addrspace(271) %28, align 8, !dbg !4795
  tail call void @Mtx_RotateY(ptr noundef %30, ptr noundef %30, float noundef %32) #9, !dbg !4796
  br label %33, !dbg !4797

33:                                               ; preds = %9, %4, %2, %16
  %34 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !4761
  ret i32 %34, !dbg !4798
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #3 !dbg !4799 {
    #dbg_value(ptr %0, !4803, !DIExpression(), !4806)
    #dbg_value(float %1, !4804, !DIExpression(), !4806)
  %3 = icmp eq ptr %0, null, !dbg !4807
  br i1 %3, label %18, label %4, !dbg !4809

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4810
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4810
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4812
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4813
  br i1 %8, label %9, label %18, !dbg !4814

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4815
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4816
    #dbg_value(ptr addrspace(271) %11, !4805, !DIExpression(), !4806)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4817
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4817
  %14 = and i32 %13, 1, !dbg !4819
  %15 = icmp eq i32 %14, 0, !dbg !4820
  br i1 %15, label %18, label %16, !dbg !4821

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !4822
  store float %1, ptr addrspace(271) %17, align 4, !dbg !4823
  br label %18, !dbg !4824

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !4806
  ret i32 %19, !dbg !4825
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetParam3(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !4826 {
    #dbg_value(ptr %0, !4830, !DIExpression(), !4833)
    #dbg_value(i32 %1, !4831, !DIExpression(), !4833)
  %3 = icmp eq ptr %0, null, !dbg !4834
  br i1 %3, label %23, label %4, !dbg !4836

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4837
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4837
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4839
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4840
  br i1 %8, label %9, label %23, !dbg !4841

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4842
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4843
    #dbg_value(ptr addrspace(271) %11, !4832, !DIExpression(), !4833)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4844
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4844
  %14 = and i32 %13, 1, !dbg !4846
  %15 = icmp eq i32 %14, 0, !dbg !4847
  br i1 %15, label %23, label %16, !dbg !4848

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3728, !dbg !4849
  store i32 %1, ptr addrspace(271) %17, align 16, !dbg !4850
  %18 = icmp slt i32 %1, 3, !dbg !4851
  br i1 %18, label %21, label %19, !dbg !4853

19:                                               ; preds = %16
  %20 = icmp samesign ugt i32 %1, 7, !dbg !4854
  br i1 %20, label %21, label %23, !dbg !4856

21:                                               ; preds = %19, %16
  %22 = phi i32 [ 3, %16 ], [ 7, %19 ]
  store i32 %22, ptr addrspace(271) %17, align 16, !dbg !4857
  br label %23, !dbg !4858

23:                                               ; preds = %21, %19, %9, %4, %2
  %24 = phi i32 [ 0, %2 ], [ 0, %9 ], [ 0, %4 ], [ 1, %19 ], [ 1, %21 ], !dbg !4833
  ret i32 %24, !dbg !4858
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetParam5(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #3 !dbg !4859 {
    #dbg_value(ptr %0, !4861, !DIExpression(), !4864)
    #dbg_value(float %1, !4862, !DIExpression(), !4864)
  %3 = icmp eq ptr %0, null, !dbg !4865
  br i1 %3, label %18, label %4, !dbg !4867

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4868
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4868
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4870
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4871
  br i1 %8, label %9, label %18, !dbg !4872

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4873
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4874
    #dbg_value(ptr addrspace(271) %11, !4863, !DIExpression(), !4864)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4875
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4875
  %14 = and i32 %13, 1, !dbg !4877
  %15 = icmp eq i32 %14, 0, !dbg !4878
  br i1 %15, label %18, label %16, !dbg !4879

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3744, !dbg !4880
  store float %1, ptr addrspace(271) %17, align 16, !dbg !4881
  br label %18, !dbg !4882

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !4864
  ret i32 %19, !dbg !4883
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetParam6(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #3 !dbg !4884 {
    #dbg_value(ptr %0, !4886, !DIExpression(), !4889)
    #dbg_value(float %1, !4887, !DIExpression(), !4889)
  %3 = icmp eq ptr %0, null, !dbg !4890
  br i1 %3, label %18, label %4, !dbg !4892

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4893
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4893
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4895
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4896
  br i1 %8, label %9, label %18, !dbg !4897

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4898
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4899
    #dbg_value(ptr addrspace(271) %11, !4888, !DIExpression(), !4889)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4900
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !4900
  %14 = and i32 %13, 1, !dbg !4902
  %15 = icmp eq i32 %14, 0, !dbg !4903
  br i1 %15, label %18, label %16, !dbg !4904

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3748, !dbg !4905
  store float %1, ptr addrspace(271) %17, align 4, !dbg !4906
  br label %18, !dbg !4907

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !4889
  ret i32 %19, !dbg !4908
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetRes(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !4909 {
    #dbg_value(ptr %0, !4913, !DIExpression(), !4918)
    #dbg_value(i32 %1, !4914, !DIExpression(), !4918)
    #dbg_value(i32 %2, !4915, !DIExpression(), !4918)
    #dbg_value(i32 %3, !4916, !DIExpression(), !4918)
  %5 = icmp eq ptr %0, null, !dbg !4919
  br i1 %5, label %20, label %6, !dbg !4921

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4922
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !4922
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !4924
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4925
  br i1 %10, label %11, label %20, !dbg !4926

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4927
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !4928
    #dbg_value(ptr addrspace(271) %13, !4917, !DIExpression(), !4918)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3712, !dbg !4929
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !4929
  %16 = and i32 %15, 1, !dbg !4931
  %17 = icmp eq i32 %16, 0, !dbg !4932
  br i1 %17, label %20, label %18, !dbg !4933

18:                                               ; preds = %11
  %19 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4934
  tail call void @EftChain_SetTex(ptr noundef %19, i32 noundef %1, i32 noundef %2, i32 noundef %3) #9, !dbg !4935
  br label %20, !dbg !4936

20:                                               ; preds = %11, %6, %4, %18
  %21 = phi i32 [ 0, %4 ], [ 1, %18 ], [ 0, %6 ], [ 0, %11 ], !dbg !4918
  ret i32 %21, !dbg !4937
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetViewOnly(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #3 !dbg !4938 {
    #dbg_value(ptr %0, !4940, !DIExpression(), !4942)
  %2 = icmp eq ptr %0, null, !dbg !4943
  br i1 %2, label %19, label %3, !dbg !4945

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4946
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4946
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4948
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4949
  br i1 %7, label %8, label %19, !dbg !4950

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4951
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4952
    #dbg_value(ptr addrspace(271) %10, !4941, !DIExpression(), !4942)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !4953
  br i1 %11, label %19, label %12, !dbg !4955

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3712, !dbg !4956
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !4956
  %15 = and i32 %14, 1, !dbg !4958
  %16 = icmp eq i32 %15, 0, !dbg !4959
  br i1 %16, label %19, label %17, !dbg !4960

17:                                               ; preds = %12
  %18 = or i32 %14, 16, !dbg !4961
  store i32 %18, ptr addrspace(271) %13, align 16, !dbg !4962
  br label %19, !dbg !4963

19:                                               ; preds = %12, %8, %3, %1, %17
  %20 = phi i32 [ 0, %1 ], [ 0, %3 ], [ 1, %17 ], [ 0, %8 ], [ 0, %12 ], !dbg !4942
  ret i32 %20, !dbg !4964
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftChain_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !4965 {
    #dbg_value(ptr %0, !4967, !DIExpression(), !4970)
    #dbg_value(i32 %1, !4968, !DIExpression(), !4970)
  %3 = icmp eq ptr %0, null, !dbg !4971
  br i1 %3, label %21, label %4, !dbg !4973

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4974
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4974
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4976
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftChain_Update to ptr addrspace(271)), !dbg !4977
  br i1 %8, label %9, label %21, !dbg !4978

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4979
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !4980
    #dbg_value(ptr addrspace(271) %11, !4969, !DIExpression(), !4970)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !4981
  br i1 %12, label %21, label %13, !dbg !4983

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3712, !dbg !4984
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !4984
  %16 = and i32 %15, 1, !dbg !4986
  %17 = icmp eq i32 %16, 0, !dbg !4987
  br i1 %17, label %21, label %18, !dbg !4988

18:                                               ; preds = %13
  %19 = trunc i32 %1 to i8, !dbg !4989
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3716, !dbg !4990
  store i8 %19, ptr addrspace(271) %20, align 4, !dbg !4991
  br label %21, !dbg !4992

21:                                               ; preds = %13, %9, %4, %2, %18
  %22 = phi i32 [ 0, %2 ], [ 0, %4 ], [ 1, %18 ], [ 0, %9 ], [ 0, %13 ], !dbg !4970
  ret i32 %22, !dbg !4993
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRay_Create(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4994 {
  %2 = alloca %struct.EftRayArg, align 16, !DIAssignID !5021
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5021, ptr %2, !DIExpression(), !5022)
    #dbg_value(ptr %0, !5019, !DIExpression(), !5022)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !5023
  %3 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5024
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5026
  br i1 %4, label %11, label %5, !dbg !5027

5:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %2, ptr noundef nonnull align 16 dereferenceable(96) %0, i64 96, i1 false), !dbg !5028, !DIAssignID !5029
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5029, ptr %2, !DIExpression(), !5022)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 520, !dbg !5030
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !5030
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !5031
  %9 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %8, ptr noundef nonnull @gEftRayClass, ptr noundef nonnull %2) #9, !dbg !5032
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !5033
  br label %11, !dbg !5034

11:                                               ; preds = %1, %5
  %12 = phi ptr [ %10, %5 ], [ null, %1 ], !dbg !5022
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !5035
  ret ptr %12, !dbg !5036
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRay_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !5037 {
    #dbg_value(ptr %0, !5041, !DIExpression(), !5081)
    #dbg_value(ptr %1, !5042, !DIExpression(DW_OP_deref), !5081)
  %3 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5082
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5084
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !5085
  br i1 %6, label %26, label %7, !dbg !5085

7:                                                ; preds = %2
  %8 = load i8, ptr %0, align 4, !dbg !5086
  %9 = and i8 %8, 1, !dbg !5088
  %10 = icmp eq i8 %9, 0, !dbg !5089
  br i1 %10, label %11, label %26, !dbg !5090

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !5091
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !5091
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !5093
  %15 = icmp eq ptr addrspace(271) %14, addrspacecast (ptr @EftRay_Update to ptr addrspace(271)), !dbg !5094
  br i1 %15, label %16, label %26, !dbg !5095

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5096
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !5097
    #dbg_value(ptr addrspace(271) %18, !5043, !DIExpression(), !5081)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1300, !dbg !5098
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !5098
  %21 = and i32 %20, 12, !dbg !5100
  %22 = icmp eq i32 %21, 0, !dbg !5100
  br i1 %22, label %23, label %26, !dbg !5100

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1152, !dbg !5101
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !5102
  tail call void @Vec4_Copy(ptr noundef %25, ptr noundef %1) #9, !dbg !5103
  br label %26, !dbg !5104

26:                                               ; preds = %16, %11, %7, %2, %23
  %27 = phi i32 [ 0, %7 ], [ 0, %2 ], [ 0, %16 ], [ 0, %11 ], [ 1, %23 ], !dbg !5081
  ret i32 %27, !dbg !5105
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_Update(ptr noundef %0) #0 !dbg !5106 {
    #dbg_value(ptr %0, !5108, !DIExpression(), !5117)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5118
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !5119
    #dbg_value(ptr addrspace(271) %3, !5109, !DIExpression(), !5117)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1292, !dbg !5120
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !5120
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1304, !dbg !5122
  %7 = load i8, ptr addrspace(271) %6, align 8, !dbg !5122
  %8 = zext i8 %7 to i32, !dbg !5123
  %9 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %5, i32 noundef %8) #9, !dbg !5124
  %10 = icmp eq i32 %9, 0, !dbg !5125
  br i1 %10, label %11, label %169, !dbg !5126

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1296, !dbg !5127
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !5127
  %14 = icmp sgt i32 %13, 0, !dbg !5129
  br i1 %14, label %15, label %17, !dbg !5130

15:                                               ; preds = %11
  %16 = add nsw i32 %13, -1, !dbg !5131
  store i32 %16, ptr addrspace(271) %12, align 16, !dbg !5133
  br label %169, !dbg !5134

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1300, !dbg !5135
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !5135
  %20 = and i32 %19, 1, !dbg !5137
  %21 = icmp eq i32 %20, 0, !dbg !5138
  br i1 %21, label %29, label %22, !dbg !5139

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1252, !dbg !5140
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !5142
  %25 = fadd float %24, 0xBFA1111100000000, !dbg !5143
  store float %25, ptr addrspace(271) %23, align 4, !dbg !5144
  %26 = fcmp olt float %25, 0.000000e+00, !dbg !5145
  br i1 %26, label %27, label %29, !dbg !5147

27:                                               ; preds = %22
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !5148
  %28 = or i32 %19, 2, !dbg !5150
  store i32 %28, ptr addrspace(271) %18, align 4, !dbg !5151
  br label %29, !dbg !5152

29:                                               ; preds = %22, %27, %17
  %30 = phi i32 [ %19, %22 ], [ %28, %27 ], [ %19, %17 ], !dbg !5153
  %31 = and i32 %30, 2, !dbg !5155
  %32 = icmp eq i32 %31, 0, !dbg !5156
  br i1 %32, label %46, label %33, !dbg !5157

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1260, !dbg !5158
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !5158
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1256, !dbg !5160
  %37 = load float, ptr addrspace(271) %36, align 8, !dbg !5161
  %38 = fsub float %37, %35, !dbg !5162
  store float %38, ptr addrspace(271) %36, align 8, !dbg !5163
  %39 = fcmp olt float %38, 0.000000e+00, !dbg !5164
  br i1 %39, label %40, label %46, !dbg !5166

40:                                               ; preds = %33
  store float 0.000000e+00, ptr addrspace(271) %36, align 8, !dbg !5167
  %41 = or i32 %30, 4, !dbg !5169
  store i32 %41, ptr addrspace(271) %18, align 4, !dbg !5170
  %42 = and i32 %30, 16, !dbg !5171
  %43 = icmp eq i32 %42, 0, !dbg !5173
  br i1 %43, label %46, label %44, !dbg !5174

44:                                               ; preds = %40
  %45 = or i32 %30, 12, !dbg !5175
  store i32 %45, ptr addrspace(271) %18, align 4, !dbg !5177
  br label %46, !dbg !5178

46:                                               ; preds = %33, %44, %40, %29
  %47 = phi i32 [ %30, %33 ], [ %45, %44 ], [ %41, %40 ], [ %30, %29 ], !dbg !5179
  %48 = and i32 %47, 8, !dbg !5181
  %49 = icmp eq i32 %48, 0, !dbg !5182
  br i1 %49, label %51, label %50, !dbg !5183

50:                                               ; preds = %46
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #9, !dbg !5184
  br label %169, !dbg !5186

51:                                               ; preds = %46
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1288, !dbg !5187
  %53 = load i32, ptr addrspace(271) %52, align 8, !dbg !5188
  switch i32 %53, label %169 [
    i32 0, label %54
    i32 1, label %62
    i32 2, label %90
    i32 3, label %135
  ], !dbg !5189

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1248, !dbg !5190
  %56 = load float, ptr addrspace(271) %55, align 16, !dbg !5190
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1168, !dbg !5191
  %58 = load float, ptr addrspace(271) %57, align 16, !dbg !5192
  %59 = fsub float %58, %56, !dbg !5193
  store float %59, ptr addrspace(271) %57, align 16, !dbg !5194
  %60 = fcmp olt float %59, 0.000000e+00, !dbg !5195
  br i1 %60, label %61, label %169, !dbg !5197

61:                                               ; preds = %54
  store float 0.000000e+00, ptr addrspace(271) %57, align 16, !dbg !5198
  br label %169, !dbg !5200

62:                                               ; preds = %51
  %63 = tail call i32 @Port_Rand() #9, !dbg !5201
  %64 = srem i32 %63, 360, !dbg !5202
  %65 = sitofp i32 %64 to float, !dbg !5203
  %66 = fmul float %65, 0x400921FB40000000, !dbg !5204
  %67 = fdiv float %66, 1.800000e+02, !dbg !5205
  %68 = tail call float @EftMath_WrapAngle(float noundef %67) #9, !dbg !5206
    #dbg_value(float %68, !5112, !DIExpression(), !5117)
    #dbg_value(ptr addrspace(271) %3, !5110, !DIExpression(), !5117)
    #dbg_value(i32 0, !5113, !DIExpression(), !5117)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1276
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !5207
  %71 = icmp sgt i32 %70, 0, !dbg !5209
  br i1 %71, label %72, label %169, !dbg !5210

72:                                               ; preds = %62
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1272
  br label %74, !dbg !5210

74:                                               ; preds = %72, %74
  %75 = phi i32 [ 0, %72 ], [ %86, %74 ]
  %76 = phi ptr addrspace(271) [ %3, %72 ], [ %87, %74 ]
    #dbg_value(i32 %75, !5113, !DIExpression(), !5117)
    #dbg_value(ptr addrspace(271) %76, !5110, !DIExpression(), !5117)
  %77 = tail call i32 @Port_Rand() #9, !dbg !5211
  %78 = load i32, ptr addrspace(271) %73, align 8, !dbg !5213
  %79 = srem i32 %77, %78, !dbg !5214
  %80 = trunc i32 %79 to i8, !dbg !5215
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 3, !dbg !5216
  store i8 %80, ptr addrspace(271) %81, align 1, !dbg !5217
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 4, !dbg !5218
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !5218
  %84 = fadd float %68, %83, !dbg !5219
  %85 = tail call float @EftMath_WrapAngle(float noundef %84) #9, !dbg !5220
  store float %85, ptr addrspace(271) %82, align 4, !dbg !5221
  %86 = add nuw nsw i32 %75, 1, !dbg !5222
    #dbg_value(i32 %86, !5113, !DIExpression(), !5117)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 24, !dbg !5223
    #dbg_value(ptr addrspace(271) %87, !5110, !DIExpression(), !5117)
  %88 = load i32, ptr addrspace(271) %69, align 4, !dbg !5207
  %89 = icmp slt i32 %86, %88, !dbg !5224
  br i1 %89, label %74, label %169, !dbg !5225, !llvm.loop !5226

90:                                               ; preds = %51
  %91 = load i32, ptr addrspace(271) %4, align 4, !dbg !5229
  %92 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %91) #9, !dbg !5230
    #dbg_value(i32 %92, !5114, !DIExpression(), !5231)
  %93 = load i32, ptr addrspace(271) %4, align 4, !dbg !5232
  %94 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %93) #9, !dbg !5234
  %95 = icmp sgt i32 %94, -1, !dbg !5235
  br i1 %95, label %96, label %101, !dbg !5236

96:                                               ; preds = %90
  %97 = load i32, ptr addrspace(271) %4, align 4, !dbg !5237
  %98 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %97) #9, !dbg !5239
  %99 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %98) #9, !dbg !5240
  %100 = add nsw i32 %99, %92, !dbg !5241
    #dbg_value(i32 %100, !5114, !DIExpression(), !5231)
  br label %101, !dbg !5242

101:                                              ; preds = %96, %90
  %102 = phi i32 [ %100, %96 ], [ %92, %90 ], !dbg !5231
    #dbg_value(i32 %102, !5114, !DIExpression(), !5231)
  %103 = icmp eq i32 %102, 0, !dbg !5243
  br i1 %103, label %107, label %104, !dbg !5245

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1252, !dbg !5246
  store float -1.000000e+00, ptr addrspace(271) %105, align 4, !dbg !5248
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1256, !dbg !5249
  store float -1.000000e+00, ptr addrspace(271) %106, align 8, !dbg !5250
  br label %107, !dbg !5251

107:                                              ; preds = %104, %101
  %108 = tail call i32 @Port_Rand() #9, !dbg !5252
  %109 = srem i32 %108, 360, !dbg !5253
  %110 = sitofp i32 %109 to float, !dbg !5254
  %111 = fmul float %110, 0x400921FB40000000, !dbg !5255
  %112 = fdiv float %111, 1.800000e+02, !dbg !5256
  %113 = tail call float @EftMath_WrapAngle(float noundef %112) #9, !dbg !5257
    #dbg_value(float %113, !5112, !DIExpression(), !5117)
    #dbg_value(ptr addrspace(271) %3, !5110, !DIExpression(), !5117)
    #dbg_value(i32 0, !5113, !DIExpression(), !5117)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1276
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !5258
  %116 = icmp sgt i32 %115, 0, !dbg !5260
  br i1 %116, label %117, label %169, !dbg !5261

117:                                              ; preds = %107
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1272
  br label %119, !dbg !5261

119:                                              ; preds = %117, %119
  %120 = phi i32 [ 0, %117 ], [ %131, %119 ]
  %121 = phi ptr addrspace(271) [ %3, %117 ], [ %132, %119 ]
    #dbg_value(i32 %120, !5113, !DIExpression(), !5117)
    #dbg_value(ptr addrspace(271) %121, !5110, !DIExpression(), !5117)
  %122 = tail call i32 @Port_Rand() #9, !dbg !5262
  %123 = load i32, ptr addrspace(271) %118, align 8, !dbg !5264
  %124 = srem i32 %122, %123, !dbg !5265
  %125 = trunc i32 %124 to i8, !dbg !5266
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 3, !dbg !5267
  store i8 %125, ptr addrspace(271) %126, align 1, !dbg !5268
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !5269
  %128 = load float, ptr addrspace(271) %127, align 4, !dbg !5269
  %129 = fadd float %113, %128, !dbg !5270
  %130 = tail call float @EftMath_WrapAngle(float noundef %129) #9, !dbg !5271
  store float %130, ptr addrspace(271) %127, align 4, !dbg !5272
  %131 = add nuw nsw i32 %120, 1, !dbg !5273
    #dbg_value(i32 %131, !5113, !DIExpression(), !5117)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 24, !dbg !5274
    #dbg_value(ptr addrspace(271) %132, !5110, !DIExpression(), !5117)
  %133 = load i32, ptr addrspace(271) %114, align 4, !dbg !5258
  %134 = icmp slt i32 %131, %133, !dbg !5275
  br i1 %134, label %119, label %169, !dbg !5276, !llvm.loop !5277

135:                                              ; preds = %51
  %136 = tail call i32 @EftCam_IsActive() #9, !dbg !5280
  %137 = icmp eq i32 %136, 0, !dbg !5282
  br i1 %137, label %141, label %138, !dbg !5283

138:                                              ; preds = %135
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1252, !dbg !5284
  store float -1.000000e+00, ptr addrspace(271) %139, align 4, !dbg !5286
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1256, !dbg !5287
  store float -1.000000e+00, ptr addrspace(271) %140, align 8, !dbg !5288
  br label %141, !dbg !5289

141:                                              ; preds = %138, %135
  %142 = tail call i32 @Port_Rand() #9, !dbg !5290
  %143 = srem i32 %142, 360, !dbg !5291
  %144 = sitofp i32 %143 to float, !dbg !5292
  %145 = fmul float %144, 0x400921FB40000000, !dbg !5293
  %146 = fdiv float %145, 1.800000e+02, !dbg !5294
  %147 = tail call float @EftMath_WrapAngle(float noundef %146) #9, !dbg !5295
    #dbg_value(float %147, !5112, !DIExpression(), !5117)
    #dbg_value(ptr addrspace(271) %3, !5110, !DIExpression(), !5117)
    #dbg_value(i32 0, !5113, !DIExpression(), !5117)
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1276
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !5296
  %150 = icmp sgt i32 %149, 0, !dbg !5298
  br i1 %150, label %151, label %169, !dbg !5299

151:                                              ; preds = %141
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1272
  br label %153, !dbg !5299

153:                                              ; preds = %151, %153
  %154 = phi i32 [ 0, %151 ], [ %165, %153 ]
  %155 = phi ptr addrspace(271) [ %3, %151 ], [ %166, %153 ]
    #dbg_value(i32 %154, !5113, !DIExpression(), !5117)
    #dbg_value(ptr addrspace(271) %155, !5110, !DIExpression(), !5117)
  %156 = tail call i32 @Port_Rand() #9, !dbg !5300
  %157 = load i32, ptr addrspace(271) %152, align 8, !dbg !5302
  %158 = srem i32 %156, %157, !dbg !5303
  %159 = trunc i32 %158 to i8, !dbg !5304
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 3, !dbg !5305
  store i8 %159, ptr addrspace(271) %160, align 1, !dbg !5306
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 4, !dbg !5307
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !5307
  %163 = fadd float %147, %162, !dbg !5308
  %164 = tail call float @EftMath_WrapAngle(float noundef %163) #9, !dbg !5309
  store float %164, ptr addrspace(271) %161, align 4, !dbg !5310
  %165 = add nuw nsw i32 %154, 1, !dbg !5311
    #dbg_value(i32 %165, !5113, !DIExpression(), !5117)
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 24, !dbg !5312
    #dbg_value(ptr addrspace(271) %166, !5110, !DIExpression(), !5117)
  %167 = load i32, ptr addrspace(271) %148, align 4, !dbg !5296
  %168 = icmp slt i32 %165, %167, !dbg !5313
  br i1 %168, label %153, label %169, !dbg !5314, !llvm.loop !5315

169:                                              ; preds = %153, %119, %74, %141, %107, %62, %51, %61, %54, %1, %50, %15
  ret void, !dbg !5318
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRay_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #3 !dbg !5319 {
    #dbg_value(ptr %0, !5321, !DIExpression(), !5323)
  %2 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5324
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !5326
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !5327
  br i1 %5, label %21, label %6, !dbg !5327

6:                                                ; preds = %1
  %7 = load i8, ptr %0, align 4, !dbg !5328
  %8 = and i8 %7, 1, !dbg !5330
  %9 = icmp eq i8 %8, 0, !dbg !5331
  br i1 %9, label %10, label %21, !dbg !5332

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !5333
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !5333
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !5335
  %14 = icmp eq ptr addrspace(271) %13, addrspacecast (ptr @EftRay_Update to ptr addrspace(271)), !dbg !5336
  br i1 %14, label %15, label %21, !dbg !5337

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5338
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !5339
    #dbg_value(ptr addrspace(271) %17, !5322, !DIExpression(), !5323)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1300, !dbg !5340
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !5341
  %20 = or i32 %19, 18, !dbg !5342
  store i32 %20, ptr addrspace(271) %18, align 4, !dbg !5343
  br label %21, !dbg !5344

21:                                               ; preds = %10, %6, %1, %15
  %22 = phi i32 [ 0, %6 ], [ 0, %1 ], [ 0, %10 ], [ 1, %15 ], !dbg !5323
  ret i32 %22, !dbg !5345
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRay_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !5346 {
    #dbg_value(ptr %0, !5348, !DIExpression(), !5351)
    #dbg_value(i32 %1, !5349, !DIExpression(), !5351)
  %3 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5352
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5354
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !5355
  br i1 %6, label %21, label %7, !dbg !5355

7:                                                ; preds = %2
  %8 = load i8, ptr %0, align 4, !dbg !5356
  %9 = and i8 %8, 1, !dbg !5358
  %10 = icmp eq i8 %9, 0, !dbg !5359
  br i1 %10, label %11, label %21, !dbg !5360

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !5361
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !5361
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !5363
  %15 = icmp eq ptr addrspace(271) %14, addrspacecast (ptr @EftRay_Update to ptr addrspace(271)), !dbg !5364
  br i1 %15, label %16, label %21, !dbg !5365

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5366
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !5367
    #dbg_value(ptr addrspace(271) %18, !5350, !DIExpression(), !5351)
  %19 = trunc i32 %1 to i8, !dbg !5368
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1304, !dbg !5369
  store i8 %19, ptr addrspace(271) %20, align 8, !dbg !5370
  br label %21, !dbg !5371

21:                                               ; preds = %11, %7, %2, %16
  %22 = phi i32 [ 0, %7 ], [ 0, %2 ], [ 0, %11 ], [ 1, %16 ], !dbg !5351
  ret i32 %22, !dbg !5372
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRay_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #3 !dbg !5373 {
    #dbg_value(ptr %0, !5375, !DIExpression(), !5377)
  %2 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5378
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !5380
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !5381
  br i1 %5, label %24, label %6, !dbg !5381

6:                                                ; preds = %1
  %7 = load i8, ptr %0, align 4, !dbg !5382
  %8 = and i8 %7, 1, !dbg !5384
  %9 = icmp eq i8 %8, 0, !dbg !5385
  br i1 %9, label %10, label %24, !dbg !5386

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !5387
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !5387
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !5389
  %14 = icmp eq ptr addrspace(271) %13, addrspacecast (ptr @EftRay_Update to ptr addrspace(271)), !dbg !5390
  br i1 %14, label %15, label %24, !dbg !5391

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5392
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !5393
    #dbg_value(ptr addrspace(271) %17, !5376, !DIExpression(), !5377)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1300, !dbg !5394
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !5394
  %20 = and i32 %19, 4, !dbg !5396
  %21 = icmp eq i32 %20, 0, !dbg !5397
  br i1 %21, label %24, label %22, !dbg !5398

22:                                               ; preds = %15
  %23 = or i32 %19, 8, !dbg !5399
  store i32 %23, ptr addrspace(271) %18, align 4, !dbg !5401
  br label %24, !dbg !5402

24:                                               ; preds = %15, %10, %6, %1, %22
  %25 = phi i32 [ 0, %6 ], [ 0, %1 ], [ 1, %15 ], [ 0, %22 ], [ 0, %10 ], !dbg !5377
  ret i32 %25, !dbg !5403
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRay_StartHitDefault(i32 noundef %0, ptr dead_on_return noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !5404 {
  %3 = alloca %struct.EftRayArg, align 16, !DIAssignID !5410
  %4 = alloca %struct.EftRayArg, align 16, !DIAssignID !5411
  %5 = alloca %struct.EftTVec, align 16
    #dbg_value(i32 %0, !5408, !DIExpression(), !5412)
    #dbg_value(ptr %1, !5409, !DIExpression(DW_OP_deref), !5412)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !5413
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) %1, i64 16, i1 false), !dbg !5414
    #dbg_assign(i1 poison, !5415, !DIExpression(), !5411, ptr %4, !DIExpression(), !5426)
    #dbg_value(i32 %0, !5420, !DIExpression(), !5426)
    #dbg_value(ptr %5, !5421, !DIExpression(DW_OP_deref), !5426)
    #dbg_value(i32 0, !5422, !DIExpression(), !5426)
    #dbg_value(i32 10, !5423, !DIExpression(), !5426)
    #dbg_value(i32 0, !5424, !DIExpression(), !5426)
    #dbg_value(float 5.000000e-01, !5425, !DIExpression(), !5426)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !5428
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #9, !dbg !5429
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !5430
  store i32 192, ptr %6, align 16, !dbg !5431, !DIAssignID !5432
    #dbg_assign(i32 192, !5415, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5432, ptr %6, !DIExpression(), !5426)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 72, !dbg !5433
  store i32 0, ptr %7, align 8, !dbg !5434, !DIAssignID !5435
    #dbg_assign(i32 0, !5415, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !5435, ptr %7, !DIExpression(), !5426)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !5436
  store i32 10, ptr %8, align 4, !dbg !5437, !DIAssignID !5438
    #dbg_assign(i32 10, !5415, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !5438, ptr %8, !DIExpression(), !5426)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !5439
  store i32 192, ptr %9, align 4, !dbg !5440, !DIAssignID !5441
    #dbg_assign(i32 192, !5415, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5441, ptr %9, !DIExpression(), !5426)
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !5442
  store i32 192, ptr %10, align 8, !dbg !5443, !DIAssignID !5444
    #dbg_assign(i32 192, !5415, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5444, ptr %10, !DIExpression(), !5426)
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !5445
  store i32 112, ptr %11, align 4, !dbg !5446, !DIAssignID !5447
    #dbg_assign(i32 112, !5415, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5447, ptr %11, !DIExpression(), !5426)
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !5448
  store float 6.000000e+01, ptr %12, align 4, !dbg !5449, !DIAssignID !5450
    #dbg_assign(float 6.000000e+01, !5415, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5450, ptr %12, !DIExpression(), !5426)
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !5451
  store float 0x3FD3333320000000, ptr %13, align 8, !dbg !5452, !DIAssignID !5453
    #dbg_assign(float 0x3FD3333320000000, !5415, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5453, ptr %13, !DIExpression(), !5426)
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !5454
  store float 0xBFF3333320000000, ptr %14, align 4, !dbg !5455, !DIAssignID !5456
    #dbg_assign(float 0xBFF3333320000000, !5415, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5456, ptr %14, !DIExpression(), !5426)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !5457
  store float 5.000000e-01, ptr %15, align 16, !dbg !5458, !DIAssignID !5459
    #dbg_assign(float 5.000000e-01, !5415, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5459, ptr %15, !DIExpression(), !5426)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !5460
  store i32 %0, ptr %16, align 4, !dbg !5461, !DIAssignID !5462
    #dbg_assign(i32 %0, !5415, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5462, ptr %16, !DIExpression(), !5426)
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !5463
  store float 0x3FD3333320000000, ptr %17, align 16, !dbg !5464, !DIAssignID !5465
    #dbg_assign(float 0x3FD3333320000000, !5415, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !5465, ptr %17, !DIExpression(), !5426)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !5466
  store i32 1, ptr %18, align 4, !dbg !5467, !DIAssignID !5468
    #dbg_assign(i32 1, !5415, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5468, ptr %18, !DIExpression(), !5426)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !5469
  store i32 36, ptr %19, align 8, !dbg !5470, !DIAssignID !5471
    #dbg_assign(i32 36, !5415, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5471, ptr %19, !DIExpression(), !5426)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !5472
  store i32 1, ptr %20, align 16, !dbg !5473, !DIAssignID !5474
    #dbg_assign(i32 1, !5415, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !5474, ptr %20, !DIExpression(), !5426)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !5475
  store i32 0, ptr %21, align 4, !dbg !5476, !DIAssignID !5477
    #dbg_assign(i32 0, !5415, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !5477, ptr %21, !DIExpression(), !5426)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 80, !dbg !5478
  store i32 1, ptr %22, align 16, !dbg !5479, !DIAssignID !5480
    #dbg_assign(i32 1, !5415, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !5480, ptr %22, !DIExpression(), !5426)
  %23 = load float, ptr %5, align 16, !dbg !5481
  store float %23, ptr %4, align 16, !dbg !5482, !DIAssignID !5483
    #dbg_assign(float %23, !5415, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5483, ptr %4, !DIExpression(), !5426)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !5484
  %25 = load float, ptr %24, align 4, !dbg !5485
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !5486
  store float %25, ptr %26, align 4, !dbg !5487, !DIAssignID !5488
    #dbg_assign(float %25, !5415, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5488, ptr %26, !DIExpression(), !5426)
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !5489
  %28 = load float, ptr %27, align 8, !dbg !5490
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !5491
  store float %28, ptr %29, align 8, !dbg !5492, !DIAssignID !5493
    #dbg_assign(float %28, !5415, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5493, ptr %29, !DIExpression(), !5426)
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !5494
  %31 = load float, ptr %30, align 4, !dbg !5495
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !5496
  store float %31, ptr %32, align 4, !dbg !5497, !DIAssignID !5498
    #dbg_assign(float %31, !5415, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5498, ptr %32, !DIExpression(), !5426)
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5410, ptr %3, !DIExpression(), !5499)
    #dbg_value(ptr %4, !5019, !DIExpression(), !5499)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !5501
  %33 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5502
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !5503
  br i1 %34, label %41, label %35, !dbg !5504

35:                                               ; preds = %2
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %3, ptr noundef nonnull readonly align 16 dereferenceable(96) %4, i64 96, i1 false), !dbg !5505, !DIAssignID !5506
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5506, ptr %3, !DIExpression(), !5499)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 520, !dbg !5507
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 8, !dbg !5507
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !5508
  %39 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %38, ptr noundef nonnull @gEftRayClass, ptr noundef nonnull %3) #9, !dbg !5509
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !5510
  br label %41, !dbg !5511

41:                                               ; preds = %2, %35
  %42 = phi ptr [ %40, %35 ], [ null, %2 ], !dbg !5499
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !5512
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !5513
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !5413
  ret ptr %42, !dbg !5514
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRay_StartHit(i32 noundef %0, ptr dead_on_return noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !5416 {
  %7 = alloca %struct.EftRayArg, align 16, !DIAssignID !5515
  %8 = alloca %struct.EftRayArg, align 16, !DIAssignID !5516
    #dbg_assign(i1 poison, !5415, !DIExpression(), !5516, ptr %8, !DIExpression(), !5517)
    #dbg_value(i32 %0, !5420, !DIExpression(), !5517)
    #dbg_value(ptr %1, !5421, !DIExpression(DW_OP_deref), !5517)
    #dbg_value(i32 %2, !5422, !DIExpression(), !5517)
    #dbg_value(i32 %3, !5423, !DIExpression(), !5517)
    #dbg_value(i32 %4, !5424, !DIExpression(), !5517)
    #dbg_value(float %5, !5425, !DIExpression(), !5517)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !5518
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %1) #9, !dbg !5519
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !5520
  store i32 192, ptr %9, align 16, !dbg !5521, !DIAssignID !5522
    #dbg_assign(i32 192, !5415, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5522, ptr %9, !DIExpression(), !5517)
  %10 = sitofp i32 %2 to float, !dbg !5523
  %11 = fptosi float %10 to i32, !dbg !5524
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 72, !dbg !5525
  store i32 %11, ptr %12, align 8, !dbg !5526, !DIAssignID !5527
    #dbg_assign(i32 %11, !5415, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !5527, ptr %12, !DIExpression(), !5517)
  %13 = sitofp i32 %3 to float, !dbg !5528
  %14 = fptosi float %13 to i32, !dbg !5529
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 76, !dbg !5530
  store i32 %14, ptr %15, align 4, !dbg !5531, !DIAssignID !5532
    #dbg_assign(i32 %14, !5415, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !5532, ptr %15, !DIExpression(), !5517)
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !5533
  store i32 192, ptr %16, align 4, !dbg !5534, !DIAssignID !5535
    #dbg_assign(i32 192, !5415, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5535, ptr %16, !DIExpression(), !5517)
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !5536
  store i32 192, ptr %17, align 8, !dbg !5537, !DIAssignID !5538
    #dbg_assign(i32 192, !5415, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5538, ptr %17, !DIExpression(), !5517)
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 28, !dbg !5539
  store i32 112, ptr %18, align 4, !dbg !5540, !DIAssignID !5541
    #dbg_assign(i32 112, !5415, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5541, ptr %18, !DIExpression(), !5517)
  %19 = getelementptr inbounds nuw i8, ptr %8, i64 36, !dbg !5542
  store float 6.000000e+01, ptr %19, align 4, !dbg !5543, !DIAssignID !5544
    #dbg_assign(float 6.000000e+01, !5415, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5544, ptr %19, !DIExpression(), !5517)
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 40, !dbg !5545
  store float 0x3FD3333320000000, ptr %20, align 8, !dbg !5546, !DIAssignID !5547
    #dbg_assign(float 0x3FD3333320000000, !5415, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5547, ptr %20, !DIExpression(), !5517)
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 44, !dbg !5548
  store float 0xBFF3333320000000, ptr %21, align 4, !dbg !5549, !DIAssignID !5550
    #dbg_assign(float 0xBFF3333320000000, !5415, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5550, ptr %21, !DIExpression(), !5517)
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !5551
  store float %5, ptr %22, align 16, !dbg !5552, !DIAssignID !5553
    #dbg_assign(float %5, !5415, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5553, ptr %22, !DIExpression(), !5517)
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 60, !dbg !5554
  store i32 %0, ptr %23, align 4, !dbg !5555, !DIAssignID !5556
    #dbg_assign(i32 %0, !5415, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5556, ptr %23, !DIExpression(), !5517)
  %24 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !5557
  store float 0x3FD3333320000000, ptr %24, align 16, !dbg !5558, !DIAssignID !5559
    #dbg_assign(float 0x3FD3333320000000, !5415, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !5559, ptr %24, !DIExpression(), !5517)
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 52, !dbg !5560
  store i32 1, ptr %25, align 4, !dbg !5561, !DIAssignID !5562
    #dbg_assign(i32 1, !5415, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5562, ptr %25, !DIExpression(), !5517)
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 56, !dbg !5563
  store i32 36, ptr %26, align 8, !dbg !5564, !DIAssignID !5565
    #dbg_assign(i32 36, !5415, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5565, ptr %26, !DIExpression(), !5517)
  %27 = getelementptr inbounds nuw i8, ptr %8, i64 64, !dbg !5566
  store i32 1, ptr %27, align 16, !dbg !5567, !DIAssignID !5568
    #dbg_assign(i32 1, !5415, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !5568, ptr %27, !DIExpression(), !5517)
  %28 = getelementptr inbounds nuw i8, ptr %8, i64 68, !dbg !5569
  store i32 0, ptr %28, align 4, !dbg !5570, !DIAssignID !5571
    #dbg_assign(i32 0, !5415, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !5571, ptr %28, !DIExpression(), !5517)
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 80, !dbg !5572
  store i32 1, ptr %29, align 16, !dbg !5573, !DIAssignID !5574
    #dbg_assign(i32 1, !5415, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !5574, ptr %29, !DIExpression(), !5517)
  %30 = load float, ptr %1, align 16, !dbg !5575
  store float %30, ptr %8, align 16, !dbg !5576, !DIAssignID !5577
    #dbg_assign(float %30, !5415, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5577, ptr %8, !DIExpression(), !5517)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !5578
  %32 = load float, ptr %31, align 4, !dbg !5579
  %33 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !5580
  store float %32, ptr %33, align 4, !dbg !5581, !DIAssignID !5582
    #dbg_assign(float %32, !5415, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5582, ptr %33, !DIExpression(), !5517)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !5583
  %35 = load float, ptr %34, align 8, !dbg !5584
  %36 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !5585
  store float %35, ptr %36, align 8, !dbg !5586, !DIAssignID !5587
    #dbg_assign(float %35, !5415, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5587, ptr %36, !DIExpression(), !5517)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !5588
  %38 = load float, ptr %37, align 4, !dbg !5589
  %39 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !5590
  store float %38, ptr %39, align 4, !dbg !5591, !DIAssignID !5592
    #dbg_assign(float %38, !5415, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5592, ptr %39, !DIExpression(), !5517)
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5515, ptr %7, !DIExpression(), !5593)
    #dbg_value(ptr %8, !5019, !DIExpression(), !5593)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !5595
  %40 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5596
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !5597
  br i1 %41, label %48, label %42, !dbg !5598

42:                                               ; preds = %6
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %7, ptr noundef nonnull readonly align 16 dereferenceable(96) %8, i64 96, i1 false), !dbg !5599, !DIAssignID !5600
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5600, ptr %7, !DIExpression(), !5593)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !5601
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 8, !dbg !5601
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !5602
  %46 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %45, ptr noundef nonnull @gEftRayClass, ptr noundef nonnull %7) #9, !dbg !5603
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !5604
  br label %48, !dbg !5605

48:                                               ; preds = %6, %42
  %49 = phi ptr [ %47, %42 ], [ null, %6 ], !dbg !5593
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !5606
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !5607
  ret ptr %49, !dbg !5608
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRay_StartScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !5609 {
  %5 = alloca %struct.EftRayArg, align 16, !DIAssignID !5618
  %6 = alloca %struct.EftRayArg, align 16, !DIAssignID !5619
    #dbg_assign(i1 poison, !5617, !DIExpression(), !5619, ptr %6, !DIExpression(), !5620)
    #dbg_value(i32 %0, !5613, !DIExpression(), !5620)
    #dbg_value(i32 %1, !5614, !DIExpression(), !5620)
    #dbg_value(i32 %2, !5615, !DIExpression(), !5620)
    #dbg_value(float %3, !5616, !DIExpression(), !5620)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !5621
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #9, !dbg !5622
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !5623
  store i32 192, ptr %7, align 16, !dbg !5624, !DIAssignID !5625
    #dbg_assign(i32 192, !5617, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5625, ptr %7, !DIExpression(), !5620)
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !5626
  store i32 192, ptr %8, align 4, !dbg !5627, !DIAssignID !5628
    #dbg_assign(i32 192, !5617, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5628, ptr %8, !DIExpression(), !5620)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !5629
  store i32 192, ptr %9, align 8, !dbg !5630, !DIAssignID !5631
    #dbg_assign(i32 192, !5617, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5631, ptr %9, !DIExpression(), !5620)
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !5632
  store i32 128, ptr %10, align 4, !dbg !5633, !DIAssignID !5634
    #dbg_assign(i32 128, !5617, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5634, ptr %10, !DIExpression(), !5620)
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !5635
  store float %3, ptr %11, align 16, !dbg !5636, !DIAssignID !5637
    #dbg_assign(float %3, !5617, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5637, ptr %11, !DIExpression(), !5620)
  %12 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !5638
  store float 8.000000e+02, ptr %12, align 4, !dbg !5639, !DIAssignID !5640
    #dbg_assign(float 8.000000e+02, !5617, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5640, ptr %12, !DIExpression(), !5620)
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !5641
  store float 1.500000e+00, ptr %13, align 8, !dbg !5642, !DIAssignID !5643
    #dbg_assign(float 1.500000e+00, !5617, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5643, ptr %13, !DIExpression(), !5620)
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !5644
  store float 0.000000e+00, ptr %14, align 4, !dbg !5645, !DIAssignID !5646
    #dbg_assign(float 0.000000e+00, !5617, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5646, ptr %14, !DIExpression(), !5620)
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !5647
  store float 0.000000e+00, ptr %15, align 16, !dbg !5648, !DIAssignID !5649
    #dbg_assign(float 0.000000e+00, !5617, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !5649, ptr %15, !DIExpression(), !5620)
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 52, !dbg !5650
  store i32 3, ptr %16, align 4, !dbg !5651, !DIAssignID !5652
    #dbg_assign(i32 3, !5617, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5652, ptr %16, !DIExpression(), !5620)
  %17 = getelementptr inbounds nuw i8, ptr %6, i64 56, !dbg !5653
  store i32 36, ptr %17, align 8, !dbg !5654, !DIAssignID !5655
    #dbg_assign(i32 36, !5617, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5655, ptr %17, !DIExpression(), !5620)
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 60, !dbg !5656
  store i32 %0, ptr %18, align 4, !dbg !5657, !DIAssignID !5658
    #dbg_assign(i32 %0, !5617, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5658, ptr %18, !DIExpression(), !5620)
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 64, !dbg !5659
  store i32 1, ptr %19, align 16, !dbg !5660, !DIAssignID !5661
    #dbg_assign(i32 1, !5617, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !5661, ptr %19, !DIExpression(), !5620)
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 68, !dbg !5662
  store i32 1, ptr %20, align 4, !dbg !5663, !DIAssignID !5664
    #dbg_assign(i32 1, !5617, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !5664, ptr %20, !DIExpression(), !5620)
  %21 = sitofp i32 %1 to float, !dbg !5665
  %22 = fptosi float %21 to i32, !dbg !5666
  %23 = getelementptr inbounds nuw i8, ptr %6, i64 72, !dbg !5667
  store i32 %22, ptr %23, align 8, !dbg !5668, !DIAssignID !5669
    #dbg_assign(i32 %22, !5617, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !5669, ptr %23, !DIExpression(), !5620)
  %24 = sitofp i32 %2 to float, !dbg !5670
  %25 = fptosi float %24 to i32, !dbg !5671
  %26 = getelementptr inbounds nuw i8, ptr %6, i64 76, !dbg !5672
  store i32 %25, ptr %26, align 4, !dbg !5673, !DIAssignID !5674
    #dbg_assign(i32 %25, !5617, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !5674, ptr %26, !DIExpression(), !5620)
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 80, !dbg !5675
  store i32 1, ptr %27, align 16, !dbg !5676, !DIAssignID !5677
    #dbg_assign(i32 1, !5617, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !5677, ptr %27, !DIExpression(), !5620)
    #dbg_value(ptr poison, !5678, !DIExpression(DW_OP_deref), !5683)
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5618, ptr %5, !DIExpression(), !5685)
    #dbg_value(ptr poison, !5019, !DIExpression(), !5685)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !5687
  %28 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5688
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !5689
  br i1 %29, label %36, label %30, !dbg !5690

30:                                               ; preds = %4
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %5, ptr noundef nonnull align 16 dereferenceable(96) %6, i64 96, i1 false), !dbg !5691, !DIAssignID !5692
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5692, ptr %5, !DIExpression(), !5685)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 520, !dbg !5693
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 8, !dbg !5693
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !5694
  %34 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %33, ptr noundef nonnull @gEftRayClass, ptr noundef nonnull %5) #9, !dbg !5695
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !5696
  br label %36, !dbg !5697

36:                                               ; preds = %4, %30
  %37 = phi ptr [ %35, %30 ], [ null, %4 ], !dbg !5685
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !5698
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !5699
  ret ptr %37, !dbg !5700
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRay_CreateByValue(ptr dead_on_return noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5679 {
  %2 = alloca %struct.EftRayArg, align 16, !DIAssignID !5701
    #dbg_value(ptr %0, !5678, !DIExpression(DW_OP_deref), !5702)
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5701, ptr %2, !DIExpression(), !5703)
    #dbg_value(ptr %0, !5019, !DIExpression(), !5703)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !5705
  %3 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5706
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5707
  br i1 %4, label %11, label %5, !dbg !5708

5:                                                ; preds = %1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) %2, ptr noundef nonnull readonly align 16 dereferenceable(96) %0, i64 96, i1 false), !dbg !5709, !DIAssignID !5710
    #dbg_assign(i1 poison, !5020, !DIExpression(), !5710, ptr %2, !DIExpression(), !5703)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 520, !dbg !5711
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !5711
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !5712
  %9 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %8, ptr noundef nonnull @gEftRayClass, ptr noundef nonnull %2) #9, !dbg !5713
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !5714
  br label %11, !dbg !5715

11:                                               ; preds = %1, %5
  %12 = phi ptr [ %10, %5 ], [ null, %1 ], !dbg !5703
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !5716
  ret ptr %12, !dbg !5717
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRayMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !5718 {
    #dbg_value(ptr %0, !5720, !DIExpression(), !5744)
    #dbg_value(i64 528, !5721, !DIExpression(), !5745)
  %2 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !5746
    #dbg_value(i32 %2, !5723, !DIExpression(), !5745)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 528) #9, !dbg !5747
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !5748
  store ptr addrspace(271) %4, ptr @gEftRay, align 4, !dbg !5749
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 528) #9, !dbg !5750
  %6 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 10) #9, !dbg !5751
    #dbg_value(ptr %6, !5724, !DIExpression(), !5752)
  %7 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5753
    #dbg_value(ptr addrspace(271) %7, !5726, !DIExpression(), !5752)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !5754
  tail call void @EftTexSet_Load32(ptr noundef %8, ptr noundef %6) #9, !dbg !5755
  %9 = tail call ptr addrspace(271) @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 4, i32 noundef 1312) #9, !dbg !5756
  %10 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5757
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 520, !dbg !5758
  store ptr addrspace(271) %9, ptr addrspace(271) %11, align 8, !dbg !5759
  ret void, !dbg !5760
}

; Function Attrs: noimplicitfloat
declare !dbg !5761 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !5764 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRayMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !5765 {
    #dbg_value(ptr %0, !5767, !DIExpression(), !5771)
  %2 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5772
    #dbg_value(ptr addrspace(271) %2, !5768, !DIExpression(), !5773)
  %3 = tail call i32 @BtlPool_GetCurrent() #9, !dbg !5774
    #dbg_value(i32 %3, !5770, !DIExpression(), !5773)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !5775
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #9, !dbg !5776
  store ptr addrspace(271) null, ptr @gEftRay, align 4, !dbg !5777
  ret void, !dbg !5778
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRayMgr_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5779 {
    #dbg_value(ptr %0, !5781, !DIExpression(), !5782)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5783
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !5783
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !5785
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !5785
  %6 = icmp eq i32 %5, 0, !dbg !5786
  br i1 %6, label %10, label %7, !dbg !5787

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5788
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !5788
  tail call void @EftTexSet_Keep32(ptr noundef %9, i32 noundef 1, i32 noundef 0) #9, !dbg !5792
  br label %10, !dbg !5793

10:                                               ; preds = %7, %1
  ret void, !dbg !5794
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_StepTexture() local_unnamed_addr #0 !dbg !5789 {
  %1 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !5795
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !5795
  tail call void @EftTexSet_Keep32(ptr noundef %2, i32 noundef 1, i32 noundef 0) #9, !dbg !5796
  ret void, !dbg !5797
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !5798 {
    #dbg_value(ptr %0, !5802, !DIExpression(), !5805)
    #dbg_value(ptr %1, !5803, !DIExpression(), !5805)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5806
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !5807
    #dbg_value(ptr addrspace(271) %4, !5804, !DIExpression(), !5805)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !5808
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 1312) #9, !dbg !5809
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1304, !dbg !5810
  store i8 2, ptr addrspace(271) %7, align 8, !dbg !5811
  tail call void @EftRay_Setup(ptr noundef %5, ptr noundef %1) #10, !dbg !5812
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !5813
  %9 = load i32, ptr %8, align 4, !dbg !5813
  %10 = icmp ult i32 %9, 2, !dbg !5815
  br i1 %10, label %11, label %14, !dbg !5816

11:                                               ; preds = %2
  %12 = icmp eq i32 %9, 0, !dbg !5817
  %13 = select i1 %12, i32 2048, i32 4096, !dbg !5819
  tail call void @BtlTask_SetOwnerTag(ptr noundef nonnull %0, i32 noundef %13) #9, !dbg !5820
  br label %14, !dbg !5821

14:                                               ; preds = %11, %2
  ret void, !dbg !5822
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_Setup(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !5823 {
    #dbg_value(ptr %0, !5828, !DIExpression(), !5836)
    #dbg_value(ptr %1, !5829, !DIExpression(), !5836)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1152, !dbg !5837
  tail call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #9, !dbg !5838
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1164, !dbg !5839
  store float 1.000000e+00, ptr %4, align 4, !dbg !5840
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !5841
  tail call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #9, !dbg !5842
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1168, !dbg !5843
  tail call void @Vec4_Set(ptr noundef nonnull %6, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !5844
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !5845
  %8 = load float, ptr %7, align 16, !dbg !5846
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 1252, !dbg !5847
  store float %8, ptr %9, align 4, !dbg !5848
  %10 = fmul float %8, 0x3FECCCCCC0000000, !dbg !5849
  %11 = fmul float %10, 3.000000e+01, !dbg !5850
  %12 = fdiv float 1.000000e+00, %11, !dbg !5851
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 1248, !dbg !5852
  store float %12, ptr %13, align 16, !dbg !5853
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !5854
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !5855
  %16 = load i32, ptr %15, align 4, !dbg !5856
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 1272, !dbg !5857
  store i32 %16, ptr %17, align 8, !dbg !5858
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 1256, !dbg !5859
  store float 1.000000e+00, ptr %18, align 8, !dbg !5860
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !5861
  %20 = load i32, ptr %19, align 4, !dbg !5861
  %21 = sitofp i32 %20 to float, !dbg !5862
  %22 = fdiv float 1.000000e+00, %21, !dbg !5863
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1260, !dbg !5864
  store float %22, ptr %23, align 4, !dbg !5865
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !5866
  %25 = load i32, ptr %24, align 4, !dbg !5867
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 1288, !dbg !5868
  store i32 %25, ptr %26, align 8, !dbg !5869
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !5870
  %28 = load float, ptr %27, align 4, !dbg !5871
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 1264, !dbg !5872
  store float %28, ptr %29, align 16, !dbg !5873
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !5874
  %31 = load float, ptr %30, align 16, !dbg !5875
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 1268, !dbg !5876
  store float %31, ptr %32, align 4, !dbg !5877
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !5878
  %34 = load i32, ptr %33, align 8, !dbg !5879
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 1276, !dbg !5880
  store i32 %34, ptr %35, align 4, !dbg !5881
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !5882
  %37 = load i32, ptr %36, align 16, !dbg !5883
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 1280, !dbg !5884
  store i32 %37, ptr %38, align 16, !dbg !5885
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !5886
  %40 = load i32, ptr %39, align 4, !dbg !5887
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 1284, !dbg !5888
  store i32 %40, ptr %41, align 4, !dbg !5889
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !5890
  %43 = load i32, ptr %42, align 4, !dbg !5891
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 1292, !dbg !5892
  store i32 %43, ptr %44, align 4, !dbg !5893
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !5894
  %46 = load i32, ptr %45, align 8, !dbg !5895
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 1296, !dbg !5896
  store i32 %46, ptr %47, align 16, !dbg !5897
  %48 = fcmp ogt float %8, 0.000000e+00, !dbg !5898
  br i1 %48, label %49, label %53, !dbg !5900

49:                                               ; preds = %2
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 1300, !dbg !5901
  %51 = load i32, ptr %50, align 4, !dbg !5903
  %52 = or i32 %51, 1, !dbg !5904
  store i32 %52, ptr %50, align 4, !dbg !5905
  br label %53, !dbg !5906

53:                                               ; preds = %49, %2
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !5907
  %55 = load i32, ptr %54, align 16, !dbg !5907
  %56 = icmp eq i32 %55, 0, !dbg !5909
  br i1 %56, label %61, label %57, !dbg !5910

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 1300, !dbg !5911
  %59 = load i32, ptr %58, align 4, !dbg !5913
  %60 = or i32 %59, 16, !dbg !5914
  store i32 %60, ptr %58, align 4, !dbg !5915
  br label %61, !dbg !5916

61:                                               ; preds = %57, %53
    #dbg_value(ptr addrspace(271) poison, !5830, !DIExpression(), !5836)
  %62 = load i32, ptr %33, align 8, !dbg !5917
  %63 = uitofp i32 %62 to float, !dbg !5918
  %64 = fdiv float 3.600000e+02, %63, !dbg !5919
    #dbg_value(float %64, !5831, !DIExpression(), !5836)
    #dbg_value(i32 0, !5832, !DIExpression(), !5836)
  %65 = icmp eq i32 %62, 0, !dbg !5920
  br i1 %65, label %137, label %66, !dbg !5921

66:                                               ; preds = %61
  %67 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !5922
    #dbg_value(ptr addrspace(271) %67, !5830, !DIExpression(), !5836)
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 40
  br label %72, !dbg !5921

72:                                               ; preds = %66, %126
  %73 = phi ptr addrspace(271) [ %67, %66 ], [ %134, %126 ]
  %74 = phi i32 [ 0, %66 ], [ %133, %126 ]
    #dbg_value(ptr addrspace(271) %73, !5830, !DIExpression(), !5836)
    #dbg_value(i32 %74, !5832, !DIExpression(), !5836)
  %75 = uitofp nneg i32 %74 to float, !dbg !5923
  %76 = fmul float %64, %75, !dbg !5924
  %77 = fmul float %76, 0x400921FB40000000, !dbg !5925
  %78 = fdiv float %77, 1.800000e+02, !dbg !5926
  %79 = tail call i32 @Port_Rand() #9, !dbg !5927
  %80 = srem i32 %79, 5, !dbg !5928
  %81 = sitofp i32 %80 to float, !dbg !5929
  %82 = fmul float %81, 0x400921FB40000000, !dbg !5930
  %83 = fdiv float %82, 1.800000e+02, !dbg !5931
  %84 = fadd float %78, %83, !dbg !5932
  %85 = tail call float @EftMath_WrapAngle(float noundef %84) #9, !dbg !5933
    #dbg_value(float %85, !5833, !DIExpression(), !5934)
  %86 = load i32, ptr %14, align 16, !dbg !5935
  %87 = trunc i32 %86 to i8, !dbg !5936
  store i8 %87, ptr addrspace(271) %73, align 4, !dbg !5937
  %88 = load i32, ptr %68, align 4, !dbg !5938
  %89 = trunc i32 %88 to i8, !dbg !5939
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1, !dbg !5940
  store i8 %89, ptr addrspace(271) %90, align 1, !dbg !5941
  %91 = load i32, ptr %69, align 8, !dbg !5942
  %92 = trunc i32 %91 to i8, !dbg !5943
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 2, !dbg !5944
  store i8 %92, ptr addrspace(271) %93, align 2, !dbg !5945
  %94 = load i32, ptr %15, align 4, !dbg !5946
  %95 = tail call i32 @Port_Rand() #9, !dbg !5947
  %96 = srem i32 %95, 16, !dbg !5948
  %97 = sub nsw i32 %94, %96, !dbg !5949
  %98 = trunc i32 %97 to i8, !dbg !5950
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 3, !dbg !5951
  store i8 %98, ptr addrspace(271) %99, align 1, !dbg !5952
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !5953
  store float %85, ptr addrspace(271) %100, align 4, !dbg !5954
  %101 = load float, ptr %70, align 4, !dbg !5955
  %102 = tail call i32 @Port_Rand() #9, !dbg !5956
  %103 = sitofp i32 %102 to float, !dbg !5957
  %104 = fdiv float %103, 0x41DFFFFFE0000000, !dbg !5958
  %105 = fmul float %104, 2.000000e+01, !dbg !5959
  %106 = fadd float %101, %105, !dbg !5960
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 8, !dbg !5961
  store float %106, ptr addrspace(271) %107, align 4, !dbg !5962
  %108 = load float, ptr %71, align 8, !dbg !5963
  %109 = tail call i32 @Port_Rand() #9, !dbg !5964
  %110 = sitofp i32 %109 to float, !dbg !5965
  %111 = fdiv float %110, 0x41DFFFFFE0000000, !dbg !5966
  %112 = fmul float %111, 5.000000e+00, !dbg !5967
  %113 = fmul float %108, %112, !dbg !5968
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !5969
  %115 = fcmp olt float %113, 0x3FD9999980000000, !dbg !5970
  %116 = select i1 %115, float 0x3FD9999980000000, float %113, !dbg !5972
  store float %116, ptr addrspace(271) %114, align 4, !dbg !5934
  %117 = load i32, ptr %41, align 4, !dbg !5973
  %118 = icmp eq i32 %117, 1, !dbg !5975
  br i1 %118, label %119, label %126, !dbg !5976

119:                                              ; preds = %72
  %120 = load float, ptr %71, align 8, !dbg !5977
  %121 = tail call i32 @Port_Rand() #9, !dbg !5979
  %122 = sitofp i32 %121 to float, !dbg !5980
  %123 = fdiv float %122, 0x41DFFFFFE0000000, !dbg !5981
  %124 = fmul float %123, 4.000000e+00, !dbg !5982
  %125 = fadd float %120, %124, !dbg !5983
  store float %125, ptr addrspace(271) %114, align 4, !dbg !5984
  br label %126, !dbg !5985

126:                                              ; preds = %119, %72
  %127 = tail call i32 @Port_Rand() #9, !dbg !5986
  %128 = sitofp i32 %127 to float, !dbg !5987
  %129 = fdiv float %128, 0x41DFFFFFE0000000, !dbg !5988
  %130 = load float, ptr %32, align 4, !dbg !5989
  %131 = fmul float %130, %129, !dbg !5990
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 20, !dbg !5991
  store float %131, ptr addrspace(271) %132, align 4, !dbg !5992
  %133 = add nuw nsw i32 %74, 1, !dbg !5993
    #dbg_value(i32 %133, !5832, !DIExpression(), !5836)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 24, !dbg !5994
    #dbg_value(ptr addrspace(271) %134, !5830, !DIExpression(), !5836)
  %135 = load i32, ptr %33, align 8, !dbg !5995
  %136 = icmp ult i32 %133, %135, !dbg !5996
  br i1 %136, label %72, label %137, !dbg !5997, !llvm.loop !5998

137:                                              ; preds = %126, %61
  ret void, !dbg !6001
}

; Function Attrs: noimplicitfloat
declare !dbg !6002 dso_local void @BtlTask_SetOwnerTag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !6005 {
    #dbg_value(ptr %0, !6007, !DIExpression(), !6008)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !6009
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !6009
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !6010
  %5 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 1312) #9, !dbg !6011
  ret void, !dbg !6012
}

; Function Attrs: noimplicitfloat
declare !dbg !6013 dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6014 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6015 dso_local i32 @EftCam_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !6016 {
    #dbg_value(ptr %0, !6018, !DIExpression(), !6019)
  tail call void @BtlTask_SetDead(ptr noundef %0) #9, !dbg !6020
  ret void, !dbg !6021
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !6022 {
    #dbg_value(ptr %0, !6024, !DIExpression(), !6026)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !6027
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !6028
    #dbg_value(ptr addrspace(271) %3, !6025, !DIExpression(), !6026)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1292, !dbg !6029
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !6029
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1304, !dbg !6031
  %7 = load i8, ptr addrspace(271) %6, align 8, !dbg !6031
  %8 = zext i8 %7 to i32, !dbg !6032
  %9 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %5, i32 noundef %8) #9, !dbg !6033
  %10 = icmp eq i32 %9, 0, !dbg !6034
  br i1 %10, label %11, label %13, !dbg !6035

11:                                               ; preds = %1
  %12 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !6036
  tail call void @EftRay_DrawRays(ptr noundef %12) #10, !dbg !6038
  br label %13, !dbg !6039

13:                                               ; preds = %11, %1
  ret void, !dbg !6040
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_DrawRays(ptr noundef %0) local_unnamed_addr #0 !dbg !6041 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !6068
    #dbg_assign(i1 poison, !6046, !DIExpression(), !6068, ptr %2, !DIExpression(), !6069)
  %3 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !6070
    #dbg_assign(i1 poison, !6047, !DIExpression(), !6070, ptr %3, !DIExpression(), !6069)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !6071
    #dbg_assign(i1 poison, !6049, !DIExpression(), !6071, ptr %4, !DIExpression(), !6069)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !6072
    #dbg_assign(i1 poison, !6052, !DIExpression(), !6072, ptr %5, !DIExpression(), !6069)
  %6 = alloca %struct.EftTIVec, align 4, !DIAssignID !6073
    #dbg_assign(i1 poison, !6053, !DIExpression(), !6073, ptr %6, !DIExpression(), !6069)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !6074
    #dbg_assign(i1 poison, !6054, !DIExpression(), !6074, ptr %7, !DIExpression(), !6069)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !6075
    #dbg_assign(i1 poison, !6055, !DIExpression(), !6075, ptr %8, !DIExpression(), !6069)
    #dbg_value(ptr %0, !6045, !DIExpression(), !6069)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !6076
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !6077
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !6078
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !6079
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !6080
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !6081
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !6082
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 1292, !dbg !6083
  %10 = load i32, ptr %9, align 4, !dbg !6083
  %11 = icmp sgt i32 %10, -1, !dbg !6085
  br i1 %11, label %12, label %23, !dbg !6086

12:                                               ; preds = %1
  %13 = tail call i32 @EftCam_IsActive() #9, !dbg !6087
  %14 = icmp eq i32 %13, 0, !dbg !6090
  br i1 %14, label %15, label %19, !dbg !6091

15:                                               ; preds = %12
  %16 = load i32, ptr %9, align 4, !dbg !6092
  %17 = tail call i32 @BtlScene_IsCharInView(i32 noundef %16) #9, !dbg !6095
  %18 = icmp eq i32 %17, 0, !dbg !6096
  br i1 %18, label %150, label %19, !dbg !6097

19:                                               ; preds = %15, %12
  %20 = load i32, ptr %9, align 4, !dbg !6098
  %21 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %20) #9, !dbg !6100
  %22 = icmp eq i32 %21, 0, !dbg !6101
  br i1 %22, label %23, label %150, !dbg !6102

23:                                               ; preds = %19, %1
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1284, !dbg !6103
  %25 = load i32, ptr %24, align 4, !dbg !6104
  switch i32 %25, label %69 [
    i32 0, label %26
    i32 1, label %35
  ], !dbg !6105

26:                                               ; preds = %23
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #9, !dbg !6106
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !6107
  call void @Mtx_StoreIdentity(ptr noundef nonnull %27) #9, !dbg !6108
  %28 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !6109
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 64, !dbg !6110
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !6111
  call void @Mtx_InverseRT(ptr noundef nonnull %4, ptr noundef %30) #9, !dbg !6112
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !6113
  store float 0.000000e+00, ptr %31, align 4, !dbg !6114, !DIAssignID !6115
    #dbg_assign(float 0.000000e+00, !6049, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !6115, ptr %31, !DIExpression(), !6069)
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !6116
  store float 0.000000e+00, ptr %32, align 4, !dbg !6117, !DIAssignID !6118
    #dbg_assign(float 0.000000e+00, !6049, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !6118, ptr %32, !DIExpression(), !6069)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !6119
  store float 0.000000e+00, ptr %33, align 4, !dbg !6120, !DIAssignID !6121
    #dbg_assign(float 0.000000e+00, !6049, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !6121, ptr %33, !DIExpression(), !6069)
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !6122
  store float 1.000000e+00, ptr %34, align 4, !dbg !6123, !DIAssignID !6124
    #dbg_assign(float 1.000000e+00, !6049, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !6124, ptr %34, !DIExpression(), !6069)
  call void @Mtx_Mul(ptr noundef nonnull %27, ptr noundef nonnull %27, ptr noundef nonnull %4) #9, !dbg !6125
  br label %66, !dbg !6126

35:                                               ; preds = %23
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 1288, !dbg !6127
  %37 = load i32, ptr %36, align 8, !dbg !6127
  %38 = and i32 %37, -2, !dbg !6128
  %39 = icmp eq i32 %38, 2, !dbg !6128
  br i1 %39, label %40, label %64, !dbg !6128

40:                                               ; preds = %35
    #dbg_value(ptr %5, !6062, !DIExpression(), !6129)
  %41 = load i32, ptr %9, align 4, !dbg !6130
  %42 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %41) #9, !dbg !6131
    #dbg_value(i32 %42, !6067, !DIExpression(), !6129)
  call void @BtlCharApi_GetNodePos(i32 noundef %42, i32 noundef 3, ptr noundef nonnull %5) #9, !dbg !6132
  %43 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !6133
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 320, !dbg !6134
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !6135
  %46 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %6, ptr noundef %45, ptr noundef nonnull %5) #9, !dbg !6136
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !6137
  %48 = load i32, ptr %47, align 4, !dbg !6137
  %49 = icmp slt i32 %48, 0, !dbg !6139
  br i1 %49, label %150, label %50, !dbg !6140

50:                                               ; preds = %40
  %51 = load i32, ptr %6, align 4, !dbg !6141
  %52 = add nsw i32 %51, -28672, !dbg !6142
  %53 = ashr i32 %52, 4, !dbg !6143
  %54 = sitofp i32 %53 to float, !dbg !6144
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 1152, !dbg !6145
  store float %54, ptr %55, align 16, !dbg !6146
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !6147
  %57 = load i32, ptr %56, align 4, !dbg !6147
  %58 = add nsw i32 %57, -29184, !dbg !6148
  %59 = ashr i32 %58, 4, !dbg !6149
  %60 = sitofp i32 %59 to float, !dbg !6150
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 1156, !dbg !6151
  store float %60, ptr %61, align 4, !dbg !6152
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 1160, !dbg !6153
  store float 0.000000e+00, ptr %62, align 8, !dbg !6154
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 1164, !dbg !6155
  store float 1.000000e+00, ptr %63, align 4, !dbg !6156
  br label %64, !dbg !6157

64:                                               ; preds = %35, %50
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !6158
  call void @Mtx_StoreIdentity(ptr noundef nonnull %65) #9, !dbg !6159
  br label %66, !dbg !6160

66:                                               ; preds = %26, %64
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 1232, !dbg !6161
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 1152, !dbg !6161
  call void @Vec4_Copy(ptr noundef nonnull %67, ptr noundef nonnull %68) #9, !dbg !6161
  br label %69, !dbg !6162

69:                                               ; preds = %66, %23
  call void @Vu0Cur_Push() #9, !dbg !6162
  %70 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !6163
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 320, !dbg !6164
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !6165
  call void @Vu0Cur_LoadMtx(ptr noundef %72) #9, !dbg !6166
    #dbg_value(ptr addrspace(271) poison, !6056, !DIExpression(), !6069)
    #dbg_value(i32 0, !6060, !DIExpression(), !6069)
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 1276
  %74 = load i32, ptr %73, align 4, !dbg !6167
  %75 = icmp sgt i32 %74, 0, !dbg !6169
  br i1 %75, label %76, label %149, !dbg !6170

76:                                               ; preds = %69
  %77 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !6171
    #dbg_value(ptr addrspace(271) %77, !6056, !DIExpression(), !6069)
  %78 = addrspacecast ptr %3 to ptr addrspace(271)
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 1168
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 1172
  %81 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %82 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %83 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 1264
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 1184
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 1256
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 1280
  br label %88, !dbg !6170

88:                                               ; preds = %76, %144
  %89 = phi ptr addrspace(271) [ %77, %76 ], [ %146, %144 ]
  %90 = phi i32 [ 0, %76 ], [ %145, %144 ]
    #dbg_value(ptr addrspace(271) %89, !6056, !DIExpression(), !6069)
    #dbg_value(i32 %90, !6060, !DIExpression(), !6069)
    #dbg_value(i32 0, !6061, !DIExpression(), !6069)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @__const.EftRay_DrawRays.base to ptr addrspace(271)), !6058, !DIExpression(), !6069)
    #dbg_value(ptr addrspace(271) %78, !6057, !DIExpression(), !6069)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 8
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 20
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4
  br label %95, !dbg !6172

95:                                               ; preds = %88, %95
  %96 = phi ptr addrspace(271) [ addrspacecast (ptr @__const.EftRay_DrawRays.base to ptr addrspace(271)), %88 ], [ %121, %95 ], !dbg !6174
  %97 = phi i32 [ 0, %88 ], [ %120, %95 ], !dbg !6174
  %98 = phi ptr addrspace(271) [ %78, %88 ], [ %122, %95 ], !dbg !6174
    #dbg_value(ptr addrspace(271) %98, !6057, !DIExpression(), !6069)
    #dbg_value(i32 %97, !6061, !DIExpression(), !6069)
    #dbg_value(ptr addrspace(271) %96, !6058, !DIExpression(), !6069)
  %99 = load float, ptr addrspace(271) %96, align 16, !dbg !6175
  %100 = load float, ptr addrspace(271) %91, align 4, !dbg !6178
  %101 = fmul float %99, %100, !dbg !6179
  %102 = load float, ptr %79, align 16, !dbg !6180
  %103 = fmul float %101, %102, !dbg !6181
  store float %103, ptr %7, align 4, !dbg !6182, !DIAssignID !6183
    #dbg_assign(float %103, !6054, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !6183, ptr %7, !DIExpression(), !6069)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !6184
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !6184
  %106 = load float, ptr addrspace(271) %92, align 4, !dbg !6185
  %107 = fmul float %105, %106, !dbg !6186
  %108 = load float, ptr %80, align 4, !dbg !6187
  %109 = fmul float %107, %108, !dbg !6188
  store float %109, ptr %81, align 4, !dbg !6189, !DIAssignID !6190
    #dbg_assign(float %109, !6054, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6190, ptr %81, !DIExpression(), !6069)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 8, !dbg !6191
  %111 = load float, ptr addrspace(271) %110, align 8, !dbg !6192
  store float %111, ptr %82, align 4, !dbg !6193, !DIAssignID !6194
    #dbg_assign(float %111, !6054, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !6194, ptr %82, !DIExpression(), !6069)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 12, !dbg !6195
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !6196
  store float %113, ptr %83, align 4, !dbg !6197, !DIAssignID !6198
    #dbg_assign(float %113, !6054, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !6198, ptr %83, !DIExpression(), !6069)
  %114 = load float, ptr %84, align 16, !dbg !6199
  %115 = load float, ptr addrspace(271) %93, align 4, !dbg !6200
  %116 = fadd float %114, %115, !dbg !6201
  %117 = fneg float %116, !dbg !6202
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 0.000000e+00, float noundef %117, float noundef 0.000000e+00, float noundef 0.000000e+00) #9, !dbg !6203
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %2) #9, !dbg !6204
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #9, !dbg !6205
  %118 = load float, ptr addrspace(271) %94, align 4, !dbg !6206
  call void @Mtx_RotateZ(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %118) #9, !dbg !6207
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %7) #9, !dbg !6208
  %119 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !6209
  call void @Mtx_MulVec4(ptr noundef %119, ptr noundef nonnull %85, ptr noundef nonnull %8) #9, !dbg !6210
  %120 = add nuw nsw i32 %97, 1, !dbg !6211
    #dbg_value(i32 %120, !6061, !DIExpression(), !6069)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !6212
    #dbg_value(ptr addrspace(271) %121, !6058, !DIExpression(), !6069)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !6213
    #dbg_value(ptr addrspace(271) %122, !6057, !DIExpression(), !6069)
  %123 = icmp eq i32 %120, 4, !dbg !6214
  br i1 %123, label %124, label %95, !dbg !6216

124:                                              ; preds = %95
  %125 = load i32, ptr %24, align 4, !dbg !6217
  %126 = icmp eq i32 %125, 0, !dbg !6219
  %127 = load i8, ptr addrspace(271) %89, align 4, !dbg !6220
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 1, !dbg !6220
  %129 = load i8, ptr addrspace(271) %128, align 1, !dbg !6220
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 2, !dbg !6220
  %131 = load i8, ptr addrspace(271) %130, align 2, !dbg !6220
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 3, !dbg !6220
  %133 = load i8, ptr addrspace(271) %132, align 1, !dbg !6220
  %134 = uitofp i8 %133 to float, !dbg !6220
  %135 = load float, ptr %86, align 8, !dbg !6220
  %136 = fmul float %135, %134, !dbg !6220
  %137 = fptoui float %136 to i32, !dbg !6220
  %138 = trunc i32 %137 to i8, !dbg !6220
  %139 = load i32, ptr %87, align 16, !dbg !6220
  %140 = load ptr addrspace(271), ptr @gEftRay, align 4, !dbg !6220
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !6220
  br i1 %126, label %142, label %143, !dbg !6221

142:                                              ; preds = %124
  call void @EftRay_DrawQuad3D(ptr noundef nonnull %3, i8 noundef %127, i8 noundef %129, i8 noundef %131, i8 noundef %138, i8 noundef %127, i8 noundef %129, i8 noundef %131, i8 noundef %138, i32 noundef %139, ptr noundef %141, float poison) #10, !dbg !6222
  br label %144, !dbg !6224

143:                                              ; preds = %124
  call void @EftRay_DrawQuad2D(ptr noundef nonnull %3, i32 noundef 0, i8 noundef %127, i8 noundef %129, i8 noundef %131, i8 noundef %138, i8 noundef %127, i8 noundef %129, i8 noundef %131, i8 noundef %138, i32 noundef %139, ptr noundef %141, float noundef 4.000000e+00) #10, !dbg !6225
  br label %144

144:                                              ; preds = %142, %143
  %145 = add nuw nsw i32 %90, 1, !dbg !6227
    #dbg_value(i32 %145, !6060, !DIExpression(), !6069)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 24, !dbg !6228
    #dbg_value(ptr addrspace(271) %146, !6056, !DIExpression(), !6069)
  %147 = load i32, ptr %73, align 4, !dbg !6167
  %148 = icmp slt i32 %145, %147, !dbg !6229
  br i1 %148, label %88, label %149, !dbg !6230, !llvm.loop !6231

149:                                              ; preds = %144, %69
  call void @Vu0Cur_Pop() #9, !dbg !6234
  br label %150, !dbg !6235

150:                                              ; preds = %40, %19, %15, %149
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !6235
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !6235
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !6235
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !6235
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !6235
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !6235
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !6235
  ret void, !dbg !6236
}

; Function Attrs: noimplicitfloat
declare !dbg !6237 dso_local void @EftTexSet_Keep32(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6240 dso_local i32 @BtlCharApi_IsInClashA(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6241 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6244 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6247 dso_local i32 @Mtx_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_DrawQuad3D(ptr noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4, i8 noundef %5, i8 noundef %6, i8 noundef %7, i8 noundef %8, i32 noundef %9, ptr noundef readonly captures(none) %10, float %11) local_unnamed_addr #0 !dbg !6250 {
  %13 = alloca [9 x %struct.EftTClipVtx], align 16, !DIAssignID !6277
    #dbg_assign(i1 poison, !6267, !DIExpression(), !6277, ptr %13, !DIExpression(), !6278)
  %14 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !6279
    #dbg_assign(i1 poison, !6275, !DIExpression(), !6279, ptr %14, !DIExpression(), !6278)
  %15 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !6280
    #dbg_assign(i1 poison, !6276, !DIExpression(), !6280, ptr %15, !DIExpression(), !6278)
    #dbg_value(ptr %0, !6255, !DIExpression(), !6278)
    #dbg_value(i8 %1, !6256, !DIExpression(), !6278)
    #dbg_value(i8 %2, !6257, !DIExpression(), !6278)
    #dbg_value(i8 %3, !6258, !DIExpression(), !6278)
    #dbg_value(i8 %4, !6259, !DIExpression(), !6278)
    #dbg_value(i8 %5, !6260, !DIExpression(), !6278)
    #dbg_value(i8 %6, !6261, !DIExpression(), !6278)
    #dbg_value(i8 %7, !6262, !DIExpression(), !6278)
    #dbg_value(i8 %8, !6263, !DIExpression(), !6278)
    #dbg_value(i32 %9, !6264, !DIExpression(), !6278)
    #dbg_value(ptr %10, !6265, !DIExpression(), !6278)
    #dbg_value(float poison, !6266, !DIExpression(), !6278)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !6281
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !6282
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !6283
  call void @Vec4_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !6284
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !6285
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !6286
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !6287
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !6288
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !6289
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #9, !dbg !6290
  %19 = uitofp i8 %1 to float, !dbg !6291
  %20 = uitofp i8 %2 to float, !dbg !6292
  %21 = uitofp i8 %3 to float, !dbg !6293
  %22 = uitofp i8 %4 to float, !dbg !6294
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef %19, float noundef %20, float noundef %21, float noundef %22) #9, !dbg !6295
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !6296
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %19, float noundef %20, float noundef %21, float noundef %22) #9, !dbg !6297
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !6298
  %25 = uitofp i8 %5 to float, !dbg !6299
  %26 = uitofp i8 %6 to float, !dbg !6300
  %27 = uitofp i8 %7 to float, !dbg !6301
  %28 = uitofp i8 %8 to float, !dbg !6302
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %25, float noundef %26, float noundef %27, float noundef %28) #9, !dbg !6303
  %29 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !6304
  call void @Vec4_Set(ptr noundef nonnull %29, float noundef %25, float noundef %26, float noundef %27, float noundef %28) #9, !dbg !6305
  call void @ClipVtx_SetArray(ptr noundef nonnull %13, ptr noundef %0, ptr noundef nonnull %14, ptr noundef nonnull %15, i32 noundef 3) #9, !dbg !6306
  %30 = load i64, ptr %10, align 8, !dbg !6307
  call void @EftRay_DrawClipped(ptr noundef nonnull %13, i32 noundef %9, i64 noundef %30) #10, !dbg !6308
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !6309
  call void @ClipVtx_SetArray(ptr noundef nonnull %13, ptr noundef nonnull %31, ptr noundef nonnull %16, ptr noundef nonnull %23, i32 noundef 3) #9, !dbg !6310
  %32 = load i64, ptr %10, align 8, !dbg !6311
  call void @EftRay_DrawClipped(ptr noundef nonnull %13, i32 noundef %9, i64 noundef %32) #10, !dbg !6312
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !6313
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !6313
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !6313
  ret void, !dbg !6314
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_DrawQuad2D(ptr noundef %0, i32 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4, i8 noundef %5, i8 noundef %6, i8 noundef %7, i8 noundef %8, i8 noundef %9, i32 noundef %10, ptr noundef readonly captures(none) %11, float noundef %12) local_unnamed_addr #0 !dbg !6315 {
  %14 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !6347
    #dbg_assign(i1 poison, !6333, !DIExpression(), !6347, ptr %14, !DIExpression(), !6348)
  %15 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !6349
    #dbg_assign(i1 poison, !6334, !DIExpression(), !6349, ptr %15, !DIExpression(), !6348)
  %16 = alloca [4 x %struct.EftTIVec], align 16, !DIAssignID !6350
    #dbg_assign(i1 poison, !6336, !DIExpression(), !6350, ptr %16, !DIExpression(), !6348)
    #dbg_value(ptr %0, !6319, !DIExpression(), !6348)
    #dbg_value(i32 %1, !6320, !DIExpression(), !6348)
    #dbg_value(i8 %2, !6321, !DIExpression(), !6348)
    #dbg_value(i8 %3, !6322, !DIExpression(), !6348)
    #dbg_value(i8 %4, !6323, !DIExpression(), !6348)
    #dbg_value(i8 %5, !6324, !DIExpression(), !6348)
    #dbg_value(i8 %6, !6325, !DIExpression(), !6348)
    #dbg_value(i8 %7, !6326, !DIExpression(), !6348)
    #dbg_value(i8 %8, !6327, !DIExpression(), !6348)
    #dbg_value(i8 %9, !6328, !DIExpression(), !6348)
    #dbg_value(i32 %10, !6329, !DIExpression(), !6348)
    #dbg_value(ptr %11, !6330, !DIExpression(), !6348)
    #dbg_value(float %12, !6331, !DIExpression(), !6348)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !6351
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !6352
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !6353
    #dbg_value(float 0.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !6348)
    #dbg_value(float 1.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6348)
    #dbg_assign(i1 poison, !6338, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !6354, ptr poison, !DIExpression(), !6348)
    #dbg_value(float 1.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !6348)
    #dbg_value(float 1.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !6348)
    #dbg_assign(i1 poison, !6338, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !6355, ptr poison, !DIExpression(), !6348)
    #dbg_value(float 0.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !6348)
    #dbg_value(float 0.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !6348)
    #dbg_assign(i1 poison, !6338, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !6356, ptr poison, !DIExpression(), !6348)
    #dbg_value(float 1.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !6348)
    #dbg_value(float 0.000000e+00, !6338, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !6348)
    #dbg_assign(i1 poison, !6338, !DIExpression(DW_OP_LLVM_fragment, 448, 64), !6357, ptr poison, !DIExpression(), !6348)
  %17 = fdiv float 1.000000e+00, %12, !dbg !6358
    #dbg_value(float %17, !6340, !DIExpression(), !6348)
    #dbg_value(float %17, !6341, !DIExpression(), !6348)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !6359
  call void @Vec4_Sub(ptr noundef nonnull %15, ptr noundef nonnull %18, ptr noundef %0) #9, !dbg !6360
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !6361
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !6362
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !6363
  call void @Vec4_Sub(ptr noundef nonnull %19, ptr noundef nonnull %20, ptr noundef nonnull %21) #9, !dbg !6364
  call void @Vec3_Div(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %12) #9, !dbg !6365
  call void @Vec3_Div(ptr noundef nonnull %19, ptr noundef nonnull %19, float noundef %12) #9, !dbg !6366
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %0) #9, !dbg !6367
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !6368
  call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef nonnull %21) #9, !dbg !6369
    #dbg_value(float 1.000000e+00, !6332, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6348)
    #dbg_value(float 1.000000e+00, !6332, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !6348)
  %23 = fdiv float -1.000000e+00, %12, !dbg !6370
    #dbg_value(float %23, !6342, !DIExpression(), !6348)
    #dbg_value(float %23, !6343, !DIExpression(), !6348)
  %24 = zext i8 %9 to i32, !dbg !6371
  %25 = zext i8 %5 to i32, !dbg !6372
  %26 = sub nsw i32 %24, %25, !dbg !6373
  %27 = sitofp i32 %26 to float, !dbg !6374
  %28 = fdiv float %27, %12, !dbg !6375
  %29 = fptosi float %28 to i32, !dbg !6376
    #dbg_value(i32 %29, !6339, !DIExpression(), !6348)
  %30 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !6377
  %31 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !6378
  store float 1.000000e+00, ptr %31, align 4, !dbg !6379, !DIAssignID !6380
    #dbg_assign(float 1.000000e+00, !6333, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !6380, ptr %31, !DIExpression(), !6348)
  %32 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !6381
  %33 = getelementptr inbounds nuw i8, ptr %14, i64 44, !dbg !6382
  store float 1.000000e+00, ptr %33, align 4, !dbg !6383, !DIAssignID !6384
    #dbg_assign(float 1.000000e+00, !6333, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !6384, ptr %33, !DIExpression(), !6348)
  %34 = getelementptr inbounds nuw i8, ptr %14, i64 28, !dbg !6385
  store float 1.000000e+00, ptr %34, align 4, !dbg !6386, !DIAssignID !6387
    #dbg_assign(float 1.000000e+00, !6333, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !6387, ptr %34, !DIExpression(), !6348)
  %35 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !6388
  store float 1.000000e+00, ptr %35, align 4, !dbg !6389, !DIAssignID !6390
    #dbg_assign(float 1.000000e+00, !6333, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !6390, ptr %35, !DIExpression(), !6348)
    #dbg_value(i32 %25, !6344, !DIExpression(), !6348)
    #dbg_value(i32 %25, !6345, !DIExpression(), !6348)
    #dbg_value(float 1.000000e+00, !6332, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6348)
  %36 = fcmp ule float %17, 1.000000e+00, !dbg !6391
  br i1 %36, label %37, label %172, !dbg !6393

37:                                               ; preds = %13
  %38 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %39 = getelementptr inbounds nuw i8, ptr %16, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %16, i64 48
  %41 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %42 = getelementptr inbounds nuw i8, ptr %16, i64 20
  %43 = getelementptr inbounds nuw i8, ptr %16, i64 36
  %44 = getelementptr inbounds nuw i8, ptr %16, i64 52
  %45 = icmp slt i32 %1, 0
  %46 = icmp samesign ugt i32 %1, 4095
  %47 = icmp sgt i32 %10, 1
  %48 = add nsw i32 %10, -2
  %49 = select i1 %47, i32 %48, i32 %10
  br label %50, !dbg !6393

50:                                               ; preds = %37, %164
  %51 = phi float [ 1.000000e+00, %37 ], [ %57, %164 ]
  %52 = phi i32 [ %25, %37 ], [ %55, %164 ]
  %53 = phi float [ 1.000000e+00, %37 ], [ %56, %164 ]
  %54 = phi float [ %17, %37 ], [ %170, %164 ]
    #dbg_value(float %51, !6332, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !6348)
    #dbg_value(i32 %52, !6345, !DIExpression(), !6348)
    #dbg_value(float %53, !6332, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6348)
    #dbg_value(float %54, !6340, !DIExpression(), !6348)
  call void @Vec3_Add(ptr noundef nonnull %32, ptr noundef nonnull %14, ptr noundef nonnull %15) #9, !dbg !6394
  call void @Vec3_Add(ptr noundef nonnull %30, ptr noundef nonnull %22, ptr noundef nonnull %19) #9, !dbg !6396
  %55 = add nsw i32 %52, %29, !dbg !6397
    #dbg_value(i32 %55, !6344, !DIExpression(), !6348)
  %56 = fadd float %23, %53, !dbg !6398
    #dbg_value(float %56, !6332, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !6348)
  %57 = fadd float %23, %51, !dbg !6399
    #dbg_value(float %57, !6332, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !6348)
  call void @Vec4_ToInt(ptr noundef nonnull %16, ptr noundef nonnull %14) #9, !dbg !6400
  call void @Vec4_ToInt(ptr noundef nonnull %38, ptr noundef nonnull %22) #9, !dbg !6401
  call void @Vec4_ToInt(ptr noundef nonnull %39, ptr noundef nonnull %32) #9, !dbg !6402
  call void @Vec4_ToInt(ptr noundef nonnull %40, ptr noundef nonnull %30) #9, !dbg !6403
  %58 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !6404
    #dbg_value(ptr addrspace(271) %58, !6346, !DIExpression(), !6348)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 144, !dbg !6405
  store ptr addrspace(271) %59, ptr @gOtCur, align 4, !dbg !6406
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 32, !dbg !6407
  store i64 92, ptr addrspace(271) %60, align 8, !dbg !6408
  store i32 536870920, ptr addrspace(271) %58, align 8, !dbg !6409
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !6410
  store i32 268435456, ptr addrspace(271) %61, align 8, !dbg !6411
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !6412
  store i32 1342177288, ptr addrspace(271) %62, align 4, !dbg !6413
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !6414
  store i64 -2017612633061949439, ptr addrspace(271) %63, align 8, !dbg !6415
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 24, !dbg !6416
  store i64 18599481537995104, ptr addrspace(271) %64, align 8, !dbg !6417
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !6418
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !6419
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 48, !dbg !6420
  store i8 %2, ptr addrspace(271) %66, align 8, !dbg !6421
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 49, !dbg !6422
  store i8 %3, ptr addrspace(271) %67, align 1, !dbg !6423
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 50, !dbg !6424
  store i8 %4, ptr addrspace(271) %68, align 2, !dbg !6425
  %69 = trunc i32 %52 to i8, !dbg !6426
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 51, !dbg !6427
  store i8 %69, ptr addrspace(271) %70, align 1, !dbg !6428
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 52, !dbg !6429
  store float 1.000000e+00, ptr addrspace(271) %71, align 4, !dbg !6430
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 72, !dbg !6431
  store i8 %2, ptr addrspace(271) %72, align 8, !dbg !6432
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 73, !dbg !6433
  store i8 %3, ptr addrspace(271) %73, align 1, !dbg !6434
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 74, !dbg !6435
  store i8 %4, ptr addrspace(271) %74, align 2, !dbg !6436
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 75, !dbg !6437
  store i8 %69, ptr addrspace(271) %75, align 1, !dbg !6438
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 76, !dbg !6439
  store float 1.000000e+00, ptr addrspace(271) %76, align 4, !dbg !6440
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 96, !dbg !6441
  store i8 %6, ptr addrspace(271) %77, align 8, !dbg !6442
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 97, !dbg !6443
  store i8 %7, ptr addrspace(271) %78, align 1, !dbg !6444
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 98, !dbg !6445
  store i8 %8, ptr addrspace(271) %79, align 2, !dbg !6446
  %80 = trunc i32 %55 to i8, !dbg !6447
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 99, !dbg !6448
  store i8 %80, ptr addrspace(271) %81, align 1, !dbg !6449
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 100, !dbg !6450
  store float 1.000000e+00, ptr addrspace(271) %82, align 4, !dbg !6451
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 120, !dbg !6452
  store i8 %6, ptr addrspace(271) %83, align 8, !dbg !6453
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 121, !dbg !6454
  store i8 %7, ptr addrspace(271) %84, align 1, !dbg !6455
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 122, !dbg !6456
  store i8 %8, ptr addrspace(271) %85, align 2, !dbg !6457
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 123, !dbg !6458
  store i8 %80, ptr addrspace(271) %86, align 1, !dbg !6459
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 124, !dbg !6460
  store float 1.000000e+00, ptr addrspace(271) %87, align 4, !dbg !6461
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 56, !dbg !6462
  store float 0.000000e+00, ptr addrspace(271) %88, align 8, !dbg !6463
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 60, !dbg !6464
  store float %53, ptr addrspace(271) %89, align 4, !dbg !6465
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 80, !dbg !6466
  store float 1.000000e+00, ptr addrspace(271) %90, align 8, !dbg !6467
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 84, !dbg !6468
  store float %51, ptr addrspace(271) %91, align 4, !dbg !6469
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 104, !dbg !6470
  store float 0.000000e+00, ptr addrspace(271) %92, align 8, !dbg !6471
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 108, !dbg !6472
  store float %56, ptr addrspace(271) %93, align 4, !dbg !6473
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 128, !dbg !6474
  store float 1.000000e+00, ptr addrspace(271) %94, align 8, !dbg !6475
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 132, !dbg !6476
  store float %57, ptr addrspace(271) %95, align 4, !dbg !6477
  %96 = load i32, ptr %16, align 16, !dbg !6478
  %97 = shl i32 %96, 4, !dbg !6479
  %98 = add i32 %97, 28672, !dbg !6480
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 64, !dbg !6481
  %100 = load i64, ptr addrspace(271) %99, align 8, !dbg !6482
  %101 = and i32 %98, 65520, !dbg !6482
  %102 = zext nneg i32 %101 to i64, !dbg !6482
  %103 = and i64 %100, -65536, !dbg !6482
  %104 = or disjoint i64 %103, %102, !dbg !6483
  store i64 %104, ptr addrspace(271) %99, align 8, !dbg !6484
  %105 = load i32, ptr %41, align 4, !dbg !6485
  %106 = shl i32 %105, 20, !dbg !6486
  %107 = add i32 %106, 1912602624, !dbg !6487
  %108 = or disjoint i32 %107, %101, !dbg !6488
  %109 = zext i32 %108 to i64, !dbg !6488
  %110 = or disjoint i64 %109, -4294967296, !dbg !6489
  store i64 %110, ptr addrspace(271) %99, align 8, !dbg !6490
  %111 = load i32, ptr %38, align 16, !dbg !6491
  %112 = shl i32 %111, 4, !dbg !6492
  %113 = add i32 %112, 28672, !dbg !6493
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 88, !dbg !6494
  %115 = load i64, ptr addrspace(271) %114, align 8, !dbg !6495
  %116 = and i32 %113, 65520, !dbg !6495
  %117 = zext nneg i32 %116 to i64, !dbg !6495
  %118 = and i64 %115, -65536, !dbg !6495
  %119 = or disjoint i64 %118, %117, !dbg !6496
  store i64 %119, ptr addrspace(271) %114, align 8, !dbg !6497
  %120 = load i32, ptr %42, align 4, !dbg !6498
  %121 = shl i32 %120, 20, !dbg !6499
  %122 = add i32 %121, 1912602624, !dbg !6500
  %123 = or disjoint i32 %122, %116, !dbg !6501
  %124 = zext i32 %123 to i64, !dbg !6501
  %125 = or disjoint i64 %124, -4294967296, !dbg !6502
  store i64 %125, ptr addrspace(271) %114, align 8, !dbg !6503
  %126 = load i32, ptr %39, align 16, !dbg !6504
  %127 = shl i32 %126, 4, !dbg !6505
  %128 = add i32 %127, 28672, !dbg !6506
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 112, !dbg !6507
  %130 = load i64, ptr addrspace(271) %129, align 8, !dbg !6508
  %131 = and i32 %128, 65520, !dbg !6508
  %132 = zext nneg i32 %131 to i64, !dbg !6508
  %133 = and i64 %130, -65536, !dbg !6508
  %134 = or disjoint i64 %133, %132, !dbg !6509
  store i64 %134, ptr addrspace(271) %129, align 8, !dbg !6510
  %135 = load i32, ptr %43, align 4, !dbg !6511
  %136 = shl i32 %135, 20, !dbg !6512
  %137 = add i32 %136, 1912602624, !dbg !6513
  %138 = or disjoint i32 %137, %131, !dbg !6514
  %139 = zext i32 %138 to i64, !dbg !6514
  %140 = or disjoint i64 %139, -4294967296, !dbg !6515
  store i64 %140, ptr addrspace(271) %129, align 8, !dbg !6516
  %141 = load i32, ptr %40, align 16, !dbg !6517
  %142 = shl i32 %141, 4, !dbg !6518
  %143 = add i32 %142, 28672, !dbg !6519
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 136, !dbg !6520
  %145 = load i64, ptr addrspace(271) %144, align 8, !dbg !6521
  %146 = and i32 %143, 65520, !dbg !6521
  %147 = zext nneg i32 %146 to i64, !dbg !6521
  %148 = and i64 %145, -65536, !dbg !6521
  %149 = or disjoint i64 %148, %147, !dbg !6522
  store i64 %149, ptr addrspace(271) %144, align 8, !dbg !6523
  %150 = load i32, ptr %44, align 4, !dbg !6524
  %151 = shl i32 %150, 20, !dbg !6525
  %152 = add i32 %151, 1912602624, !dbg !6526
  %153 = or disjoint i32 %152, %146, !dbg !6527
  %154 = zext i32 %153 to i64, !dbg !6527
  %155 = or disjoint i64 %154, -4294967296, !dbg !6528
  store i64 %155, ptr addrspace(271) %144, align 8, !dbg !6529
  %156 = load i64, ptr %11, align 8, !dbg !6530
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 40, !dbg !6531
  store i64 %156, ptr addrspace(271) %157, align 8, !dbg !6532
    #dbg_value(ptr poison, !6533, !DIExpression(), !6539)
    #dbg_value(i32 %1, !6536, !DIExpression(), !6539)
    #dbg_value(i32 poison, !6537, !DIExpression(), !6539)
  %158 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !6541
    #dbg_value(ptr addrspace(271) %166, !6538, !DIExpression(), !6539)
    #dbg_value(ptr addrspace(271) %166, !6538, !DIExpression(), !6539)
  br i1 %45, label %164, label %159, !dbg !6543

159:                                              ; preds = %50
  br i1 %46, label %160, label %162, !dbg !6544

160:                                              ; preds = %159
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 65520, !dbg !6546
  br label %164, !dbg !6548

162:                                              ; preds = %159
  %163 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %158, i32 %1, !dbg !6549
  br label %164

164:                                              ; preds = %50, %160, %162
  %165 = phi ptr addrspace(271) [ %161, %160 ], [ %163, %162 ], [ %158, %50 ]
    #dbg_value(i32 %49, !6537, !DIExpression(), !6539)
  %166 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %165, i32 %49, !dbg !6541
    #dbg_value(ptr addrspace(271) %166, !6538, !DIExpression(), !6539)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 4, !dbg !6551
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 4, !dbg !6551
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 4, !dbg !6552
  store ptr addrspace(271) %58, ptr addrspace(271) %169, align 4, !dbg !6553
  store ptr addrspace(271) %58, ptr addrspace(271) %167, align 4, !dbg !6554
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef nonnull %32) #9, !dbg !6555
    #dbg_value(i32 %55, !6345, !DIExpression(), !6348)
  call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef nonnull %30) #9, !dbg !6556
    #dbg_value(float %56, !6332, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6348)
    #dbg_value(float %57, !6332, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !6348)
  %170 = fadd float %17, %54, !dbg !6557
    #dbg_value(i32 %55, !6344, !DIExpression(), !6348)
    #dbg_value(float %56, !6332, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !6348)
    #dbg_value(float %170, !6340, !DIExpression(), !6348)
  %171 = fcmp ule float %170, 1.000000e+00, !dbg !6391
  br i1 %171, label %50, label %172, !dbg !6558, !llvm.loop !6559

172:                                              ; preds = %164, %13
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !6562
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !6562
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !6562
  ret void, !dbg !6563
}

; Function Attrs: noimplicitfloat
declare !dbg !6564 dso_local void @ClipVtx_SetArray(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRay_DrawClipped(ptr noundef readonly captures(none) %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #0 !dbg !6568 {
  %4 = alloca [16 x %struct.EftTClipVtx], align 16, !DIAssignID !6585
    #dbg_assign(i1 poison, !6575, !DIExpression(), !6585, ptr %4, !DIExpression(), !6586)
  %5 = alloca [9 x %struct.EftTIVec], align 16, !DIAssignID !6587
    #dbg_assign(i1 poison, !6577, !DIExpression(), !6587, ptr %5, !DIExpression(), !6586)
  %6 = alloca [9 x %struct.EftTVec], align 16, !DIAssignID !6588
    #dbg_assign(i1 poison, !6579, !DIExpression(), !6588, ptr %6, !DIExpression(), !6586)
    #dbg_value(ptr %0, !6572, !DIExpression(), !6586)
    #dbg_value(i32 %1, !6573, !DIExpression(), !6586)
    #dbg_value(i64 %2, !6574, !DIExpression(), !6586)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !6589
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %4, ptr noundef nonnull align 16 dereferenceable(144) %0, i64 144, i1 false), !dbg !6590, !DIAssignID !6591
    #dbg_assign(i1 poison, !6575, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !6591, ptr %4, !DIExpression(), !6586)
    #dbg_value(ptr %4, !6572, !DIExpression(), !6586)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !6592
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !6593
    #dbg_value(i32 3, !6582, !DIExpression(), !6586)
  %7 = tail call ptr @EftGfx_GetClipPlanes() #9, !dbg !6594
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !6595
    #dbg_value(i32 0, !6583, !DIExpression(), !6586)
    #dbg_value(ptr addrspace(271) %8, !6581, !DIExpression(), !6586)
  %9 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %7, i32 noundef 3) #9, !dbg !6596
    #dbg_value(i32 %9, !6582, !DIExpression(), !6586)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !6599
    #dbg_value(ptr addrspace(271) %10, !6581, !DIExpression(), !6586)
    #dbg_value(i32 1, !6583, !DIExpression(), !6586)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !6600
  %12 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %11, i32 noundef %9) #9, !dbg !6601
    #dbg_value(i32 %12, !6582, !DIExpression(), !6586)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !6602
    #dbg_value(ptr addrspace(271) %13, !6581, !DIExpression(), !6586)
    #dbg_value(i32 2, !6583, !DIExpression(), !6586)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !6600
  %15 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %14, i32 noundef %12) #9, !dbg !6603
    #dbg_value(i32 %15, !6582, !DIExpression(), !6586)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !6604
    #dbg_value(ptr addrspace(271) %16, !6581, !DIExpression(), !6586)
    #dbg_value(i32 3, !6583, !DIExpression(), !6586)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !6600
  %18 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %17, i32 noundef %15) #9, !dbg !6605
    #dbg_value(i32 %18, !6582, !DIExpression(), !6586)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !6606
    #dbg_value(ptr addrspace(271) %19, !6581, !DIExpression(), !6586)
    #dbg_value(i32 4, !6583, !DIExpression(), !6586)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !6600
  %21 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %4, ptr noundef %20, i32 noundef %18) #9, !dbg !6607
    #dbg_value(i32 %21, !6582, !DIExpression(), !6586)
    #dbg_value(ptr addrspace(271) %19, !6581, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !6586)
    #dbg_value(i32 5, !6583, !DIExpression(), !6586)
  %22 = icmp eq i32 %21, 0, !dbg !6608
  br i1 %22, label %51, label %23, !dbg !6610

23:                                               ; preds = %3
  call void @ClipPoly_ProjectCur(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %4, i32 noundef %21) #9, !dbg !6611
    #dbg_value(i32 2, !6583, !DIExpression(), !6586)
  %24 = icmp sgt i32 %21, 2, !dbg !6613
  br i1 %24, label %25, label %51, !dbg !6615

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %28 = zext nneg i32 %21 to i64, !dbg !6616
  br label %29, !dbg !6615

29:                                               ; preds = %25, %29
  %30 = phi i64 [ 2, %25 ], [ %49, %29 ]
    #dbg_value(i64 %30, !6583, !DIExpression(), !6586)
  %31 = load i32, ptr %26, align 8, !dbg !6617
  %32 = add nsw i64 %30, -1, !dbg !6619
  %33 = getelementptr inbounds %struct.EftTIVec, ptr %5, i64 %32, !dbg !6620
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8, !dbg !6621
  %35 = load i32, ptr %34, align 8, !dbg !6621
  %36 = add nsw i32 %35, %31, !dbg !6622
  %37 = getelementptr inbounds nuw %struct.EftTIVec, ptr %5, i64 %30, !dbg !6623
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 8, !dbg !6624
  %39 = load i32, ptr %38, align 8, !dbg !6624
  %40 = add nsw i32 %36, %39, !dbg !6625
  %41 = sdiv i32 %40, 3, !dbg !6626
    #dbg_value(i32 %41, !6584, !DIExpression(), !6586)
  store i32 16777215, ptr %26, align 8, !dbg !6627, !DIAssignID !6628
    #dbg_assign(i32 16777215, !6577, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !6628, ptr %26, !DIExpression(), !6586)
  store i32 16777215, ptr %34, align 8, !dbg !6629
  store i32 16777215, ptr %38, align 8, !dbg !6630
  %42 = getelementptr inbounds %struct.EftTClipVtx, ptr %4, i64 %32, !dbg !6631
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 32, !dbg !6632
  %44 = getelementptr inbounds nuw %struct.EftTClipVtx, ptr %4, i64 %30, !dbg !6633
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 32, !dbg !6634
  %46 = getelementptr inbounds %struct.EftTVec, ptr %6, i64 %32, !dbg !6635
  %47 = getelementptr inbounds nuw %struct.EftTVec, ptr %6, i64 %30, !dbg !6636
  %48 = ashr i32 %41, 8, !dbg !6637
  call void @EftPrim_DrawTriangle(ptr noundef nonnull %5, ptr noundef nonnull %33, ptr noundef nonnull %37, ptr noundef nonnull %27, ptr noundef nonnull %43, ptr noundef nonnull %45, ptr noundef nonnull %6, ptr noundef nonnull %46, ptr noundef nonnull %47, i32 noundef 0, i32 noundef 0, i32 noundef %1, i32 noundef %48, i64 noundef %2) #9, !dbg !6638
  %49 = add nuw nsw i64 %30, 1, !dbg !6639
    #dbg_value(i64 %49, !6583, !DIExpression(), !6586)
  %50 = icmp eq i64 %49, %28, !dbg !6616
  br i1 %50, label %51, label %29, !dbg !6640, !llvm.loop !6641

51:                                               ; preds = %29, %23, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !6644
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !6644
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !6644
  ret void, !dbg !6645
}

; Function Attrs: noimplicitfloat
declare !dbg !6646 dso_local void @Vec3_Div(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6647 dso_local ptr @EftGfx_GetClipPlanes() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6651 dso_local i32 @ClipPoly_ClipPlane(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6654 dso_local void @ClipPoly_ProjectCur(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !6657 dso_local void @EftPrim_DrawTriangle(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #11 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!378, !379, !380, !381, !382, !383, !384}
!llvm.ident = !{!385}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_s.c", directory: "/src")
!2 = !{!3, !101, !20, !51, !110, !112, !65, !118, !137, !168, !169, !179, !211, !236, !244, !247, !252, !242, !281, !286, !111, !338, !349, !35}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiProp", file: !5, line: 121, baseType: !6)
!5 = !DIFile(filename: "include/battle/eft_s.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiProp", file: !5, line: 95, size: 3840, elements: !7)
!7 = !{!8, !55, !56, !57, !58, !59, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !84, !85, !94, !96, !97}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !6, file: !5, line: 96, baseType: !9, size: 640, align: 128)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiPropArg", file: !5, line: 70, baseType: !10)
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiPropArg", file: !5, line: 54, size: 640, align: 128, elements: !11)
!11 = !{!12, !30, !33, !34, !37, !38, !39, !42, !43, !44, !45, !46, !47, !48, !49}
!12 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !10, file: !5, line: 55, baseType: !13, size: 128, align: 128)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec", file: !5, line: 28, baseType: !14)
!14 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftVec", file: !5, line: 23, size: 128, align: 128, elements: !15)
!15 = !{!16, !26}
!16 = !DIDerivedType(tag: DW_TAG_member, scope: !14, file: !5, line: 24, baseType: !17, size: 128)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !14, file: !5, line: 24, size: 128, elements: !18)
!18 = !{!19, !23, !24, !25}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !17, file: !5, line: 25, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !21, line: 21, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !17, file: !5, line: 25, baseType: !20, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !17, file: !5, line: 25, baseType: !20, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !17, file: !5, line: 25, baseType: !20, size: 32, offset: 96)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !14, file: !5, line: 27, baseType: !27, size: 128)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 4)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !10, file: !5, line: 56, baseType: !31, size: 16, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !21, line: 15, baseType: !32)
!32 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !10, file: !5, line: 57, baseType: !31, size: 16, offset: 144)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !10, file: !5, line: 58, baseType: !35, size: 16, offset: 160)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !21, line: 16, baseType: !36)
!36 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !10, file: !5, line: 59, baseType: !35, size: 16, offset: 176)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !10, file: !5, line: 60, baseType: !31, size: 16, offset: 192)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !10, file: !5, line: 61, baseType: !40, size: 8, offset: 208)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !21, line: 14, baseType: !41)
!41 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B", scope: !10, file: !5, line: 62, baseType: !40, size: 8, offset: 216)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !10, file: !5, line: 63, baseType: !31, size: 16, offset: 224)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk1E", scope: !10, file: !5, line: 64, baseType: !31, size: 16, offset: 240)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !10, file: !5, line: 65, baseType: !20, size: 32, offset: 256)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !10, file: !5, line: 66, baseType: !20, size: 32, offset: 288)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !10, file: !5, line: 67, baseType: !20, size: 32, offset: 320)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !10, file: !5, line: 68, baseType: !20, size: 32, offset: 352)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !10, file: !5, line: 69, baseType: !50, size: 256, offset: 384)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 256, elements: !53)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !52)
!52 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!53 = !{!54}
!54 = !DISubrange(count: 8)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "nodePos", scope: !6, file: !5, line: 97, baseType: !13, size: 128, align: 128, offset: 640)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !6, file: !5, line: 98, baseType: !13, size: 128, align: 128, offset: 768)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !6, file: !5, line: 99, baseType: !13, size: 128, align: 128, offset: 896)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !6, file: !5, line: 100, baseType: !13, size: 128, align: 128, offset: 1024)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "block", scope: !6, file: !5, line: 101, baseType: !60, size: 512, offset: 1152)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiPropBlock", file: !5, line: 75, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiPropBlock", file: !5, line: 73, size: 512, elements: !62)
!62 = !{!63}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !61, file: !5, line: 74, baseType: !64, size: 512)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 512, elements: !53)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !21, line: 20, baseType: !66)
!66 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 102, baseType: !51, size: 32, offset: 1664)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !6, file: !5, line: 103, baseType: !51, size: 32, offset: 1696)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !6, file: !5, line: 104, baseType: !51, size: 32, offset: 1728)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !6, file: !5, line: 105, baseType: !20, size: 32, offset: 1760)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !6, file: !5, line: 106, baseType: !20, size: 32, offset: 1792)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4", scope: !6, file: !5, line: 107, baseType: !20, size: 32, offset: 1824)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !6, file: !5, line: 108, baseType: !20, size: 32, offset: 1856)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "spinRate", scope: !6, file: !5, line: 109, baseType: !20, size: 32, offset: 1888)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "gravity", scope: !6, file: !5, line: 110, baseType: !20, size: 32, offset: 1920)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !6, file: !5, line: 111, baseType: !31, size: 16, offset: 1952)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unkF6", scope: !6, file: !5, line: 112, baseType: !31, size: 16, offset: 1968)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unkF8", scope: !6, file: !5, line: 113, baseType: !31, size: 16, offset: 1984)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA", scope: !6, file: !5, line: 114, baseType: !31, size: 16, offset: 2000)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "modelInfo", scope: !6, file: !5, line: 115, baseType: !81, size: 384, offset: 2016)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 384, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 48)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "modelObj", scope: !6, file: !5, line: 116, baseType: !51, size: 32, offset: 2400)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "frag", scope: !6, file: !5, line: 117, baseType: !86, size: 1280, offset: 2432)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !87, size: 1280, elements: !92)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiPropFrag", file: !5, line: 80, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiPropFrag", file: !5, line: 77, size: 256, elements: !89)
!89 = !{!90, !91}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !88, file: !5, line: 78, baseType: !13, size: 128, align: 128)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !88, file: !5, line: 79, baseType: !13, size: 128, align: 128, offset: 128)
!92 = !{!93}
!93 = !DISubrange(count: 5)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !6, file: !5, line: 118, baseType: !95, size: 32, offset: 3712)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "fragTimer", scope: !6, file: !5, line: 119, baseType: !31, size: 16, offset: 3744)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D6", scope: !6, file: !5, line: 120, baseType: !98, size: 80, offset: 3760)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 80, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 10)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !103, line: 13, baseType: !104)
!103 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !103, line: 8, size: 128, elements: !105)
!105 = !{!106, !107, !108, !109}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !104, file: !103, line: 9, baseType: !22, size: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !104, file: !103, line: 10, baseType: !22, size: 32, offset: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !104, file: !103, line: 11, baseType: !22, size: 32, offset: 64)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !104, file: !103, line: 12, baseType: !22, size: 32, offset: 96)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !21, line: 18, baseType: !111)
!111 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSTexEntry", file: !5, line: 49, baseType: !114)
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSTexEntry", file: !5, line: 46, size: 128, align: 128, elements: !115)
!115 = !{!116, !117}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !114, file: !5, line: 47, baseType: !65, size: 64)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !114, file: !5, line: 48, baseType: !65, size: 64, offset: 64)
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcNode", file: !5, line: 289, baseType: !120)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcNode", file: !5, line: 277, size: 768, elements: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !133}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !120, file: !5, line: 278, baseType: !13, size: 128, align: 128)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "jit", scope: !120, file: !5, line: 279, baseType: !13, size: 128, align: 128, offset: 128)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !120, file: !5, line: 280, baseType: !13, size: 128, align: 128, offset: 256)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !120, file: !5, line: 281, baseType: !13, size: 128, align: 128, offset: 384)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !120, file: !5, line: 282, baseType: !51, size: 32, offset: 512)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "widthA", scope: !120, file: !5, line: 283, baseType: !20, size: 32, offset: 544)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "widthB", scope: !120, file: !5, line: 284, baseType: !20, size: 32, offset: 576)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !120, file: !5, line: 285, baseType: !20, size: 32, offset: 608)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "amp", scope: !120, file: !5, line: 286, baseType: !20, size: 32, offset: 640)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !120, file: !5, line: 287, baseType: !132, size: 32, offset: 672)
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !120, file: !5, line: 288, baseType: !134, size: 64, offset: 704)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 64, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 2)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcPkt", file: !139, line: 791, baseType: !140)
!139 = !DIFile(filename: "port/build/gen/src/src/battle/eft_s.c", directory: "/src")
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcPkt", file: !139, line: 781, size: 1152, elements: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !140, file: !139, line: 782, baseType: !110, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !140, file: !139, line: 783, baseType: !110, size: 32, offset: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !140, file: !139, line: 784, baseType: !110, size: 32, offset: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !140, file: !139, line: 785, baseType: !110, size: 32, offset: 96)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !140, file: !139, line: 786, baseType: !65, size: 64, offset: 128)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !140, file: !139, line: 787, baseType: !65, size: 64, offset: 192)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !140, file: !139, line: 788, baseType: !65, size: 64, offset: 256)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !140, file: !139, line: 789, baseType: !65, size: 64, offset: 320)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !140, file: !139, line: 790, baseType: !151, size: 768, offset: 384)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 768, elements: !28)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSGsVtx", file: !139, line: 778, baseType: !153)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSGsVtx", file: !139, line: 772, size: 192, elements: !154)
!154 = !{!155, !157, !158, !159, !160}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !153, file: !139, line: 773, baseType: !156, size: 32)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 32, elements: !28)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !153, file: !139, line: 774, baseType: !20, size: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !153, file: !139, line: 775, baseType: !20, size: 32, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !153, file: !139, line: 776, baseType: !20, size: 32, offset: 96)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !153, file: !139, line: 777, baseType: !161, size: 64, offset: 128)
!161 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSXyzf", file: !139, line: 770, baseType: !162)
!162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSXyzf", file: !139, line: 765, size: 64, elements: !163)
!163 = !{!164, !165, !166, !167}
!164 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !162, file: !139, line: 766, baseType: !65, size: 16, flags: DIFlagBitField, extraData: i64 0)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !162, file: !139, line: 767, baseType: !65, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !162, file: !139, line: 768, baseType: !65, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !162, file: !139, line: 769, baseType: !65, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 32)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 32)
!170 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !171, line: 24, baseType: !172)
!171 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !171, line: 19, size: 128, elements: !173)
!173 = !{!174, !175, !176, !178}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !172, file: !171, line: 20, baseType: !35, size: 16)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !172, file: !171, line: 21, baseType: !35, size: 16, offset: 16)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !172, file: !171, line: 22, baseType: !177, size: 32, offset: 32)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !172, file: !171, line: 23, baseType: !134, size: 64, offset: 64)
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!180 = !DISubroutineType(types: !181)
!181 = !{null, !182}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 64)
!183 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTask", file: !184, line: 45, baseType: !185)
!184 = !DIFile(filename: "include/battle/eft_t.h", directory: "/src")
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTask", file: !184, line: 35, size: 512, elements: !186)
!186 = !{!187, !188, !192, !196, !200, !206, !208, !209, !210}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !185, file: !184, line: 36, baseType: !40, size: 8)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !185, file: !184, line: 37, baseType: !189, size: 56, offset: 8)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 56, elements: !190)
!190 = !{!191}
!191 = !DISubrange(count: 7)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !185, file: !184, line: 38, baseType: !193, size: 128, offset: 64)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !194)
!194 = !{!195}
!195 = !DISubrange(count: 16)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !185, file: !184, line: 39, baseType: !197, size: 96, offset: 192)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 96, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 12)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !185, file: !184, line: 40, baseType: !201, size: 32, offset: 288)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTaskList", file: !184, line: 48, size: 64, elements: !203)
!203 = !{!204, !205}
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !202, file: !184, line: 49, baseType: !51, size: 32)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !202, file: !184, line: 50, baseType: !51, size: 32, offset: 32)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !185, file: !184, line: 41, baseType: !207, size: 32, offset: 320)
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !95, size: 32)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !185, file: !184, line: 42, baseType: !197, size: 96, offset: 352)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !185, file: !184, line: 43, baseType: !95, size: 32, offset: 448)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !185, file: !184, line: 44, baseType: !51, size: 32, offset: 480)
!211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !212, size: 32)
!212 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTCamView", file: !184, line: 69, baseType: !213)
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTCamView", file: !184, line: 62, size: 4480, elements: !214)
!214 = !{!215, !219, !226, !230, !231, !235}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !213, file: !184, line: 63, baseType: !216, size: 512)
!216 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 512, elements: !217)
!217 = !{!218}
!218 = !DISubrange(count: 64)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !213, file: !184, line: 64, baseType: !220, size: 512, offset: 512)
!220 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !103, line: 27, baseType: !221)
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !103, line: 25, size: 512, elements: !222)
!222 = !{!223}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !221, file: !103, line: 26, baseType: !224, size: 512)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 512, elements: !225)
!225 = !{!29, !29}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !213, file: !184, line: 65, baseType: !227, size: 1536, offset: 1024)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 1536, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 192)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !213, file: !184, line: 66, baseType: !220, size: 512, offset: 2560)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !213, file: !184, line: 67, baseType: !232, size: 1280, offset: 3072)
!232 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 1280, elements: !233)
!233 = !{!234}
!234 = !DISubrange(count: 160)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !213, file: !184, line: 68, baseType: !102, size: 128, offset: 4352)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !237, size: 32)
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 32)
!238 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftChainMgr", file: !184, line: 140, baseType: !239)
!239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftChainMgr", file: !184, line: 137, size: 64, elements: !240)
!240 = !{!241, !243}
!241 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !239, file: !184, line: 138, baseType: !242, size: 32)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !239, file: !184, line: 139, baseType: !51, size: 32, offset: 32)
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!245 = !DISubroutineType(types: !246)
!246 = !{!95, !182, !51, !51}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 32)
!248 = !DISubroutineType(types: !249)
!249 = !{!250, !251, !251, !251}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 32)
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 32)
!253 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftChainStrand", file: !184, line: 109, baseType: !254)
!254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftChainStrand", file: !184, line: 102, size: 1664, elements: !255)
!255 = !{!256, !257, !261, !275, !276, !277}
!256 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !254, file: !184, line: 103, baseType: !220, size: 512)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !254, file: !184, line: 104, baseType: !258, size: 256, offset: 512)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 256, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 32)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !254, file: !184, line: 105, baseType: !262, size: 32, offset: 768)
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftChainLink", file: !184, line: 99, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftChainLink", file: !184, line: 93, size: 704, elements: !265)
!265 = !{!266, !267, !268, !269, !273}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !264, file: !184, line: 94, baseType: !102, size: 128)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !264, file: !184, line: 95, baseType: !102, size: 128, offset: 128)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !264, file: !184, line: 96, baseType: !102, size: 128, offset: 256)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !264, file: !184, line: 97, baseType: !270, size: 288, offset: 384)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 288, elements: !271)
!271 = !{!272}
!272 = !DISubrange(count: 36)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !264, file: !184, line: 98, baseType: !274, size: 32, offset: 672)
!274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !254, file: !184, line: 106, baseType: !51, size: 32, offset: 800)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !254, file: !184, line: 107, baseType: !51, size: 32, offset: 832)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !254, file: !184, line: 108, baseType: !278, size: 800, offset: 864)
!278 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 800, elements: !279)
!279 = !{!280}
!280 = !DISubrange(count: 100)
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !282, size: 32)
!282 = !DISubroutineType(types: !283)
!283 = !{null, !284, !284, !285, !284, !284}
!284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 64)
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 32)
!287 = !DISubroutineType(types: !288)
!288 = !{null, !289, !51, !51, !51}
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 64)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftChainWork", file: !184, line: 134, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftChainWork", file: !184, line: 118, size: 30848, elements: !292)
!292 = !{!293, !314, !318, !320, !321, !322, !323, !327, !328, !329, !330, !331, !332, !333, !334}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !291, file: !184, line: 119, baseType: !294, size: 512)
!294 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftChainArg", file: !184, line: 90, baseType: !295)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftChainArg", file: !184, line: 80, size: 512, elements: !296)
!296 = !{!297, !305, !306, !307, !308, !309, !310, !311, !313}
!297 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !295, file: !184, line: 81, baseType: !298, size: 128, align: 128)
!298 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTVec", file: !184, line: 30, baseType: !299)
!299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTVec", file: !184, line: 25, size: 128, align: 128, elements: !300)
!300 = !{!301, !302, !303, !304}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !299, file: !184, line: 26, baseType: !20, size: 32)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !299, file: !184, line: 27, baseType: !20, size: 32, offset: 32)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !299, file: !184, line: 28, baseType: !20, size: 32, offset: 64)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !299, file: !184, line: 29, baseType: !20, size: 32, offset: 96)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !295, file: !184, line: 82, baseType: !298, size: 128, align: 128, offset: 128)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !295, file: !184, line: 83, baseType: !51, size: 32, offset: 256)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !295, file: !184, line: 84, baseType: !51, size: 32, offset: 288)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !295, file: !184, line: 85, baseType: !20, size: 32, offset: 320)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !295, file: !184, line: 86, baseType: !20, size: 32, offset: 352)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !295, file: !184, line: 87, baseType: !242, size: 32, offset: 384)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !295, file: !184, line: 88, baseType: !312, size: 32, offset: 416)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !295, file: !184, line: 89, baseType: !312, size: 32, offset: 448)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !291, file: !184, line: 120, baseType: !315, size: 2048, offset: 512)
!315 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 2048, elements: !316)
!316 = !{!317}
!317 = !DISubrange(count: 256)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "strand", scope: !291, file: !184, line: 121, baseType: !319, size: 26624, offset: 2560)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !253, size: 26624, elements: !194)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !291, file: !184, line: 122, baseType: !220, size: 512, offset: 29184)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !291, file: !184, line: 123, baseType: !51, size: 32, offset: 29696)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !291, file: !184, line: 124, baseType: !40, size: 8, offset: 29728)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unkE85", scope: !291, file: !184, line: 125, baseType: !324, size: 88, offset: 29736)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 88, elements: !325)
!325 = !{!326}
!326 = !DISubrange(count: 11)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "unkE90", scope: !291, file: !184, line: 126, baseType: !51, size: 32, offset: 29824)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "unkE94", scope: !291, file: !184, line: 127, baseType: !197, size: 96, offset: 29856)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unkEA0", scope: !291, file: !184, line: 128, baseType: !20, size: 32, offset: 29952)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "unkEA4", scope: !291, file: !184, line: 129, baseType: !20, size: 32, offset: 29984)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unkEA8", scope: !291, file: !184, line: 130, baseType: !197, size: 96, offset: 30016)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !291, file: !184, line: 131, baseType: !20, size: 32, offset: 30112)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !291, file: !184, line: 132, baseType: !20, size: 32, offset: 30144)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "unkEBC", scope: !291, file: !184, line: 133, baseType: !335, size: 672, offset: 30176)
!335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 672, elements: !336)
!336 = !{!337}
!337 = !DISubrange(count: 84)
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !339, size: 32)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !341, !284}
!341 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !342, size: 64)
!342 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTIVec", file: !184, line: 59, baseType: !343)
!343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTIVec", file: !184, line: 54, size: 128, elements: !344)
!344 = !{!345, !346, !347, !348}
!345 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !343, file: !184, line: 55, baseType: !51, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !343, file: !184, line: 56, baseType: !51, size: 32, offset: 32)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !343, file: !184, line: 57, baseType: !51, size: 32, offset: 64)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !343, file: !184, line: 58, baseType: !51, size: 32, offset: 96)
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !350, size: 32)
!350 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTQuadPkt", file: !184, line: 254, baseType: !351)
!351 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTQuadPkt", file: !184, line: 244, size: 1152, elements: !352)
!352 = !{!353, !354, !355, !356, !357, !358, !359, !360, !361}
!353 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !351, file: !184, line: 245, baseType: !110, size: 32)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !351, file: !184, line: 246, baseType: !110, size: 32, offset: 32)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !351, file: !184, line: 247, baseType: !110, size: 32, offset: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !351, file: !184, line: 248, baseType: !110, size: 32, offset: 96)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !351, file: !184, line: 249, baseType: !65, size: 64, offset: 128)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !351, file: !184, line: 250, baseType: !65, size: 64, offset: 192)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !351, file: !184, line: 251, baseType: !65, size: 64, offset: 256)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !351, file: !184, line: 252, baseType: !65, size: 64, offset: 320)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !351, file: !184, line: 253, baseType: !362, size: 768, offset: 384)
!362 = !DICompositeType(tag: DW_TAG_array_type, baseType: !363, size: 768, elements: !28)
!363 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTGsVtx", file: !184, line: 241, baseType: !364)
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTGsVtx", file: !184, line: 235, size: 192, elements: !365)
!365 = !{!366, !367, !368, !369, !370}
!366 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !364, file: !184, line: 236, baseType: !156, size: 32)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !364, file: !184, line: 237, baseType: !20, size: 32, offset: 32)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !364, file: !184, line: 238, baseType: !20, size: 32, offset: 64)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !364, file: !184, line: 239, baseType: !20, size: 32, offset: 96)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !364, file: !184, line: 240, baseType: !371, size: 64, offset: 128)
!371 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTXyzf", file: !184, line: 233, baseType: !372)
!372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTXyzf", file: !184, line: 228, size: 64, elements: !373)
!373 = !{!374, !375, !376, !377}
!374 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !372, file: !184, line: 229, baseType: !65, size: 16, flags: DIFlagBitField, extraData: i64 0)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !372, file: !184, line: 230, baseType: !65, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !372, file: !184, line: 231, baseType: !65, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !372, file: !184, line: 232, baseType: !65, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!378 = !{i32 7, !"Dwarf Version", i32 4}
!379 = !{i32 2, !"Debug Info Version", i32 3}
!380 = !{i32 1, !"wchar_size", i32 2}
!381 = !{i32 8, !"PIC Level", i32 2}
!382 = !{i32 7, !"uwtable", i32 2}
!383 = !{i32 1, !"MaxTLSAlign", i32 65536}
!384 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!385 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!386 = distinct !DISubprogram(name: "EftKiObj_Reset", scope: !139, file: !139, line: 97, type: !387, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !407, keyInstructions: true)
!387 = !DISubroutineType(types: !388)
!388 = !{null, !389}
!389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !390, size: 64)
!390 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTask", file: !5, line: 43, baseType: !391)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTask", file: !5, line: 31, size: 512, elements: !392)
!392 = !{!393, !394, !398, !399, !400, !401, !403, !404, !405, !406}
!393 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !391, file: !5, line: 32, baseType: !40, size: 8)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !391, file: !5, line: 33, baseType: !395, size: 24, offset: 8)
!395 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 24, elements: !396)
!396 = !{!397}
!397 = !DISubrange(count: 3)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !391, file: !5, line: 34, baseType: !110, size: 32, offset: 32)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !391, file: !5, line: 36, baseType: !134, size: 64, offset: 64)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !391, file: !5, line: 37, baseType: !13, size: 128, align: 128, offset: 128)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !391, file: !5, line: 38, baseType: !402, size: 64, offset: 256)
!402 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 64, elements: !53)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !391, file: !5, line: 39, baseType: !207, size: 32, offset: 320)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !391, file: !5, line: 40, baseType: !197, size: 96, offset: 352)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !391, file: !5, line: 41, baseType: !95, size: 32, offset: 448)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !391, file: !5, line: 42, baseType: !51, size: 32, offset: 480)
!407 = !{!408}
!408 = !DILocalVariable(name: "task", arg: 1, scope: !386, file: !139, line: 97, type: !389)
!409 = !DILocation(line: 0, scope: !386)
!410 = !DILocation(line: 98, column: 5, scope: !386)
!411 = !DILocation(line: 99, column: 1, scope: !386, atomGroup: 1, atomRank: 1)
!412 = !DISubprogram(name: "BtlTask_SetDead", scope: !139, file: !139, line: 77, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!413 = distinct !DISubprogram(name: "EftKiObj_PostUpdateCb", scope: !139, file: !139, line: 102, type: !387, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !414, keyInstructions: true)
!414 = !{!415}
!415 = !DILocalVariable(name: "task", arg: 1, scope: !413, file: !139, line: 102, type: !389)
!416 = !DILocation(line: 0, scope: !413)
!417 = !DILocation(line: 103, column: 5, scope: !413)
!418 = !DILocation(line: 104, column: 1, scope: !413, atomGroup: 1, atomRank: 1)
!419 = distinct !DISubprogram(name: "EftKiObj_PostUpdate", scope: !139, file: !139, line: 190, type: !387, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !420, keyInstructions: true)
!420 = !{!421, !422}
!421 = !DILocalVariable(name: "task", arg: 1, scope: !419, file: !139, line: 190, type: !389)
!422 = !DILocalVariable(name: "w", scope: !419, file: !139, line: 191, type: !3)
!423 = !DILocation(line: 0, scope: !419)
!424 = !DILocation(line: 191, column: 42, scope: !419)
!425 = !DILocation(line: 191, column: 42, scope: !419, atomGroup: 1, atomRank: 2)
!426 = !DILocation(line: 193, column: 12, scope: !427)
!427 = distinct !DILexicalBlock(scope: !419, file: !139, line: 193, column: 9)
!428 = !DILocation(line: 193, column: 18, scope: !427)
!429 = !DILocation(line: 193, column: 18, scope: !427, atomGroup: 2, atomRank: 2)
!430 = !DILocation(line: 193, column: 18, scope: !427, atomGroup: 2, atomRank: 1)
!431 = !DILocation(line: 194, column: 45, scope: !432)
!432 = distinct !DILexicalBlock(scope: !433, file: !139, line: 194, column: 13)
!433 = distinct !DILexicalBlock(scope: !427, file: !139, line: 193, column: 26)
!434 = !DILocation(line: 194, column: 38, scope: !432)
!435 = !DILocation(line: 194, column: 14, scope: !432)
!436 = !DILocation(line: 194, column: 14, scope: !432, atomGroup: 3, atomRank: 2)
!437 = !DILocation(line: 0, scope: !432)
!438 = !DILocation(line: 194, column: 13, scope: !432, atomGroup: 3, atomRank: 1)
!439 = !DILocation(line: 195, column: 13, scope: !440)
!440 = distinct !DILexicalBlock(scope: !432, file: !139, line: 194, column: 56)
!441 = !DILocation(line: 196, column: 9, scope: !440)
!442 = !DILocation(line: 197, column: 13, scope: !443)
!443 = distinct !DILexicalBlock(scope: !432, file: !139, line: 196, column: 16)
!444 = !DILocation(line: 200, column: 30, scope: !445)
!445 = distinct !DILexicalBlock(scope: !427, file: !139, line: 199, column: 12)
!446 = !DILocation(line: 200, column: 9, scope: !445)
!447 = !DILocation(line: 202, column: 12, scope: !448)
!448 = distinct !DILexicalBlock(scope: !419, file: !139, line: 202, column: 9)
!449 = !DILocation(line: 202, column: 21, scope: !448, atomGroup: 4, atomRank: 2)
!450 = !DILocation(line: 202, column: 21, scope: !448, atomGroup: 4, atomRank: 1)
!451 = !DILocation(line: 203, column: 19, scope: !452)
!452 = distinct !DILexicalBlock(scope: !453, file: !139, line: 203, column: 13)
!453 = distinct !DILexicalBlock(scope: !448, file: !139, line: 202, column: 28)
!454 = !DILocation(line: 203, column: 26, scope: !452)
!455 = !DILocation(line: 203, column: 26, scope: !452, atomGroup: 5, atomRank: 2)
!456 = !DILocation(line: 203, column: 26, scope: !452, atomGroup: 5, atomRank: 1)
!457 = !DILocation(line: 204, column: 16, scope: !458)
!458 = distinct !DILexicalBlock(scope: !452, file: !139, line: 203, column: 34)
!459 = !DILocation(line: 204, column: 21, scope: !458, atomGroup: 6, atomRank: 1)
!460 = !DILocation(line: 205, column: 22, scope: !461)
!461 = distinct !DILexicalBlock(scope: !458, file: !139, line: 205, column: 17)
!462 = !DILocation(line: 205, column: 28, scope: !461)
!463 = !DILocation(line: 205, column: 28, scope: !461, atomGroup: 7, atomRank: 2)
!464 = !DILocation(line: 205, column: 17, scope: !461, atomGroup: 7, atomRank: 1)
!465 = !DILocation(line: 206, column: 57, scope: !466)
!466 = distinct !DILexicalBlock(scope: !461, file: !139, line: 205, column: 37)
!467 = !DILocation(line: 206, column: 27, scope: !466)
!468 = !DILocation(line: 206, column: 97, scope: !466)
!469 = !DILocation(line: 206, column: 17, scope: !466)
!470 = !DILocation(line: 207, column: 17, scope: !466)
!471 = !DILocation(line: 208, column: 26, scope: !466)
!472 = !DILocation(line: 209, column: 26, scope: !466, atomGroup: 9, atomRank: 2)
!473 = !DILocation(line: 210, column: 26, scope: !466, atomGroup: 10, atomRank: 1)
!474 = !DILocation(line: 211, column: 13, scope: !466)
!475 = !DILocation(line: 212, column: 33, scope: !476)
!476 = distinct !DILexicalBlock(scope: !452, file: !139, line: 212, column: 20)
!477 = !DILocation(line: 212, column: 33, scope: !476, atomGroup: 11, atomRank: 2)
!478 = !DILocation(line: 212, column: 33, scope: !476, atomGroup: 11, atomRank: 1)
!479 = !DILocation(line: 213, column: 22, scope: !480)
!480 = distinct !DILexicalBlock(scope: !481, file: !139, line: 213, column: 17)
!481 = distinct !DILexicalBlock(scope: !476, file: !139, line: 212, column: 41)
!482 = !DILocation(line: 213, column: 28, scope: !480)
!483 = !DILocation(line: 213, column: 28, scope: !480, atomGroup: 12, atomRank: 2)
!484 = !DILocation(line: 213, column: 17, scope: !480, atomGroup: 12, atomRank: 1)
!485 = !DILocation(line: 214, column: 37, scope: !486)
!486 = distinct !DILexicalBlock(scope: !480, file: !139, line: 213, column: 36)
!487 = !DILocation(line: 214, column: 17, scope: !486)
!488 = !DILocation(line: 215, column: 34, scope: !486)
!489 = !DILocation(line: 215, column: 41, scope: !486, atomGroup: 13, atomRank: 2)
!490 = !DILocation(line: 215, column: 20, scope: !486)
!491 = !DILocation(line: 215, column: 26, scope: !486, atomGroup: 13, atomRank: 1)
!492 = !DILocation(line: 216, column: 41, scope: !486)
!493 = !DILocation(line: 216, column: 41, scope: !486, atomGroup: 14, atomRank: 2)
!494 = !DILocation(line: 216, column: 24, scope: !486)
!495 = !DILocation(line: 216, column: 26, scope: !486, atomGroup: 14, atomRank: 1)
!496 = !DILocation(line: 217, column: 41, scope: !486)
!497 = !DILocation(line: 217, column: 41, scope: !486, atomGroup: 15, atomRank: 2)
!498 = !DILocation(line: 217, column: 24, scope: !486)
!499 = !DILocation(line: 217, column: 26, scope: !486, atomGroup: 15, atomRank: 1)
!500 = !DILocation(line: 218, column: 26, scope: !486)
!501 = !DILocation(line: 218, column: 26, scope: !486, atomGroup: 16, atomRank: 2)
!502 = !DILocation(line: 218, column: 26, scope: !486, atomGroup: 16, atomRank: 1)
!503 = !DILocation(line: 219, column: 30, scope: !486)
!504 = !DILocation(line: 219, column: 30, scope: !486, atomGroup: 17, atomRank: 2)
!505 = !DILocation(line: 219, column: 30, scope: !486, atomGroup: 17, atomRank: 1)
!506 = !DILocation(line: 220, column: 13, scope: !486)
!507 = !DILocation(line: 223, column: 1, scope: !419, atomGroup: 18, atomRank: 1)
!508 = distinct !DISubprogram(name: "EftKiObj_DrawCb", scope: !139, file: !139, line: 107, type: !387, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !509, keyInstructions: true)
!509 = !{!510}
!510 = !DILocalVariable(name: "task", arg: 1, scope: !508, file: !139, line: 107, type: !389)
!511 = !DILocation(line: 0, scope: !508)
!512 = !DILocation(line: 108, column: 5, scope: !508)
!513 = !DILocation(line: 109, column: 1, scope: !508, atomGroup: 1, atomRank: 1)
!514 = distinct !DISubprogram(name: "EftKiObj_Draw", scope: !139, file: !139, line: 226, type: !387, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !515, keyInstructions: true)
!515 = !{!516, !517, !518, !519, !520, !521, !525, !526}
!516 = !DILocalVariable(name: "task", arg: 1, scope: !514, file: !139, line: 226, type: !389)
!517 = !DILocalVariable(name: "m", scope: !514, file: !139, line: 227, type: !220)
!518 = !DILocalVariable(name: "s", scope: !514, file: !139, line: 228, type: !220)
!519 = !DILocalVariable(name: "pos", scope: !514, file: !139, line: 229, type: !13)
!520 = !DILocalVariable(name: "w", scope: !514, file: !139, line: 230, type: !3)
!521 = !DILocalVariable(name: "__r2l7", scope: !522, file: !139, line: 239, type: !20)
!522 = distinct !DILexicalBlock(scope: !523, file: !139, line: 239, column: 10)
!523 = distinct !DILexicalBlock(scope: !524, file: !139, line: 232, column: 28)
!524 = distinct !DILexicalBlock(scope: !514, file: !139, line: 232, column: 9)
!525 = !DILocalVariable(name: "__r2l8", scope: !522, file: !139, line: 239, type: !285)
!526 = !DILocalVariable(name: "__r2l9", scope: !522, file: !139, line: 239, type: !285)
!527 = distinct !DIAssignID()
!528 = !DILocation(line: 0, scope: !514)
!529 = distinct !DIAssignID()
!530 = distinct !DIAssignID()
!531 = !DILocation(line: 227, column: 5, scope: !514)
!532 = !DILocation(line: 228, column: 5, scope: !514)
!533 = !DILocation(line: 229, column: 5, scope: !514)
!534 = !DILocation(line: 230, column: 42, scope: !514)
!535 = !DILocation(line: 230, column: 42, scope: !514, atomGroup: 1, atomRank: 2)
!536 = !DILocation(line: 232, column: 12, scope: !524)
!537 = !DILocation(line: 232, column: 21, scope: !524, atomGroup: 2, atomRank: 2)
!538 = !DILocation(line: 232, column: 21, scope: !524, atomGroup: 2, atomRank: 1)
!539 = !DILocation(line: 233, column: 9, scope: !523)
!540 = !DILocation(line: 234, column: 9, scope: !523)
!541 = !DILocation(line: 235, column: 24, scope: !523)
!542 = !DILocation(line: 235, column: 24, scope: !523, atomGroup: 3, atomRank: 2)
!543 = !DILocation(line: 235, column: 19, scope: !523, atomGroup: 3, atomRank: 1)
!544 = distinct !DIAssignID()
!545 = !DILocation(line: 236, column: 9, scope: !523)
!546 = !DILocation(line: 236, column: 19, scope: !523, atomGroup: 4, atomRank: 1)
!547 = distinct !DIAssignID()
!548 = !DILocation(line: 237, column: 9, scope: !523)
!549 = !DILocation(line: 237, column: 19, scope: !523, atomGroup: 5, atomRank: 1)
!550 = distinct !DIAssignID()
!551 = !DILocation(line: 238, column: 9, scope: !523)
!552 = !DILocation(line: 239, column: 56, scope: !522)
!553 = !DILocation(line: 239, column: 52, scope: !522)
!554 = !DILocation(line: 239, column: 34, scope: !522, atomGroup: 6, atomRank: 2)
!555 = !DILocation(line: 0, scope: !522)
!556 = !DILocation(line: 239, column: 118, scope: !522)
!557 = !DILocation(line: 240, column: 55, scope: !523)
!558 = !DILocation(line: 240, column: 59, scope: !523)
!559 = !DILocation(line: 240, column: 69, scope: !523)
!560 = !DILocation(line: 240, column: 79, scope: !523)
!561 = !DILocation(line: 240, column: 9, scope: !523)
!562 = !DILocation(line: 241, column: 9, scope: !523)
!563 = !DILocation(line: 242, column: 26, scope: !523)
!564 = !DILocation(line: 242, column: 9, scope: !523)
!565 = !DILocation(line: 243, column: 45, scope: !566)
!566 = distinct !DILexicalBlock(scope: !523, file: !139, line: 243, column: 13)
!567 = !DILocation(line: 243, column: 38, scope: !566)
!568 = !DILocation(line: 243, column: 14, scope: !566)
!569 = !DILocation(line: 243, column: 14, scope: !566, atomGroup: 9, atomRank: 2)
!570 = !DILocation(line: 243, column: 13, scope: !566, atomGroup: 9, atomRank: 1)
!571 = !DILocation(line: 244, column: 13, scope: !572)
!572 = distinct !DILexicalBlock(scope: !566, file: !139, line: 243, column: 56)
!573 = !DILocation(line: 245, column: 9, scope: !572)
!574 = !DILocation(line: 247, column: 1, scope: !514)
!575 = !DILocation(line: 247, column: 1, scope: !514, atomGroup: 10, atomRank: 1)
!576 = distinct !DISubprogram(name: "EftKiObjMgr_Init", scope: !139, file: !139, line: 113, type: !577, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !580, keyInstructions: true)
!577 = !DISubroutineType(types: !578)
!578 = !{null, !389, !579}
!579 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!580 = !{!581, !582, !583, !601, !602, !603, !605, !606, !608}
!581 = !DILocalVariable(name: "task", arg: 1, scope: !576, file: !139, line: 113, type: !389)
!582 = !DILocalVariable(name: "arg", arg: 2, scope: !576, file: !139, line: 113, type: !579)
!583 = !DILocalVariable(name: "mgr", scope: !576, file: !139, line: 114, type: !584)
!584 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !585, size: 32)
!585 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiPropMgr", file: !5, line: 134, baseType: !586)
!586 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiPropMgr", file: !5, line: 132, size: 32, elements: !587)
!587 = !{!588}
!588 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !586, file: !5, line: 133, baseType: !589, size: 32)
!589 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !590, size: 32)
!590 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftKiPropRes", file: !5, line: 130, baseType: !591)
!591 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftKiPropRes", file: !5, line: 124, size: 704, elements: !592)
!592 = !{!593, !594, !598, !599, !600}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !591, file: !5, line: 125, baseType: !134, size: 64)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !591, file: !5, line: 126, baseType: !595, size: 544, offset: 64)
!595 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 544, elements: !596)
!596 = !{!597}
!597 = !DISubrange(count: 68)
!598 = !DIDerivedType(tag: DW_TAG_member, name: "texReady", scope: !591, file: !5, line: 127, baseType: !51, size: 32, offset: 608)
!599 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !591, file: !5, line: 128, baseType: !312, size: 32, offset: 640)
!600 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !591, file: !5, line: 129, baseType: !312, size: 32, offset: 672)
!601 = !DILocalVariable(name: "res", scope: !576, file: !139, line: 115, type: !589)
!602 = !DILocalVariable(name: "list", scope: !576, file: !139, line: 116, type: !95)
!603 = !DILocalVariable(name: "__r2l1", scope: !604, file: !139, line: 119, type: !66)
!604 = distinct !DILexicalBlock(scope: !576, file: !139, line: 119, column: 17)
!605 = !DILocalVariable(name: "__r2l2", scope: !604, file: !139, line: 119, type: !51)
!606 = !DILocalVariable(name: "__r2l3", scope: !607, file: !139, line: 124, type: !579)
!607 = distinct !DILexicalBlock(scope: !576, file: !139, line: 124, column: 6)
!608 = !DILocalVariable(name: "__r2l4", scope: !607, file: !139, line: 124, type: !242)
!609 = !DILocation(line: 0, scope: !576)
!610 = !DILocation(line: 114, column: 47, scope: !576)
!611 = !DILocation(line: 114, column: 47, scope: !576, atomGroup: 1, atomRank: 2)
!612 = !DILocation(line: 118, column: 14, scope: !576, atomGroup: 2, atomRank: 1)
!613 = !DILocation(line: 0, scope: !604)
!614 = !DILocation(line: 119, column: 86, scope: !604, atomGroup: 5, atomRank: 2)
!615 = !DILocation(line: 119, column: 109, scope: !604, atomGroup: 3, atomRank: 2)
!616 = !DILocation(line: 119, column: 16, scope: !576, atomGroup: 3, atomRank: 2)
!617 = !DILocation(line: 119, column: 14, scope: !576, atomGroup: 3, atomRank: 1)
!618 = !DILocation(line: 120, column: 5, scope: !576)
!619 = !DILocation(line: 121, column: 16, scope: !576, atomGroup: 6, atomRank: 2)
!620 = !DILocation(line: 122, column: 43, scope: !576)
!621 = !DILocation(line: 122, column: 17, scope: !576, atomGroup: 7, atomRank: 3)
!622 = !DILocation(line: 122, column: 17, scope: !576, atomGroup: 7, atomRank: 2)
!623 = !DILocation(line: 122, column: 10, scope: !576)
!624 = !DILocation(line: 122, column: 15, scope: !576, atomGroup: 7, atomRank: 1)
!625 = !DILocation(line: 123, column: 18, scope: !576, atomGroup: 8, atomRank: 3)
!626 = !DILocation(line: 123, column: 18, scope: !576, atomGroup: 8, atomRank: 2)
!627 = !DILocation(line: 123, column: 10, scope: !576)
!628 = !DILocation(line: 123, column: 16, scope: !576, atomGroup: 8, atomRank: 1)
!629 = !DILocation(line: 124, column: 57, scope: !607)
!630 = !DILocation(line: 124, column: 52, scope: !607)
!631 = !DILocation(line: 124, column: 30, scope: !607, atomGroup: 9, atomRank: 2)
!632 = !DILocation(line: 0, scope: !607)
!633 = !DILocation(line: 124, column: 95, scope: !607)
!634 = !DILocation(line: 124, column: 117, scope: !607)
!635 = !DILocation(line: 124, column: 101, scope: !607)
!636 = !DILocation(line: 125, column: 12, scope: !576, atomGroup: 11, atomRank: 3)
!637 = !DILocation(line: 126, column: 21, scope: !576)
!638 = !DILocation(line: 126, column: 29, scope: !576)
!639 = !DILocation(line: 126, column: 5, scope: !576)
!640 = !DILocation(line: 127, column: 1, scope: !576, atomGroup: 12, atomRank: 1)
!641 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !139, file: !139, line: 80, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubroutineType(types: !643)
!643 = !{!51}
!644 = !DISubprogram(name: "BtlPool_Alloc", scope: !139, file: !139, line: 81, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubroutineType(types: !646)
!646 = !{!251, !51, !51}
!647 = !DISubprogram(name: "memset", scope: !139, file: !139, line: 33, type: !648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!648 = !DISubroutineType(types: !649)
!649 = !{!251, !251, !51, !110}
!650 = !DISubprogram(name: "BtlScene_GetCharPackEntry", scope: !139, file: !139, line: 84, type: !651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!651 = !DISubroutineType(types: !652)
!652 = !{!579, !51, !51}
!653 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !139, file: !139, line: 83, type: !654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = !DISubroutineType(types: !655)
!655 = !{!579, !579, !51}
!656 = !DISubprogram(name: "EftTexSet_Load4", scope: !139, file: !139, line: 76, type: !657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!657 = !DISubroutineType(types: !658)
!658 = !{null, !251, !579}
!659 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !139, file: !139, line: 87, type: !660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!660 = !DISubroutineType(types: !661)
!661 = !{!251, !389, !51, !51}
!662 = !DISubprogram(name: "EftChar_SetList", scope: !139, file: !139, line: 89, type: !663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!663 = !DISubroutineType(types: !664)
!664 = !{null, !51, !51, !251}
!665 = distinct !DISubprogram(name: "EftKiObjMgr_Term", scope: !139, file: !139, line: 130, type: !387, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !666, keyInstructions: true)
!666 = !{!667, !668, !669, !673}
!667 = !DILocalVariable(name: "task", arg: 1, scope: !665, file: !139, line: 130, type: !389)
!668 = !DILocalVariable(name: "mgr", scope: !665, file: !139, line: 131, type: !584)
!669 = !DILocalVariable(name: "__r2l5", scope: !670, file: !139, line: 134, type: !589)
!670 = distinct !DILexicalBlock(scope: !671, file: !139, line: 134, column: 10)
!671 = distinct !DILexicalBlock(scope: !672, file: !139, line: 133, column: 24)
!672 = distinct !DILexicalBlock(scope: !665, file: !139, line: 133, column: 9)
!673 = !DILocalVariable(name: "__r2l6", scope: !670, file: !139, line: 134, type: !51)
!674 = !DILocation(line: 0, scope: !665)
!675 = !DILocation(line: 131, column: 47, scope: !665)
!676 = !DILocation(line: 131, column: 47, scope: !665, atomGroup: 1, atomRank: 2)
!677 = !DILocation(line: 133, column: 14, scope: !672)
!678 = !DILocation(line: 133, column: 18, scope: !672, atomGroup: 2, atomRank: 2)
!679 = !DILocation(line: 133, column: 18, scope: !672, atomGroup: 2, atomRank: 1)
!680 = !DILocation(line: 0, scope: !670)
!681 = !DILocation(line: 134, column: 67, scope: !670, atomGroup: 4, atomRank: 2)
!682 = !DILocation(line: 134, column: 111, scope: !670)
!683 = !DILocation(line: 134, column: 90, scope: !670)
!684 = !DILocation(line: 135, column: 18, scope: !671, atomGroup: 5, atomRank: 1)
!685 = !DILocation(line: 136, column: 5, scope: !671)
!686 = !DILocation(line: 137, column: 1, scope: !665, atomGroup: 6, atomRank: 1)
!687 = !DISubprogram(name: "BtlPool_Free", scope: !139, file: !139, line: 82, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubroutineType(types: !689)
!689 = !{null, !51, !251}
!690 = distinct !DISubprogram(name: "EftKiObjMgr_Update", scope: !139, file: !139, line: 140, type: !387, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !691, keyInstructions: true)
!691 = !{!692, !693}
!692 = !DILocalVariable(name: "task", arg: 1, scope: !690, file: !139, line: 140, type: !389)
!693 = !DILocalVariable(name: "mgr", scope: !690, file: !139, line: 141, type: !584)
!694 = !DILocation(line: 0, scope: !690)
!695 = !DILocation(line: 141, column: 47, scope: !690)
!696 = !DILocation(line: 141, column: 47, scope: !690, atomGroup: 1, atomRank: 2)
!697 = !DILocation(line: 143, column: 10, scope: !690)
!698 = !DILocation(line: 143, column: 15, scope: !690)
!699 = !DILocation(line: 143, column: 24, scope: !690, atomGroup: 2, atomRank: 1)
!700 = !DILocation(line: 144, column: 1, scope: !690, atomGroup: 3, atomRank: 1)
!701 = distinct !DISubprogram(name: "EftKiObj_Create", scope: !139, file: !139, line: 147, type: !702, scopeLine: 147, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !704, keyInstructions: true)
!702 = !DISubroutineType(types: !703)
!703 = !{null, !9}
!704 = !{!705, !706}
!705 = !DILocalVariable(name: "arg", arg: 1, scope: !701, file: !139, line: 147, type: !9)
!706 = !DILocalVariable(name: "list", scope: !701, file: !139, line: 148, type: !95)
!707 = !DILocation(line: 0, scope: !701)
!708 = !DILocation(line: 148, column: 54, scope: !701)
!709 = !DILocation(line: 148, column: 50, scope: !701)
!710 = !DILocation(line: 148, column: 34, scope: !701, atomGroup: 1, atomRank: 3)
!711 = !DILocation(line: 148, column: 34, scope: !701, atomGroup: 1, atomRank: 2)
!712 = !DILocation(line: 150, column: 14, scope: !713, atomGroup: 2, atomRank: 2)
!713 = distinct !DILexicalBlock(scope: !701, file: !139, line: 150, column: 9)
!714 = !DILocation(line: 150, column: 14, scope: !713, atomGroup: 2, atomRank: 1)
!715 = !DILocation(line: 151, column: 9, scope: !716)
!716 = distinct !DILexicalBlock(scope: !713, file: !139, line: 150, column: 20)
!717 = !DILocation(line: 152, column: 5, scope: !716)
!718 = !DILocation(line: 153, column: 1, scope: !701, atomGroup: 3, atomRank: 1)
!719 = !DISubprogram(name: "EftChar_GetList", scope: !139, file: !139, line: 90, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !139, file: !139, line: 88, type: !721, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!721 = !DISubroutineType(types: !722)
!722 = !{!251, !251, !251, !251}
!723 = distinct !DISubprogram(name: "EftKiObj_SetBlock", scope: !139, file: !139, line: 156, type: !724, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !727, keyInstructions: true)
!724 = !DISubroutineType(types: !725)
!725 = !{null, !389, !726}
!726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!727 = !{!728, !729}
!728 = !DILocalVariable(name: "task", arg: 1, scope: !723, file: !139, line: 156, type: !389)
!729 = !DILocalVariable(name: "src", arg: 2, scope: !723, file: !139, line: 156, type: !726)
!730 = !DILocation(line: 0, scope: !723)
!731 = !DILocation(line: 157, column: 14, scope: !732, atomGroup: 1, atomRank: 2)
!732 = distinct !DILexicalBlock(scope: !723, file: !139, line: 157, column: 9)
!733 = !DILocation(line: 157, column: 19, scope: !732, atomGroup: 1, atomRank: 1)
!734 = !DILocation(line: 157, column: 30, scope: !732)
!735 = !DILocation(line: 157, column: 36, scope: !732)
!736 = !DILocation(line: 157, column: 36, scope: !732, atomGroup: 2, atomRank: 2)
!737 = !DILocation(line: 157, column: 41, scope: !732, atomGroup: 2, atomRank: 1)
!738 = !DILocation(line: 157, column: 50, scope: !732)
!739 = !DILocation(line: 157, column: 44, scope: !732)
!740 = !DILocation(line: 157, column: 57, scope: !732, atomGroup: 3, atomRank: 2)
!741 = !DILocation(line: 157, column: 41, scope: !732, atomGroup: 3, atomRank: 1)
!742 = !DILocation(line: 158, column: 45, scope: !743)
!743 = distinct !DILexicalBlock(scope: !732, file: !139, line: 157, column: 77)
!744 = !DILocation(line: 158, column: 52, scope: !743)
!745 = !DILocation(line: 158, column: 60, scope: !743, atomGroup: 4, atomRank: 1)
!746 = !DILocation(line: 159, column: 5, scope: !743)
!747 = !DILocation(line: 160, column: 1, scope: !723, atomGroup: 5, atomRank: 1)
!748 = distinct !DISubprogram(name: "EftKiObj_Step", scope: !139, file: !139, line: 163, type: !749, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !751, keyInstructions: true)
!749 = !DISubroutineType(types: !750)
!750 = !{!51, !389}
!751 = !{!752, !753, !754}
!752 = !DILocalVariable(name: "task", arg: 1, scope: !748, file: !139, line: 163, type: !389)
!753 = !DILocalVariable(name: "w", scope: !748, file: !139, line: 164, type: !3)
!754 = !DILocalVariable(name: "period", scope: !748, file: !139, line: 165, type: !51)
!755 = !DILocation(line: 0, scope: !748)
!756 = !DILocation(line: 164, column: 42, scope: !748)
!757 = !DILocation(line: 164, column: 42, scope: !748, atomGroup: 1, atomRank: 2)
!758 = !DILocation(line: 167, column: 8, scope: !748)
!759 = !DILocation(line: 167, column: 13, scope: !748)
!760 = !DILocation(line: 167, column: 13, scope: !748, atomGroup: 2, atomRank: 2)
!761 = !DILocation(line: 167, column: 13, scope: !748, atomGroup: 2, atomRank: 1)
!762 = !DILocation(line: 168, column: 12, scope: !763)
!763 = distinct !DILexicalBlock(scope: !748, file: !139, line: 168, column: 9)
!764 = !DILocation(line: 168, column: 21, scope: !763, atomGroup: 3, atomRank: 2)
!765 = !DILocation(line: 168, column: 21, scope: !763, atomGroup: 3, atomRank: 1)
!766 = !DILocation(line: 169, column: 18, scope: !767, atomGroup: 4, atomRank: 2)
!767 = distinct !DILexicalBlock(scope: !763, file: !139, line: 168, column: 28)
!768 = !DILocation(line: 169, column: 18, scope: !767, atomGroup: 4, atomRank: 1)
!769 = !DILocation(line: 170, column: 5, scope: !767)
!770 = !DILocation(line: 171, column: 14, scope: !771)
!771 = distinct !DILexicalBlock(scope: !748, file: !139, line: 171, column: 9)
!772 = !DILocation(line: 171, column: 20, scope: !771)
!773 = !DILocation(line: 171, column: 20, scope: !771, atomGroup: 5, atomRank: 2)
!774 = !DILocation(line: 171, column: 9, scope: !771, atomGroup: 5, atomRank: 1)
!775 = !DILocation(line: 172, column: 22, scope: !776)
!776 = distinct !DILexicalBlock(scope: !777, file: !139, line: 172, column: 13)
!777 = distinct !DILexicalBlock(scope: !771, file: !139, line: 171, column: 29)
!778 = !DILocation(line: 172, column: 22, scope: !776, atomGroup: 6, atomRank: 2)
!779 = !DILocation(line: 172, column: 22, scope: !776, atomGroup: 6, atomRank: 1)
!780 = !DILocation(line: 173, column: 53, scope: !781)
!781 = distinct !DILexicalBlock(scope: !776, file: !139, line: 172, column: 29)
!782 = !DILocation(line: 173, column: 23, scope: !781)
!783 = !DILocation(line: 173, column: 94, scope: !781)
!784 = !DILocation(line: 173, column: 64, scope: !781)
!785 = !DILocation(line: 173, column: 13, scope: !781)
!786 = !DILocation(line: 175, column: 18, scope: !777)
!787 = !DILocation(line: 174, column: 9, scope: !781)
!788 = !DILocation(line: 175, column: 18, scope: !777, atomGroup: 7, atomRank: 2)
!789 = !DILocation(line: 175, column: 18, scope: !777, atomGroup: 7, atomRank: 1)
!790 = !DILocation(line: 176, column: 48, scope: !777)
!791 = !DILocation(line: 176, column: 18, scope: !777)
!792 = !DILocation(line: 176, column: 122, scope: !777)
!793 = !DILocation(line: 176, column: 92, scope: !777)
!794 = !DILocation(line: 176, column: 9, scope: !777)
!795 = !DILocation(line: 177, column: 24, scope: !777)
!796 = !DILocation(line: 177, column: 16, scope: !777)
!797 = !DILocation(line: 177, column: 18, scope: !777)
!798 = !DILocation(line: 177, column: 18, scope: !777, atomGroup: 8, atomRank: 2)
!799 = !DILocation(line: 177, column: 18, scope: !777, atomGroup: 8, atomRank: 1)
!800 = !DILocation(line: 180, column: 42, scope: !748)
!801 = !DILocation(line: 178, column: 5, scope: !777)
!802 = !DILocation(line: 180, column: 39, scope: !748)
!803 = !DILocation(line: 180, column: 58, scope: !748)
!804 = !DILocation(line: 180, column: 50, scope: !748)
!805 = !DILocation(line: 180, column: 48, scope: !748)
!806 = !DILocation(line: 180, column: 67, scope: !748)
!807 = !DILocation(line: 180, column: 33, scope: !748)
!808 = !DILocation(line: 180, column: 77, scope: !748)
!809 = !DILocation(line: 180, column: 93, scope: !748)
!810 = !DILocation(line: 180, column: 15, scope: !748, atomGroup: 10, atomRank: 2)
!811 = !DILocation(line: 180, column: 8, scope: !748)
!812 = !DILocation(line: 180, column: 13, scope: !748, atomGroup: 10, atomRank: 1)
!813 = !DILocation(line: 181, column: 12, scope: !814)
!814 = distinct !DILexicalBlock(scope: !748, file: !139, line: 181, column: 9)
!815 = !DILocation(line: 181, column: 22, scope: !814, atomGroup: 11, atomRank: 2)
!816 = !DILocation(line: 181, column: 22, scope: !814, atomGroup: 11, atomRank: 1)
!817 = !DILocation(line: 182, column: 18, scope: !818)
!818 = distinct !DILexicalBlock(scope: !814, file: !139, line: 181, column: 28)
!819 = !DILocation(line: 182, column: 18, scope: !818, atomGroup: 12, atomRank: 2)
!820 = !DILocation(line: 182, column: 18, scope: !818, atomGroup: 12, atomRank: 1)
!821 = !DILocation(line: 183, column: 5, scope: !818)
!822 = !DILocation(line: 184, column: 5, scope: !748)
!823 = !DILocation(line: 185, column: 5, scope: !748, atomGroup: 14, atomRank: 1)
!824 = !DISubprogram(name: "Vec4_Copy", scope: !139, file: !139, line: 39, type: !825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!825 = !DISubroutineType(types: !826)
!826 = !{null, !284, !284}
!827 = !DISubprogram(name: "Vec3_Add", scope: !139, file: !139, line: 42, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!828 = !DISubroutineType(types: !829)
!829 = !{null, !284, !284, !284}
!830 = !DISubprogram(name: "EftMath_WrapAngle", scope: !139, file: !139, line: 37, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{!20, !20}
!833 = distinct !DISubprogram(name: "EftKiObj_StepFrags", scope: !139, file: !139, line: 273, type: !387, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !834, keyInstructions: true)
!834 = !{!835, !836, !837, !839}
!835 = !DILocalVariable(name: "task", arg: 1, scope: !833, file: !139, line: 273, type: !389)
!836 = !DILocalVariable(name: "w", scope: !833, file: !139, line: 274, type: !3)
!837 = !DILocalVariable(name: "f", scope: !833, file: !139, line: 275, type: !838)
!838 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!839 = !DILocalVariable(name: "i", scope: !833, file: !139, line: 276, type: !51)
!840 = !DILocation(line: 0, scope: !833)
!841 = !DILocation(line: 274, column: 42, scope: !833)
!842 = !DILocation(line: 274, column: 42, scope: !833, atomGroup: 1, atomRank: 2)
!843 = !DILocation(line: 278, column: 12, scope: !844)
!844 = distinct !DILexicalBlock(scope: !833, file: !139, line: 278, column: 9)
!845 = !DILocation(line: 278, column: 18, scope: !844)
!846 = !DILocation(line: 278, column: 18, scope: !844, atomGroup: 2, atomRank: 2)
!847 = !DILocation(line: 278, column: 18, scope: !844, atomGroup: 2, atomRank: 1)
!848 = !DILocation(line: 280, column: 12, scope: !849)
!849 = distinct !DILexicalBlock(scope: !844, file: !139, line: 278, column: 27)
!850 = !DILocation(line: 280, column: 21, scope: !849)
!851 = !DILocation(line: 280, column: 21, scope: !849, atomGroup: 4, atomRank: 2)
!852 = !DILocation(line: 280, column: 21, scope: !849, atomGroup: 4, atomRank: 1)
!853 = !DILocation(line: 281, column: 26, scope: !854, atomGroup: 5, atomRank: 2)
!854 = distinct !DILexicalBlock(scope: !849, file: !139, line: 281, column: 13)
!855 = !DILocation(line: 281, column: 26, scope: !854, atomGroup: 5, atomRank: 1)
!856 = !DILocation(line: 282, column: 26, scope: !857, atomGroup: 6, atomRank: 1)
!857 = distinct !DILexicalBlock(scope: !854, file: !139, line: 281, column: 32)
!858 = !DILocation(line: 283, column: 22, scope: !857, atomGroup: 7, atomRank: 2)
!859 = !DILocation(line: 283, column: 22, scope: !857, atomGroup: 7, atomRank: 1)
!860 = !DILocation(line: 284, column: 9, scope: !857)
!861 = !DILocation(line: 279, column: 16, scope: !849)
!862 = !DILocation(line: 286, column: 26, scope: !863)
!863 = distinct !DILexicalBlock(scope: !864, file: !139, line: 285, column: 37)
!864 = distinct !DILexicalBlock(scope: !865, file: !139, line: 285, column: 13)
!865 = distinct !DILexicalBlock(scope: !854, file: !139, line: 284, column: 16)
!866 = !DILocation(line: 286, column: 130, scope: !863)
!867 = !DILocation(line: 286, column: 100, scope: !863)
!868 = !DILocation(line: 286, column: 17, scope: !863)
!869 = !DILocation(line: 287, column: 32, scope: !863)
!870 = !DILocation(line: 287, column: 24, scope: !863)
!871 = !DILocation(line: 287, column: 26, scope: !863)
!872 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 11, atomRank: 2)
!873 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 11, atomRank: 1)
!874 = !DILocation(line: 288, column: 18, scope: !863, atomGroup: 12, atomRank: 2)
!875 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 120, atomRank: 2)
!876 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 120, atomRank: 1)
!877 = !DILocation(line: 288, column: 18, scope: !863, atomGroup: 121, atomRank: 2)
!878 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 125, atomRank: 2)
!879 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 125, atomRank: 1)
!880 = !DILocation(line: 288, column: 18, scope: !863, atomGroup: 126, atomRank: 2)
!881 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 130, atomRank: 2)
!882 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 130, atomRank: 1)
!883 = !DILocation(line: 288, column: 18, scope: !863, atomGroup: 131, atomRank: 2)
!884 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 135, atomRank: 2)
!885 = !DILocation(line: 287, column: 26, scope: !863, atomGroup: 135, atomRank: 1)
!886 = !DILocation(line: 292, column: 1, scope: !833, atomGroup: 15, atomRank: 1)
!887 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !139, file: !139, line: 86, type: !888, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!888 = !DISubroutineType(types: !889)
!889 = !{!51, !51, !51}
!890 = !DISubprogram(name: "EftObj_SetVisible", scope: !139, file: !139, line: 79, type: !891, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!891 = !DISubroutineType(types: !892)
!892 = !{null, !51, !51}
!893 = !DISubprogram(name: "Vec3_Copy", scope: !139, file: !139, line: 40, type: !825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!894 = distinct !DISubprogram(name: "EftKiObj_Break", scope: !139, file: !139, line: 251, type: !895, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !898, keyInstructions: true)
!895 = !DISubroutineType(types: !896)
!896 = !{null, !389, !897}
!897 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!898 = !{!899, !900, !901, !902, !903}
!899 = !DILocalVariable(name: "task", arg: 1, scope: !894, file: !139, line: 251, type: !389)
!900 = !DILocalVariable(name: "pos", arg: 2, scope: !894, file: !139, line: 251, type: !897)
!901 = !DILocalVariable(name: "w", scope: !894, file: !139, line: 252, type: !3)
!902 = !DILocalVariable(name: "f", scope: !894, file: !139, line: 253, type: !838)
!903 = !DILocalVariable(name: "i", scope: !894, file: !139, line: 254, type: !51)
!904 = !DILocation(line: 0, scope: !894)
!905 = !DILocation(line: 252, column: 42, scope: !894)
!906 = !DILocation(line: 252, column: 42, scope: !894, atomGroup: 1, atomRank: 2)
!907 = !DILocation(line: 256, column: 12, scope: !894)
!908 = !DILocation(line: 257, column: 5, scope: !894, atomGroup: 115, atomRank: 1)
!909 = !DILocation(line: 258, column: 19, scope: !910)
!910 = distinct !DILexicalBlock(scope: !911, file: !139, line: 257, column: 29)
!911 = distinct !DILexicalBlock(scope: !894, file: !139, line: 257, column: 5)
!912 = !DILocation(line: 258, column: 9, scope: !910)
!913 = !DILocation(line: 259, column: 26, scope: !910)
!914 = !DILocation(line: 259, column: 21, scope: !910)
!915 = !DILocation(line: 259, column: 38, scope: !910)
!916 = !DILocation(line: 259, column: 53, scope: !910)
!917 = !DILocation(line: 259, column: 69, scope: !910, atomGroup: 6, atomRank: 2)
!918 = !DILocation(line: 259, column: 12, scope: !910)
!919 = !DILocation(line: 259, column: 18, scope: !910, atomGroup: 6, atomRank: 1)
!920 = !DILocation(line: 260, column: 27, scope: !910)
!921 = !DILocation(line: 260, column: 22, scope: !910)
!922 = !DILocation(line: 260, column: 20, scope: !910, atomGroup: 7, atomRank: 2)
!923 = !DILocation(line: 260, column: 16, scope: !910)
!924 = !DILocation(line: 260, column: 18, scope: !910, atomGroup: 7, atomRank: 1)
!925 = !DILocation(line: 261, column: 26, scope: !910)
!926 = !DILocation(line: 261, column: 21, scope: !910)
!927 = !DILocation(line: 261, column: 38, scope: !910)
!928 = !DILocation(line: 261, column: 53, scope: !910)
!929 = !DILocation(line: 261, column: 69, scope: !910, atomGroup: 8, atomRank: 2)
!930 = !DILocation(line: 261, column: 16, scope: !910)
!931 = !DILocation(line: 261, column: 18, scope: !910, atomGroup: 8, atomRank: 1)
!932 = !DILocation(line: 262, column: 16, scope: !910)
!933 = !DILocation(line: 262, column: 18, scope: !910, atomGroup: 9, atomRank: 1)
!934 = !DILocation(line: 263, column: 24, scope: !910)
!935 = !DILocation(line: 263, column: 9, scope: !910)
!936 = !DILocation(line: 264, column: 9, scope: !910)
!937 = !DILocation(line: 265, column: 18, scope: !910)
!938 = !DILocation(line: 265, column: 18, scope: !910, atomGroup: 10, atomRank: 2)
!939 = !DILocation(line: 265, column: 18, scope: !910, atomGroup: 10, atomRank: 1)
!940 = !DILocation(line: 266, column: 26, scope: !910)
!941 = !DILocation(line: 266, column: 21, scope: !910)
!942 = !DILocation(line: 266, column: 38, scope: !910)
!943 = !DILocation(line: 266, column: 53, scope: !910)
!944 = !DILocation(line: 266, column: 69, scope: !910, atomGroup: 11, atomRank: 2)
!945 = !DILocation(line: 266, column: 18, scope: !910, atomGroup: 11, atomRank: 1)
!946 = !DILocation(line: 267, column: 10, scope: !910, atomGroup: 12, atomRank: 2)
!947 = !DILocation(line: 257, column: 25, scope: !911, atomGroup: 13, atomRank: 2)
!948 = !DILocation(line: 257, column: 19, scope: !911, atomGroup: 4, atomRank: 1)
!949 = !DILocation(line: 257, column: 5, scope: !894, atomGroup: 5, atomRank: 1)
!950 = distinct !{!950, !951, !952}
!951 = !DILocation(line: 257, column: 5, scope: !894)
!952 = !DILocation(line: 268, column: 5, scope: !894)
!953 = !DILocation(line: 269, column: 8, scope: !894)
!954 = !DILocation(line: 269, column: 14, scope: !894)
!955 = !DILocation(line: 269, column: 14, scope: !894, atomGroup: 15, atomRank: 2)
!956 = !DILocation(line: 269, column: 14, scope: !894, atomGroup: 15, atomRank: 1)
!957 = !DILocation(line: 270, column: 1, scope: !894, atomGroup: 16, atomRank: 1)
!958 = !DISubprogram(name: "EftKiObj_Turn", scope: !139, file: !139, line: 91, type: !959, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!959 = !DISubroutineType(types: !960)
!960 = !{null, !389, !961}
!961 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!962 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !139, file: !139, line: 54, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = !DISubroutineType(types: !964)
!964 = !{null, !285}
!965 = !DISubprogram(name: "Mtx_Mul", scope: !139, file: !139, line: 57, type: !966, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!966 = !DISubroutineType(types: !967)
!967 = !{null, !285, !285, !285}
!968 = !DISubprogram(name: "Mtx_RotateX", scope: !139, file: !139, line: 59, type: !969, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!969 = !DISubroutineType(types: !970)
!970 = !{null, !285, !285, !20}
!971 = !DISubprogram(name: "Vec4_Set", scope: !139, file: !139, line: 38, type: !972, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!972 = !DISubroutineType(types: !973)
!973 = !{null, !284, !20, !20, !20, !20}
!974 = !DISubprogram(name: "Mtx_SetTrans", scope: !139, file: !139, line: 56, type: !975, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!975 = !DISubroutineType(types: !976)
!976 = !{null, !285, !284}
!977 = !DISubprogram(name: "EftObj_SetMtx", scope: !139, file: !139, line: 78, type: !978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!978 = !DISubroutineType(types: !979)
!979 = !{null, !51, !285}
!980 = distinct !DISubprogram(name: "EftKiObj_DrawFrags", scope: !139, file: !139, line: 295, type: !387, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !981, keyInstructions: true)
!981 = !{!982, !983, !984, !985}
!982 = !DILocalVariable(name: "task", arg: 1, scope: !980, file: !139, line: 295, type: !389)
!983 = !DILocalVariable(name: "w", scope: !980, file: !139, line: 296, type: !3)
!984 = !DILocalVariable(name: "f", scope: !980, file: !139, line: 297, type: !838)
!985 = !DILocalVariable(name: "i", scope: !980, file: !139, line: 298, type: !51)
!986 = !DILocation(line: 0, scope: !980)
!987 = !DILocation(line: 296, column: 42, scope: !980)
!988 = !DILocation(line: 296, column: 42, scope: !980, atomGroup: 1, atomRank: 2)
!989 = !DILocation(line: 301, column: 12, scope: !990)
!990 = distinct !DILexicalBlock(scope: !980, file: !139, line: 301, column: 9)
!991 = !DILocation(line: 301, column: 18, scope: !990)
!992 = !DILocation(line: 301, column: 18, scope: !990, atomGroup: 3, atomRank: 2)
!993 = !DILocation(line: 301, column: 18, scope: !990, atomGroup: 3, atomRank: 1)
!994 = !DILocation(line: 300, column: 12, scope: !980)
!995 = !DILocation(line: 302, column: 9, scope: !996, atomGroup: 117, atomRank: 1)
!996 = distinct !DILexicalBlock(scope: !990, file: !139, line: 301, column: 27)
!997 = !DILocation(line: 303, column: 59, scope: !998)
!998 = distinct !DILexicalBlock(scope: !999, file: !139, line: 302, column: 38)
!999 = distinct !DILexicalBlock(scope: !996, file: !139, line: 302, column: 9)
!1000 = !DILocation(line: 303, column: 69, scope: !998)
!1001 = !DILocation(line: 303, column: 79, scope: !998)
!1002 = !DILocation(line: 303, column: 131, scope: !998)
!1003 = !DILocation(line: 303, column: 167, scope: !998)
!1004 = !DILocation(line: 303, column: 173, scope: !998)
!1005 = !DILocation(line: 303, column: 189, scope: !998)
!1006 = !DILocation(line: 303, column: 214, scope: !998)
!1007 = !DILocation(line: 303, column: 205, scope: !998)
!1008 = !DILocation(line: 303, column: 158, scope: !998)
!1009 = !DILocation(line: 303, column: 227, scope: !998)
!1010 = !DILocation(line: 303, column: 224, scope: !998)
!1011 = !DILocation(line: 303, column: 13, scope: !998)
!1012 = !DILocation(line: 302, column: 29, scope: !999, atomGroup: 7, atomRank: 2)
!1013 = !DILocation(line: 302, column: 34, scope: !999, atomGroup: 8, atomRank: 2)
!1014 = !DILocation(line: 302, column: 23, scope: !999, atomGroup: 5, atomRank: 1)
!1015 = !DILocation(line: 302, column: 9, scope: !996, atomGroup: 6, atomRank: 1)
!1016 = distinct !{!1016, !1017, !1018}
!1017 = !DILocation(line: 302, column: 9, scope: !996)
!1018 = !DILocation(line: 305, column: 9, scope: !996)
!1019 = !DILocation(line: 307, column: 1, scope: !980, atomGroup: 10, atomRank: 1)
!1020 = !DISubprogram(name: "Port_Rand", scope: !139, file: !139, line: 32, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1021 = !DISubprogram(name: "Vec3_Normalize", scope: !139, file: !139, line: 49, type: !825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DISubprogram(name: "Vec3_Scale", scope: !139, file: !139, line: 46, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1023 = !DISubroutineType(types: !1024)
!1024 = !{null, !284, !284, !20}
!1025 = !DISubprogram(name: "EftSpr_DrawRot", scope: !139, file: !139, line: 68, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{null, !40, !40, !40, !40, !20, !20, !20, !20, !20, !20, !20, !20, !51, !51, !51, !51, !51, !110, !51, !51, !251}
!1028 = distinct !DISubprogram(name: "EftChain_SetTex", scope: !139, file: !139, line: 312, type: !1029, scopeLine: 312, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1240, keyInstructions: true)
!1029 = !DISubroutineType(types: !1030)
!1030 = !{null, !1031, !1239, !51, !51}
!1031 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1032, size: 64)
!1032 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArc", file: !5, line: 388, baseType: !1033)
!1033 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArc", file: !5, line: 360, size: 30848, elements: !1034)
!1034 = !{!1035, !1127, !1177, !1215, !1216, !1217, !1218, !1219, !1220, !1221, !1222, !1223, !1224, !1225, !1226, !1227, !1228, !1229, !1230, !1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238}
!1035 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !1033, file: !5, line: 361, baseType: !1036, size: 512)
!1036 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcArg", file: !5, line: 275, baseType: !1037)
!1037 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcArg", file: !5, line: 264, size: 512, elements: !1038)
!1038 = !{!1039, !1040, !1041, !1042, !1043, !1044, !1045, !1054, !1110, !1126}
!1039 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1037, file: !5, line: 265, baseType: !13, size: 128, align: 128)
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1037, file: !5, line: 266, baseType: !13, size: 128, align: 128, offset: 128)
!1041 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1037, file: !5, line: 267, baseType: !51, size: 32, offset: 256)
!1042 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !1037, file: !5, line: 268, baseType: !51, size: 32, offset: 288)
!1043 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1037, file: !5, line: 269, baseType: !20, size: 32, offset: 320)
!1044 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1037, file: !5, line: 270, baseType: !20, size: 32, offset: 352)
!1045 = !DIDerivedType(tag: DW_TAG_member, name: "texSet", scope: !1037, file: !5, line: 271, baseType: !1046, size: 32, offset: 384)
!1046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1047, size: 32)
!1047 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcTexSet", file: !5, line: 143, baseType: !1048)
!1048 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcTexSet", file: !5, line: 139, size: 2176, elements: !1049)
!1049 = !{!1050, !1052, !1053}
!1050 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !1048, file: !5, line: 140, baseType: !1051, size: 2048, align: 128)
!1051 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 2048, align: 128, elements: !194)
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !1048, file: !5, line: 141, baseType: !51, size: 32, offset: 2048)
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "built", scope: !1048, file: !5, line: 142, baseType: !51, size: 32, offset: 2080)
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !1037, file: !5, line: 272, baseType: !1055, size: 32, offset: 416)
!1055 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1056, size: 32)
!1056 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcParam", file: !5, line: 199, baseType: !1057)
!1057 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcParam", file: !5, line: 148, size: 3968, align: 128, elements: !1058)
!1058 = !{!1059, !1060, !1061, !1062, !1063, !1064, !1065, !1066, !1068, !1069, !1070, !1072, !1073, !1074, !1075, !1076, !1077, !1078, !1079, !1080, !1081, !1082, !1083, !1084, !1085, !1086, !1087, !1088, !1089, !1090, !1091, !1092, !1093, !1094, !1095, !1096, !1097, !1098, !1099, !1100, !1101, !1102, !1103, !1104, !1105, !1106, !1107, !1108, !1109}
!1059 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1057, file: !5, line: 149, baseType: !110, size: 32)
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1057, file: !5, line: 151, baseType: !40, size: 8, offset: 32)
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "offsetMode", scope: !1057, file: !5, line: 152, baseType: !40, size: 8, offset: 40)
!1062 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !1057, file: !5, line: 153, baseType: !40, size: 8, offset: 48)
!1063 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !1057, file: !5, line: 154, baseType: !40, size: 8, offset: 56)
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "countBase", scope: !1057, file: !5, line: 155, baseType: !40, size: 8, offset: 64)
!1065 = !DIDerivedType(tag: DW_TAG_member, name: "countRange", scope: !1057, file: !5, line: 156, baseType: !40, size: 8, offset: 72)
!1066 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !1057, file: !5, line: 157, baseType: !1067, size: 16, offset: 80)
!1067 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 16, elements: !135)
!1068 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !1057, file: !5, line: 158, baseType: !20, size: 32, offset: 96)
!1069 = !DIDerivedType(tag: DW_TAG_member, name: "keyMid", scope: !1057, file: !5, line: 159, baseType: !20, size: 32, offset: 128)
!1070 = !DIDerivedType(tag: DW_TAG_member, name: "r0", scope: !1057, file: !5, line: 160, baseType: !1071, size: 96, offset: 160)
!1071 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 96, elements: !396)
!1072 = !DIDerivedType(tag: DW_TAG_member, name: "r1", scope: !1057, file: !5, line: 161, baseType: !1071, size: 96, offset: 256)
!1073 = !DIDerivedType(tag: DW_TAG_member, name: "r2", scope: !1057, file: !5, line: 162, baseType: !1071, size: 96, offset: 352)
!1074 = !DIDerivedType(tag: DW_TAG_member, name: "r3", scope: !1057, file: !5, line: 163, baseType: !1071, size: 96, offset: 448)
!1075 = !DIDerivedType(tag: DW_TAG_member, name: "r4", scope: !1057, file: !5, line: 164, baseType: !1071, size: 96, offset: 544)
!1076 = !DIDerivedType(tag: DW_TAG_member, name: "r5", scope: !1057, file: !5, line: 165, baseType: !1071, size: 96, offset: 640)
!1077 = !DIDerivedType(tag: DW_TAG_member, name: "r6", scope: !1057, file: !5, line: 166, baseType: !1071, size: 96, offset: 736)
!1078 = !DIDerivedType(tag: DW_TAG_member, name: "r7", scope: !1057, file: !5, line: 167, baseType: !1071, size: 96, offset: 832)
!1079 = !DIDerivedType(tag: DW_TAG_member, name: "r8", scope: !1057, file: !5, line: 168, baseType: !1071, size: 96, offset: 928)
!1080 = !DIDerivedType(tag: DW_TAG_member, name: "r9", scope: !1057, file: !5, line: 169, baseType: !1071, size: 96, offset: 1024)
!1081 = !DIDerivedType(tag: DW_TAG_member, name: "r10", scope: !1057, file: !5, line: 170, baseType: !1071, size: 96, offset: 1120)
!1082 = !DIDerivedType(tag: DW_TAG_member, name: "r11", scope: !1057, file: !5, line: 171, baseType: !1071, size: 96, offset: 1216)
!1083 = !DIDerivedType(tag: DW_TAG_member, name: "r12", scope: !1057, file: !5, line: 172, baseType: !1071, size: 96, offset: 1312)
!1084 = !DIDerivedType(tag: DW_TAG_member, name: "r13", scope: !1057, file: !5, line: 173, baseType: !1071, size: 96, offset: 1408)
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "r14", scope: !1057, file: !5, line: 174, baseType: !1071, size: 96, offset: 1504)
!1086 = !DIDerivedType(tag: DW_TAG_member, name: "r15", scope: !1057, file: !5, line: 175, baseType: !1071, size: 96, offset: 1600)
!1087 = !DIDerivedType(tag: DW_TAG_member, name: "r16", scope: !1057, file: !5, line: 176, baseType: !1071, size: 96, offset: 1696)
!1088 = !DIDerivedType(tag: DW_TAG_member, name: "r17", scope: !1057, file: !5, line: 177, baseType: !1071, size: 96, offset: 1792)
!1089 = !DIDerivedType(tag: DW_TAG_member, name: "r18", scope: !1057, file: !5, line: 178, baseType: !1071, size: 96, offset: 1888)
!1090 = !DIDerivedType(tag: DW_TAG_member, name: "r19", scope: !1057, file: !5, line: 179, baseType: !1071, size: 96, offset: 1984)
!1091 = !DIDerivedType(tag: DW_TAG_member, name: "r20", scope: !1057, file: !5, line: 180, baseType: !1071, size: 96, offset: 2080)
!1092 = !DIDerivedType(tag: DW_TAG_member, name: "r21", scope: !1057, file: !5, line: 181, baseType: !1071, size: 96, offset: 2176)
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "r22", scope: !1057, file: !5, line: 182, baseType: !1071, size: 96, offset: 2272)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "r23", scope: !1057, file: !5, line: 183, baseType: !1071, size: 96, offset: 2368)
!1095 = !DIDerivedType(tag: DW_TAG_member, name: "r24", scope: !1057, file: !5, line: 184, baseType: !1071, size: 96, offset: 2464)
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "r25", scope: !1057, file: !5, line: 185, baseType: !1071, size: 96, offset: 2560)
!1097 = !DIDerivedType(tag: DW_TAG_member, name: "r26", scope: !1057, file: !5, line: 186, baseType: !1071, size: 96, offset: 2656)
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "r27", scope: !1057, file: !5, line: 187, baseType: !1071, size: 96, offset: 2752)
!1099 = !DIDerivedType(tag: DW_TAG_member, name: "r28", scope: !1057, file: !5, line: 188, baseType: !1071, size: 96, offset: 2848)
!1100 = !DIDerivedType(tag: DW_TAG_member, name: "r29", scope: !1057, file: !5, line: 189, baseType: !1071, size: 96, offset: 2944)
!1101 = !DIDerivedType(tag: DW_TAG_member, name: "r30", scope: !1057, file: !5, line: 190, baseType: !1071, size: 96, offset: 3040)
!1102 = !DIDerivedType(tag: DW_TAG_member, name: "r31", scope: !1057, file: !5, line: 191, baseType: !1071, size: 96, offset: 3136)
!1103 = !DIDerivedType(tag: DW_TAG_member, name: "r32", scope: !1057, file: !5, line: 192, baseType: !1071, size: 96, offset: 3232)
!1104 = !DIDerivedType(tag: DW_TAG_member, name: "r33", scope: !1057, file: !5, line: 193, baseType: !1071, size: 96, offset: 3328)
!1105 = !DIDerivedType(tag: DW_TAG_member, name: "r34", scope: !1057, file: !5, line: 194, baseType: !1071, size: 96, offset: 3424)
!1106 = !DIDerivedType(tag: DW_TAG_member, name: "r35", scope: !1057, file: !5, line: 195, baseType: !1071, size: 96, offset: 3520)
!1107 = !DIDerivedType(tag: DW_TAG_member, name: "r36", scope: !1057, file: !5, line: 196, baseType: !1071, size: 96, offset: 3616)
!1108 = !DIDerivedType(tag: DW_TAG_member, name: "r37", scope: !1057, file: !5, line: 197, baseType: !1071, size: 96, offset: 3712)
!1109 = !DIDerivedType(tag: DW_TAG_member, name: "r38", scope: !1057, file: !5, line: 198, baseType: !1071, size: 96, offset: 3808)
!1110 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !1037, file: !5, line: 273, baseType: !1111, size: 32, offset: 448)
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1112, size: 32)
!1112 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcKeys", file: !5, line: 211, baseType: !1113)
!1113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcKeys", file: !5, line: 202, size: 2304, elements: !1114)
!1114 = !{!1115, !1117, !1118, !1119, !1120, !1123, !1124, !1125}
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "colBase", scope: !1113, file: !5, line: 203, baseType: !1116, size: 384, align: 128)
!1116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 384, align: 128, elements: !396)
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "colRange", scope: !1113, file: !5, line: 204, baseType: !1116, size: 384, align: 128, offset: 384)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "col2Base", scope: !1113, file: !5, line: 205, baseType: !1116, size: 384, align: 128, offset: 768)
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "col2Range", scope: !1113, file: !5, line: 206, baseType: !1116, size: 384, align: 128, offset: 1152)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "mulR", scope: !1113, file: !5, line: 207, baseType: !1121, size: 192, offset: 1536)
!1121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 192, elements: !1122)
!1122 = !{!397, !136}
!1123 = !DIDerivedType(tag: DW_TAG_member, name: "mulG", scope: !1113, file: !5, line: 208, baseType: !1121, size: 192, offset: 1728)
!1124 = !DIDerivedType(tag: DW_TAG_member, name: "mulB", scope: !1113, file: !5, line: 209, baseType: !1121, size: 192, offset: 1920)
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !1113, file: !5, line: 210, baseType: !1071, size: 96, offset: 2112)
!1126 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !1037, file: !5, line: 274, baseType: !51, size: 32, offset: 480)
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1033, file: !5, line: 362, baseType: !1128, size: 2048, offset: 512)
!1128 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcKey", file: !5, line: 261, baseType: !1129)
!1129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcKey", file: !5, line: 214, size: 2048, elements: !1130)
!1130 = !{!1131, !1132, !1133, !1134, !1135, !1136, !1137, !1138, !1139, !1140, !1141, !1142, !1143, !1144, !1145, !1146, !1147, !1148, !1149, !1150, !1151, !1152, !1153, !1154, !1155, !1156, !1157, !1158, !1159, !1160, !1161, !1162, !1163, !1164, !1165, !1166, !1167, !1168, !1169, !1170, !1171, !1172, !1173, !1174, !1175, !1176}
!1131 = !DIDerivedType(tag: DW_TAG_member, name: "colBase", scope: !1129, file: !5, line: 215, baseType: !13, size: 128, align: 128)
!1132 = !DIDerivedType(tag: DW_TAG_member, name: "colRange", scope: !1129, file: !5, line: 216, baseType: !13, size: 128, align: 128, offset: 128)
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "col2Base", scope: !1129, file: !5, line: 217, baseType: !13, size: 128, align: 128, offset: 256)
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "col2Range", scope: !1129, file: !5, line: 218, baseType: !13, size: 128, align: 128, offset: 384)
!1135 = !DIDerivedType(tag: DW_TAG_member, name: "mulBase", scope: !1129, file: !5, line: 219, baseType: !1071, size: 96, offset: 512)
!1136 = !DIDerivedType(tag: DW_TAG_member, name: "mulRange", scope: !1129, file: !5, line: 220, baseType: !1071, size: 96, offset: 608)
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !1129, file: !5, line: 221, baseType: !20, size: 32, offset: 704)
!1138 = !DIDerivedType(tag: DW_TAG_member, name: "spawnWait", scope: !1129, file: !5, line: 222, baseType: !20, size: 32, offset: 736)
!1139 = !DIDerivedType(tag: DW_TAG_member, name: "f60", scope: !1129, file: !5, line: 223, baseType: !20, size: 32, offset: 768)
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "f64", scope: !1129, file: !5, line: 224, baseType: !20, size: 32, offset: 800)
!1141 = !DIDerivedType(tag: DW_TAG_member, name: "f68", scope: !1129, file: !5, line: 225, baseType: !20, size: 32, offset: 832)
!1142 = !DIDerivedType(tag: DW_TAG_member, name: "f6C", scope: !1129, file: !5, line: 226, baseType: !20, size: 32, offset: 864)
!1143 = !DIDerivedType(tag: DW_TAG_member, name: "f70", scope: !1129, file: !5, line: 227, baseType: !20, size: 32, offset: 896)
!1144 = !DIDerivedType(tag: DW_TAG_member, name: "f74", scope: !1129, file: !5, line: 228, baseType: !20, size: 32, offset: 928)
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "nodeCount", scope: !1129, file: !5, line: 229, baseType: !20, size: 32, offset: 960)
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "growRate", scope: !1129, file: !5, line: 230, baseType: !20, size: 32, offset: 992)
!1147 = !DIDerivedType(tag: DW_TAG_member, name: "shrinkRate", scope: !1129, file: !5, line: 231, baseType: !20, size: 32, offset: 1024)
!1148 = !DIDerivedType(tag: DW_TAG_member, name: "lifeBase", scope: !1129, file: !5, line: 232, baseType: !20, size: 32, offset: 1056)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !1129, file: !5, line: 233, baseType: !20, size: 32, offset: 1088)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "f8C", scope: !1129, file: !5, line: 234, baseType: !20, size: 32, offset: 1120)
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "widthBase", scope: !1129, file: !5, line: 235, baseType: !20, size: 32, offset: 1152)
!1152 = !DIDerivedType(tag: DW_TAG_member, name: "widthRange", scope: !1129, file: !5, line: 236, baseType: !20, size: 32, offset: 1184)
!1153 = !DIDerivedType(tag: DW_TAG_member, name: "pulseBase", scope: !1129, file: !5, line: 237, baseType: !20, size: 32, offset: 1216)
!1154 = !DIDerivedType(tag: DW_TAG_member, name: "pulseRange", scope: !1129, file: !5, line: 238, baseType: !20, size: 32, offset: 1248)
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !1129, file: !5, line: 239, baseType: !20, size: 32, offset: 1280)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "fA4", scope: !1129, file: !5, line: 240, baseType: !20, size: 32, offset: 1312)
!1157 = !DIDerivedType(tag: DW_TAG_member, name: "endWidth", scope: !1129, file: !5, line: 241, baseType: !20, size: 32, offset: 1344)
!1158 = !DIDerivedType(tag: DW_TAG_member, name: "endAlpha", scope: !1129, file: !5, line: 242, baseType: !20, size: 32, offset: 1376)
!1159 = !DIDerivedType(tag: DW_TAG_member, name: "radBase", scope: !1129, file: !5, line: 243, baseType: !20, size: 32, offset: 1408)
!1160 = !DIDerivedType(tag: DW_TAG_member, name: "radRange", scope: !1129, file: !5, line: 244, baseType: !20, size: 32, offset: 1440)
!1161 = !DIDerivedType(tag: DW_TAG_member, name: "rad2Base", scope: !1129, file: !5, line: 245, baseType: !20, size: 32, offset: 1472)
!1162 = !DIDerivedType(tag: DW_TAG_member, name: "rad2Range", scope: !1129, file: !5, line: 246, baseType: !20, size: 32, offset: 1504)
!1163 = !DIDerivedType(tag: DW_TAG_member, name: "jitter", scope: !1129, file: !5, line: 247, baseType: !20, size: 32, offset: 1536)
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "fC4", scope: !1129, file: !5, line: 248, baseType: !20, size: 32, offset: 1568)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "turnBase", scope: !1129, file: !5, line: 249, baseType: !20, size: 32, offset: 1600)
!1166 = !DIDerivedType(tag: DW_TAG_member, name: "turnRange", scope: !1129, file: !5, line: 250, baseType: !20, size: 32, offset: 1632)
!1167 = !DIDerivedType(tag: DW_TAG_member, name: "stepXBase", scope: !1129, file: !5, line: 251, baseType: !20, size: 32, offset: 1664)
!1168 = !DIDerivedType(tag: DW_TAG_member, name: "stepXRange", scope: !1129, file: !5, line: 252, baseType: !20, size: 32, offset: 1696)
!1169 = !DIDerivedType(tag: DW_TAG_member, name: "stepYBase", scope: !1129, file: !5, line: 253, baseType: !20, size: 32, offset: 1728)
!1170 = !DIDerivedType(tag: DW_TAG_member, name: "stepYRange", scope: !1129, file: !5, line: 254, baseType: !20, size: 32, offset: 1760)
!1171 = !DIDerivedType(tag: DW_TAG_member, name: "crawlXBase", scope: !1129, file: !5, line: 255, baseType: !20, size: 32, offset: 1792)
!1172 = !DIDerivedType(tag: DW_TAG_member, name: "crawlXRange", scope: !1129, file: !5, line: 256, baseType: !20, size: 32, offset: 1824)
!1173 = !DIDerivedType(tag: DW_TAG_member, name: "crawlYBase", scope: !1129, file: !5, line: 257, baseType: !20, size: 32, offset: 1856)
!1174 = !DIDerivedType(tag: DW_TAG_member, name: "crawlYRange", scope: !1129, file: !5, line: 258, baseType: !20, size: 32, offset: 1888)
!1175 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !1129, file: !5, line: 259, baseType: !20, size: 32, offset: 1920)
!1176 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !1129, file: !5, line: 260, baseType: !20, size: 32, offset: 1952)
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "chain", scope: !1033, file: !5, line: 363, baseType: !1178, size: 26624, offset: 2560)
!1178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1179, size: 26624, elements: !194)
!1179 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftArcChain", file: !5, line: 347, baseType: !1180)
!1180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftArcChain", file: !5, line: 313, size: 1664, elements: !1181)
!1181 = !{!1182, !1183, !1184, !1185, !1186, !1187, !1188, !1189, !1190, !1191, !1192, !1193, !1194, !1195, !1196, !1197, !1198, !1199, !1200, !1201, !1202, !1203, !1204, !1205, !1206, !1207, !1208, !1209, !1210, !1211, !1212, !1213, !1214}
!1182 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1180, file: !5, line: 314, baseType: !13, size: 128, align: 128)
!1183 = !DIDerivedType(tag: DW_TAG_member, name: "drift", scope: !1180, file: !5, line: 315, baseType: !13, size: 128, align: 128, offset: 128)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !1180, file: !5, line: 316, baseType: !13, size: 128, align: 128, offset: 256)
!1185 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1180, file: !5, line: 317, baseType: !13, size: 128, align: 128, offset: 384)
!1186 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !1180, file: !5, line: 318, baseType: !13, size: 128, align: 128, offset: 512)
!1187 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !1180, file: !5, line: 319, baseType: !13, size: 128, align: 128, offset: 640)
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1180, file: !5, line: 320, baseType: !118, size: 32, offset: 768)
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1180, file: !5, line: 321, baseType: !51, size: 32, offset: 800)
!1190 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1180, file: !5, line: 322, baseType: !51, size: 32, offset: 832)
!1191 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !1180, file: !5, line: 323, baseType: !20, size: 32, offset: 864)
!1192 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1180, file: !5, line: 324, baseType: !20, size: 32, offset: 896)
!1193 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1180, file: !5, line: 325, baseType: !20, size: 32, offset: 928)
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "shrinkAt", scope: !1180, file: !5, line: 326, baseType: !20, size: 32, offset: 960)
!1195 = !DIDerivedType(tag: DW_TAG_member, name: "f7C", scope: !1180, file: !5, line: 327, baseType: !20, size: 32, offset: 992)
!1196 = !DIDerivedType(tag: DW_TAG_member, name: "endAt", scope: !1180, file: !5, line: 328, baseType: !20, size: 32, offset: 1024)
!1197 = !DIDerivedType(tag: DW_TAG_member, name: "fadeAt", scope: !1180, file: !5, line: 329, baseType: !20, size: 32, offset: 1056)
!1198 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !1180, file: !5, line: 330, baseType: !20, size: 32, offset: 1088)
!1199 = !DIDerivedType(tag: DW_TAG_member, name: "rotY", scope: !1180, file: !5, line: 331, baseType: !20, size: 32, offset: 1120)
!1200 = !DIDerivedType(tag: DW_TAG_member, name: "rotZ", scope: !1180, file: !5, line: 332, baseType: !20, size: 32, offset: 1152)
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "stepX", scope: !1180, file: !5, line: 333, baseType: !20, size: 32, offset: 1184)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "stepY", scope: !1180, file: !5, line: 334, baseType: !20, size: 32, offset: 1216)
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "crawlX", scope: !1180, file: !5, line: 335, baseType: !20, size: 32, offset: 1248)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "crawlY", scope: !1180, file: !5, line: 336, baseType: !20, size: 32, offset: 1280)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !1180, file: !5, line: 337, baseType: !20, size: 32, offset: 1312)
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !1180, file: !5, line: 338, baseType: !20, size: 32, offset: 1344)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "radStep", scope: !1180, file: !5, line: 339, baseType: !20, size: 32, offset: 1376)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInT", scope: !1180, file: !5, line: 340, baseType: !20, size: 32, offset: 1408)
!1209 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutT", scope: !1180, file: !5, line: 341, baseType: !20, size: 32, offset: 1440)
!1210 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !1180, file: !5, line: 342, baseType: !20, size: 32, offset: 1472)
!1211 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !1180, file: !5, line: 343, baseType: !20, size: 32, offset: 1504)
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "pulseT", scope: !1180, file: !5, line: 344, baseType: !20, size: 32, offset: 1536)
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "mulT", scope: !1180, file: !5, line: 345, baseType: !20, size: 32, offset: 1568)
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "unkC8", scope: !1180, file: !5, line: 346, baseType: !134, size: 64, offset: 1600)
!1215 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !1033, file: !5, line: 364, baseType: !220, size: 512, offset: 29184)
!1216 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1033, file: !5, line: 365, baseType: !51, size: 32, offset: 29696)
!1217 = !DIDerivedType(tag: DW_TAG_member, name: "stopKind", scope: !1033, file: !5, line: 366, baseType: !40, size: 8, offset: 29728)
!1218 = !DIDerivedType(tag: DW_TAG_member, name: "unkE85", scope: !1033, file: !5, line: 367, baseType: !395, size: 24, offset: 29736)
!1219 = !DIDerivedType(tag: DW_TAG_member, name: "live", scope: !1033, file: !5, line: 368, baseType: !51, size: 32, offset: 29760)
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !1033, file: !5, line: 369, baseType: !51, size: 32, offset: 29792)
!1221 = !DIDerivedType(tag: DW_TAG_member, name: "nodeCount", scope: !1033, file: !5, line: 370, baseType: !51, size: 32, offset: 29824)
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1033, file: !5, line: 371, baseType: !20, size: 32, offset: 29856)
!1223 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1033, file: !5, line: 372, baseType: !20, size: 32, offset: 29888)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "spawnWait", scope: !1033, file: !5, line: 373, baseType: !20, size: 32, offset: 29920)
!1225 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !1033, file: !5, line: 374, baseType: !20, size: 32, offset: 29952)
!1226 = !DIDerivedType(tag: DW_TAG_member, name: "endWait", scope: !1033, file: !5, line: 375, baseType: !20, size: 32, offset: 29984)
!1227 = !DIDerivedType(tag: DW_TAG_member, name: "keyT", scope: !1033, file: !5, line: 376, baseType: !20, size: 32, offset: 30016)
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "keyEnd", scope: !1033, file: !5, line: 377, baseType: !20, size: 32, offset: 30048)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "keyMid", scope: !1033, file: !5, line: 378, baseType: !20, size: 32, offset: 30080)
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !1033, file: !5, line: 379, baseType: !20, size: 32, offset: 30112)
!1231 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !1033, file: !5, line: 380, baseType: !20, size: 32, offset: 30144)
!1232 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !1033, file: !5, line: 381, baseType: !27, size: 128, offset: 30176)
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "rotY", scope: !1033, file: !5, line: 382, baseType: !27, size: 128, offset: 30304)
!1234 = !DIDerivedType(tag: DW_TAG_member, name: "rotZ", scope: !1033, file: !5, line: 383, baseType: !20, size: 32, offset: 30432)
!1235 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !1033, file: !5, line: 384, baseType: !113, size: 128, align: 128, offset: 30464)
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !1033, file: !5, line: 385, baseType: !113, size: 128, align: 128, offset: 30592)
!1237 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !1033, file: !5, line: 386, baseType: !65, size: 64, offset: 30720)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "unkF08", scope: !1033, file: !5, line: 387, baseType: !65, size: 64, offset: 30784)
!1239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1047, size: 64)
!1240 = !{!1241, !1242, !1243, !1244}
!1241 = !DILocalVariable(name: "w", arg: 1, scope: !1028, file: !139, line: 312, type: !1031)
!1242 = !DILocalVariable(name: "set", arg: 2, scope: !1028, file: !139, line: 312, type: !1239)
!1243 = !DILocalVariable(name: "a", arg: 3, scope: !1028, file: !139, line: 312, type: !51)
!1244 = !DILocalVariable(name: "b", arg: 4, scope: !1028, file: !139, line: 312, type: !51)
!1245 = !DILocation(line: 0, scope: !1028)
!1246 = !DILocation(line: 313, column: 8, scope: !1028)
!1247 = !DILocation(line: 313, column: 15, scope: !1028)
!1248 = !DILocation(line: 313, column: 15, scope: !1028, atomGroup: 1, atomRank: 1)
!1249 = !DILocation(line: 314, column: 8, scope: !1028)
!1250 = !DILocation(line: 314, column: 15, scope: !1028)
!1251 = !DILocation(line: 314, column: 15, scope: !1028, atomGroup: 2, atomRank: 1)
!1252 = !DILocation(line: 315, column: 12, scope: !1028)
!1253 = !DILocation(line: 315, column: 19, scope: !1028, atomGroup: 3, atomRank: 1)
!1254 = !DILocation(line: 316, column: 1, scope: !1028, atomGroup: 4, atomRank: 1)
!1255 = distinct !DISubprogram(name: "EftChain_BuildTex", scope: !139, file: !139, line: 319, type: !1256, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1258, keyInstructions: true)
!1256 = !DISubroutineType(types: !1257)
!1257 = !{null, !1031, !1031}
!1258 = !{!1259, !1260, !1261}
!1259 = !DILocalVariable(name: "dst", arg: 1, scope: !1255, file: !139, line: 319, type: !1031)
!1260 = !DILocalVariable(name: "src", arg: 2, scope: !1255, file: !139, line: 319, type: !1031)
!1261 = !DILocalVariable(name: "one", scope: !1255, file: !139, line: 320, type: !51)
!1262 = !DILocation(line: 0, scope: !1255)
!1263 = !DILocation(line: 322, column: 20, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1255, file: !139, line: 322, column: 9)
!1265 = !DILocation(line: 322, column: 28, scope: !1264)
!1266 = !DILocation(line: 322, column: 53, scope: !1264)
!1267 = !DILocation(line: 322, column: 41, scope: !1264)
!1268 = !DILocation(line: 322, column: 34, scope: !1264)
!1269 = !DILocation(line: 322, column: 34, scope: !1264, atomGroup: 2, atomRank: 2)
!1270 = !DILocation(line: 0, scope: !1264)
!1271 = !DILocation(line: 322, column: 9, scope: !1264, atomGroup: 2, atomRank: 1)
!1272 = !DILocation(line: 323, column: 44, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1264, file: !139, line: 322, column: 63)
!1274 = !DILocation(line: 323, column: 21, scope: !1273, atomGroup: 3, atomRank: 2)
!1275 = !DILocation(line: 323, column: 19, scope: !1273, atomGroup: 3, atomRank: 1)
!1276 = !DILocation(line: 324, column: 49, scope: !1273)
!1277 = !DILocation(line: 324, column: 27, scope: !1273)
!1278 = !DILocation(line: 324, column: 55, scope: !1273)
!1279 = !DILocation(line: 324, column: 19, scope: !1273)
!1280 = !DILocation(line: 324, column: 19, scope: !1273, atomGroup: 4, atomRank: 2)
!1281 = !DILocation(line: 324, column: 19, scope: !1273, atomGroup: 4, atomRank: 1)
!1282 = !DILocation(line: 325, column: 18, scope: !1273)
!1283 = !DILocation(line: 325, column: 41, scope: !1273)
!1284 = !DILocation(line: 325, column: 9, scope: !1273)
!1285 = !DILocation(line: 325, column: 54, scope: !1273, atomGroup: 5, atomRank: 1)
!1286 = !DILocation(line: 326, column: 51, scope: !1273)
!1287 = !DILocation(line: 326, column: 39, scope: !1273)
!1288 = !DILocation(line: 326, column: 18, scope: !1273)
!1289 = !DILocation(line: 326, column: 26, scope: !1273)
!1290 = !DILocation(line: 326, column: 32, scope: !1273)
!1291 = !DILocation(line: 326, column: 32, scope: !1273, atomGroup: 6, atomRank: 2)
!1292 = !DILocation(line: 326, column: 32, scope: !1273, atomGroup: 6, atomRank: 1)
!1293 = !DILocation(line: 327, column: 5, scope: !1273)
!1294 = !DILocation(line: 328, column: 21, scope: !1295)
!1295 = distinct !DILexicalBlock(scope: !1264, file: !139, line: 327, column: 12)
!1296 = !DILocation(line: 328, column: 61, scope: !1295, atomGroup: 7, atomRank: 2)
!1297 = !DILocation(line: 328, column: 19, scope: !1295, atomGroup: 7, atomRank: 1)
!1298 = !DILocation(line: 330, column: 1, scope: !1255, atomGroup: 8, atomRank: 1)
!1299 = !DISubprogram(name: "EftVram_AddImage", scope: !139, file: !139, line: 74, type: !1300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1300 = !DISubroutineType(types: !1301)
!1301 = !{!65, !251, !51, !51}
!1302 = !DISubprogram(name: "EftVram_AddClut", scope: !139, file: !139, line: 75, type: !1303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1303 = !DISubroutineType(types: !1304)
!1304 = !{!65, !251}
!1305 = distinct !DISubprogram(name: "EftChain_SetKey", scope: !139, file: !139, line: 333, type: !1306, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1309, keyInstructions: true)
!1306 = !DISubroutineType(types: !1307)
!1307 = !{null, !1308, !1031, !51}
!1308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1128, size: 64)
!1309 = !{!1310, !1311, !1312, !1313, !1314, !1315, !1316, !1317, !1318}
!1310 = !DILocalVariable(name: "out", arg: 1, scope: !1305, file: !139, line: 333, type: !1308)
!1311 = !DILocalVariable(name: "w", arg: 2, scope: !1305, file: !139, line: 333, type: !1031)
!1312 = !DILocalVariable(name: "key", arg: 3, scope: !1305, file: !139, line: 333, type: !51)
!1313 = !DILocalVariable(name: "a", scope: !1305, file: !139, line: 334, type: !13)
!1314 = !DILocalVariable(name: "b", scope: !1305, file: !139, line: 335, type: !13)
!1315 = !DILocalVariable(name: "c", scope: !1305, file: !139, line: 336, type: !13)
!1316 = !DILocalVariable(name: "keys", scope: !1305, file: !139, line: 337, type: !1111)
!1317 = !DILocalVariable(name: "p", scope: !1305, file: !139, line: 338, type: !1055)
!1318 = !DILocalVariable(name: "j", scope: !1305, file: !139, line: 339, type: !51)
!1319 = !DILocation(line: 0, scope: !1305)
!1320 = !DILocation(line: 337, column: 47, scope: !1305)
!1321 = !DILocation(line: 337, column: 47, scope: !1305, atomGroup: 1, atomRank: 2)
!1322 = !DILocation(line: 338, column: 45, scope: !1305)
!1323 = !DILocation(line: 338, column: 45, scope: !1305, atomGroup: 2, atomRank: 2)
!1324 = !DILocation(line: 341, column: 85, scope: !1305)
!1325 = !DILocation(line: 341, column: 58, scope: !1305)
!1326 = !DILocation(line: 341, column: 5, scope: !1305)
!1327 = !DILocation(line: 342, column: 47, scope: !1305)
!1328 = !DILocation(line: 342, column: 92, scope: !1305)
!1329 = !DILocation(line: 342, column: 86, scope: !1305)
!1330 = !DILocation(line: 342, column: 59, scope: !1305)
!1331 = !DILocation(line: 342, column: 5, scope: !1305)
!1332 = !DILocation(line: 343, column: 47, scope: !1305)
!1333 = !DILocation(line: 343, column: 92, scope: !1305)
!1334 = !DILocation(line: 343, column: 86, scope: !1305)
!1335 = !DILocation(line: 343, column: 59, scope: !1305)
!1336 = !DILocation(line: 343, column: 5, scope: !1305)
!1337 = !DILocation(line: 344, column: 47, scope: !1305)
!1338 = !DILocation(line: 344, column: 93, scope: !1305)
!1339 = !DILocation(line: 344, column: 87, scope: !1305)
!1340 = !DILocation(line: 344, column: 60, scope: !1305)
!1341 = !DILocation(line: 344, column: 5, scope: !1305)
!1342 = !DILocation(line: 346, column: 18, scope: !1343, atomGroup: 6, atomRank: 2)
!1343 = distinct !DILexicalBlock(scope: !1344, file: !139, line: 345, column: 29)
!1344 = distinct !DILexicalBlock(scope: !1305, file: !139, line: 345, column: 5)
!1345 = !DILocation(line: 347, column: 18, scope: !1343, atomGroup: 7, atomRank: 2)
!1346 = !DILocation(line: 348, column: 18, scope: !1343, atomGroup: 8, atomRank: 2)
!1347 = !DILocation(line: 346, column: 18, scope: !1343)
!1348 = !DILocation(line: 346, column: 18, scope: !1343, atomGroup: 142, atomRank: 2)
!1349 = !DILocation(line: 347, column: 18, scope: !1343)
!1350 = !DILocation(line: 347, column: 18, scope: !1343, atomGroup: 143, atomRank: 2)
!1351 = !DILocation(line: 348, column: 18, scope: !1343)
!1352 = !DILocation(line: 348, column: 18, scope: !1343, atomGroup: 144, atomRank: 2)
!1353 = !DILocation(line: 350, column: 10, scope: !1305)
!1354 = !DILocation(line: 350, column: 21, scope: !1305, atomGroup: 11, atomRank: 1)
!1355 = !DILocation(line: 351, column: 5, scope: !1305)
!1356 = !DILocation(line: 351, column: 21, scope: !1305, atomGroup: 12, atomRank: 1)
!1357 = !DILocation(line: 352, column: 5, scope: !1305)
!1358 = !DILocation(line: 352, column: 21, scope: !1305, atomGroup: 13, atomRank: 1)
!1359 = !DILocation(line: 353, column: 31, scope: !1305, atomGroup: 14, atomRank: 2)
!1360 = !DILocation(line: 353, column: 10, scope: !1305)
!1361 = !DILocation(line: 353, column: 22, scope: !1305, atomGroup: 14, atomRank: 1)
!1362 = !DILocation(line: 354, column: 31, scope: !1305, atomGroup: 15, atomRank: 2)
!1363 = !DILocation(line: 354, column: 5, scope: !1305)
!1364 = !DILocation(line: 354, column: 22, scope: !1305, atomGroup: 15, atomRank: 1)
!1365 = !DILocation(line: 355, column: 31, scope: !1305, atomGroup: 16, atomRank: 2)
!1366 = !DILocation(line: 355, column: 5, scope: !1305)
!1367 = !DILocation(line: 355, column: 22, scope: !1305, atomGroup: 16, atomRank: 1)
!1368 = !DILocation(line: 356, column: 26, scope: !1305)
!1369 = !DILocation(line: 356, column: 20, scope: !1305)
!1370 = !DILocation(line: 356, column: 39, scope: !1305, atomGroup: 17, atomRank: 2)
!1371 = !DILocation(line: 356, column: 10, scope: !1305)
!1372 = !DILocation(line: 356, column: 18, scope: !1305, atomGroup: 17, atomRank: 1)
!1373 = !DILocation(line: 357, column: 25, scope: !1305)
!1374 = !DILocation(line: 357, column: 22, scope: !1305)
!1375 = !DILocation(line: 357, column: 33, scope: !1305, atomGroup: 18, atomRank: 2)
!1376 = !DILocation(line: 357, column: 10, scope: !1305)
!1377 = !DILocation(line: 357, column: 20, scope: !1305, atomGroup: 18, atomRank: 1)
!1378 = !DILocation(line: 358, column: 19, scope: !1305)
!1379 = !DILocation(line: 358, column: 16, scope: !1305)
!1380 = !DILocation(line: 358, column: 27, scope: !1305, atomGroup: 19, atomRank: 2)
!1381 = !DILocation(line: 358, column: 10, scope: !1305)
!1382 = !DILocation(line: 358, column: 14, scope: !1305, atomGroup: 19, atomRank: 1)
!1383 = !DILocation(line: 359, column: 19, scope: !1305)
!1384 = !DILocation(line: 359, column: 16, scope: !1305)
!1385 = !DILocation(line: 359, column: 27, scope: !1305, atomGroup: 20, atomRank: 2)
!1386 = !DILocation(line: 359, column: 10, scope: !1305)
!1387 = !DILocation(line: 359, column: 14, scope: !1305, atomGroup: 20, atomRank: 1)
!1388 = !DILocation(line: 360, column: 19, scope: !1305)
!1389 = !DILocation(line: 360, column: 16, scope: !1305)
!1390 = !DILocation(line: 360, column: 27, scope: !1305, atomGroup: 21, atomRank: 2)
!1391 = !DILocation(line: 360, column: 10, scope: !1305)
!1392 = !DILocation(line: 360, column: 14, scope: !1305, atomGroup: 21, atomRank: 1)
!1393 = !DILocation(line: 361, column: 19, scope: !1305)
!1394 = !DILocation(line: 361, column: 16, scope: !1305)
!1395 = !DILocation(line: 361, column: 27, scope: !1305, atomGroup: 22, atomRank: 2)
!1396 = !DILocation(line: 361, column: 10, scope: !1305)
!1397 = !DILocation(line: 361, column: 14, scope: !1305, atomGroup: 22, atomRank: 1)
!1398 = !DILocation(line: 362, column: 19, scope: !1305)
!1399 = !DILocation(line: 362, column: 16, scope: !1305)
!1400 = !DILocation(line: 362, column: 27, scope: !1305, atomGroup: 23, atomRank: 2)
!1401 = !DILocation(line: 362, column: 10, scope: !1305)
!1402 = !DILocation(line: 362, column: 14, scope: !1305, atomGroup: 23, atomRank: 1)
!1403 = !DILocation(line: 363, column: 19, scope: !1305)
!1404 = !DILocation(line: 363, column: 16, scope: !1305)
!1405 = !DILocation(line: 363, column: 27, scope: !1305, atomGroup: 24, atomRank: 2)
!1406 = !DILocation(line: 363, column: 10, scope: !1305)
!1407 = !DILocation(line: 363, column: 14, scope: !1305, atomGroup: 24, atomRank: 1)
!1408 = !DILocation(line: 364, column: 25, scope: !1305)
!1409 = !DILocation(line: 364, column: 22, scope: !1305)
!1410 = !DILocation(line: 364, column: 22, scope: !1305, atomGroup: 25, atomRank: 2)
!1411 = !DILocation(line: 364, column: 10, scope: !1305)
!1412 = !DILocation(line: 364, column: 20, scope: !1305, atomGroup: 25, atomRank: 1)
!1413 = !DILocation(line: 365, column: 24, scope: !1305)
!1414 = !DILocation(line: 365, column: 21, scope: !1305)
!1415 = !DILocation(line: 365, column: 21, scope: !1305, atomGroup: 26, atomRank: 2)
!1416 = !DILocation(line: 365, column: 10, scope: !1305)
!1417 = !DILocation(line: 365, column: 19, scope: !1305, atomGroup: 26, atomRank: 1)
!1418 = !DILocation(line: 366, column: 26, scope: !1305)
!1419 = !DILocation(line: 366, column: 23, scope: !1305)
!1420 = !DILocation(line: 366, column: 23, scope: !1305, atomGroup: 27, atomRank: 2)
!1421 = !DILocation(line: 366, column: 10, scope: !1305)
!1422 = !DILocation(line: 366, column: 21, scope: !1305, atomGroup: 27, atomRank: 1)
!1423 = !DILocation(line: 367, column: 24, scope: !1305)
!1424 = !DILocation(line: 367, column: 21, scope: !1305)
!1425 = !DILocation(line: 367, column: 33, scope: !1305, atomGroup: 28, atomRank: 2)
!1426 = !DILocation(line: 367, column: 10, scope: !1305)
!1427 = !DILocation(line: 367, column: 19, scope: !1305, atomGroup: 28, atomRank: 1)
!1428 = !DILocation(line: 368, column: 25, scope: !1305)
!1429 = !DILocation(line: 368, column: 22, scope: !1305)
!1430 = !DILocation(line: 368, column: 34, scope: !1305, atomGroup: 29, atomRank: 2)
!1431 = !DILocation(line: 368, column: 10, scope: !1305)
!1432 = !DILocation(line: 368, column: 20, scope: !1305, atomGroup: 29, atomRank: 1)
!1433 = !DILocation(line: 369, column: 19, scope: !1305)
!1434 = !DILocation(line: 369, column: 16, scope: !1305)
!1435 = !DILocation(line: 369, column: 16, scope: !1305, atomGroup: 30, atomRank: 2)
!1436 = !DILocation(line: 369, column: 10, scope: !1305)
!1437 = !DILocation(line: 369, column: 14, scope: !1305, atomGroup: 30, atomRank: 1)
!1438 = !DILocation(line: 370, column: 25, scope: !1305)
!1439 = !DILocation(line: 370, column: 22, scope: !1305)
!1440 = !DILocation(line: 370, column: 22, scope: !1305, atomGroup: 31, atomRank: 2)
!1441 = !DILocation(line: 370, column: 10, scope: !1305)
!1442 = !DILocation(line: 370, column: 20, scope: !1305, atomGroup: 31, atomRank: 1)
!1443 = !DILocation(line: 371, column: 26, scope: !1305)
!1444 = !DILocation(line: 371, column: 23, scope: !1305)
!1445 = !DILocation(line: 371, column: 23, scope: !1305, atomGroup: 32, atomRank: 2)
!1446 = !DILocation(line: 371, column: 10, scope: !1305)
!1447 = !DILocation(line: 371, column: 21, scope: !1305, atomGroup: 32, atomRank: 1)
!1448 = !DILocation(line: 372, column: 17, scope: !1305)
!1449 = !DILocation(line: 372, column: 14, scope: !1305)
!1450 = !DILocation(line: 372, column: 14, scope: !1305, atomGroup: 33, atomRank: 2)
!1451 = !DILocation(line: 373, column: 17, scope: !1305)
!1452 = !DILocation(line: 373, column: 14, scope: !1305)
!1453 = !DILocation(line: 373, column: 14, scope: !1305, atomGroup: 34, atomRank: 2)
!1454 = !DILocation(line: 374, column: 10, scope: !1305)
!1455 = !DILocation(line: 374, column: 20, scope: !1305, atomGroup: 35, atomRank: 1)
!1456 = !DILocation(line: 375, column: 30, scope: !1305, atomGroup: 36, atomRank: 2)
!1457 = !DILocation(line: 375, column: 10, scope: !1305)
!1458 = !DILocation(line: 375, column: 21, scope: !1305, atomGroup: 36, atomRank: 1)
!1459 = !DILocation(line: 376, column: 25, scope: !1305)
!1460 = !DILocation(line: 376, column: 22, scope: !1305)
!1461 = !DILocation(line: 376, column: 34, scope: !1305, atomGroup: 37, atomRank: 2)
!1462 = !DILocation(line: 376, column: 10, scope: !1305)
!1463 = !DILocation(line: 376, column: 20, scope: !1305, atomGroup: 37, atomRank: 1)
!1464 = !DILocation(line: 377, column: 19, scope: !1305)
!1465 = !DILocation(line: 377, column: 16, scope: !1305)
!1466 = !DILocation(line: 377, column: 16, scope: !1305, atomGroup: 38, atomRank: 2)
!1467 = !DILocation(line: 377, column: 10, scope: !1305)
!1468 = !DILocation(line: 377, column: 14, scope: !1305, atomGroup: 38, atomRank: 1)
!1469 = !DILocation(line: 378, column: 24, scope: !1305)
!1470 = !DILocation(line: 378, column: 21, scope: !1305)
!1471 = !DILocation(line: 378, column: 21, scope: !1305, atomGroup: 39, atomRank: 2)
!1472 = !DILocation(line: 378, column: 10, scope: !1305)
!1473 = !DILocation(line: 378, column: 19, scope: !1305, atomGroup: 39, atomRank: 1)
!1474 = !DILocation(line: 379, column: 24, scope: !1305)
!1475 = !DILocation(line: 379, column: 21, scope: !1305)
!1476 = !DILocation(line: 379, column: 21, scope: !1305, atomGroup: 40, atomRank: 2)
!1477 = !DILocation(line: 379, column: 10, scope: !1305)
!1478 = !DILocation(line: 379, column: 19, scope: !1305, atomGroup: 40, atomRank: 1)
!1479 = !DILocation(line: 380, column: 23, scope: !1305)
!1480 = !DILocation(line: 380, column: 20, scope: !1305)
!1481 = !DILocation(line: 380, column: 20, scope: !1305, atomGroup: 41, atomRank: 2)
!1482 = !DILocation(line: 380, column: 10, scope: !1305)
!1483 = !DILocation(line: 380, column: 18, scope: !1305, atomGroup: 41, atomRank: 1)
!1484 = !DILocation(line: 381, column: 24, scope: !1305)
!1485 = !DILocation(line: 381, column: 21, scope: !1305)
!1486 = !DILocation(line: 381, column: 21, scope: !1305, atomGroup: 42, atomRank: 2)
!1487 = !DILocation(line: 381, column: 10, scope: !1305)
!1488 = !DILocation(line: 381, column: 19, scope: !1305, atomGroup: 42, atomRank: 1)
!1489 = !DILocation(line: 382, column: 24, scope: !1305)
!1490 = !DILocation(line: 382, column: 21, scope: !1305)
!1491 = !DILocation(line: 382, column: 21, scope: !1305, atomGroup: 43, atomRank: 2)
!1492 = !DILocation(line: 382, column: 10, scope: !1305)
!1493 = !DILocation(line: 382, column: 19, scope: !1305, atomGroup: 43, atomRank: 1)
!1494 = !DILocation(line: 383, column: 25, scope: !1305)
!1495 = !DILocation(line: 383, column: 22, scope: !1305)
!1496 = !DILocation(line: 383, column: 22, scope: !1305, atomGroup: 44, atomRank: 2)
!1497 = !DILocation(line: 383, column: 10, scope: !1305)
!1498 = !DILocation(line: 383, column: 20, scope: !1305, atomGroup: 44, atomRank: 1)
!1499 = !DILocation(line: 384, column: 22, scope: !1305)
!1500 = !DILocation(line: 384, column: 19, scope: !1305)
!1501 = !DILocation(line: 384, column: 19, scope: !1305, atomGroup: 45, atomRank: 2)
!1502 = !DILocation(line: 384, column: 10, scope: !1305)
!1503 = !DILocation(line: 384, column: 17, scope: !1305, atomGroup: 45, atomRank: 1)
!1504 = !DILocation(line: 385, column: 19, scope: !1305)
!1505 = !DILocation(line: 385, column: 16, scope: !1305)
!1506 = !DILocation(line: 385, column: 16, scope: !1305, atomGroup: 46, atomRank: 2)
!1507 = !DILocation(line: 385, column: 10, scope: !1305)
!1508 = !DILocation(line: 385, column: 14, scope: !1305, atomGroup: 46, atomRank: 1)
!1509 = !DILocation(line: 386, column: 24, scope: !1305)
!1510 = !DILocation(line: 386, column: 21, scope: !1305)
!1511 = !DILocation(line: 386, column: 21, scope: !1305, atomGroup: 47, atomRank: 2)
!1512 = !DILocation(line: 386, column: 10, scope: !1305)
!1513 = !DILocation(line: 386, column: 19, scope: !1305, atomGroup: 47, atomRank: 1)
!1514 = !DILocation(line: 387, column: 25, scope: !1305)
!1515 = !DILocation(line: 387, column: 22, scope: !1305)
!1516 = !DILocation(line: 387, column: 22, scope: !1305, atomGroup: 48, atomRank: 2)
!1517 = !DILocation(line: 387, column: 10, scope: !1305)
!1518 = !DILocation(line: 387, column: 20, scope: !1305, atomGroup: 48, atomRank: 1)
!1519 = !DILocation(line: 388, column: 25, scope: !1305)
!1520 = !DILocation(line: 388, column: 22, scope: !1305)
!1521 = !DILocation(line: 388, column: 34, scope: !1305, atomGroup: 49, atomRank: 2)
!1522 = !DILocation(line: 388, column: 10, scope: !1305)
!1523 = !DILocation(line: 388, column: 20, scope: !1305, atomGroup: 49, atomRank: 1)
!1524 = !DILocation(line: 389, column: 26, scope: !1305)
!1525 = !DILocation(line: 389, column: 23, scope: !1305)
!1526 = !DILocation(line: 389, column: 35, scope: !1305, atomGroup: 50, atomRank: 2)
!1527 = !DILocation(line: 389, column: 10, scope: !1305)
!1528 = !DILocation(line: 389, column: 21, scope: !1305, atomGroup: 50, atomRank: 1)
!1529 = !DILocation(line: 390, column: 25, scope: !1305)
!1530 = !DILocation(line: 390, column: 22, scope: !1305)
!1531 = !DILocation(line: 390, column: 34, scope: !1305, atomGroup: 51, atomRank: 2)
!1532 = !DILocation(line: 390, column: 10, scope: !1305)
!1533 = !DILocation(line: 390, column: 20, scope: !1305, atomGroup: 51, atomRank: 1)
!1534 = !DILocation(line: 391, column: 26, scope: !1305)
!1535 = !DILocation(line: 391, column: 23, scope: !1305)
!1536 = !DILocation(line: 391, column: 35, scope: !1305, atomGroup: 52, atomRank: 2)
!1537 = !DILocation(line: 391, column: 10, scope: !1305)
!1538 = !DILocation(line: 391, column: 21, scope: !1305, atomGroup: 52, atomRank: 1)
!1539 = !DILocation(line: 392, column: 26, scope: !1305)
!1540 = !DILocation(line: 392, column: 23, scope: !1305)
!1541 = !DILocation(line: 392, column: 35, scope: !1305, atomGroup: 53, atomRank: 2)
!1542 = !DILocation(line: 392, column: 10, scope: !1305)
!1543 = !DILocation(line: 392, column: 21, scope: !1305, atomGroup: 53, atomRank: 1)
!1544 = !DILocation(line: 393, column: 27, scope: !1305)
!1545 = !DILocation(line: 393, column: 24, scope: !1305)
!1546 = !DILocation(line: 393, column: 36, scope: !1305, atomGroup: 54, atomRank: 2)
!1547 = !DILocation(line: 393, column: 10, scope: !1305)
!1548 = !DILocation(line: 393, column: 22, scope: !1305, atomGroup: 54, atomRank: 1)
!1549 = !DILocation(line: 394, column: 26, scope: !1305)
!1550 = !DILocation(line: 394, column: 23, scope: !1305)
!1551 = !DILocation(line: 394, column: 35, scope: !1305, atomGroup: 55, atomRank: 2)
!1552 = !DILocation(line: 394, column: 10, scope: !1305)
!1553 = !DILocation(line: 394, column: 21, scope: !1305, atomGroup: 55, atomRank: 1)
!1554 = !DILocation(line: 395, column: 27, scope: !1305)
!1555 = !DILocation(line: 395, column: 24, scope: !1305)
!1556 = !DILocation(line: 395, column: 36, scope: !1305, atomGroup: 56, atomRank: 2)
!1557 = !DILocation(line: 395, column: 10, scope: !1305)
!1558 = !DILocation(line: 395, column: 22, scope: !1305, atomGroup: 56, atomRank: 1)
!1559 = !DILocation(line: 396, column: 22, scope: !1305)
!1560 = !DILocation(line: 396, column: 19, scope: !1305)
!1561 = !DILocation(line: 396, column: 31, scope: !1305, atomGroup: 57, atomRank: 2)
!1562 = !DILocation(line: 396, column: 10, scope: !1305)
!1563 = !DILocation(line: 396, column: 17, scope: !1305, atomGroup: 57, atomRank: 1)
!1564 = !DILocation(line: 397, column: 23, scope: !1305)
!1565 = !DILocation(line: 397, column: 20, scope: !1305)
!1566 = !DILocation(line: 397, column: 32, scope: !1305, atomGroup: 58, atomRank: 2)
!1567 = !DILocation(line: 397, column: 10, scope: !1305)
!1568 = !DILocation(line: 397, column: 18, scope: !1305, atomGroup: 58, atomRank: 1)
!1569 = !DILocation(line: 398, column: 1, scope: !1305, atomGroup: 59, atomRank: 1)
!1570 = distinct !DISubprogram(name: "EftChain_BlendKeys", scope: !139, file: !139, line: 417, type: !1571, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1573, keyInstructions: true)
!1571 = !DISubroutineType(types: !1572)
!1572 = !{null, !1031}
!1573 = !{!1574, !1575, !1576, !1577, !1578, !1579, !1581, !1582, !1583, !1584, !1585, !1586, !1587}
!1574 = !DILocalVariable(name: "w", arg: 1, scope: !1570, file: !139, line: 417, type: !1031)
!1575 = !DILocalVariable(name: "d", scope: !1570, file: !139, line: 418, type: !13)
!1576 = !DILocalVariable(name: "a", scope: !1570, file: !139, line: 419, type: !13)
!1577 = !DILocalVariable(name: "b", scope: !1570, file: !139, line: 420, type: !13)
!1578 = !DILocalVariable(name: "c", scope: !1570, file: !139, line: 421, type: !13)
!1579 = !DILocalVariable(name: "out", scope: !1570, file: !139, line: 422, type: !1580)
!1580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1128, size: 32)
!1581 = !DILocalVariable(name: "p", scope: !1570, file: !139, line: 423, type: !1055)
!1582 = !DILocalVariable(name: "keys", scope: !1570, file: !139, line: 424, type: !1111)
!1583 = !DILocalVariable(name: "t", scope: !1570, file: !139, line: 425, type: !20)
!1584 = !DILocalVariable(name: "mid", scope: !1570, file: !139, line: 426, type: !20)
!1585 = !DILocalVariable(name: "k0", scope: !1570, file: !139, line: 427, type: !51)
!1586 = !DILocalVariable(name: "k1", scope: !1570, file: !139, line: 428, type: !51)
!1587 = !DILocalVariable(name: "j", scope: !1570, file: !139, line: 429, type: !51)
!1588 = distinct !DIAssignID()
!1589 = !DILocation(line: 0, scope: !1570)
!1590 = !DILocation(line: 418, column: 5, scope: !1570)
!1591 = !DILocation(line: 422, column: 42, scope: !1570, atomGroup: 1, atomRank: 3)
!1592 = !DILocation(line: 422, column: 38, scope: !1570, atomGroup: 1, atomRank: 2)
!1593 = !DILocation(line: 423, column: 45, scope: !1570)
!1594 = !DILocation(line: 423, column: 45, scope: !1570, atomGroup: 2, atomRank: 2)
!1595 = !DILocation(line: 424, column: 47, scope: !1570)
!1596 = !DILocation(line: 424, column: 47, scope: !1570, atomGroup: 3, atomRank: 2)
!1597 = !DILocation(line: 431, column: 12, scope: !1570)
!1598 = !DILocation(line: 431, column: 12, scope: !1570, atomGroup: 4, atomRank: 2)
!1599 = !DILocation(line: 432, column: 14, scope: !1570)
!1600 = !DILocation(line: 432, column: 14, scope: !1570, atomGroup: 5, atomRank: 2)
!1601 = !DILocation(line: 433, column: 11, scope: !1602, atomGroup: 6, atomRank: 2)
!1602 = distinct !DILexicalBlock(scope: !1570, file: !139, line: 433, column: 9)
!1603 = !DILocation(line: 433, column: 11, scope: !1602, atomGroup: 6, atomRank: 1)
!1604 = !DILocation(line: 434, column: 15, scope: !1605, atomGroup: 7, atomRank: 2)
!1605 = distinct !DILexicalBlock(scope: !1602, file: !139, line: 433, column: 18)
!1606 = !DILocation(line: 437, column: 5, scope: !1605)
!1607 = !DILocation(line: 438, column: 16, scope: !1608)
!1608 = distinct !DILexicalBlock(scope: !1602, file: !139, line: 437, column: 12)
!1609 = !DILocation(line: 438, column: 29, scope: !1608)
!1610 = !DILocation(line: 438, column: 36, scope: !1608)
!1611 = !DILocation(line: 438, column: 23, scope: !1608, atomGroup: 10, atomRank: 2)
!1612 = !DILocation(line: 0, scope: !1602)
!1613 = !DILocation(line: 442, column: 73, scope: !1570)
!1614 = !DILocation(line: 442, column: 46, scope: !1570)
!1615 = !DILocation(line: 442, column: 121, scope: !1570)
!1616 = !DILocation(line: 442, column: 94, scope: !1570)
!1617 = !DILocation(line: 442, column: 5, scope: !1570)
!1618 = !DILocation(line: 443, column: 5, scope: !1570)
!1619 = !DILocation(line: 444, column: 5, scope: !1570)
!1620 = !DILocation(line: 445, column: 79, scope: !1570)
!1621 = !DILocation(line: 445, column: 73, scope: !1570)
!1622 = !DILocation(line: 445, column: 46, scope: !1570)
!1623 = !DILocation(line: 445, column: 122, scope: !1570)
!1624 = !DILocation(line: 445, column: 95, scope: !1570)
!1625 = !DILocation(line: 445, column: 5, scope: !1570)
!1626 = !DILocation(line: 446, column: 5, scope: !1570)
!1627 = !DILocation(line: 447, column: 46, scope: !1570)
!1628 = !DILocation(line: 447, column: 14, scope: !1570)
!1629 = !DILocation(line: 447, column: 5, scope: !1570)
!1630 = !DILocation(line: 448, column: 79, scope: !1570)
!1631 = !DILocation(line: 448, column: 73, scope: !1570)
!1632 = !DILocation(line: 448, column: 46, scope: !1570)
!1633 = !DILocation(line: 448, column: 122, scope: !1570)
!1634 = !DILocation(line: 448, column: 95, scope: !1570)
!1635 = !DILocation(line: 448, column: 5, scope: !1570)
!1636 = !DILocation(line: 449, column: 5, scope: !1570)
!1637 = !DILocation(line: 450, column: 46, scope: !1570)
!1638 = !DILocation(line: 450, column: 14, scope: !1570)
!1639 = !DILocation(line: 450, column: 5, scope: !1570)
!1640 = !DILocation(line: 451, column: 79, scope: !1570)
!1641 = !DILocation(line: 451, column: 73, scope: !1570)
!1642 = !DILocation(line: 451, column: 46, scope: !1570)
!1643 = !DILocation(line: 451, column: 123, scope: !1570)
!1644 = !DILocation(line: 451, column: 96, scope: !1570)
!1645 = !DILocation(line: 451, column: 5, scope: !1570)
!1646 = !DILocation(line: 452, column: 5, scope: !1570)
!1647 = !DILocation(line: 453, column: 46, scope: !1570)
!1648 = !DILocation(line: 453, column: 14, scope: !1570)
!1649 = !DILocation(line: 453, column: 5, scope: !1570)
!1650 = !DILocation(line: 455, column: 18, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1652, file: !139, line: 454, column: 29)
!1652 = distinct !DILexicalBlock(scope: !1570, file: !139, line: 454, column: 5)
!1653 = !DILocation(line: 455, column: 38, scope: !1651)
!1654 = !DILocation(line: 455, column: 36, scope: !1651, atomGroup: 16, atomRank: 2)
!1655 = distinct !DIAssignID()
!1656 = !DILocation(line: 456, column: 18, scope: !1651)
!1657 = !DILocation(line: 456, column: 38, scope: !1651)
!1658 = !DILocation(line: 456, column: 36, scope: !1651, atomGroup: 17, atomRank: 2)
!1659 = distinct !DIAssignID()
!1660 = !DILocation(line: 457, column: 18, scope: !1651)
!1661 = !DILocation(line: 457, column: 38, scope: !1651)
!1662 = !DILocation(line: 457, column: 36, scope: !1651, atomGroup: 18, atomRank: 2)
!1663 = distinct !DIAssignID()
!1664 = !DILocation(line: 458, column: 45, scope: !1651)
!1665 = !DILocation(line: 458, column: 36, scope: !1651, atomGroup: 19, atomRank: 2)
!1666 = !DILocation(line: 459, column: 45, scope: !1651)
!1667 = !DILocation(line: 459, column: 36, scope: !1651, atomGroup: 20, atomRank: 2)
!1668 = !DILocation(line: 460, column: 45, scope: !1651)
!1669 = !DILocation(line: 460, column: 36, scope: !1651, atomGroup: 21, atomRank: 2)
!1670 = !DILocation(line: 455, column: 36, scope: !1651, atomGroup: 150, atomRank: 2)
!1671 = !DILocation(line: 456, column: 36, scope: !1651, atomGroup: 151, atomRank: 2)
!1672 = !DILocation(line: 457, column: 36, scope: !1651, atomGroup: 152, atomRank: 2)
!1673 = !DILocation(line: 458, column: 36, scope: !1651, atomGroup: 153, atomRank: 2)
!1674 = !DILocation(line: 459, column: 36, scope: !1651, atomGroup: 154, atomRank: 2)
!1675 = !DILocation(line: 460, column: 36, scope: !1651, atomGroup: 155, atomRank: 2)
!1676 = !DILocation(line: 462, column: 10, scope: !1570)
!1677 = !DILocation(line: 462, column: 21, scope: !1570, atomGroup: 24, atomRank: 1)
!1678 = !DILocation(line: 463, column: 5, scope: !1570)
!1679 = !DILocation(line: 463, column: 21, scope: !1570, atomGroup: 25, atomRank: 1)
!1680 = !DILocation(line: 464, column: 5, scope: !1570)
!1681 = !DILocation(line: 464, column: 21, scope: !1570, atomGroup: 26, atomRank: 1)
!1682 = !DILocation(line: 465, column: 31, scope: !1570, atomGroup: 27, atomRank: 2)
!1683 = !DILocation(line: 465, column: 10, scope: !1570)
!1684 = !DILocation(line: 465, column: 22, scope: !1570, atomGroup: 27, atomRank: 1)
!1685 = !DILocation(line: 466, column: 31, scope: !1570, atomGroup: 28, atomRank: 2)
!1686 = !DILocation(line: 466, column: 5, scope: !1570)
!1687 = !DILocation(line: 466, column: 22, scope: !1570, atomGroup: 28, atomRank: 1)
!1688 = !DILocation(line: 467, column: 31, scope: !1570, atomGroup: 29, atomRank: 2)
!1689 = !DILocation(line: 467, column: 5, scope: !1570)
!1690 = !DILocation(line: 467, column: 22, scope: !1570, atomGroup: 29, atomRank: 1)
!1691 = !DILocation(line: 468, column: 20, scope: !1570)
!1692 = !DILocation(line: 468, column: 14, scope: !1570)
!1693 = !DILocation(line: 468, column: 34, scope: !1570)
!1694 = !DILocation(line: 468, column: 32, scope: !1570, atomGroup: 30, atomRank: 2)
!1695 = distinct !DIAssignID()
!1696 = !DILocation(line: 469, column: 48, scope: !1570)
!1697 = !DILocation(line: 469, column: 39, scope: !1570)
!1698 = !DILocation(line: 469, column: 53, scope: !1570, atomGroup: 31, atomRank: 2)
!1699 = !DILocation(line: 469, column: 10, scope: !1570)
!1700 = !DILocation(line: 469, column: 18, scope: !1570, atomGroup: 31, atomRank: 1)
!1701 = !DILocation(line: 470, column: 18, scope: !1570)
!1702 = !DILocation(line: 470, column: 15, scope: !1570)
!1703 = !DILocation(line: 470, column: 29, scope: !1570)
!1704 = !DILocation(line: 470, column: 26, scope: !1570, atomGroup: 32, atomRank: 2)
!1705 = distinct !DIAssignID()
!1706 = !DILocation(line: 471, column: 44, scope: !1570)
!1707 = !DILocation(line: 471, column: 35, scope: !1570)
!1708 = !DILocation(line: 471, column: 49, scope: !1570, atomGroup: 33, atomRank: 2)
!1709 = !DILocation(line: 471, column: 10, scope: !1570)
!1710 = !DILocation(line: 471, column: 20, scope: !1570, atomGroup: 33, atomRank: 1)
!1711 = !DILocation(line: 472, column: 18, scope: !1570)
!1712 = !DILocation(line: 472, column: 15, scope: !1570)
!1713 = !DILocation(line: 472, column: 29, scope: !1570)
!1714 = !DILocation(line: 472, column: 26, scope: !1570, atomGroup: 34, atomRank: 2)
!1715 = distinct !DIAssignID()
!1716 = !DILocation(line: 473, column: 18, scope: !1570)
!1717 = !DILocation(line: 473, column: 29, scope: !1570)
!1718 = distinct !DIAssignID()
!1719 = !DILocation(line: 474, column: 38, scope: !1570)
!1720 = !DILocation(line: 474, column: 29, scope: !1570)
!1721 = !DILocation(line: 474, column: 43, scope: !1570, atomGroup: 36, atomRank: 2)
!1722 = !DILocation(line: 474, column: 10, scope: !1570)
!1723 = !DILocation(line: 474, column: 14, scope: !1570, atomGroup: 36, atomRank: 1)
!1724 = !DILocation(line: 475, column: 18, scope: !1570)
!1725 = !DILocation(line: 475, column: 29, scope: !1570)
!1726 = !DILocation(line: 475, column: 43, scope: !1570, atomGroup: 37, atomRank: 2)
!1727 = !DILocation(line: 475, column: 10, scope: !1570)
!1728 = !DILocation(line: 475, column: 14, scope: !1570, atomGroup: 37, atomRank: 1)
!1729 = !DILocation(line: 476, column: 18, scope: !1570)
!1730 = !DILocation(line: 476, column: 15, scope: !1570)
!1731 = !DILocation(line: 476, column: 29, scope: !1570)
!1732 = !DILocation(line: 476, column: 26, scope: !1570, atomGroup: 38, atomRank: 2)
!1733 = distinct !DIAssignID()
!1734 = !DILocation(line: 477, column: 18, scope: !1570)
!1735 = !DILocation(line: 477, column: 29, scope: !1570)
!1736 = distinct !DIAssignID()
!1737 = !DILocation(line: 478, column: 38, scope: !1570)
!1738 = !DILocation(line: 478, column: 29, scope: !1570)
!1739 = !DILocation(line: 478, column: 43, scope: !1570, atomGroup: 40, atomRank: 2)
!1740 = !DILocation(line: 478, column: 10, scope: !1570)
!1741 = !DILocation(line: 478, column: 14, scope: !1570, atomGroup: 40, atomRank: 1)
!1742 = !DILocation(line: 479, column: 18, scope: !1570)
!1743 = !DILocation(line: 479, column: 29, scope: !1570)
!1744 = !DILocation(line: 479, column: 43, scope: !1570, atomGroup: 41, atomRank: 2)
!1745 = !DILocation(line: 479, column: 10, scope: !1570)
!1746 = !DILocation(line: 479, column: 14, scope: !1570, atomGroup: 41, atomRank: 1)
!1747 = !DILocation(line: 480, column: 18, scope: !1570)
!1748 = !DILocation(line: 480, column: 15, scope: !1570)
!1749 = !DILocation(line: 480, column: 29, scope: !1570)
!1750 = !DILocation(line: 480, column: 26, scope: !1570, atomGroup: 42, atomRank: 2)
!1751 = distinct !DIAssignID()
!1752 = !DILocation(line: 481, column: 18, scope: !1570)
!1753 = !DILocation(line: 481, column: 29, scope: !1570)
!1754 = distinct !DIAssignID()
!1755 = !DILocation(line: 482, column: 38, scope: !1570)
!1756 = !DILocation(line: 482, column: 29, scope: !1570)
!1757 = !DILocation(line: 482, column: 43, scope: !1570, atomGroup: 44, atomRank: 2)
!1758 = !DILocation(line: 482, column: 10, scope: !1570)
!1759 = !DILocation(line: 482, column: 14, scope: !1570, atomGroup: 44, atomRank: 1)
!1760 = !DILocation(line: 483, column: 18, scope: !1570)
!1761 = !DILocation(line: 483, column: 29, scope: !1570)
!1762 = !DILocation(line: 483, column: 43, scope: !1570, atomGroup: 45, atomRank: 2)
!1763 = !DILocation(line: 483, column: 10, scope: !1570)
!1764 = !DILocation(line: 483, column: 14, scope: !1570, atomGroup: 45, atomRank: 1)
!1765 = !DILocation(line: 484, column: 18, scope: !1570)
!1766 = !DILocation(line: 484, column: 15, scope: !1570)
!1767 = !DILocation(line: 484, column: 29, scope: !1570)
!1768 = !DILocation(line: 484, column: 26, scope: !1570, atomGroup: 46, atomRank: 2)
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 485, column: 18, scope: !1570)
!1771 = !DILocation(line: 485, column: 15, scope: !1570)
!1772 = !DILocation(line: 485, column: 29, scope: !1570)
!1773 = !DILocation(line: 485, column: 26, scope: !1570, atomGroup: 47, atomRank: 2)
!1774 = distinct !DIAssignID()
!1775 = !DILocation(line: 486, column: 18, scope: !1570)
!1776 = !DILocation(line: 486, column: 15, scope: !1570)
!1777 = !DILocation(line: 486, column: 29, scope: !1570)
!1778 = !DILocation(line: 486, column: 26, scope: !1570, atomGroup: 48, atomRank: 2)
!1779 = distinct !DIAssignID()
!1780 = !DILocation(line: 487, column: 43, scope: !1570)
!1781 = !DILocation(line: 487, column: 34, scope: !1570, atomGroup: 49, atomRank: 2)
!1782 = !DILocation(line: 487, column: 10, scope: !1570)
!1783 = !DILocation(line: 487, column: 20, scope: !1570, atomGroup: 49, atomRank: 1)
!1784 = !DILocation(line: 488, column: 22, scope: !1570)
!1785 = !DILocation(line: 488, column: 42, scope: !1570)
!1786 = !DILocation(line: 488, column: 33, scope: !1570, atomGroup: 50, atomRank: 2)
!1787 = !DILocation(line: 488, column: 10, scope: !1570)
!1788 = !DILocation(line: 488, column: 19, scope: !1570, atomGroup: 50, atomRank: 1)
!1789 = !DILocation(line: 489, column: 24, scope: !1570)
!1790 = !DILocation(line: 489, column: 44, scope: !1570)
!1791 = !DILocation(line: 489, column: 35, scope: !1570, atomGroup: 51, atomRank: 2)
!1792 = !DILocation(line: 489, column: 10, scope: !1570)
!1793 = !DILocation(line: 489, column: 21, scope: !1570, atomGroup: 51, atomRank: 1)
!1794 = !DILocation(line: 490, column: 18, scope: !1570)
!1795 = !DILocation(line: 490, column: 15, scope: !1570)
!1796 = !DILocation(line: 490, column: 30, scope: !1570)
!1797 = !DILocation(line: 490, column: 27, scope: !1570, atomGroup: 52, atomRank: 2)
!1798 = distinct !DIAssignID()
!1799 = !DILocation(line: 491, column: 18, scope: !1570)
!1800 = !DILocation(line: 491, column: 15, scope: !1570)
!1801 = !DILocation(line: 491, column: 30, scope: !1570)
!1802 = !DILocation(line: 491, column: 27, scope: !1570, atomGroup: 53, atomRank: 2)
!1803 = distinct !DIAssignID()
!1804 = !DILocation(line: 492, column: 18, scope: !1570)
!1805 = !DILocation(line: 492, column: 15, scope: !1570)
!1806 = !DILocation(line: 492, column: 30, scope: !1570)
!1807 = !DILocation(line: 492, column: 27, scope: !1570, atomGroup: 54, atomRank: 2)
!1808 = distinct !DIAssignID()
!1809 = !DILocation(line: 493, column: 44, scope: !1570)
!1810 = !DILocation(line: 493, column: 35, scope: !1570)
!1811 = !DILocation(line: 493, column: 49, scope: !1570, atomGroup: 55, atomRank: 2)
!1812 = !DILocation(line: 493, column: 10, scope: !1570)
!1813 = !DILocation(line: 493, column: 19, scope: !1570, atomGroup: 55, atomRank: 1)
!1814 = !DILocation(line: 494, column: 24, scope: !1570)
!1815 = !DILocation(line: 494, column: 45, scope: !1570)
!1816 = !DILocation(line: 494, column: 36, scope: !1570)
!1817 = !DILocation(line: 494, column: 50, scope: !1570, atomGroup: 56, atomRank: 2)
!1818 = !DILocation(line: 494, column: 10, scope: !1570)
!1819 = !DILocation(line: 494, column: 20, scope: !1570, atomGroup: 56, atomRank: 1)
!1820 = !DILocation(line: 495, column: 17, scope: !1570)
!1821 = !DILocation(line: 495, column: 38, scope: !1570)
!1822 = !DILocation(line: 495, column: 29, scope: !1570, atomGroup: 57, atomRank: 2)
!1823 = !DILocation(line: 495, column: 10, scope: !1570)
!1824 = !DILocation(line: 495, column: 14, scope: !1570, atomGroup: 57, atomRank: 1)
!1825 = !DILocation(line: 496, column: 18, scope: !1570)
!1826 = !DILocation(line: 496, column: 15, scope: !1570)
!1827 = !DILocation(line: 496, column: 30, scope: !1570)
!1828 = !DILocation(line: 496, column: 27, scope: !1570, atomGroup: 58, atomRank: 2)
!1829 = distinct !DIAssignID()
!1830 = !DILocation(line: 497, column: 18, scope: !1570)
!1831 = !DILocation(line: 497, column: 15, scope: !1570)
!1832 = !DILocation(line: 497, column: 30, scope: !1570)
!1833 = !DILocation(line: 497, column: 27, scope: !1570, atomGroup: 59, atomRank: 2)
!1834 = distinct !DIAssignID()
!1835 = !DILocation(line: 498, column: 44, scope: !1570)
!1836 = !DILocation(line: 498, column: 35, scope: !1570, atomGroup: 60, atomRank: 2)
!1837 = !DILocation(line: 498, column: 10, scope: !1570)
!1838 = !DILocation(line: 498, column: 20, scope: !1570, atomGroup: 60, atomRank: 1)
!1839 = !DILocation(line: 499, column: 24, scope: !1570)
!1840 = !DILocation(line: 499, column: 45, scope: !1570)
!1841 = !DILocation(line: 499, column: 36, scope: !1570, atomGroup: 61, atomRank: 2)
!1842 = !DILocation(line: 499, column: 10, scope: !1570)
!1843 = !DILocation(line: 499, column: 21, scope: !1570, atomGroup: 61, atomRank: 1)
!1844 = !DILocation(line: 500, column: 18, scope: !1570)
!1845 = !DILocation(line: 500, column: 15, scope: !1570)
!1846 = !DILocation(line: 500, column: 30, scope: !1570)
!1847 = !DILocation(line: 500, column: 27, scope: !1570, atomGroup: 62, atomRank: 2)
!1848 = distinct !DIAssignID()
!1849 = !DILocation(line: 501, column: 18, scope: !1570)
!1850 = !DILocation(line: 501, column: 15, scope: !1570)
!1851 = !DILocation(line: 501, column: 30, scope: !1570)
!1852 = !DILocation(line: 501, column: 27, scope: !1570, atomGroup: 63, atomRank: 2)
!1853 = distinct !DIAssignID()
!1854 = !DILocation(line: 502, column: 18, scope: !1570)
!1855 = !DILocation(line: 502, column: 15, scope: !1570)
!1856 = !DILocation(line: 502, column: 30, scope: !1570)
!1857 = !DILocation(line: 502, column: 27, scope: !1570, atomGroup: 64, atomRank: 2)
!1858 = distinct !DIAssignID()
!1859 = !DILocation(line: 503, column: 36, scope: !1570)
!1860 = !DILocation(line: 503, column: 27, scope: !1570, atomGroup: 65, atomRank: 2)
!1861 = !DILocation(line: 504, column: 36, scope: !1570)
!1862 = !DILocation(line: 504, column: 27, scope: !1570, atomGroup: 66, atomRank: 2)
!1863 = !DILocation(line: 505, column: 10, scope: !1570)
!1864 = !DILocation(line: 505, column: 20, scope: !1570, atomGroup: 67, atomRank: 1)
!1865 = !DILocation(line: 506, column: 30, scope: !1570, atomGroup: 68, atomRank: 2)
!1866 = !DILocation(line: 506, column: 10, scope: !1570)
!1867 = !DILocation(line: 506, column: 21, scope: !1570, atomGroup: 68, atomRank: 1)
!1868 = !DILocation(line: 507, column: 24, scope: !1570)
!1869 = !DILocation(line: 507, column: 45, scope: !1570)
!1870 = !DILocation(line: 507, column: 36, scope: !1570)
!1871 = !DILocation(line: 507, column: 50, scope: !1570, atomGroup: 69, atomRank: 2)
!1872 = !DILocation(line: 507, column: 10, scope: !1570)
!1873 = !DILocation(line: 507, column: 20, scope: !1570, atomGroup: 69, atomRank: 1)
!1874 = !DILocation(line: 508, column: 18, scope: !1570)
!1875 = !DILocation(line: 508, column: 15, scope: !1570)
!1876 = !DILocation(line: 508, column: 30, scope: !1570)
!1877 = !DILocation(line: 508, column: 27, scope: !1570, atomGroup: 70, atomRank: 2)
!1878 = distinct !DIAssignID()
!1879 = !DILocation(line: 509, column: 18, scope: !1570)
!1880 = !DILocation(line: 509, column: 15, scope: !1570)
!1881 = !DILocation(line: 509, column: 30, scope: !1570)
!1882 = !DILocation(line: 509, column: 27, scope: !1570, atomGroup: 71, atomRank: 2)
!1883 = distinct !DIAssignID()
!1884 = !DILocation(line: 510, column: 15, scope: !1570)
!1885 = !DILocation(line: 510, column: 29, scope: !1570)
!1886 = !DILocation(line: 510, column: 26, scope: !1570, atomGroup: 72, atomRank: 2)
!1887 = distinct !DIAssignID()
!1888 = !DILocation(line: 511, column: 38, scope: !1570)
!1889 = !DILocation(line: 511, column: 29, scope: !1570, atomGroup: 73, atomRank: 2)
!1890 = !DILocation(line: 511, column: 10, scope: !1570)
!1891 = !DILocation(line: 511, column: 14, scope: !1570, atomGroup: 73, atomRank: 1)
!1892 = !DILocation(line: 512, column: 22, scope: !1570)
!1893 = !DILocation(line: 512, column: 43, scope: !1570)
!1894 = !DILocation(line: 512, column: 34, scope: !1570, atomGroup: 74, atomRank: 2)
!1895 = !DILocation(line: 512, column: 10, scope: !1570)
!1896 = !DILocation(line: 512, column: 19, scope: !1570, atomGroup: 74, atomRank: 1)
!1897 = !DILocation(line: 513, column: 25, scope: !1570)
!1898 = !DILocation(line: 513, column: 22, scope: !1570)
!1899 = !DILocation(line: 513, column: 43, scope: !1570)
!1900 = !DILocation(line: 513, column: 34, scope: !1570, atomGroup: 75, atomRank: 2)
!1901 = !DILocation(line: 513, column: 10, scope: !1570)
!1902 = !DILocation(line: 513, column: 19, scope: !1570, atomGroup: 75, atomRank: 1)
!1903 = !DILocation(line: 514, column: 18, scope: !1570)
!1904 = !DILocation(line: 514, column: 15, scope: !1570)
!1905 = !DILocation(line: 514, column: 30, scope: !1570)
!1906 = !DILocation(line: 514, column: 27, scope: !1570, atomGroup: 76, atomRank: 2)
!1907 = distinct !DIAssignID()
!1908 = !DILocation(line: 515, column: 18, scope: !1570)
!1909 = !DILocation(line: 515, column: 15, scope: !1570)
!1910 = !DILocation(line: 515, column: 30, scope: !1570)
!1911 = !DILocation(line: 515, column: 27, scope: !1570, atomGroup: 77, atomRank: 2)
!1912 = distinct !DIAssignID()
!1913 = !DILocation(line: 516, column: 18, scope: !1570)
!1914 = !DILocation(line: 516, column: 15, scope: !1570)
!1915 = !DILocation(line: 516, column: 30, scope: !1570)
!1916 = !DILocation(line: 516, column: 27, scope: !1570, atomGroup: 78, atomRank: 2)
!1917 = distinct !DIAssignID()
!1918 = !DILocation(line: 517, column: 18, scope: !1570)
!1919 = !DILocation(line: 517, column: 15, scope: !1570)
!1920 = !DILocation(line: 517, column: 30, scope: !1570)
!1921 = !DILocation(line: 517, column: 27, scope: !1570, atomGroup: 79, atomRank: 2)
!1922 = distinct !DIAssignID()
!1923 = !DILocation(line: 518, column: 42, scope: !1570)
!1924 = !DILocation(line: 518, column: 33, scope: !1570, atomGroup: 80, atomRank: 2)
!1925 = !DILocation(line: 518, column: 10, scope: !1570)
!1926 = !DILocation(line: 518, column: 18, scope: !1570, atomGroup: 80, atomRank: 1)
!1927 = !DILocation(line: 519, column: 22, scope: !1570)
!1928 = !DILocation(line: 519, column: 43, scope: !1570)
!1929 = !DILocation(line: 519, column: 34, scope: !1570, atomGroup: 81, atomRank: 2)
!1930 = !DILocation(line: 519, column: 10, scope: !1570)
!1931 = !DILocation(line: 519, column: 19, scope: !1570, atomGroup: 81, atomRank: 1)
!1932 = !DILocation(line: 520, column: 22, scope: !1570)
!1933 = !DILocation(line: 520, column: 43, scope: !1570)
!1934 = !DILocation(line: 520, column: 34, scope: !1570, atomGroup: 82, atomRank: 2)
!1935 = !DILocation(line: 520, column: 10, scope: !1570)
!1936 = !DILocation(line: 520, column: 19, scope: !1570, atomGroup: 82, atomRank: 1)
!1937 = !DILocation(line: 521, column: 23, scope: !1570)
!1938 = !DILocation(line: 521, column: 44, scope: !1570)
!1939 = !DILocation(line: 521, column: 35, scope: !1570, atomGroup: 83, atomRank: 2)
!1940 = !DILocation(line: 521, column: 10, scope: !1570)
!1941 = !DILocation(line: 521, column: 20, scope: !1570, atomGroup: 83, atomRank: 1)
!1942 = !DILocation(line: 522, column: 18, scope: !1570)
!1943 = !DILocation(line: 522, column: 15, scope: !1570)
!1944 = !DILocation(line: 522, column: 30, scope: !1570)
!1945 = !DILocation(line: 522, column: 27, scope: !1570, atomGroup: 84, atomRank: 2)
!1946 = distinct !DIAssignID()
!1947 = !DILocation(line: 523, column: 18, scope: !1570)
!1948 = !DILocation(line: 523, column: 15, scope: !1570)
!1949 = !DILocation(line: 523, column: 30, scope: !1570)
!1950 = !DILocation(line: 523, column: 27, scope: !1570, atomGroup: 85, atomRank: 2)
!1951 = distinct !DIAssignID()
!1952 = !DILocation(line: 524, column: 41, scope: !1570)
!1953 = !DILocation(line: 524, column: 32, scope: !1570, atomGroup: 86, atomRank: 2)
!1954 = !DILocation(line: 524, column: 10, scope: !1570)
!1955 = !DILocation(line: 524, column: 17, scope: !1570, atomGroup: 86, atomRank: 1)
!1956 = !DILocation(line: 525, column: 17, scope: !1570)
!1957 = !DILocation(line: 525, column: 38, scope: !1570)
!1958 = !DILocation(line: 525, column: 29, scope: !1570, atomGroup: 87, atomRank: 2)
!1959 = !DILocation(line: 525, column: 10, scope: !1570)
!1960 = !DILocation(line: 525, column: 14, scope: !1570, atomGroup: 87, atomRank: 1)
!1961 = !DILocation(line: 526, column: 18, scope: !1570)
!1962 = !DILocation(line: 526, column: 15, scope: !1570)
!1963 = !DILocation(line: 526, column: 30, scope: !1570)
!1964 = !DILocation(line: 526, column: 27, scope: !1570, atomGroup: 88, atomRank: 2)
!1965 = distinct !DIAssignID()
!1966 = !DILocation(line: 527, column: 18, scope: !1570)
!1967 = !DILocation(line: 527, column: 15, scope: !1570)
!1968 = !DILocation(line: 527, column: 30, scope: !1570)
!1969 = !DILocation(line: 527, column: 27, scope: !1570, atomGroup: 89, atomRank: 2)
!1970 = distinct !DIAssignID()
!1971 = !DILocation(line: 528, column: 43, scope: !1570)
!1972 = !DILocation(line: 528, column: 34, scope: !1570, atomGroup: 90, atomRank: 2)
!1973 = !DILocation(line: 528, column: 10, scope: !1570)
!1974 = !DILocation(line: 528, column: 19, scope: !1570, atomGroup: 90, atomRank: 1)
!1975 = !DILocation(line: 529, column: 23, scope: !1570)
!1976 = !DILocation(line: 529, column: 44, scope: !1570)
!1977 = !DILocation(line: 529, column: 35, scope: !1570, atomGroup: 91, atomRank: 2)
!1978 = !DILocation(line: 529, column: 10, scope: !1570)
!1979 = !DILocation(line: 529, column: 20, scope: !1570, atomGroup: 91, atomRank: 1)
!1980 = !DILocation(line: 530, column: 18, scope: !1570)
!1981 = !DILocation(line: 530, column: 15, scope: !1570)
!1982 = !DILocation(line: 530, column: 30, scope: !1570)
!1983 = !DILocation(line: 530, column: 27, scope: !1570, atomGroup: 92, atomRank: 2)
!1984 = distinct !DIAssignID()
!1985 = !DILocation(line: 531, column: 18, scope: !1570)
!1986 = !DILocation(line: 531, column: 15, scope: !1570)
!1987 = !DILocation(line: 531, column: 30, scope: !1570)
!1988 = !DILocation(line: 531, column: 27, scope: !1570, atomGroup: 93, atomRank: 2)
!1989 = distinct !DIAssignID()
!1990 = !DILocation(line: 532, column: 18, scope: !1570)
!1991 = !DILocation(line: 532, column: 15, scope: !1570)
!1992 = !DILocation(line: 532, column: 30, scope: !1570)
!1993 = !DILocation(line: 532, column: 27, scope: !1570, atomGroup: 94, atomRank: 2)
!1994 = distinct !DIAssignID()
!1995 = !DILocation(line: 533, column: 18, scope: !1570)
!1996 = !DILocation(line: 533, column: 15, scope: !1570)
!1997 = !DILocation(line: 533, column: 30, scope: !1570)
!1998 = !DILocation(line: 533, column: 27, scope: !1570, atomGroup: 95, atomRank: 2)
!1999 = distinct !DIAssignID()
!2000 = !DILocation(line: 534, column: 44, scope: !1570)
!2001 = !DILocation(line: 534, column: 35, scope: !1570, atomGroup: 96, atomRank: 2)
!2002 = !DILocation(line: 534, column: 10, scope: !1570)
!2003 = !DILocation(line: 534, column: 20, scope: !1570, atomGroup: 96, atomRank: 1)
!2004 = !DILocation(line: 535, column: 24, scope: !1570)
!2005 = !DILocation(line: 535, column: 45, scope: !1570)
!2006 = !DILocation(line: 535, column: 36, scope: !1570, atomGroup: 97, atomRank: 2)
!2007 = !DILocation(line: 535, column: 10, scope: !1570)
!2008 = !DILocation(line: 535, column: 21, scope: !1570, atomGroup: 97, atomRank: 1)
!2009 = !DILocation(line: 536, column: 23, scope: !1570)
!2010 = !DILocation(line: 536, column: 44, scope: !1570)
!2011 = !DILocation(line: 536, column: 35, scope: !1570, atomGroup: 98, atomRank: 2)
!2012 = !DILocation(line: 536, column: 10, scope: !1570)
!2013 = !DILocation(line: 536, column: 20, scope: !1570, atomGroup: 98, atomRank: 1)
!2014 = !DILocation(line: 537, column: 24, scope: !1570)
!2015 = !DILocation(line: 537, column: 45, scope: !1570)
!2016 = !DILocation(line: 537, column: 36, scope: !1570, atomGroup: 99, atomRank: 2)
!2017 = !DILocation(line: 537, column: 10, scope: !1570)
!2018 = !DILocation(line: 537, column: 21, scope: !1570, atomGroup: 99, atomRank: 1)
!2019 = !DILocation(line: 538, column: 18, scope: !1570)
!2020 = !DILocation(line: 538, column: 15, scope: !1570)
!2021 = !DILocation(line: 538, column: 30, scope: !1570)
!2022 = !DILocation(line: 538, column: 27, scope: !1570, atomGroup: 100, atomRank: 2)
!2023 = distinct !DIAssignID()
!2024 = !DILocation(line: 539, column: 18, scope: !1570)
!2025 = !DILocation(line: 539, column: 15, scope: !1570)
!2026 = !DILocation(line: 539, column: 30, scope: !1570)
!2027 = !DILocation(line: 539, column: 27, scope: !1570, atomGroup: 101, atomRank: 2)
!2028 = distinct !DIAssignID()
!2029 = !DILocation(line: 540, column: 18, scope: !1570)
!2030 = !DILocation(line: 540, column: 15, scope: !1570)
!2031 = !DILocation(line: 540, column: 30, scope: !1570)
!2032 = !DILocation(line: 540, column: 27, scope: !1570, atomGroup: 102, atomRank: 2)
!2033 = distinct !DIAssignID()
!2034 = !DILocation(line: 541, column: 18, scope: !1570)
!2035 = !DILocation(line: 541, column: 15, scope: !1570)
!2036 = !DILocation(line: 541, column: 30, scope: !1570)
!2037 = !DILocation(line: 541, column: 27, scope: !1570, atomGroup: 103, atomRank: 2)
!2038 = distinct !DIAssignID()
!2039 = !DILocation(line: 542, column: 45, scope: !1570)
!2040 = !DILocation(line: 542, column: 36, scope: !1570, atomGroup: 104, atomRank: 2)
!2041 = !DILocation(line: 542, column: 10, scope: !1570)
!2042 = !DILocation(line: 542, column: 21, scope: !1570, atomGroup: 104, atomRank: 1)
!2043 = !DILocation(line: 543, column: 25, scope: !1570)
!2044 = !DILocation(line: 543, column: 46, scope: !1570)
!2045 = !DILocation(line: 543, column: 37, scope: !1570, atomGroup: 105, atomRank: 2)
!2046 = !DILocation(line: 543, column: 10, scope: !1570)
!2047 = !DILocation(line: 543, column: 22, scope: !1570, atomGroup: 105, atomRank: 1)
!2048 = !DILocation(line: 544, column: 24, scope: !1570)
!2049 = !DILocation(line: 544, column: 45, scope: !1570)
!2050 = !DILocation(line: 544, column: 36, scope: !1570, atomGroup: 106, atomRank: 2)
!2051 = !DILocation(line: 544, column: 10, scope: !1570)
!2052 = !DILocation(line: 544, column: 21, scope: !1570, atomGroup: 106, atomRank: 1)
!2053 = !DILocation(line: 545, column: 25, scope: !1570)
!2054 = !DILocation(line: 545, column: 46, scope: !1570)
!2055 = !DILocation(line: 545, column: 37, scope: !1570, atomGroup: 107, atomRank: 2)
!2056 = !DILocation(line: 545, column: 10, scope: !1570)
!2057 = !DILocation(line: 545, column: 22, scope: !1570, atomGroup: 107, atomRank: 1)
!2058 = !DILocation(line: 546, column: 18, scope: !1570)
!2059 = !DILocation(line: 546, column: 15, scope: !1570)
!2060 = !DILocation(line: 546, column: 30, scope: !1570)
!2061 = !DILocation(line: 546, column: 27, scope: !1570, atomGroup: 108, atomRank: 2)
!2062 = distinct !DIAssignID()
!2063 = !DILocation(line: 547, column: 18, scope: !1570)
!2064 = !DILocation(line: 547, column: 15, scope: !1570)
!2065 = !DILocation(line: 547, column: 30, scope: !1570)
!2066 = !DILocation(line: 547, column: 27, scope: !1570, atomGroup: 109, atomRank: 2)
!2067 = distinct !DIAssignID()
!2068 = !DILocation(line: 548, column: 42, scope: !1570)
!2069 = !DILocation(line: 548, column: 33, scope: !1570)
!2070 = !DILocation(line: 548, column: 47, scope: !1570, atomGroup: 110, atomRank: 2)
!2071 = !DILocation(line: 548, column: 10, scope: !1570)
!2072 = !DILocation(line: 548, column: 17, scope: !1570, atomGroup: 110, atomRank: 1)
!2073 = !DILocation(line: 549, column: 22, scope: !1570)
!2074 = !DILocation(line: 549, column: 43, scope: !1570)
!2075 = !DILocation(line: 549, column: 34, scope: !1570)
!2076 = !DILocation(line: 549, column: 48, scope: !1570, atomGroup: 111, atomRank: 2)
!2077 = !DILocation(line: 549, column: 10, scope: !1570)
!2078 = !DILocation(line: 549, column: 18, scope: !1570, atomGroup: 111, atomRank: 1)
!2079 = !DILocation(line: 550, column: 1, scope: !1570)
!2080 = !DILocation(line: 550, column: 1, scope: !1570, atomGroup: 112, atomRank: 1)
!2081 = !DISubprogram(name: "Vec4_Sub", scope: !139, file: !139, line: 43, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2082 = !DISubprogram(name: "Vec4_Scale", scope: !139, file: !139, line: 45, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2083 = !DISubprogram(name: "Vec4_Add", scope: !139, file: !139, line: 41, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2084 = distinct !DISubprogram(name: "EftChain_AllocNodes", scope: !139, file: !139, line: 558, type: !2085, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2088, keyInstructions: true)
!2085 = !DISubroutineType(types: !2086)
!2086 = !{!51, !2087, !51}
!2087 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1179, size: 64)
!2088 = !{!2089, !2090, !2091, !2092, !2093, !2094, !2095}
!2089 = !DILocalVariable(name: "ch", arg: 1, scope: !2084, file: !139, line: 558, type: !2087)
!2090 = !DILocalVariable(name: "count", arg: 2, scope: !2084, file: !139, line: 558, type: !51)
!2091 = !DILocalVariable(name: "n", scope: !2084, file: !139, line: 559, type: !51)
!2092 = !DILocalVariable(name: "prev", scope: !2084, file: !139, line: 560, type: !118)
!2093 = !DILocalVariable(name: "tries", scope: !2084, file: !139, line: 561, type: !51)
!2094 = !DILocalVariable(name: "idx", scope: !2084, file: !139, line: 562, type: !51)
!2095 = !DILocalVariable(name: "node", scope: !2084, file: !139, line: 563, type: !118)
!2096 = !DILocation(line: 0, scope: !2084)
!2097 = !DILocation(line: 562, column: 15, scope: !2084)
!2098 = !DILocation(line: 562, column: 26, scope: !2084)
!2099 = !DILocation(line: 562, column: 26, scope: !2084, atomGroup: 4, atomRank: 2)
!2100 = !DILocation(line: 565, column: 5, scope: !2084, atomGroup: 160, atomRank: 1)
!2101 = !DILocation(line: 566, column: 79, scope: !2102)
!2102 = distinct !DILexicalBlock(scope: !2103, file: !139, line: 565, column: 34)
!2103 = distinct !DILexicalBlock(scope: !2084, file: !139, line: 565, column: 5)
!2104 = !DILocation(line: 566, column: 51, scope: !2102)
!2105 = !DILocation(line: 566, column: 90, scope: !2102)
!2106 = !DILocation(line: 566, column: 74, scope: !2102)
!2107 = !DILocation(line: 566, column: 72, scope: !2102, atomGroup: 7, atomRank: 4)
!2108 = !DILocation(line: 566, column: 16, scope: !2102, atomGroup: 7, atomRank: 2)
!2109 = !DILocation(line: 567, column: 19, scope: !2110)
!2110 = distinct !DILexicalBlock(scope: !2102, file: !139, line: 567, column: 13)
!2111 = !DILocation(line: 567, column: 25, scope: !2110, atomGroup: 8, atomRank: 2)
!2112 = !DILocation(line: 567, column: 25, scope: !2110, atomGroup: 8, atomRank: 1)
!2113 = !DILocation(line: 584, column: 12, scope: !2102, atomGroup: 19, atomRank: 2)
!2114 = !DILocation(line: 568, column: 20, scope: !2115)
!2115 = distinct !DILexicalBlock(scope: !2110, file: !139, line: 567, column: 31)
!2116 = !DILocation(line: 568, column: 13, scope: !2115)
!2117 = !DILocation(line: 569, column: 22, scope: !2118, atomGroup: 9, atomRank: 2)
!2118 = distinct !DILexicalBlock(scope: !2115, file: !139, line: 569, column: 17)
!2119 = !DILocation(line: 569, column: 22, scope: !2118, atomGroup: 9, atomRank: 1)
!2120 = !DILocation(line: 570, column: 26, scope: !2121, atomGroup: 10, atomRank: 1)
!2121 = distinct !DILexicalBlock(scope: !2118, file: !139, line: 569, column: 28)
!2122 = !DILocation(line: 571, column: 13, scope: !2121)
!2123 = !DILocation(line: 572, column: 23, scope: !2124)
!2124 = distinct !DILexicalBlock(scope: !2118, file: !139, line: 571, column: 20)
!2125 = !DILocation(line: 572, column: 28, scope: !2124, atomGroup: 11, atomRank: 1)
!2126 = !DILocation(line: 574, column: 37, scope: !2115, atomGroup: 12, atomRank: 2)
!2127 = !DILocation(line: 574, column: 13, scope: !2115)
!2128 = !DILocation(line: 574, column: 24, scope: !2115)
!2129 = !DILocation(line: 574, column: 31, scope: !2115, atomGroup: 12, atomRank: 1)
!2130 = !DILocation(line: 576, column: 17, scope: !2131)
!2131 = distinct !DILexicalBlock(scope: !2115, file: !139, line: 576, column: 17)
!2132 = !DILocation(line: 576, column: 28, scope: !2131)
!2133 = !DILocation(line: 576, column: 35, scope: !2131, atomGroup: 14, atomRank: 2)
!2134 = !DILocation(line: 576, column: 35, scope: !2131, atomGroup: 14, atomRank: 1)
!2135 = !DILocation(line: 577, column: 35, scope: !2136, atomGroup: 15, atomRank: 1)
!2136 = distinct !DILexicalBlock(scope: !2131, file: !139, line: 576, column: 43)
!2137 = !DILocation(line: 578, column: 13, scope: !2136)
!2138 = !DILocation(line: 579, column: 14, scope: !2115, atomGroup: 16, atomRank: 2)
!2139 = !DILocation(line: 580, column: 19, scope: !2140, atomGroup: 17, atomRank: 2)
!2140 = distinct !DILexicalBlock(scope: !2115, file: !139, line: 580, column: 17)
!2141 = !DILocation(line: 580, column: 19, scope: !2140, atomGroup: 17, atomRank: 1)
!2142 = !DILocation(line: 585, column: 17, scope: !2143, atomGroup: 20, atomRank: 2)
!2143 = distinct !DILexicalBlock(scope: !2102, file: !139, line: 585, column: 13)
!2144 = !DILocation(line: 585, column: 17, scope: !2143, atomGroup: 20, atomRank: 1)
!2145 = !DILocation(line: 565, column: 30, scope: !2103, atomGroup: 22, atomRank: 2)
!2146 = !DILocation(line: 565, column: 18, scope: !2103, atomGroup: 5, atomRank: 1)
!2147 = !DILocation(line: 565, column: 5, scope: !2084, atomGroup: 6, atomRank: 1)
!2148 = distinct !{!2148, !2149, !2150}
!2149 = !DILocation(line: 565, column: 5, scope: !2084)
!2150 = !DILocation(line: 588, column: 5, scope: !2084)
!2151 = !DILocation(line: 589, column: 9, scope: !2084)
!2152 = !DILocation(line: 589, column: 15, scope: !2084, atomGroup: 24, atomRank: 1)
!2153 = !DILocation(line: 590, column: 5, scope: !2084, atomGroup: 26, atomRank: 1)
!2154 = distinct !DISubprogram(name: "EftChain_FreeNodes", scope: !139, file: !139, line: 594, type: !2155, scopeLine: 594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2157, keyInstructions: true)
!2155 = !DISubroutineType(types: !2156)
!2156 = !{null, !2087}
!2157 = !{!2158, !2159, !2161}
!2158 = !DILocalVariable(name: "ch", arg: 1, scope: !2154, file: !139, line: 594, type: !2087)
!2159 = !DILocalVariable(name: "link", scope: !2154, file: !139, line: 595, type: !2160)
!2160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 32)
!2161 = !DILocalVariable(name: "node", scope: !2154, file: !139, line: 596, type: !118)
!2162 = !DILocation(line: 0, scope: !2154)
!2163 = !DILocation(line: 595, column: 62, scope: !2154, atomGroup: 1, atomRank: 3)
!2164 = !DILocation(line: 595, column: 57, scope: !2154, atomGroup: 1, atomRank: 2)
!2165 = !DILocation(line: 598, column: 12, scope: !2154)
!2166 = !DILocation(line: 598, column: 18, scope: !2154, atomGroup: 161, atomRank: 1)
!2167 = !DILocation(line: 598, column: 5, scope: !2154, atomGroup: 162, atomRank: 1)
!2168 = !DILocation(line: 600, column: 23, scope: !2169, atomGroup: 5, atomRank: 2)
!2169 = distinct !DILexicalBlock(scope: !2154, file: !139, line: 598, column: 24)
!2170 = !DILocation(line: 601, column: 15, scope: !2169)
!2171 = !DILocation(line: 601, column: 21, scope: !2169, atomGroup: 6, atomRank: 1)
!2172 = !DILocation(line: 598, column: 18, scope: !2154, atomGroup: 2, atomRank: 1)
!2173 = !DILocation(line: 598, column: 5, scope: !2154, atomGroup: 3, atomRank: 1)
!2174 = distinct !{!2174, !2175, !2176}
!2175 = !DILocation(line: 598, column: 5, scope: !2154)
!2176 = !DILocation(line: 602, column: 5, scope: !2154)
!2177 = !DILocation(line: 603, column: 14, scope: !2154, atomGroup: 7, atomRank: 1)
!2178 = !DILocation(line: 604, column: 1, scope: !2154, atomGroup: 8, atomRank: 1)
!2179 = distinct !DISubprogram(name: "EftChain_InitStrand", scope: !139, file: !139, line: 609, type: !2180, scopeLine: 609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2182, keyInstructions: true)
!2180 = !DISubroutineType(types: !2181)
!2181 = !{null, !389, !2087}
!2182 = !{!2183, !2184, !2185, !2186, !2187, !2188, !2189, !2190, !2192, !2193, !2194, !2195, !2196, !2197}
!2183 = !DILocalVariable(name: "task", arg: 1, scope: !2179, file: !139, line: 609, type: !389)
!2184 = !DILocalVariable(name: "ch", arg: 2, scope: !2179, file: !139, line: 609, type: !2087)
!2185 = !DILocalVariable(name: "m", scope: !2179, file: !139, line: 610, type: !220)
!2186 = !DILocalVariable(name: "base", scope: !2179, file: !139, line: 611, type: !220)
!2187 = !DILocalVariable(name: "dir", scope: !2179, file: !139, line: 612, type: !13)
!2188 = !DILocalVariable(name: "d", scope: !2179, file: !139, line: 613, type: !13)
!2189 = !DILocalVariable(name: "prev", scope: !2179, file: !139, line: 614, type: !13)
!2190 = !DILocalVariable(name: "w", scope: !2179, file: !139, line: 615, type: !2191)
!2191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1032, size: 32)
!2192 = !DILocalVariable(name: "key", scope: !2179, file: !139, line: 616, type: !1580)
!2193 = !DILocalVariable(name: "n", scope: !2179, file: !139, line: 617, type: !118)
!2194 = !DILocalVariable(name: "link", scope: !2179, file: !139, line: 618, type: !2160)
!2195 = !DILocalVariable(name: "i", scope: !2179, file: !139, line: 619, type: !51)
!2196 = !DILocalVariable(name: "r", scope: !2179, file: !139, line: 620, type: !20)
!2197 = !DILocalVariable(name: "step", scope: !2179, file: !139, line: 621, type: !20)
!2198 = distinct !DIAssignID()
!2199 = !DILocation(line: 0, scope: !2179)
!2200 = distinct !DIAssignID()
!2201 = distinct !DIAssignID()
!2202 = distinct !DIAssignID()
!2203 = distinct !DIAssignID()
!2204 = !DILocation(line: 610, column: 5, scope: !2179)
!2205 = !DILocation(line: 611, column: 5, scope: !2179)
!2206 = !DILocation(line: 612, column: 5, scope: !2179)
!2207 = !DILocation(line: 613, column: 5, scope: !2179)
!2208 = !DILocation(line: 614, column: 5, scope: !2179)
!2209 = !DILocation(line: 615, column: 39, scope: !2179)
!2210 = !DILocation(line: 615, column: 39, scope: !2179, atomGroup: 1, atomRank: 2)
!2211 = !DILocation(line: 623, column: 14, scope: !2179)
!2212 = !DILocation(line: 623, column: 29, scope: !2179)
!2213 = !DILocation(line: 623, column: 46, scope: !2179)
!2214 = !DILocation(line: 623, column: 41, scope: !2179)
!2215 = !DILocation(line: 623, column: 58, scope: !2179)
!2216 = !DILocation(line: 623, column: 38, scope: !2179)
!2217 = !DILocation(line: 623, column: 22, scope: !2179, atomGroup: 4, atomRank: 2)
!2218 = !DILocation(line: 624, column: 17, scope: !2179)
!2219 = !DILocation(line: 624, column: 33, scope: !2179)
!2220 = !DILocation(line: 624, column: 51, scope: !2179)
!2221 = !DILocation(line: 624, column: 46, scope: !2179)
!2222 = !DILocation(line: 624, column: 63, scope: !2179)
!2223 = !DILocation(line: 624, column: 43, scope: !2179)
!2224 = !DILocation(line: 624, column: 26, scope: !2179, atomGroup: 5, atomRank: 2)
!2225 = !DILocation(line: 625, column: 18, scope: !2179)
!2226 = !DILocation(line: 625, column: 34, scope: !2179)
!2227 = !DILocation(line: 625, column: 25, scope: !2179)
!2228 = !DILocation(line: 625, column: 23, scope: !2179, atomGroup: 6, atomRank: 2)
!2229 = !DILocation(line: 626, column: 9, scope: !2179)
!2230 = !DILocation(line: 626, column: 17, scope: !2179, atomGroup: 7, atomRank: 1)
!2231 = !DILocation(line: 627, column: 17, scope: !2179)
!2232 = !DILocation(line: 628, column: 10, scope: !2179, atomGroup: 9, atomRank: 2)
!2233 = !DILocation(line: 629, column: 5, scope: !2179)
!2234 = !DILocation(line: 630, column: 17, scope: !2179, atomGroup: 10, atomRank: 3)
!2235 = !DILocation(line: 630, column: 12, scope: !2179, atomGroup: 10, atomRank: 2)
!2236 = !DILocation(line: 631, column: 12, scope: !2179)
!2237 = !DILocation(line: 631, column: 18, scope: !2179, atomGroup: 163, atomRank: 1)
!2238 = !DILocation(line: 631, column: 5, scope: !2179, atomGroup: 164, atomRank: 1)
!2239 = !DILocation(line: 627, column: 7, scope: !2179, atomGroup: 8, atomRank: 2)
!2240 = !DILocation(line: 633, column: 12, scope: !2241)
!2241 = distinct !DILexicalBlock(scope: !2179, file: !139, line: 631, column: 24)
!2242 = !DILocation(line: 633, column: 18, scope: !2241)
!2243 = !DILocation(line: 633, column: 18, scope: !2241, atomGroup: 14, atomRank: 2)
!2244 = !DILocation(line: 633, column: 18, scope: !2241, atomGroup: 14, atomRank: 1)
!2245 = !DILocation(line: 634, column: 9, scope: !2241)
!2246 = !DILocation(line: 635, column: 36, scope: !2241)
!2247 = !DILocation(line: 635, column: 9, scope: !2241)
!2248 = !DILocation(line: 636, column: 33, scope: !2241)
!2249 = !DILocation(line: 636, column: 9, scope: !2241)
!2250 = !DILocation(line: 637, column: 33, scope: !2241)
!2251 = !DILocation(line: 637, column: 9, scope: !2241)
!2252 = !DILocation(line: 638, column: 9, scope: !2241)
!2253 = !DILocation(line: 639, column: 16, scope: !2254)
!2254 = distinct !DILexicalBlock(scope: !2241, file: !139, line: 639, column: 13)
!2255 = !DILocation(line: 639, column: 22, scope: !2254)
!2256 = !DILocation(line: 639, column: 22, scope: !2254, atomGroup: 15, atomRank: 2)
!2257 = !DILocation(line: 639, column: 22, scope: !2254, atomGroup: 15, atomRank: 1)
!2258 = !DILocation(line: 640, column: 13, scope: !2259)
!2259 = distinct !DILexicalBlock(scope: !2254, file: !139, line: 639, column: 30)
!2260 = !DILocation(line: 641, column: 9, scope: !2259)
!2261 = !DILocation(line: 642, column: 12, scope: !2241)
!2262 = !DILocation(line: 642, column: 19, scope: !2241, atomGroup: 16, atomRank: 1)
!2263 = !DILocation(line: 643, column: 20, scope: !2241)
!2264 = !DILocation(line: 643, column: 9, scope: !2241)
!2265 = !DILocation(line: 644, column: 16, scope: !2241)
!2266 = !DILocation(line: 644, column: 18, scope: !2241, atomGroup: 17, atomRank: 1)
!2267 = !DILocation(line: 645, column: 15, scope: !2268, atomGroup: 18, atomRank: 2)
!2268 = distinct !DILexicalBlock(scope: !2241, file: !139, line: 645, column: 13)
!2269 = !DILocation(line: 645, column: 15, scope: !2268, atomGroup: 18, atomRank: 1)
!2270 = !DILocation(line: 646, column: 52, scope: !2271)
!2271 = distinct !DILexicalBlock(scope: !2268, file: !139, line: 645, column: 21)
!2272 = !DILocation(line: 646, column: 22, scope: !2271)
!2273 = !DILocation(line: 646, column: 13, scope: !2271)
!2274 = !DILocation(line: 647, column: 16, scope: !2271)
!2275 = !DILocation(line: 647, column: 20, scope: !2271, atomGroup: 19, atomRank: 1)
!2276 = !DILocation(line: 648, column: 9, scope: !2271)
!2277 = !DILocation(line: 649, column: 13, scope: !2278)
!2278 = distinct !DILexicalBlock(scope: !2268, file: !139, line: 648, column: 16)
!2279 = !DILocation(line: 650, column: 17, scope: !2278, atomGroup: 20, atomRank: 1)
!2280 = distinct !DIAssignID()
!2281 = !DILocation(line: 651, column: 33, scope: !2278)
!2282 = !DILocation(line: 651, column: 22, scope: !2278)
!2283 = !DILocation(line: 651, column: 114, scope: !2278)
!2284 = !DILocation(line: 651, column: 107, scope: !2278, atomGroup: 21, atomRank: 2)
!2285 = !DILocation(line: 651, column: 16, scope: !2278)
!2286 = !DILocation(line: 651, column: 20, scope: !2278, atomGroup: 21, atomRank: 1)
!2287 = !DILocation(line: 652, column: 40, scope: !2278)
!2288 = !DILocation(line: 652, column: 35, scope: !2278)
!2289 = !DILocation(line: 652, column: 52, scope: !2278)
!2290 = !DILocation(line: 652, column: 75, scope: !2278)
!2291 = !DILocation(line: 652, column: 70, scope: !2278)
!2292 = !DILocation(line: 652, column: 87, scope: !2278)
!2293 = !DILocation(line: 652, column: 67, scope: !2278)
!2294 = !DILocation(line: 652, column: 31, scope: !2278, atomGroup: 22, atomRank: 2)
!2295 = !DILocation(line: 652, column: 16, scope: !2278)
!2296 = !DILocation(line: 652, column: 22, scope: !2278, atomGroup: 22, atomRank: 1)
!2297 = !DILocation(line: 653, column: 27, scope: !2278)
!2298 = !DILocation(line: 653, column: 40, scope: !2278)
!2299 = !DILocation(line: 653, column: 35, scope: !2278)
!2300 = !DILocation(line: 653, column: 52, scope: !2278)
!2301 = !DILocation(line: 653, column: 75, scope: !2278)
!2302 = !DILocation(line: 653, column: 70, scope: !2278)
!2303 = !DILocation(line: 653, column: 87, scope: !2278)
!2304 = !DILocation(line: 653, column: 67, scope: !2278)
!2305 = !DILocation(line: 653, column: 31, scope: !2278, atomGroup: 23, atomRank: 2)
!2306 = !DILocation(line: 653, column: 20, scope: !2278)
!2307 = !DILocation(line: 653, column: 22, scope: !2278, atomGroup: 23, atomRank: 1)
!2308 = !DILocation(line: 654, column: 27, scope: !2278)
!2309 = !DILocation(line: 654, column: 40, scope: !2278)
!2310 = !DILocation(line: 654, column: 35, scope: !2278)
!2311 = !DILocation(line: 654, column: 52, scope: !2278)
!2312 = !DILocation(line: 654, column: 75, scope: !2278)
!2313 = !DILocation(line: 654, column: 70, scope: !2278)
!2314 = !DILocation(line: 654, column: 87, scope: !2278)
!2315 = !DILocation(line: 654, column: 67, scope: !2278)
!2316 = !DILocation(line: 654, column: 31, scope: !2278, atomGroup: 24, atomRank: 2)
!2317 = !DILocation(line: 654, column: 20, scope: !2278)
!2318 = !DILocation(line: 654, column: 22, scope: !2278, atomGroup: 24, atomRank: 1)
!2319 = !DILocation(line: 655, column: 20, scope: !2278)
!2320 = !DILocation(line: 655, column: 22, scope: !2278, atomGroup: 25, atomRank: 1)
!2321 = !DILocation(line: 657, column: 9, scope: !2241)
!2322 = !DILocation(line: 658, column: 26, scope: !2241)
!2323 = !DILocation(line: 658, column: 43, scope: !2241)
!2324 = !DILocation(line: 658, column: 62, scope: !2241)
!2325 = !DILocation(line: 658, column: 57, scope: !2241)
!2326 = !DILocation(line: 658, column: 74, scope: !2241)
!2327 = !DILocation(line: 658, column: 54, scope: !2241)
!2328 = !DILocation(line: 658, column: 36, scope: !2241, atomGroup: 26, atomRank: 2)
!2329 = !DILocation(line: 658, column: 12, scope: !2241)
!2330 = !DILocation(line: 658, column: 19, scope: !2241, atomGroup: 26, atomRank: 1)
!2331 = !DILocation(line: 659, column: 26, scope: !2241)
!2332 = !DILocation(line: 659, column: 43, scope: !2241)
!2333 = !DILocation(line: 659, column: 62, scope: !2241)
!2334 = !DILocation(line: 659, column: 57, scope: !2241)
!2335 = !DILocation(line: 659, column: 74, scope: !2241)
!2336 = !DILocation(line: 659, column: 54, scope: !2241)
!2337 = !DILocation(line: 659, column: 36, scope: !2241, atomGroup: 27, atomRank: 2)
!2338 = !DILocation(line: 659, column: 12, scope: !2241)
!2339 = !DILocation(line: 659, column: 19, scope: !2241, atomGroup: 27, atomRank: 1)
!2340 = !DILocation(line: 660, column: 20, scope: !2341, atomGroup: 28, atomRank: 1)
!2341 = distinct !DILexicalBlock(scope: !2241, file: !139, line: 660, column: 13)
!2342 = !DILocation(line: 660, column: 26, scope: !2341)
!2343 = !DILocation(line: 660, column: 31, scope: !2341, atomGroup: 29, atomRank: 2)
!2344 = !DILocation(line: 660, column: 20, scope: !2341, atomGroup: 29, atomRank: 1)
!2345 = !DILocation(line: 661, column: 23, scope: !2346)
!2346 = distinct !DILexicalBlock(scope: !2341, file: !139, line: 660, column: 37)
!2347 = !DILocation(line: 661, column: 23, scope: !2346, atomGroup: 30, atomRank: 2)
!2348 = !DILocation(line: 661, column: 23, scope: !2346, atomGroup: 30, atomRank: 1)
!2349 = !DILocation(line: 662, column: 23, scope: !2346, atomGroup: 31, atomRank: 2)
!2350 = !DILocation(line: 662, column: 23, scope: !2346, atomGroup: 31, atomRank: 1)
!2351 = !DILocation(line: 663, column: 9, scope: !2346)
!2352 = !DILocation(line: 664, column: 49, scope: !2241)
!2353 = !DILocation(line: 664, column: 19, scope: !2241)
!2354 = !DILocation(line: 664, column: 9, scope: !2241)
!2355 = !DILocation(line: 665, column: 11, scope: !2241, atomGroup: 32, atomRank: 2)
!2356 = !DILocation(line: 666, column: 10, scope: !2241, atomGroup: 33, atomRank: 2)
!2357 = !DILocation(line: 667, column: 25, scope: !2241)
!2358 = !DILocation(line: 667, column: 18, scope: !2241)
!2359 = !DILocation(line: 667, column: 18, scope: !2241, atomGroup: 34, atomRank: 2)
!2360 = !DILocation(line: 667, column: 18, scope: !2241, atomGroup: 34, atomRank: 1)
!2361 = !DILocation(line: 668, column: 20, scope: !2241, atomGroup: 35, atomRank: 2)
!2362 = !DILocation(line: 668, column: 18, scope: !2241, atomGroup: 35, atomRank: 1)
!2363 = !DILocation(line: 669, column: 25, scope: !2241)
!2364 = !DILocation(line: 669, column: 18, scope: !2241)
!2365 = !DILocation(line: 669, column: 18, scope: !2241, atomGroup: 36, atomRank: 2)
!2366 = !DILocation(line: 669, column: 18, scope: !2241, atomGroup: 36, atomRank: 1)
!2367 = !DILocation(line: 670, column: 20, scope: !2241, atomGroup: 37, atomRank: 2)
!2368 = !DILocation(line: 670, column: 18, scope: !2241, atomGroup: 37, atomRank: 1)
!2369 = !DILocation(line: 671, column: 20, scope: !2241, atomGroup: 38, atomRank: 2)
!2370 = !DILocation(line: 631, column: 18, scope: !2179, atomGroup: 11, atomRank: 1)
!2371 = !DILocation(line: 631, column: 5, scope: !2179, atomGroup: 12, atomRank: 1)
!2372 = distinct !{!2372, !2373, !2374}
!2373 = !DILocation(line: 631, column: 5, scope: !2179)
!2374 = !DILocation(line: 672, column: 5, scope: !2179)
!2375 = !DILocation(line: 673, column: 46, scope: !2179)
!2376 = !DILocation(line: 673, column: 5, scope: !2179)
!2377 = !DILocation(line: 674, column: 1, scope: !2179)
!2378 = !DILocation(line: 674, column: 1, scope: !2179, atomGroup: 39, atomRank: 1)
!2379 = !DISubprogram(name: "Mtx_RotateY", scope: !139, file: !139, line: 60, type: !969, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2380 = !DISubprogram(name: "Mtx_RotateZ", scope: !139, file: !139, line: 58, type: !969, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2381 = !DISubprogram(name: "Mtx_MulVec4", scope: !139, file: !139, line: 55, type: !2382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2382 = !DISubroutineType(types: !2383)
!2383 = !{null, !284, !285, !284}
!2384 = !DISubprogram(name: "Vec3_Sub", scope: !139, file: !139, line: 44, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2385 = !DISubprogram(name: "Port_sqrtf", scope: !139, file: !139, line: 34, type: !2386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2386 = !DISubroutineType(types: !2387)
!2387 = !{!22, !20}
!2388 = !DISubprogram(name: "Vec3_Dot", scope: !139, file: !139, line: 47, type: !2389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2389 = !DISubroutineType(types: !2390)
!2390 = !{!20, !284, !284}
!2391 = distinct !DISubprogram(name: "EftChain_UpdateStrand", scope: !139, file: !139, line: 680, type: !2180, scopeLine: 680, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2392, keyInstructions: true)
!2392 = !{!2393, !2394, !2395, !2396, !2397, !2398, !2399, !2400, !2401, !2402, !2403, !2404, !2405, !2406}
!2393 = !DILocalVariable(name: "task", arg: 1, scope: !2391, file: !139, line: 680, type: !389)
!2394 = !DILocalVariable(name: "ch", arg: 2, scope: !2391, file: !139, line: 680, type: !2087)
!2395 = !DILocalVariable(name: "m", scope: !2391, file: !139, line: 681, type: !220)
!2396 = !DILocalVariable(name: "old", scope: !2391, file: !139, line: 682, type: !13)
!2397 = !DILocalVariable(name: "d", scope: !2391, file: !139, line: 683, type: !13)
!2398 = !DILocalVariable(name: "dir", scope: !2391, file: !139, line: 684, type: !13)
!2399 = !DILocalVariable(name: "w", scope: !2391, file: !139, line: 685, type: !2191)
!2400 = !DILocalVariable(name: "p", scope: !2391, file: !139, line: 686, type: !1055)
!2401 = !DILocalVariable(name: "key", scope: !2391, file: !139, line: 687, type: !1580)
!2402 = !DILocalVariable(name: "n", scope: !2391, file: !139, line: 688, type: !118)
!2403 = !DILocalVariable(name: "next", scope: !2391, file: !139, line: 689, type: !118)
!2404 = !DILocalVariable(name: "link", scope: !2391, file: !139, line: 690, type: !2160)
!2405 = !DILocalVariable(name: "i", scope: !2391, file: !139, line: 691, type: !51)
!2406 = !DILocalVariable(name: "fi", scope: !2391, file: !139, line: 692, type: !20)
!2407 = distinct !DIAssignID()
!2408 = !DILocation(line: 0, scope: !2391)
!2409 = distinct !DIAssignID()
!2410 = distinct !DIAssignID()
!2411 = distinct !DIAssignID()
!2412 = !DILocation(line: 681, column: 5, scope: !2391)
!2413 = !DILocation(line: 682, column: 5, scope: !2391)
!2414 = !DILocation(line: 683, column: 5, scope: !2391)
!2415 = !DILocation(line: 684, column: 5, scope: !2391)
!2416 = !DILocation(line: 694, column: 17, scope: !2391, atomGroup: 5, atomRank: 3)
!2417 = !DILocation(line: 694, column: 12, scope: !2391, atomGroup: 5, atomRank: 2)
!2418 = !DILocation(line: 695, column: 12, scope: !2391)
!2419 = !DILocation(line: 695, column: 18, scope: !2391, atomGroup: 165, atomRank: 1)
!2420 = !DILocation(line: 695, column: 5, scope: !2391, atomGroup: 166, atomRank: 1)
!2421 = !DILocation(line: 685, column: 39, scope: !2391)
!2422 = !DILocation(line: 685, column: 39, scope: !2391, atomGroup: 1, atomRank: 2)
!2423 = !DILocation(line: 686, column: 45, scope: !2391)
!2424 = !DILocation(line: 686, column: 45, scope: !2391, atomGroup: 2, atomRank: 2)
!2425 = !DILocation(line: 697, column: 14, scope: !2426, atomGroup: 9, atomRank: 2)
!2426 = distinct !DILexicalBlock(scope: !2391, file: !139, line: 695, column: 24)
!2427 = !DILocation(line: 698, column: 19, scope: !2426)
!2428 = !DILocation(line: 698, column: 19, scope: !2426, atomGroup: 10, atomRank: 2)
!2429 = !DILocation(line: 699, column: 22, scope: !2430)
!2430 = distinct !DILexicalBlock(scope: !2426, file: !139, line: 699, column: 13)
!2431 = !DILocation(line: 699, column: 16, scope: !2430, atomGroup: 11, atomRank: 2)
!2432 = !DILocation(line: 0, scope: !2430)
!2433 = !DILocation(line: 699, column: 16, scope: !2430, atomGroup: 11, atomRank: 1)
!2434 = !DILocation(line: 704, column: 17, scope: !2435)
!2435 = distinct !DILexicalBlock(scope: !2426, file: !139, line: 704, column: 13)
!2436 = !DILocation(line: 704, column: 23, scope: !2435)
!2437 = !DILocation(line: 704, column: 23, scope: !2435, atomGroup: 14, atomRank: 2)
!2438 = !DILocation(line: 704, column: 23, scope: !2435, atomGroup: 14, atomRank: 1)
!2439 = !DILocation(line: 705, column: 20, scope: !2440)
!2440 = distinct !DILexicalBlock(scope: !2441, file: !139, line: 705, column: 17)
!2441 = distinct !DILexicalBlock(scope: !2435, file: !139, line: 704, column: 30)
!2442 = !DILocation(line: 705, column: 25, scope: !2440, atomGroup: 15, atomRank: 2)
!2443 = !DILocation(line: 705, column: 25, scope: !2440, atomGroup: 15, atomRank: 1)
!2444 = !DILocation(line: 706, column: 26, scope: !2445, atomGroup: 16, atomRank: 2)
!2445 = distinct !DILexicalBlock(scope: !2446, file: !139, line: 706, column: 21)
!2446 = distinct !DILexicalBlock(scope: !2440, file: !139, line: 705, column: 31)
!2447 = !DILocation(line: 0, scope: !2445)
!2448 = !DILocation(line: 706, column: 26, scope: !2445, atomGroup: 16, atomRank: 1)
!2449 = !DILocation(line: 707, column: 68, scope: !2450)
!2450 = distinct !DILexicalBlock(scope: !2445, file: !139, line: 706, column: 32)
!2451 = !DILocation(line: 707, column: 21, scope: !2450)
!2452 = !DILocation(line: 708, column: 61, scope: !2450)
!2453 = !DILocation(line: 708, column: 31, scope: !2450)
!2454 = !DILocation(line: 708, column: 101, scope: !2450)
!2455 = !DILocation(line: 708, column: 68, scope: !2450)
!2456 = !DILocation(line: 708, column: 21, scope: !2450)
!2457 = !DILocation(line: 709, column: 17, scope: !2450)
!2458 = !DILocation(line: 710, column: 21, scope: !2459)
!2459 = distinct !DILexicalBlock(scope: !2445, file: !139, line: 709, column: 24)
!2460 = !DILocation(line: 711, column: 21, scope: !2459)
!2461 = !DILocation(line: 712, column: 21, scope: !2459)
!2462 = !DILocation(line: 713, column: 45, scope: !2459)
!2463 = !DILocation(line: 713, column: 21, scope: !2459)
!2464 = !DILocation(line: 714, column: 45, scope: !2459)
!2465 = !DILocation(line: 714, column: 21, scope: !2459)
!2466 = !DILocation(line: 715, column: 21, scope: !2459)
!2467 = !DILocation(line: 716, column: 106, scope: !2459)
!2468 = !DILocation(line: 716, column: 21, scope: !2459)
!2469 = !DILocation(line: 717, column: 28, scope: !2459)
!2470 = !DILocation(line: 717, column: 30, scope: !2459, atomGroup: 17, atomRank: 1)
!2471 = !DILocation(line: 718, column: 21, scope: !2459)
!2472 = !DILocation(line: 719, column: 25, scope: !2459, atomGroup: 18, atomRank: 1)
!2473 = distinct !DIAssignID()
!2474 = !DILocation(line: 720, column: 41, scope: !2459)
!2475 = !DILocation(line: 720, column: 30, scope: !2459)
!2476 = !DILocation(line: 720, column: 122, scope: !2459)
!2477 = !DILocation(line: 720, column: 115, scope: !2459, atomGroup: 19, atomRank: 2)
!2478 = !DILocation(line: 720, column: 24, scope: !2459)
!2479 = !DILocation(line: 720, column: 28, scope: !2459, atomGroup: 19, atomRank: 1)
!2480 = !DILocation(line: 721, column: 48, scope: !2459)
!2481 = !DILocation(line: 721, column: 43, scope: !2459)
!2482 = !DILocation(line: 721, column: 60, scope: !2459)
!2483 = !DILocation(line: 721, column: 83, scope: !2459)
!2484 = !DILocation(line: 721, column: 78, scope: !2459)
!2485 = !DILocation(line: 721, column: 95, scope: !2459)
!2486 = !DILocation(line: 721, column: 75, scope: !2459)
!2487 = !DILocation(line: 721, column: 39, scope: !2459, atomGroup: 20, atomRank: 2)
!2488 = !DILocation(line: 721, column: 24, scope: !2459)
!2489 = !DILocation(line: 721, column: 30, scope: !2459, atomGroup: 20, atomRank: 1)
!2490 = !DILocation(line: 722, column: 35, scope: !2459)
!2491 = !DILocation(line: 722, column: 48, scope: !2459)
!2492 = !DILocation(line: 722, column: 43, scope: !2459)
!2493 = !DILocation(line: 722, column: 60, scope: !2459)
!2494 = !DILocation(line: 722, column: 83, scope: !2459)
!2495 = !DILocation(line: 722, column: 78, scope: !2459)
!2496 = !DILocation(line: 722, column: 95, scope: !2459)
!2497 = !DILocation(line: 722, column: 75, scope: !2459)
!2498 = !DILocation(line: 722, column: 39, scope: !2459, atomGroup: 21, atomRank: 2)
!2499 = !DILocation(line: 722, column: 28, scope: !2459)
!2500 = !DILocation(line: 722, column: 30, scope: !2459, atomGroup: 21, atomRank: 1)
!2501 = !DILocation(line: 723, column: 35, scope: !2459)
!2502 = !DILocation(line: 723, column: 48, scope: !2459)
!2503 = !DILocation(line: 723, column: 43, scope: !2459)
!2504 = !DILocation(line: 723, column: 60, scope: !2459)
!2505 = !DILocation(line: 723, column: 83, scope: !2459)
!2506 = !DILocation(line: 723, column: 78, scope: !2459)
!2507 = !DILocation(line: 723, column: 95, scope: !2459)
!2508 = !DILocation(line: 723, column: 75, scope: !2459)
!2509 = !DILocation(line: 723, column: 39, scope: !2459, atomGroup: 22, atomRank: 2)
!2510 = !DILocation(line: 723, column: 28, scope: !2459)
!2511 = !DILocation(line: 723, column: 30, scope: !2459, atomGroup: 22, atomRank: 1)
!2512 = !DILocation(line: 724, column: 28, scope: !2459)
!2513 = !DILocation(line: 724, column: 30, scope: !2459, atomGroup: 23, atomRank: 1)
!2514 = !DILocation(line: 725, column: 37, scope: !2459)
!2515 = !DILocation(line: 725, column: 30, scope: !2459)
!2516 = !DILocation(line: 725, column: 30, scope: !2459, atomGroup: 24, atomRank: 2)
!2517 = !DILocation(line: 725, column: 30, scope: !2459, atomGroup: 24, atomRank: 1)
!2518 = !DILocation(line: 726, column: 32, scope: !2459)
!2519 = !DILocation(line: 726, column: 66, scope: !2459)
!2520 = !DILocation(line: 726, column: 60, scope: !2459, atomGroup: 25, atomRank: 2)
!2521 = !DILocation(line: 726, column: 30, scope: !2459, atomGroup: 25, atomRank: 1)
!2522 = !DILocation(line: 727, column: 32, scope: !2459, atomGroup: 26, atomRank: 2)
!2523 = !DILocation(line: 727, column: 30, scope: !2459, atomGroup: 26, atomRank: 1)
!2524 = !DILocation(line: 730, column: 26, scope: !2525)
!2525 = distinct !DILexicalBlock(scope: !2440, file: !139, line: 729, column: 20)
!2526 = !DILocation(line: 730, column: 17, scope: !2525)
!2527 = !DILocation(line: 731, column: 31, scope: !2525)
!2528 = !DILocation(line: 731, column: 44, scope: !2525)
!2529 = !DILocation(line: 731, column: 39, scope: !2525)
!2530 = !DILocation(line: 731, column: 56, scope: !2525)
!2531 = !DILocation(line: 731, column: 79, scope: !2525)
!2532 = !DILocation(line: 731, column: 74, scope: !2525)
!2533 = !DILocation(line: 731, column: 91, scope: !2525)
!2534 = !DILocation(line: 731, column: 71, scope: !2525)
!2535 = !DILocation(line: 731, column: 35, scope: !2525, atomGroup: 27, atomRank: 2)
!2536 = !DILocation(line: 731, column: 20, scope: !2525)
!2537 = !DILocation(line: 731, column: 26, scope: !2525, atomGroup: 27, atomRank: 1)
!2538 = !DILocation(line: 732, column: 31, scope: !2525)
!2539 = !DILocation(line: 732, column: 44, scope: !2525)
!2540 = !DILocation(line: 732, column: 39, scope: !2525)
!2541 = !DILocation(line: 732, column: 56, scope: !2525)
!2542 = !DILocation(line: 732, column: 79, scope: !2525)
!2543 = !DILocation(line: 732, column: 74, scope: !2525)
!2544 = !DILocation(line: 732, column: 91, scope: !2525)
!2545 = !DILocation(line: 732, column: 71, scope: !2525)
!2546 = !DILocation(line: 732, column: 35, scope: !2525, atomGroup: 28, atomRank: 2)
!2547 = !DILocation(line: 732, column: 24, scope: !2525)
!2548 = !DILocation(line: 732, column: 26, scope: !2525, atomGroup: 28, atomRank: 1)
!2549 = !DILocation(line: 733, column: 31, scope: !2525)
!2550 = !DILocation(line: 733, column: 44, scope: !2525)
!2551 = !DILocation(line: 733, column: 39, scope: !2525)
!2552 = !DILocation(line: 733, column: 56, scope: !2525)
!2553 = !DILocation(line: 733, column: 79, scope: !2525)
!2554 = !DILocation(line: 733, column: 74, scope: !2525)
!2555 = !DILocation(line: 733, column: 91, scope: !2525)
!2556 = !DILocation(line: 733, column: 71, scope: !2525)
!2557 = !DILocation(line: 733, column: 35, scope: !2525, atomGroup: 29, atomRank: 2)
!2558 = !DILocation(line: 733, column: 24, scope: !2525)
!2559 = !DILocation(line: 733, column: 26, scope: !2525, atomGroup: 29, atomRank: 1)
!2560 = !DILocation(line: 734, column: 24, scope: !2525)
!2561 = !DILocation(line: 734, column: 26, scope: !2525, atomGroup: 30, atomRank: 1)
!2562 = !DILocation(line: 737, column: 137, scope: !2426)
!2563 = !DILocation(line: 737, column: 49, scope: !2426)
!2564 = !DILocation(line: 737, column: 19, scope: !2426)
!2565 = !DILocation(line: 737, column: 204, scope: !2426)
!2566 = !DILocation(line: 737, column: 174, scope: !2426)
!2567 = !DILocation(line: 737, column: 9, scope: !2426)
!2568 = !DILocation(line: 738, column: 18, scope: !2426)
!2569 = !DILocation(line: 738, column: 20, scope: !2426, atomGroup: 31, atomRank: 1)
!2570 = !DILocation(line: 739, column: 49, scope: !2426)
!2571 = !DILocation(line: 739, column: 19, scope: !2426)
!2572 = !DILocation(line: 739, column: 9, scope: !2426)
!2573 = !DILocation(line: 740, column: 27, scope: !2426)
!2574 = !DILocation(line: 740, column: 18, scope: !2426)
!2575 = !DILocation(line: 740, column: 20, scope: !2426)
!2576 = !DILocation(line: 740, column: 20, scope: !2426, atomGroup: 32, atomRank: 2)
!2577 = !DILocation(line: 741, column: 24, scope: !2578, atomGroup: 33, atomRank: 2)
!2578 = distinct !DILexicalBlock(scope: !2426, file: !139, line: 741, column: 13)
!2579 = !DILocation(line: 741, column: 24, scope: !2578, atomGroup: 33, atomRank: 1)
!2580 = !DILocation(line: 0, scope: !2426)
!2581 = !DILocation(line: 744, column: 16, scope: !2582)
!2582 = distinct !DILexicalBlock(scope: !2426, file: !139, line: 744, column: 13)
!2583 = !DILocation(line: 744, column: 26, scope: !2582, atomGroup: 35, atomRank: 1)
!2584 = !DILocation(line: 745, column: 21, scope: !2585)
!2585 = distinct !DILexicalBlock(scope: !2586, file: !139, line: 745, column: 17)
!2586 = distinct !DILexicalBlock(scope: !2582, file: !139, line: 744, column: 43)
!2587 = !DILocation(line: 745, column: 27, scope: !2585)
!2588 = !DILocation(line: 745, column: 43, scope: !2585, atomGroup: 37, atomRank: 2)
!2589 = !DILocation(line: 745, column: 43, scope: !2585, atomGroup: 37, atomRank: 1)
!2590 = !DILocation(line: 747, column: 34, scope: !2591)
!2591 = distinct !DILexicalBlock(scope: !2585, file: !139, line: 747, column: 24)
!2592 = !DILocation(line: 747, column: 50, scope: !2591, atomGroup: 39, atomRank: 2)
!2593 = !DILocation(line: 747, column: 50, scope: !2591, atomGroup: 39, atomRank: 1)
!2594 = !DILocation(line: 0, scope: !2585)
!2595 = !DILocation(line: 751, column: 10, scope: !2426, atomGroup: 41, atomRank: 2)
!2596 = !DILocation(line: 695, column: 18, scope: !2391, atomGroup: 6, atomRank: 1)
!2597 = !DILocation(line: 695, column: 5, scope: !2391, atomGroup: 7, atomRank: 1)
!2598 = distinct !{!2598, !2599, !2600}
!2599 = !DILocation(line: 695, column: 5, scope: !2391)
!2600 = !DILocation(line: 753, column: 5, scope: !2391)
!2601 = !DILocation(line: 754, column: 1, scope: !2391)
!2602 = !DILocation(line: 754, column: 1, scope: !2391, atomGroup: 43, atomRank: 1)
!2603 = !DISubprogram(name: "Vec3_Add4", scope: !139, file: !139, line: 53, type: !2604, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2604 = !DISubroutineType(types: !2605)
!2605 = !{null, !284, !284, !284, !284, !284}
!2606 = distinct !DISubprogram(name: "EftChain_DrawStrand", scope: !139, file: !139, line: 820, type: !2607, scopeLine: 820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2609, keyInstructions: true)
!2607 = !DISubroutineType(types: !2608)
!2608 = !{null, !1031, !1031, !2087}
!2609 = !{!2610, !2611, !2612, !2613, !2615, !2616, !2618, !2619, !2620, !2621, !2622, !2623, !2624, !2633, !2635, !2636, !2637, !2638, !2639, !2640, !2641, !2642, !2643, !2644}
!2610 = !DILocalVariable(name: "w", arg: 1, scope: !2606, file: !139, line: 820, type: !1031)
!2611 = !DILocalVariable(name: "w2", arg: 2, scope: !2606, file: !139, line: 820, type: !1031)
!2612 = !DILocalVariable(name: "ch", arg: 3, scope: !2606, file: !139, line: 820, type: !2087)
!2613 = !DILocalVariable(name: "uv", scope: !2606, file: !139, line: 821, type: !2614)
!2614 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, align: 128, elements: !28)
!2615 = !DILocalVariable(name: "quad", scope: !2606, file: !139, line: 822, type: !2614)
!2616 = !DILocalVariable(name: "prevEnd", scope: !2606, file: !139, line: 823, type: !2617)
!2617 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 256, align: 128, elements: !135)
!2618 = !DILocalVariable(name: "st", scope: !2606, file: !139, line: 824, type: !2614)
!2619 = !DILocalVariable(name: "cam", scope: !2606, file: !139, line: 825, type: !13)
!2620 = !DILocalVariable(name: "side", scope: !2606, file: !139, line: 826, type: !13)
!2621 = !DILocalVariable(name: "toCam", scope: !2606, file: !139, line: 827, type: !13)
!2622 = !DILocalVariable(name: "offA", scope: !2606, file: !139, line: 828, type: !13)
!2623 = !DILocalVariable(name: "offB", scope: !2606, file: !139, line: 829, type: !13)
!2624 = !DILocalVariable(name: "scr", scope: !2606, file: !139, line: 830, type: !2625)
!2625 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2626, size: 512, elements: !28)
!2626 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSScr", file: !139, line: 762, baseType: !2627)
!2627 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSScr", file: !139, line: 757, size: 128, elements: !2628)
!2628 = !{!2629, !2630, !2631, !2632}
!2629 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2627, file: !139, line: 758, baseType: !51, size: 32)
!2630 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2627, file: !139, line: 759, baseType: !51, size: 32, offset: 32)
!2631 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2627, file: !139, line: 760, baseType: !51, size: 32, offset: 64)
!2632 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2627, file: !139, line: 761, baseType: !51, size: 32, offset: 96)
!2633 = !DILocalVariable(name: "colA", scope: !2606, file: !139, line: 831, type: !2634)
!2634 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 128, elements: !28)
!2635 = !DILocalVariable(name: "colB", scope: !2606, file: !139, line: 832, type: !2634)
!2636 = !DILocalVariable(name: "p", scope: !2606, file: !139, line: 833, type: !1055)
!2637 = !DILocalVariable(name: "first", scope: !2606, file: !139, line: 834, type: !51)
!2638 = !DILocalVariable(name: "link", scope: !2606, file: !139, line: 835, type: !2160)
!2639 = !DILocalVariable(name: "n", scope: !2606, file: !139, line: 836, type: !118)
!2640 = !DILocalVariable(name: "next", scope: !2606, file: !139, line: 837, type: !118)
!2641 = !DILocalVariable(name: "pkt", scope: !2606, file: !139, line: 838, type: !137)
!2642 = !DILocalVariable(name: "z", scope: !2606, file: !139, line: 839, type: !51)
!2643 = !DILocalVariable(name: "j", scope: !2606, file: !139, line: 840, type: !51)
!2644 = !DILocalVariable(name: "q", scope: !2645, file: !139, line: 893, type: !20)
!2645 = distinct !DILexicalBlock(scope: !2646, file: !139, line: 892, column: 41)
!2646 = distinct !DILexicalBlock(scope: !2647, file: !139, line: 892, column: 17)
!2647 = distinct !DILexicalBlock(scope: !2648, file: !139, line: 869, column: 86)
!2648 = distinct !DILexicalBlock(scope: !2649, file: !139, line: 869, column: 17)
!2649 = distinct !DILexicalBlock(scope: !2650, file: !139, line: 848, column: 42)
!2650 = distinct !DILexicalBlock(scope: !2651, file: !139, line: 848, column: 13)
!2651 = distinct !DILexicalBlock(scope: !2652, file: !139, line: 845, column: 57)
!2652 = distinct !DILexicalBlock(scope: !2606, file: !139, line: 845, column: 5)
!2653 = distinct !DIAssignID()
!2654 = !DILocation(line: 0, scope: !2606)
!2655 = distinct !DIAssignID()
!2656 = distinct !DIAssignID()
!2657 = distinct !DIAssignID()
!2658 = distinct !DIAssignID()
!2659 = distinct !DIAssignID()
!2660 = distinct !DIAssignID()
!2661 = distinct !DIAssignID()
!2662 = distinct !DIAssignID()
!2663 = distinct !DIAssignID()
!2664 = distinct !DIAssignID()
!2665 = distinct !DIAssignID()
!2666 = !DILocation(line: 821, column: 5, scope: !2606)
!2667 = !DILocation(line: 821, column: 12, scope: !2606, atomGroup: 1, atomRank: 1)
!2668 = distinct !DIAssignID()
!2669 = !DILocation(line: 822, column: 5, scope: !2606)
!2670 = !DILocation(line: 823, column: 5, scope: !2606)
!2671 = !DILocation(line: 824, column: 5, scope: !2606)
!2672 = !DILocation(line: 825, column: 5, scope: !2606)
!2673 = !DILocation(line: 826, column: 5, scope: !2606)
!2674 = !DILocation(line: 827, column: 5, scope: !2606)
!2675 = !DILocation(line: 828, column: 5, scope: !2606)
!2676 = !DILocation(line: 829, column: 5, scope: !2606)
!2677 = !DILocation(line: 830, column: 5, scope: !2606)
!2678 = !DILocation(line: 831, column: 5, scope: !2606)
!2679 = !DILocation(line: 832, column: 5, scope: !2606)
!2680 = !DILocation(line: 843, column: 16, scope: !2606)
!2681 = !DILocation(line: 843, column: 16, scope: !2606, atomGroup: 3, atomRank: 2)
!2682 = !DILocation(line: 844, column: 76, scope: !2606)
!2683 = !DILocation(line: 844, column: 89, scope: !2606)
!2684 = !DILocation(line: 844, column: 49, scope: !2606)
!2685 = !DILocation(line: 844, column: 5, scope: !2606)
!2686 = !DILocation(line: 845, column: 22, scope: !2606, atomGroup: 4, atomRank: 3)
!2687 = !DILocation(line: 845, column: 17, scope: !2606, atomGroup: 4, atomRank: 2)
!2688 = !DILocation(line: 845, column: 28, scope: !2652)
!2689 = !DILocation(line: 845, column: 34, scope: !2652, atomGroup: 171, atomRank: 1)
!2690 = !DILocation(line: 845, column: 5, scope: !2606, atomGroup: 172, atomRank: 1)
!2691 = !DILocation(line: 847, column: 19, scope: !2651)
!2692 = !DILocation(line: 847, column: 19, scope: !2651, atomGroup: 8, atomRank: 2)
!2693 = !DILocation(line: 848, column: 18, scope: !2650, atomGroup: 9, atomRank: 2)
!2694 = !DILocation(line: 848, column: 23, scope: !2650, atomGroup: 9, atomRank: 1)
!2695 = !DILocation(line: 848, column: 30, scope: !2650)
!2696 = !DILocation(line: 848, column: 36, scope: !2650)
!2697 = !DILocation(line: 848, column: 36, scope: !2650, atomGroup: 10, atomRank: 2)
!2698 = !DILocation(line: 848, column: 23, scope: !2650, atomGroup: 10, atomRank: 1)
!2699 = !DILocation(line: 849, column: 90, scope: !2649)
!2700 = !DILocation(line: 849, column: 57, scope: !2649)
!2701 = !DILocation(line: 849, column: 129, scope: !2649)
!2702 = !DILocation(line: 849, column: 99, scope: !2649)
!2703 = !DILocation(line: 849, column: 13, scope: !2649)
!2704 = !DILocation(line: 850, column: 13, scope: !2649)
!2705 = !DILocation(line: 851, column: 13, scope: !2649)
!2706 = !DILocation(line: 852, column: 13, scope: !2649)
!2707 = !DILocation(line: 853, column: 17, scope: !2708, atomGroup: 11, atomRank: 2)
!2708 = distinct !DILexicalBlock(scope: !2649, file: !139, line: 853, column: 17)
!2709 = !DILocation(line: 853, column: 17, scope: !2708, atomGroup: 11, atomRank: 1)
!2710 = !DILocation(line: 854, column: 101, scope: !2711)
!2711 = distinct !DILexicalBlock(scope: !2708, file: !139, line: 853, column: 24)
!2712 = !DILocation(line: 854, column: 114, scope: !2711)
!2713 = !DILocation(line: 854, column: 108, scope: !2711)
!2714 = !DILocation(line: 854, column: 17, scope: !2711)
!2715 = !DILocation(line: 855, column: 101, scope: !2711)
!2716 = !DILocation(line: 855, column: 114, scope: !2711)
!2717 = !DILocation(line: 855, column: 108, scope: !2711)
!2718 = !DILocation(line: 855, column: 17, scope: !2711)
!2719 = !DILocation(line: 856, column: 17, scope: !2711)
!2720 = !DILocation(line: 857, column: 17, scope: !2711)
!2721 = !DILocation(line: 858, column: 13, scope: !2711)
!2722 = !DILocation(line: 859, column: 17, scope: !2723)
!2723 = distinct !DILexicalBlock(scope: !2708, file: !139, line: 858, column: 20)
!2724 = !DILocation(line: 860, column: 17, scope: !2723)
!2725 = !DILocation(line: 863, column: 100, scope: !2649)
!2726 = !DILocation(line: 863, column: 113, scope: !2649)
!2727 = !DILocation(line: 863, column: 107, scope: !2649)
!2728 = !DILocation(line: 863, column: 13, scope: !2649)
!2729 = !DILocation(line: 864, column: 100, scope: !2649)
!2730 = !DILocation(line: 864, column: 113, scope: !2649)
!2731 = !DILocation(line: 864, column: 107, scope: !2649)
!2732 = !DILocation(line: 864, column: 13, scope: !2649)
!2733 = !DILocation(line: 865, column: 13, scope: !2649)
!2734 = !DILocation(line: 866, column: 13, scope: !2649)
!2735 = !DILocation(line: 867, column: 13, scope: !2649)
!2736 = !DILocation(line: 868, column: 13, scope: !2649)
!2737 = !DILocation(line: 869, column: 17, scope: !2648)
!2738 = !DILocation(line: 869, column: 80, scope: !2648, atomGroup: 13, atomRank: 2)
!2739 = !DILocation(line: 869, column: 80, scope: !2648, atomGroup: 13, atomRank: 1)
!2740 = !DILocation(line: 870, column: 52, scope: !2647, atomGroup: 14, atomRank: 2)
!2741 = !DILocation(line: 871, column: 54, scope: !2647, atomGroup: 15, atomRank: 2)
!2742 = !DILocation(line: 871, column: 24, scope: !2647, atomGroup: 15, atomRank: 1)
!2743 = !DILocation(line: 872, column: 25, scope: !2744, atomGroup: 16, atomRank: 2)
!2744 = distinct !DILexicalBlock(scope: !2647, file: !139, line: 872, column: 21)
!2745 = !DILocation(line: 872, column: 25, scope: !2744, atomGroup: 16, atomRank: 1)
!2746 = !DILocation(line: 875, column: 24, scope: !2747)
!2747 = distinct !DILexicalBlock(scope: !2647, file: !139, line: 875, column: 21)
!2748 = !DILocation(line: 875, column: 30, scope: !2747, atomGroup: 18, atomRank: 2)
!2749 = !DILocation(line: 875, column: 30, scope: !2747, atomGroup: 18, atomRank: 1)
!2750 = !DILocation(line: 0, scope: !2747)
!2751 = !DILocation(line: 893, column: 57, scope: !2645)
!2752 = !DILocation(line: 893, column: 45, scope: !2645)
!2753 = !DILocation(line: 893, column: 43, scope: !2645, atomGroup: 36, atomRank: 2)
!2754 = !DILocation(line: 0, scope: !2645)
!2755 = !DILocation(line: 895, column: 21, scope: !2645)
!2756 = !DILocation(line: 893, column: 43, scope: !2645, atomGroup: 173, atomRank: 2)
!2757 = !DILocation(line: 893, column: 43, scope: !2645, atomGroup: 177, atomRank: 2)
!2758 = !DILocation(line: 893, column: 43, scope: !2645, atomGroup: 181, atomRank: 2)
!2759 = !DILocation(line: 897, column: 64, scope: !2647)
!2760 = !DILocation(line: 897, column: 34, scope: !2647)
!2761 = !DILocation(line: 897, column: 17, scope: !2647)
!2762 = !DILocation(line: 898, column: 67, scope: !2647)
!2763 = !DILocation(line: 898, column: 34, scope: !2647)
!2764 = !DILocation(line: 898, column: 17, scope: !2647)
!2765 = !DILocation(line: 899, column: 29, scope: !2647)
!2766 = !DILocation(line: 899, column: 40, scope: !2647)
!2767 = !DILocation(line: 899, column: 52, scope: !2647)
!2768 = !DILocation(line: 899, column: 63, scope: !2647)
!2769 = !DILocation(line: 899, column: 54, scope: !2647)
!2770 = !DILocation(line: 899, column: 31, scope: !2647)
!2771 = !DILocation(line: 899, column: 42, scope: !2647)
!2772 = !DILocation(line: 899, column: 67, scope: !2647, atomGroup: 39, atomRank: 2)
!2773 = !DILocation(line: 900, column: 25, scope: !2774)
!2774 = distinct !DILexicalBlock(scope: !2647, file: !139, line: 900, column: 21)
!2775 = !DILocation(line: 900, column: 31, scope: !2774)
!2776 = !DILocation(line: 900, column: 31, scope: !2774, atomGroup: 40, atomRank: 2)
!2777 = !DILocation(line: 900, column: 31, scope: !2774, atomGroup: 40, atomRank: 1)
!2778 = !DILocation(line: 902, column: 34, scope: !2779, atomGroup: 44, atomRank: 1)
!2779 = distinct !DILexicalBlock(scope: !2780, file: !139, line: 901, column: 46)
!2780 = distinct !DILexicalBlock(scope: !2781, file: !139, line: 901, column: 21)
!2781 = distinct !DILexicalBlock(scope: !2774, file: !139, line: 900, column: 39)
!2782 = !DILocation(line: 902, column: 34, scope: !2779, atomGroup: 185, atomRank: 1)
!2783 = !DILocation(line: 902, column: 34, scope: !2779, atomGroup: 189, atomRank: 1)
!2784 = !DILocation(line: 902, column: 34, scope: !2779, atomGroup: 193, atomRank: 1)
!2785 = !DILocation(line: 905, column: 37, scope: !2647, atomGroup: 47, atomRank: 3)
!2786 = !DILocation(line: 905, column: 37, scope: !2647, atomGroup: 47, atomRank: 2)
!2787 = !DILocation(line: 905, column: 22, scope: !2647)
!2788 = !DILocation(line: 905, column: 35, scope: !2647, atomGroup: 47, atomRank: 1)
!2789 = !DILocation(line: 906, column: 37, scope: !2647, atomGroup: 48, atomRank: 3)
!2790 = !DILocation(line: 906, column: 37, scope: !2647, atomGroup: 48, atomRank: 2)
!2791 = !DILocation(line: 906, column: 17, scope: !2647)
!2792 = !DILocation(line: 906, column: 35, scope: !2647, atomGroup: 48, atomRank: 1)
!2793 = !DILocation(line: 907, column: 37, scope: !2647, atomGroup: 49, atomRank: 3)
!2794 = !DILocation(line: 907, column: 37, scope: !2647, atomGroup: 49, atomRank: 2)
!2795 = !DILocation(line: 907, column: 17, scope: !2647)
!2796 = !DILocation(line: 907, column: 35, scope: !2647, atomGroup: 49, atomRank: 1)
!2797 = !DILocation(line: 908, column: 37, scope: !2647, atomGroup: 50, atomRank: 3)
!2798 = !DILocation(line: 908, column: 37, scope: !2647, atomGroup: 50, atomRank: 2)
!2799 = !DILocation(line: 908, column: 17, scope: !2647)
!2800 = !DILocation(line: 908, column: 35, scope: !2647, atomGroup: 50, atomRank: 1)
!2801 = !DILocation(line: 909, column: 37, scope: !2647, atomGroup: 51, atomRank: 2)
!2802 = !DILocation(line: 909, column: 27, scope: !2647)
!2803 = !DILocation(line: 909, column: 29, scope: !2647, atomGroup: 51, atomRank: 1)
!2804 = !DILocation(line: 910, column: 37, scope: !2647, atomGroup: 52, atomRank: 3)
!2805 = !DILocation(line: 910, column: 37, scope: !2647, atomGroup: 52, atomRank: 2)
!2806 = !DILocation(line: 910, column: 17, scope: !2647)
!2807 = !DILocation(line: 910, column: 35, scope: !2647, atomGroup: 52, atomRank: 1)
!2808 = !DILocation(line: 911, column: 37, scope: !2647, atomGroup: 53, atomRank: 3)
!2809 = !DILocation(line: 911, column: 37, scope: !2647, atomGroup: 53, atomRank: 2)
!2810 = !DILocation(line: 911, column: 17, scope: !2647)
!2811 = !DILocation(line: 911, column: 35, scope: !2647, atomGroup: 53, atomRank: 1)
!2812 = !DILocation(line: 912, column: 37, scope: !2647, atomGroup: 54, atomRank: 3)
!2813 = !DILocation(line: 912, column: 37, scope: !2647, atomGroup: 54, atomRank: 2)
!2814 = !DILocation(line: 912, column: 17, scope: !2647)
!2815 = !DILocation(line: 912, column: 35, scope: !2647, atomGroup: 54, atomRank: 1)
!2816 = !DILocation(line: 913, column: 37, scope: !2647, atomGroup: 55, atomRank: 3)
!2817 = !DILocation(line: 913, column: 37, scope: !2647, atomGroup: 55, atomRank: 2)
!2818 = !DILocation(line: 913, column: 17, scope: !2647)
!2819 = !DILocation(line: 913, column: 35, scope: !2647, atomGroup: 55, atomRank: 1)
!2820 = !DILocation(line: 914, column: 37, scope: !2647, atomGroup: 56, atomRank: 2)
!2821 = !DILocation(line: 914, column: 27, scope: !2647)
!2822 = !DILocation(line: 914, column: 29, scope: !2647, atomGroup: 56, atomRank: 1)
!2823 = !DILocation(line: 915, column: 37, scope: !2647, atomGroup: 57, atomRank: 3)
!2824 = !DILocation(line: 915, column: 37, scope: !2647, atomGroup: 57, atomRank: 2)
!2825 = !DILocation(line: 915, column: 17, scope: !2647)
!2826 = !DILocation(line: 915, column: 35, scope: !2647, atomGroup: 57, atomRank: 1)
!2827 = !DILocation(line: 916, column: 37, scope: !2647, atomGroup: 58, atomRank: 3)
!2828 = !DILocation(line: 916, column: 37, scope: !2647, atomGroup: 58, atomRank: 2)
!2829 = !DILocation(line: 916, column: 17, scope: !2647)
!2830 = !DILocation(line: 916, column: 35, scope: !2647, atomGroup: 58, atomRank: 1)
!2831 = !DILocation(line: 917, column: 37, scope: !2647, atomGroup: 59, atomRank: 3)
!2832 = !DILocation(line: 917, column: 37, scope: !2647, atomGroup: 59, atomRank: 2)
!2833 = !DILocation(line: 917, column: 17, scope: !2647)
!2834 = !DILocation(line: 917, column: 35, scope: !2647, atomGroup: 59, atomRank: 1)
!2835 = !DILocation(line: 918, column: 37, scope: !2647, atomGroup: 60, atomRank: 3)
!2836 = !DILocation(line: 918, column: 37, scope: !2647, atomGroup: 60, atomRank: 2)
!2837 = !DILocation(line: 918, column: 17, scope: !2647)
!2838 = !DILocation(line: 918, column: 35, scope: !2647, atomGroup: 60, atomRank: 1)
!2839 = !DILocation(line: 919, column: 37, scope: !2647, atomGroup: 61, atomRank: 2)
!2840 = !DILocation(line: 919, column: 27, scope: !2647)
!2841 = !DILocation(line: 919, column: 29, scope: !2647, atomGroup: 61, atomRank: 1)
!2842 = !DILocation(line: 920, column: 37, scope: !2647, atomGroup: 62, atomRank: 3)
!2843 = !DILocation(line: 920, column: 37, scope: !2647, atomGroup: 62, atomRank: 2)
!2844 = !DILocation(line: 920, column: 17, scope: !2647)
!2845 = !DILocation(line: 920, column: 35, scope: !2647, atomGroup: 62, atomRank: 1)
!2846 = !DILocation(line: 921, column: 37, scope: !2647, atomGroup: 63, atomRank: 3)
!2847 = !DILocation(line: 921, column: 37, scope: !2647, atomGroup: 63, atomRank: 2)
!2848 = !DILocation(line: 921, column: 17, scope: !2647)
!2849 = !DILocation(line: 921, column: 35, scope: !2647, atomGroup: 63, atomRank: 1)
!2850 = !DILocation(line: 922, column: 37, scope: !2647, atomGroup: 64, atomRank: 3)
!2851 = !DILocation(line: 922, column: 37, scope: !2647, atomGroup: 64, atomRank: 2)
!2852 = !DILocation(line: 922, column: 17, scope: !2647)
!2853 = !DILocation(line: 922, column: 35, scope: !2647, atomGroup: 64, atomRank: 1)
!2854 = !DILocation(line: 923, column: 37, scope: !2647, atomGroup: 65, atomRank: 3)
!2855 = !DILocation(line: 923, column: 37, scope: !2647, atomGroup: 65, atomRank: 2)
!2856 = !DILocation(line: 923, column: 17, scope: !2647)
!2857 = !DILocation(line: 923, column: 35, scope: !2647, atomGroup: 65, atomRank: 1)
!2858 = !DILocation(line: 924, column: 37, scope: !2647, atomGroup: 66, atomRank: 2)
!2859 = !DILocation(line: 924, column: 27, scope: !2647)
!2860 = !DILocation(line: 924, column: 29, scope: !2647, atomGroup: 66, atomRank: 1)
!2861 = !DILocation(line: 925, column: 37, scope: !2647, atomGroup: 67, atomRank: 2)
!2862 = !DILocation(line: 925, column: 27, scope: !2647)
!2863 = !DILocation(line: 925, column: 29, scope: !2647, atomGroup: 67, atomRank: 1)
!2864 = !DILocation(line: 926, column: 37, scope: !2647, atomGroup: 68, atomRank: 2)
!2865 = !DILocation(line: 926, column: 27, scope: !2647)
!2866 = !DILocation(line: 926, column: 29, scope: !2647, atomGroup: 68, atomRank: 1)
!2867 = !DILocation(line: 927, column: 37, scope: !2647, atomGroup: 69, atomRank: 2)
!2868 = !DILocation(line: 927, column: 27, scope: !2647)
!2869 = !DILocation(line: 927, column: 29, scope: !2647, atomGroup: 69, atomRank: 1)
!2870 = !DILocation(line: 928, column: 37, scope: !2647, atomGroup: 70, atomRank: 2)
!2871 = !DILocation(line: 928, column: 27, scope: !2647)
!2872 = !DILocation(line: 928, column: 29, scope: !2647, atomGroup: 70, atomRank: 1)
!2873 = !DILocation(line: 929, column: 37, scope: !2647, atomGroup: 71, atomRank: 2)
!2874 = !DILocation(line: 929, column: 27, scope: !2647)
!2875 = !DILocation(line: 929, column: 29, scope: !2647, atomGroup: 71, atomRank: 1)
!2876 = !DILocation(line: 930, column: 37, scope: !2647, atomGroup: 72, atomRank: 2)
!2877 = !DILocation(line: 930, column: 27, scope: !2647)
!2878 = !DILocation(line: 930, column: 29, scope: !2647, atomGroup: 72, atomRank: 1)
!2879 = !DILocation(line: 931, column: 37, scope: !2647, atomGroup: 73, atomRank: 2)
!2880 = !DILocation(line: 931, column: 27, scope: !2647)
!2881 = !DILocation(line: 931, column: 29, scope: !2647, atomGroup: 73, atomRank: 1)
!2882 = !DILocation(line: 932, column: 37, scope: !2647, atomGroup: 74, atomRank: 2)
!2883 = !DILocation(line: 932, column: 27, scope: !2647)
!2884 = !DILocation(line: 932, column: 29, scope: !2647, atomGroup: 74, atomRank: 1)
!2885 = !DILocation(line: 933, column: 42, scope: !2647)
!2886 = !DILocation(line: 933, column: 27, scope: !2647)
!2887 = !DILocation(line: 933, column: 33, scope: !2647)
!2888 = !DILocation(line: 933, column: 33, scope: !2647, atomGroup: 75, atomRank: 2)
!2889 = !DILocation(line: 933, column: 33, scope: !2647, atomGroup: 75, atomRank: 1)
!2890 = !DILocation(line: 934, column: 42, scope: !2647)
!2891 = !DILocation(line: 934, column: 33, scope: !2647)
!2892 = !DILocation(line: 934, column: 33, scope: !2647, atomGroup: 76, atomRank: 2)
!2893 = !DILocation(line: 934, column: 33, scope: !2647, atomGroup: 76, atomRank: 1)
!2894 = !DILocation(line: 935, column: 42, scope: !2647)
!2895 = !DILocation(line: 935, column: 33, scope: !2647)
!2896 = !DILocation(line: 935, column: 33, scope: !2647, atomGroup: 77, atomRank: 2)
!2897 = !DILocation(line: 936, column: 33, scope: !2647, atomGroup: 78, atomRank: 2)
!2898 = !DILocation(line: 936, column: 33, scope: !2647, atomGroup: 78, atomRank: 1)
!2899 = !DILocation(line: 937, column: 42, scope: !2647)
!2900 = !DILocation(line: 937, column: 27, scope: !2647)
!2901 = !DILocation(line: 937, column: 33, scope: !2647)
!2902 = !DILocation(line: 937, column: 33, scope: !2647, atomGroup: 79, atomRank: 2)
!2903 = !DILocation(line: 937, column: 33, scope: !2647, atomGroup: 79, atomRank: 1)
!2904 = !DILocation(line: 938, column: 42, scope: !2647)
!2905 = !DILocation(line: 938, column: 33, scope: !2647)
!2906 = !DILocation(line: 938, column: 33, scope: !2647, atomGroup: 80, atomRank: 2)
!2907 = !DILocation(line: 938, column: 33, scope: !2647, atomGroup: 80, atomRank: 1)
!2908 = !DILocation(line: 939, column: 42, scope: !2647)
!2909 = !DILocation(line: 939, column: 33, scope: !2647)
!2910 = !DILocation(line: 939, column: 33, scope: !2647, atomGroup: 81, atomRank: 2)
!2911 = !DILocation(line: 940, column: 33, scope: !2647, atomGroup: 82, atomRank: 2)
!2912 = !DILocation(line: 940, column: 33, scope: !2647, atomGroup: 82, atomRank: 1)
!2913 = !DILocation(line: 941, column: 42, scope: !2647)
!2914 = !DILocation(line: 941, column: 27, scope: !2647)
!2915 = !DILocation(line: 941, column: 33, scope: !2647)
!2916 = !DILocation(line: 941, column: 33, scope: !2647, atomGroup: 83, atomRank: 2)
!2917 = !DILocation(line: 941, column: 33, scope: !2647, atomGroup: 83, atomRank: 1)
!2918 = !DILocation(line: 942, column: 42, scope: !2647)
!2919 = !DILocation(line: 942, column: 33, scope: !2647)
!2920 = !DILocation(line: 942, column: 33, scope: !2647, atomGroup: 84, atomRank: 2)
!2921 = !DILocation(line: 942, column: 33, scope: !2647, atomGroup: 84, atomRank: 1)
!2922 = !DILocation(line: 943, column: 42, scope: !2647)
!2923 = !DILocation(line: 943, column: 33, scope: !2647)
!2924 = !DILocation(line: 943, column: 33, scope: !2647, atomGroup: 85, atomRank: 2)
!2925 = !DILocation(line: 944, column: 33, scope: !2647, atomGroup: 86, atomRank: 2)
!2926 = !DILocation(line: 944, column: 33, scope: !2647, atomGroup: 86, atomRank: 1)
!2927 = !DILocation(line: 945, column: 42, scope: !2647)
!2928 = !DILocation(line: 945, column: 27, scope: !2647)
!2929 = !DILocation(line: 945, column: 33, scope: !2647)
!2930 = !DILocation(line: 945, column: 33, scope: !2647, atomGroup: 87, atomRank: 2)
!2931 = !DILocation(line: 945, column: 33, scope: !2647, atomGroup: 87, atomRank: 1)
!2932 = !DILocation(line: 946, column: 42, scope: !2647)
!2933 = !DILocation(line: 946, column: 33, scope: !2647)
!2934 = !DILocation(line: 946, column: 33, scope: !2647, atomGroup: 88, atomRank: 2)
!2935 = !DILocation(line: 946, column: 33, scope: !2647, atomGroup: 88, atomRank: 1)
!2936 = !DILocation(line: 947, column: 42, scope: !2647)
!2937 = !DILocation(line: 947, column: 33, scope: !2647)
!2938 = !DILocation(line: 947, column: 33, scope: !2647, atomGroup: 89, atomRank: 2)
!2939 = !DILocation(line: 948, column: 33, scope: !2647, atomGroup: 90, atomRank: 2)
!2940 = !DILocation(line: 948, column: 33, scope: !2647, atomGroup: 90, atomRank: 1)
!2941 = !DILocation(line: 949, column: 33, scope: !2647, atomGroup: 91, atomRank: 2)
!2942 = !DILocation(line: 949, column: 22, scope: !2647)
!2943 = !DILocation(line: 949, column: 27, scope: !2647, atomGroup: 91, atomRank: 1)
!2944 = !DILocation(line: 950, column: 69, scope: !2647)
!2945 = !DILocation(line: 950, column: 66, scope: !2647)
!2946 = !DILocalVariable(name: "p", arg: 1, scope: !2947, file: !139, line: 801, type: !2950)
!2947 = distinct !DISubprogram(name: "EftChain_OtAdd", scope: !139, file: !139, line: 801, type: !2948, scopeLine: 801, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2951, keyInstructions: true)
!2948 = !DISubroutineType(types: !2949)
!2949 = !{null, !2950, !51, !51}
!2950 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!2951 = !{!2946, !2952, !2953, !2954}
!2952 = !DILocalVariable(name: "z", arg: 2, scope: !2947, file: !139, line: 801, type: !51)
!2953 = !DILocalVariable(name: "layer", arg: 3, scope: !2947, file: !139, line: 801, type: !51)
!2954 = !DILocalVariable(name: "e", scope: !2947, file: !139, line: 802, type: !2955)
!2955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2956, size: 32)
!2956 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !171, line: 30, baseType: !2957)
!2957 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !171, line: 27, size: 64, elements: !2958)
!2958 = !{!2959, !2960}
!2959 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !2957, file: !171, line: 28, baseType: !169, size: 32)
!2960 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !2957, file: !171, line: 29, baseType: !169, size: 32, offset: 32)
!2961 = !DILocation(line: 0, scope: !2947, inlinedAt: !2962)
!2962 = distinct !DILocation(line: 950, column: 17, scope: !2647)
!2963 = !DILocation(line: 807, column: 11, scope: !2964, inlinedAt: !2962, atomGroup: 3, atomRank: 2)
!2964 = distinct !DILexicalBlock(scope: !2947, file: !139, line: 807, column: 9)
!2965 = !DILocation(line: 807, column: 11, scope: !2964, inlinedAt: !2962, atomGroup: 3, atomRank: 1)
!2966 = !DILocation(line: 808, column: 14, scope: !2967, inlinedAt: !2962)
!2967 = distinct !DILexicalBlock(scope: !2964, file: !139, line: 807, column: 16)
!2968 = !DILocation(line: 809, column: 5, scope: !2967, inlinedAt: !2962)
!2969 = !DILocation(line: 809, column: 18, scope: !2970, inlinedAt: !2962, atomGroup: 5, atomRank: 2)
!2970 = distinct !DILexicalBlock(scope: !2964, file: !139, line: 809, column: 16)
!2971 = !DILocation(line: 0, scope: !2970, inlinedAt: !2962)
!2972 = !DILocation(line: 809, column: 18, scope: !2970, inlinedAt: !2962, atomGroup: 5, atomRank: 1)
!2973 = !DILocation(line: 810, column: 14, scope: !2974, inlinedAt: !2962)
!2974 = distinct !DILexicalBlock(scope: !2970, file: !139, line: 809, column: 29)
!2975 = !DILocation(line: 811, column: 5, scope: !2974, inlinedAt: !2962)
!2976 = !DILocation(line: 812, column: 14, scope: !2977, inlinedAt: !2962)
!2977 = distinct !DILexicalBlock(scope: !2970, file: !139, line: 811, column: 12)
!2978 = !DILocation(line: 804, column: 15, scope: !2979, inlinedAt: !2962, atomGroup: 1, atomRank: 2)
!2979 = distinct !DILexicalBlock(scope: !2947, file: !139, line: 804, column: 9)
!2980 = !DILocation(line: 804, column: 15, scope: !2979, inlinedAt: !2962, atomGroup: 1, atomRank: 1)
!2981 = !DILocation(line: 0, scope: !2964, inlinedAt: !2962)
!2982 = !DILocation(line: 814, column: 8, scope: !2947, inlinedAt: !2962)
!2983 = !DILocation(line: 814, column: 14, scope: !2947, inlinedAt: !2962)
!2984 = !DILocation(line: 814, column: 19, scope: !2947, inlinedAt: !2962, atomGroup: 8, atomRank: 1)
!2985 = !DILocation(line: 815, column: 13, scope: !2947, inlinedAt: !2962, atomGroup: 9, atomRank: 1)
!2986 = !DILocation(line: 951, column: 13, scope: !2647)
!2987 = !DILocation(line: 845, column: 34, scope: !2652, atomGroup: 5, atomRank: 1)
!2988 = !DILocation(line: 845, column: 5, scope: !2606, atomGroup: 6, atomRank: 1)
!2989 = distinct !{!2989, !2990, !2991}
!2990 = !DILocation(line: 845, column: 5, scope: !2606)
!2991 = !DILocation(line: 953, column: 5, scope: !2606)
!2992 = !DILocation(line: 954, column: 1, scope: !2606)
!2993 = !DILocation(line: 954, column: 1, scope: !2606, atomGroup: 94, atomRank: 1)
!2994 = !DISubprogram(name: "Vec3_Cross", scope: !139, file: !139, line: 48, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2995 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !139, file: !139, line: 61, type: !2996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2996 = !DISubroutineType(types: !2997)
!2997 = !{!51, !251, !284, !51}
!2998 = !DISubprogram(name: "Vec4_ToInt", scope: !139, file: !139, line: 50, type: !2999, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2999 = !DISubroutineType(types: !3000)
!3000 = !{null, !579, !284}
!3001 = distinct !DISubprogram(name: "EftChain_DrawStrandClipped", scope: !139, file: !139, line: 957, type: !2607, scopeLine: 957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3002, keyInstructions: true)
!3002 = !{!3003, !3004, !3005, !3006, !3007, !3008, !3009, !3010, !3011, !3012, !3013, !3014, !3015, !3025, !3026, !3027, !3028, !3029, !3030}
!3003 = !DILocalVariable(name: "w", arg: 1, scope: !3001, file: !139, line: 957, type: !1031)
!3004 = !DILocalVariable(name: "w2", arg: 2, scope: !3001, file: !139, line: 957, type: !1031)
!3005 = !DILocalVariable(name: "ch", arg: 3, scope: !3001, file: !139, line: 957, type: !2087)
!3006 = !DILocalVariable(name: "uv", scope: !3001, file: !139, line: 958, type: !2614)
!3007 = !DILocalVariable(name: "quad", scope: !3001, file: !139, line: 959, type: !2614)
!3008 = !DILocalVariable(name: "prevEnd", scope: !3001, file: !139, line: 960, type: !2617)
!3009 = !DILocalVariable(name: "cam", scope: !3001, file: !139, line: 961, type: !13)
!3010 = !DILocalVariable(name: "side", scope: !3001, file: !139, line: 962, type: !13)
!3011 = !DILocalVariable(name: "toCam", scope: !3001, file: !139, line: 963, type: !13)
!3012 = !DILocalVariable(name: "offA", scope: !3001, file: !139, line: 964, type: !13)
!3013 = !DILocalVariable(name: "offB", scope: !3001, file: !139, line: 965, type: !13)
!3014 = !DILocalVariable(name: "col", scope: !3001, file: !139, line: 966, type: !2614)
!3015 = !DILocalVariable(name: "poly", scope: !3001, file: !139, line: 967, type: !3016)
!3016 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3017, size: 3456, elements: !3023)
!3017 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSClipVtx", file: !139, line: 798, baseType: !3018)
!3018 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSClipVtx", file: !139, line: 794, size: 384, elements: !3019)
!3019 = !{!3020, !3021, !3022}
!3020 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3018, file: !139, line: 795, baseType: !27, size: 128)
!3021 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !3018, file: !139, line: 796, baseType: !27, size: 128, offset: 128)
!3022 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !3018, file: !139, line: 797, baseType: !27, size: 128, offset: 256)
!3023 = !{!3024}
!3024 = !DISubrange(count: 9)
!3025 = !DILocalVariable(name: "p", scope: !3001, file: !139, line: 968, type: !1055)
!3026 = !DILocalVariable(name: "first", scope: !3001, file: !139, line: 969, type: !51)
!3027 = !DILocalVariable(name: "link", scope: !3001, file: !139, line: 970, type: !2160)
!3028 = !DILocalVariable(name: "n", scope: !3001, file: !139, line: 971, type: !118)
!3029 = !DILocalVariable(name: "next", scope: !3001, file: !139, line: 972, type: !118)
!3030 = !DILocalVariable(name: "j", scope: !3001, file: !139, line: 973, type: !51)
!3031 = distinct !DIAssignID()
!3032 = !DILocation(line: 0, scope: !3001)
!3033 = distinct !DIAssignID()
!3034 = distinct !DIAssignID()
!3035 = distinct !DIAssignID()
!3036 = distinct !DIAssignID()
!3037 = distinct !DIAssignID()
!3038 = distinct !DIAssignID()
!3039 = distinct !DIAssignID()
!3040 = distinct !DIAssignID()
!3041 = distinct !DIAssignID()
!3042 = !DILocation(line: 958, column: 5, scope: !3001)
!3043 = !DILocation(line: 958, column: 12, scope: !3001, atomGroup: 1, atomRank: 1)
!3044 = distinct !DIAssignID()
!3045 = !DILocation(line: 959, column: 5, scope: !3001)
!3046 = !DILocation(line: 960, column: 5, scope: !3001)
!3047 = !DILocation(line: 961, column: 5, scope: !3001)
!3048 = !DILocation(line: 962, column: 5, scope: !3001)
!3049 = !DILocation(line: 963, column: 5, scope: !3001)
!3050 = !DILocation(line: 964, column: 5, scope: !3001)
!3051 = !DILocation(line: 965, column: 5, scope: !3001)
!3052 = !DILocation(line: 966, column: 5, scope: !3001)
!3053 = !DILocation(line: 967, column: 5, scope: !3001)
!3054 = !DILocation(line: 976, column: 16, scope: !3001)
!3055 = !DILocation(line: 976, column: 16, scope: !3001, atomGroup: 3, atomRank: 2)
!3056 = !DILocation(line: 977, column: 76, scope: !3001)
!3057 = !DILocation(line: 977, column: 89, scope: !3001)
!3058 = !DILocation(line: 977, column: 49, scope: !3001)
!3059 = !DILocation(line: 977, column: 5, scope: !3001)
!3060 = !DILocation(line: 978, column: 22, scope: !3001, atomGroup: 4, atomRank: 3)
!3061 = !DILocation(line: 978, column: 17, scope: !3001, atomGroup: 4, atomRank: 2)
!3062 = !DILocation(line: 978, column: 28, scope: !3063)
!3063 = distinct !DILexicalBlock(scope: !3001, file: !139, line: 978, column: 5)
!3064 = !DILocation(line: 978, column: 34, scope: !3063, atomGroup: 200, atomRank: 1)
!3065 = !DILocation(line: 978, column: 5, scope: !3001, atomGroup: 201, atomRank: 1)
!3066 = !DILocation(line: 980, column: 19, scope: !3067)
!3067 = distinct !DILexicalBlock(scope: !3063, file: !139, line: 978, column: 57)
!3068 = !DILocation(line: 980, column: 19, scope: !3067, atomGroup: 8, atomRank: 2)
!3069 = !DILocation(line: 981, column: 18, scope: !3070, atomGroup: 9, atomRank: 2)
!3070 = distinct !DILexicalBlock(scope: !3067, file: !139, line: 981, column: 13)
!3071 = !DILocation(line: 981, column: 23, scope: !3070, atomGroup: 9, atomRank: 1)
!3072 = !DILocation(line: 981, column: 30, scope: !3070)
!3073 = !DILocation(line: 981, column: 36, scope: !3070)
!3074 = !DILocation(line: 981, column: 36, scope: !3070, atomGroup: 10, atomRank: 2)
!3075 = !DILocation(line: 981, column: 23, scope: !3070, atomGroup: 10, atomRank: 1)
!3076 = !DILocation(line: 982, column: 90, scope: !3077)
!3077 = distinct !DILexicalBlock(scope: !3070, file: !139, line: 981, column: 42)
!3078 = !DILocation(line: 982, column: 57, scope: !3077)
!3079 = !DILocation(line: 982, column: 129, scope: !3077)
!3080 = !DILocation(line: 982, column: 99, scope: !3077)
!3081 = !DILocation(line: 982, column: 13, scope: !3077)
!3082 = !DILocation(line: 983, column: 13, scope: !3077)
!3083 = !DILocation(line: 984, column: 13, scope: !3077)
!3084 = !DILocation(line: 985, column: 13, scope: !3077)
!3085 = !DILocation(line: 986, column: 17, scope: !3086, atomGroup: 11, atomRank: 2)
!3086 = distinct !DILexicalBlock(scope: !3077, file: !139, line: 986, column: 17)
!3087 = !DILocation(line: 986, column: 17, scope: !3086, atomGroup: 11, atomRank: 1)
!3088 = !DILocation(line: 987, column: 101, scope: !3089)
!3089 = distinct !DILexicalBlock(scope: !3086, file: !139, line: 986, column: 24)
!3090 = !DILocation(line: 987, column: 114, scope: !3089)
!3091 = !DILocation(line: 987, column: 108, scope: !3089)
!3092 = !DILocation(line: 987, column: 17, scope: !3089)
!3093 = !DILocation(line: 988, column: 101, scope: !3089)
!3094 = !DILocation(line: 988, column: 114, scope: !3089)
!3095 = !DILocation(line: 988, column: 108, scope: !3089)
!3096 = !DILocation(line: 988, column: 17, scope: !3089)
!3097 = !DILocation(line: 989, column: 17, scope: !3089)
!3098 = !DILocation(line: 990, column: 17, scope: !3089)
!3099 = !DILocation(line: 991, column: 13, scope: !3089)
!3100 = !DILocation(line: 992, column: 17, scope: !3101)
!3101 = distinct !DILexicalBlock(scope: !3086, file: !139, line: 991, column: 20)
!3102 = !DILocation(line: 993, column: 17, scope: !3101)
!3103 = !DILocation(line: 996, column: 100, scope: !3077)
!3104 = !DILocation(line: 996, column: 113, scope: !3077)
!3105 = !DILocation(line: 996, column: 107, scope: !3077)
!3106 = !DILocation(line: 996, column: 13, scope: !3077)
!3107 = !DILocation(line: 997, column: 100, scope: !3077)
!3108 = !DILocation(line: 997, column: 113, scope: !3077)
!3109 = !DILocation(line: 997, column: 107, scope: !3077)
!3110 = !DILocation(line: 997, column: 13, scope: !3077)
!3111 = !DILocation(line: 998, column: 13, scope: !3077)
!3112 = !DILocation(line: 999, column: 13, scope: !3077)
!3113 = !DILocation(line: 1000, column: 13, scope: !3077)
!3114 = !DILocation(line: 1001, column: 13, scope: !3077)
!3115 = !DILocation(line: 1002, column: 90, scope: !3077)
!3116 = !DILocation(line: 1002, column: 60, scope: !3077)
!3117 = !DILocation(line: 1002, column: 13, scope: !3077)
!3118 = !DILocation(line: 1003, column: 13, scope: !3077)
!3119 = !DILocation(line: 1004, column: 93, scope: !3077)
!3120 = !DILocation(line: 1004, column: 60, scope: !3077)
!3121 = !DILocation(line: 1004, column: 13, scope: !3077)
!3122 = !DILocation(line: 1005, column: 13, scope: !3077)
!3123 = !DILocation(line: 1007, column: 17, scope: !3124)
!3124 = distinct !DILexicalBlock(scope: !3125, file: !139, line: 1006, column: 37)
!3125 = distinct !DILexicalBlock(scope: !3077, file: !139, line: 1006, column: 13)
!3126 = !DILocation(line: 1008, column: 17, scope: !3124)
!3127 = !DILocation(line: 1009, column: 17, scope: !3124)
!3128 = !DILocation(line: 1010, column: 49, scope: !3124)
!3129 = !DILocation(line: 1010, column: 46, scope: !3124)
!3130 = !DILocation(line: 1010, column: 67, scope: !3124)
!3131 = !DILocation(line: 1010, column: 73, scope: !3124)
!3132 = !DILocation(line: 1010, column: 79, scope: !3124)
!3133 = !DILocation(line: 1010, column: 91, scope: !3124)
!3134 = !DILocation(line: 1010, column: 17, scope: !3124)
!3135 = !DILocation(line: 978, column: 34, scope: !3063, atomGroup: 5, atomRank: 1)
!3136 = !DILocation(line: 978, column: 5, scope: !3001, atomGroup: 6, atomRank: 1)
!3137 = distinct !{!3137, !3138, !3139}
!3138 = !DILocation(line: 978, column: 5, scope: !3001)
!3139 = !DILocation(line: 1013, column: 5, scope: !3001)
!3140 = !DILocation(line: 1014, column: 1, scope: !3001)
!3141 = !DILocation(line: 1014, column: 1, scope: !3001, atomGroup: 20, atomRank: 1)
!3142 = !DISubprogram(name: "ClipVtx_Set", scope: !139, file: !139, line: 62, type: !3143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3143 = !DISubroutineType(types: !3144)
!3144 = !{null, !251, !284, !284, !284}
!3145 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !139, file: !139, line: 63, type: !3146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3146 = !DISubroutineType(types: !3147)
!3147 = !{null, !251, !51, !51, !51, !51, !51, !65, !20}
!3148 = distinct !DISubprogram(name: "EftChain_StartStrand", scope: !139, file: !139, line: 1019, type: !3149, scopeLine: 1019, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3151, keyInstructions: true)
!3149 = !DISubroutineType(types: !3150)
!3150 = !{!51, !389, !2087}
!3151 = !{!3152, !3153, !3154, !3155, !3156, !3157, !3158, !3159, !3160, !3161, !3164}
!3152 = !DILocalVariable(name: "task", arg: 1, scope: !3148, file: !139, line: 1019, type: !389)
!3153 = !DILocalVariable(name: "ch", arg: 2, scope: !3148, file: !139, line: 1019, type: !2087)
!3154 = !DILocalVariable(name: "w", scope: !3148, file: !139, line: 1020, type: !2191)
!3155 = !DILocalVariable(name: "p", scope: !3148, file: !139, line: 1021, type: !1055)
!3156 = !DILocalVariable(name: "key", scope: !3148, file: !139, line: 1022, type: !1580)
!3157 = !DILocalVariable(name: "r", scope: !3148, file: !139, line: 1023, type: !20)
!3158 = !DILocalVariable(name: "life", scope: !3148, file: !139, line: 1024, type: !20)
!3159 = !DILocalVariable(name: "cx", scope: !3148, file: !139, line: 1025, type: !20)
!3160 = !DILocalVariable(name: "cy", scope: !3148, file: !139, line: 1026, type: !20)
!3161 = !DILocalVariable(name: "a", scope: !3162, file: !139, line: 1062, type: !20)
!3162 = distinct !DILexicalBlock(scope: !3163, file: !139, line: 1061, column: 23)
!3163 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1061, column: 9)
!3164 = !DILocalVariable(name: "b", scope: !3162, file: !139, line: 1063, type: !20)
!3165 = !DILocation(line: 0, scope: !3148)
!3166 = !DILocation(line: 1020, column: 39, scope: !3148)
!3167 = !DILocation(line: 1020, column: 39, scope: !3148, atomGroup: 1, atomRank: 2)
!3168 = !DILocation(line: 1021, column: 45, scope: !3148)
!3169 = !DILocation(line: 1021, column: 45, scope: !3148, atomGroup: 2, atomRank: 2)
!3170 = !DILocation(line: 1022, column: 42, scope: !3148, atomGroup: 3, atomRank: 2)
!3171 = !DILocation(line: 1028, column: 9, scope: !3148)
!3172 = !DILocation(line: 1028, column: 14, scope: !3148, atomGroup: 4, atomRank: 1)
!3173 = !DILocation(line: 1029, column: 32, scope: !3148)
!3174 = !DILocation(line: 0, scope: !2084, inlinedAt: !3175)
!3175 = distinct !DILocation(line: 1029, column: 5, scope: !3148)
!3176 = !DILocation(line: 562, column: 15, scope: !2084, inlinedAt: !3175)
!3177 = !DILocation(line: 562, column: 26, scope: !2084, inlinedAt: !3175)
!3178 = !DILocation(line: 562, column: 26, scope: !2084, inlinedAt: !3175, atomGroup: 4, atomRank: 2)
!3179 = !DILocation(line: 565, column: 5, scope: !2084, inlinedAt: !3175, atomGroup: 160, atomRank: 1)
!3180 = !DILocation(line: 566, column: 79, scope: !2102, inlinedAt: !3175)
!3181 = !DILocation(line: 566, column: 51, scope: !2102, inlinedAt: !3175)
!3182 = !DILocation(line: 566, column: 90, scope: !2102, inlinedAt: !3175)
!3183 = !DILocation(line: 566, column: 74, scope: !2102, inlinedAt: !3175)
!3184 = !DILocation(line: 566, column: 72, scope: !2102, inlinedAt: !3175, atomGroup: 7, atomRank: 4)
!3185 = !DILocation(line: 566, column: 16, scope: !2102, inlinedAt: !3175, atomGroup: 7, atomRank: 2)
!3186 = !DILocation(line: 567, column: 19, scope: !2110, inlinedAt: !3175)
!3187 = !DILocation(line: 567, column: 25, scope: !2110, inlinedAt: !3175, atomGroup: 8, atomRank: 2)
!3188 = !DILocation(line: 567, column: 25, scope: !2110, inlinedAt: !3175, atomGroup: 8, atomRank: 1)
!3189 = !DILocation(line: 584, column: 12, scope: !2102, inlinedAt: !3175, atomGroup: 19, atomRank: 2)
!3190 = !DILocation(line: 568, column: 20, scope: !2115, inlinedAt: !3175)
!3191 = !DILocation(line: 568, column: 13, scope: !2115, inlinedAt: !3175)
!3192 = !DILocation(line: 569, column: 22, scope: !2118, inlinedAt: !3175, atomGroup: 9, atomRank: 2)
!3193 = !DILocation(line: 569, column: 22, scope: !2118, inlinedAt: !3175, atomGroup: 9, atomRank: 1)
!3194 = !DILocation(line: 570, column: 26, scope: !2121, inlinedAt: !3175, atomGroup: 10, atomRank: 1)
!3195 = !DILocation(line: 571, column: 13, scope: !2121, inlinedAt: !3175)
!3196 = !DILocation(line: 572, column: 23, scope: !2124, inlinedAt: !3175)
!3197 = !DILocation(line: 572, column: 28, scope: !2124, inlinedAt: !3175, atomGroup: 11, atomRank: 1)
!3198 = !DILocation(line: 574, column: 37, scope: !2115, inlinedAt: !3175, atomGroup: 12, atomRank: 2)
!3199 = !DILocation(line: 574, column: 13, scope: !2115, inlinedAt: !3175)
!3200 = !DILocation(line: 574, column: 24, scope: !2115, inlinedAt: !3175)
!3201 = !DILocation(line: 574, column: 31, scope: !2115, inlinedAt: !3175, atomGroup: 12, atomRank: 1)
!3202 = !DILocation(line: 576, column: 17, scope: !2131, inlinedAt: !3175)
!3203 = !DILocation(line: 576, column: 28, scope: !2131, inlinedAt: !3175)
!3204 = !DILocation(line: 576, column: 35, scope: !2131, inlinedAt: !3175, atomGroup: 14, atomRank: 2)
!3205 = !DILocation(line: 576, column: 35, scope: !2131, inlinedAt: !3175, atomGroup: 14, atomRank: 1)
!3206 = !DILocation(line: 577, column: 35, scope: !2136, inlinedAt: !3175, atomGroup: 15, atomRank: 1)
!3207 = !DILocation(line: 578, column: 13, scope: !2136, inlinedAt: !3175)
!3208 = !DILocation(line: 579, column: 14, scope: !2115, inlinedAt: !3175, atomGroup: 16, atomRank: 2)
!3209 = !DILocation(line: 580, column: 19, scope: !2140, inlinedAt: !3175, atomGroup: 17, atomRank: 2)
!3210 = !DILocation(line: 580, column: 19, scope: !2140, inlinedAt: !3175, atomGroup: 17, atomRank: 1)
!3211 = !DILocation(line: 585, column: 17, scope: !2143, inlinedAt: !3175, atomGroup: 20, atomRank: 2)
!3212 = !DILocation(line: 585, column: 17, scope: !2143, inlinedAt: !3175, atomGroup: 20, atomRank: 1)
!3213 = !DILocation(line: 565, column: 30, scope: !2103, inlinedAt: !3175, atomGroup: 22, atomRank: 2)
!3214 = !DILocation(line: 565, column: 18, scope: !2103, inlinedAt: !3175, atomGroup: 5, atomRank: 1)
!3215 = !DILocation(line: 565, column: 5, scope: !2084, inlinedAt: !3175, atomGroup: 6, atomRank: 1)
!3216 = distinct !{!3216, !3217, !3218}
!3217 = !DILocation(line: 565, column: 5, scope: !2084, inlinedAt: !3175)
!3218 = !DILocation(line: 588, column: 5, scope: !2084, inlinedAt: !3175)
!3219 = !DILocation(line: 589, column: 9, scope: !2084, inlinedAt: !3175)
!3220 = !DILocation(line: 589, column: 15, scope: !2084, inlinedAt: !3175, atomGroup: 24, atomRank: 1)
!3221 = !DILocation(line: 1030, column: 19, scope: !3222, atomGroup: 5, atomRank: 2)
!3222 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1030, column: 9)
!3223 = !DILocation(line: 1030, column: 19, scope: !3222, atomGroup: 5, atomRank: 1)
!3224 = !DILocation(line: 0, scope: !2154, inlinedAt: !3225)
!3225 = distinct !DILocation(line: 1031, column: 9, scope: !3226)
!3226 = distinct !DILexicalBlock(scope: !3222, file: !139, line: 1030, column: 24)
!3227 = !DILocation(line: 595, column: 57, scope: !2154, inlinedAt: !3225, atomGroup: 1, atomRank: 2)
!3228 = !DILocation(line: 598, column: 12, scope: !2154, inlinedAt: !3225)
!3229 = !DILocation(line: 598, column: 18, scope: !2154, inlinedAt: !3225, atomGroup: 161, atomRank: 1)
!3230 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !3225, atomGroup: 162, atomRank: 1)
!3231 = !DILocation(line: 600, column: 23, scope: !2169, inlinedAt: !3225, atomGroup: 5, atomRank: 2)
!3232 = !DILocation(line: 601, column: 15, scope: !2169, inlinedAt: !3225)
!3233 = !DILocation(line: 601, column: 21, scope: !2169, inlinedAt: !3225, atomGroup: 6, atomRank: 1)
!3234 = !DILocation(line: 598, column: 18, scope: !2154, inlinedAt: !3225, atomGroup: 2, atomRank: 1)
!3235 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !3225, atomGroup: 3, atomRank: 1)
!3236 = distinct !{!3236, !3237, !3238}
!3237 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !3225)
!3238 = !DILocation(line: 602, column: 5, scope: !2154, inlinedAt: !3225)
!3239 = !DILocation(line: 603, column: 14, scope: !2154, inlinedAt: !3225, atomGroup: 7, atomRank: 1)
!3240 = !DILocation(line: 1032, column: 9, scope: !3226, atomGroup: 6, atomRank: 1)
!3241 = !DILocation(line: 1034, column: 9, scope: !3148)
!3242 = !DILocation(line: 1034, column: 15, scope: !3148)
!3243 = !DILocation(line: 1034, column: 15, scope: !3148, atomGroup: 7, atomRank: 2)
!3244 = !DILocation(line: 1034, column: 15, scope: !3148, atomGroup: 7, atomRank: 1)
!3245 = !DILocation(line: 1035, column: 17, scope: !3148)
!3246 = !DILocation(line: 1035, column: 33, scope: !3148)
!3247 = !DILocation(line: 1035, column: 51, scope: !3148)
!3248 = !DILocation(line: 1035, column: 46, scope: !3148)
!3249 = !DILocation(line: 1035, column: 63, scope: !3148)
!3250 = !DILocation(line: 1035, column: 43, scope: !3148)
!3251 = !DILocation(line: 1035, column: 26, scope: !3148, atomGroup: 8, atomRank: 2)
!3252 = !DILocation(line: 1036, column: 9, scope: !3148)
!3253 = !DILocation(line: 1036, column: 14, scope: !3148, atomGroup: 9, atomRank: 1)
!3254 = !DILocation(line: 1037, column: 9, scope: !3148)
!3255 = !DILocation(line: 1037, column: 14, scope: !3148, atomGroup: 10, atomRank: 1)
!3256 = !DILocation(line: 1038, column: 27, scope: !3148)
!3257 = !DILocation(line: 1038, column: 20, scope: !3148, atomGroup: 11, atomRank: 2)
!3258 = !DILocation(line: 1038, column: 9, scope: !3148)
!3259 = !DILocation(line: 1038, column: 13, scope: !3148, atomGroup: 11, atomRank: 1)
!3260 = !DILocation(line: 1039, column: 29, scope: !3148)
!3261 = !DILocation(line: 1039, column: 22, scope: !3148, atomGroup: 12, atomRank: 2)
!3262 = !DILocation(line: 1039, column: 9, scope: !3148)
!3263 = !DILocation(line: 1039, column: 15, scope: !3148, atomGroup: 12, atomRank: 1)
!3264 = !DILocation(line: 1040, column: 30, scope: !3148)
!3265 = !DILocation(line: 1040, column: 23, scope: !3148, atomGroup: 13, atomRank: 2)
!3266 = !DILocation(line: 1040, column: 9, scope: !3148)
!3267 = !DILocation(line: 1040, column: 16, scope: !3148, atomGroup: 13, atomRank: 1)
!3268 = !DILocation(line: 1041, column: 14, scope: !3269)
!3269 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1041, column: 9)
!3270 = !DILocation(line: 1041, column: 25, scope: !3269, atomGroup: 14, atomRank: 2)
!3271 = !DILocation(line: 1041, column: 25, scope: !3269, atomGroup: 14, atomRank: 1)
!3272 = !DILocation(line: 1042, column: 19, scope: !3273)
!3273 = distinct !DILexicalBlock(scope: !3269, file: !139, line: 1041, column: 38)
!3274 = !DILocation(line: 1042, column: 19, scope: !3273, atomGroup: 15, atomRank: 2)
!3275 = !DILocation(line: 1042, column: 19, scope: !3273, atomGroup: 15, atomRank: 1)
!3276 = !DILocation(line: 1043, column: 5, scope: !3273)
!3277 = !DILocation(line: 1044, column: 22, scope: !3278)
!3278 = distinct !DILexicalBlock(scope: !3269, file: !139, line: 1043, column: 12)
!3279 = !DILocation(line: 1044, column: 13, scope: !3278)
!3280 = !DILocation(line: 1044, column: 28, scope: !3278, atomGroup: 16, atomRank: 2)
!3281 = !DILocation(line: 1045, column: 29, scope: !3278, atomGroup: 17, atomRank: 2)
!3282 = !DILocation(line: 1045, column: 13, scope: !3278)
!3283 = !DILocation(line: 1045, column: 22, scope: !3278, atomGroup: 17, atomRank: 1)
!3284 = !DILocation(line: 1047, column: 9, scope: !3148)
!3285 = !DILocation(line: 1047, column: 15, scope: !3148, atomGroup: 18, atomRank: 1)
!3286 = !DILocation(line: 1048, column: 9, scope: !3148)
!3287 = !DILocation(line: 1048, column: 15, scope: !3148, atomGroup: 19, atomRank: 1)
!3288 = !DILocation(line: 1049, column: 15, scope: !3148)
!3289 = !DILocation(line: 1049, column: 10, scope: !3148)
!3290 = !DILocation(line: 1049, column: 27, scope: !3148, atomGroup: 20, atomRank: 2)
!3291 = !DILocation(line: 1050, column: 31, scope: !3148)
!3292 = !DILocation(line: 1050, column: 40, scope: !3148)
!3293 = !DILocation(line: 1050, column: 49, scope: !3148)
!3294 = !DILocation(line: 1050, column: 51, scope: !3148)
!3295 = !DILocation(line: 1050, column: 33, scope: !3148, atomGroup: 21, atomRank: 2)
!3296 = !DILocation(line: 1050, column: 9, scope: !3148)
!3297 = !DILocation(line: 1050, column: 16, scope: !3148, atomGroup: 21, atomRank: 1)
!3298 = !DILocation(line: 1051, column: 31, scope: !3148)
!3299 = !DILocation(line: 1051, column: 49, scope: !3148)
!3300 = !DILocation(line: 1051, column: 51, scope: !3148)
!3301 = !DILocation(line: 1051, column: 33, scope: !3148, atomGroup: 22, atomRank: 2)
!3302 = !DILocation(line: 1051, column: 14, scope: !3148)
!3303 = !DILocation(line: 1051, column: 16, scope: !3148, atomGroup: 22, atomRank: 1)
!3304 = !DILocation(line: 1052, column: 31, scope: !3148)
!3305 = !DILocation(line: 1052, column: 49, scope: !3148)
!3306 = !DILocation(line: 1052, column: 51, scope: !3148)
!3307 = !DILocation(line: 1052, column: 33, scope: !3148, atomGroup: 23, atomRank: 2)
!3308 = !DILocation(line: 1052, column: 14, scope: !3148)
!3309 = !DILocation(line: 1052, column: 16, scope: !3148, atomGroup: 23, atomRank: 1)
!3310 = !DILocation(line: 1053, column: 31, scope: !3148)
!3311 = !DILocation(line: 1053, column: 49, scope: !3148)
!3312 = !DILocation(line: 1053, column: 51, scope: !3148)
!3313 = !DILocation(line: 1053, column: 33, scope: !3148, atomGroup: 24, atomRank: 2)
!3314 = !DILocation(line: 1053, column: 14, scope: !3148)
!3315 = !DILocation(line: 1053, column: 16, scope: !3148, atomGroup: 24, atomRank: 1)
!3316 = !DILocation(line: 1054, column: 15, scope: !3148)
!3317 = !DILocation(line: 1054, column: 10, scope: !3148)
!3318 = !DILocation(line: 1054, column: 27, scope: !3148, atomGroup: 25, atomRank: 2)
!3319 = !DILocation(line: 1055, column: 23, scope: !3148)
!3320 = !DILocation(line: 1055, column: 32, scope: !3148)
!3321 = !DILocation(line: 1055, column: 41, scope: !3148)
!3322 = !DILocation(line: 1055, column: 51, scope: !3148)
!3323 = !DILocation(line: 1055, column: 53, scope: !3148)
!3324 = !DILocation(line: 1055, column: 34, scope: !3148, atomGroup: 26, atomRank: 2)
!3325 = !DILocation(line: 1055, column: 9, scope: !3148)
!3326 = !DILocation(line: 1055, column: 16, scope: !3148, atomGroup: 26, atomRank: 1)
!3327 = !DILocation(line: 1056, column: 32, scope: !3148)
!3328 = !DILocation(line: 1056, column: 51, scope: !3148)
!3329 = !DILocation(line: 1056, column: 53, scope: !3148)
!3330 = !DILocation(line: 1056, column: 34, scope: !3148, atomGroup: 27, atomRank: 2)
!3331 = !DILocation(line: 1056, column: 14, scope: !3148)
!3332 = !DILocation(line: 1056, column: 16, scope: !3148, atomGroup: 27, atomRank: 1)
!3333 = !DILocation(line: 1057, column: 32, scope: !3148)
!3334 = !DILocation(line: 1057, column: 51, scope: !3148)
!3335 = !DILocation(line: 1057, column: 53, scope: !3148)
!3336 = !DILocation(line: 1057, column: 34, scope: !3148, atomGroup: 28, atomRank: 2)
!3337 = !DILocation(line: 1057, column: 14, scope: !3148)
!3338 = !DILocation(line: 1057, column: 16, scope: !3148, atomGroup: 28, atomRank: 1)
!3339 = !DILocation(line: 1058, column: 32, scope: !3148)
!3340 = !DILocation(line: 1058, column: 51, scope: !3148)
!3341 = !DILocation(line: 1058, column: 53, scope: !3148)
!3342 = !DILocation(line: 1058, column: 34, scope: !3148, atomGroup: 29, atomRank: 2)
!3343 = !DILocation(line: 1058, column: 14, scope: !3148)
!3344 = !DILocation(line: 1058, column: 16, scope: !3148, atomGroup: 29, atomRank: 1)
!3345 = !DILocation(line: 1059, column: 5, scope: !3148)
!3346 = !DILocation(line: 1060, column: 46, scope: !3148)
!3347 = !DILocation(line: 1060, column: 5, scope: !3148)
!3348 = !DILocation(line: 1061, column: 12, scope: !3163)
!3349 = !DILocation(line: 1061, column: 17, scope: !3163, atomGroup: 30, atomRank: 2)
!3350 = !DILocation(line: 1061, column: 17, scope: !3163, atomGroup: 30, atomRank: 1)
!3351 = !DILocation(line: 1065, column: 18, scope: !3162)
!3352 = !DILocation(line: 1065, column: 29, scope: !3162)
!3353 = !DILocation(line: 1065, column: 41, scope: !3162)
!3354 = !DILocation(line: 1065, column: 36, scope: !3162)
!3355 = !DILocation(line: 1065, column: 53, scope: !3162)
!3356 = !DILocation(line: 1065, column: 33, scope: !3162)
!3357 = !DILocation(line: 1065, column: 22, scope: !3162, atomGroup: 31, atomRank: 2)
!3358 = !DILocation(line: 0, scope: !3162)
!3359 = !DILocation(line: 1066, column: 18, scope: !3162)
!3360 = !DILocation(line: 1066, column: 29, scope: !3162)
!3361 = !DILocation(line: 1066, column: 41, scope: !3162)
!3362 = !DILocation(line: 1066, column: 36, scope: !3162)
!3363 = !DILocation(line: 1066, column: 53, scope: !3162)
!3364 = !DILocation(line: 1066, column: 33, scope: !3162)
!3365 = !DILocation(line: 1066, column: 22, scope: !3162, atomGroup: 32, atomRank: 2)
!3366 = !DILocation(line: 1067, column: 13, scope: !3162)
!3367 = !DILocation(line: 1067, column: 18, scope: !3162, atomGroup: 33, atomRank: 1)
!3368 = !DILocation(line: 1068, column: 20, scope: !3162, atomGroup: 34, atomRank: 2)
!3369 = !DILocation(line: 1068, column: 18, scope: !3162, atomGroup: 34, atomRank: 1)
!3370 = !DILocation(line: 1069, column: 13, scope: !3162)
!3371 = !DILocation(line: 1069, column: 18, scope: !3162, atomGroup: 35, atomRank: 1)
!3372 = !DILocation(line: 1070, column: 23, scope: !3162)
!3373 = !DILocation(line: 1070, column: 23, scope: !3162, atomGroup: 36, atomRank: 2)
!3374 = !DILocation(line: 1070, column: 13, scope: !3162)
!3375 = !DILocation(line: 1070, column: 18, scope: !3162, atomGroup: 36, atomRank: 1)
!3376 = !DILocation(line: 1071, column: 17, scope: !3162, atomGroup: 37, atomRank: 2)
!3377 = !DILocation(line: 1071, column: 17, scope: !3162, atomGroup: 37, atomRank: 1)
!3378 = !DILocation(line: 1072, column: 19, scope: !3162, atomGroup: 38, atomRank: 2)
!3379 = !DILocation(line: 1072, column: 17, scope: !3162, atomGroup: 38, atomRank: 1)
!3380 = !DILocation(line: 1073, column: 5, scope: !3162)
!3381 = !DILocation(line: 1074, column: 23, scope: !3382)
!3382 = distinct !DILexicalBlock(scope: !3163, file: !139, line: 1073, column: 12)
!3383 = !DILocation(line: 1074, column: 31, scope: !3382)
!3384 = !DILocation(line: 1074, column: 20, scope: !3382)
!3385 = !DILocation(line: 1074, column: 20, scope: !3382, atomGroup: 39, atomRank: 2)
!3386 = !DILocation(line: 1074, column: 13, scope: !3382)
!3387 = !DILocation(line: 1074, column: 18, scope: !3382, atomGroup: 39, atomRank: 1)
!3388 = !DILocation(line: 1075, column: 23, scope: !3382)
!3389 = !DILocation(line: 1075, column: 31, scope: !3382)
!3390 = !DILocation(line: 1075, column: 20, scope: !3382)
!3391 = !DILocation(line: 1075, column: 20, scope: !3382, atomGroup: 40, atomRank: 2)
!3392 = !DILocation(line: 1075, column: 13, scope: !3382)
!3393 = !DILocation(line: 1075, column: 18, scope: !3382, atomGroup: 40, atomRank: 1)
!3394 = !DILocation(line: 1076, column: 23, scope: !3382)
!3395 = !DILocation(line: 1076, column: 23, scope: !3382, atomGroup: 41, atomRank: 2)
!3396 = !DILocation(line: 1076, column: 13, scope: !3382)
!3397 = !DILocation(line: 1076, column: 18, scope: !3382, atomGroup: 41, atomRank: 1)
!3398 = !DILocation(line: 1078, column: 14, scope: !3399)
!3399 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1078, column: 9)
!3400 = !DILocation(line: 1078, column: 19, scope: !3399)
!3401 = !DILocation(line: 1078, column: 19, scope: !3399, atomGroup: 42, atomRank: 2)
!3402 = !DILocation(line: 0, scope: !3399)
!3403 = !DILocation(line: 1078, column: 9, scope: !3399, atomGroup: 42, atomRank: 1)
!3404 = !DILocation(line: 1079, column: 13, scope: !3405)
!3405 = distinct !DILexicalBlock(scope: !3399, file: !139, line: 1078, column: 25)
!3406 = !DILocation(line: 1079, column: 19, scope: !3405, atomGroup: 43, atomRank: 1)
!3407 = !DILocation(line: 1080, column: 26, scope: !3405)
!3408 = !DILocation(line: 1080, column: 43, scope: !3405)
!3409 = !DILocation(line: 1080, column: 62, scope: !3405)
!3410 = !DILocation(line: 1080, column: 57, scope: !3405)
!3411 = !DILocation(line: 1080, column: 74, scope: !3405)
!3412 = !DILocation(line: 1080, column: 54, scope: !3405)
!3413 = !DILocation(line: 1080, column: 36, scope: !3405, atomGroup: 44, atomRank: 2)
!3414 = !DILocation(line: 1081, column: 5, scope: !3405)
!3415 = !DILocation(line: 1082, column: 21, scope: !3416, atomGroup: 45, atomRank: 2)
!3416 = distinct !DILexicalBlock(scope: !3399, file: !139, line: 1081, column: 12)
!3417 = !DILocation(line: 1082, column: 13, scope: !3416)
!3418 = !DILocation(line: 1082, column: 19, scope: !3416, atomGroup: 45, atomRank: 1)
!3419 = !DILocation(line: 1083, column: 28, scope: !3416)
!3420 = !DILocation(line: 1083, column: 45, scope: !3416)
!3421 = !DILocation(line: 1083, column: 64, scope: !3416)
!3422 = !DILocation(line: 1083, column: 59, scope: !3416)
!3423 = !DILocation(line: 1083, column: 76, scope: !3416)
!3424 = !DILocation(line: 1083, column: 56, scope: !3416)
!3425 = !DILocation(line: 1083, column: 38, scope: !3416)
!3426 = !DILocation(line: 1083, column: 21, scope: !3416, atomGroup: 46, atomRank: 2)
!3427 = !DILocation(line: 1085, column: 5, scope: !3148)
!3428 = !DILocation(line: 1086, column: 15, scope: !3148)
!3429 = !DILocation(line: 1086, column: 33, scope: !3148)
!3430 = !DILocation(line: 1086, column: 53, scope: !3148)
!3431 = !DILocation(line: 1086, column: 48, scope: !3148)
!3432 = !DILocation(line: 1086, column: 65, scope: !3148)
!3433 = !DILocation(line: 1086, column: 45, scope: !3148)
!3434 = !DILocation(line: 1086, column: 26, scope: !3148, atomGroup: 47, atomRank: 2)
!3435 = !DILocation(line: 1087, column: 15, scope: !3148)
!3436 = !DILocation(line: 1087, column: 33, scope: !3148)
!3437 = !DILocation(line: 1087, column: 53, scope: !3148)
!3438 = !DILocation(line: 1087, column: 48, scope: !3148)
!3439 = !DILocation(line: 1087, column: 65, scope: !3148)
!3440 = !DILocation(line: 1087, column: 45, scope: !3148)
!3441 = !DILocation(line: 1087, column: 26, scope: !3148, atomGroup: 48, atomRank: 2)
!3442 = !DILocation(line: 1088, column: 14, scope: !3443)
!3443 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1088, column: 9)
!3444 = !DILocation(line: 1088, column: 19, scope: !3443)
!3445 = !DILocation(line: 1088, column: 19, scope: !3443, atomGroup: 49, atomRank: 2)
!3446 = !DILocation(line: 1088, column: 9, scope: !3443, atomGroup: 49, atomRank: 1)
!3447 = !DILocation(line: 0, scope: !3443)
!3448 = !DILocation(line: 1095, column: 14, scope: !3148)
!3449 = !DILocation(line: 1095, column: 30, scope: !3148)
!3450 = !DILocation(line: 1095, column: 48, scope: !3148)
!3451 = !DILocation(line: 1095, column: 43, scope: !3148)
!3452 = !DILocation(line: 1095, column: 60, scope: !3148)
!3453 = !DILocation(line: 1095, column: 40, scope: !3148)
!3454 = !DILocation(line: 1095, column: 23, scope: !3148, atomGroup: 54, atomRank: 2)
!3455 = !DILocation(line: 1096, column: 16, scope: !3148)
!3456 = !DILocation(line: 1096, column: 16, scope: !3148, atomGroup: 55, atomRank: 2)
!3457 = !DILocation(line: 1096, column: 16, scope: !3148, atomGroup: 55, atomRank: 1)
!3458 = !DILocation(line: 1097, column: 16, scope: !3148)
!3459 = !DILocation(line: 1097, column: 16, scope: !3148, atomGroup: 56, atomRank: 2)
!3460 = !DILocation(line: 1097, column: 16, scope: !3148, atomGroup: 56, atomRank: 1)
!3461 = !DILocation(line: 1098, column: 47, scope: !3148)
!3462 = !DILocation(line: 1098, column: 5, scope: !3148)
!3463 = !DILocation(line: 1099, column: 16, scope: !3148)
!3464 = !DILocation(line: 1099, column: 16, scope: !3148, atomGroup: 57, atomRank: 3)
!3465 = !DILocation(line: 1099, column: 5, scope: !3148, atomGroup: 57, atomRank: 1)
!3466 = !DILocation(line: 1104, column: 15, scope: !3467)
!3467 = distinct !DILexicalBlock(scope: !3468, file: !139, line: 1104, column: 13)
!3468 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1099, column: 28)
!3469 = !DILocation(line: 1104, column: 27, scope: !3467)
!3470 = !DILocation(line: 1104, column: 27, scope: !3467, atomGroup: 60, atomRank: 2)
!3471 = !DILocation(line: 1104, column: 13, scope: !3467, atomGroup: 60, atomRank: 1)
!3472 = !DILocation(line: 0, scope: !3468)
!3473 = !DILocation(line: 1111, column: 23, scope: !3148)
!3474 = !DILocation(line: 1111, column: 23, scope: !3148, atomGroup: 63, atomRank: 2)
!3475 = !DILocation(line: 1111, column: 9, scope: !3148)
!3476 = !DILocation(line: 1111, column: 16, scope: !3148, atomGroup: 63, atomRank: 1)
!3477 = !DILocation(line: 1112, column: 20, scope: !3478, atomGroup: 64, atomRank: 2)
!3478 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1112, column: 9)
!3479 = !DILocation(line: 1112, column: 20, scope: !3478, atomGroup: 64, atomRank: 1)
!3480 = !DILocation(line: 1113, column: 19, scope: !3481)
!3481 = distinct !DILexicalBlock(scope: !3478, file: !139, line: 1112, column: 31)
!3482 = !DILocation(line: 1113, column: 19, scope: !3481, atomGroup: 65, atomRank: 2)
!3483 = !DILocation(line: 1113, column: 19, scope: !3481, atomGroup: 65, atomRank: 1)
!3484 = !DILocation(line: 1114, column: 5, scope: !3481)
!3485 = !DILocation(line: 1115, column: 24, scope: !3148, atomGroup: 66, atomRank: 2)
!3486 = !DILocation(line: 1115, column: 9, scope: !3148)
!3487 = !DILocation(line: 1115, column: 17, scope: !3148, atomGroup: 66, atomRank: 1)
!3488 = !DILocation(line: 1116, column: 21, scope: !3489, atomGroup: 67, atomRank: 2)
!3489 = distinct !DILexicalBlock(scope: !3148, file: !139, line: 1116, column: 9)
!3490 = !DILocation(line: 1116, column: 21, scope: !3489, atomGroup: 67, atomRank: 1)
!3491 = !DILocation(line: 1117, column: 19, scope: !3492)
!3492 = distinct !DILexicalBlock(scope: !3489, file: !139, line: 1116, column: 32)
!3493 = !DILocation(line: 1117, column: 19, scope: !3492, atomGroup: 68, atomRank: 2)
!3494 = !DILocation(line: 1117, column: 19, scope: !3492, atomGroup: 68, atomRank: 1)
!3495 = !DILocation(line: 1118, column: 5, scope: !3492)
!3496 = !DILocation(line: 1119, column: 13, scope: !3497)
!3497 = distinct !DILexicalBlock(scope: !3489, file: !139, line: 1118, column: 12)
!3498 = !DILocation(line: 1119, column: 22, scope: !3497, atomGroup: 69, atomRank: 1)
!3499 = !DILocation(line: 1121, column: 5, scope: !3148)
!3500 = !DILocation(line: 1122, column: 8, scope: !3148)
!3501 = !DILocation(line: 1122, column: 12, scope: !3148)
!3502 = !DILocation(line: 1122, column: 12, scope: !3148, atomGroup: 70, atomRank: 2)
!3503 = !DILocation(line: 1122, column: 12, scope: !3148, atomGroup: 70, atomRank: 1)
!3504 = !DILocation(line: 1123, column: 5, scope: !3148, atomGroup: 71, atomRank: 1)
!3505 = !DILocation(line: 1124, column: 1, scope: !3148, atomGroup: 72, atomRank: 1)
!3506 = distinct !DISubprogram(name: "EftChain_UpdateStrands", scope: !139, file: !139, line: 1128, type: !387, scopeLine: 1128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3507, keyInstructions: true)
!3507 = !{!3508, !3509, !3510, !3511, !3512, !3514, !3515, !3516, !3517}
!3508 = !DILocalVariable(name: "task", arg: 1, scope: !3506, file: !139, line: 1128, type: !389)
!3509 = !DILocalVariable(name: "w", scope: !3506, file: !139, line: 1129, type: !2191)
!3510 = !DILocalVariable(name: "p", scope: !3506, file: !139, line: 1130, type: !1055)
!3511 = !DILocalVariable(name: "key", scope: !3506, file: !139, line: 1131, type: !1580)
!3512 = !DILocalVariable(name: "ch", scope: !3506, file: !139, line: 1132, type: !3513)
!3513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1179, size: 32)
!3514 = !DILocalVariable(name: "i", scope: !3506, file: !139, line: 1133, type: !51)
!3515 = !DILocalVariable(name: "t", scope: !3506, file: !139, line: 1134, type: !20)
!3516 = !DILocalVariable(name: "u", scope: !3506, file: !139, line: 1135, type: !20)
!3517 = !DILocalVariable(name: "m", scope: !3506, file: !139, line: 1136, type: !20)
!3518 = !DILocation(line: 0, scope: !3506)
!3519 = !DILocation(line: 1129, column: 39, scope: !3506)
!3520 = !DILocation(line: 1129, column: 39, scope: !3506, atomGroup: 1, atomRank: 2)
!3521 = !DILocation(line: 1130, column: 45, scope: !3506)
!3522 = !DILocation(line: 1130, column: 45, scope: !3506, atomGroup: 2, atomRank: 2)
!3523 = !DILocation(line: 1138, column: 5, scope: !3506, atomGroup: 206, atomRank: 1)
!3524 = !DILocation(line: 1139, column: 15, scope: !3525, atomGroup: 7, atomRank: 2)
!3525 = distinct !DILexicalBlock(scope: !3526, file: !139, line: 1138, column: 30)
!3526 = distinct !DILexicalBlock(scope: !3506, file: !139, line: 1138, column: 5)
!3527 = !DILocation(line: 1140, column: 17, scope: !3528)
!3528 = distinct !DILexicalBlock(scope: !3525, file: !139, line: 1140, column: 13)
!3529 = !DILocation(line: 1140, column: 23, scope: !3528)
!3530 = !DILocation(line: 1140, column: 23, scope: !3528, atomGroup: 8, atomRank: 2)
!3531 = !DILocation(line: 1140, column: 23, scope: !3528, atomGroup: 8, atomRank: 1)
!3532 = !DILocation(line: 1141, column: 29, scope: !3533)
!3533 = distinct !DILexicalBlock(scope: !3534, file: !139, line: 1141, column: 17)
!3534 = distinct !DILexicalBlock(scope: !3528, file: !139, line: 1140, column: 30)
!3535 = !DILocation(line: 1141, column: 29, scope: !3533, atomGroup: 9, atomRank: 2)
!3536 = !DILocation(line: 1141, column: 17, scope: !3533, atomGroup: 9, atomRank: 1)
!3537 = !DILocation(line: 1142, column: 25, scope: !3538)
!3538 = distinct !DILexicalBlock(scope: !3533, file: !139, line: 1141, column: 37)
!3539 = !DILocation(line: 1142, column: 36, scope: !3538)
!3540 = !DILocation(line: 1142, column: 30, scope: !3538, atomGroup: 10, atomRank: 2)
!3541 = !DILocation(line: 1143, column: 23, scope: !3542, atomGroup: 11, atomRank: 2)
!3542 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1143, column: 21)
!3543 = !DILocation(line: 1143, column: 23, scope: !3542, atomGroup: 11, atomRank: 1)
!3544 = !DILocation(line: 1146, column: 33, scope: !3545)
!3545 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1146, column: 21)
!3546 = !DILocation(line: 1146, column: 33, scope: !3545, atomGroup: 13, atomRank: 2)
!3547 = !DILocation(line: 1146, column: 41, scope: !3545, atomGroup: 13, atomRank: 1)
!3548 = !DILocation(line: 1146, column: 48, scope: !3545)
!3549 = !DILocation(line: 1146, column: 52, scope: !3545, atomGroup: 14, atomRank: 2)
!3550 = !DILocation(line: 1146, column: 41, scope: !3545, atomGroup: 14, atomRank: 1)
!3551 = !DILocation(line: 1147, column: 31, scope: !3552, atomGroup: 15, atomRank: 2)
!3552 = distinct !DILexicalBlock(scope: !3545, file: !139, line: 1146, column: 65)
!3553 = !DILocation(line: 1147, column: 31, scope: !3552, atomGroup: 15, atomRank: 1)
!3554 = !DILocation(line: 1148, column: 17, scope: !3552)
!3555 = !DILocation(line: 1149, column: 27, scope: !3556)
!3556 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1149, column: 21)
!3557 = !DILocation(line: 1149, column: 33, scope: !3556)
!3558 = !DILocation(line: 1149, column: 33, scope: !3556, atomGroup: 16, atomRank: 2)
!3559 = !DILocation(line: 1149, column: 21, scope: !3556, atomGroup: 16, atomRank: 1)
!3560 = !DILocation(line: 1150, column: 39, scope: !3561)
!3561 = distinct !DILexicalBlock(scope: !3556, file: !139, line: 1149, column: 41)
!3562 = !DILocation(line: 1150, column: 25, scope: !3561)
!3563 = !DILocation(line: 1150, column: 31, scope: !3561)
!3564 = !DILocation(line: 1150, column: 31, scope: !3561, atomGroup: 17, atomRank: 2)
!3565 = !DILocation(line: 1150, column: 31, scope: !3561, atomGroup: 17, atomRank: 1)
!3566 = !DILocation(line: 1151, column: 34, scope: !3567)
!3567 = distinct !DILexicalBlock(scope: !3561, file: !139, line: 1151, column: 25)
!3568 = !DILocation(line: 1151, column: 25, scope: !3567)
!3569 = !DILocation(line: 1151, column: 40, scope: !3567, atomGroup: 18, atomRank: 2)
!3570 = !DILocation(line: 1151, column: 40, scope: !3567, atomGroup: 18, atomRank: 1)
!3571 = !DILocation(line: 1152, column: 35, scope: !3572, atomGroup: 19, atomRank: 1)
!3572 = distinct !DILexicalBlock(scope: !3567, file: !139, line: 1151, column: 54)
!3573 = !DILocation(line: 1153, column: 35, scope: !3572, atomGroup: 20, atomRank: 2)
!3574 = !DILocation(line: 1153, column: 35, scope: !3572, atomGroup: 20, atomRank: 1)
!3575 = !DILocation(line: 1154, column: 21, scope: !3572)
!3576 = !DILocation(line: 1156, column: 27, scope: !3577)
!3577 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1156, column: 21)
!3578 = !DILocation(line: 1156, column: 33, scope: !3577)
!3579 = !DILocation(line: 1156, column: 33, scope: !3577, atomGroup: 21, atomRank: 2)
!3580 = !DILocation(line: 1156, column: 40, scope: !3577, atomGroup: 21, atomRank: 1)
!3581 = !DILocation(line: 1156, column: 47, scope: !3577)
!3582 = !DILocation(line: 1156, column: 56, scope: !3577, atomGroup: 22, atomRank: 2)
!3583 = !DILocation(line: 1156, column: 40, scope: !3577, atomGroup: 22, atomRank: 1)
!3584 = !DILocation(line: 1157, column: 39, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !3577, file: !139, line: 1156, column: 69)
!3586 = !DILocation(line: 1157, column: 25, scope: !3585)
!3587 = !DILocation(line: 1157, column: 31, scope: !3585)
!3588 = !DILocation(line: 1157, column: 31, scope: !3585, atomGroup: 23, atomRank: 2)
!3589 = !DILocation(line: 1157, column: 31, scope: !3585, atomGroup: 23, atomRank: 1)
!3590 = !DILocation(line: 1158, column: 35, scope: !3591, atomGroup: 24, atomRank: 2)
!3591 = distinct !DILexicalBlock(scope: !3585, file: !139, line: 1158, column: 25)
!3592 = !DILocation(line: 1158, column: 35, scope: !3591, atomGroup: 24, atomRank: 1)
!3593 = !DILocation(line: 1159, column: 35, scope: !3594, atomGroup: 25, atomRank: 1)
!3594 = distinct !DILexicalBlock(scope: !3591, file: !139, line: 1158, column: 46)
!3595 = !DILocation(line: 1160, column: 35, scope: !3594, atomGroup: 26, atomRank: 2)
!3596 = !DILocation(line: 1160, column: 35, scope: !3594, atomGroup: 26, atomRank: 1)
!3597 = !DILocation(line: 1161, column: 21, scope: !3594)
!3598 = !DILocation(line: 1163, column: 27, scope: !3599)
!3599 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1163, column: 21)
!3600 = !DILocation(line: 1163, column: 33, scope: !3599)
!3601 = !DILocation(line: 1163, column: 33, scope: !3599, atomGroup: 27, atomRank: 2)
!3602 = !DILocation(line: 1163, column: 21, scope: !3599, atomGroup: 27, atomRank: 1)
!3603 = !DILocation(line: 1164, column: 29, scope: !3604)
!3604 = distinct !DILexicalBlock(scope: !3605, file: !139, line: 1164, column: 25)
!3605 = distinct !DILexicalBlock(scope: !3599, file: !139, line: 1163, column: 42)
!3606 = !DILocation(line: 1164, column: 35, scope: !3604, atomGroup: 28, atomRank: 2)
!3607 = !DILocation(line: 1164, column: 35, scope: !3604, atomGroup: 28, atomRank: 1)
!3608 = !DILocation(line: 1165, column: 42, scope: !3609, atomGroup: 29, atomRank: 2)
!3609 = distinct !DILexicalBlock(scope: !3604, file: !139, line: 1164, column: 48)
!3610 = !DILocation(line: 1165, column: 29, scope: !3609)
!3611 = !DILocation(line: 1165, column: 35, scope: !3609, atomGroup: 29, atomRank: 1)
!3612 = !DILocation(line: 1166, column: 42, scope: !3609, atomGroup: 30, atomRank: 2)
!3613 = !DILocation(line: 1166, column: 29, scope: !3609)
!3614 = !DILocation(line: 1166, column: 35, scope: !3609, atomGroup: 30, atomRank: 1)
!3615 = !DILocation(line: 1167, column: 35, scope: !3609, atomGroup: 31, atomRank: 2)
!3616 = !DILocation(line: 1167, column: 35, scope: !3609, atomGroup: 31, atomRank: 1)
!3617 = !DILocation(line: 1168, column: 21, scope: !3609)
!3618 = !DILocation(line: 1170, column: 25, scope: !3619)
!3619 = distinct !DILexicalBlock(scope: !3599, file: !139, line: 1169, column: 24)
!3620 = !DILocation(line: 1170, column: 31, scope: !3619, atomGroup: 32, atomRank: 1)
!3621 = !DILocation(line: 1171, column: 25, scope: !3619)
!3622 = !DILocation(line: 1171, column: 31, scope: !3619, atomGroup: 33, atomRank: 1)
!3623 = !DILocation(line: 1173, column: 25, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1173, column: 21)
!3625 = !DILocation(line: 1173, column: 31, scope: !3624)
!3626 = !DILocation(line: 1173, column: 31, scope: !3624, atomGroup: 34, atomRank: 2)
!3627 = !DILocation(line: 1173, column: 36, scope: !3624, atomGroup: 34, atomRank: 1)
!3628 = !DILocation(line: 1173, column: 44, scope: !3624)
!3629 = !DILocation(line: 1173, column: 54, scope: !3624, atomGroup: 35, atomRank: 2)
!3630 = !DILocation(line: 1173, column: 36, scope: !3624, atomGroup: 35, atomRank: 1)
!3631 = !DILocation(line: 1174, column: 29, scope: !3632)
!3632 = distinct !DILexicalBlock(scope: !3624, file: !139, line: 1173, column: 64)
!3633 = !DILocation(line: 1174, column: 36, scope: !3632, atomGroup: 36, atomRank: 2)
!3634 = !DILocation(line: 1175, column: 30, scope: !3632)
!3635 = !DILocation(line: 1175, column: 47, scope: !3632)
!3636 = !DILocation(line: 1175, column: 58, scope: !3632)
!3637 = !DILocation(line: 1175, column: 40, scope: !3632, atomGroup: 37, atomRank: 2)
!3638 = !DILocation(line: 1176, column: 25, scope: !3632)
!3639 = !DILocation(line: 1176, column: 31, scope: !3632)
!3640 = !DILocation(line: 1176, column: 31, scope: !3632, atomGroup: 38, atomRank: 2)
!3641 = !DILocation(line: 1176, column: 31, scope: !3632, atomGroup: 38, atomRank: 1)
!3642 = !DILocation(line: 1177, column: 37, scope: !3643)
!3643 = distinct !DILexicalBlock(scope: !3632, file: !139, line: 1177, column: 25)
!3644 = !DILocation(line: 1177, column: 37, scope: !3643, atomGroup: 39, atomRank: 2)
!3645 = !DILocation(line: 1177, column: 25, scope: !3643, atomGroup: 39, atomRank: 1)
!3646 = !DILocation(line: 1178, column: 36, scope: !3647, atomGroup: 40, atomRank: 2)
!3647 = distinct !DILexicalBlock(scope: !3643, file: !139, line: 1177, column: 47)
!3648 = !DILocation(line: 1178, column: 36, scope: !3647, atomGroup: 40, atomRank: 1)
!3649 = !DILocation(line: 1179, column: 44, scope: !3650, atomGroup: 41, atomRank: 2)
!3650 = distinct !DILexicalBlock(scope: !3647, file: !139, line: 1179, column: 29)
!3651 = !DILocation(line: 1179, column: 44, scope: !3650, atomGroup: 41, atomRank: 1)
!3652 = !DILocation(line: 1180, column: 40, scope: !3653, atomGroup: 42, atomRank: 1)
!3653 = distinct !DILexicalBlock(scope: !3650, file: !139, line: 1179, column: 59)
!3654 = !DILocation(line: 1181, column: 39, scope: !3653, atomGroup: 43, atomRank: 2)
!3655 = !DILocation(line: 1182, column: 25, scope: !3653)
!3656 = !DILocation(line: 1184, column: 36, scope: !3657, atomGroup: 44, atomRank: 2)
!3657 = distinct !DILexicalBlock(scope: !3643, file: !139, line: 1183, column: 28)
!3658 = !DILocation(line: 1184, column: 36, scope: !3657, atomGroup: 44, atomRank: 1)
!3659 = !DILocation(line: 1185, column: 40, scope: !3660, atomGroup: 45, atomRank: 2)
!3660 = distinct !DILexicalBlock(scope: !3657, file: !139, line: 1185, column: 29)
!3661 = !DILocation(line: 1185, column: 40, scope: !3660, atomGroup: 45, atomRank: 1)
!3662 = !DILocation(line: 1186, column: 40, scope: !3663, atomGroup: 46, atomRank: 1)
!3663 = distinct !DILexicalBlock(scope: !3660, file: !139, line: 1185, column: 51)
!3664 = !DILocation(line: 1187, column: 39, scope: !3663, atomGroup: 47, atomRank: 2)
!3665 = !DILocation(line: 1188, column: 25, scope: !3663)
!3666 = !DILocation(line: 0, scope: !3643)
!3667 = !DILocation(line: 1191, column: 31, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1191, column: 21)
!3669 = !DILocation(line: 1191, column: 25, scope: !3668)
!3670 = !DILocation(line: 1191, column: 31, scope: !3668, atomGroup: 48, atomRank: 2)
!3671 = !DILocation(line: 0, scope: !3668)
!3672 = !DILocation(line: 1191, column: 31, scope: !3668, atomGroup: 48, atomRank: 1)
!3673 = !DILocation(line: 1192, column: 103, scope: !3674)
!3674 = distinct !DILexicalBlock(scope: !3668, file: !139, line: 1191, column: 40)
!3675 = !DILocation(line: 1192, column: 72, scope: !3674)
!3676 = !DILocation(line: 1192, column: 21, scope: !3674)
!3677 = !DILocation(line: 1193, column: 141, scope: !3674)
!3678 = !DILocation(line: 1193, column: 110, scope: !3674)
!3679 = !DILocation(line: 1193, column: 21, scope: !3674)
!3680 = !DILocation(line: 1194, column: 17, scope: !3674)
!3681 = !DILocation(line: 1195, column: 102, scope: !3682)
!3682 = distinct !DILexicalBlock(scope: !3668, file: !139, line: 1194, column: 24)
!3683 = !DILocation(line: 1195, column: 71, scope: !3682)
!3684 = !DILocation(line: 1195, column: 21, scope: !3682)
!3685 = !DILocation(line: 1197, column: 59, scope: !3538)
!3686 = !DILocation(line: 1197, column: 17, scope: !3538)
!3687 = !DILocation(line: 1198, column: 27, scope: !3688)
!3688 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1198, column: 21)
!3689 = !DILocation(line: 1198, column: 33, scope: !3688)
!3690 = !DILocation(line: 1198, column: 33, scope: !3688, atomGroup: 49, atomRank: 2)
!3691 = !DILocation(line: 1198, column: 21, scope: !3688, atomGroup: 49, atomRank: 1)
!3692 = !DILocation(line: 1199, column: 29, scope: !3693)
!3693 = distinct !DILexicalBlock(scope: !3688, file: !139, line: 1198, column: 42)
!3694 = !DILocation(line: 1199, column: 43, scope: !3693)
!3695 = !DILocation(line: 1200, column: 33, scope: !3693, atomGroup: 51, atomRank: 2)
!3696 = !DILocation(line: 1200, column: 33, scope: !3693, atomGroup: 51, atomRank: 1)
!3697 = !DILocation(line: 1201, column: 36, scope: !3698, atomGroup: 52, atomRank: 2)
!3698 = distinct !DILexicalBlock(scope: !3693, file: !139, line: 1201, column: 25)
!3699 = !DILocation(line: 1201, column: 36, scope: !3698, atomGroup: 52, atomRank: 1)
!3700 = !DILocation(line: 1202, column: 35, scope: !3701, atomGroup: 53, atomRank: 2)
!3701 = distinct !DILexicalBlock(scope: !3698, file: !139, line: 1201, column: 52)
!3702 = !DILocation(line: 1202, column: 35, scope: !3701, atomGroup: 53, atomRank: 1)
!3703 = !DILocation(line: 1203, column: 21, scope: !3701)
!3704 = !DILocation(line: 1199, column: 37, scope: !3693, atomGroup: 50, atomRank: 2)
!3705 = !DILocation(line: 1204, column: 35, scope: !3706)
!3706 = distinct !DILexicalBlock(scope: !3698, file: !139, line: 1203, column: 28)
!3707 = !DILocation(line: 1204, column: 37, scope: !3706)
!3708 = !DILocation(line: 1204, column: 37, scope: !3706, atomGroup: 54, atomRank: 2)
!3709 = !DILocation(line: 1204, column: 37, scope: !3706, atomGroup: 54, atomRank: 1)
!3710 = !DILocation(line: 1207, column: 25, scope: !3711)
!3711 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1207, column: 21)
!3712 = !DILocation(line: 1207, column: 37, scope: !3711)
!3713 = !DILocation(line: 1207, column: 30, scope: !3711, atomGroup: 55, atomRank: 2)
!3714 = !DILocation(line: 1207, column: 30, scope: !3711, atomGroup: 55, atomRank: 1)
!3715 = !DILocation(line: 1208, column: 37, scope: !3716)
!3716 = distinct !DILexicalBlock(scope: !3717, file: !139, line: 1208, column: 25)
!3717 = distinct !DILexicalBlock(scope: !3711, file: !139, line: 1207, column: 45)
!3718 = !DILocation(line: 1208, column: 37, scope: !3716, atomGroup: 56, atomRank: 2)
!3719 = !DILocation(line: 1208, column: 25, scope: !3716, atomGroup: 56, atomRank: 1)
!3720 = !DILocation(line: 1209, column: 33, scope: !3721)
!3721 = distinct !DILexicalBlock(scope: !3716, file: !139, line: 1208, column: 46)
!3722 = !DILocation(line: 1209, column: 48, scope: !3721)
!3723 = !DILocation(line: 1210, column: 38, scope: !3721, atomGroup: 58, atomRank: 2)
!3724 = !DILocation(line: 1210, column: 38, scope: !3721, atomGroup: 58, atomRank: 1)
!3725 = !DILocation(line: 1211, column: 44, scope: !3726, atomGroup: 59, atomRank: 2)
!3726 = distinct !DILexicalBlock(scope: !3721, file: !139, line: 1211, column: 29)
!3727 = !DILocation(line: 1211, column: 29, scope: !3726, atomGroup: 59, atomRank: 1)
!3728 = !DILocation(line: 1209, column: 42, scope: !3721, atomGroup: 57, atomRank: 2)
!3729 = !DILocation(line: 1212, column: 39, scope: !3730)
!3730 = distinct !DILexicalBlock(scope: !3726, file: !139, line: 1211, column: 56)
!3731 = !DILocation(line: 1212, column: 41, scope: !3730)
!3732 = !DILocation(line: 1212, column: 41, scope: !3730, atomGroup: 60, atomRank: 2)
!3733 = !DILocation(line: 1212, column: 41, scope: !3730, atomGroup: 60, atomRank: 1)
!3734 = !DILocation(line: 1213, column: 25, scope: !3730)
!3735 = !DILocation(line: 1214, column: 39, scope: !3736)
!3736 = distinct !DILexicalBlock(scope: !3726, file: !139, line: 1213, column: 32)
!3737 = !DILocation(line: 1214, column: 41, scope: !3736, atomGroup: 61, atomRank: 1)
!3738 = !DILocation(line: 1215, column: 39, scope: !3736, atomGroup: 62, atomRank: 2)
!3739 = !DILocation(line: 1215, column: 39, scope: !3736, atomGroup: 62, atomRank: 1)
!3740 = !DILocation(line: 1218, column: 35, scope: !3741)
!3741 = distinct !DILexicalBlock(scope: !3716, file: !139, line: 1217, column: 28)
!3742 = !DILocation(line: 1218, column: 37, scope: !3741, atomGroup: 63, atomRank: 1)
!3743 = !DILocation(line: 1221, column: 25, scope: !3744)
!3744 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1221, column: 21)
!3745 = !DILocation(line: 1221, column: 31, scope: !3744)
!3746 = !DILocation(line: 1221, column: 31, scope: !3744, atomGroup: 64, atomRank: 2)
!3747 = !DILocation(line: 1221, column: 36, scope: !3744, atomGroup: 64, atomRank: 1)
!3748 = !DILocation(line: 1221, column: 44, scope: !3744)
!3749 = !DILocation(line: 1221, column: 52, scope: !3744, atomGroup: 65, atomRank: 2)
!3750 = !DILocation(line: 1221, column: 36, scope: !3744, atomGroup: 65, atomRank: 1)
!3751 = !DILocation(line: 1222, column: 29, scope: !3752)
!3752 = distinct !DILexicalBlock(scope: !3744, file: !139, line: 1221, column: 62)
!3753 = !DILocation(line: 1222, column: 34, scope: !3752, atomGroup: 66, atomRank: 2)
!3754 = !DILocation(line: 1223, column: 25, scope: !3752)
!3755 = !DILocation(line: 1223, column: 43, scope: !3752)
!3756 = !DILocation(line: 1223, column: 60, scope: !3752)
!3757 = !DILocation(line: 1223, column: 41, scope: !3752, atomGroup: 67, atomRank: 2)
!3758 = !DILocation(line: 1224, column: 33, scope: !3752)
!3759 = !DILocation(line: 1224, column: 33, scope: !3752, atomGroup: 68, atomRank: 2)
!3760 = !DILocation(line: 1224, column: 33, scope: !3752, atomGroup: 68, atomRank: 1)
!3761 = !DILocation(line: 1225, column: 25, scope: !3752)
!3762 = !DILocation(line: 1225, column: 43, scope: !3752)
!3763 = !DILocation(line: 1225, column: 60, scope: !3752)
!3764 = !DILocation(line: 1225, column: 41, scope: !3752, atomGroup: 69, atomRank: 2)
!3765 = !DILocation(line: 1226, column: 31, scope: !3752)
!3766 = !DILocation(line: 1226, column: 33, scope: !3752)
!3767 = !DILocation(line: 1226, column: 33, scope: !3752, atomGroup: 70, atomRank: 2)
!3768 = !DILocation(line: 1226, column: 33, scope: !3752, atomGroup: 70, atomRank: 1)
!3769 = !DILocation(line: 1227, column: 25, scope: !3752)
!3770 = !DILocation(line: 1227, column: 43, scope: !3752)
!3771 = !DILocation(line: 1227, column: 60, scope: !3752)
!3772 = !DILocation(line: 1227, column: 41, scope: !3752, atomGroup: 71, atomRank: 2)
!3773 = !DILocation(line: 1228, column: 31, scope: !3752)
!3774 = !DILocation(line: 1228, column: 33, scope: !3752)
!3775 = !DILocation(line: 1228, column: 33, scope: !3752, atomGroup: 72, atomRank: 2)
!3776 = !DILocation(line: 1228, column: 33, scope: !3752, atomGroup: 72, atomRank: 1)
!3777 = !DILocation(line: 1229, column: 37, scope: !3778)
!3778 = distinct !DILexicalBlock(scope: !3752, file: !139, line: 1229, column: 25)
!3779 = !DILocation(line: 1229, column: 37, scope: !3778, atomGroup: 73, atomRank: 2)
!3780 = !DILocation(line: 1229, column: 25, scope: !3778, atomGroup: 73, atomRank: 1)
!3781 = !DILocation(line: 1230, column: 34, scope: !3782, atomGroup: 74, atomRank: 2)
!3782 = distinct !DILexicalBlock(scope: !3778, file: !139, line: 1229, column: 47)
!3783 = !DILocation(line: 1230, column: 34, scope: !3782, atomGroup: 74, atomRank: 1)
!3784 = !DILocation(line: 1231, column: 42, scope: !3785, atomGroup: 75, atomRank: 2)
!3785 = distinct !DILexicalBlock(scope: !3782, file: !139, line: 1231, column: 29)
!3786 = !DILocation(line: 1231, column: 42, scope: !3785, atomGroup: 75, atomRank: 1)
!3787 = !DILocation(line: 1232, column: 38, scope: !3788, atomGroup: 76, atomRank: 1)
!3788 = distinct !DILexicalBlock(scope: !3785, file: !139, line: 1231, column: 55)
!3789 = !DILocation(line: 1233, column: 39, scope: !3788, atomGroup: 77, atomRank: 2)
!3790 = !DILocation(line: 1234, column: 25, scope: !3788)
!3791 = !DILocation(line: 1236, column: 34, scope: !3792, atomGroup: 78, atomRank: 2)
!3792 = distinct !DILexicalBlock(scope: !3778, file: !139, line: 1235, column: 28)
!3793 = !DILocation(line: 1236, column: 34, scope: !3792, atomGroup: 78, atomRank: 1)
!3794 = !DILocation(line: 1237, column: 38, scope: !3795, atomGroup: 79, atomRank: 2)
!3795 = distinct !DILexicalBlock(scope: !3792, file: !139, line: 1237, column: 29)
!3796 = !DILocation(line: 1237, column: 38, scope: !3795, atomGroup: 79, atomRank: 1)
!3797 = !DILocation(line: 1238, column: 38, scope: !3798, atomGroup: 80, atomRank: 1)
!3798 = distinct !DILexicalBlock(scope: !3795, file: !139, line: 1237, column: 49)
!3799 = !DILocation(line: 1239, column: 39, scope: !3798, atomGroup: 81, atomRank: 2)
!3800 = !DILocation(line: 1240, column: 25, scope: !3798)
!3801 = !DILocation(line: 1243, column: 31, scope: !3802)
!3802 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1243, column: 21)
!3803 = !DILocation(line: 1243, column: 33, scope: !3802, atomGroup: 82, atomRank: 2)
!3804 = !DILocation(line: 1243, column: 43, scope: !3802, atomGroup: 82, atomRank: 1)
!3805 = !DILocation(line: 1243, column: 50, scope: !3802)
!3806 = !DILocation(line: 1243, column: 56, scope: !3802, atomGroup: 83, atomRank: 2)
!3807 = !DILocation(line: 1243, column: 66, scope: !3802, atomGroup: 83, atomRank: 1)
!3808 = !DILocation(line: 1243, column: 73, scope: !3802)
!3809 = !DILocation(line: 1243, column: 79, scope: !3802, atomGroup: 84, atomRank: 2)
!3810 = !DILocation(line: 1243, column: 66, scope: !3802, atomGroup: 84, atomRank: 1)
!3811 = !DILocation(line: 1244, column: 31, scope: !3812, atomGroup: 85, atomRank: 2)
!3812 = distinct !DILexicalBlock(scope: !3802, file: !139, line: 1243, column: 90)
!3813 = !DILocation(line: 1245, column: 17, scope: !3812)
!3814 = !DILocation(line: 1246, column: 31, scope: !3815, atomGroup: 86, atomRank: 2)
!3815 = distinct !DILexicalBlock(scope: !3802, file: !139, line: 1245, column: 24)
!3816 = !DILocation(line: 0, scope: !3802)
!3817 = !DILocation(line: 1248, column: 45, scope: !3538)
!3818 = !DILocation(line: 1248, column: 17, scope: !3538)
!3819 = !DILocation(line: 1249, column: 26, scope: !3538)
!3820 = !DILocation(line: 1249, column: 26, scope: !3538, atomGroup: 87, atomRank: 2)
!3821 = !DILocation(line: 1249, column: 26, scope: !3538, atomGroup: 87, atomRank: 1)
!3822 = !DILocation(line: 1250, column: 25, scope: !3823)
!3823 = distinct !DILexicalBlock(scope: !3538, file: !139, line: 1250, column: 21)
!3824 = !DILocation(line: 1250, column: 30, scope: !3823, atomGroup: 88, atomRank: 2)
!3825 = !DILocation(line: 1250, column: 30, scope: !3823, atomGroup: 88, atomRank: 1)
!3826 = !DILocation(line: 1251, column: 35, scope: !3827)
!3827 = distinct !DILexicalBlock(scope: !3828, file: !139, line: 1251, column: 25)
!3828 = distinct !DILexicalBlock(scope: !3823, file: !139, line: 1250, column: 43)
!3829 = !DILocation(line: 1251, column: 37, scope: !3827, atomGroup: 89, atomRank: 2)
!3830 = !DILocation(line: 1251, column: 37, scope: !3827, atomGroup: 89, atomRank: 1)
!3831 = !DILocation(line: 1252, column: 35, scope: !3832)
!3832 = distinct !DILexicalBlock(scope: !3827, file: !139, line: 1251, column: 48)
!3833 = !DILocation(line: 1252, column: 35, scope: !3832, atomGroup: 90, atomRank: 2)
!3834 = !DILocation(line: 1252, column: 35, scope: !3832, atomGroup: 90, atomRank: 1)
!3835 = !DILocation(line: 1253, column: 21, scope: !3832)
!3836 = !DILocation(line: 1256, column: 36, scope: !3837)
!3837 = distinct !DILexicalBlock(scope: !3533, file: !139, line: 1255, column: 20)
!3838 = !DILocation(line: 0, scope: !2154, inlinedAt: !3839)
!3839 = distinct !DILocation(line: 1256, column: 17, scope: !3837)
!3840 = !DILocation(line: 595, column: 62, scope: !2154, inlinedAt: !3839, atomGroup: 1, atomRank: 3)
!3841 = !DILocation(line: 595, column: 57, scope: !2154, inlinedAt: !3839, atomGroup: 1, atomRank: 2)
!3842 = !DILocation(line: 598, column: 12, scope: !2154, inlinedAt: !3839)
!3843 = !DILocation(line: 598, column: 18, scope: !2154, inlinedAt: !3839, atomGroup: 161, atomRank: 1)
!3844 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !3839, atomGroup: 162, atomRank: 1)
!3845 = !DILocation(line: 600, column: 23, scope: !2169, inlinedAt: !3839, atomGroup: 5, atomRank: 2)
!3846 = !DILocation(line: 601, column: 15, scope: !2169, inlinedAt: !3839)
!3847 = !DILocation(line: 601, column: 21, scope: !2169, inlinedAt: !3839, atomGroup: 6, atomRank: 1)
!3848 = !DILocation(line: 598, column: 18, scope: !2154, inlinedAt: !3839, atomGroup: 2, atomRank: 1)
!3849 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !3839, atomGroup: 3, atomRank: 1)
!3850 = distinct !{!3850, !3851, !3852}
!3851 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !3839)
!3852 = !DILocation(line: 602, column: 5, scope: !2154, inlinedAt: !3839)
!3853 = !DILocation(line: 603, column: 14, scope: !2154, inlinedAt: !3839, atomGroup: 7, atomRank: 1)
!3854 = !DILocation(line: 1257, column: 27, scope: !3837, atomGroup: 91, atomRank: 1)
!3855 = !DILocation(line: 1258, column: 24, scope: !3837)
!3856 = !DILocation(line: 1258, column: 24, scope: !3837, atomGroup: 92, atomRank: 2)
!3857 = !DILocation(line: 1258, column: 24, scope: !3837, atomGroup: 92, atomRank: 1)
!3858 = !DILocation(line: 1138, column: 26, scope: !3526, atomGroup: 93, atomRank: 2)
!3859 = !DILocation(line: 1138, column: 19, scope: !3526, atomGroup: 5, atomRank: 1)
!3860 = !DILocation(line: 1138, column: 5, scope: !3506, atomGroup: 6, atomRank: 1)
!3861 = distinct !{!3861, !3862, !3863}
!3862 = !DILocation(line: 1138, column: 5, scope: !3506)
!3863 = !DILocation(line: 1261, column: 5, scope: !3506)
!3864 = !DILocation(line: 1262, column: 1, scope: !3506, atomGroup: 95, atomRank: 1)
!3865 = !DISubprogram(name: "Vec4_Clamp", scope: !139, file: !139, line: 51, type: !3866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3866 = !DISubroutineType(types: !3867)
!3867 = !{null, !284, !284, !20, !20}
!3868 = distinct !DISubprogram(name: "EftChain_DrawStrands", scope: !139, file: !139, line: 1265, type: !387, scopeLine: 1265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3869, keyInstructions: true)
!3869 = !{!3870, !3871, !3872, !3873, !3874}
!3870 = !DILocalVariable(name: "task", arg: 1, scope: !3868, file: !139, line: 1265, type: !389)
!3871 = !DILocalVariable(name: "w", scope: !3868, file: !139, line: 1266, type: !2191)
!3872 = !DILocalVariable(name: "p", scope: !3868, file: !139, line: 1267, type: !1055)
!3873 = !DILocalVariable(name: "ch", scope: !3868, file: !139, line: 1268, type: !3513)
!3874 = !DILocalVariable(name: "i", scope: !3868, file: !139, line: 1269, type: !51)
!3875 = !DILocation(line: 0, scope: !3868)
!3876 = !DILocation(line: 1266, column: 39, scope: !3868)
!3877 = !DILocation(line: 1266, column: 39, scope: !3868, atomGroup: 1, atomRank: 2)
!3878 = !DILocation(line: 1267, column: 45, scope: !3868)
!3879 = !DILocation(line: 1267, column: 45, scope: !3868, atomGroup: 2, atomRank: 2)
!3880 = !DILocation(line: 1271, column: 13, scope: !3868)
!3881 = !DILocation(line: 1272, column: 5, scope: !3868, atomGroup: 208, atomRank: 1)
!3882 = !DILocation(line: 1273, column: 17, scope: !3883)
!3883 = distinct !DILexicalBlock(scope: !3884, file: !139, line: 1273, column: 13)
!3884 = distinct !DILexicalBlock(scope: !3885, file: !139, line: 1272, column: 36)
!3885 = distinct !DILexicalBlock(scope: !3868, file: !139, line: 1272, column: 5)
!3886 = !DILocation(line: 1273, column: 23, scope: !3883)
!3887 = !DILocation(line: 1273, column: 23, scope: !3883, atomGroup: 7, atomRank: 2)
!3888 = !DILocation(line: 1273, column: 23, scope: !3883, atomGroup: 7, atomRank: 1)
!3889 = !DILocation(line: 1274, column: 20, scope: !3890)
!3890 = distinct !DILexicalBlock(scope: !3891, file: !139, line: 1274, column: 17)
!3891 = distinct !DILexicalBlock(scope: !3883, file: !139, line: 1273, column: 40)
!3892 = !DILocation(line: 1274, column: 26, scope: !3890)
!3893 = !DILocation(line: 1274, column: 26, scope: !3890, atomGroup: 8, atomRank: 2)
!3894 = !DILocation(line: 0, scope: !3890)
!3895 = !DILocation(line: 1274, column: 26, scope: !3890, atomGroup: 8, atomRank: 1)
!3896 = !DILocation(line: 1275, column: 17, scope: !3897)
!3897 = distinct !DILexicalBlock(scope: !3890, file: !139, line: 1274, column: 31)
!3898 = !DILocation(line: 1276, column: 13, scope: !3897)
!3899 = !DILocation(line: 1277, column: 17, scope: !3900)
!3900 = distinct !DILexicalBlock(scope: !3890, file: !139, line: 1276, column: 20)
!3901 = !DILocation(line: 1272, column: 26, scope: !3885, atomGroup: 9, atomRank: 2)
!3902 = !DILocation(line: 1272, column: 32, scope: !3885, atomGroup: 10, atomRank: 2)
!3903 = !DILocation(line: 1272, column: 19, scope: !3885, atomGroup: 5, atomRank: 1)
!3904 = !DILocation(line: 1272, column: 5, scope: !3868, atomGroup: 6, atomRank: 1)
!3905 = distinct !{!3905, !3906, !3907}
!3906 = !DILocation(line: 1272, column: 5, scope: !3868)
!3907 = !DILocation(line: 1280, column: 5, scope: !3868)
!3908 = !DILocation(line: 1281, column: 1, scope: !3868, atomGroup: 12, atomRank: 1)
!3909 = distinct !DISubprogram(name: "EftChain_Spawn", scope: !139, file: !139, line: 1285, type: !387, scopeLine: 1285, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3910, keyInstructions: true)
!3910 = !{!3911, !3912, !3913, !3914, !3915, !3916, !3917, !3918, !3919, !3920}
!3911 = !DILocalVariable(name: "task", arg: 1, scope: !3909, file: !139, line: 1285, type: !389)
!3912 = !DILocalVariable(name: "w", scope: !3909, file: !139, line: 1286, type: !2191)
!3913 = !DILocalVariable(name: "key", scope: !3909, file: !139, line: 1287, type: !1580)
!3914 = !DILocalVariable(name: "p", scope: !3909, file: !139, line: 1288, type: !1055)
!3915 = !DILocalVariable(name: "full", scope: !3909, file: !139, line: 1289, type: !51)
!3916 = !DILocalVariable(name: "ch", scope: !3909, file: !139, line: 1290, type: !3513)
!3917 = !DILocalVariable(name: "n", scope: !3909, file: !139, line: 1291, type: !51)
!3918 = !DILocalVariable(name: "i", scope: !3909, file: !139, line: 1292, type: !51)
!3919 = !DILocalVariable(name: "a", scope: !3909, file: !139, line: 1293, type: !20)
!3920 = !DILocalVariable(name: "b", scope: !3909, file: !139, line: 1294, type: !20)
!3921 = !DILocation(line: 0, scope: !3909)
!3922 = !DILocation(line: 1286, column: 39, scope: !3909)
!3923 = !DILocation(line: 1286, column: 39, scope: !3909, atomGroup: 1, atomRank: 2)
!3924 = !DILocation(line: 1296, column: 12, scope: !3925)
!3925 = distinct !DILexicalBlock(scope: !3909, file: !139, line: 1296, column: 9)
!3926 = !DILocation(line: 1296, column: 22, scope: !3925, atomGroup: 5, atomRank: 2)
!3927 = !DILocation(line: 1296, column: 22, scope: !3925, atomGroup: 5, atomRank: 1)
!3928 = !DILocation(line: 1288, column: 45, scope: !3909)
!3929 = !DILocation(line: 1288, column: 45, scope: !3909, atomGroup: 3, atomRank: 2)
!3930 = !DILocation(line: 1297, column: 9, scope: !3931)
!3931 = distinct !DILexicalBlock(scope: !3925, file: !139, line: 1296, column: 33)
!3932 = !DILocation(line: 1298, column: 20, scope: !3933, atomGroup: 6, atomRank: 3)
!3933 = distinct !DILexicalBlock(scope: !3931, file: !139, line: 1297, column: 12)
!3934 = !DILocation(line: 1298, column: 17, scope: !3933, atomGroup: 6, atomRank: 2)
!3935 = !DILocation(line: 1299, column: 20, scope: !3936)
!3936 = distinct !DILexicalBlock(scope: !3933, file: !139, line: 1299, column: 17)
!3937 = !DILocation(line: 1299, column: 31, scope: !3936, atomGroup: 7, atomRank: 2)
!3938 = !DILocation(line: 1299, column: 31, scope: !3936, atomGroup: 7, atomRank: 1)
!3939 = !DILocation(line: 1300, column: 22, scope: !3940)
!3940 = distinct !DILexicalBlock(scope: !3936, file: !139, line: 1299, column: 37)
!3941 = !DILocation(line: 1300, column: 39, scope: !3940)
!3942 = !DILocation(line: 1300, column: 36, scope: !3940)
!3943 = !DILocation(line: 1300, column: 34, scope: !3940)
!3944 = !DILocation(line: 1300, column: 19, scope: !3940, atomGroup: 8, atomRank: 2)
!3945 = !DILocation(line: 1301, column: 13, scope: !3940)
!3946 = !DILocation(line: 0, scope: !3933)
!3947 = !DILocation(line: 1302, column: 22, scope: !3948, atomGroup: 211, atomRank: 1)
!3948 = distinct !DILexicalBlock(scope: !3933, file: !139, line: 1302, column: 13)
!3949 = !DILocation(line: 1302, column: 13, scope: !3933, atomGroup: 212, atomRank: 1)
!3950 = !DILocation(line: 1306, column: 37, scope: !3951)
!3951 = distinct !DILexicalBlock(scope: !3952, file: !139, line: 1306, column: 25)
!3952 = distinct !DILexicalBlock(scope: !3953, file: !139, line: 1305, column: 42)
!3953 = distinct !DILexicalBlock(scope: !3954, file: !139, line: 1305, column: 17)
!3954 = distinct !DILexicalBlock(scope: !3948, file: !139, line: 1302, column: 32)
!3955 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 16, atomRank: 2)
!3956 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 16, atomRank: 1)
!3957 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 213, atomRank: 2)
!3958 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 213, atomRank: 1)
!3959 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 217, atomRank: 2)
!3960 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 217, atomRank: 1)
!3961 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 221, atomRank: 2)
!3962 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 221, atomRank: 1)
!3963 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 225, atomRank: 2)
!3964 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 225, atomRank: 1)
!3965 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 229, atomRank: 2)
!3966 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 229, atomRank: 1)
!3967 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 233, atomRank: 2)
!3968 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 233, atomRank: 1)
!3969 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 237, atomRank: 2)
!3970 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 237, atomRank: 1)
!3971 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 241, atomRank: 2)
!3972 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 241, atomRank: 1)
!3973 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 245, atomRank: 2)
!3974 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 245, atomRank: 1)
!3975 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 249, atomRank: 2)
!3976 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 249, atomRank: 1)
!3977 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 253, atomRank: 2)
!3978 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 253, atomRank: 1)
!3979 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 257, atomRank: 2)
!3980 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 257, atomRank: 1)
!3981 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 261, atomRank: 2)
!3982 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 261, atomRank: 1)
!3983 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 265, atomRank: 2)
!3984 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 265, atomRank: 1)
!3985 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 269, atomRank: 2)
!3986 = !DILocation(line: 1306, column: 43, scope: !3951, atomGroup: 269, atomRank: 1)
!3987 = !DILocation(line: 1335, column: 34, scope: !3933)
!3988 = !DILocation(line: 1335, column: 26, scope: !3933)
!3989 = !DILocation(line: 1335, column: 26, scope: !3933, atomGroup: 113, atomRank: 2)
!3990 = !DILocation(line: 1335, column: 26, scope: !3933, atomGroup: 113, atomRank: 1)
!3991 = !DILocation(line: 1336, column: 24, scope: !3931, atomGroup: 41, atomRank: 1)
!3992 = !DILocation(line: 1306, column: 25, scope: !3951)
!3993 = !DILocation(line: 1308, column: 32, scope: !3994)
!3994 = distinct !DILexicalBlock(scope: !3951, file: !139, line: 1306, column: 49)
!3995 = !DILocation(line: 1308, column: 25, scope: !3994)
!3996 = !DILocation(line: 1316, column: 22, scope: !3997)
!3997 = distinct !DILexicalBlock(scope: !3954, file: !139, line: 1316, column: 21)
!3998 = !DILocation(line: 1316, column: 22, scope: !3997, atomGroup: 24, atomRank: 2)
!3999 = !DILocation(line: 1316, column: 21, scope: !3997, atomGroup: 24, atomRank: 1)
!4000 = !DILocation(line: 1319, column: 26, scope: !3954)
!4001 = !DILocation(line: 1319, column: 37, scope: !3954)
!4002 = !DILocation(line: 1319, column: 49, scope: !3954)
!4003 = !DILocation(line: 1319, column: 44, scope: !3954)
!4004 = !DILocation(line: 1319, column: 61, scope: !3954)
!4005 = !DILocation(line: 1319, column: 41, scope: !3954)
!4006 = !DILocation(line: 1319, column: 30, scope: !3954, atomGroup: 26, atomRank: 2)
!4007 = !DILocation(line: 1320, column: 26, scope: !3954)
!4008 = !DILocation(line: 1320, column: 37, scope: !3954)
!4009 = !DILocation(line: 1320, column: 49, scope: !3954)
!4010 = !DILocation(line: 1320, column: 44, scope: !3954)
!4011 = !DILocation(line: 1320, column: 61, scope: !3954)
!4012 = !DILocation(line: 1320, column: 41, scope: !3954)
!4013 = !DILocation(line: 1320, column: 30, scope: !3954, atomGroup: 27, atomRank: 2)
!4014 = !DILocation(line: 1321, column: 26, scope: !4015)
!4015 = distinct !DILexicalBlock(scope: !3954, file: !139, line: 1321, column: 21)
!4016 = !DILocation(line: 1321, column: 31, scope: !4015)
!4017 = !DILocation(line: 1321, column: 31, scope: !4015, atomGroup: 28, atomRank: 2)
!4018 = !DILocation(line: 0, scope: !4015)
!4019 = !DILocation(line: 1321, column: 21, scope: !4015, atomGroup: 28, atomRank: 1)
!4020 = !DILocation(line: 1322, column: 38, scope: !4021, atomGroup: 29, atomRank: 2)
!4021 = distinct !DILexicalBlock(scope: !4015, file: !139, line: 1321, column: 37)
!4022 = !DILocation(line: 1322, column: 38, scope: !4021, atomGroup: 29, atomRank: 1)
!4023 = !DILocation(line: 1323, column: 32, scope: !4021)
!4024 = !DILocation(line: 1323, column: 21, scope: !4021)
!4025 = !DILocation(line: 1323, column: 38, scope: !4021)
!4026 = !DILocation(line: 1323, column: 38, scope: !4021, atomGroup: 30, atomRank: 2)
!4027 = !DILocation(line: 1323, column: 38, scope: !4021, atomGroup: 30, atomRank: 1)
!4028 = !DILocation(line: 1324, column: 17, scope: !4021)
!4029 = !DILocation(line: 1325, column: 38, scope: !4030, atomGroup: 31, atomRank: 2)
!4030 = distinct !DILexicalBlock(scope: !4015, file: !139, line: 1324, column: 24)
!4031 = !DILocation(line: 1325, column: 38, scope: !4030, atomGroup: 31, atomRank: 1)
!4032 = !DILocation(line: 1326, column: 32, scope: !4030)
!4033 = !DILocation(line: 1326, column: 21, scope: !4030)
!4034 = !DILocation(line: 1326, column: 38, scope: !4030)
!4035 = !DILocation(line: 1326, column: 38, scope: !4030, atomGroup: 32, atomRank: 2)
!4036 = !DILocation(line: 1326, column: 38, scope: !4030, atomGroup: 32, atomRank: 1)
!4037 = !DILocation(line: 1328, column: 65, scope: !3954)
!4038 = !DILocation(line: 1328, column: 54, scope: !3954)
!4039 = !DILocation(line: 1328, column: 36, scope: !3954, atomGroup: 33, atomRank: 2)
!4040 = !DILocation(line: 1328, column: 28, scope: !3954)
!4041 = !DILocation(line: 1328, column: 17, scope: !3954)
!4042 = !DILocation(line: 1328, column: 34, scope: !3954, atomGroup: 33, atomRank: 1)
!4043 = !DILocation(line: 1329, column: 65, scope: !3954)
!4044 = !DILocation(line: 1329, column: 54, scope: !3954)
!4045 = !DILocation(line: 1329, column: 36, scope: !3954, atomGroup: 34, atomRank: 2)
!4046 = !DILocation(line: 1329, column: 28, scope: !3954)
!4047 = !DILocation(line: 1329, column: 17, scope: !3954)
!4048 = !DILocation(line: 1329, column: 34, scope: !3954, atomGroup: 34, atomRank: 1)
!4049 = !DILocation(line: 1330, column: 24, scope: !3954)
!4050 = !DILocation(line: 1330, column: 24, scope: !3954, atomGroup: 35, atomRank: 2)
!4051 = !DILocation(line: 1331, column: 29, scope: !4052, atomGroup: 36, atomRank: 2)
!4052 = distinct !DILexicalBlock(scope: !3954, file: !139, line: 1331, column: 21)
!4053 = !DILocation(line: 1331, column: 29, scope: !4052, atomGroup: 36, atomRank: 1)
!4054 = !DILocation(line: 0, scope: !3954)
!4055 = !DILocation(line: 1302, column: 28, scope: !3948, atomGroup: 38, atomRank: 2)
!4056 = !DILocation(line: 1302, column: 22, scope: !3948, atomGroup: 9, atomRank: 1)
!4057 = !DILocation(line: 1302, column: 13, scope: !3933, atomGroup: 10, atomRank: 1)
!4058 = distinct !{!4058, !4059, !4060}
!4059 = !DILocation(line: 1302, column: 13, scope: !3933)
!4060 = !DILocation(line: 1334, column: 13, scope: !3933)
!4061 = !DILocation(line: 1335, column: 26, scope: !3933, atomGroup: 40, atomRank: 2)
!4062 = !DILocation(line: 1335, column: 26, scope: !3933, atomGroup: 40, atomRank: 1)
!4063 = !DILocation(line: 1336, column: 40, scope: !3931)
!4064 = !DILocation(line: 1336, column: 9, scope: !3933, atomGroup: 42, atomRank: 1)
!4065 = distinct !{!4065, !3930, !4066}
!4066 = !DILocation(line: 1336, column: 49, scope: !3931)
!4067 = !DILocation(line: 1338, column: 1, scope: !3909, atomGroup: 43, atomRank: 1)
!4068 = distinct !DISubprogram(name: "EftChain_Init", scope: !139, file: !139, line: 1342, type: !4069, scopeLine: 1342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4072, keyInstructions: true)
!4069 = !DISubroutineType(types: !4070)
!4070 = !{null, !389, !4071}
!4071 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1036, size: 64)
!4072 = !{!4073, !4074, !4075, !4076, !4077, !4078}
!4073 = !DILocalVariable(name: "task", arg: 1, scope: !4068, file: !139, line: 1342, type: !389)
!4074 = !DILocalVariable(name: "arg", arg: 2, scope: !4068, file: !139, line: 1342, type: !4071)
!4075 = !DILocalVariable(name: "w", scope: !4068, file: !139, line: 1343, type: !2191)
!4076 = !DILocalVariable(name: "p", scope: !4068, file: !139, line: 1344, type: !1055)
!4077 = !DILocalVariable(name: "key", scope: !4068, file: !139, line: 1345, type: !1580)
!4078 = !DILocalVariable(name: "life", scope: !4068, file: !139, line: 1346, type: !20)
!4079 = !DILocation(line: 0, scope: !4068)
!4080 = !DILocation(line: 1343, column: 39, scope: !4068)
!4081 = !DILocation(line: 1343, column: 39, scope: !4068, atomGroup: 1, atomRank: 2)
!4082 = !DILocation(line: 1344, column: 43, scope: !4068)
!4083 = !DILocation(line: 1344, column: 43, scope: !4068, atomGroup: 2, atomRank: 2)
!4084 = !DILocation(line: 1348, column: 12, scope: !4068)
!4085 = !DILocation(line: 1348, column: 5, scope: !4068)
!4086 = !DILocation(line: 1349, column: 14, scope: !4068, atomGroup: 4, atomRank: 1)
!4087 = !DILocation(line: 1350, column: 8, scope: !4068)
!4088 = !DILocation(line: 1350, column: 14, scope: !4068)
!4089 = !DILocation(line: 1350, column: 14, scope: !4068, atomGroup: 5, atomRank: 2)
!4090 = !DILocation(line: 1350, column: 14, scope: !4068, atomGroup: 5, atomRank: 1)
!4091 = !DILocation(line: 1351, column: 12, scope: !4092)
!4092 = distinct !DILexicalBlock(scope: !4068, file: !139, line: 1351, column: 9)
!4093 = !DILocation(line: 1351, column: 17, scope: !4092, atomGroup: 6, atomRank: 2)
!4094 = !DILocation(line: 1351, column: 22, scope: !4092, atomGroup: 6, atomRank: 1)
!4095 = !DILocation(line: 1351, column: 29, scope: !4092)
!4096 = !DILocation(line: 1351, column: 35, scope: !4092)
!4097 = !DILocation(line: 1351, column: 35, scope: !4092, atomGroup: 7, atomRank: 2)
!4098 = !DILocation(line: 1351, column: 22, scope: !4092, atomGroup: 7, atomRank: 1)
!4099 = !DILocation(line: 1352, column: 18, scope: !4100, atomGroup: 8, atomRank: 2)
!4100 = distinct !DILexicalBlock(scope: !4092, file: !139, line: 1351, column: 44)
!4101 = !DILocation(line: 1352, column: 18, scope: !4100, atomGroup: 8, atomRank: 1)
!4102 = !DILocation(line: 1353, column: 5, scope: !4100)
!4103 = !DILocation(line: 1354, column: 17, scope: !4068)
!4104 = !DILocation(line: 1354, column: 17, scope: !4068, atomGroup: 9, atomRank: 2)
!4105 = !DILocation(line: 1355, column: 14, scope: !4106, atomGroup: 10, atomRank: 2)
!4106 = distinct !DILexicalBlock(scope: !4068, file: !139, line: 1355, column: 9)
!4107 = !DILocation(line: 1355, column: 14, scope: !4106, atomGroup: 10, atomRank: 1)
!4108 = !DILocation(line: 1356, column: 18, scope: !4109, atomGroup: 11, atomRank: 2)
!4109 = distinct !DILexicalBlock(scope: !4106, file: !139, line: 1355, column: 25)
!4110 = !DILocation(line: 1356, column: 18, scope: !4109, atomGroup: 11, atomRank: 1)
!4111 = !DILocation(line: 1357, column: 5, scope: !4109)
!4112 = !DILocation(line: 1358, column: 12, scope: !4113)
!4113 = distinct !DILexicalBlock(scope: !4106, file: !139, line: 1357, column: 12)
!4114 = !DILocation(line: 1358, column: 17, scope: !4113, atomGroup: 12, atomRank: 1)
!4115 = !DILocation(line: 1359, column: 24, scope: !4113, atomGroup: 13, atomRank: 2)
!4116 = !DILocation(line: 1359, column: 12, scope: !4113)
!4117 = !DILocation(line: 1359, column: 17, scope: !4113, atomGroup: 13, atomRank: 1)
!4118 = !DILocation(line: 1361, column: 48, scope: !4068)
!4119 = !DILocation(line: 1361, column: 5, scope: !4068)
!4120 = !DILocation(line: 1362, column: 37, scope: !4068)
!4121 = !DILocation(line: 1362, column: 27, scope: !4068)
!4122 = !DILocation(line: 1362, column: 16, scope: !4068, atomGroup: 14, atomRank: 2)
!4123 = !DILocation(line: 1362, column: 8, scope: !4068)
!4124 = !DILocation(line: 1362, column: 14, scope: !4068, atomGroup: 14, atomRank: 1)
!4125 = !DILocation(line: 1363, column: 35, scope: !4068)
!4126 = !DILocation(line: 1363, column: 47, scope: !4068)
!4127 = !DILocation(line: 1363, column: 14, scope: !4068, atomGroup: 15, atomRank: 2)
!4128 = !DILocation(line: 1363, column: 8, scope: !4068)
!4129 = !DILocation(line: 1363, column: 12, scope: !4068, atomGroup: 15, atomRank: 1)
!4130 = !DILocation(line: 1364, column: 27, scope: !4068)
!4131 = !DILocation(line: 1364, column: 23, scope: !4068)
!4132 = !DILocation(line: 1364, column: 5, scope: !4068)
!4133 = !DILocation(line: 1365, column: 38, scope: !4068)
!4134 = !DILocation(line: 1365, column: 5, scope: !4068)
!4135 = !DILocation(line: 1366, column: 38, scope: !4068)
!4136 = !DILocation(line: 1366, column: 5, scope: !4068)
!4137 = !DILocation(line: 1367, column: 8, scope: !4068)
!4138 = !DILocation(line: 1367, column: 16, scope: !4068, atomGroup: 16, atomRank: 1)
!4139 = !DILocation(line: 1368, column: 8, scope: !4068)
!4140 = !DILocation(line: 1368, column: 16, scope: !4068, atomGroup: 17, atomRank: 1)
!4141 = !DILocation(line: 1369, column: 5, scope: !4068)
!4142 = !DILocation(line: 1369, column: 16, scope: !4068, atomGroup: 18, atomRank: 1)
!4143 = !DILocation(line: 1370, column: 5, scope: !4068)
!4144 = !DILocation(line: 1370, column: 16, scope: !4068, atomGroup: 19, atomRank: 1)
!4145 = !DILocation(line: 1371, column: 5, scope: !4068)
!4146 = !DILocation(line: 1371, column: 16, scope: !4068, atomGroup: 20, atomRank: 1)
!4147 = !DILocation(line: 1372, column: 5, scope: !4068)
!4148 = !DILocation(line: 1372, column: 16, scope: !4068, atomGroup: 21, atomRank: 1)
!4149 = !DILocation(line: 1373, column: 5, scope: !4068)
!4150 = !DILocation(line: 1373, column: 16, scope: !4068, atomGroup: 22, atomRank: 1)
!4151 = !DILocation(line: 1374, column: 5, scope: !4068)
!4152 = !DILocation(line: 1374, column: 16, scope: !4068, atomGroup: 23, atomRank: 1)
!4153 = !DILocation(line: 1375, column: 12, scope: !4154)
!4154 = distinct !DILexicalBlock(scope: !4068, file: !139, line: 1375, column: 9)
!4155 = !DILocation(line: 1375, column: 18, scope: !4154)
!4156 = !DILocation(line: 1375, column: 18, scope: !4154, atomGroup: 24, atomRank: 2)
!4157 = !DILocation(line: 1375, column: 18, scope: !4154, atomGroup: 24, atomRank: 1)
!4158 = !DILocation(line: 1376, column: 24, scope: !4159)
!4159 = distinct !DILexicalBlock(scope: !4154, file: !139, line: 1375, column: 23)
!4160 = !DILocation(line: 1376, column: 32, scope: !4159, atomGroup: 25, atomRank: 2)
!4161 = !DILocation(line: 1376, column: 12, scope: !4159)
!4162 = !DILocation(line: 1376, column: 19, scope: !4159, atomGroup: 25, atomRank: 1)
!4163 = !DILocation(line: 1377, column: 36, scope: !4159)
!4164 = !DILocation(line: 1377, column: 31, scope: !4159, atomGroup: 26, atomRank: 2)
!4165 = !DILocation(line: 1377, column: 12, scope: !4159)
!4166 = !DILocation(line: 1377, column: 19, scope: !4159, atomGroup: 26, atomRank: 1)
!4167 = !DILocation(line: 1379, column: 5, scope: !4159)
!4168 = !DILocation(line: 1345, column: 42, scope: !4068, atomGroup: 3, atomRank: 2)
!4169 = !DILocation(line: 0, scope: !4154)
!4170 = !DILocation(line: 1382, column: 30, scope: !4068)
!4171 = !DILocation(line: 1382, column: 30, scope: !4068, atomGroup: 27, atomRank: 3)
!4172 = !DILocation(line: 1382, column: 20, scope: !4068, atomGroup: 27, atomRank: 2)
!4173 = !DILocation(line: 1382, column: 8, scope: !4068)
!4174 = !DILocation(line: 1382, column: 18, scope: !4068, atomGroup: 27, atomRank: 1)
!4175 = !DILocation(line: 1383, column: 29, scope: !4068)
!4176 = !DILocation(line: 1383, column: 42, scope: !4068)
!4177 = !DILocation(line: 0, scope: !1028, inlinedAt: !4178)
!4178 = distinct !DILocation(line: 1383, column: 5, scope: !4068)
!4179 = !DILocation(line: 313, column: 8, scope: !1028, inlinedAt: !4178)
!4180 = !DILocation(line: 313, column: 15, scope: !1028, inlinedAt: !4178)
!4181 = !DILocation(line: 313, column: 15, scope: !1028, inlinedAt: !4178, atomGroup: 1, atomRank: 1)
!4182 = !DILocation(line: 314, column: 8, scope: !1028, inlinedAt: !4178)
!4183 = !DILocation(line: 314, column: 15, scope: !1028, inlinedAt: !4178, atomGroup: 2, atomRank: 1)
!4184 = !DILocation(line: 315, column: 12, scope: !1028, inlinedAt: !4178)
!4185 = !DILocation(line: 315, column: 19, scope: !1028, inlinedAt: !4178, atomGroup: 3, atomRank: 1)
!4186 = !DILocation(line: 1384, column: 1, scope: !4068, atomGroup: 28, atomRank: 1)
!4187 = !DISubprogram(name: "Vec3_Clamp", scope: !139, file: !139, line: 52, type: !3866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4188 = !DISubprogram(name: "Mathf_Asin", scope: !139, file: !139, line: 36, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4189 = !DISubprogram(name: "Port_atan2f", scope: !139, file: !139, line: 35, type: !4190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4190 = !DISubroutineType(types: !4191)
!4191 = !{!22, !20, !20}
!4192 = distinct !DISubprogram(name: "EftChain_Term", scope: !139, file: !139, line: 1387, type: !387, scopeLine: 1387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4193, keyInstructions: true)
!4193 = !{!4194, !4195, !4196, !4197}
!4194 = !DILocalVariable(name: "task", arg: 1, scope: !4192, file: !139, line: 1387, type: !389)
!4195 = !DILocalVariable(name: "w", scope: !4192, file: !139, line: 1388, type: !2191)
!4196 = !DILocalVariable(name: "ch", scope: !4192, file: !139, line: 1389, type: !3513)
!4197 = !DILocalVariable(name: "i", scope: !4192, file: !139, line: 1390, type: !51)
!4198 = !DILocation(line: 0, scope: !4192)
!4199 = !DILocation(line: 1388, column: 39, scope: !4192)
!4200 = !DILocation(line: 1388, column: 39, scope: !4192, atomGroup: 1, atomRank: 2)
!4201 = !DILocation(line: 1392, column: 8, scope: !4192)
!4202 = !DILocation(line: 1392, column: 14, scope: !4192, atomGroup: 2, atomRank: 1)
!4203 = !DILocation(line: 1393, column: 13, scope: !4192)
!4204 = !DILocation(line: 1394, column: 5, scope: !4192, atomGroup: 274, atomRank: 1)
!4205 = !DILocation(line: 1395, column: 28, scope: !4206)
!4206 = distinct !DILexicalBlock(scope: !4207, file: !139, line: 1394, column: 30)
!4207 = distinct !DILexicalBlock(scope: !4192, file: !139, line: 1394, column: 5)
!4208 = !DILocation(line: 0, scope: !2154, inlinedAt: !4209)
!4209 = distinct !DILocation(line: 1395, column: 9, scope: !4206)
!4210 = !DILocation(line: 595, column: 62, scope: !2154, inlinedAt: !4209, atomGroup: 1, atomRank: 3)
!4211 = !DILocation(line: 595, column: 57, scope: !2154, inlinedAt: !4209, atomGroup: 1, atomRank: 2)
!4212 = !DILocation(line: 598, column: 12, scope: !2154, inlinedAt: !4209)
!4213 = !DILocation(line: 598, column: 18, scope: !2154, inlinedAt: !4209, atomGroup: 161, atomRank: 1)
!4214 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !4209, atomGroup: 162, atomRank: 1)
!4215 = !DILocation(line: 600, column: 23, scope: !2169, inlinedAt: !4209, atomGroup: 5, atomRank: 2)
!4216 = !DILocation(line: 601, column: 15, scope: !2169, inlinedAt: !4209)
!4217 = !DILocation(line: 601, column: 21, scope: !2169, inlinedAt: !4209, atomGroup: 6, atomRank: 1)
!4218 = !DILocation(line: 598, column: 18, scope: !2154, inlinedAt: !4209, atomGroup: 2, atomRank: 1)
!4219 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !4209, atomGroup: 3, atomRank: 1)
!4220 = distinct !{!4220, !4221, !4222}
!4221 = !DILocation(line: 598, column: 5, scope: !2154, inlinedAt: !4209)
!4222 = !DILocation(line: 602, column: 5, scope: !2154, inlinedAt: !4209)
!4223 = !DILocation(line: 603, column: 14, scope: !2154, inlinedAt: !4209, atomGroup: 7, atomRank: 1)
!4224 = !DILocation(line: 1396, column: 13, scope: !4206)
!4225 = !DILocation(line: 1396, column: 19, scope: !4206, atomGroup: 7, atomRank: 1)
!4226 = !DILocation(line: 1397, column: 11, scope: !4206, atomGroup: 8, atomRank: 2)
!4227 = !DILocation(line: 1394, column: 26, scope: !4207, atomGroup: 9, atomRank: 2)
!4228 = !DILocation(line: 1394, column: 19, scope: !4207, atomGroup: 5, atomRank: 1)
!4229 = !DILocation(line: 1394, column: 5, scope: !4192, atomGroup: 6, atomRank: 1)
!4230 = distinct !{!4230, !4231, !4232}
!4231 = !DILocation(line: 1394, column: 5, scope: !4192)
!4232 = !DILocation(line: 1398, column: 5, scope: !4192)
!4233 = !DILocation(line: 1399, column: 1, scope: !4192, atomGroup: 11, atomRank: 1)
!4234 = distinct !DISubprogram(name: "EftChain_Update", scope: !139, file: !139, line: 1403, type: !387, scopeLine: 1403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4235, keyInstructions: true)
!4235 = !{!4236, !4237, !4238, !4239, !4240, !4241}
!4236 = !DILocalVariable(name: "task", arg: 1, scope: !4234, file: !139, line: 1403, type: !389)
!4237 = !DILocalVariable(name: "w", scope: !4234, file: !139, line: 1404, type: !2191)
!4238 = !DILocalVariable(name: "busy", scope: !4234, file: !139, line: 1405, type: !51)
!4239 = !DILocalVariable(name: "p", scope: !4234, file: !139, line: 1406, type: !1055)
!4240 = !DILocalVariable(name: "key", scope: !4234, file: !139, line: 1407, type: !1580)
!4241 = !DILocalVariable(name: "i", scope: !4234, file: !139, line: 1408, type: !51)
!4242 = !DILocation(line: 0, scope: !4234)
!4243 = !DILocation(line: 1404, column: 39, scope: !4234)
!4244 = !DILocation(line: 1404, column: 39, scope: !4234, atomGroup: 1, atomRank: 2)
!4245 = !DILocation(line: 1406, column: 45, scope: !4234)
!4246 = !DILocation(line: 1406, column: 45, scope: !4234, atomGroup: 3, atomRank: 2)
!4247 = !DILocation(line: 1410, column: 42, scope: !4248)
!4248 = distinct !DILexicalBlock(scope: !4234, file: !139, line: 1410, column: 9)
!4249 = !DILocation(line: 1410, column: 52, scope: !4248)
!4250 = !DILocation(line: 1410, column: 49, scope: !4248)
!4251 = !DILocation(line: 1410, column: 10, scope: !4248)
!4252 = !DILocation(line: 1410, column: 10, scope: !4248, atomGroup: 4, atomRank: 2)
!4253 = !DILocation(line: 1410, column: 9, scope: !4248, atomGroup: 4, atomRank: 1)
!4254 = !DILocation(line: 1454, column: 12, scope: !4255)
!4255 = distinct !DILexicalBlock(scope: !4234, file: !139, line: 1454, column: 9)
!4256 = !DILocation(line: 1411, column: 16, scope: !4257)
!4257 = distinct !DILexicalBlock(scope: !4258, file: !139, line: 1411, column: 13)
!4258 = distinct !DILexicalBlock(scope: !4248, file: !139, line: 1410, column: 63)
!4259 = !DILocation(line: 1411, column: 22, scope: !4257, atomGroup: 5, atomRank: 2)
!4260 = !DILocation(line: 1411, column: 22, scope: !4257, atomGroup: 5, atomRank: 1)
!4261 = !DILocation(line: 1412, column: 23, scope: !4262, atomGroup: 6, atomRank: 2)
!4262 = distinct !DILexicalBlock(scope: !4257, file: !139, line: 1411, column: 33)
!4263 = !DILocation(line: 1413, column: 22, scope: !4264)
!4264 = distinct !DILexicalBlock(scope: !4262, file: !139, line: 1413, column: 17)
!4265 = !DILocation(line: 1413, column: 28, scope: !4264)
!4266 = !DILocation(line: 1413, column: 28, scope: !4264, atomGroup: 7, atomRank: 2)
!4267 = !DILocation(line: 1413, column: 35, scope: !4264, atomGroup: 7, atomRank: 1)
!4268 = !DILocation(line: 1413, column: 41, scope: !4264)
!4269 = !DILocation(line: 1413, column: 49, scope: !4264, atomGroup: 8, atomRank: 2)
!4270 = !DILocation(line: 1413, column: 35, scope: !4264, atomGroup: 8, atomRank: 1)
!4271 = !DILocation(line: 1414, column: 24, scope: !4272)
!4272 = distinct !DILexicalBlock(scope: !4273, file: !139, line: 1414, column: 21)
!4273 = distinct !DILexicalBlock(scope: !4264, file: !139, line: 1413, column: 59)
!4274 = !DILocation(line: 1414, column: 34, scope: !4272, atomGroup: 9, atomRank: 2)
!4275 = !DILocation(line: 1414, column: 34, scope: !4272, atomGroup: 9, atomRank: 1)
!4276 = !DILocation(line: 1415, column: 21, scope: !4277)
!4277 = distinct !DILexicalBlock(scope: !4272, file: !139, line: 1414, column: 45)
!4278 = !DILocation(line: 1416, column: 17, scope: !4277)
!4279 = !DILocation(line: 1417, column: 34, scope: !4280, atomGroup: 10, atomRank: 2)
!4280 = distinct !DILexicalBlock(scope: !4272, file: !139, line: 1416, column: 24)
!4281 = !DILocation(line: 1417, column: 34, scope: !4280, atomGroup: 10, atomRank: 1)
!4282 = !DILocation(line: 1420, column: 13, scope: !4262)
!4283 = !DILocation(line: 1421, column: 21, scope: !4284)
!4284 = distinct !DILexicalBlock(scope: !4262, file: !139, line: 1421, column: 17)
!4285 = !DILocation(line: 1421, column: 27, scope: !4284)
!4286 = !DILocation(line: 1421, column: 27, scope: !4284, atomGroup: 11, atomRank: 2)
!4287 = !DILocation(line: 1421, column: 32, scope: !4284, atomGroup: 11, atomRank: 1)
!4288 = !DILocation(line: 1421, column: 38, scope: !4284)
!4289 = !DILocation(line: 1421, column: 49, scope: !4284)
!4290 = !DILocation(line: 1421, column: 43, scope: !4284, atomGroup: 12, atomRank: 2)
!4291 = !DILocation(line: 1421, column: 32, scope: !4284, atomGroup: 12, atomRank: 1)
!4292 = !DILocation(line: 1422, column: 36, scope: !4293)
!4293 = distinct !DILexicalBlock(scope: !4284, file: !139, line: 1421, column: 57)
!4294 = !DILocation(line: 1422, column: 17, scope: !4293)
!4295 = !DILocation(line: 1423, column: 25, scope: !4293)
!4296 = !DILocation(line: 1423, column: 25, scope: !4293, atomGroup: 13, atomRank: 2)
!4297 = !DILocation(line: 1423, column: 25, scope: !4293, atomGroup: 13, atomRank: 1)
!4298 = !DILocation(line: 1424, column: 24, scope: !4299)
!4299 = distinct !DILexicalBlock(scope: !4293, file: !139, line: 1424, column: 21)
!4300 = !DILocation(line: 1424, column: 31, scope: !4299, atomGroup: 14, atomRank: 2)
!4301 = !DILocation(line: 1424, column: 31, scope: !4299, atomGroup: 14, atomRank: 1)
!4302 = !DILocation(line: 1425, column: 37, scope: !4303)
!4303 = distinct !DILexicalBlock(scope: !4299, file: !139, line: 1424, column: 43)
!4304 = !DILocation(line: 1425, column: 21, scope: !4303)
!4305 = !DILocation(line: 1426, column: 17, scope: !4303)
!4306 = !DILocation(line: 1428, column: 22, scope: !4307)
!4307 = distinct !DILexicalBlock(scope: !4262, file: !139, line: 1428, column: 17)
!4308 = !DILocation(line: 1428, column: 28, scope: !4307)
!4309 = !DILocation(line: 1428, column: 28, scope: !4307, atomGroup: 15, atomRank: 2)
!4310 = !DILocation(line: 1428, column: 17, scope: !4307, atomGroup: 15, atomRank: 1)
!4311 = !DILocation(line: 1429, column: 20, scope: !4312)
!4312 = distinct !DILexicalBlock(scope: !4307, file: !139, line: 1428, column: 36)
!4313 = !DILocation(line: 1429, column: 25, scope: !4312)
!4314 = !DILocation(line: 1429, column: 25, scope: !4312, atomGroup: 16, atomRank: 2)
!4315 = !DILocation(line: 1429, column: 25, scope: !4312, atomGroup: 16, atomRank: 1)
!4316 = !DILocation(line: 1430, column: 24, scope: !4317)
!4317 = distinct !DILexicalBlock(scope: !4312, file: !139, line: 1430, column: 21)
!4318 = !DILocation(line: 1430, column: 29, scope: !4317, atomGroup: 17, atomRank: 2)
!4319 = !DILocation(line: 1430, column: 29, scope: !4317, atomGroup: 17, atomRank: 1)
!4320 = !DILocation(line: 1431, column: 30, scope: !4321, atomGroup: 18, atomRank: 2)
!4321 = distinct !DILexicalBlock(scope: !4317, file: !139, line: 1430, column: 41)
!4322 = !DILocation(line: 1431, column: 30, scope: !4321, atomGroup: 18, atomRank: 1)
!4323 = !DILocation(line: 1432, column: 17, scope: !4321)
!4324 = !DILocation(line: 1435, column: 22, scope: !4325, atomGroup: 19, atomRank: 2)
!4325 = distinct !DILexicalBlock(scope: !4257, file: !139, line: 1434, column: 16)
!4326 = !DILocation(line: 1435, column: 22, scope: !4325, atomGroup: 19, atomRank: 1)
!4327 = !DILocation(line: 1437, column: 16, scope: !4328)
!4328 = distinct !DILexicalBlock(scope: !4258, file: !139, line: 1437, column: 13)
!4329 = !DILocation(line: 1437, column: 22, scope: !4328)
!4330 = !DILocation(line: 1437, column: 22, scope: !4328, atomGroup: 20, atomRank: 2)
!4331 = !DILocation(line: 1437, column: 22, scope: !4328, atomGroup: 20, atomRank: 1)
!4332 = !DILocation(line: 1438, column: 20, scope: !4333)
!4333 = distinct !DILexicalBlock(scope: !4334, file: !139, line: 1438, column: 17)
!4334 = distinct !DILexicalBlock(scope: !4328, file: !139, line: 1437, column: 29)
!4335 = !DILocation(line: 1438, column: 28, scope: !4333, atomGroup: 21, atomRank: 2)
!4336 = !DILocation(line: 1438, column: 28, scope: !4333, atomGroup: 21, atomRank: 1)
!4337 = !DILocation(line: 1439, column: 28, scope: !4338, atomGroup: 22, atomRank: 2)
!4338 = distinct !DILexicalBlock(scope: !4333, file: !139, line: 1438, column: 38)
!4339 = !DILocation(line: 1439, column: 28, scope: !4338, atomGroup: 22, atomRank: 1)
!4340 = !DILocation(line: 1440, column: 13, scope: !4338)
!4341 = !DILocation(line: 1441, column: 20, scope: !4342)
!4342 = distinct !DILexicalBlock(scope: !4334, file: !139, line: 1441, column: 17)
!4343 = !DILocation(line: 1441, column: 28, scope: !4342, atomGroup: 23, atomRank: 2)
!4344 = !DILocation(line: 1441, column: 28, scope: !4342, atomGroup: 23, atomRank: 1)
!4345 = !DILocation(line: 1443, column: 37, scope: !4346)
!4346 = distinct !DILexicalBlock(scope: !4347, file: !139, line: 1443, column: 25)
!4347 = distinct !DILexicalBlock(scope: !4348, file: !139, line: 1442, column: 42)
!4348 = distinct !DILexicalBlock(scope: !4349, file: !139, line: 1442, column: 17)
!4349 = distinct !DILexicalBlock(scope: !4342, file: !139, line: 1441, column: 39)
!4350 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 27, atomRank: 2)
!4351 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 27, atomRank: 1)
!4352 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 277, atomRank: 2)
!4353 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 277, atomRank: 1)
!4354 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 281, atomRank: 2)
!4355 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 281, atomRank: 1)
!4356 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 285, atomRank: 2)
!4357 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 285, atomRank: 1)
!4358 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 289, atomRank: 2)
!4359 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 289, atomRank: 1)
!4360 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 293, atomRank: 2)
!4361 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 293, atomRank: 1)
!4362 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 297, atomRank: 2)
!4363 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 297, atomRank: 1)
!4364 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 301, atomRank: 2)
!4365 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 301, atomRank: 1)
!4366 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 305, atomRank: 2)
!4367 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 305, atomRank: 1)
!4368 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 309, atomRank: 2)
!4369 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 309, atomRank: 1)
!4370 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 313, atomRank: 2)
!4371 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 313, atomRank: 1)
!4372 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 317, atomRank: 2)
!4373 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 317, atomRank: 1)
!4374 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 321, atomRank: 2)
!4375 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 321, atomRank: 1)
!4376 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 325, atomRank: 2)
!4377 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 325, atomRank: 1)
!4378 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 329, atomRank: 2)
!4379 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 329, atomRank: 1)
!4380 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 333, atomRank: 2)
!4381 = !DILocation(line: 1443, column: 43, scope: !4346, atomGroup: 333, atomRank: 1)
!4382 = !DILocation(line: 1449, column: 30, scope: !4383)
!4383 = distinct !DILexicalBlock(scope: !4384, file: !139, line: 1448, column: 28)
!4384 = distinct !DILexicalBlock(scope: !4349, file: !139, line: 1448, column: 21)
!4385 = !DILocation(line: 1449, column: 30, scope: !4383, atomGroup: 33, atomRank: 2)
!4386 = !DILocation(line: 1449, column: 30, scope: !4383, atomGroup: 33, atomRank: 1)
!4387 = !DILocation(line: 1450, column: 17, scope: !4383)
!4388 = !DILocation(line: 1454, column: 18, scope: !4255)
!4389 = !DILocation(line: 1454, column: 18, scope: !4255, atomGroup: 34, atomRank: 2)
!4390 = !DILocation(line: 1454, column: 18, scope: !4255, atomGroup: 34, atomRank: 1)
!4391 = !DILocation(line: 1455, column: 9, scope: !4392)
!4392 = distinct !DILexicalBlock(scope: !4255, file: !139, line: 1454, column: 25)
!4393 = !DILocation(line: 1456, column: 5, scope: !4392)
!4394 = !DILocation(line: 1457, column: 27, scope: !4395)
!4395 = distinct !DILexicalBlock(scope: !4255, file: !139, line: 1456, column: 12)
!4396 = !DILocation(line: 0, scope: !1255, inlinedAt: !4397)
!4397 = distinct !DILocation(line: 1457, column: 9, scope: !4395)
!4398 = !DILocation(line: 322, column: 20, scope: !1264, inlinedAt: !4397)
!4399 = !DILocation(line: 322, column: 28, scope: !1264, inlinedAt: !4397)
!4400 = !DILocation(line: 322, column: 53, scope: !1264, inlinedAt: !4397)
!4401 = !DILocation(line: 322, column: 41, scope: !1264, inlinedAt: !4397)
!4402 = !DILocation(line: 322, column: 34, scope: !1264, inlinedAt: !4397)
!4403 = !DILocation(line: 322, column: 34, scope: !1264, inlinedAt: !4397, atomGroup: 2, atomRank: 2)
!4404 = !DILocation(line: 0, scope: !1264, inlinedAt: !4397)
!4405 = !DILocation(line: 322, column: 9, scope: !1264, inlinedAt: !4397, atomGroup: 2, atomRank: 1)
!4406 = !DILocation(line: 323, column: 44, scope: !1273, inlinedAt: !4397)
!4407 = !DILocation(line: 323, column: 21, scope: !1273, inlinedAt: !4397, atomGroup: 3, atomRank: 2)
!4408 = !DILocation(line: 323, column: 19, scope: !1273, inlinedAt: !4397, atomGroup: 3, atomRank: 1)
!4409 = !DILocation(line: 324, column: 49, scope: !1273, inlinedAt: !4397)
!4410 = !DILocation(line: 324, column: 27, scope: !1273, inlinedAt: !4397)
!4411 = !DILocation(line: 324, column: 55, scope: !1273, inlinedAt: !4397)
!4412 = !DILocation(line: 324, column: 19, scope: !1273, inlinedAt: !4397)
!4413 = !DILocation(line: 324, column: 19, scope: !1273, inlinedAt: !4397, atomGroup: 4, atomRank: 2)
!4414 = !DILocation(line: 324, column: 19, scope: !1273, inlinedAt: !4397, atomGroup: 4, atomRank: 1)
!4415 = !DILocation(line: 325, column: 18, scope: !1273, inlinedAt: !4397)
!4416 = !DILocation(line: 325, column: 41, scope: !1273, inlinedAt: !4397)
!4417 = !DILocation(line: 325, column: 9, scope: !1273, inlinedAt: !4397)
!4418 = !DILocation(line: 325, column: 54, scope: !1273, inlinedAt: !4397, atomGroup: 5, atomRank: 1)
!4419 = !DILocation(line: 326, column: 51, scope: !1273, inlinedAt: !4397)
!4420 = !DILocation(line: 326, column: 39, scope: !1273, inlinedAt: !4397)
!4421 = !DILocation(line: 326, column: 18, scope: !1273, inlinedAt: !4397)
!4422 = !DILocation(line: 326, column: 26, scope: !1273, inlinedAt: !4397)
!4423 = !DILocation(line: 326, column: 32, scope: !1273, inlinedAt: !4397)
!4424 = !DILocation(line: 326, column: 32, scope: !1273, inlinedAt: !4397, atomGroup: 6, atomRank: 2)
!4425 = !DILocation(line: 326, column: 32, scope: !1273, inlinedAt: !4397, atomGroup: 6, atomRank: 1)
!4426 = !DILocation(line: 327, column: 5, scope: !1273, inlinedAt: !4397)
!4427 = !DILocation(line: 328, column: 21, scope: !1295, inlinedAt: !4397)
!4428 = !DILocation(line: 328, column: 61, scope: !1295, inlinedAt: !4397, atomGroup: 7, atomRank: 2)
!4429 = !DILocation(line: 328, column: 19, scope: !1295, inlinedAt: !4397, atomGroup: 7, atomRank: 1)
!4430 = !DILocation(line: 1459, column: 1, scope: !4234, atomGroup: 35, atomRank: 1)
!4431 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !139, file: !139, line: 85, type: !888, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4432 = distinct !DISubprogram(name: "EftChain_PostUpdate", scope: !139, file: !139, line: 1576, type: !180, scopeLine: 1576, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4433, keyInstructions: true)
!4433 = !{!4434}
!4434 = !DILocalVariable(name: "task", arg: 1, scope: !4432, file: !139, line: 1576, type: !182)
!4435 = !DILocation(line: 0, scope: !4432)
!4436 = !DILocation(line: 1577, column: 1, scope: !4432, atomGroup: 1, atomRank: 1)
!4437 = distinct !DISubprogram(name: "EftChain_Reset", scope: !139, file: !139, line: 1580, type: !180, scopeLine: 1580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4438, keyInstructions: true)
!4438 = !{!4439}
!4439 = !DILocalVariable(name: "task", arg: 1, scope: !4437, file: !139, line: 1580, type: !182)
!4440 = !DILocation(line: 0, scope: !4437)
!4441 = !DILocation(line: 1581, column: 5, scope: !4437)
!4442 = !DILocation(line: 1582, column: 1, scope: !4437, atomGroup: 1, atomRank: 1)
!4443 = distinct !DISubprogram(name: "EftChain_Draw", scope: !139, file: !139, line: 1585, type: !180, scopeLine: 1585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4444, keyInstructions: true)
!4444 = !{!4445, !4446}
!4445 = !DILocalVariable(name: "task", arg: 1, scope: !4443, file: !139, line: 1585, type: !182)
!4446 = !DILocalVariable(name: "w", scope: !4443, file: !139, line: 1586, type: !4447)
!4447 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!4448 = !DILocation(line: 0, scope: !4443)
!4449 = !DILocation(line: 1586, column: 45, scope: !4443)
!4450 = !DILocation(line: 1586, column: 45, scope: !4443, atomGroup: 1, atomRank: 2)
!4451 = !DILocation(line: 1588, column: 40, scope: !4452)
!4452 = distinct !DILexicalBlock(scope: !4443, file: !139, line: 1588, column: 9)
!4453 = !DILocation(line: 1588, column: 50, scope: !4452)
!4454 = !DILocation(line: 1588, column: 47, scope: !4452)
!4455 = !DILocation(line: 1588, column: 9, scope: !4452)
!4456 = !DILocation(line: 1588, column: 9, scope: !4452, atomGroup: 2, atomRank: 2)
!4457 = !DILocation(line: 1588, column: 9, scope: !4452, atomGroup: 2, atomRank: 1)
!4458 = !DILocation(line: 1591, column: 12, scope: !4459)
!4459 = distinct !DILexicalBlock(scope: !4443, file: !139, line: 1591, column: 9)
!4460 = !DILocation(line: 1591, column: 18, scope: !4459)
!4461 = !DILocation(line: 1591, column: 18, scope: !4459, atomGroup: 4, atomRank: 2)
!4462 = !DILocation(line: 1591, column: 18, scope: !4459, atomGroup: 4, atomRank: 1)
!4463 = !DILocation(line: 1592, column: 43, scope: !4464)
!4464 = distinct !DILexicalBlock(scope: !4465, file: !139, line: 1592, column: 13)
!4465 = distinct !DILexicalBlock(scope: !4459, file: !139, line: 1591, column: 26)
!4466 = !DILocation(line: 1592, column: 14, scope: !4464)
!4467 = !DILocation(line: 1592, column: 14, scope: !4464, atomGroup: 5, atomRank: 2)
!4468 = !DILocation(line: 1592, column: 13, scope: !4464, atomGroup: 5, atomRank: 1)
!4469 = !DILocation(line: 1596, column: 5, scope: !4443)
!4470 = !DILocation(line: 1597, column: 53, scope: !4443)
!4471 = !DILocation(line: 1597, column: 67, scope: !4443)
!4472 = !DILocation(line: 1597, column: 20, scope: !4443)
!4473 = !DILocation(line: 1597, column: 5, scope: !4443)
!4474 = !DILocation(line: 0, scope: !3868, inlinedAt: !4475)
!4475 = distinct !DILocation(line: 1598, column: 5, scope: !4443)
!4476 = !DILocation(line: 1266, column: 39, scope: !3868, inlinedAt: !4475, atomGroup: 1, atomRank: 2)
!4477 = !DILocation(line: 1267, column: 45, scope: !3868, inlinedAt: !4475)
!4478 = !DILocation(line: 1267, column: 45, scope: !3868, inlinedAt: !4475, atomGroup: 2, atomRank: 2)
!4479 = !DILocation(line: 1271, column: 13, scope: !3868, inlinedAt: !4475)
!4480 = !DILocation(line: 1272, column: 5, scope: !3868, inlinedAt: !4475, atomGroup: 208, atomRank: 1)
!4481 = !DILocation(line: 1273, column: 17, scope: !3883, inlinedAt: !4475)
!4482 = !DILocation(line: 1273, column: 23, scope: !3883, inlinedAt: !4475)
!4483 = !DILocation(line: 1273, column: 23, scope: !3883, inlinedAt: !4475, atomGroup: 7, atomRank: 2)
!4484 = !DILocation(line: 1273, column: 23, scope: !3883, inlinedAt: !4475, atomGroup: 7, atomRank: 1)
!4485 = !DILocation(line: 1274, column: 20, scope: !3890, inlinedAt: !4475)
!4486 = !DILocation(line: 1274, column: 26, scope: !3890, inlinedAt: !4475)
!4487 = !DILocation(line: 1274, column: 26, scope: !3890, inlinedAt: !4475, atomGroup: 8, atomRank: 2)
!4488 = !DILocation(line: 0, scope: !3890, inlinedAt: !4475)
!4489 = !DILocation(line: 1274, column: 26, scope: !3890, inlinedAt: !4475, atomGroup: 8, atomRank: 1)
!4490 = !DILocation(line: 1275, column: 17, scope: !3897, inlinedAt: !4475)
!4491 = !DILocation(line: 1276, column: 13, scope: !3897, inlinedAt: !4475)
!4492 = !DILocation(line: 1277, column: 17, scope: !3900, inlinedAt: !4475)
!4493 = !DILocation(line: 1272, column: 26, scope: !3885, inlinedAt: !4475, atomGroup: 9, atomRank: 2)
!4494 = !DILocation(line: 1272, column: 32, scope: !3885, inlinedAt: !4475, atomGroup: 10, atomRank: 2)
!4495 = !DILocation(line: 1272, column: 19, scope: !3885, inlinedAt: !4475, atomGroup: 5, atomRank: 1)
!4496 = !DILocation(line: 1272, column: 5, scope: !3868, inlinedAt: !4475, atomGroup: 6, atomRank: 1)
!4497 = distinct !{!4497, !4498, !4499}
!4498 = !DILocation(line: 1272, column: 5, scope: !3868, inlinedAt: !4475)
!4499 = !DILocation(line: 1280, column: 5, scope: !3868, inlinedAt: !4475)
!4500 = !DILocation(line: 1599, column: 5, scope: !4443)
!4501 = !DILocation(line: 1600, column: 1, scope: !4443)
!4502 = !DILocation(line: 1600, column: 1, scope: !4443, atomGroup: 7, atomRank: 1)
!4503 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !139, file: !139, line: 1524, type: !4504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4504 = !DISubroutineType(types: !4505)
!4505 = !{!51, !51}
!4506 = !DISubprogram(name: "Vu0Cur_Push", scope: !139, file: !139, line: 1508, type: !4507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4507 = !DISubroutineType(types: !4508)
!4508 = !{null}
!4509 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !139, file: !139, line: 1510, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4510 = !DISubprogram(name: "Vu0Cur_Pop", scope: !139, file: !139, line: 1509, type: !4507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4511 = distinct !DISubprogram(name: "EftChainMgr_Init", scope: !139, file: !139, line: 1603, type: !180, scopeLine: 1603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4512, keyInstructions: true)
!4512 = !{!4513, !4514, !4516, !4517}
!4513 = !DILocalVariable(name: "task", arg: 1, scope: !4511, file: !139, line: 1603, type: !182)
!4514 = !DILocalVariable(name: "__r2l10", scope: !4515, file: !139, line: 1604, type: !66)
!4515 = distinct !DILexicalBlock(scope: !4511, file: !139, line: 1604, column: 70)
!4516 = !DILocalVariable(name: "__r2l11", scope: !4515, file: !139, line: 1604, type: !51)
!4517 = !DILocalVariable(name: "__r2l12", scope: !4518, file: !139, line: 1606, type: !51)
!4518 = distinct !DILexicalBlock(scope: !4511, file: !139, line: 1606, column: 75)
!4519 = !DILocation(line: 0, scope: !4511)
!4520 = !DILocation(line: 0, scope: !4515)
!4521 = !DILocation(line: 1604, column: 140, scope: !4515, atomGroup: 3, atomRank: 2)
!4522 = !DILocation(line: 1604, column: 163, scope: !4515, atomGroup: 1, atomRank: 2)
!4523 = !DILocation(line: 1604, column: 69, scope: !4511, atomGroup: 1, atomRank: 2)
!4524 = !DILocation(line: 1604, column: 67, scope: !4511, atomGroup: 1, atomRank: 1)
!4525 = !DILocation(line: 1605, column: 5, scope: !4511)
!4526 = !DILocation(line: 1606, column: 100, scope: !4518, atomGroup: 5, atomRank: 2)
!4527 = !DILocation(line: 0, scope: !4518)
!4528 = !DILocation(line: 1606, column: 123, scope: !4518, atomGroup: 4, atomRank: 2)
!4529 = !DILocation(line: 1606, column: 74, scope: !4511, atomGroup: 4, atomRank: 2)
!4530 = !DILocation(line: 1606, column: 6, scope: !4511)
!4531 = !DILocation(line: 1606, column: 72, scope: !4511, atomGroup: 4, atomRank: 1)
!4532 = !DILocation(line: 1607, column: 13, scope: !4511)
!4533 = !DILocation(line: 1607, column: 75, scope: !4511)
!4534 = !DILocation(line: 1607, column: 12, scope: !4511)
!4535 = !DILocation(line: 1607, column: 5, scope: !4511)
!4536 = !DILocation(line: 1608, column: 21, scope: !4511, atomGroup: 6, atomRank: 2)
!4537 = !DILocation(line: 1608, column: 19, scope: !4511, atomGroup: 6, atomRank: 1)
!4538 = !DILocation(line: 1609, column: 1, scope: !4511, atomGroup: 7, atomRank: 1)
!4539 = distinct !DISubprogram(name: "EftChainMgr_Term", scope: !139, file: !139, line: 1612, type: !180, scopeLine: 1612, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4540, keyInstructions: true)
!4540 = !{!4541, !4542, !4544, !4545, !4547}
!4541 = !DILocalVariable(name: "task", arg: 1, scope: !4539, file: !139, line: 1612, type: !182)
!4542 = !DILocalVariable(name: "__r2l13", scope: !4543, file: !139, line: 1613, type: !242)
!4543 = distinct !DILexicalBlock(scope: !4539, file: !139, line: 1613, column: 6)
!4544 = !DILocalVariable(name: "__r2l14", scope: !4543, file: !139, line: 1613, type: !51)
!4545 = !DILocalVariable(name: "__r2l15", scope: !4546, file: !139, line: 1614, type: !237)
!4546 = distinct !DILexicalBlock(scope: !4539, file: !139, line: 1614, column: 6)
!4547 = !DILocalVariable(name: "__r2l16", scope: !4546, file: !139, line: 1614, type: !51)
!4548 = !DILocation(line: 0, scope: !4539)
!4549 = !DILocation(line: 1613, column: 32, scope: !4543)
!4550 = !DILocation(line: 1613, column: 94, scope: !4543, atomGroup: 1, atomRank: 2)
!4551 = !DILocation(line: 0, scope: !4543)
!4552 = !DILocation(line: 1613, column: 123, scope: !4543, atomGroup: 2, atomRank: 2)
!4553 = !DILocation(line: 1613, column: 168, scope: !4543)
!4554 = !DILocation(line: 1613, column: 146, scope: !4543)
!4555 = !DILocation(line: 1614, column: 32, scope: !4546, atomGroup: 3, atomRank: 2)
!4556 = !DILocation(line: 0, scope: !4546)
!4557 = !DILocation(line: 1614, column: 118, scope: !4546, atomGroup: 4, atomRank: 2)
!4558 = !DILocation(line: 1614, column: 163, scope: !4546)
!4559 = !DILocation(line: 1614, column: 141, scope: !4546)
!4560 = !DILocation(line: 1615, column: 67, scope: !4539, atomGroup: 5, atomRank: 1)
!4561 = !DILocation(line: 1616, column: 1, scope: !4539, atomGroup: 6, atomRank: 1)
!4562 = distinct !DISubprogram(name: "EftChainMgr_Update", scope: !139, file: !139, line: 1619, type: !180, scopeLine: 1619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4563, keyInstructions: true)
!4563 = !{!4564}
!4564 = !DILocalVariable(name: "task", arg: 1, scope: !4562, file: !139, line: 1619, type: !182)
!4565 = !DILocation(line: 0, scope: !4562)
!4566 = !DILocation(line: 1620, column: 1, scope: !4562, atomGroup: 1, atomRank: 1)
!4567 = distinct !DISubprogram(name: "EftChainMgr_Reset", scope: !139, file: !139, line: 1623, type: !180, scopeLine: 1623, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4568, keyInstructions: true)
!4568 = !{!4569}
!4569 = !DILocalVariable(name: "task", arg: 1, scope: !4567, file: !139, line: 1623, type: !182)
!4570 = !DILocation(line: 0, scope: !4567)
!4571 = !DILocation(line: 1624, column: 1, scope: !4567, atomGroup: 1, atomRank: 1)
!4572 = distinct !DISubprogram(name: "EftChain_Create", scope: !139, file: !139, line: 1627, type: !4573, scopeLine: 1627, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4575, keyInstructions: true)
!4573 = !DISubroutineType(types: !4574)
!4574 = !{!182, !294}
!4575 = !{!4576}
!4576 = !DILocalVariable(name: "arg", arg: 1, scope: !4572, file: !139, line: 1627, type: !294)
!4577 = !DILocation(line: 0, scope: !4572)
!4578 = !DILocation(line: 1628, column: 240, scope: !4572)
!4579 = !DILocation(line: 1628, column: 12, scope: !4572, atomGroup: 1, atomRank: 3)
!4580 = !DILocation(line: 1628, column: 12, scope: !4572, atomGroup: 1, atomRank: 2)
!4581 = !DILocation(line: 1628, column: 5, scope: !4572, atomGroup: 1, atomRank: 1)
!4582 = distinct !DISubprogram(name: "EftChain_Stop", scope: !139, file: !139, line: 1636, type: !4583, scopeLine: 1636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4585, keyInstructions: true)
!4583 = !DISubroutineType(types: !4584)
!4584 = !{!51, !182}
!4585 = !{!4586, !4587}
!4586 = !DILocalVariable(name: "task", arg: 1, scope: !4582, file: !139, line: 1636, type: !182)
!4587 = !DILocalVariable(name: "w", scope: !4582, file: !139, line: 1637, type: !4447)
!4588 = !DILocation(line: 0, scope: !4582)
!4589 = !DILocation(line: 1639, column: 14, scope: !4590, atomGroup: 1, atomRank: 2)
!4590 = distinct !DILexicalBlock(scope: !4582, file: !139, line: 1639, column: 9)
!4591 = !DILocation(line: 1639, column: 14, scope: !4590, atomGroup: 1, atomRank: 1)
!4592 = !DILocation(line: 1642, column: 19, scope: !4593)
!4593 = distinct !DILexicalBlock(scope: !4582, file: !139, line: 1642, column: 9)
!4594 = !DILocation(line: 1642, column: 11, scope: !4593)
!4595 = !DILocation(line: 1642, column: 26, scope: !4593, atomGroup: 3, atomRank: 2)
!4596 = !DILocation(line: 1642, column: 9, scope: !4593, atomGroup: 3, atomRank: 1)
!4597 = !DILocation(line: 1645, column: 15, scope: !4582)
!4598 = !DILocation(line: 1645, column: 15, scope: !4582, atomGroup: 5, atomRank: 2)
!4599 = !DILocation(line: 1646, column: 11, scope: !4600, atomGroup: 6, atomRank: 2)
!4600 = distinct !DILexicalBlock(scope: !4582, file: !139, line: 1646, column: 9)
!4601 = !DILocation(line: 1646, column: 11, scope: !4600, atomGroup: 6, atomRank: 1)
!4602 = !DILocation(line: 1649, column: 14, scope: !4603)
!4603 = distinct !DILexicalBlock(scope: !4582, file: !139, line: 1649, column: 9)
!4604 = !DILocation(line: 1649, column: 20, scope: !4603)
!4605 = !DILocation(line: 1649, column: 20, scope: !4603, atomGroup: 8, atomRank: 2)
!4606 = !DILocation(line: 1649, column: 9, scope: !4603, atomGroup: 8, atomRank: 1)
!4607 = !DILocation(line: 1652, column: 14, scope: !4582, atomGroup: 10, atomRank: 2)
!4608 = !DILocation(line: 1652, column: 14, scope: !4582, atomGroup: 10, atomRank: 1)
!4609 = !DILocation(line: 1653, column: 5, scope: !4582, atomGroup: 11, atomRank: 1)
!4610 = !DILocation(line: 1654, column: 1, scope: !4582, atomGroup: 12, atomRank: 1)
!4611 = distinct !DISubprogram(name: "EftChain_Kill", scope: !139, file: !139, line: 1657, type: !4583, scopeLine: 1657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4612, keyInstructions: true)
!4612 = !{!4613, !4614}
!4613 = !DILocalVariable(name: "task", arg: 1, scope: !4611, file: !139, line: 1657, type: !182)
!4614 = !DILocalVariable(name: "w", scope: !4611, file: !139, line: 1658, type: !4447)
!4615 = !DILocation(line: 0, scope: !4611)
!4616 = !DILocation(line: 1660, column: 14, scope: !4617, atomGroup: 1, atomRank: 2)
!4617 = distinct !DILexicalBlock(scope: !4611, file: !139, line: 1660, column: 9)
!4618 = !DILocation(line: 1660, column: 14, scope: !4617, atomGroup: 1, atomRank: 1)
!4619 = !DILocation(line: 1663, column: 19, scope: !4620)
!4620 = distinct !DILexicalBlock(scope: !4611, file: !139, line: 1663, column: 9)
!4621 = !DILocation(line: 1663, column: 11, scope: !4620)
!4622 = !DILocation(line: 1663, column: 26, scope: !4620, atomGroup: 3, atomRank: 2)
!4623 = !DILocation(line: 1663, column: 9, scope: !4620, atomGroup: 3, atomRank: 1)
!4624 = !DILocation(line: 1666, column: 15, scope: !4611)
!4625 = !DILocation(line: 1666, column: 15, scope: !4611, atomGroup: 5, atomRank: 2)
!4626 = !DILocation(line: 1667, column: 11, scope: !4627, atomGroup: 6, atomRank: 2)
!4627 = distinct !DILexicalBlock(scope: !4611, file: !139, line: 1667, column: 9)
!4628 = !DILocation(line: 1667, column: 11, scope: !4627, atomGroup: 6, atomRank: 1)
!4629 = !DILocation(line: 1670, column: 14, scope: !4630)
!4630 = distinct !DILexicalBlock(scope: !4611, file: !139, line: 1670, column: 9)
!4631 = !DILocation(line: 1670, column: 20, scope: !4630)
!4632 = !DILocation(line: 1670, column: 20, scope: !4630, atomGroup: 8, atomRank: 2)
!4633 = !DILocation(line: 1670, column: 9, scope: !4630, atomGroup: 8, atomRank: 1)
!4634 = !DILocation(line: 1673, column: 14, scope: !4611, atomGroup: 10, atomRank: 2)
!4635 = !DILocation(line: 1673, column: 14, scope: !4611, atomGroup: 10, atomRank: 1)
!4636 = !DILocation(line: 1674, column: 5, scope: !4611, atomGroup: 11, atomRank: 1)
!4637 = !DILocation(line: 1675, column: 1, scope: !4611, atomGroup: 12, atomRank: 1)
!4638 = distinct !DISubprogram(name: "EftChain_IsAlive", scope: !139, file: !139, line: 1678, type: !4583, scopeLine: 1678, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4639, keyInstructions: true)
!4639 = !{!4640, !4641}
!4640 = !DILocalVariable(name: "task", arg: 1, scope: !4638, file: !139, line: 1678, type: !182)
!4641 = !DILocalVariable(name: "w", scope: !4638, file: !139, line: 1679, type: !4447)
!4642 = !DILocation(line: 0, scope: !4638)
!4643 = !DILocation(line: 1681, column: 14, scope: !4644, atomGroup: 1, atomRank: 2)
!4644 = distinct !DILexicalBlock(scope: !4638, file: !139, line: 1681, column: 9)
!4645 = !DILocation(line: 1681, column: 14, scope: !4644, atomGroup: 1, atomRank: 1)
!4646 = !DILocation(line: 1684, column: 19, scope: !4647)
!4647 = distinct !DILexicalBlock(scope: !4638, file: !139, line: 1684, column: 9)
!4648 = !DILocation(line: 1684, column: 11, scope: !4647)
!4649 = !DILocation(line: 1684, column: 26, scope: !4647, atomGroup: 3, atomRank: 2)
!4650 = !DILocation(line: 1684, column: 9, scope: !4647, atomGroup: 3, atomRank: 1)
!4651 = !DILocation(line: 1687, column: 15, scope: !4638)
!4652 = !DILocation(line: 1687, column: 15, scope: !4638, atomGroup: 5, atomRank: 2)
!4653 = !DILocation(line: 1688, column: 11, scope: !4654, atomGroup: 6, atomRank: 2)
!4654 = distinct !DILexicalBlock(scope: !4638, file: !139, line: 1688, column: 9)
!4655 = !DILocation(line: 1688, column: 11, scope: !4654, atomGroup: 6, atomRank: 1)
!4656 = !DILocation(line: 1691, column: 12, scope: !4657)
!4657 = distinct !DILexicalBlock(scope: !4638, file: !139, line: 1691, column: 9)
!4658 = !DILocation(line: 1691, column: 18, scope: !4657)
!4659 = !DILocation(line: 1695, column: 1, scope: !4638, atomGroup: 11, atomRank: 1)
!4660 = distinct !DISubprogram(name: "EftChain_SetPos", scope: !139, file: !139, line: 1698, type: !4661, scopeLine: 1698, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4663, keyInstructions: true)
!4661 = !DISubroutineType(types: !4662)
!4662 = !{!51, !182, !284}
!4663 = !{!4664, !4665, !4666}
!4664 = !DILocalVariable(name: "task", arg: 1, scope: !4660, file: !139, line: 1698, type: !182)
!4665 = !DILocalVariable(name: "pos", arg: 2, scope: !4660, file: !139, line: 1698, type: !284)
!4666 = !DILocalVariable(name: "w", scope: !4660, file: !139, line: 1699, type: !4447)
!4667 = !DILocation(line: 0, scope: !4660)
!4668 = !DILocation(line: 1701, column: 14, scope: !4669, atomGroup: 1, atomRank: 2)
!4669 = distinct !DILexicalBlock(scope: !4660, file: !139, line: 1701, column: 9)
!4670 = !DILocation(line: 1701, column: 14, scope: !4669, atomGroup: 1, atomRank: 1)
!4671 = !DILocation(line: 1704, column: 19, scope: !4672)
!4672 = distinct !DILexicalBlock(scope: !4660, file: !139, line: 1704, column: 9)
!4673 = !DILocation(line: 1704, column: 11, scope: !4672)
!4674 = !DILocation(line: 1704, column: 26, scope: !4672, atomGroup: 3, atomRank: 2)
!4675 = !DILocation(line: 1704, column: 9, scope: !4672, atomGroup: 3, atomRank: 1)
!4676 = !DILocation(line: 1707, column: 15, scope: !4660)
!4677 = !DILocation(line: 1707, column: 15, scope: !4660, atomGroup: 5, atomRank: 2)
!4678 = !DILocation(line: 1708, column: 14, scope: !4679)
!4679 = distinct !DILexicalBlock(scope: !4660, file: !139, line: 1708, column: 9)
!4680 = !DILocation(line: 1708, column: 20, scope: !4679)
!4681 = !DILocation(line: 1708, column: 20, scope: !4679, atomGroup: 6, atomRank: 2)
!4682 = !DILocation(line: 1708, column: 9, scope: !4679, atomGroup: 6, atomRank: 1)
!4683 = !DILocation(line: 1711, column: 15, scope: !4660)
!4684 = !DILocation(line: 1711, column: 5, scope: !4660)
!4685 = !DILocation(line: 1712, column: 5, scope: !4660, atomGroup: 8, atomRank: 1)
!4686 = !DILocation(line: 1713, column: 1, scope: !4660, atomGroup: 9, atomRank: 1)
!4687 = distinct !DISubprogram(name: "EftChain_Warp", scope: !139, file: !139, line: 1716, type: !4661, scopeLine: 1716, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4688, keyInstructions: true)
!4688 = !{!4689, !4690, !4691, !4692, !4693, !4694, !4698, !4699}
!4689 = !DILocalVariable(name: "task", arg: 1, scope: !4687, file: !139, line: 1716, type: !182)
!4690 = !DILocalVariable(name: "pos", arg: 2, scope: !4687, file: !139, line: 1716, type: !284)
!4691 = !DILocalVariable(name: "w", scope: !4687, file: !139, line: 1717, type: !4447)
!4692 = !DILocalVariable(name: "st", scope: !4687, file: !139, line: 1718, type: !252)
!4693 = !DILocalVariable(name: "i", scope: !4687, file: !139, line: 1719, type: !51)
!4694 = !DILocalVariable(name: "m", scope: !4695, file: !139, line: 1734, type: !4697)
!4695 = distinct !DILexicalBlock(scope: !4696, file: !139, line: 1733, column: 36)
!4696 = distinct !DILexicalBlock(scope: !4687, file: !139, line: 1733, column: 5)
!4697 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!4698 = !DILocalVariable(name: "link", scope: !4695, file: !139, line: 1735, type: !262)
!4699 = !DILocalVariable(name: "pp", scope: !4700, file: !139, line: 1738, type: !4702)
!4700 = distinct !DILexicalBlock(scope: !4701, file: !139, line: 1737, column: 98)
!4701 = distinct !DILexicalBlock(scope: !4695, file: !139, line: 1737, column: 13)
!4702 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !262, size: 32)
!4703 = !DILocation(line: 0, scope: !4687)
!4704 = !DILocation(line: 1721, column: 14, scope: !4705, atomGroup: 1, atomRank: 2)
!4705 = distinct !DILexicalBlock(scope: !4687, file: !139, line: 1721, column: 9)
!4706 = !DILocation(line: 1721, column: 14, scope: !4705, atomGroup: 1, atomRank: 1)
!4707 = !DILocation(line: 1724, column: 19, scope: !4708)
!4708 = distinct !DILexicalBlock(scope: !4687, file: !139, line: 1724, column: 9)
!4709 = !DILocation(line: 1724, column: 11, scope: !4708)
!4710 = !DILocation(line: 1724, column: 26, scope: !4708, atomGroup: 3, atomRank: 2)
!4711 = !DILocation(line: 1724, column: 9, scope: !4708, atomGroup: 3, atomRank: 1)
!4712 = !DILocation(line: 1727, column: 15, scope: !4687)
!4713 = !DILocation(line: 1727, column: 15, scope: !4687, atomGroup: 5, atomRank: 2)
!4714 = !DILocation(line: 1728, column: 14, scope: !4715)
!4715 = distinct !DILexicalBlock(scope: !4687, file: !139, line: 1728, column: 9)
!4716 = !DILocation(line: 1728, column: 20, scope: !4715)
!4717 = !DILocation(line: 1728, column: 20, scope: !4715, atomGroup: 6, atomRank: 2)
!4718 = !DILocation(line: 1728, column: 9, scope: !4715, atomGroup: 6, atomRank: 1)
!4719 = !DILocation(line: 1731, column: 15, scope: !4687)
!4720 = !DILocation(line: 1731, column: 5, scope: !4687)
!4721 = !DILocation(line: 1733, column: 5, scope: !4687, atomGroup: 340, atomRank: 1)
!4722 = !DILocation(line: 1734, column: 111, scope: !4695)
!4723 = !DILocation(line: 0, scope: !4695)
!4724 = !DILocation(line: 1737, column: 87, scope: !4701)
!4725 = !DILocation(line: 1737, column: 93, scope: !4701)
!4726 = !DILocation(line: 1737, column: 93, scope: !4701, atomGroup: 13, atomRank: 2)
!4727 = !DILocation(line: 1737, column: 93, scope: !4701, atomGroup: 13, atomRank: 1)
!4728 = !DILocation(line: 1738, column: 140, scope: !4700, atomGroup: 14, atomRank: 2)
!4729 = !DILocation(line: 0, scope: !4700)
!4730 = !DILocation(line: 1740, column: 20, scope: !4700)
!4731 = !DILocation(line: 1740, column: 24, scope: !4700, atomGroup: 337, atomRank: 1)
!4732 = !DILocation(line: 1740, column: 13, scope: !4700, atomGroup: 338, atomRank: 1)
!4733 = !DILocation(line: 1742, column: 218, scope: !4734)
!4734 = distinct !DILexicalBlock(scope: !4700, file: !139, line: 1740, column: 30)
!4735 = !DILocation(line: 1742, column: 211, scope: !4734)
!4736 = !DILocation(line: 1742, column: 263, scope: !4734)
!4737 = !DILocation(line: 1742, column: 283, scope: !4734)
!4738 = !DILocation(line: 1742, column: 276, scope: !4734)
!4739 = !DILocation(line: 1742, column: 17, scope: !4734)
!4740 = !DILocation(line: 1743, column: 27, scope: !4734)
!4741 = !DILocation(line: 1743, column: 29, scope: !4734, atomGroup: 18, atomRank: 1)
!4742 = !DILocation(line: 1744, column: 29, scope: !4734, atomGroup: 19, atomRank: 2)
!4743 = !DILocation(line: 1740, column: 24, scope: !4700, atomGroup: 15, atomRank: 1)
!4744 = !DILocation(line: 1740, column: 13, scope: !4700, atomGroup: 16, atomRank: 1)
!4745 = distinct !{!4745, !4746, !4747}
!4746 = !DILocation(line: 1740, column: 13, scope: !4700)
!4747 = !DILocation(line: 1745, column: 13, scope: !4700)
!4748 = !DILocation(line: 1733, column: 26, scope: !4696, atomGroup: 20, atomRank: 2)
!4749 = !DILocation(line: 1733, column: 32, scope: !4696, atomGroup: 21, atomRank: 2)
!4750 = !DILocation(line: 1733, column: 19, scope: !4696, atomGroup: 10, atomRank: 1)
!4751 = !DILocation(line: 1733, column: 5, scope: !4687, atomGroup: 11, atomRank: 1)
!4752 = distinct !{!4752, !4753, !4754}
!4753 = !DILocation(line: 1733, column: 5, scope: !4687)
!4754 = !DILocation(line: 1747, column: 5, scope: !4687)
!4755 = !DILocation(line: 1749, column: 1, scope: !4687, atomGroup: 24, atomRank: 1)
!4756 = distinct !DISubprogram(name: "EftChain_SetDir", scope: !139, file: !139, line: 1752, type: !4661, scopeLine: 1752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4757, keyInstructions: true)
!4757 = !{!4758, !4759, !4760}
!4758 = !DILocalVariable(name: "task", arg: 1, scope: !4756, file: !139, line: 1752, type: !182)
!4759 = !DILocalVariable(name: "dir", arg: 2, scope: !4756, file: !139, line: 1752, type: !284)
!4760 = !DILocalVariable(name: "w", scope: !4756, file: !139, line: 1753, type: !4447)
!4761 = !DILocation(line: 0, scope: !4756)
!4762 = !DILocation(line: 1755, column: 14, scope: !4763, atomGroup: 1, atomRank: 2)
!4763 = distinct !DILexicalBlock(scope: !4756, file: !139, line: 1755, column: 9)
!4764 = !DILocation(line: 1755, column: 14, scope: !4763, atomGroup: 1, atomRank: 1)
!4765 = !DILocation(line: 1758, column: 19, scope: !4766)
!4766 = distinct !DILexicalBlock(scope: !4756, file: !139, line: 1758, column: 9)
!4767 = !DILocation(line: 1758, column: 11, scope: !4766)
!4768 = !DILocation(line: 1758, column: 26, scope: !4766, atomGroup: 3, atomRank: 2)
!4769 = !DILocation(line: 1758, column: 9, scope: !4766, atomGroup: 3, atomRank: 1)
!4770 = !DILocation(line: 1761, column: 15, scope: !4756)
!4771 = !DILocation(line: 1761, column: 15, scope: !4756, atomGroup: 5, atomRank: 2)
!4772 = !DILocation(line: 1762, column: 14, scope: !4773)
!4773 = distinct !DILexicalBlock(scope: !4756, file: !139, line: 1762, column: 9)
!4774 = !DILocation(line: 1762, column: 20, scope: !4773)
!4775 = !DILocation(line: 1762, column: 20, scope: !4773, atomGroup: 6, atomRank: 2)
!4776 = !DILocation(line: 1762, column: 9, scope: !4773, atomGroup: 6, atomRank: 1)
!4777 = !DILocation(line: 1765, column: 47, scope: !4756)
!4778 = !DILocation(line: 1765, column: 15, scope: !4756)
!4779 = !DILocation(line: 1765, column: 5, scope: !4756)
!4780 = !DILocation(line: 1766, column: 39, scope: !4756)
!4781 = !DILocation(line: 1766, column: 27, scope: !4756)
!4782 = !DILocation(line: 1766, column: 16, scope: !4756, atomGroup: 8, atomRank: 2)
!4783 = !DILocation(line: 1766, column: 8, scope: !4756)
!4784 = !DILocation(line: 1766, column: 14, scope: !4756, atomGroup: 8, atomRank: 1)
!4785 = !DILocation(line: 1767, column: 37, scope: !4756)
!4786 = !DILocation(line: 1767, column: 51, scope: !4756)
!4787 = !DILocation(line: 1767, column: 14, scope: !4756, atomGroup: 9, atomRank: 2)
!4788 = !DILocation(line: 1767, column: 8, scope: !4756)
!4789 = !DILocation(line: 1767, column: 12, scope: !4756, atomGroup: 9, atomRank: 1)
!4790 = !DILocation(line: 1768, column: 27, scope: !4756)
!4791 = !DILocation(line: 1768, column: 23, scope: !4756)
!4792 = !DILocation(line: 1768, column: 5, scope: !4756)
!4793 = !DILocation(line: 1769, column: 38, scope: !4756)
!4794 = !DILocation(line: 1769, column: 5, scope: !4756)
!4795 = !DILocation(line: 1770, column: 38, scope: !4756)
!4796 = !DILocation(line: 1770, column: 5, scope: !4756)
!4797 = !DILocation(line: 1771, column: 5, scope: !4756, atomGroup: 10, atomRank: 1)
!4798 = !DILocation(line: 1772, column: 1, scope: !4756, atomGroup: 11, atomRank: 1)
!4799 = distinct !DISubprogram(name: "EftChain_SetSize", scope: !139, file: !139, line: 1775, type: !4800, scopeLine: 1775, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4802, keyInstructions: true)
!4800 = !DISubroutineType(types: !4801)
!4801 = !{!51, !182, !20}
!4802 = !{!4803, !4804, !4805}
!4803 = !DILocalVariable(name: "task", arg: 1, scope: !4799, file: !139, line: 1775, type: !182)
!4804 = !DILocalVariable(name: "size", arg: 2, scope: !4799, file: !139, line: 1775, type: !20)
!4805 = !DILocalVariable(name: "w", scope: !4799, file: !139, line: 1776, type: !4447)
!4806 = !DILocation(line: 0, scope: !4799)
!4807 = !DILocation(line: 1778, column: 14, scope: !4808, atomGroup: 1, atomRank: 2)
!4808 = distinct !DILexicalBlock(scope: !4799, file: !139, line: 1778, column: 9)
!4809 = !DILocation(line: 1778, column: 14, scope: !4808, atomGroup: 1, atomRank: 1)
!4810 = !DILocation(line: 1781, column: 19, scope: !4811)
!4811 = distinct !DILexicalBlock(scope: !4799, file: !139, line: 1781, column: 9)
!4812 = !DILocation(line: 1781, column: 11, scope: !4811)
!4813 = !DILocation(line: 1781, column: 26, scope: !4811, atomGroup: 3, atomRank: 2)
!4814 = !DILocation(line: 1781, column: 9, scope: !4811, atomGroup: 3, atomRank: 1)
!4815 = !DILocation(line: 1784, column: 15, scope: !4799)
!4816 = !DILocation(line: 1784, column: 15, scope: !4799, atomGroup: 5, atomRank: 2)
!4817 = !DILocation(line: 1785, column: 14, scope: !4818)
!4818 = distinct !DILexicalBlock(scope: !4799, file: !139, line: 1785, column: 9)
!4819 = !DILocation(line: 1785, column: 20, scope: !4818)
!4820 = !DILocation(line: 1785, column: 20, scope: !4818, atomGroup: 6, atomRank: 2)
!4821 = !DILocation(line: 1785, column: 9, scope: !4818, atomGroup: 6, atomRank: 1)
!4822 = !DILocation(line: 1788, column: 12, scope: !4799)
!4823 = !DILocation(line: 1788, column: 17, scope: !4799, atomGroup: 8, atomRank: 1)
!4824 = !DILocation(line: 1789, column: 5, scope: !4799, atomGroup: 9, atomRank: 1)
!4825 = !DILocation(line: 1790, column: 1, scope: !4799, atomGroup: 10, atomRank: 1)
!4826 = distinct !DISubprogram(name: "EftChain_SetParam3", scope: !139, file: !139, line: 1793, type: !4827, scopeLine: 1793, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4829, keyInstructions: true)
!4827 = !DISubroutineType(types: !4828)
!4828 = !{!51, !182, !51}
!4829 = !{!4830, !4831, !4832}
!4830 = !DILocalVariable(name: "task", arg: 1, scope: !4826, file: !139, line: 1793, type: !182)
!4831 = !DILocalVariable(name: "v", arg: 2, scope: !4826, file: !139, line: 1793, type: !51)
!4832 = !DILocalVariable(name: "w", scope: !4826, file: !139, line: 1794, type: !4447)
!4833 = !DILocation(line: 0, scope: !4826)
!4834 = !DILocation(line: 1796, column: 14, scope: !4835, atomGroup: 1, atomRank: 2)
!4835 = distinct !DILexicalBlock(scope: !4826, file: !139, line: 1796, column: 9)
!4836 = !DILocation(line: 1796, column: 14, scope: !4835, atomGroup: 1, atomRank: 1)
!4837 = !DILocation(line: 1799, column: 19, scope: !4838)
!4838 = distinct !DILexicalBlock(scope: !4826, file: !139, line: 1799, column: 9)
!4839 = !DILocation(line: 1799, column: 11, scope: !4838)
!4840 = !DILocation(line: 1799, column: 26, scope: !4838, atomGroup: 3, atomRank: 2)
!4841 = !DILocation(line: 1799, column: 9, scope: !4838, atomGroup: 3, atomRank: 1)
!4842 = !DILocation(line: 1802, column: 15, scope: !4826)
!4843 = !DILocation(line: 1802, column: 15, scope: !4826, atomGroup: 5, atomRank: 2)
!4844 = !DILocation(line: 1803, column: 14, scope: !4845)
!4845 = distinct !DILexicalBlock(scope: !4826, file: !139, line: 1803, column: 9)
!4846 = !DILocation(line: 1803, column: 20, scope: !4845)
!4847 = !DILocation(line: 1803, column: 20, scope: !4845, atomGroup: 6, atomRank: 2)
!4848 = !DILocation(line: 1803, column: 9, scope: !4845, atomGroup: 6, atomRank: 1)
!4849 = !DILocation(line: 1806, column: 8, scope: !4826)
!4850 = !DILocation(line: 1806, column: 15, scope: !4826, atomGroup: 8, atomRank: 1)
!4851 = !DILocation(line: 1807, column: 11, scope: !4852, atomGroup: 9, atomRank: 2)
!4852 = distinct !DILexicalBlock(scope: !4826, file: !139, line: 1807, column: 9)
!4853 = !DILocation(line: 1807, column: 11, scope: !4852, atomGroup: 9, atomRank: 1)
!4854 = !DILocation(line: 1809, column: 18, scope: !4855, atomGroup: 11, atomRank: 2)
!4855 = distinct !DILexicalBlock(scope: !4852, file: !139, line: 1809, column: 16)
!4856 = !DILocation(line: 1809, column: 18, scope: !4855, atomGroup: 11, atomRank: 1)
!4857 = !DILocation(line: 0, scope: !4852)
!4858 = !DILocation(line: 1813, column: 1, scope: !4826, atomGroup: 14, atomRank: 1)
!4859 = distinct !DISubprogram(name: "EftChain_SetParam5", scope: !139, file: !139, line: 1816, type: !4800, scopeLine: 1816, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4860, keyInstructions: true)
!4860 = !{!4861, !4862, !4863}
!4861 = !DILocalVariable(name: "task", arg: 1, scope: !4859, file: !139, line: 1816, type: !182)
!4862 = !DILocalVariable(name: "v", arg: 2, scope: !4859, file: !139, line: 1816, type: !20)
!4863 = !DILocalVariable(name: "w", scope: !4859, file: !139, line: 1817, type: !4447)
!4864 = !DILocation(line: 0, scope: !4859)
!4865 = !DILocation(line: 1819, column: 14, scope: !4866, atomGroup: 1, atomRank: 2)
!4866 = distinct !DILexicalBlock(scope: !4859, file: !139, line: 1819, column: 9)
!4867 = !DILocation(line: 1819, column: 14, scope: !4866, atomGroup: 1, atomRank: 1)
!4868 = !DILocation(line: 1822, column: 19, scope: !4869)
!4869 = distinct !DILexicalBlock(scope: !4859, file: !139, line: 1822, column: 9)
!4870 = !DILocation(line: 1822, column: 11, scope: !4869)
!4871 = !DILocation(line: 1822, column: 26, scope: !4869, atomGroup: 3, atomRank: 2)
!4872 = !DILocation(line: 1822, column: 9, scope: !4869, atomGroup: 3, atomRank: 1)
!4873 = !DILocation(line: 1825, column: 15, scope: !4859)
!4874 = !DILocation(line: 1825, column: 15, scope: !4859, atomGroup: 5, atomRank: 2)
!4875 = !DILocation(line: 1826, column: 14, scope: !4876)
!4876 = distinct !DILexicalBlock(scope: !4859, file: !139, line: 1826, column: 9)
!4877 = !DILocation(line: 1826, column: 20, scope: !4876)
!4878 = !DILocation(line: 1826, column: 20, scope: !4876, atomGroup: 6, atomRank: 2)
!4879 = !DILocation(line: 1826, column: 9, scope: !4876, atomGroup: 6, atomRank: 1)
!4880 = !DILocation(line: 1829, column: 8, scope: !4859)
!4881 = !DILocation(line: 1829, column: 15, scope: !4859, atomGroup: 8, atomRank: 1)
!4882 = !DILocation(line: 1830, column: 5, scope: !4859, atomGroup: 9, atomRank: 1)
!4883 = !DILocation(line: 1831, column: 1, scope: !4859, atomGroup: 10, atomRank: 1)
!4884 = distinct !DISubprogram(name: "EftChain_SetParam6", scope: !139, file: !139, line: 1834, type: !4800, scopeLine: 1834, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4885, keyInstructions: true)
!4885 = !{!4886, !4887, !4888}
!4886 = !DILocalVariable(name: "task", arg: 1, scope: !4884, file: !139, line: 1834, type: !182)
!4887 = !DILocalVariable(name: "v", arg: 2, scope: !4884, file: !139, line: 1834, type: !20)
!4888 = !DILocalVariable(name: "w", scope: !4884, file: !139, line: 1835, type: !4447)
!4889 = !DILocation(line: 0, scope: !4884)
!4890 = !DILocation(line: 1837, column: 14, scope: !4891, atomGroup: 1, atomRank: 2)
!4891 = distinct !DILexicalBlock(scope: !4884, file: !139, line: 1837, column: 9)
!4892 = !DILocation(line: 1837, column: 14, scope: !4891, atomGroup: 1, atomRank: 1)
!4893 = !DILocation(line: 1840, column: 19, scope: !4894)
!4894 = distinct !DILexicalBlock(scope: !4884, file: !139, line: 1840, column: 9)
!4895 = !DILocation(line: 1840, column: 11, scope: !4894)
!4896 = !DILocation(line: 1840, column: 26, scope: !4894, atomGroup: 3, atomRank: 2)
!4897 = !DILocation(line: 1840, column: 9, scope: !4894, atomGroup: 3, atomRank: 1)
!4898 = !DILocation(line: 1843, column: 15, scope: !4884)
!4899 = !DILocation(line: 1843, column: 15, scope: !4884, atomGroup: 5, atomRank: 2)
!4900 = !DILocation(line: 1844, column: 14, scope: !4901)
!4901 = distinct !DILexicalBlock(scope: !4884, file: !139, line: 1844, column: 9)
!4902 = !DILocation(line: 1844, column: 20, scope: !4901)
!4903 = !DILocation(line: 1844, column: 20, scope: !4901, atomGroup: 6, atomRank: 2)
!4904 = !DILocation(line: 1844, column: 9, scope: !4901, atomGroup: 6, atomRank: 1)
!4905 = !DILocation(line: 1847, column: 8, scope: !4884)
!4906 = !DILocation(line: 1847, column: 15, scope: !4884, atomGroup: 8, atomRank: 1)
!4907 = !DILocation(line: 1848, column: 5, scope: !4884, atomGroup: 9, atomRank: 1)
!4908 = !DILocation(line: 1849, column: 1, scope: !4884, atomGroup: 10, atomRank: 1)
!4909 = distinct !DISubprogram(name: "EftChain_SetRes", scope: !139, file: !139, line: 1856, type: !4910, scopeLine: 1856, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4912, keyInstructions: true)
!4910 = !DISubroutineType(types: !4911)
!4911 = !{!51, !182, !51, !51, !51}
!4912 = !{!4913, !4914, !4915, !4916, !4917}
!4913 = !DILocalVariable(name: "task", arg: 1, scope: !4909, file: !139, line: 1856, type: !182)
!4914 = !DILocalVariable(name: "a1", arg: 2, scope: !4909, file: !139, line: 1856, type: !51)
!4915 = !DILocalVariable(name: "a2", arg: 3, scope: !4909, file: !139, line: 1856, type: !51)
!4916 = !DILocalVariable(name: "a3", arg: 4, scope: !4909, file: !139, line: 1856, type: !51)
!4917 = !DILocalVariable(name: "w", scope: !4909, file: !139, line: 1857, type: !4447)
!4918 = !DILocation(line: 0, scope: !4909)
!4919 = !DILocation(line: 1859, column: 14, scope: !4920, atomGroup: 1, atomRank: 2)
!4920 = distinct !DILexicalBlock(scope: !4909, file: !139, line: 1859, column: 9)
!4921 = !DILocation(line: 1859, column: 14, scope: !4920, atomGroup: 1, atomRank: 1)
!4922 = !DILocation(line: 1862, column: 19, scope: !4923)
!4923 = distinct !DILexicalBlock(scope: !4909, file: !139, line: 1862, column: 9)
!4924 = !DILocation(line: 1862, column: 11, scope: !4923)
!4925 = !DILocation(line: 1862, column: 26, scope: !4923, atomGroup: 3, atomRank: 2)
!4926 = !DILocation(line: 1862, column: 9, scope: !4923, atomGroup: 3, atomRank: 1)
!4927 = !DILocation(line: 1865, column: 15, scope: !4909)
!4928 = !DILocation(line: 1865, column: 15, scope: !4909, atomGroup: 5, atomRank: 2)
!4929 = !DILocation(line: 1866, column: 14, scope: !4930)
!4930 = distinct !DILexicalBlock(scope: !4909, file: !139, line: 1866, column: 9)
!4931 = !DILocation(line: 1866, column: 20, scope: !4930)
!4932 = !DILocation(line: 1866, column: 20, scope: !4930, atomGroup: 6, atomRank: 2)
!4933 = !DILocation(line: 1866, column: 9, scope: !4930, atomGroup: 6, atomRank: 1)
!4934 = !DILocation(line: 1869, column: 197, scope: !4909)
!4935 = !DILocation(line: 1869, column: 5, scope: !4909)
!4936 = !DILocation(line: 1870, column: 5, scope: !4909, atomGroup: 8, atomRank: 1)
!4937 = !DILocation(line: 1871, column: 1, scope: !4909, atomGroup: 9, atomRank: 1)
!4938 = distinct !DISubprogram(name: "EftChain_SetViewOnly", scope: !139, file: !139, line: 1874, type: !4583, scopeLine: 1874, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4939, keyInstructions: true)
!4939 = !{!4940, !4941}
!4940 = !DILocalVariable(name: "task", arg: 1, scope: !4938, file: !139, line: 1874, type: !182)
!4941 = !DILocalVariable(name: "w", scope: !4938, file: !139, line: 1875, type: !4447)
!4942 = !DILocation(line: 0, scope: !4938)
!4943 = !DILocation(line: 1877, column: 14, scope: !4944, atomGroup: 1, atomRank: 2)
!4944 = distinct !DILexicalBlock(scope: !4938, file: !139, line: 1877, column: 9)
!4945 = !DILocation(line: 1877, column: 14, scope: !4944, atomGroup: 1, atomRank: 1)
!4946 = !DILocation(line: 1880, column: 19, scope: !4947)
!4947 = distinct !DILexicalBlock(scope: !4938, file: !139, line: 1880, column: 9)
!4948 = !DILocation(line: 1880, column: 11, scope: !4947)
!4949 = !DILocation(line: 1880, column: 26, scope: !4947, atomGroup: 3, atomRank: 2)
!4950 = !DILocation(line: 1880, column: 9, scope: !4947, atomGroup: 3, atomRank: 1)
!4951 = !DILocation(line: 1883, column: 15, scope: !4938)
!4952 = !DILocation(line: 1883, column: 15, scope: !4938, atomGroup: 5, atomRank: 2)
!4953 = !DILocation(line: 1884, column: 11, scope: !4954, atomGroup: 6, atomRank: 2)
!4954 = distinct !DILexicalBlock(scope: !4938, file: !139, line: 1884, column: 9)
!4955 = !DILocation(line: 1884, column: 11, scope: !4954, atomGroup: 6, atomRank: 1)
!4956 = !DILocation(line: 1887, column: 14, scope: !4957)
!4957 = distinct !DILexicalBlock(scope: !4938, file: !139, line: 1887, column: 9)
!4958 = !DILocation(line: 1887, column: 20, scope: !4957)
!4959 = !DILocation(line: 1887, column: 20, scope: !4957, atomGroup: 8, atomRank: 2)
!4960 = !DILocation(line: 1887, column: 9, scope: !4957, atomGroup: 8, atomRank: 1)
!4961 = !DILocation(line: 1890, column: 14, scope: !4938, atomGroup: 10, atomRank: 2)
!4962 = !DILocation(line: 1890, column: 14, scope: !4938, atomGroup: 10, atomRank: 1)
!4963 = !DILocation(line: 1891, column: 5, scope: !4938, atomGroup: 11, atomRank: 1)
!4964 = !DILocation(line: 1892, column: 1, scope: !4938, atomGroup: 12, atomRank: 1)
!4965 = distinct !DISubprogram(name: "EftChain_SetType", scope: !139, file: !139, line: 1895, type: !4827, scopeLine: 1895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4966, keyInstructions: true)
!4966 = !{!4967, !4968, !4969}
!4967 = !DILocalVariable(name: "task", arg: 1, scope: !4965, file: !139, line: 1895, type: !182)
!4968 = !DILocalVariable(name: "type", arg: 2, scope: !4965, file: !139, line: 1895, type: !51)
!4969 = !DILocalVariable(name: "w", scope: !4965, file: !139, line: 1896, type: !4447)
!4970 = !DILocation(line: 0, scope: !4965)
!4971 = !DILocation(line: 1898, column: 14, scope: !4972, atomGroup: 1, atomRank: 2)
!4972 = distinct !DILexicalBlock(scope: !4965, file: !139, line: 1898, column: 9)
!4973 = !DILocation(line: 1898, column: 14, scope: !4972, atomGroup: 1, atomRank: 1)
!4974 = !DILocation(line: 1901, column: 19, scope: !4975)
!4975 = distinct !DILexicalBlock(scope: !4965, file: !139, line: 1901, column: 9)
!4976 = !DILocation(line: 1901, column: 11, scope: !4975)
!4977 = !DILocation(line: 1901, column: 26, scope: !4975, atomGroup: 3, atomRank: 2)
!4978 = !DILocation(line: 1901, column: 9, scope: !4975, atomGroup: 3, atomRank: 1)
!4979 = !DILocation(line: 1904, column: 15, scope: !4965)
!4980 = !DILocation(line: 1904, column: 15, scope: !4965, atomGroup: 5, atomRank: 2)
!4981 = !DILocation(line: 1905, column: 11, scope: !4982, atomGroup: 6, atomRank: 2)
!4982 = distinct !DILexicalBlock(scope: !4965, file: !139, line: 1905, column: 9)
!4983 = !DILocation(line: 1905, column: 11, scope: !4982, atomGroup: 6, atomRank: 1)
!4984 = !DILocation(line: 1908, column: 14, scope: !4985)
!4985 = distinct !DILexicalBlock(scope: !4965, file: !139, line: 1908, column: 9)
!4986 = !DILocation(line: 1908, column: 20, scope: !4985)
!4987 = !DILocation(line: 1908, column: 20, scope: !4985, atomGroup: 8, atomRank: 2)
!4988 = !DILocation(line: 1908, column: 9, scope: !4985, atomGroup: 8, atomRank: 1)
!4989 = !DILocation(line: 1911, column: 15, scope: !4965, atomGroup: 10, atomRank: 2)
!4990 = !DILocation(line: 1911, column: 8, scope: !4965)
!4991 = !DILocation(line: 1911, column: 13, scope: !4965, atomGroup: 10, atomRank: 1)
!4992 = !DILocation(line: 1912, column: 5, scope: !4965, atomGroup: 11, atomRank: 1)
!4993 = !DILocation(line: 1913, column: 1, scope: !4965, atomGroup: 12, atomRank: 1)
!4994 = distinct !DISubprogram(name: "EftRay_Create", scope: !139, file: !139, line: 1920, type: !4995, scopeLine: 1920, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5018, keyInstructions: true)
!4995 = !DISubroutineType(types: !4996)
!4996 = !{!182, !4997}
!4997 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4998, size: 64)
!4998 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRayArg", file: !184, line: 162, baseType: !4999)
!4999 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRayArg", file: !184, line: 145, size: 768, elements: !5000)
!5000 = !{!5001, !5002, !5003, !5004, !5005, !5006, !5007, !5008, !5009, !5010, !5011, !5012, !5013, !5014, !5015, !5016}
!5001 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !4999, file: !184, line: 146, baseType: !298, size: 128, align: 128)
!5002 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !4999, file: !184, line: 147, baseType: !2634, size: 128, offset: 128)
!5003 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !4999, file: !184, line: 148, baseType: !20, size: 32, offset: 256)
!5004 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !4999, file: !184, line: 149, baseType: !20, size: 32, offset: 288)
!5005 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !4999, file: !184, line: 150, baseType: !20, size: 32, offset: 320)
!5006 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !4999, file: !184, line: 151, baseType: !20, size: 32, offset: 352)
!5007 = !DIDerivedType(tag: DW_TAG_member, name: "jitter", scope: !4999, file: !184, line: 152, baseType: !20, size: 32, offset: 384)
!5008 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !4999, file: !184, line: 153, baseType: !51, size: 32, offset: 416)
!5009 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !4999, file: !184, line: 154, baseType: !110, size: 32, offset: 448)
!5010 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !4999, file: !184, line: 155, baseType: !51, size: 32, offset: 480)
!5011 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !4999, file: !184, line: 156, baseType: !51, size: 32, offset: 512)
!5012 = !DIDerivedType(tag: DW_TAG_member, name: "space", scope: !4999, file: !184, line: 157, baseType: !51, size: 32, offset: 544)
!5013 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !4999, file: !184, line: 158, baseType: !51, size: 32, offset: 576)
!5014 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFrames", scope: !4999, file: !184, line: 159, baseType: !51, size: 32, offset: 608)
!5015 = !DIDerivedType(tag: DW_TAG_member, name: "autoKill", scope: !4999, file: !184, line: 160, baseType: !51, size: 32, offset: 640)
!5016 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !4999, file: !184, line: 161, baseType: !5017, size: 96, offset: 672)
!5017 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 96, elements: !396)
!5018 = !{!5019, !5020}
!5019 = !DILocalVariable(name: "arg", arg: 1, scope: !4994, file: !139, line: 1920, type: !4997)
!5020 = !DILocalVariable(name: "a", scope: !4994, file: !139, line: 1921, type: !4998)
!5021 = distinct !DIAssignID()
!5022 = !DILocation(line: 0, scope: !4994)
!5023 = !DILocation(line: 1921, column: 5, scope: !4994)
!5024 = !DILocation(line: 1923, column: 9, scope: !5025)
!5025 = distinct !DILexicalBlock(scope: !4994, file: !139, line: 1923, column: 9)
!5026 = !DILocation(line: 1923, column: 17, scope: !5025, atomGroup: 1, atomRank: 2)
!5027 = !DILocation(line: 1923, column: 17, scope: !5025, atomGroup: 1, atomRank: 1)
!5028 = !DILocation(line: 1926, column: 9, scope: !4994, atomGroup: 3, atomRank: 1)
!5029 = distinct !DIAssignID()
!5030 = !DILocation(line: 1927, column: 249, scope: !4994)
!5031 = !DILocation(line: 1927, column: 240, scope: !4994)
!5032 = !DILocation(line: 1927, column: 12, scope: !4994, atomGroup: 4, atomRank: 3)
!5033 = !DILocation(line: 1927, column: 12, scope: !4994, atomGroup: 4, atomRank: 2)
!5034 = !DILocation(line: 1927, column: 5, scope: !4994, atomGroup: 4, atomRank: 1)
!5035 = !DILocation(line: 1928, column: 1, scope: !4994)
!5036 = !DILocation(line: 1928, column: 1, scope: !4994, atomGroup: 5, atomRank: 1)
!5037 = distinct !DISubprogram(name: "EftRay_SetPos", scope: !139, file: !139, line: 1931, type: !5038, scopeLine: 1931, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5040, keyInstructions: true)
!5038 = !DISubroutineType(types: !5039)
!5039 = !{!51, !182, !298}
!5040 = !{!5041, !5042, !5043}
!5041 = !DILocalVariable(name: "task", arg: 1, scope: !5037, file: !139, line: 1931, type: !182)
!5042 = !DILocalVariable(name: "pos", arg: 2, scope: !5037, file: !139, line: 1931, type: !298)
!5043 = !DILocalVariable(name: "w", scope: !5037, file: !139, line: 1932, type: !5044)
!5044 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5045, size: 32)
!5045 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRayWork", file: !184, line: 209, baseType: !5046)
!5046 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRayWork", file: !184, line: 188, size: 10496, elements: !5047)
!5047 = !{!5048, !5062, !5063, !5064, !5065, !5066, !5067, !5068, !5069, !5070, !5071, !5072, !5073, !5074, !5075, !5076, !5077, !5078, !5079, !5080}
!5048 = !DIDerivedType(tag: DW_TAG_member, name: "ray", scope: !5046, file: !184, line: 189, baseType: !5049, size: 9216)
!5049 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5050, size: 9216, elements: !82)
!5050 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRay", file: !184, line: 171, baseType: !5051)
!5051 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRay", file: !184, line: 164, size: 192, elements: !5052)
!5052 = !{!5053, !5054, !5055, !5056, !5057, !5058, !5059, !5060, !5061}
!5053 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !5051, file: !184, line: 165, baseType: !40, size: 8)
!5054 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !5051, file: !184, line: 165, baseType: !40, size: 8, offset: 8)
!5055 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !5051, file: !184, line: 165, baseType: !40, size: 8, offset: 16)
!5056 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !5051, file: !184, line: 165, baseType: !40, size: 8, offset: 24)
!5057 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !5051, file: !184, line: 166, baseType: !20, size: 32, offset: 32)
!5058 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !5051, file: !184, line: 167, baseType: !20, size: 32, offset: 64)
!5059 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !5051, file: !184, line: 168, baseType: !20, size: 32, offset: 96)
!5060 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !5051, file: !184, line: 169, baseType: !20, size: 32, offset: 128)
!5061 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !5051, file: !184, line: 170, baseType: !20, size: 32, offset: 160)
!5062 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !5046, file: !184, line: 190, baseType: !298, size: 128, align: 128, offset: 9216)
!5063 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !5046, file: !184, line: 191, baseType: !298, size: 128, align: 128, offset: 9344)
!5064 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !5046, file: !184, line: 192, baseType: !220, size: 512, offset: 9472)
!5065 = !DIDerivedType(tag: DW_TAG_member, name: "shrink", scope: !5046, file: !184, line: 193, baseType: !20, size: 32, offset: 9984)
!5066 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !5046, file: !184, line: 194, baseType: !20, size: 32, offset: 10016)
!5067 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !5046, file: !184, line: 195, baseType: !20, size: 32, offset: 10048)
!5068 = !DIDerivedType(tag: DW_TAG_member, name: "alphaStep", scope: !5046, file: !184, line: 196, baseType: !20, size: 32, offset: 10080)
!5069 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !5046, file: !184, line: 197, baseType: !20, size: 32, offset: 10112)
!5070 = !DIDerivedType(tag: DW_TAG_member, name: "jitter", scope: !5046, file: !184, line: 198, baseType: !20, size: 32, offset: 10144)
!5071 = !DIDerivedType(tag: DW_TAG_member, name: "alphaRange", scope: !5046, file: !184, line: 199, baseType: !51, size: 32, offset: 10176)
!5072 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5046, file: !184, line: 200, baseType: !51, size: 32, offset: 10208)
!5073 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !5046, file: !184, line: 201, baseType: !51, size: 32, offset: 10240)
!5074 = !DIDerivedType(tag: DW_TAG_member, name: "space", scope: !5046, file: !184, line: 202, baseType: !51, size: 32, offset: 10272)
!5075 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !5046, file: !184, line: 203, baseType: !110, size: 32, offset: 10304)
!5076 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !5046, file: !184, line: 204, baseType: !51, size: 32, offset: 10336)
!5077 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !5046, file: !184, line: 205, baseType: !51, size: 32, offset: 10368)
!5078 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5046, file: !184, line: 206, baseType: !51, size: 32, offset: 10400)
!5079 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !5046, file: !184, line: 207, baseType: !40, size: 8, offset: 10432)
!5080 = !DIDerivedType(tag: DW_TAG_member, name: "unk519", scope: !5046, file: !184, line: 208, baseType: !189, size: 56, offset: 10440)
!5081 = !DILocation(line: 0, scope: !5037)
!5082 = !DILocation(line: 1934, column: 9, scope: !5083)
!5083 = distinct !DILexicalBlock(scope: !5037, file: !139, line: 1934, column: 9)
!5084 = !DILocation(line: 1934, column: 17, scope: !5083, atomGroup: 1, atomRank: 2)
!5085 = !DILocation(line: 1934, column: 17, scope: !5083, atomGroup: 1, atomRank: 1)
!5086 = !DILocation(line: 1940, column: 15, scope: !5087)
!5087 = distinct !DILexicalBlock(scope: !5037, file: !139, line: 1940, column: 9)
!5088 = !DILocation(line: 1940, column: 21, scope: !5087)
!5089 = !DILocation(line: 1940, column: 21, scope: !5087, atomGroup: 5, atomRank: 2)
!5090 = !DILocation(line: 1940, column: 21, scope: !5087, atomGroup: 5, atomRank: 1)
!5091 = !DILocation(line: 1943, column: 19, scope: !5092)
!5092 = distinct !DILexicalBlock(scope: !5037, file: !139, line: 1943, column: 9)
!5093 = !DILocation(line: 1943, column: 11, scope: !5092)
!5094 = !DILocation(line: 1943, column: 26, scope: !5092, atomGroup: 7, atomRank: 2)
!5095 = !DILocation(line: 1943, column: 9, scope: !5092, atomGroup: 7, atomRank: 1)
!5096 = !DILocation(line: 1946, column: 15, scope: !5037)
!5097 = !DILocation(line: 1946, column: 15, scope: !5037, atomGroup: 9, atomRank: 2)
!5098 = !DILocation(line: 1947, column: 13, scope: !5099)
!5099 = distinct !DILexicalBlock(scope: !5037, file: !139, line: 1947, column: 9)
!5100 = !DILocation(line: 1947, column: 27, scope: !5099, atomGroup: 10, atomRank: 1)
!5101 = !DILocation(line: 1950, column: 43, scope: !5037)
!5102 = !DILocation(line: 1950, column: 15, scope: !5037)
!5103 = !DILocation(line: 1950, column: 5, scope: !5037)
!5104 = !DILocation(line: 1951, column: 5, scope: !5037, atomGroup: 13, atomRank: 1)
!5105 = !DILocation(line: 1952, column: 1, scope: !5037, atomGroup: 14, atomRank: 1)
!5106 = distinct !DISubprogram(name: "EftRay_Update", scope: !139, file: !139, line: 2133, type: !180, scopeLine: 2133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5107, keyInstructions: true)
!5107 = !{!5108, !5109, !5110, !5112, !5113, !5114}
!5108 = !DILocalVariable(name: "task", arg: 1, scope: !5106, file: !139, line: 2133, type: !182)
!5109 = !DILocalVariable(name: "w", scope: !5106, file: !139, line: 2134, type: !5044)
!5110 = !DILocalVariable(name: "ray", scope: !5106, file: !139, line: 2135, type: !5111)
!5111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5050, size: 32)
!5112 = !DILocalVariable(name: "turn", scope: !5106, file: !139, line: 2136, type: !20)
!5113 = !DILocalVariable(name: "i", scope: !5106, file: !139, line: 2137, type: !51)
!5114 = !DILocalVariable(name: "n", scope: !5115, file: !139, line: 2178, type: !51)
!5115 = distinct !DILexicalBlock(scope: !5116, file: !139, line: 2177, column: 17)
!5116 = distinct !DILexicalBlock(scope: !5106, file: !139, line: 2167, column: 22)
!5117 = !DILocation(line: 0, scope: !5106)
!5118 = !DILocation(line: 2134, column: 43, scope: !5106)
!5119 = !DILocation(line: 2134, column: 43, scope: !5106, atomGroup: 1, atomRank: 2)
!5120 = !DILocation(line: 2139, column: 37, scope: !5121)
!5121 = distinct !DILexicalBlock(scope: !5106, file: !139, line: 2139, column: 9)
!5122 = !DILocation(line: 2139, column: 47, scope: !5121)
!5123 = !DILocation(line: 2139, column: 44, scope: !5121)
!5124 = !DILocation(line: 2139, column: 9, scope: !5121)
!5125 = !DILocation(line: 2139, column: 9, scope: !5121, atomGroup: 2, atomRank: 2)
!5126 = !DILocation(line: 2139, column: 9, scope: !5121, atomGroup: 2, atomRank: 1)
!5127 = !DILocation(line: 2142, column: 12, scope: !5128)
!5128 = distinct !DILexicalBlock(scope: !5106, file: !139, line: 2142, column: 9)
!5129 = !DILocation(line: 2142, column: 18, scope: !5128, atomGroup: 4, atomRank: 2)
!5130 = !DILocation(line: 2142, column: 18, scope: !5128, atomGroup: 4, atomRank: 1)
!5131 = !DILocation(line: 2143, column: 17, scope: !5132, atomGroup: 5, atomRank: 2)
!5132 = distinct !DILexicalBlock(scope: !5128, file: !139, line: 2142, column: 23)
!5133 = !DILocation(line: 2143, column: 17, scope: !5132, atomGroup: 5, atomRank: 1)
!5134 = !DILocation(line: 2144, column: 9, scope: !5132, atomGroup: 6, atomRank: 1)
!5135 = !DILocation(line: 2146, column: 12, scope: !5136)
!5136 = distinct !DILexicalBlock(scope: !5106, file: !139, line: 2146, column: 9)
!5137 = !DILocation(line: 2146, column: 18, scope: !5136)
!5138 = !DILocation(line: 2146, column: 18, scope: !5136, atomGroup: 7, atomRank: 2)
!5139 = !DILocation(line: 2146, column: 18, scope: !5136, atomGroup: 7, atomRank: 1)
!5140 = !DILocation(line: 2147, column: 12, scope: !5141)
!5141 = distinct !DILexicalBlock(scope: !5136, file: !139, line: 2146, column: 26)
!5142 = !DILocation(line: 2147, column: 17, scope: !5141)
!5143 = !DILocation(line: 2147, column: 17, scope: !5141, atomGroup: 8, atomRank: 2)
!5144 = !DILocation(line: 2147, column: 17, scope: !5141, atomGroup: 8, atomRank: 1)
!5145 = !DILocation(line: 2148, column: 21, scope: !5146, atomGroup: 9, atomRank: 2)
!5146 = distinct !DILexicalBlock(scope: !5141, file: !139, line: 2148, column: 13)
!5147 = !DILocation(line: 2148, column: 21, scope: !5146, atomGroup: 9, atomRank: 1)
!5148 = !DILocation(line: 2149, column: 21, scope: !5149, atomGroup: 10, atomRank: 1)
!5149 = distinct !DILexicalBlock(scope: !5146, file: !139, line: 2148, column: 31)
!5150 = !DILocation(line: 2150, column: 22, scope: !5149, atomGroup: 11, atomRank: 2)
!5151 = !DILocation(line: 2150, column: 22, scope: !5149, atomGroup: 11, atomRank: 1)
!5152 = !DILocation(line: 2151, column: 9, scope: !5149)
!5153 = !DILocation(line: 2153, column: 12, scope: !5154)
!5154 = distinct !DILexicalBlock(scope: !5106, file: !139, line: 2153, column: 9)
!5155 = !DILocation(line: 2153, column: 18, scope: !5154)
!5156 = !DILocation(line: 2153, column: 18, scope: !5154, atomGroup: 12, atomRank: 2)
!5157 = !DILocation(line: 2153, column: 18, scope: !5154, atomGroup: 12, atomRank: 1)
!5158 = !DILocation(line: 2154, column: 24, scope: !5159)
!5159 = distinct !DILexicalBlock(scope: !5154, file: !139, line: 2153, column: 26)
!5160 = !DILocation(line: 2154, column: 12, scope: !5159)
!5161 = !DILocation(line: 2154, column: 18, scope: !5159)
!5162 = !DILocation(line: 2154, column: 18, scope: !5159, atomGroup: 13, atomRank: 2)
!5163 = !DILocation(line: 2154, column: 18, scope: !5159, atomGroup: 13, atomRank: 1)
!5164 = !DILocation(line: 2155, column: 22, scope: !5165, atomGroup: 14, atomRank: 2)
!5165 = distinct !DILexicalBlock(scope: !5159, file: !139, line: 2155, column: 13)
!5166 = !DILocation(line: 2155, column: 22, scope: !5165, atomGroup: 14, atomRank: 1)
!5167 = !DILocation(line: 2156, column: 22, scope: !5168, atomGroup: 15, atomRank: 1)
!5168 = distinct !DILexicalBlock(scope: !5165, file: !139, line: 2155, column: 32)
!5169 = !DILocation(line: 2157, column: 22, scope: !5168, atomGroup: 16, atomRank: 2)
!5170 = !DILocation(line: 2157, column: 22, scope: !5168, atomGroup: 16, atomRank: 1)
!5171 = !DILocation(line: 2158, column: 26, scope: !5172)
!5172 = distinct !DILexicalBlock(scope: !5168, file: !139, line: 2158, column: 17)
!5173 = !DILocation(line: 2158, column: 26, scope: !5172, atomGroup: 17, atomRank: 2)
!5174 = !DILocation(line: 2158, column: 26, scope: !5172, atomGroup: 17, atomRank: 1)
!5175 = !DILocation(line: 2159, column: 26, scope: !5176, atomGroup: 18, atomRank: 2)
!5176 = distinct !DILexicalBlock(scope: !5172, file: !139, line: 2158, column: 34)
!5177 = !DILocation(line: 2159, column: 26, scope: !5176, atomGroup: 18, atomRank: 1)
!5178 = !DILocation(line: 2160, column: 13, scope: !5176)
!5179 = !DILocation(line: 2163, column: 12, scope: !5180)
!5180 = distinct !DILexicalBlock(scope: !5106, file: !139, line: 2163, column: 9)
!5181 = !DILocation(line: 2163, column: 18, scope: !5180)
!5182 = !DILocation(line: 2163, column: 18, scope: !5180, atomGroup: 19, atomRank: 2)
!5183 = !DILocation(line: 2163, column: 18, scope: !5180, atomGroup: 19, atomRank: 1)
!5184 = !DILocation(line: 2164, column: 9, scope: !5185)
!5185 = distinct !DILexicalBlock(scope: !5180, file: !139, line: 2163, column: 26)
!5186 = !DILocation(line: 2165, column: 9, scope: !5185, atomGroup: 20, atomRank: 1)
!5187 = !DILocation(line: 2167, column: 16, scope: !5106)
!5188 = !DILocation(line: 2167, column: 16, scope: !5106, atomGroup: 21, atomRank: 2)
!5189 = !DILocation(line: 2167, column: 5, scope: !5106, atomGroup: 21, atomRank: 1)
!5190 = !DILocation(line: 2169, column: 30, scope: !5116)
!5191 = !DILocation(line: 2169, column: 16, scope: !5116)
!5192 = !DILocation(line: 2169, column: 24, scope: !5116)
!5193 = !DILocation(line: 2169, column: 24, scope: !5116, atomGroup: 22, atomRank: 2)
!5194 = !DILocation(line: 2169, column: 24, scope: !5116, atomGroup: 22, atomRank: 1)
!5195 = !DILocation(line: 2170, column: 28, scope: !5196, atomGroup: 23, atomRank: 2)
!5196 = distinct !DILexicalBlock(scope: !5116, file: !139, line: 2170, column: 17)
!5197 = !DILocation(line: 2170, column: 28, scope: !5196, atomGroup: 23, atomRank: 1)
!5198 = !DILocation(line: 2171, column: 28, scope: !5199, atomGroup: 24, atomRank: 1)
!5199 = distinct !DILexicalBlock(scope: !5196, file: !139, line: 2170, column: 38)
!5200 = !DILocation(line: 2172, column: 13, scope: !5199)
!5201 = !DILocation(line: 2175, column: 44, scope: !5116)
!5202 = !DILocation(line: 2175, column: 56, scope: !5116)
!5203 = !DILocation(line: 2175, column: 38, scope: !5116)
!5204 = !DILocation(line: 2175, column: 63, scope: !5116)
!5205 = !DILocation(line: 2175, column: 79, scope: !5116)
!5206 = !DILocation(line: 2175, column: 20, scope: !5116, atomGroup: 26, atomRank: 2)
!5207 = !DILocation(line: 2175, column: 134, scope: !5208)
!5208 = distinct !DILexicalBlock(scope: !5116, file: !139, line: 2175, column: 113)
!5209 = !DILocation(line: 2175, column: 127, scope: !5208, atomGroup: 345, atomRank: 1)
!5210 = !DILocation(line: 2175, column: 113, scope: !5116, atomGroup: 346, atomRank: 1)
!5211 = !DILocation(line: 2175, column: 164, scope: !5212)
!5212 = distinct !DILexicalBlock(scope: !5208, file: !139, line: 2175, column: 153)
!5213 = !DILocation(line: 2175, column: 183, scope: !5212)
!5214 = !DILocation(line: 2175, column: 176, scope: !5212, atomGroup: 31, atomRank: 3)
!5215 = !DILocation(line: 2175, column: 164, scope: !5212, atomGroup: 31, atomRank: 2)
!5216 = !DILocation(line: 2175, column: 160, scope: !5212)
!5217 = !DILocation(line: 2175, column: 162, scope: !5212, atomGroup: 31, atomRank: 1)
!5218 = !DILocation(line: 2175, column: 231, scope: !5212)
!5219 = !DILocation(line: 2175, column: 237, scope: !5212)
!5220 = !DILocation(line: 2175, column: 208, scope: !5212, atomGroup: 32, atomRank: 2)
!5221 = !DILocation(line: 2175, column: 206, scope: !5212, atomGroup: 32, atomRank: 1)
!5222 = !DILocation(line: 2175, column: 142, scope: !5208, atomGroup: 33, atomRank: 2)
!5223 = !DILocation(line: 2175, column: 149, scope: !5208, atomGroup: 34, atomRank: 2)
!5224 = !DILocation(line: 2175, column: 127, scope: !5208, atomGroup: 29, atomRank: 1)
!5225 = !DILocation(line: 2175, column: 113, scope: !5116, atomGroup: 30, atomRank: 1)
!5226 = distinct !{!5226, !5227, !5228}
!5227 = !DILocation(line: 2175, column: 113, scope: !5116)
!5228 = !DILocation(line: 2175, column: 246, scope: !5116)
!5229 = !DILocation(line: 2178, column: 49, scope: !5115)
!5230 = !DILocation(line: 2178, column: 21, scope: !5115, atomGroup: 37, atomRank: 2)
!5231 = !DILocation(line: 0, scope: !5115)
!5232 = !DILocation(line: 2180, column: 48, scope: !5233)
!5233 = distinct !DILexicalBlock(scope: !5115, file: !139, line: 2180, column: 17)
!5234 = !DILocation(line: 2180, column: 17, scope: !5233)
!5235 = !DILocation(line: 2180, column: 55, scope: !5233, atomGroup: 38, atomRank: 2)
!5236 = !DILocation(line: 2180, column: 55, scope: !5233, atomGroup: 38, atomRank: 1)
!5237 = !DILocation(line: 2181, column: 78, scope: !5238)
!5238 = distinct !DILexicalBlock(scope: !5233, file: !139, line: 2180, column: 61)
!5239 = !DILocation(line: 2181, column: 47, scope: !5238)
!5240 = !DILocation(line: 2181, column: 22, scope: !5238)
!5241 = !DILocation(line: 2181, column: 19, scope: !5238, atomGroup: 39, atomRank: 2)
!5242 = !DILocation(line: 2182, column: 13, scope: !5238)
!5243 = !DILocation(line: 2183, column: 19, scope: !5244, atomGroup: 40, atomRank: 2)
!5244 = distinct !DILexicalBlock(scope: !5115, file: !139, line: 2183, column: 17)
!5245 = !DILocation(line: 2183, column: 19, scope: !5244, atomGroup: 40, atomRank: 1)
!5246 = !DILocation(line: 2184, column: 20, scope: !5247)
!5247 = distinct !DILexicalBlock(scope: !5244, file: !139, line: 2183, column: 25)
!5248 = !DILocation(line: 2184, column: 25, scope: !5247, atomGroup: 41, atomRank: 1)
!5249 = !DILocation(line: 2185, column: 20, scope: !5247)
!5250 = !DILocation(line: 2185, column: 26, scope: !5247, atomGroup: 42, atomRank: 1)
!5251 = !DILocation(line: 2186, column: 13, scope: !5247)
!5252 = !DILocation(line: 2187, column: 44, scope: !5115)
!5253 = !DILocation(line: 2187, column: 56, scope: !5115)
!5254 = !DILocation(line: 2187, column: 38, scope: !5115)
!5255 = !DILocation(line: 2187, column: 63, scope: !5115)
!5256 = !DILocation(line: 2187, column: 79, scope: !5115)
!5257 = !DILocation(line: 2187, column: 20, scope: !5115, atomGroup: 43, atomRank: 2)
!5258 = !DILocation(line: 2187, column: 134, scope: !5259)
!5259 = distinct !DILexicalBlock(scope: !5115, file: !139, line: 2187, column: 113)
!5260 = !DILocation(line: 2187, column: 127, scope: !5259, atomGroup: 343, atomRank: 1)
!5261 = !DILocation(line: 2187, column: 113, scope: !5115, atomGroup: 344, atomRank: 1)
!5262 = !DILocation(line: 2187, column: 164, scope: !5263)
!5263 = distinct !DILexicalBlock(scope: !5259, file: !139, line: 2187, column: 153)
!5264 = !DILocation(line: 2187, column: 183, scope: !5263)
!5265 = !DILocation(line: 2187, column: 176, scope: !5263, atomGroup: 48, atomRank: 3)
!5266 = !DILocation(line: 2187, column: 164, scope: !5263, atomGroup: 48, atomRank: 2)
!5267 = !DILocation(line: 2187, column: 160, scope: !5263)
!5268 = !DILocation(line: 2187, column: 162, scope: !5263, atomGroup: 48, atomRank: 1)
!5269 = !DILocation(line: 2187, column: 231, scope: !5263)
!5270 = !DILocation(line: 2187, column: 237, scope: !5263)
!5271 = !DILocation(line: 2187, column: 208, scope: !5263, atomGroup: 49, atomRank: 2)
!5272 = !DILocation(line: 2187, column: 206, scope: !5263, atomGroup: 49, atomRank: 1)
!5273 = !DILocation(line: 2187, column: 142, scope: !5259, atomGroup: 50, atomRank: 2)
!5274 = !DILocation(line: 2187, column: 149, scope: !5259, atomGroup: 51, atomRank: 2)
!5275 = !DILocation(line: 2187, column: 127, scope: !5259, atomGroup: 46, atomRank: 1)
!5276 = !DILocation(line: 2187, column: 113, scope: !5115, atomGroup: 47, atomRank: 1)
!5277 = distinct !{!5277, !5278, !5279}
!5278 = !DILocation(line: 2187, column: 113, scope: !5115)
!5279 = !DILocation(line: 2187, column: 246, scope: !5115)
!5280 = !DILocation(line: 2191, column: 17, scope: !5281)
!5281 = distinct !DILexicalBlock(scope: !5116, file: !139, line: 2191, column: 17)
!5282 = !DILocation(line: 2191, column: 17, scope: !5281, atomGroup: 54, atomRank: 2)
!5283 = !DILocation(line: 2191, column: 17, scope: !5281, atomGroup: 54, atomRank: 1)
!5284 = !DILocation(line: 2192, column: 20, scope: !5285)
!5285 = distinct !DILexicalBlock(scope: !5281, file: !139, line: 2191, column: 36)
!5286 = !DILocation(line: 2192, column: 25, scope: !5285, atomGroup: 55, atomRank: 1)
!5287 = !DILocation(line: 2193, column: 20, scope: !5285)
!5288 = !DILocation(line: 2193, column: 26, scope: !5285, atomGroup: 56, atomRank: 1)
!5289 = !DILocation(line: 2194, column: 13, scope: !5285)
!5290 = !DILocation(line: 2195, column: 44, scope: !5116)
!5291 = !DILocation(line: 2195, column: 56, scope: !5116)
!5292 = !DILocation(line: 2195, column: 38, scope: !5116)
!5293 = !DILocation(line: 2195, column: 63, scope: !5116)
!5294 = !DILocation(line: 2195, column: 79, scope: !5116)
!5295 = !DILocation(line: 2195, column: 20, scope: !5116, atomGroup: 57, atomRank: 2)
!5296 = !DILocation(line: 2195, column: 134, scope: !5297)
!5297 = distinct !DILexicalBlock(scope: !5116, file: !139, line: 2195, column: 113)
!5298 = !DILocation(line: 2195, column: 127, scope: !5297, atomGroup: 341, atomRank: 1)
!5299 = !DILocation(line: 2195, column: 113, scope: !5116, atomGroup: 342, atomRank: 1)
!5300 = !DILocation(line: 2195, column: 164, scope: !5301)
!5301 = distinct !DILexicalBlock(scope: !5297, file: !139, line: 2195, column: 153)
!5302 = !DILocation(line: 2195, column: 183, scope: !5301)
!5303 = !DILocation(line: 2195, column: 176, scope: !5301, atomGroup: 62, atomRank: 3)
!5304 = !DILocation(line: 2195, column: 164, scope: !5301, atomGroup: 62, atomRank: 2)
!5305 = !DILocation(line: 2195, column: 160, scope: !5301)
!5306 = !DILocation(line: 2195, column: 162, scope: !5301, atomGroup: 62, atomRank: 1)
!5307 = !DILocation(line: 2195, column: 231, scope: !5301)
!5308 = !DILocation(line: 2195, column: 237, scope: !5301)
!5309 = !DILocation(line: 2195, column: 208, scope: !5301, atomGroup: 63, atomRank: 2)
!5310 = !DILocation(line: 2195, column: 206, scope: !5301, atomGroup: 63, atomRank: 1)
!5311 = !DILocation(line: 2195, column: 142, scope: !5297, atomGroup: 64, atomRank: 2)
!5312 = !DILocation(line: 2195, column: 149, scope: !5297, atomGroup: 65, atomRank: 2)
!5313 = !DILocation(line: 2195, column: 127, scope: !5297, atomGroup: 60, atomRank: 1)
!5314 = !DILocation(line: 2195, column: 113, scope: !5116, atomGroup: 61, atomRank: 1)
!5315 = distinct !{!5315, !5316, !5317}
!5316 = !DILocation(line: 2195, column: 113, scope: !5116)
!5317 = !DILocation(line: 2195, column: 246, scope: !5116)
!5318 = !DILocation(line: 2198, column: 1, scope: !5106, atomGroup: 68, atomRank: 1)
!5319 = distinct !DISubprogram(name: "EftRay_Kill", scope: !139, file: !139, line: 1955, type: !4583, scopeLine: 1955, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5320, keyInstructions: true)
!5320 = !{!5321, !5322}
!5321 = !DILocalVariable(name: "task", arg: 1, scope: !5319, file: !139, line: 1955, type: !182)
!5322 = !DILocalVariable(name: "w", scope: !5319, file: !139, line: 1956, type: !5044)
!5323 = !DILocation(line: 0, scope: !5319)
!5324 = !DILocation(line: 1958, column: 9, scope: !5325)
!5325 = distinct !DILexicalBlock(scope: !5319, file: !139, line: 1958, column: 9)
!5326 = !DILocation(line: 1958, column: 17, scope: !5325, atomGroup: 1, atomRank: 2)
!5327 = !DILocation(line: 1958, column: 17, scope: !5325, atomGroup: 1, atomRank: 1)
!5328 = !DILocation(line: 1964, column: 15, scope: !5329)
!5329 = distinct !DILexicalBlock(scope: !5319, file: !139, line: 1964, column: 9)
!5330 = !DILocation(line: 1964, column: 21, scope: !5329)
!5331 = !DILocation(line: 1964, column: 21, scope: !5329, atomGroup: 5, atomRank: 2)
!5332 = !DILocation(line: 1964, column: 21, scope: !5329, atomGroup: 5, atomRank: 1)
!5333 = !DILocation(line: 1967, column: 19, scope: !5334)
!5334 = distinct !DILexicalBlock(scope: !5319, file: !139, line: 1967, column: 9)
!5335 = !DILocation(line: 1967, column: 11, scope: !5334)
!5336 = !DILocation(line: 1967, column: 26, scope: !5334, atomGroup: 7, atomRank: 2)
!5337 = !DILocation(line: 1967, column: 9, scope: !5334, atomGroup: 7, atomRank: 1)
!5338 = !DILocation(line: 1970, column: 15, scope: !5319)
!5339 = !DILocation(line: 1970, column: 15, scope: !5319, atomGroup: 9, atomRank: 2)
!5340 = !DILocation(line: 1971, column: 8, scope: !5319)
!5341 = !DILocation(line: 1971, column: 14, scope: !5319)
!5342 = !DILocation(line: 1971, column: 14, scope: !5319, atomGroup: 10, atomRank: 2)
!5343 = !DILocation(line: 1971, column: 14, scope: !5319, atomGroup: 10, atomRank: 1)
!5344 = !DILocation(line: 1972, column: 5, scope: !5319, atomGroup: 11, atomRank: 1)
!5345 = !DILocation(line: 1973, column: 1, scope: !5319, atomGroup: 12, atomRank: 1)
!5346 = distinct !DISubprogram(name: "EftRay_SetType", scope: !139, file: !139, line: 1976, type: !4827, scopeLine: 1976, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5347, keyInstructions: true)
!5347 = !{!5348, !5349, !5350}
!5348 = !DILocalVariable(name: "task", arg: 1, scope: !5346, file: !139, line: 1976, type: !182)
!5349 = !DILocalVariable(name: "type", arg: 2, scope: !5346, file: !139, line: 1976, type: !51)
!5350 = !DILocalVariable(name: "w", scope: !5346, file: !139, line: 1977, type: !5044)
!5351 = !DILocation(line: 0, scope: !5346)
!5352 = !DILocation(line: 1979, column: 9, scope: !5353)
!5353 = distinct !DILexicalBlock(scope: !5346, file: !139, line: 1979, column: 9)
!5354 = !DILocation(line: 1979, column: 17, scope: !5353, atomGroup: 1, atomRank: 2)
!5355 = !DILocation(line: 1979, column: 17, scope: !5353, atomGroup: 1, atomRank: 1)
!5356 = !DILocation(line: 1985, column: 15, scope: !5357)
!5357 = distinct !DILexicalBlock(scope: !5346, file: !139, line: 1985, column: 9)
!5358 = !DILocation(line: 1985, column: 21, scope: !5357)
!5359 = !DILocation(line: 1985, column: 21, scope: !5357, atomGroup: 5, atomRank: 2)
!5360 = !DILocation(line: 1985, column: 21, scope: !5357, atomGroup: 5, atomRank: 1)
!5361 = !DILocation(line: 1988, column: 19, scope: !5362)
!5362 = distinct !DILexicalBlock(scope: !5346, file: !139, line: 1988, column: 9)
!5363 = !DILocation(line: 1988, column: 11, scope: !5362)
!5364 = !DILocation(line: 1988, column: 26, scope: !5362, atomGroup: 7, atomRank: 2)
!5365 = !DILocation(line: 1988, column: 9, scope: !5362, atomGroup: 7, atomRank: 1)
!5366 = !DILocation(line: 1991, column: 15, scope: !5346)
!5367 = !DILocation(line: 1991, column: 15, scope: !5346, atomGroup: 9, atomRank: 2)
!5368 = !DILocation(line: 1992, column: 15, scope: !5346, atomGroup: 10, atomRank: 2)
!5369 = !DILocation(line: 1992, column: 8, scope: !5346)
!5370 = !DILocation(line: 1992, column: 13, scope: !5346, atomGroup: 10, atomRank: 1)
!5371 = !DILocation(line: 1993, column: 5, scope: !5346, atomGroup: 11, atomRank: 1)
!5372 = !DILocation(line: 1994, column: 1, scope: !5346, atomGroup: 12, atomRank: 1)
!5373 = distinct !DISubprogram(name: "EftRay_IsAlive", scope: !139, file: !139, line: 1997, type: !4583, scopeLine: 1997, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5374, keyInstructions: true)
!5374 = !{!5375, !5376}
!5375 = !DILocalVariable(name: "task", arg: 1, scope: !5373, file: !139, line: 1997, type: !182)
!5376 = !DILocalVariable(name: "w", scope: !5373, file: !139, line: 1998, type: !5044)
!5377 = !DILocation(line: 0, scope: !5373)
!5378 = !DILocation(line: 2000, column: 9, scope: !5379)
!5379 = distinct !DILexicalBlock(scope: !5373, file: !139, line: 2000, column: 9)
!5380 = !DILocation(line: 2000, column: 17, scope: !5379, atomGroup: 1, atomRank: 2)
!5381 = !DILocation(line: 2000, column: 17, scope: !5379, atomGroup: 1, atomRank: 1)
!5382 = !DILocation(line: 2006, column: 15, scope: !5383)
!5383 = distinct !DILexicalBlock(scope: !5373, file: !139, line: 2006, column: 9)
!5384 = !DILocation(line: 2006, column: 21, scope: !5383)
!5385 = !DILocation(line: 2006, column: 21, scope: !5383, atomGroup: 5, atomRank: 2)
!5386 = !DILocation(line: 2006, column: 21, scope: !5383, atomGroup: 5, atomRank: 1)
!5387 = !DILocation(line: 2009, column: 19, scope: !5388)
!5388 = distinct !DILexicalBlock(scope: !5373, file: !139, line: 2009, column: 9)
!5389 = !DILocation(line: 2009, column: 11, scope: !5388)
!5390 = !DILocation(line: 2009, column: 26, scope: !5388, atomGroup: 7, atomRank: 2)
!5391 = !DILocation(line: 2009, column: 9, scope: !5388, atomGroup: 7, atomRank: 1)
!5392 = !DILocation(line: 2012, column: 15, scope: !5373)
!5393 = !DILocation(line: 2012, column: 15, scope: !5373, atomGroup: 9, atomRank: 2)
!5394 = !DILocation(line: 2013, column: 12, scope: !5395)
!5395 = distinct !DILexicalBlock(scope: !5373, file: !139, line: 2013, column: 9)
!5396 = !DILocation(line: 2013, column: 18, scope: !5395)
!5397 = !DILocation(line: 2013, column: 18, scope: !5395, atomGroup: 10, atomRank: 2)
!5398 = !DILocation(line: 2013, column: 18, scope: !5395, atomGroup: 10, atomRank: 1)
!5399 = !DILocation(line: 2014, column: 18, scope: !5400, atomGroup: 11, atomRank: 2)
!5400 = distinct !DILexicalBlock(scope: !5395, file: !139, line: 2013, column: 26)
!5401 = !DILocation(line: 2014, column: 18, scope: !5400, atomGroup: 11, atomRank: 1)
!5402 = !DILocation(line: 2015, column: 9, scope: !5400, atomGroup: 12, atomRank: 1)
!5403 = !DILocation(line: 2018, column: 1, scope: !5373, atomGroup: 14, atomRank: 1)
!5404 = distinct !DISubprogram(name: "EftRay_StartHitDefault", scope: !139, file: !139, line: 2021, type: !5405, scopeLine: 2021, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5407, keyInstructions: true)
!5405 = !DISubroutineType(types: !5406)
!5406 = !{!182, !51, !298}
!5407 = !{!5408, !5409}
!5408 = !DILocalVariable(name: "objId", arg: 1, scope: !5404, file: !139, line: 2021, type: !51)
!5409 = !DILocalVariable(name: "pos", arg: 2, scope: !5404, file: !139, line: 2021, type: !298)
!5410 = distinct !DIAssignID()
!5411 = distinct !DIAssignID()
!5412 = !DILocation(line: 0, scope: !5404)
!5413 = !DILocation(line: 2022, column: 12, scope: !5404)
!5414 = !DILocation(line: 2022, column: 12, scope: !5404, atomGroup: 1, atomRank: 1)
!5415 = !DILocalVariable(name: "arg", scope: !5416, file: !139, line: 2027, type: !4998)
!5416 = distinct !DISubprogram(name: "EftRay_StartHit", scope: !139, file: !139, line: 2026, type: !5417, scopeLine: 2026, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5419, keyInstructions: true)
!5417 = !DISubroutineType(types: !5418)
!5418 = !{!182, !51, !298, !51, !51, !51, !20}
!5419 = !{!5420, !5421, !5422, !5423, !5424, !5425, !5415}
!5420 = !DILocalVariable(name: "objId", arg: 1, scope: !5416, file: !139, line: 2026, type: !51)
!5421 = !DILocalVariable(name: "pos", arg: 2, scope: !5416, file: !139, line: 2026, type: !298)
!5422 = !DILocalVariable(name: "delay", arg: 3, scope: !5416, file: !139, line: 2026, type: !51)
!5423 = !DILocalVariable(name: "fade", arg: 4, scope: !5416, file: !139, line: 2026, type: !51)
!5424 = !DILocalVariable(name: "unused", arg: 5, scope: !5416, file: !139, line: 2026, type: !51)
!5425 = !DILocalVariable(name: "life", arg: 6, scope: !5416, file: !139, line: 2026, type: !20)
!5426 = !DILocation(line: 0, scope: !5416, inlinedAt: !5427)
!5427 = distinct !DILocation(line: 2022, column: 12, scope: !5404)
!5428 = !DILocation(line: 2027, column: 5, scope: !5416, inlinedAt: !5427)
!5429 = !DILocation(line: 2029, column: 5, scope: !5416, inlinedAt: !5427)
!5430 = !DILocation(line: 2030, column: 9, scope: !5416, inlinedAt: !5427)
!5431 = !DILocation(line: 2030, column: 18, scope: !5416, inlinedAt: !5427, atomGroup: 1, atomRank: 1)
!5432 = distinct !DIAssignID()
!5433 = !DILocation(line: 2031, column: 9, scope: !5416, inlinedAt: !5427)
!5434 = !DILocation(line: 2031, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 2, atomRank: 1)
!5435 = distinct !DIAssignID()
!5436 = !DILocation(line: 2032, column: 9, scope: !5416, inlinedAt: !5427)
!5437 = !DILocation(line: 2032, column: 20, scope: !5416, inlinedAt: !5427, atomGroup: 3, atomRank: 1)
!5438 = distinct !DIAssignID()
!5439 = !DILocation(line: 2033, column: 5, scope: !5416, inlinedAt: !5427)
!5440 = !DILocation(line: 2033, column: 18, scope: !5416, inlinedAt: !5427, atomGroup: 4, atomRank: 1)
!5441 = distinct !DIAssignID()
!5442 = !DILocation(line: 2034, column: 5, scope: !5416, inlinedAt: !5427)
!5443 = !DILocation(line: 2034, column: 18, scope: !5416, inlinedAt: !5427, atomGroup: 5, atomRank: 1)
!5444 = distinct !DIAssignID()
!5445 = !DILocation(line: 2035, column: 5, scope: !5416, inlinedAt: !5427)
!5446 = !DILocation(line: 2035, column: 18, scope: !5416, inlinedAt: !5427, atomGroup: 6, atomRank: 1)
!5447 = distinct !DIAssignID()
!5448 = !DILocation(line: 2036, column: 9, scope: !5416, inlinedAt: !5427)
!5449 = !DILocation(line: 2036, column: 16, scope: !5416, inlinedAt: !5427, atomGroup: 7, atomRank: 1)
!5450 = distinct !DIAssignID()
!5451 = !DILocation(line: 2037, column: 9, scope: !5416, inlinedAt: !5427)
!5452 = !DILocation(line: 2037, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 8, atomRank: 1)
!5453 = distinct !DIAssignID()
!5454 = !DILocation(line: 2038, column: 9, scope: !5416, inlinedAt: !5427)
!5455 = !DILocation(line: 2038, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 9, atomRank: 1)
!5456 = distinct !DIAssignID()
!5457 = !DILocation(line: 2039, column: 9, scope: !5416, inlinedAt: !5427)
!5458 = !DILocation(line: 2039, column: 14, scope: !5416, inlinedAt: !5427, atomGroup: 10, atomRank: 1)
!5459 = distinct !DIAssignID()
!5460 = !DILocation(line: 2040, column: 9, scope: !5416, inlinedAt: !5427)
!5461 = !DILocation(line: 2040, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 11, atomRank: 1)
!5462 = distinct !DIAssignID()
!5463 = !DILocation(line: 2041, column: 9, scope: !5416, inlinedAt: !5427)
!5464 = !DILocation(line: 2041, column: 16, scope: !5416, inlinedAt: !5427, atomGroup: 12, atomRank: 1)
!5465 = distinct !DIAssignID()
!5466 = !DILocation(line: 2042, column: 9, scope: !5416, inlinedAt: !5427)
!5467 = !DILocation(line: 2042, column: 14, scope: !5416, inlinedAt: !5427, atomGroup: 13, atomRank: 1)
!5468 = distinct !DIAssignID()
!5469 = !DILocation(line: 2043, column: 9, scope: !5416, inlinedAt: !5427)
!5470 = !DILocation(line: 2043, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 14, atomRank: 1)
!5471 = distinct !DIAssignID()
!5472 = !DILocation(line: 2044, column: 9, scope: !5416, inlinedAt: !5427)
!5473 = !DILocation(line: 2044, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 15, atomRank: 1)
!5474 = distinct !DIAssignID()
!5475 = !DILocation(line: 2045, column: 9, scope: !5416, inlinedAt: !5427)
!5476 = !DILocation(line: 2045, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 16, atomRank: 1)
!5477 = distinct !DIAssignID()
!5478 = !DILocation(line: 2046, column: 9, scope: !5416, inlinedAt: !5427)
!5479 = !DILocation(line: 2046, column: 18, scope: !5416, inlinedAt: !5427, atomGroup: 17, atomRank: 1)
!5480 = distinct !DIAssignID()
!5481 = !DILocation(line: 2047, column: 21, scope: !5416, inlinedAt: !5427, atomGroup: 18, atomRank: 2)
!5482 = !DILocation(line: 2047, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 18, atomRank: 1)
!5483 = distinct !DIAssignID()
!5484 = !DILocation(line: 2048, column: 21, scope: !5416, inlinedAt: !5427)
!5485 = !DILocation(line: 2048, column: 21, scope: !5416, inlinedAt: !5427, atomGroup: 19, atomRank: 2)
!5486 = !DILocation(line: 2048, column: 13, scope: !5416, inlinedAt: !5427)
!5487 = !DILocation(line: 2048, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 19, atomRank: 1)
!5488 = distinct !DIAssignID()
!5489 = !DILocation(line: 2049, column: 21, scope: !5416, inlinedAt: !5427)
!5490 = !DILocation(line: 2049, column: 21, scope: !5416, inlinedAt: !5427, atomGroup: 20, atomRank: 2)
!5491 = !DILocation(line: 2049, column: 13, scope: !5416, inlinedAt: !5427)
!5492 = !DILocation(line: 2049, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 20, atomRank: 1)
!5493 = distinct !DIAssignID()
!5494 = !DILocation(line: 2050, column: 21, scope: !5416, inlinedAt: !5427)
!5495 = !DILocation(line: 2050, column: 21, scope: !5416, inlinedAt: !5427, atomGroup: 21, atomRank: 2)
!5496 = !DILocation(line: 2050, column: 13, scope: !5416, inlinedAt: !5427)
!5497 = !DILocation(line: 2050, column: 15, scope: !5416, inlinedAt: !5427, atomGroup: 21, atomRank: 1)
!5498 = distinct !DIAssignID()
!5499 = !DILocation(line: 0, scope: !4994, inlinedAt: !5500)
!5500 = distinct !DILocation(line: 2051, column: 12, scope: !5416, inlinedAt: !5427)
!5501 = !DILocation(line: 1921, column: 5, scope: !4994, inlinedAt: !5500)
!5502 = !DILocation(line: 1923, column: 9, scope: !5025, inlinedAt: !5500)
!5503 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5500, atomGroup: 1, atomRank: 2)
!5504 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5500, atomGroup: 1, atomRank: 1)
!5505 = !DILocation(line: 1926, column: 9, scope: !4994, inlinedAt: !5500, atomGroup: 3, atomRank: 1)
!5506 = distinct !DIAssignID()
!5507 = !DILocation(line: 1927, column: 249, scope: !4994, inlinedAt: !5500)
!5508 = !DILocation(line: 1927, column: 240, scope: !4994, inlinedAt: !5500)
!5509 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5500, atomGroup: 4, atomRank: 3)
!5510 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5500, atomGroup: 4, atomRank: 2)
!5511 = !DILocation(line: 1927, column: 5, scope: !4994, inlinedAt: !5500, atomGroup: 4, atomRank: 1)
!5512 = !DILocation(line: 1928, column: 1, scope: !4994, inlinedAt: !5500)
!5513 = !DILocation(line: 2052, column: 1, scope: !5416, inlinedAt: !5427)
!5514 = !DILocation(line: 2022, column: 5, scope: !5404, atomGroup: 1, atomRank: 1)
!5515 = distinct !DIAssignID()
!5516 = distinct !DIAssignID()
!5517 = !DILocation(line: 0, scope: !5416)
!5518 = !DILocation(line: 2027, column: 5, scope: !5416)
!5519 = !DILocation(line: 2029, column: 5, scope: !5416)
!5520 = !DILocation(line: 2030, column: 9, scope: !5416)
!5521 = !DILocation(line: 2030, column: 18, scope: !5416, atomGroup: 1, atomRank: 1)
!5522 = distinct !DIAssignID()
!5523 = !DILocation(line: 2031, column: 17, scope: !5416, atomGroup: 2, atomRank: 3)
!5524 = !DILocation(line: 2031, column: 17, scope: !5416, atomGroup: 2, atomRank: 2)
!5525 = !DILocation(line: 2031, column: 9, scope: !5416)
!5526 = !DILocation(line: 2031, column: 15, scope: !5416, atomGroup: 2, atomRank: 1)
!5527 = distinct !DIAssignID()
!5528 = !DILocation(line: 2032, column: 22, scope: !5416, atomGroup: 3, atomRank: 3)
!5529 = !DILocation(line: 2032, column: 22, scope: !5416, atomGroup: 3, atomRank: 2)
!5530 = !DILocation(line: 2032, column: 9, scope: !5416)
!5531 = !DILocation(line: 2032, column: 20, scope: !5416, atomGroup: 3, atomRank: 1)
!5532 = distinct !DIAssignID()
!5533 = !DILocation(line: 2033, column: 5, scope: !5416)
!5534 = !DILocation(line: 2033, column: 18, scope: !5416, atomGroup: 4, atomRank: 1)
!5535 = distinct !DIAssignID()
!5536 = !DILocation(line: 2034, column: 5, scope: !5416)
!5537 = !DILocation(line: 2034, column: 18, scope: !5416, atomGroup: 5, atomRank: 1)
!5538 = distinct !DIAssignID()
!5539 = !DILocation(line: 2035, column: 5, scope: !5416)
!5540 = !DILocation(line: 2035, column: 18, scope: !5416, atomGroup: 6, atomRank: 1)
!5541 = distinct !DIAssignID()
!5542 = !DILocation(line: 2036, column: 9, scope: !5416)
!5543 = !DILocation(line: 2036, column: 16, scope: !5416, atomGroup: 7, atomRank: 1)
!5544 = distinct !DIAssignID()
!5545 = !DILocation(line: 2037, column: 9, scope: !5416)
!5546 = !DILocation(line: 2037, column: 15, scope: !5416, atomGroup: 8, atomRank: 1)
!5547 = distinct !DIAssignID()
!5548 = !DILocation(line: 2038, column: 9, scope: !5416)
!5549 = !DILocation(line: 2038, column: 15, scope: !5416, atomGroup: 9, atomRank: 1)
!5550 = distinct !DIAssignID()
!5551 = !DILocation(line: 2039, column: 9, scope: !5416)
!5552 = !DILocation(line: 2039, column: 14, scope: !5416, atomGroup: 10, atomRank: 1)
!5553 = distinct !DIAssignID()
!5554 = !DILocation(line: 2040, column: 9, scope: !5416)
!5555 = !DILocation(line: 2040, column: 15, scope: !5416, atomGroup: 11, atomRank: 1)
!5556 = distinct !DIAssignID()
!5557 = !DILocation(line: 2041, column: 9, scope: !5416)
!5558 = !DILocation(line: 2041, column: 16, scope: !5416, atomGroup: 12, atomRank: 1)
!5559 = distinct !DIAssignID()
!5560 = !DILocation(line: 2042, column: 9, scope: !5416)
!5561 = !DILocation(line: 2042, column: 14, scope: !5416, atomGroup: 13, atomRank: 1)
!5562 = distinct !DIAssignID()
!5563 = !DILocation(line: 2043, column: 9, scope: !5416)
!5564 = !DILocation(line: 2043, column: 15, scope: !5416, atomGroup: 14, atomRank: 1)
!5565 = distinct !DIAssignID()
!5566 = !DILocation(line: 2044, column: 9, scope: !5416)
!5567 = !DILocation(line: 2044, column: 15, scope: !5416, atomGroup: 15, atomRank: 1)
!5568 = distinct !DIAssignID()
!5569 = !DILocation(line: 2045, column: 9, scope: !5416)
!5570 = !DILocation(line: 2045, column: 15, scope: !5416, atomGroup: 16, atomRank: 1)
!5571 = distinct !DIAssignID()
!5572 = !DILocation(line: 2046, column: 9, scope: !5416)
!5573 = !DILocation(line: 2046, column: 18, scope: !5416, atomGroup: 17, atomRank: 1)
!5574 = distinct !DIAssignID()
!5575 = !DILocation(line: 2047, column: 21, scope: !5416, atomGroup: 18, atomRank: 2)
!5576 = !DILocation(line: 2047, column: 15, scope: !5416, atomGroup: 18, atomRank: 1)
!5577 = distinct !DIAssignID()
!5578 = !DILocation(line: 2048, column: 21, scope: !5416)
!5579 = !DILocation(line: 2048, column: 21, scope: !5416, atomGroup: 19, atomRank: 2)
!5580 = !DILocation(line: 2048, column: 13, scope: !5416)
!5581 = !DILocation(line: 2048, column: 15, scope: !5416, atomGroup: 19, atomRank: 1)
!5582 = distinct !DIAssignID()
!5583 = !DILocation(line: 2049, column: 21, scope: !5416)
!5584 = !DILocation(line: 2049, column: 21, scope: !5416, atomGroup: 20, atomRank: 2)
!5585 = !DILocation(line: 2049, column: 13, scope: !5416)
!5586 = !DILocation(line: 2049, column: 15, scope: !5416, atomGroup: 20, atomRank: 1)
!5587 = distinct !DIAssignID()
!5588 = !DILocation(line: 2050, column: 21, scope: !5416)
!5589 = !DILocation(line: 2050, column: 21, scope: !5416, atomGroup: 21, atomRank: 2)
!5590 = !DILocation(line: 2050, column: 13, scope: !5416)
!5591 = !DILocation(line: 2050, column: 15, scope: !5416, atomGroup: 21, atomRank: 1)
!5592 = distinct !DIAssignID()
!5593 = !DILocation(line: 0, scope: !4994, inlinedAt: !5594)
!5594 = distinct !DILocation(line: 2051, column: 12, scope: !5416)
!5595 = !DILocation(line: 1921, column: 5, scope: !4994, inlinedAt: !5594)
!5596 = !DILocation(line: 1923, column: 9, scope: !5025, inlinedAt: !5594)
!5597 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5594, atomGroup: 1, atomRank: 2)
!5598 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5594, atomGroup: 1, atomRank: 1)
!5599 = !DILocation(line: 1926, column: 9, scope: !4994, inlinedAt: !5594, atomGroup: 3, atomRank: 1)
!5600 = distinct !DIAssignID()
!5601 = !DILocation(line: 1927, column: 249, scope: !4994, inlinedAt: !5594)
!5602 = !DILocation(line: 1927, column: 240, scope: !4994, inlinedAt: !5594)
!5603 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5594, atomGroup: 4, atomRank: 3)
!5604 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5594, atomGroup: 4, atomRank: 2)
!5605 = !DILocation(line: 1927, column: 5, scope: !4994, inlinedAt: !5594, atomGroup: 4, atomRank: 1)
!5606 = !DILocation(line: 1928, column: 1, scope: !4994, inlinedAt: !5594)
!5607 = !DILocation(line: 2052, column: 1, scope: !5416)
!5608 = !DILocation(line: 2051, column: 5, scope: !5416, atomGroup: 23, atomRank: 1)
!5609 = distinct !DISubprogram(name: "EftRay_StartScreen", scope: !139, file: !139, line: 2055, type: !5610, scopeLine: 2055, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5612, keyInstructions: true)
!5610 = !DISubroutineType(types: !5611)
!5611 = !{!182, !51, !51, !51, !20}
!5612 = !{!5613, !5614, !5615, !5616, !5617}
!5613 = !DILocalVariable(name: "objId", arg: 1, scope: !5609, file: !139, line: 2055, type: !51)
!5614 = !DILocalVariable(name: "delay", arg: 2, scope: !5609, file: !139, line: 2055, type: !51)
!5615 = !DILocalVariable(name: "fade", arg: 3, scope: !5609, file: !139, line: 2055, type: !51)
!5616 = !DILocalVariable(name: "life", arg: 4, scope: !5609, file: !139, line: 2055, type: !20)
!5617 = !DILocalVariable(name: "arg", scope: !5609, file: !139, line: 2056, type: !4998)
!5618 = distinct !DIAssignID()
!5619 = distinct !DIAssignID()
!5620 = !DILocation(line: 0, scope: !5609)
!5621 = !DILocation(line: 2056, column: 5, scope: !5609)
!5622 = !DILocation(line: 2058, column: 5, scope: !5609)
!5623 = !DILocation(line: 2059, column: 9, scope: !5609)
!5624 = !DILocation(line: 2059, column: 18, scope: !5609, atomGroup: 1, atomRank: 1)
!5625 = distinct !DIAssignID()
!5626 = !DILocation(line: 2060, column: 5, scope: !5609)
!5627 = !DILocation(line: 2060, column: 18, scope: !5609, atomGroup: 2, atomRank: 1)
!5628 = distinct !DIAssignID()
!5629 = !DILocation(line: 2061, column: 5, scope: !5609)
!5630 = !DILocation(line: 2061, column: 18, scope: !5609, atomGroup: 3, atomRank: 1)
!5631 = distinct !DIAssignID()
!5632 = !DILocation(line: 2062, column: 5, scope: !5609)
!5633 = !DILocation(line: 2062, column: 18, scope: !5609, atomGroup: 4, atomRank: 1)
!5634 = distinct !DIAssignID()
!5635 = !DILocation(line: 2063, column: 9, scope: !5609)
!5636 = !DILocation(line: 2063, column: 14, scope: !5609, atomGroup: 5, atomRank: 1)
!5637 = distinct !DIAssignID()
!5638 = !DILocation(line: 2064, column: 9, scope: !5609)
!5639 = !DILocation(line: 2064, column: 16, scope: !5609, atomGroup: 6, atomRank: 1)
!5640 = distinct !DIAssignID()
!5641 = !DILocation(line: 2065, column: 9, scope: !5609)
!5642 = !DILocation(line: 2065, column: 15, scope: !5609, atomGroup: 7, atomRank: 1)
!5643 = distinct !DIAssignID()
!5644 = !DILocation(line: 2066, column: 9, scope: !5609)
!5645 = !DILocation(line: 2066, column: 15, scope: !5609, atomGroup: 8, atomRank: 1)
!5646 = distinct !DIAssignID()
!5647 = !DILocation(line: 2067, column: 9, scope: !5609)
!5648 = !DILocation(line: 2067, column: 16, scope: !5609, atomGroup: 9, atomRank: 1)
!5649 = distinct !DIAssignID()
!5650 = !DILocation(line: 2068, column: 9, scope: !5609)
!5651 = !DILocation(line: 2068, column: 14, scope: !5609, atomGroup: 10, atomRank: 1)
!5652 = distinct !DIAssignID()
!5653 = !DILocation(line: 2069, column: 9, scope: !5609)
!5654 = !DILocation(line: 2069, column: 15, scope: !5609, atomGroup: 11, atomRank: 1)
!5655 = distinct !DIAssignID()
!5656 = !DILocation(line: 2070, column: 9, scope: !5609)
!5657 = !DILocation(line: 2070, column: 15, scope: !5609, atomGroup: 12, atomRank: 1)
!5658 = distinct !DIAssignID()
!5659 = !DILocation(line: 2071, column: 9, scope: !5609)
!5660 = !DILocation(line: 2071, column: 15, scope: !5609, atomGroup: 13, atomRank: 1)
!5661 = distinct !DIAssignID()
!5662 = !DILocation(line: 2072, column: 9, scope: !5609)
!5663 = !DILocation(line: 2072, column: 15, scope: !5609, atomGroup: 14, atomRank: 1)
!5664 = distinct !DIAssignID()
!5665 = !DILocation(line: 2073, column: 17, scope: !5609, atomGroup: 15, atomRank: 3)
!5666 = !DILocation(line: 2073, column: 17, scope: !5609, atomGroup: 15, atomRank: 2)
!5667 = !DILocation(line: 2073, column: 9, scope: !5609)
!5668 = !DILocation(line: 2073, column: 15, scope: !5609, atomGroup: 15, atomRank: 1)
!5669 = distinct !DIAssignID()
!5670 = !DILocation(line: 2074, column: 22, scope: !5609, atomGroup: 16, atomRank: 3)
!5671 = !DILocation(line: 2074, column: 22, scope: !5609, atomGroup: 16, atomRank: 2)
!5672 = !DILocation(line: 2074, column: 9, scope: !5609)
!5673 = !DILocation(line: 2074, column: 20, scope: !5609, atomGroup: 16, atomRank: 1)
!5674 = distinct !DIAssignID()
!5675 = !DILocation(line: 2075, column: 9, scope: !5609)
!5676 = !DILocation(line: 2075, column: 18, scope: !5609, atomGroup: 17, atomRank: 1)
!5677 = distinct !DIAssignID()
!5678 = !DILocalVariable(name: "arg", arg: 1, scope: !5679, file: !139, line: 2080, type: !4998)
!5679 = distinct !DISubprogram(name: "EftRay_CreateByValue", scope: !139, file: !139, line: 2080, type: !5680, scopeLine: 2080, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5682, keyInstructions: true)
!5680 = !DISubroutineType(types: !5681)
!5681 = !{!182, !4998}
!5682 = !{!5678}
!5683 = !DILocation(line: 0, scope: !5679, inlinedAt: !5684)
!5684 = distinct !DILocation(line: 2076, column: 12, scope: !5609)
!5685 = !DILocation(line: 0, scope: !4994, inlinedAt: !5686)
!5686 = distinct !DILocation(line: 2081, column: 12, scope: !5679, inlinedAt: !5684)
!5687 = !DILocation(line: 1921, column: 5, scope: !4994, inlinedAt: !5686)
!5688 = !DILocation(line: 1923, column: 9, scope: !5025, inlinedAt: !5686)
!5689 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5686, atomGroup: 1, atomRank: 2)
!5690 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5686, atomGroup: 1, atomRank: 1)
!5691 = !DILocation(line: 1926, column: 9, scope: !4994, inlinedAt: !5686, atomGroup: 3, atomRank: 1)
!5692 = distinct !DIAssignID()
!5693 = !DILocation(line: 1927, column: 249, scope: !4994, inlinedAt: !5686)
!5694 = !DILocation(line: 1927, column: 240, scope: !4994, inlinedAt: !5686)
!5695 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5686, atomGroup: 4, atomRank: 3)
!5696 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5686, atomGroup: 4, atomRank: 2)
!5697 = !DILocation(line: 1927, column: 5, scope: !4994, inlinedAt: !5686, atomGroup: 4, atomRank: 1)
!5698 = !DILocation(line: 1928, column: 1, scope: !4994, inlinedAt: !5686)
!5699 = !DILocation(line: 2077, column: 1, scope: !5609)
!5700 = !DILocation(line: 2076, column: 5, scope: !5609, atomGroup: 19, atomRank: 1)
!5701 = distinct !DIAssignID()
!5702 = !DILocation(line: 0, scope: !5679)
!5703 = !DILocation(line: 0, scope: !4994, inlinedAt: !5704)
!5704 = distinct !DILocation(line: 2081, column: 12, scope: !5679)
!5705 = !DILocation(line: 1921, column: 5, scope: !4994, inlinedAt: !5704)
!5706 = !DILocation(line: 1923, column: 9, scope: !5025, inlinedAt: !5704)
!5707 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5704, atomGroup: 1, atomRank: 2)
!5708 = !DILocation(line: 1923, column: 17, scope: !5025, inlinedAt: !5704, atomGroup: 1, atomRank: 1)
!5709 = !DILocation(line: 1926, column: 9, scope: !4994, inlinedAt: !5704, atomGroup: 3, atomRank: 1)
!5710 = distinct !DIAssignID()
!5711 = !DILocation(line: 1927, column: 249, scope: !4994, inlinedAt: !5704)
!5712 = !DILocation(line: 1927, column: 240, scope: !4994, inlinedAt: !5704)
!5713 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5704, atomGroup: 4, atomRank: 3)
!5714 = !DILocation(line: 1927, column: 12, scope: !4994, inlinedAt: !5704, atomGroup: 4, atomRank: 2)
!5715 = !DILocation(line: 1927, column: 5, scope: !4994, inlinedAt: !5704, atomGroup: 4, atomRank: 1)
!5716 = !DILocation(line: 1928, column: 1, scope: !4994, inlinedAt: !5704)
!5717 = !DILocation(line: 2081, column: 5, scope: !5679, atomGroup: 1, atomRank: 1)
!5718 = distinct !DISubprogram(name: "EftRayMgr_Init", scope: !139, file: !139, line: 2085, type: !180, scopeLine: 2085, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5719, keyInstructions: true)
!5719 = !{!5720, !5721, !5723, !5724, !5726}
!5720 = !DILocalVariable(name: "task", arg: 1, scope: !5718, file: !139, line: 2085, type: !182)
!5721 = !DILocalVariable(name: "__r2l17", scope: !5722, file: !139, line: 2086, type: !66)
!5722 = distinct !DILexicalBlock(scope: !5718, file: !139, line: 2086, column: 16)
!5723 = !DILocalVariable(name: "__r2l18", scope: !5722, file: !139, line: 2086, type: !51)
!5724 = !DILocalVariable(name: "__r2l19", scope: !5725, file: !139, line: 2088, type: !579)
!5725 = distinct !DILexicalBlock(scope: !5718, file: !139, line: 2088, column: 6)
!5726 = !DILocalVariable(name: "__r2l20", scope: !5725, file: !139, line: 2088, type: !5727)
!5727 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5728, size: 32)
!5728 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRayMgr", file: !184, line: 218, baseType: !5729)
!5729 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRayMgr", file: !184, line: 212, size: 4224, elements: !5730)
!5730 = !{!5731, !5738, !5739, !5740, !5743}
!5731 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !5729, file: !184, line: 213, baseType: !5732, size: 4096)
!5732 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5733, size: 4096, elements: !259)
!5733 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTex", file: !184, line: 75, baseType: !5734)
!5734 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTTex", file: !184, line: 72, size: 128, elements: !5735)
!5735 = !{!5736, !5737}
!5736 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !5734, file: !184, line: 73, baseType: !65, size: 64)
!5737 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !5734, file: !184, line: 74, baseType: !65, size: 64, offset: 64)
!5738 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !5729, file: !184, line: 214, baseType: !51, size: 32, offset: 4096)
!5739 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !5729, file: !184, line: 215, baseType: !51, size: 32, offset: 4128)
!5740 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !5729, file: !184, line: 216, baseType: !5741, size: 32, offset: 4160)
!5741 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5742, size: 32)
!5742 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTTaskList", file: !184, line: 51, baseType: !202)
!5743 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !5729, file: !184, line: 217, baseType: !51, size: 32, offset: 4192)
!5744 = !DILocation(line: 0, scope: !5718)
!5745 = !DILocation(line: 0, scope: !5722)
!5746 = !DILocation(line: 2086, column: 84, scope: !5722, atomGroup: 3, atomRank: 2)
!5747 = !DILocation(line: 2086, column: 107, scope: !5722, atomGroup: 1, atomRank: 2)
!5748 = !DILocation(line: 2086, column: 15, scope: !5718, atomGroup: 1, atomRank: 2)
!5749 = !DILocation(line: 2086, column: 13, scope: !5718, atomGroup: 1, atomRank: 1)
!5750 = !DILocation(line: 2087, column: 5, scope: !5718)
!5751 = !DILocation(line: 2088, column: 31, scope: !5725, atomGroup: 4, atomRank: 2)
!5752 = !DILocation(line: 0, scope: !5725)
!5753 = !DILocation(line: 2088, column: 84, scope: !5725, atomGroup: 5, atomRank: 2)
!5754 = !DILocation(line: 2088, column: 111, scope: !5725)
!5755 = !DILocation(line: 2088, column: 94, scope: !5725)
!5756 = !DILocation(line: 2089, column: 21, scope: !5718, atomGroup: 6, atomRank: 2)
!5757 = !DILocation(line: 2089, column: 5, scope: !5718)
!5758 = !DILocation(line: 2089, column: 14, scope: !5718)
!5759 = !DILocation(line: 2089, column: 19, scope: !5718, atomGroup: 6, atomRank: 1)
!5760 = !DILocation(line: 2090, column: 1, scope: !5718, atomGroup: 7, atomRank: 1)
!5761 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !139, file: !139, line: 1523, type: !5762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5762 = !DISubroutineType(types: !5763)
!5763 = !{!579, !51}
!5764 = !DISubprogram(name: "EftTexSet_Load32", scope: !139, file: !139, line: 1532, type: !657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5765 = distinct !DISubprogram(name: "EftRayMgr_Term", scope: !139, file: !139, line: 2093, type: !180, scopeLine: 2093, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5766, keyInstructions: true)
!5766 = !{!5767, !5768, !5770}
!5767 = !DILocalVariable(name: "task", arg: 1, scope: !5765, file: !139, line: 2093, type: !182)
!5768 = !DILocalVariable(name: "__r2l21", scope: !5769, file: !139, line: 2094, type: !5727)
!5769 = distinct !DILexicalBlock(scope: !5765, file: !139, line: 2094, column: 6)
!5770 = !DILocalVariable(name: "__r2l22", scope: !5769, file: !139, line: 2094, type: !51)
!5771 = !DILocation(line: 0, scope: !5765)
!5772 = !DILocation(line: 2094, column: 31, scope: !5769, atomGroup: 1, atomRank: 2)
!5773 = !DILocation(line: 0, scope: !5769)
!5774 = !DILocation(line: 2094, column: 64, scope: !5769, atomGroup: 2, atomRank: 2)
!5775 = !DILocation(line: 2094, column: 109, scope: !5769)
!5776 = !DILocation(line: 2094, column: 87, scope: !5769)
!5777 = !DILocation(line: 2095, column: 13, scope: !5765, atomGroup: 3, atomRank: 1)
!5778 = !DILocation(line: 2096, column: 1, scope: !5765, atomGroup: 4, atomRank: 1)
!5779 = distinct !DISubprogram(name: "EftRayMgr_Update", scope: !139, file: !139, line: 2099, type: !180, scopeLine: 2099, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5780, keyInstructions: true)
!5780 = !{!5781}
!5781 = !DILocalVariable(name: "task", arg: 1, scope: !5779, file: !139, line: 2099, type: !182)
!5782 = !DILocation(line: 0, scope: !5779)
!5783 = !DILocation(line: 2100, column: 15, scope: !5784)
!5784 = distinct !DILexicalBlock(scope: !5779, file: !139, line: 2100, column: 9)
!5785 = !DILocation(line: 2100, column: 25, scope: !5784)
!5786 = !DILocation(line: 2100, column: 31, scope: !5784, atomGroup: 1, atomRank: 2)
!5787 = !DILocation(line: 2100, column: 31, scope: !5784, atomGroup: 1, atomRank: 1)
!5788 = !DILocation(line: 2216, column: 22, scope: !5789, inlinedAt: !5790)
!5789 = distinct !DISubprogram(name: "EftRay_StepTexture", scope: !139, file: !139, line: 2215, type: !4507, scopeLine: 2215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!5790 = distinct !DILocation(line: 2101, column: 9, scope: !5791)
!5791 = distinct !DILexicalBlock(scope: !5784, file: !139, line: 2100, column: 37)
!5792 = !DILocation(line: 2216, column: 5, scope: !5789, inlinedAt: !5790)
!5793 = !DILocation(line: 2102, column: 5, scope: !5791)
!5794 = !DILocation(line: 2103, column: 1, scope: !5779, atomGroup: 2, atomRank: 1)
!5795 = !DILocation(line: 2216, column: 22, scope: !5789)
!5796 = !DILocation(line: 2216, column: 5, scope: !5789)
!5797 = !DILocation(line: 2217, column: 1, scope: !5789, atomGroup: 1, atomRank: 1)
!5798 = distinct !DISubprogram(name: "EftRay_Init", scope: !139, file: !139, line: 2106, type: !5799, scopeLine: 2106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5801, keyInstructions: true)
!5799 = !DISubroutineType(types: !5800)
!5800 = !{null, !182, !4997}
!5801 = !{!5802, !5803, !5804}
!5802 = !DILocalVariable(name: "task", arg: 1, scope: !5798, file: !139, line: 2106, type: !182)
!5803 = !DILocalVariable(name: "arg", arg: 2, scope: !5798, file: !139, line: 2106, type: !4997)
!5804 = !DILocalVariable(name: "w", scope: !5798, file: !139, line: 2107, type: !5044)
!5805 = !DILocation(line: 0, scope: !5798)
!5806 = !DILocation(line: 2107, column: 43, scope: !5798)
!5807 = !DILocation(line: 2107, column: 43, scope: !5798, atomGroup: 1, atomRank: 2)
!5808 = !DILocation(line: 2109, column: 12, scope: !5798)
!5809 = !DILocation(line: 2109, column: 5, scope: !5798)
!5810 = !DILocation(line: 2110, column: 8, scope: !5798)
!5811 = !DILocation(line: 2110, column: 13, scope: !5798, atomGroup: 2, atomRank: 1)
!5812 = !DILocation(line: 2111, column: 5, scope: !5798)
!5813 = !DILocation(line: 2112, column: 19, scope: !5814)
!5814 = distinct !DILexicalBlock(scope: !5798, file: !139, line: 2112, column: 9)
!5815 = !DILocation(line: 2112, column: 25, scope: !5814, atomGroup: 3, atomRank: 2)
!5816 = !DILocation(line: 2112, column: 25, scope: !5814, atomGroup: 3, atomRank: 1)
!5817 = !DILocation(line: 2113, column: 48, scope: !5818, atomGroup: 4, atomRank: 2)
!5818 = distinct !DILexicalBlock(scope: !5814, file: !139, line: 2112, column: 30)
!5819 = !DILocation(line: 2113, column: 36, scope: !5818, atomGroup: 4, atomRank: 1)
!5820 = !DILocation(line: 2113, column: 9, scope: !5818)
!5821 = !DILocation(line: 2114, column: 5, scope: !5818)
!5822 = !DILocation(line: 2115, column: 1, scope: !5798, atomGroup: 6, atomRank: 1)
!5823 = distinct !DISubprogram(name: "EftRay_Setup", scope: !139, file: !139, line: 2221, type: !5824, scopeLine: 2221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5827, keyInstructions: true)
!5824 = !DISubroutineType(types: !5825)
!5825 = !{null, !5826, !4997}
!5826 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5045, size: 64)
!5827 = !{!5828, !5829, !5830, !5831, !5832, !5833}
!5828 = !DILocalVariable(name: "w", arg: 1, scope: !5823, file: !139, line: 2221, type: !5826)
!5829 = !DILocalVariable(name: "arg", arg: 2, scope: !5823, file: !139, line: 2221, type: !4997)
!5830 = !DILocalVariable(name: "ray", scope: !5823, file: !139, line: 2222, type: !5111)
!5831 = !DILocalVariable(name: "step", scope: !5823, file: !139, line: 2223, type: !20)
!5832 = !DILocalVariable(name: "i", scope: !5823, file: !139, line: 2224, type: !51)
!5833 = !DILocalVariable(name: "angle", scope: !5834, file: !139, line: 2252, type: !20)
!5834 = distinct !DILexicalBlock(scope: !5835, file: !139, line: 2251, column: 45)
!5835 = distinct !DILexicalBlock(scope: !5823, file: !139, line: 2251, column: 5)
!5836 = !DILocation(line: 0, scope: !5823)
!5837 = !DILocation(line: 2226, column: 43, scope: !5823)
!5838 = !DILocation(line: 2226, column: 5, scope: !5823)
!5839 = !DILocation(line: 2227, column: 12, scope: !5823)
!5840 = !DILocation(line: 2227, column: 14, scope: !5823, atomGroup: 1, atomRank: 1)
!5841 = !DILocation(line: 2228, column: 27, scope: !5823)
!5842 = !DILocation(line: 2228, column: 5, scope: !5823)
!5843 = !DILocation(line: 2229, column: 42, scope: !5823)
!5844 = !DILocation(line: 2229, column: 5, scope: !5823)
!5845 = !DILocation(line: 2230, column: 20, scope: !5823)
!5846 = !DILocation(line: 2230, column: 20, scope: !5823, atomGroup: 2, atomRank: 2)
!5847 = !DILocation(line: 2230, column: 8, scope: !5823)
!5848 = !DILocation(line: 2230, column: 13, scope: !5823, atomGroup: 2, atomRank: 1)
!5849 = !DILocation(line: 2231, column: 44, scope: !5823)
!5850 = !DILocation(line: 2231, column: 60, scope: !5823)
!5851 = !DILocation(line: 2231, column: 31, scope: !5823, atomGroup: 3, atomRank: 2)
!5852 = !DILocation(line: 2231, column: 8, scope: !5823)
!5853 = !DILocation(line: 2231, column: 15, scope: !5823, atomGroup: 3, atomRank: 1)
!5854 = !DILocation(line: 2232, column: 26, scope: !5823)
!5855 = !DILocation(line: 2232, column: 21, scope: !5823)
!5856 = !DILocation(line: 2232, column: 21, scope: !5823, atomGroup: 4, atomRank: 2)
!5857 = !DILocation(line: 2232, column: 8, scope: !5823)
!5858 = !DILocation(line: 2232, column: 19, scope: !5823, atomGroup: 4, atomRank: 1)
!5859 = !DILocation(line: 2233, column: 8, scope: !5823)
!5860 = !DILocation(line: 2233, column: 14, scope: !5823, atomGroup: 5, atomRank: 1)
!5861 = !DILocation(line: 2234, column: 46, scope: !5823)
!5862 = !DILocation(line: 2234, column: 36, scope: !5823)
!5863 = !DILocation(line: 2234, column: 34, scope: !5823, atomGroup: 6, atomRank: 2)
!5864 = !DILocation(line: 2234, column: 8, scope: !5823)
!5865 = !DILocation(line: 2234, column: 18, scope: !5823, atomGroup: 6, atomRank: 1)
!5866 = !DILocation(line: 2235, column: 20, scope: !5823)
!5867 = !DILocation(line: 2235, column: 20, scope: !5823, atomGroup: 7, atomRank: 2)
!5868 = !DILocation(line: 2235, column: 8, scope: !5823)
!5869 = !DILocation(line: 2235, column: 13, scope: !5823, atomGroup: 7, atomRank: 1)
!5870 = !DILocation(line: 2236, column: 21, scope: !5823)
!5871 = !DILocation(line: 2236, column: 21, scope: !5823, atomGroup: 8, atomRank: 2)
!5872 = !DILocation(line: 2236, column: 8, scope: !5823)
!5873 = !DILocation(line: 2236, column: 14, scope: !5823, atomGroup: 8, atomRank: 1)
!5874 = !DILocation(line: 2237, column: 22, scope: !5823)
!5875 = !DILocation(line: 2237, column: 22, scope: !5823, atomGroup: 9, atomRank: 2)
!5876 = !DILocation(line: 2237, column: 8, scope: !5823)
!5877 = !DILocation(line: 2237, column: 15, scope: !5823, atomGroup: 9, atomRank: 1)
!5878 = !DILocation(line: 2238, column: 21, scope: !5823)
!5879 = !DILocation(line: 2238, column: 21, scope: !5823, atomGroup: 10, atomRank: 2)
!5880 = !DILocation(line: 2238, column: 8, scope: !5823)
!5881 = !DILocation(line: 2238, column: 14, scope: !5823, atomGroup: 10, atomRank: 1)
!5882 = !DILocation(line: 2239, column: 21, scope: !5823)
!5883 = !DILocation(line: 2239, column: 21, scope: !5823, atomGroup: 11, atomRank: 2)
!5884 = !DILocation(line: 2239, column: 8, scope: !5823)
!5885 = !DILocation(line: 2239, column: 14, scope: !5823, atomGroup: 11, atomRank: 1)
!5886 = !DILocation(line: 2240, column: 21, scope: !5823)
!5887 = !DILocation(line: 2240, column: 21, scope: !5823, atomGroup: 12, atomRank: 2)
!5888 = !DILocation(line: 2240, column: 8, scope: !5823)
!5889 = !DILocation(line: 2240, column: 14, scope: !5823, atomGroup: 12, atomRank: 1)
!5890 = !DILocation(line: 2241, column: 21, scope: !5823)
!5891 = !DILocation(line: 2241, column: 21, scope: !5823, atomGroup: 13, atomRank: 2)
!5892 = !DILocation(line: 2241, column: 8, scope: !5823)
!5893 = !DILocation(line: 2241, column: 14, scope: !5823, atomGroup: 13, atomRank: 1)
!5894 = !DILocation(line: 2242, column: 21, scope: !5823)
!5895 = !DILocation(line: 2242, column: 21, scope: !5823, atomGroup: 14, atomRank: 2)
!5896 = !DILocation(line: 2242, column: 8, scope: !5823)
!5897 = !DILocation(line: 2242, column: 14, scope: !5823, atomGroup: 14, atomRank: 1)
!5898 = !DILocation(line: 2243, column: 16, scope: !5899, atomGroup: 15, atomRank: 2)
!5899 = distinct !DILexicalBlock(scope: !5823, file: !139, line: 2243, column: 9)
!5900 = !DILocation(line: 2243, column: 16, scope: !5899, atomGroup: 15, atomRank: 1)
!5901 = !DILocation(line: 2244, column: 12, scope: !5902)
!5902 = distinct !DILexicalBlock(scope: !5899, file: !139, line: 2243, column: 27)
!5903 = !DILocation(line: 2244, column: 18, scope: !5902)
!5904 = !DILocation(line: 2244, column: 18, scope: !5902, atomGroup: 16, atomRank: 2)
!5905 = !DILocation(line: 2244, column: 18, scope: !5902, atomGroup: 16, atomRank: 1)
!5906 = !DILocation(line: 2245, column: 5, scope: !5902)
!5907 = !DILocation(line: 2246, column: 14, scope: !5908)
!5908 = distinct !DILexicalBlock(scope: !5823, file: !139, line: 2246, column: 9)
!5909 = !DILocation(line: 2246, column: 23, scope: !5908, atomGroup: 17, atomRank: 2)
!5910 = !DILocation(line: 2246, column: 23, scope: !5908, atomGroup: 17, atomRank: 1)
!5911 = !DILocation(line: 2247, column: 12, scope: !5912)
!5912 = distinct !DILexicalBlock(scope: !5908, file: !139, line: 2246, column: 29)
!5913 = !DILocation(line: 2247, column: 18, scope: !5912)
!5914 = !DILocation(line: 2247, column: 18, scope: !5912, atomGroup: 18, atomRank: 2)
!5915 = !DILocation(line: 2247, column: 18, scope: !5912, atomGroup: 18, atomRank: 1)
!5916 = !DILocation(line: 2248, column: 5, scope: !5912)
!5917 = !DILocation(line: 2250, column: 38, scope: !5823)
!5918 = !DILocation(line: 2250, column: 28, scope: !5823)
!5919 = !DILocation(line: 2250, column: 26, scope: !5823, atomGroup: 20, atomRank: 2)
!5920 = !DILocation(line: 2251, column: 19, scope: !5835, atomGroup: 347, atomRank: 1)
!5921 = !DILocation(line: 2251, column: 5, scope: !5823, atomGroup: 348, atomRank: 1)
!5922 = !DILocation(line: 2249, column: 11, scope: !5823, atomGroup: 19, atomRank: 2)
!5923 = !DILocation(line: 2252, column: 46, scope: !5834)
!5924 = !DILocation(line: 2252, column: 44, scope: !5834)
!5925 = !DILocation(line: 2252, column: 53, scope: !5834)
!5926 = !DILocation(line: 2252, column: 69, scope: !5834)
!5927 = !DILocation(line: 2252, column: 93, scope: !5834)
!5928 = !DILocation(line: 2252, column: 105, scope: !5834)
!5929 = !DILocation(line: 2252, column: 87, scope: !5834)
!5930 = !DILocation(line: 2252, column: 110, scope: !5834)
!5931 = !DILocation(line: 2252, column: 126, scope: !5834)
!5932 = !DILocation(line: 2252, column: 85, scope: !5834)
!5933 = !DILocation(line: 2252, column: 21, scope: !5834, atomGroup: 24, atomRank: 2)
!5934 = !DILocation(line: 0, scope: !5834)
!5935 = !DILocation(line: 2254, column: 18, scope: !5834, atomGroup: 25, atomRank: 3)
!5936 = !DILocation(line: 2254, column: 18, scope: !5834, atomGroup: 25, atomRank: 2)
!5937 = !DILocation(line: 2254, column: 16, scope: !5834, atomGroup: 25, atomRank: 1)
!5938 = !DILocation(line: 2255, column: 18, scope: !5834, atomGroup: 26, atomRank: 3)
!5939 = !DILocation(line: 2255, column: 18, scope: !5834, atomGroup: 26, atomRank: 2)
!5940 = !DILocation(line: 2255, column: 14, scope: !5834)
!5941 = !DILocation(line: 2255, column: 16, scope: !5834, atomGroup: 26, atomRank: 1)
!5942 = !DILocation(line: 2256, column: 18, scope: !5834, atomGroup: 27, atomRank: 3)
!5943 = !DILocation(line: 2256, column: 18, scope: !5834, atomGroup: 27, atomRank: 2)
!5944 = !DILocation(line: 2256, column: 14, scope: !5834)
!5945 = !DILocation(line: 2256, column: 16, scope: !5834, atomGroup: 27, atomRank: 1)
!5946 = !DILocation(line: 2257, column: 18, scope: !5834)
!5947 = !DILocation(line: 2257, column: 34, scope: !5834)
!5948 = !DILocation(line: 2257, column: 46, scope: !5834)
!5949 = !DILocation(line: 2257, column: 32, scope: !5834, atomGroup: 28, atomRank: 3)
!5950 = !DILocation(line: 2257, column: 18, scope: !5834, atomGroup: 28, atomRank: 2)
!5951 = !DILocation(line: 2257, column: 14, scope: !5834)
!5952 = !DILocation(line: 2257, column: 16, scope: !5834, atomGroup: 28, atomRank: 1)
!5953 = !DILocation(line: 2258, column: 14, scope: !5834)
!5954 = !DILocation(line: 2258, column: 20, scope: !5834, atomGroup: 29, atomRank: 1)
!5955 = !DILocation(line: 2259, column: 28, scope: !5834)
!5956 = !DILocation(line: 2259, column: 42, scope: !5834)
!5957 = !DILocation(line: 2259, column: 37, scope: !5834)
!5958 = !DILocation(line: 2259, column: 54, scope: !5834)
!5959 = !DILocation(line: 2259, column: 68, scope: !5834)
!5960 = !DILocation(line: 2259, column: 35, scope: !5834, atomGroup: 30, atomRank: 2)
!5961 = !DILocation(line: 2259, column: 14, scope: !5834)
!5962 = !DILocation(line: 2259, column: 21, scope: !5834, atomGroup: 30, atomRank: 1)
!5963 = !DILocation(line: 2260, column: 27, scope: !5834)
!5964 = !DILocation(line: 2260, column: 41, scope: !5834)
!5965 = !DILocation(line: 2260, column: 36, scope: !5834)
!5966 = !DILocation(line: 2260, column: 53, scope: !5834)
!5967 = !DILocation(line: 2260, column: 67, scope: !5834)
!5968 = !DILocation(line: 2260, column: 33, scope: !5834, atomGroup: 31, atomRank: 2)
!5969 = !DILocation(line: 2260, column: 14, scope: !5834)
!5970 = !DILocation(line: 2261, column: 24, scope: !5971, atomGroup: 32, atomRank: 2)
!5971 = distinct !DILexicalBlock(scope: !5834, file: !139, line: 2261, column: 13)
!5972 = !DILocation(line: 2261, column: 24, scope: !5971, atomGroup: 32, atomRank: 1)
!5973 = !DILocation(line: 2264, column: 16, scope: !5974)
!5974 = distinct !DILexicalBlock(scope: !5834, file: !139, line: 2264, column: 13)
!5975 = !DILocation(line: 2264, column: 22, scope: !5974, atomGroup: 34, atomRank: 2)
!5976 = !DILocation(line: 2264, column: 22, scope: !5974, atomGroup: 34, atomRank: 1)
!5977 = !DILocation(line: 2265, column: 31, scope: !5978)
!5978 = distinct !DILexicalBlock(scope: !5974, file: !139, line: 2264, column: 28)
!5979 = !DILocation(line: 2265, column: 44, scope: !5978)
!5980 = !DILocation(line: 2265, column: 39, scope: !5978)
!5981 = !DILocation(line: 2265, column: 56, scope: !5978)
!5982 = !DILocation(line: 2265, column: 70, scope: !5978)
!5983 = !DILocation(line: 2265, column: 37, scope: !5978, atomGroup: 35, atomRank: 2)
!5984 = !DILocation(line: 2265, column: 24, scope: !5978, atomGroup: 35, atomRank: 1)
!5985 = !DILocation(line: 2266, column: 9, scope: !5978)
!5986 = !DILocation(line: 2267, column: 28, scope: !5834)
!5987 = !DILocation(line: 2267, column: 23, scope: !5834)
!5988 = !DILocation(line: 2267, column: 40, scope: !5834)
!5989 = !DILocation(line: 2267, column: 59, scope: !5834)
!5990 = !DILocation(line: 2267, column: 54, scope: !5834, atomGroup: 36, atomRank: 2)
!5991 = !DILocation(line: 2267, column: 14, scope: !5834)
!5992 = !DILocation(line: 2267, column: 21, scope: !5834, atomGroup: 36, atomRank: 1)
!5993 = !DILocation(line: 2251, column: 34, scope: !5835, atomGroup: 37, atomRank: 2)
!5994 = !DILocation(line: 2251, column: 41, scope: !5835, atomGroup: 38, atomRank: 2)
!5995 = !DILocation(line: 2251, column: 26, scope: !5835)
!5996 = !DILocation(line: 2251, column: 19, scope: !5835, atomGroup: 22, atomRank: 1)
!5997 = !DILocation(line: 2251, column: 5, scope: !5823, atomGroup: 23, atomRank: 1)
!5998 = distinct !{!5998, !5999, !6000}
!5999 = !DILocation(line: 2251, column: 5, scope: !5823)
!6000 = !DILocation(line: 2268, column: 5, scope: !5823)
!6001 = !DILocation(line: 2269, column: 1, scope: !5823, atomGroup: 40, atomRank: 1)
!6002 = !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !139, file: !139, line: 1530, type: !6003, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6003 = !DISubroutineType(types: !6004)
!6004 = !{null, !182, !51}
!6005 = distinct !DISubprogram(name: "EftRay_Term", scope: !139, file: !139, line: 2118, type: !180, scopeLine: 2118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6006, keyInstructions: true)
!6006 = !{!6007}
!6007 = !DILocalVariable(name: "task", arg: 1, scope: !6005, file: !139, line: 2118, type: !182)
!6008 = !DILocation(line: 0, scope: !6005)
!6009 = !DILocation(line: 2119, column: 18, scope: !6005)
!6010 = !DILocation(line: 2119, column: 12, scope: !6005)
!6011 = !DILocation(line: 2119, column: 5, scope: !6005)
!6012 = !DILocation(line: 2120, column: 1, scope: !6005, atomGroup: 1, atomRank: 1)
!6013 = !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !139, file: !139, line: 1543, type: !4504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6014 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !139, file: !139, line: 1541, type: !4504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6015 = !DISubprogram(name: "EftCam_IsActive", scope: !139, file: !139, line: 1534, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6016 = distinct !DISubprogram(name: "EftRay_Reset", scope: !139, file: !139, line: 2201, type: !180, scopeLine: 2201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6017, keyInstructions: true)
!6017 = !{!6018}
!6018 = !DILocalVariable(name: "task", arg: 1, scope: !6016, file: !139, line: 2201, type: !182)
!6019 = !DILocation(line: 0, scope: !6016)
!6020 = !DILocation(line: 2202, column: 5, scope: !6016)
!6021 = !DILocation(line: 2203, column: 1, scope: !6016, atomGroup: 1, atomRank: 1)
!6022 = distinct !DISubprogram(name: "EftRay_Draw", scope: !139, file: !139, line: 2206, type: !180, scopeLine: 2206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6023, keyInstructions: true)
!6023 = !{!6024, !6025}
!6024 = !DILocalVariable(name: "task", arg: 1, scope: !6022, file: !139, line: 2206, type: !182)
!6025 = !DILocalVariable(name: "w", scope: !6022, file: !139, line: 2207, type: !5044)
!6026 = !DILocation(line: 0, scope: !6022)
!6027 = !DILocation(line: 2207, column: 43, scope: !6022)
!6028 = !DILocation(line: 2207, column: 43, scope: !6022, atomGroup: 1, atomRank: 2)
!6029 = !DILocation(line: 2209, column: 37, scope: !6030)
!6030 = distinct !DILexicalBlock(scope: !6022, file: !139, line: 2209, column: 9)
!6031 = !DILocation(line: 2209, column: 47, scope: !6030)
!6032 = !DILocation(line: 2209, column: 44, scope: !6030)
!6033 = !DILocation(line: 2209, column: 10, scope: !6030)
!6034 = !DILocation(line: 2209, column: 10, scope: !6030, atomGroup: 2, atomRank: 2)
!6035 = !DILocation(line: 2209, column: 9, scope: !6030, atomGroup: 2, atomRank: 1)
!6036 = !DILocation(line: 2210, column: 25, scope: !6037)
!6037 = distinct !DILexicalBlock(scope: !6030, file: !139, line: 2209, column: 54)
!6038 = !DILocation(line: 2210, column: 9, scope: !6037)
!6039 = !DILocation(line: 2211, column: 5, scope: !6037)
!6040 = !DILocation(line: 2212, column: 1, scope: !6022, atomGroup: 3, atomRank: 1)
!6041 = distinct !DISubprogram(name: "EftRay_DrawRays", scope: !139, file: !139, line: 2274, type: !6042, scopeLine: 2274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6044, keyInstructions: true)
!6042 = !DISubroutineType(types: !6043)
!6043 = !{null, !5826}
!6044 = !{!6045, !6046, !6047, !6049, !6050, !6052, !6053, !6054, !6055, !6056, !6057, !6058, !6060, !6061, !6062, !6067}
!6045 = !DILocalVariable(name: "w", arg: 1, scope: !6041, file: !139, line: 2274, type: !5826)
!6046 = !DILocalVariable(name: "off", scope: !6041, file: !139, line: 2275, type: !102)
!6047 = !DILocalVariable(name: "corner", scope: !6041, file: !139, line: 2276, type: !6048)
!6048 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 512, elements: !28)
!6049 = !DILocalVariable(name: "m", scope: !6041, file: !139, line: 2277, type: !220)
!6050 = !DILocalVariable(name: "base", scope: !6041, file: !139, line: 2278, type: !6051)
!6051 = !DICompositeType(tag: DW_TAG_array_type, baseType: !298, size: 512, align: 128, elements: !28)
!6052 = !DILocalVariable(name: "node", scope: !6041, file: !139, line: 2280, type: !102)
!6053 = !DILocalVariable(name: "scr", scope: !6041, file: !139, line: 2281, type: !342)
!6054 = !DILocalVariable(name: "v", scope: !6041, file: !139, line: 2282, type: !102)
!6055 = !DILocalVariable(name: "v2", scope: !6041, file: !139, line: 2283, type: !102)
!6056 = !DILocalVariable(name: "ray", scope: !6041, file: !139, line: 2284, type: !5111)
!6057 = !DILocalVariable(name: "c", scope: !6041, file: !139, line: 2285, type: !101)
!6058 = !DILocalVariable(name: "bp", scope: !6041, file: !139, line: 2286, type: !6059)
!6059 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !298, size: 32)
!6060 = !DILocalVariable(name: "i", scope: !6041, file: !139, line: 2287, type: !51)
!6061 = !DILocalVariable(name: "j", scope: !6041, file: !139, line: 2288, type: !51)
!6062 = !DILocalVariable(name: "__r2l23", scope: !6063, file: !139, line: 2314, type: !284)
!6063 = distinct !DILexicalBlock(scope: !6064, file: !139, line: 2314, column: 18)
!6064 = distinct !DILexicalBlock(scope: !6065, file: !139, line: 2313, column: 47)
!6065 = distinct !DILexicalBlock(scope: !6066, file: !139, line: 2313, column: 17)
!6066 = distinct !DILexicalBlock(scope: !6041, file: !139, line: 2300, column: 23)
!6067 = !DILocalVariable(name: "__r2l24", scope: !6063, file: !139, line: 2314, type: !51)
!6068 = distinct !DIAssignID()
!6069 = !DILocation(line: 0, scope: !6041)
!6070 = distinct !DIAssignID()
!6071 = distinct !DIAssignID()
!6072 = distinct !DIAssignID()
!6073 = distinct !DIAssignID()
!6074 = distinct !DIAssignID()
!6075 = distinct !DIAssignID()
!6076 = !DILocation(line: 2275, column: 5, scope: !6041)
!6077 = !DILocation(line: 2276, column: 5, scope: !6041)
!6078 = !DILocation(line: 2277, column: 5, scope: !6041)
!6079 = !DILocation(line: 2280, column: 5, scope: !6041)
!6080 = !DILocation(line: 2281, column: 5, scope: !6041)
!6081 = !DILocation(line: 2282, column: 5, scope: !6041)
!6082 = !DILocation(line: 2283, column: 5, scope: !6041)
!6083 = !DILocation(line: 2290, column: 12, scope: !6084)
!6084 = distinct !DILexicalBlock(scope: !6041, file: !139, line: 2290, column: 9)
!6085 = !DILocation(line: 2290, column: 18, scope: !6084, atomGroup: 2, atomRank: 2)
!6086 = !DILocation(line: 2290, column: 18, scope: !6084, atomGroup: 2, atomRank: 1)
!6087 = !DILocation(line: 2291, column: 14, scope: !6088)
!6088 = distinct !DILexicalBlock(scope: !6089, file: !139, line: 2291, column: 13)
!6089 = distinct !DILexicalBlock(scope: !6084, file: !139, line: 2290, column: 24)
!6090 = !DILocation(line: 2291, column: 14, scope: !6088, atomGroup: 3, atomRank: 2)
!6091 = !DILocation(line: 2291, column: 13, scope: !6088, atomGroup: 3, atomRank: 1)
!6092 = !DILocation(line: 2292, column: 43, scope: !6093)
!6093 = distinct !DILexicalBlock(scope: !6094, file: !139, line: 2292, column: 17)
!6094 = distinct !DILexicalBlock(scope: !6088, file: !139, line: 2291, column: 33)
!6095 = !DILocation(line: 2292, column: 18, scope: !6093)
!6096 = !DILocation(line: 2292, column: 18, scope: !6093, atomGroup: 4, atomRank: 2)
!6097 = !DILocation(line: 2292, column: 17, scope: !6093, atomGroup: 4, atomRank: 1)
!6098 = !DILocation(line: 2296, column: 38, scope: !6099)
!6099 = distinct !DILexicalBlock(scope: !6089, file: !139, line: 2296, column: 13)
!6100 = !DILocation(line: 2296, column: 13, scope: !6099)
!6101 = !DILocation(line: 2296, column: 13, scope: !6099, atomGroup: 6, atomRank: 2)
!6102 = !DILocation(line: 2296, column: 13, scope: !6099, atomGroup: 6, atomRank: 1)
!6103 = !DILocation(line: 2300, column: 16, scope: !6041)
!6104 = !DILocation(line: 2300, column: 16, scope: !6041, atomGroup: 8, atomRank: 2)
!6105 = !DILocation(line: 2300, column: 5, scope: !6041, atomGroup: 8, atomRank: 1)
!6106 = !DILocation(line: 2302, column: 13, scope: !6066)
!6107 = !DILocation(line: 2303, column: 35, scope: !6066)
!6108 = !DILocation(line: 2303, column: 13, scope: !6066)
!6109 = !DILocation(line: 2304, column: 64, scope: !6066)
!6110 = !DILocation(line: 2304, column: 78, scope: !6066)
!6111 = !DILocation(line: 2304, column: 31, scope: !6066)
!6112 = !DILocation(line: 2304, column: 13, scope: !6066)
!6113 = !DILocation(line: 2305, column: 13, scope: !6066)
!6114 = !DILocation(line: 2305, column: 23, scope: !6066, atomGroup: 9, atomRank: 1)
!6115 = distinct !DIAssignID()
!6116 = !DILocation(line: 2306, column: 13, scope: !6066)
!6117 = !DILocation(line: 2306, column: 23, scope: !6066, atomGroup: 10, atomRank: 1)
!6118 = distinct !DIAssignID()
!6119 = !DILocation(line: 2307, column: 13, scope: !6066)
!6120 = !DILocation(line: 2307, column: 23, scope: !6066, atomGroup: 11, atomRank: 1)
!6121 = distinct !DIAssignID()
!6122 = !DILocation(line: 2308, column: 13, scope: !6066)
!6123 = !DILocation(line: 2308, column: 23, scope: !6066, atomGroup: 12, atomRank: 1)
!6124 = distinct !DIAssignID()
!6125 = !DILocation(line: 2309, column: 13, scope: !6066)
!6126 = !DILocation(line: 2311, column: 13, scope: !6066, atomGroup: 13, atomRank: 1)
!6127 = !DILocation(line: 2313, column: 20, scope: !6065)
!6128 = !DILocation(line: 2313, column: 30, scope: !6065, atomGroup: 14, atomRank: 1)
!6129 = !DILocation(line: 0, scope: !6063)
!6130 = !DILocation(line: 2314, column: 105, scope: !6063)
!6131 = !DILocation(line: 2314, column: 74, scope: !6063, atomGroup: 17, atomRank: 2)
!6132 = !DILocation(line: 2314, column: 114, scope: !6063)
!6133 = !DILocation(line: 2315, column: 73, scope: !6064)
!6134 = !DILocation(line: 2315, column: 87, scope: !6064)
!6135 = !DILocation(line: 2315, column: 40, scope: !6064)
!6136 = !DILocation(line: 2315, column: 17, scope: !6064)
!6137 = !DILocation(line: 2316, column: 25, scope: !6138)
!6138 = distinct !DILexicalBlock(scope: !6064, file: !139, line: 2316, column: 21)
!6139 = !DILocation(line: 2316, column: 27, scope: !6138, atomGroup: 18, atomRank: 2)
!6140 = !DILocation(line: 2316, column: 27, scope: !6138, atomGroup: 18, atomRank: 1)
!6141 = !DILocation(line: 2319, column: 33, scope: !6064)
!6142 = !DILocation(line: 2319, column: 35, scope: !6064)
!6143 = !DILocation(line: 2319, column: 45, scope: !6064, atomGroup: 20, atomRank: 3)
!6144 = !DILocation(line: 2319, column: 28, scope: !6064, atomGroup: 20, atomRank: 2)
!6145 = !DILocation(line: 2319, column: 20, scope: !6064)
!6146 = !DILocation(line: 2319, column: 26, scope: !6064, atomGroup: 20, atomRank: 1)
!6147 = !DILocation(line: 2320, column: 33, scope: !6064)
!6148 = !DILocation(line: 2320, column: 35, scope: !6064)
!6149 = !DILocation(line: 2320, column: 45, scope: !6064, atomGroup: 21, atomRank: 3)
!6150 = !DILocation(line: 2320, column: 28, scope: !6064, atomGroup: 21, atomRank: 2)
!6151 = !DILocation(line: 2320, column: 24, scope: !6064)
!6152 = !DILocation(line: 2320, column: 26, scope: !6064, atomGroup: 21, atomRank: 1)
!6153 = !DILocation(line: 2321, column: 24, scope: !6064)
!6154 = !DILocation(line: 2321, column: 26, scope: !6064, atomGroup: 22, atomRank: 1)
!6155 = !DILocation(line: 2322, column: 24, scope: !6064)
!6156 = !DILocation(line: 2322, column: 26, scope: !6064, atomGroup: 23, atomRank: 1)
!6157 = !DILocation(line: 2323, column: 13, scope: !6064)
!6158 = !DILocation(line: 2324, column: 35, scope: !6066)
!6159 = !DILocation(line: 2324, column: 13, scope: !6066)
!6160 = !DILocation(line: 2326, column: 13, scope: !6066, atomGroup: 24, atomRank: 1)
!6161 = !DILocation(line: 0, scope: !6066)
!6162 = !DILocation(line: 2328, column: 5, scope: !6041)
!6163 = !DILocation(line: 2329, column: 53, scope: !6041)
!6164 = !DILocation(line: 2329, column: 67, scope: !6041)
!6165 = !DILocation(line: 2329, column: 20, scope: !6041)
!6166 = !DILocation(line: 2329, column: 5, scope: !6041)
!6167 = !DILocation(line: 2331, column: 24, scope: !6168)
!6168 = distinct !DILexicalBlock(scope: !6041, file: !139, line: 2331, column: 5)
!6169 = !DILocation(line: 2331, column: 19, scope: !6168, atomGroup: 374, atomRank: 1)
!6170 = !DILocation(line: 2331, column: 5, scope: !6041, atomGroup: 375, atomRank: 1)
!6171 = !DILocation(line: 2330, column: 11, scope: !6041, atomGroup: 25, atomRank: 2)
!6172 = !DILocation(line: 2332, column: 9, scope: !6173, atomGroup: 33, atomRank: 1)
!6173 = distinct !DILexicalBlock(scope: !6168, file: !139, line: 2331, column: 43)
!6174 = !DILocation(line: 0, scope: !6173)
!6175 = !DILocation(line: 2333, column: 23, scope: !6176)
!6176 = distinct !DILexicalBlock(scope: !6177, file: !139, line: 2332, column: 53)
!6177 = distinct !DILexicalBlock(scope: !6173, file: !139, line: 2332, column: 9)
!6178 = !DILocation(line: 2333, column: 32, scope: !6176)
!6179 = !DILocation(line: 2333, column: 25, scope: !6176)
!6180 = !DILocation(line: 2333, column: 49, scope: !6176)
!6181 = !DILocation(line: 2333, column: 38, scope: !6176, atomGroup: 34, atomRank: 2)
!6182 = !DILocation(line: 2333, column: 17, scope: !6176, atomGroup: 34, atomRank: 1)
!6183 = distinct !DIAssignID()
!6184 = !DILocation(line: 2334, column: 23, scope: !6176)
!6185 = !DILocation(line: 2334, column: 32, scope: !6176)
!6186 = !DILocation(line: 2334, column: 25, scope: !6176)
!6187 = !DILocation(line: 2334, column: 50, scope: !6176)
!6188 = !DILocation(line: 2334, column: 39, scope: !6176, atomGroup: 35, atomRank: 2)
!6189 = !DILocation(line: 2334, column: 17, scope: !6176, atomGroup: 35, atomRank: 1)
!6190 = distinct !DIAssignID()
!6191 = !DILocation(line: 2335, column: 23, scope: !6176)
!6192 = !DILocation(line: 2335, column: 23, scope: !6176, atomGroup: 36, atomRank: 2)
!6193 = !DILocation(line: 2335, column: 17, scope: !6176, atomGroup: 36, atomRank: 1)
!6194 = distinct !DIAssignID()
!6195 = !DILocation(line: 2336, column: 23, scope: !6176)
!6196 = !DILocation(line: 2336, column: 23, scope: !6176, atomGroup: 37, atomRank: 2)
!6197 = !DILocation(line: 2336, column: 17, scope: !6176, atomGroup: 37, atomRank: 1)
!6198 = distinct !DIAssignID()
!6199 = !DILocation(line: 2337, column: 41, scope: !6176)
!6200 = !DILocation(line: 2337, column: 54, scope: !6176)
!6201 = !DILocation(line: 2337, column: 47, scope: !6176)
!6202 = !DILocation(line: 2337, column: 36, scope: !6176)
!6203 = !DILocation(line: 2337, column: 13, scope: !6176)
!6204 = !DILocation(line: 2338, column: 13, scope: !6176)
!6205 = !DILocation(line: 2339, column: 13, scope: !6176)
!6206 = !DILocation(line: 2340, column: 38, scope: !6176)
!6207 = !DILocation(line: 2340, column: 13, scope: !6176)
!6208 = !DILocation(line: 2341, column: 13, scope: !6176)
!6209 = !DILocation(line: 2342, column: 25, scope: !6176)
!6210 = !DILocation(line: 2342, column: 13, scope: !6176)
!6211 = !DILocation(line: 2343, column: 14, scope: !6176, atomGroup: 38, atomRank: 2)
!6212 = !DILocation(line: 2344, column: 15, scope: !6176, atomGroup: 39, atomRank: 2)
!6213 = !DILocation(line: 2345, column: 14, scope: !6176, atomGroup: 40, atomRank: 2)
!6214 = !DILocation(line: 2346, column: 19, scope: !6215, atomGroup: 41, atomRank: 2)
!6215 = distinct !DILexicalBlock(scope: !6176, file: !139, line: 2346, column: 17)
!6216 = !DILocation(line: 2346, column: 19, scope: !6215, atomGroup: 41, atomRank: 1)
!6217 = !DILocation(line: 2350, column: 16, scope: !6218)
!6218 = distinct !DILexicalBlock(scope: !6173, file: !139, line: 2350, column: 13)
!6219 = !DILocation(line: 2350, column: 22, scope: !6218, atomGroup: 44, atomRank: 2)
!6220 = !DILocation(line: 0, scope: !6218)
!6221 = !DILocation(line: 2350, column: 22, scope: !6218, atomGroup: 44, atomRank: 1)
!6222 = !DILocation(line: 2351, column: 13, scope: !6223)
!6223 = distinct !DILexicalBlock(scope: !6218, file: !139, line: 2350, column: 28)
!6224 = !DILocation(line: 2353, column: 9, scope: !6223)
!6225 = !DILocation(line: 2354, column: 13, scope: !6226)
!6226 = distinct !DILexicalBlock(scope: !6218, file: !139, line: 2353, column: 16)
!6227 = !DILocation(line: 2331, column: 32, scope: !6168, atomGroup: 45, atomRank: 2)
!6228 = !DILocation(line: 2331, column: 39, scope: !6168, atomGroup: 46, atomRank: 2)
!6229 = !DILocation(line: 2331, column: 19, scope: !6168, atomGroup: 27, atomRank: 1)
!6230 = !DILocation(line: 2331, column: 5, scope: !6041, atomGroup: 28, atomRank: 1)
!6231 = distinct !{!6231, !6232, !6233}
!6232 = !DILocation(line: 2331, column: 5, scope: !6041)
!6233 = !DILocation(line: 2357, column: 5, scope: !6041)
!6234 = !DILocation(line: 2358, column: 5, scope: !6041)
!6235 = !DILocation(line: 2359, column: 1, scope: !6041)
!6236 = !DILocation(line: 2359, column: 1, scope: !6041, atomGroup: 48, atomRank: 1)
!6237 = !DISubprogram(name: "EftTexSet_Keep32", scope: !139, file: !139, line: 1531, type: !6238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6238 = !DISubroutineType(types: !6239)
!6239 = !{null, !251, !51, !51}
!6240 = !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !139, file: !139, line: 1544, type: !4504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6241 = !DISubprogram(name: "Mtx_InverseRT", scope: !139, file: !139, line: 1504, type: !6242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6242 = !DISubroutineType(types: !6243)
!6243 = !{null, !285, !285}
!6244 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !139, file: !139, line: 1542, type: !6245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6245 = !DISubroutineType(types: !6246)
!6246 = !{null, !51, !51, !284}
!6247 = !DISubprogram(name: "Mtx_ProjectPoint", scope: !139, file: !139, line: 1517, type: !6248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6248 = !DISubroutineType(types: !6249)
!6249 = !{!51, !341, !285, !284}
!6250 = distinct !DISubprogram(name: "EftRay_DrawQuad3D", scope: !139, file: !139, line: 2362, type: !6251, scopeLine: 2363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6254, keyInstructions: true)
!6251 = !DISubroutineType(types: !6252)
!6252 = !{null, !284, !40, !40, !40, !40, !40, !40, !40, !40, !51, !6253, !20}
!6253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5733, size: 64)
!6254 = !{!6255, !6256, !6257, !6258, !6259, !6260, !6261, !6262, !6263, !6264, !6265, !6266, !6267, !6275, !6276}
!6255 = !DILocalVariable(name: "corner", arg: 1, scope: !6250, file: !139, line: 2362, type: !284)
!6256 = !DILocalVariable(name: "r0", arg: 2, scope: !6250, file: !139, line: 2362, type: !40)
!6257 = !DILocalVariable(name: "g0", arg: 3, scope: !6250, file: !139, line: 2362, type: !40)
!6258 = !DILocalVariable(name: "b0", arg: 4, scope: !6250, file: !139, line: 2362, type: !40)
!6259 = !DILocalVariable(name: "a0", arg: 5, scope: !6250, file: !139, line: 2362, type: !40)
!6260 = !DILocalVariable(name: "r1", arg: 6, scope: !6250, file: !139, line: 2362, type: !40)
!6261 = !DILocalVariable(name: "g1", arg: 7, scope: !6250, file: !139, line: 2362, type: !40)
!6262 = !DILocalVariable(name: "b1", arg: 8, scope: !6250, file: !139, line: 2362, type: !40)
!6263 = !DILocalVariable(name: "a1", arg: 9, scope: !6250, file: !139, line: 2362, type: !40)
!6264 = !DILocalVariable(name: "blend", arg: 10, scope: !6250, file: !139, line: 2362, type: !51)
!6265 = !DILocalVariable(name: "tex", arg: 11, scope: !6250, file: !139, line: 2362, type: !6253)
!6266 = !DILocalVariable(name: "segs", arg: 12, scope: !6250, file: !139, line: 2363, type: !20)
!6267 = !DILocalVariable(name: "poly", scope: !6250, file: !139, line: 2364, type: !6268)
!6268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6269, size: 3456, elements: !3023)
!6269 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftTClipVtx", file: !184, line: 225, baseType: !6270)
!6270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftTClipVtx", file: !184, line: 221, size: 384, elements: !6271)
!6271 = !{!6272, !6273, !6274}
!6272 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !6270, file: !184, line: 222, baseType: !298, size: 128, align: 128)
!6273 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !6270, file: !184, line: 223, baseType: !298, size: 128, align: 128, offset: 128)
!6274 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !6270, file: !184, line: 224, baseType: !298, size: 128, align: 128, offset: 256)
!6275 = !DILocalVariable(name: "st", scope: !6250, file: !139, line: 2365, type: !6048)
!6276 = !DILocalVariable(name: "col", scope: !6250, file: !139, line: 2366, type: !6048)
!6277 = distinct !DIAssignID()
!6278 = !DILocation(line: 0, scope: !6250)
!6279 = distinct !DIAssignID()
!6280 = distinct !DIAssignID()
!6281 = !DILocation(line: 2364, column: 5, scope: !6250)
!6282 = !DILocation(line: 2365, column: 5, scope: !6250)
!6283 = !DILocation(line: 2366, column: 5, scope: !6250)
!6284 = !DILocation(line: 2368, column: 5, scope: !6250)
!6285 = !DILocation(line: 2369, column: 15, scope: !6250)
!6286 = !DILocation(line: 2369, column: 5, scope: !6250)
!6287 = !DILocation(line: 2370, column: 15, scope: !6250)
!6288 = !DILocation(line: 2370, column: 5, scope: !6250)
!6289 = !DILocation(line: 2371, column: 15, scope: !6250)
!6290 = !DILocation(line: 2371, column: 5, scope: !6250)
!6291 = !DILocation(line: 2372, column: 23, scope: !6250)
!6292 = !DILocation(line: 2372, column: 27, scope: !6250)
!6293 = !DILocation(line: 2372, column: 31, scope: !6250)
!6294 = !DILocation(line: 2372, column: 35, scope: !6250)
!6295 = !DILocation(line: 2372, column: 5, scope: !6250)
!6296 = !DILocation(line: 2373, column: 15, scope: !6250)
!6297 = !DILocation(line: 2373, column: 5, scope: !6250)
!6298 = !DILocation(line: 2374, column: 15, scope: !6250)
!6299 = !DILocation(line: 2374, column: 23, scope: !6250)
!6300 = !DILocation(line: 2374, column: 27, scope: !6250)
!6301 = !DILocation(line: 2374, column: 31, scope: !6250)
!6302 = !DILocation(line: 2374, column: 35, scope: !6250)
!6303 = !DILocation(line: 2374, column: 5, scope: !6250)
!6304 = !DILocation(line: 2375, column: 15, scope: !6250)
!6305 = !DILocation(line: 2375, column: 5, scope: !6250)
!6306 = !DILocation(line: 2376, column: 5, scope: !6250)
!6307 = !DILocation(line: 2377, column: 42, scope: !6250)
!6308 = !DILocation(line: 2377, column: 5, scope: !6250)
!6309 = !DILocation(line: 2378, column: 29, scope: !6250)
!6310 = !DILocation(line: 2378, column: 5, scope: !6250)
!6311 = !DILocation(line: 2379, column: 42, scope: !6250)
!6312 = !DILocation(line: 2379, column: 5, scope: !6250)
!6313 = !DILocation(line: 2380, column: 1, scope: !6250)
!6314 = !DILocation(line: 2380, column: 1, scope: !6250, atomGroup: 1, atomRank: 1)
!6315 = distinct !DISubprogram(name: "EftRay_DrawQuad2D", scope: !139, file: !139, line: 2402, type: !6316, scopeLine: 2403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6318, keyInstructions: true)
!6316 = !DISubroutineType(types: !6317)
!6317 = !{null, !284, !51, !40, !40, !40, !40, !40, !40, !40, !40, !51, !6253, !20}
!6318 = !{!6319, !6320, !6321, !6322, !6323, !6324, !6325, !6326, !6327, !6328, !6329, !6330, !6331, !6332, !6333, !6334, !6336, !6338, !6339, !6340, !6341, !6342, !6343, !6344, !6345, !6346}
!6319 = !DILocalVariable(name: "corner", arg: 1, scope: !6315, file: !139, line: 2402, type: !284)
!6320 = !DILocalVariable(name: "z", arg: 2, scope: !6315, file: !139, line: 2402, type: !51)
!6321 = !DILocalVariable(name: "r0", arg: 3, scope: !6315, file: !139, line: 2402, type: !40)
!6322 = !DILocalVariable(name: "g0", arg: 4, scope: !6315, file: !139, line: 2402, type: !40)
!6323 = !DILocalVariable(name: "b0", arg: 5, scope: !6315, file: !139, line: 2402, type: !40)
!6324 = !DILocalVariable(name: "a0", arg: 6, scope: !6315, file: !139, line: 2402, type: !40)
!6325 = !DILocalVariable(name: "r1", arg: 7, scope: !6315, file: !139, line: 2402, type: !40)
!6326 = !DILocalVariable(name: "g1", arg: 8, scope: !6315, file: !139, line: 2402, type: !40)
!6327 = !DILocalVariable(name: "b1", arg: 9, scope: !6315, file: !139, line: 2402, type: !40)
!6328 = !DILocalVariable(name: "a1", arg: 10, scope: !6315, file: !139, line: 2402, type: !40)
!6329 = !DILocalVariable(name: "blend", arg: 11, scope: !6315, file: !139, line: 2402, type: !51)
!6330 = !DILocalVariable(name: "tex", arg: 12, scope: !6315, file: !139, line: 2403, type: !6253)
!6331 = !DILocalVariable(name: "segs", arg: 13, scope: !6315, file: !139, line: 2403, type: !20)
!6332 = !DILocalVariable(name: "tv", scope: !6315, file: !139, line: 2404, type: !6048)
!6333 = !DILocalVariable(name: "p", scope: !6315, file: !139, line: 2405, type: !6048)
!6334 = !DILocalVariable(name: "d", scope: !6315, file: !139, line: 2406, type: !6335)
!6335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 256, elements: !135)
!6336 = !DILocalVariable(name: "scr", scope: !6315, file: !139, line: 2407, type: !6337)
!6337 = !DICompositeType(tag: DW_TAG_array_type, baseType: !342, size: 512, elements: !28)
!6338 = !DILocalVariable(name: "uv", scope: !6315, file: !139, line: 2408, type: !6051)
!6339 = !DILocalVariable(name: "aStep", scope: !6315, file: !139, line: 2410, type: !51)
!6340 = !DILocalVariable(name: "t", scope: !6315, file: !139, line: 2411, type: !20)
!6341 = !DILocalVariable(name: "inv", scope: !6315, file: !139, line: 2412, type: !20)
!6342 = !DILocalVariable(name: "vStep0", scope: !6315, file: !139, line: 2413, type: !20)
!6343 = !DILocalVariable(name: "vStep1", scope: !6315, file: !139, line: 2414, type: !20)
!6344 = !DILocalVariable(name: "aNext", scope: !6315, file: !139, line: 2415, type: !51)
!6345 = !DILocalVariable(name: "aCur", scope: !6315, file: !139, line: 2416, type: !51)
!6346 = !DILocalVariable(name: "q", scope: !6315, file: !139, line: 2417, type: !349)
!6347 = distinct !DIAssignID()
!6348 = !DILocation(line: 0, scope: !6315)
!6349 = distinct !DIAssignID()
!6350 = distinct !DIAssignID()
!6351 = !DILocation(line: 2405, column: 5, scope: !6315)
!6352 = !DILocation(line: 2406, column: 5, scope: !6315)
!6353 = !DILocation(line: 2407, column: 5, scope: !6315)
!6354 = distinct !DIAssignID()
!6355 = distinct !DIAssignID()
!6356 = distinct !DIAssignID()
!6357 = distinct !DIAssignID()
!6358 = !DILocation(line: 2411, column: 27, scope: !6315, atomGroup: 2, atomRank: 2)
!6359 = !DILocation(line: 2419, column: 22, scope: !6315)
!6360 = !DILocation(line: 2419, column: 5, scope: !6315)
!6361 = !DILocation(line: 2420, column: 15, scope: !6315)
!6362 = !DILocation(line: 2420, column: 22, scope: !6315)
!6363 = !DILocation(line: 2420, column: 34, scope: !6315)
!6364 = !DILocation(line: 2420, column: 5, scope: !6315)
!6365 = !DILocation(line: 2421, column: 5, scope: !6315)
!6366 = !DILocation(line: 2422, column: 5, scope: !6315)
!6367 = !DILocation(line: 2423, column: 5, scope: !6315)
!6368 = !DILocation(line: 2424, column: 16, scope: !6315)
!6369 = !DILocation(line: 2424, column: 5, scope: !6315)
!6370 = !DILocation(line: 2427, column: 34, scope: !6315, atomGroup: 6, atomRank: 2)
!6371 = !DILocation(line: 2429, column: 19, scope: !6315)
!6372 = !DILocation(line: 2429, column: 24, scope: !6315)
!6373 = !DILocation(line: 2429, column: 22, scope: !6315)
!6374 = !DILocation(line: 2429, column: 13, scope: !6315)
!6375 = !DILocation(line: 2429, column: 28, scope: !6315, atomGroup: 8, atomRank: 3)
!6376 = !DILocation(line: 2429, column: 13, scope: !6315, atomGroup: 8, atomRank: 2)
!6377 = !DILocation(line: 2430, column: 5, scope: !6315)
!6378 = !DILocation(line: 2430, column: 10, scope: !6315)
!6379 = !DILocation(line: 2430, column: 12, scope: !6315, atomGroup: 9, atomRank: 1)
!6380 = distinct !DIAssignID()
!6381 = !DILocation(line: 2431, column: 5, scope: !6315)
!6382 = !DILocation(line: 2431, column: 10, scope: !6315)
!6383 = !DILocation(line: 2431, column: 12, scope: !6315, atomGroup: 10, atomRank: 1)
!6384 = distinct !DIAssignID()
!6385 = !DILocation(line: 2432, column: 10, scope: !6315)
!6386 = !DILocation(line: 2432, column: 12, scope: !6315, atomGroup: 11, atomRank: 1)
!6387 = distinct !DIAssignID()
!6388 = !DILocation(line: 2433, column: 10, scope: !6315)
!6389 = !DILocation(line: 2433, column: 12, scope: !6315, atomGroup: 12, atomRank: 1)
!6390 = distinct !DIAssignID()
!6391 = !DILocation(line: 2434, column: 52, scope: !6392)
!6392 = distinct !DILexicalBlock(scope: !6315, file: !139, line: 2434, column: 5)
!6393 = !DILocation(line: 2434, column: 5, scope: !6315, atomGroup: 373, atomRank: 1)
!6394 = !DILocation(line: 2435, column: 9, scope: !6395)
!6395 = distinct !DILexicalBlock(scope: !6392, file: !139, line: 2434, column: 68)
!6396 = !DILocation(line: 2436, column: 9, scope: !6395)
!6397 = !DILocation(line: 2437, column: 15, scope: !6395, atomGroup: 17, atomRank: 2)
!6398 = !DILocation(line: 2438, column: 27, scope: !6395, atomGroup: 18, atomRank: 2)
!6399 = !DILocation(line: 2439, column: 27, scope: !6395, atomGroup: 19, atomRank: 2)
!6400 = !DILocation(line: 2440, column: 9, scope: !6395)
!6401 = !DILocation(line: 2441, column: 9, scope: !6395)
!6402 = !DILocation(line: 2442, column: 9, scope: !6395)
!6403 = !DILocation(line: 2443, column: 9, scope: !6395)
!6404 = !DILocation(line: 2444, column: 44, scope: !6395, atomGroup: 20, atomRank: 2)
!6405 = !DILocation(line: 2445, column: 44, scope: !6395, atomGroup: 21, atomRank: 2)
!6406 = !DILocation(line: 2445, column: 16, scope: !6395, atomGroup: 21, atomRank: 1)
!6407 = !DILocation(line: 2446, column: 12, scope: !6395)
!6408 = !DILocation(line: 2446, column: 17, scope: !6395, atomGroup: 22, atomRank: 1)
!6409 = !DILocation(line: 2447, column: 16, scope: !6395, atomGroup: 23, atomRank: 1)
!6410 = !DILocation(line: 2448, column: 12, scope: !6395)
!6411 = !DILocation(line: 2448, column: 17, scope: !6395, atomGroup: 24, atomRank: 1)
!6412 = !DILocation(line: 2449, column: 12, scope: !6395)
!6413 = !DILocation(line: 2449, column: 17, scope: !6395, atomGroup: 25, atomRank: 1)
!6414 = !DILocation(line: 2450, column: 12, scope: !6395)
!6415 = !DILocation(line: 2450, column: 17, scope: !6395, atomGroup: 26, atomRank: 1)
!6416 = !DILocation(line: 2451, column: 12, scope: !6395)
!6417 = !DILocation(line: 2451, column: 17, scope: !6395, atomGroup: 27, atomRank: 1)
!6418 = !DILocation(line: 2452, column: 12, scope: !6395)
!6419 = !DILocation(line: 2452, column: 17, scope: !6395, atomGroup: 28, atomRank: 1)
!6420 = !DILocation(line: 2453, column: 12, scope: !6395)
!6421 = !DILocation(line: 2453, column: 25, scope: !6395, atomGroup: 29, atomRank: 1)
!6422 = !DILocation(line: 2454, column: 9, scope: !6395)
!6423 = !DILocation(line: 2454, column: 25, scope: !6395, atomGroup: 30, atomRank: 1)
!6424 = !DILocation(line: 2455, column: 9, scope: !6395)
!6425 = !DILocation(line: 2455, column: 25, scope: !6395, atomGroup: 31, atomRank: 1)
!6426 = !DILocation(line: 2456, column: 27, scope: !6395, atomGroup: 32, atomRank: 2)
!6427 = !DILocation(line: 2456, column: 9, scope: !6395)
!6428 = !DILocation(line: 2456, column: 25, scope: !6395, atomGroup: 32, atomRank: 1)
!6429 = !DILocation(line: 2457, column: 17, scope: !6395)
!6430 = !DILocation(line: 2457, column: 19, scope: !6395, atomGroup: 33, atomRank: 1)
!6431 = !DILocation(line: 2458, column: 9, scope: !6395)
!6432 = !DILocation(line: 2458, column: 25, scope: !6395, atomGroup: 34, atomRank: 1)
!6433 = !DILocation(line: 2459, column: 9, scope: !6395)
!6434 = !DILocation(line: 2459, column: 25, scope: !6395, atomGroup: 35, atomRank: 1)
!6435 = !DILocation(line: 2460, column: 9, scope: !6395)
!6436 = !DILocation(line: 2460, column: 25, scope: !6395, atomGroup: 36, atomRank: 1)
!6437 = !DILocation(line: 2461, column: 9, scope: !6395)
!6438 = !DILocation(line: 2461, column: 25, scope: !6395, atomGroup: 37, atomRank: 1)
!6439 = !DILocation(line: 2462, column: 17, scope: !6395)
!6440 = !DILocation(line: 2462, column: 19, scope: !6395, atomGroup: 38, atomRank: 1)
!6441 = !DILocation(line: 2463, column: 9, scope: !6395)
!6442 = !DILocation(line: 2463, column: 25, scope: !6395, atomGroup: 39, atomRank: 1)
!6443 = !DILocation(line: 2464, column: 9, scope: !6395)
!6444 = !DILocation(line: 2464, column: 25, scope: !6395, atomGroup: 40, atomRank: 1)
!6445 = !DILocation(line: 2465, column: 9, scope: !6395)
!6446 = !DILocation(line: 2465, column: 25, scope: !6395, atomGroup: 41, atomRank: 1)
!6447 = !DILocation(line: 2466, column: 27, scope: !6395, atomGroup: 42, atomRank: 2)
!6448 = !DILocation(line: 2466, column: 9, scope: !6395)
!6449 = !DILocation(line: 2466, column: 25, scope: !6395, atomGroup: 42, atomRank: 1)
!6450 = !DILocation(line: 2467, column: 17, scope: !6395)
!6451 = !DILocation(line: 2467, column: 19, scope: !6395, atomGroup: 43, atomRank: 1)
!6452 = !DILocation(line: 2468, column: 9, scope: !6395)
!6453 = !DILocation(line: 2468, column: 25, scope: !6395, atomGroup: 44, atomRank: 1)
!6454 = !DILocation(line: 2469, column: 9, scope: !6395)
!6455 = !DILocation(line: 2469, column: 25, scope: !6395, atomGroup: 45, atomRank: 1)
!6456 = !DILocation(line: 2470, column: 9, scope: !6395)
!6457 = !DILocation(line: 2470, column: 25, scope: !6395, atomGroup: 46, atomRank: 1)
!6458 = !DILocation(line: 2471, column: 9, scope: !6395)
!6459 = !DILocation(line: 2471, column: 25, scope: !6395, atomGroup: 47, atomRank: 1)
!6460 = !DILocation(line: 2472, column: 17, scope: !6395)
!6461 = !DILocation(line: 2472, column: 19, scope: !6395, atomGroup: 48, atomRank: 1)
!6462 = !DILocation(line: 2473, column: 17, scope: !6395)
!6463 = !DILocation(line: 2473, column: 19, scope: !6395, atomGroup: 49, atomRank: 1)
!6464 = !DILocation(line: 2474, column: 17, scope: !6395)
!6465 = !DILocation(line: 2474, column: 19, scope: !6395, atomGroup: 50, atomRank: 1)
!6466 = !DILocation(line: 2475, column: 17, scope: !6395)
!6467 = !DILocation(line: 2475, column: 19, scope: !6395, atomGroup: 51, atomRank: 1)
!6468 = !DILocation(line: 2476, column: 17, scope: !6395)
!6469 = !DILocation(line: 2476, column: 19, scope: !6395, atomGroup: 52, atomRank: 1)
!6470 = !DILocation(line: 2477, column: 17, scope: !6395)
!6471 = !DILocation(line: 2477, column: 19, scope: !6395, atomGroup: 53, atomRank: 1)
!6472 = !DILocation(line: 2478, column: 17, scope: !6395)
!6473 = !DILocation(line: 2478, column: 19, scope: !6395, atomGroup: 54, atomRank: 1)
!6474 = !DILocation(line: 2479, column: 17, scope: !6395)
!6475 = !DILocation(line: 2479, column: 19, scope: !6395, atomGroup: 55, atomRank: 1)
!6476 = !DILocation(line: 2480, column: 17, scope: !6395)
!6477 = !DILocation(line: 2480, column: 19, scope: !6395, atomGroup: 56, atomRank: 1)
!6478 = !DILocation(line: 2481, column: 37, scope: !6395)
!6479 = !DILocation(line: 2481, column: 39, scope: !6395)
!6480 = !DILocation(line: 2481, column: 44, scope: !6395)
!6481 = !DILocation(line: 2481, column: 17, scope: !6395)
!6482 = !DILocation(line: 2481, column: 23, scope: !6395)
!6483 = !DILocation(line: 2481, column: 23, scope: !6395, atomGroup: 57, atomRank: 2)
!6484 = !DILocation(line: 2481, column: 23, scope: !6395, atomGroup: 57, atomRank: 1)
!6485 = !DILocation(line: 2482, column: 37, scope: !6395)
!6486 = !DILocation(line: 2482, column: 39, scope: !6395)
!6487 = !DILocation(line: 2482, column: 23, scope: !6395)
!6488 = !DILocation(line: 2482, column: 23, scope: !6395, atomGroup: 58, atomRank: 2)
!6489 = !DILocation(line: 2484, column: 23, scope: !6395, atomGroup: 60, atomRank: 2)
!6490 = !DILocation(line: 2484, column: 23, scope: !6395, atomGroup: 60, atomRank: 1)
!6491 = !DILocation(line: 2485, column: 37, scope: !6395)
!6492 = !DILocation(line: 2485, column: 39, scope: !6395)
!6493 = !DILocation(line: 2485, column: 44, scope: !6395)
!6494 = !DILocation(line: 2485, column: 17, scope: !6395)
!6495 = !DILocation(line: 2485, column: 23, scope: !6395)
!6496 = !DILocation(line: 2485, column: 23, scope: !6395, atomGroup: 61, atomRank: 2)
!6497 = !DILocation(line: 2485, column: 23, scope: !6395, atomGroup: 61, atomRank: 1)
!6498 = !DILocation(line: 2486, column: 37, scope: !6395)
!6499 = !DILocation(line: 2486, column: 39, scope: !6395)
!6500 = !DILocation(line: 2486, column: 23, scope: !6395)
!6501 = !DILocation(line: 2486, column: 23, scope: !6395, atomGroup: 62, atomRank: 2)
!6502 = !DILocation(line: 2488, column: 23, scope: !6395, atomGroup: 64, atomRank: 2)
!6503 = !DILocation(line: 2488, column: 23, scope: !6395, atomGroup: 64, atomRank: 1)
!6504 = !DILocation(line: 2489, column: 37, scope: !6395)
!6505 = !DILocation(line: 2489, column: 39, scope: !6395)
!6506 = !DILocation(line: 2489, column: 44, scope: !6395)
!6507 = !DILocation(line: 2489, column: 17, scope: !6395)
!6508 = !DILocation(line: 2489, column: 23, scope: !6395)
!6509 = !DILocation(line: 2489, column: 23, scope: !6395, atomGroup: 65, atomRank: 2)
!6510 = !DILocation(line: 2489, column: 23, scope: !6395, atomGroup: 65, atomRank: 1)
!6511 = !DILocation(line: 2490, column: 37, scope: !6395)
!6512 = !DILocation(line: 2490, column: 39, scope: !6395)
!6513 = !DILocation(line: 2490, column: 23, scope: !6395)
!6514 = !DILocation(line: 2490, column: 23, scope: !6395, atomGroup: 66, atomRank: 2)
!6515 = !DILocation(line: 2492, column: 23, scope: !6395, atomGroup: 68, atomRank: 2)
!6516 = !DILocation(line: 2492, column: 23, scope: !6395, atomGroup: 68, atomRank: 1)
!6517 = !DILocation(line: 2493, column: 37, scope: !6395)
!6518 = !DILocation(line: 2493, column: 39, scope: !6395)
!6519 = !DILocation(line: 2493, column: 44, scope: !6395)
!6520 = !DILocation(line: 2493, column: 17, scope: !6395)
!6521 = !DILocation(line: 2493, column: 23, scope: !6395)
!6522 = !DILocation(line: 2493, column: 23, scope: !6395, atomGroup: 69, atomRank: 2)
!6523 = !DILocation(line: 2493, column: 23, scope: !6395, atomGroup: 69, atomRank: 1)
!6524 = !DILocation(line: 2494, column: 37, scope: !6395)
!6525 = !DILocation(line: 2494, column: 39, scope: !6395)
!6526 = !DILocation(line: 2494, column: 23, scope: !6395)
!6527 = !DILocation(line: 2494, column: 23, scope: !6395, atomGroup: 70, atomRank: 2)
!6528 = !DILocation(line: 2496, column: 23, scope: !6395, atomGroup: 72, atomRank: 2)
!6529 = !DILocation(line: 2496, column: 23, scope: !6395, atomGroup: 72, atomRank: 1)
!6530 = !DILocation(line: 2497, column: 24, scope: !6395, atomGroup: 73, atomRank: 2)
!6531 = !DILocation(line: 2497, column: 12, scope: !6395)
!6532 = !DILocation(line: 2497, column: 17, scope: !6395, atomGroup: 73, atomRank: 1)
!6533 = !DILocalVariable(name: "p", arg: 1, scope: !6534, file: !139, line: 2383, type: !2950)
!6534 = distinct !DISubprogram(name: "EftTOt_Add", scope: !139, file: !139, line: 2383, type: !2948, scopeLine: 2383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6535, keyInstructions: true)
!6535 = !{!6533, !6536, !6537, !6538}
!6536 = !DILocalVariable(name: "z", arg: 2, scope: !6534, file: !139, line: 2383, type: !51)
!6537 = !DILocalVariable(name: "layer", arg: 3, scope: !6534, file: !139, line: 2383, type: !51)
!6538 = !DILocalVariable(name: "e", scope: !6534, file: !139, line: 2384, type: !2955)
!6539 = !DILocation(line: 0, scope: !6534, inlinedAt: !6540)
!6540 = distinct !DILocation(line: 2498, column: 9, scope: !6395)
!6541 = !DILocation(line: 0, scope: !6542, inlinedAt: !6540)
!6542 = distinct !DILexicalBlock(scope: !6534, file: !139, line: 2389, column: 9)
!6543 = !DILocation(line: 2389, column: 11, scope: !6542, inlinedAt: !6540, atomGroup: 3, atomRank: 1)
!6544 = !DILocation(line: 2391, column: 18, scope: !6545, inlinedAt: !6540, atomGroup: 5, atomRank: 1)
!6545 = distinct !DILexicalBlock(scope: !6542, file: !139, line: 2391, column: 16)
!6546 = !DILocation(line: 2392, column: 14, scope: !6547, inlinedAt: !6540)
!6547 = distinct !DILexicalBlock(scope: !6545, file: !139, line: 2391, column: 29)
!6548 = !DILocation(line: 2393, column: 5, scope: !6547, inlinedAt: !6540)
!6549 = !DILocation(line: 2394, column: 14, scope: !6550, inlinedAt: !6540)
!6550 = distinct !DILexicalBlock(scope: !6545, file: !139, line: 2393, column: 12)
!6551 = !DILocation(line: 2396, column: 8, scope: !6534, inlinedAt: !6540)
!6552 = !DILocation(line: 2396, column: 14, scope: !6534, inlinedAt: !6540)
!6553 = !DILocation(line: 2396, column: 19, scope: !6534, inlinedAt: !6540, atomGroup: 8, atomRank: 1)
!6554 = !DILocation(line: 2397, column: 13, scope: !6534, inlinedAt: !6540, atomGroup: 9, atomRank: 1)
!6555 = !DILocation(line: 2499, column: 9, scope: !6395)
!6556 = !DILocation(line: 2501, column: 9, scope: !6395)
!6557 = !DILocation(line: 2434, column: 60, scope: !6392, atomGroup: 77, atomRank: 2)
!6558 = !DILocation(line: 2434, column: 5, scope: !6315, atomGroup: 16, atomRank: 1)
!6559 = distinct !{!6559, !6560, !6561}
!6560 = !DILocation(line: 2434, column: 5, scope: !6315)
!6561 = !DILocation(line: 2504, column: 5, scope: !6315)
!6562 = !DILocation(line: 2505, column: 1, scope: !6315)
!6563 = !DILocation(line: 2505, column: 1, scope: !6315, atomGroup: 79, atomRank: 1)
!6564 = !DISubprogram(name: "ClipVtx_SetArray", scope: !139, file: !139, line: 1511, type: !6565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6565 = !DISubroutineType(types: !6566)
!6566 = !{null, !6567, !284, !284, !284, !51}
!6567 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6269, size: 64)
!6568 = distinct !DISubprogram(name: "EftRay_DrawClipped", scope: !139, file: !139, line: 2509, type: !6569, scopeLine: 2509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !6571, keyInstructions: true)
!6569 = !DISubroutineType(types: !6570)
!6570 = !{null, !6567, !51, !65}
!6571 = !{!6572, !6573, !6574, !6575, !6577, !6579, !6581, !6582, !6583, !6584}
!6572 = !DILocalVariable(name: "poly", arg: 1, scope: !6568, file: !139, line: 2509, type: !6567)
!6573 = !DILocalVariable(name: "blend", arg: 2, scope: !6568, file: !139, line: 2509, type: !51)
!6574 = !DILocalVariable(name: "tex0", arg: 3, scope: !6568, file: !139, line: 2509, type: !65)
!6575 = !DILocalVariable(name: "portPoly", scope: !6568, file: !139, line: 2514, type: !6576)
!6576 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6269, size: 6144, elements: !194)
!6577 = !DILocalVariable(name: "scr", scope: !6568, file: !139, line: 2518, type: !6578)
!6578 = !DICompositeType(tag: DW_TAG_array_type, baseType: !342, size: 1152, elements: !3023)
!6579 = !DILocalVariable(name: "st", scope: !6568, file: !139, line: 2519, type: !6580)
!6580 = !DICompositeType(tag: DW_TAG_array_type, baseType: !298, size: 1152, align: 128, elements: !3023)
!6581 = !DILocalVariable(name: "plane", scope: !6568, file: !139, line: 2520, type: !6059)
!6582 = !DILocalVariable(name: "n", scope: !6568, file: !139, line: 2521, type: !51)
!6583 = !DILocalVariable(name: "i", scope: !6568, file: !139, line: 2522, type: !51)
!6584 = !DILocalVariable(name: "z", scope: !6568, file: !139, line: 2523, type: !51)
!6585 = distinct !DIAssignID()
!6586 = !DILocation(line: 0, scope: !6568)
!6587 = distinct !DIAssignID()
!6588 = distinct !DIAssignID()
!6589 = !DILocation(line: 2514, column: 5, scope: !6568)
!6590 = !DILocation(line: 2515, column: 5, scope: !6568, atomGroup: 1, atomRank: 1)
!6591 = distinct !DIAssignID()
!6592 = !DILocation(line: 2518, column: 5, scope: !6568)
!6593 = !DILocation(line: 2519, column: 5, scope: !6568)
!6594 = !DILocation(line: 2525, column: 13, scope: !6568, atomGroup: 4, atomRank: 3)
!6595 = !DILocation(line: 2525, column: 13, scope: !6568, atomGroup: 4, atomRank: 2)
!6596 = !DILocation(line: 2527, column: 13, scope: !6597, atomGroup: 8, atomRank: 2)
!6597 = distinct !DILexicalBlock(scope: !6598, file: !139, line: 2526, column: 29)
!6598 = distinct !DILexicalBlock(scope: !6568, file: !139, line: 2526, column: 5)
!6599 = !DILocation(line: 2528, column: 14, scope: !6597, atomGroup: 9, atomRank: 2)
!6600 = !DILocation(line: 2527, column: 38, scope: !6597)
!6601 = !DILocation(line: 2527, column: 13, scope: !6597, atomGroup: 353, atomRank: 2)
!6602 = !DILocation(line: 2528, column: 14, scope: !6597, atomGroup: 354, atomRank: 2)
!6603 = !DILocation(line: 2527, column: 13, scope: !6597, atomGroup: 358, atomRank: 2)
!6604 = !DILocation(line: 2528, column: 14, scope: !6597, atomGroup: 359, atomRank: 2)
!6605 = !DILocation(line: 2527, column: 13, scope: !6597, atomGroup: 363, atomRank: 2)
!6606 = !DILocation(line: 2528, column: 14, scope: !6597, atomGroup: 364, atomRank: 2)
!6607 = !DILocation(line: 2527, column: 13, scope: !6597, atomGroup: 368, atomRank: 2)
!6608 = !DILocation(line: 2530, column: 11, scope: !6609, atomGroup: 12, atomRank: 2)
!6609 = distinct !DILexicalBlock(scope: !6568, file: !139, line: 2530, column: 9)
!6610 = !DILocation(line: 2530, column: 11, scope: !6609, atomGroup: 12, atomRank: 1)
!6611 = !DILocation(line: 2531, column: 9, scope: !6612)
!6612 = distinct !DILexicalBlock(scope: !6609, file: !139, line: 2530, column: 17)
!6613 = !DILocation(line: 2532, column: 23, scope: !6614, atomGroup: 351, atomRank: 1)
!6614 = distinct !DILexicalBlock(scope: !6612, file: !139, line: 2532, column: 9)
!6615 = !DILocation(line: 2532, column: 9, scope: !6612, atomGroup: 352, atomRank: 1)
!6616 = !DILocation(line: 2532, column: 23, scope: !6614, atomGroup: 14, atomRank: 1)
!6617 = !DILocation(line: 2533, column: 25, scope: !6618)
!6618 = distinct !DILexicalBlock(scope: !6614, file: !139, line: 2532, column: 33)
!6619 = !DILocation(line: 2533, column: 35, scope: !6618)
!6620 = !DILocation(line: 2533, column: 29, scope: !6618)
!6621 = !DILocation(line: 2533, column: 40, scope: !6618)
!6622 = !DILocation(line: 2533, column: 27, scope: !6618)
!6623 = !DILocation(line: 2533, column: 44, scope: !6618)
!6624 = !DILocation(line: 2533, column: 51, scope: !6618)
!6625 = !DILocation(line: 2533, column: 42, scope: !6618)
!6626 = !DILocation(line: 2533, column: 54, scope: !6618, atomGroup: 16, atomRank: 2)
!6627 = !DILocation(line: 2534, column: 22, scope: !6618, atomGroup: 17, atomRank: 1)
!6628 = distinct !DIAssignID()
!6629 = !DILocation(line: 2535, column: 26, scope: !6618, atomGroup: 18, atomRank: 1)
!6630 = !DILocation(line: 2536, column: 22, scope: !6618, atomGroup: 19, atomRank: 1)
!6631 = !DILocation(line: 2537, column: 80, scope: !6618)
!6632 = !DILocation(line: 2537, column: 92, scope: !6618)
!6633 = !DILocation(line: 2537, column: 98, scope: !6618)
!6634 = !DILocation(line: 2537, column: 106, scope: !6618)
!6635 = !DILocation(line: 2538, column: 35, scope: !6618)
!6636 = !DILocation(line: 2538, column: 47, scope: !6618)
!6637 = !DILocation(line: 2538, column: 69, scope: !6618)
!6638 = !DILocation(line: 2537, column: 13, scope: !6618)
!6639 = !DILocation(line: 2532, column: 29, scope: !6614, atomGroup: 20, atomRank: 2)
!6640 = !DILocation(line: 2532, column: 9, scope: !6612, atomGroup: 15, atomRank: 1)
!6641 = distinct !{!6641, !6642, !6643}
!6642 = !DILocation(line: 2532, column: 9, scope: !6612)
!6643 = !DILocation(line: 2539, column: 9, scope: !6612)
!6644 = !DILocation(line: 2541, column: 1, scope: !6568)
!6645 = !DILocation(line: 2541, column: 1, scope: !6568, atomGroup: 22, atomRank: 1)
!6646 = !DISubprogram(name: "Vec3_Div", scope: !139, file: !139, line: 1514, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6647 = !DISubprogram(name: "EftGfx_GetClipPlanes", scope: !139, file: !139, line: 1536, type: !6648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6648 = !DISubroutineType(types: !6649)
!6649 = !{!6650}
!6650 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !298, size: 64)
!6651 = !DISubprogram(name: "ClipPoly_ClipPlane", scope: !139, file: !139, line: 1512, type: !6652, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6652 = !DISubroutineType(types: !6653)
!6653 = !{!51, !6567, !6650, !51}
!6654 = !DISubprogram(name: "ClipPoly_ProjectCur", scope: !139, file: !139, line: 1513, type: !6655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6655 = !DISubroutineType(types: !6656)
!6656 = !{null, !341, !6650, !6567, !51}
!6657 = !DISubprogram(name: "EftPrim_DrawTriangle", scope: !139, file: !139, line: 1537, type: !6658, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6658 = !DISubroutineType(types: !6659)
!6659 = !{null, !341, !341, !341, !6650, !6650, !6650, !6650, !6650, !6650, !51, !51, !51, !51, !65}

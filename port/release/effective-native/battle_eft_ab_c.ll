; ModuleID = '/src/port/build/gen/src/src/battle/eft_ab_c.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_ab_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%union.EftRbnVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftAcVec = type { float, float, float, float }
%struct.EftRbnNode = type { i32, i8, [11 x i8], %union.EftRbnVec, %union.EftRbnVec, %union.EftRbnVec, i32, i32, [2 x i32] }
%struct.EftAbTexEntry = type { i64, i64 }
%struct.EftRbnVert = type { %union.EftRbnVec, %union.EftRbnVec, %union.EftRbnVec }
%struct.EftAcScr = type { i32, i32, i32, i32 }
%struct.EftAcVert = type { %struct.EftAcVec, %struct.EftAcVec, %struct.EftAcVec }
%struct.Vec4 = type { float, float, float, float }
%struct.EftRibbonArg = type { %struct.EftAcVec, %struct.EftAcVec, i32, i32, i32, float, float, i32, i32, i32 }
%struct.EftZapStrand = type { %struct.EftAcVec, %struct.EftAcVec, %struct.EftAcVec, %struct.EftAcVec, %struct.EftAcVec, %struct.Mtx44, float, float, float, float, float, [2 x float], [2 x float], [2 x float], [2 x float], [3 x float], [3 x float], float, float, float, float, float, float, float, float, float, float, float, float, float, i32, i32, i32, i32, i32, i32, [2 x i32] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftAcOtSlot = type { [2 x %struct.EftAcOtEntry] }
%struct.EftAcOtEntry = type { i32, i32 }

@gEftRibbonMgr = external local_unnamed_addr global i32, align 4
@__const.EftRibbon_DrawStrip.uvA = private unnamed_addr constant [4 x %union.EftRbnVec] [%union.EftRbnVec { %struct.anon { float 0x3F947AE140000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 } }, %union.EftRbnVec { %struct.anon { float 0x3F947AE140000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 } }, %union.EftRbnVec { %struct.anon { float 0x3FEF5C28E0000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 } }, %union.EftRbnVec { %struct.anon { float 0x3FEF5C28E0000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 } }], align 16
@__const.EftRibbon_DrawStrip.uvB = private unnamed_addr constant [4 x %union.EftRbnVec] [%union.EftRbnVec { %struct.anon { float 0x3F947AE140000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 } }, %union.EftRbnVec { %struct.anon { float 0x3F947AE140000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 } }, %union.EftRbnVec { %struct.anon { float 0x3FEF5C28E0000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 } }, %union.EftRbnVec { %struct.anon { float 0x3FEF5C28E0000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 } }], align 16
@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.EftRibbon_DrawKind1.uvB = private unnamed_addr constant [4 x %struct.EftAcVec] [%struct.EftAcVec { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }], align 16
@__const.EftRibbon_DrawKind2.uvA = private unnamed_addr constant [4 x %struct.EftAcVec] [%struct.EftAcVec { float 0x3FEF5C28E0000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0x3FEF5C28E0000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0x3F947AE140000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0x3F947AE140000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 }], align 16
@__const.EftRibbon_DrawKind2.uvB = private unnamed_addr constant [4 x %struct.EftAcVec] [%struct.EftAcVec { float 0x3FEF5C28E0000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0x3FEF5C28E0000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0x3F947AE140000000, float 0x3FEF5C28E0000000, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0x3F947AE140000000, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }], align 16
@gEftRibbonTasks = external local_unnamed_addr global i32, align 4
@gEftRibbonClass = external global [6 x i32], align 16
@gEftZapMgr = external local_unnamed_addr global i32, align 4
@__const.EftZap_Draw.uv = private unnamed_addr constant [4 x %struct.EftAcVec] [%struct.EftAcVec { float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00 }, %struct.EftAcVec { float 0.000000e+00, float 1.000000e+00, float 1.000000e+00, float 0.000000e+00 }], align 16
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRibbon_AllocNode(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !282 {
    #dbg_value(ptr %0, !419, !DIExpression(), !423)
    #dbg_value(ptr addrspace(271) null, !420, !DIExpression(), !423)
  %2 = load ptr addrspace(271), ptr @gEftRibbonMgr, align 4, !dbg !424
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !425
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !426
    #dbg_value(i32 %4, !421, !DIExpression(), !423)
    #dbg_value(i32 0, !422, !DIExpression(), !423)
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4
  br label %6, !dbg !427

6:                                                ; preds = %32, %1
  %7 = phi i32 [ 0, %1 ], [ %36, %32 ]
  %8 = phi i32 [ %4, %1 ], [ %35, %32 ]
    #dbg_value(i32 %7, !422, !DIExpression(), !423)
    #dbg_value(i32 %8, !421, !DIExpression(), !423)
  %9 = getelementptr inbounds %struct.EftRbnNode, ptr addrspace(271) %5, i32 %8, !dbg !428
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !432
  %11 = icmp eq i32 %10, 0, !dbg !433
  br i1 %11, label %12, label %25, !dbg !434

12:                                               ; preds = %25, %6
  %13 = phi i32 [ %8, %6 ], [ %28, %25 ]
  %14 = phi ptr addrspace(271) [ %9, %6 ], [ %29, %25 ], !dbg !428
    #dbg_value(ptr addrspace(271) %14, !420, !DIExpression(), !423)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !435
  %16 = tail call ptr @memset(ptr noundef %15, i32 noundef 0, i32 noundef 80) #11, !dbg !437
  %17 = add nsw i32 %13, 1, !dbg !438
  %18 = load ptr addrspace(271), ptr @gEftRibbonMgr, align 4, !dbg !439
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !440
  store i32 %17, ptr addrspace(271) %19, align 4, !dbg !441
  %20 = load ptr addrspace(271), ptr @gEftRibbonMgr, align 4, !dbg !442
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !444
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !444
  %23 = icmp sgt i32 %22, 499, !dbg !445
  br i1 %23, label %24, label %38, !dbg !446

24:                                               ; preds = %12
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !447
  br label %38, !dbg !449

25:                                               ; preds = %6
  %26 = add nsw i32 %8, 1, !dbg !450
    #dbg_value(i32 %26, !421, !DIExpression(), !423)
  %27 = icmp sgt i32 %8, 498, !dbg !451
  %28 = select i1 %27, i32 0, i32 %26, !dbg !453
    #dbg_value(i32 %28, !421, !DIExpression(), !423)
    #dbg_value(i32 %7, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  %29 = getelementptr inbounds %struct.EftRbnNode, ptr addrspace(271) %5, i32 %28, !dbg !428
  %30 = load i32, ptr addrspace(271) %29, align 16, !dbg !432
  %31 = icmp eq i32 %30, 0, !dbg !454
  br i1 %31, label %12, label %32, !dbg !455

32:                                               ; preds = %25
  %33 = add nsw i32 %28, 1, !dbg !456
    #dbg_value(i32 %33, !421, !DIExpression(), !423)
  %34 = icmp sgt i32 %28, 498, !dbg !457
  %35 = select i1 %34, i32 0, i32 %33, !dbg !458
    #dbg_value(i32 %35, !421, !DIExpression(), !423)
  %36 = add nuw nsw i32 %7, 2, !dbg !459
    #dbg_value(i32 %36, !422, !DIExpression(), !423)
  %37 = icmp eq i32 %36, 500, !dbg !460
  br i1 %37, label %53, label %6, !dbg !461, !llvm.loop !462

38:                                               ; preds = %12, %24
    #dbg_value(ptr addrspace(271) %14, !420, !DIExpression(), !423)
  %39 = icmp eq ptr addrspace(271) %14, null, !dbg !465
  br i1 %39, label %53, label %40, !dbg !467

40:                                               ; preds = %38
  %41 = load ptr addrspace(271), ptr %0, align 16, !dbg !468
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !471
  br i1 %42, label %43, label %44, !dbg !472

43:                                               ; preds = %40
  store ptr addrspace(271) %14, ptr %0, align 16, !dbg !473
  br label %44, !dbg !475

44:                                               ; preds = %43, %40
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !476
  %46 = load ptr addrspace(271), ptr %45, align 4, !dbg !476
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !478
  br i1 %47, label %52, label %48, !dbg !479

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 68, !dbg !480
  store ptr addrspace(271) %46, ptr addrspace(271) %49, align 4, !dbg !482
  %50 = load ptr addrspace(271), ptr %45, align 4, !dbg !483
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 64, !dbg !484
  store ptr addrspace(271) %14, ptr addrspace(271) %51, align 16, !dbg !485
  br label %52

52:                                               ; preds = %44, %48
  store ptr addrspace(271) %14, ptr %45, align 4, !dbg !486
  br label %53, !dbg !487

53:                                               ; preds = %32, %52, %38
  %54 = phi ptr addrspace(271) [ null, %38 ], [ %14, %52 ], [ null, %32 ]
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !487
  ret ptr %55, !dbg !488
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRibbon_FreeNodes(ptr noundef captures(none) %0) local_unnamed_addr #3 !dbg !492 {
    #dbg_value(ptr %0, !496, !DIExpression(), !499)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !500
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !502
  br i1 %3, label %9, label %4, !dbg !503

4:                                                ; preds = %1, %4
  %5 = phi ptr addrspace(271) [ %7, %4 ], [ %2, %1 ], !dbg !504
    #dbg_value(ptr addrspace(271) %5, !497, !DIExpression(), !499)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !506
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 16, !dbg !508
    #dbg_value(ptr addrspace(271) %7, !498, !DIExpression(), !499)
  store i32 0, ptr addrspace(271) %5, align 16, !dbg !509
    #dbg_value(ptr addrspace(271) %7, !497, !DIExpression(), !499)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !510
  br i1 %8, label %9, label %4, !dbg !511, !llvm.loop !512

9:                                                ; preds = %4, %1
  store ptr addrspace(271) null, ptr %0, align 16, !dbg !515
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !516
  store ptr addrspace(271) null, ptr %10, align 4, !dbg !517
  ret void, !dbg !518
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftRibbon_SetTexPair(ptr noundef writeonly captures(none) initializes((56, 60)) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #4 !dbg !519 {
    #dbg_value(ptr %0, !524, !DIExpression(), !529)
    #dbg_value(i32 %1, !525, !DIExpression(), !529)
    #dbg_value(ptr %2, !526, !DIExpression(), !529)
    #dbg_value(i32 %3, !527, !DIExpression(), !529)
    #dbg_value(i32 %4, !528, !DIExpression(), !529)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !530
  %7 = sext i32 %1 to i64, !dbg !531
  %8 = getelementptr inbounds [2 x %struct.EftAbTexEntry], ptr %6, i64 %7, !dbg !531
  %9 = sext i32 %3 to i64, !dbg !532
  %10 = getelementptr inbounds %struct.EftAbTexEntry, ptr %2, i64 %9, !dbg !532
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %10, i64 16, i1 false), !dbg !533
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !534
  %12 = sext i32 %4 to i64, !dbg !535
  %13 = getelementptr inbounds %struct.EftAbTexEntry, ptr %2, i64 %12, !dbg !535
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %13, i64 16, i1 false), !dbg !536
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !537
  store i32 %4, ptr %14, align 8, !dbg !538
  ret void, !dbg !539
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_UpdateTex(ptr readnone captures(none) %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !540 {
    #dbg_value(ptr poison, !546, !DIExpression(), !550)
    #dbg_value(ptr %1, !547, !DIExpression(), !550)
    #dbg_value(ptr %2, !548, !DIExpression(), !550)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !551
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !551
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 260, !dbg !553
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !553
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !554
  %9 = load i32, ptr %8, align 8, !dbg !554
  %10 = shl nuw i32 1, %9, !dbg !555
  %11 = and i32 %10, %7, !dbg !556
  %12 = icmp eq i32 %11, 0, !dbg !557
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 300
  %14 = load i32, ptr %13, align 4
    #dbg_value(i32 0, !549, !DIExpression(), !550)
    #dbg_value(i32 0, !549, !DIExpression(), !550)
  %15 = icmp sgt i32 %14, 0, !dbg !558
  br i1 %12, label %24, label %16, !dbg !559

16:                                               ; preds = %3
  br i1 %15, label %17, label %92, !dbg !560

17:                                               ; preds = %16
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 432
  %19 = zext nneg i32 %14 to i64, !dbg !562
  %20 = and i64 %19, 1, !dbg !564
  %21 = icmp eq i32 %14, 1, !dbg !564
  br i1 %21, label %82, label %22, !dbg !564

22:                                               ; preds = %17
  %23 = and i64 %19, 2147483646, !dbg !560
  br label %59, !dbg !560

24:                                               ; preds = %3
  br i1 %15, label %25, label %53, !dbg !565

25:                                               ; preds = %24
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 304
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 432
  br label %28, !dbg !565

28:                                               ; preds = %25, %28
  %29 = phi i64 [ 0, %25 ], [ %43, %28 ]
    #dbg_value(i64 %29, !549, !DIExpression(), !550)
  %30 = getelementptr inbounds nuw [2 x %struct.EftAbTexEntry], ptr %26, i64 %29, !dbg !567
  %31 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %30, i32 noundef 1, i32 noundef 0) #11, !dbg !570
  %32 = getelementptr inbounds nuw i64, ptr %27, i64 %29, !dbg !571
  store i64 %31, ptr %32, align 8, !dbg !572
  %33 = getelementptr inbounds nuw i8, ptr %30, i64 16, !dbg !573
  %34 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %33) #11, !dbg !574
  %35 = shl i64 %34, 37, !dbg !575
  %36 = load i64, ptr %32, align 8, !dbg !576
  %37 = or i64 %36, %35, !dbg !577
  store i64 %37, ptr %32, align 8, !dbg !578
  %38 = load ptr addrspace(271), ptr %4, align 4, !dbg !579
  %39 = load i32, ptr %8, align 8, !dbg !580
  %40 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %38, i32 %39, !dbg !581
  %41 = trunc nuw nsw i64 %29 to i32, !dbg !581
  %42 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %40, i32 %41, !dbg !581
  store i64 %37, ptr addrspace(271) %42, align 8, !dbg !582
  %43 = add nuw nsw i64 %29, 1, !dbg !583
    #dbg_value(i64 %43, !549, !DIExpression(), !550)
  %44 = load i32, ptr %13, align 4, !dbg !584
  %45 = sext i32 %44 to i64, !dbg !585
  %46 = icmp slt i64 %43, %45, !dbg !585
  br i1 %46, label %28, label %47, !dbg !586, !llvm.loop !587

47:                                               ; preds = %28
  %48 = load i32, ptr %8, align 8, !dbg !590
  %49 = load ptr addrspace(271), ptr %4, align 4, !dbg !591
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 260
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !592
  %52 = shl nuw i32 1, %48, !dbg !593
  br label %53, !dbg !590

53:                                               ; preds = %47, %24
  %54 = phi i32 [ %52, %47 ], [ %10, %24 ], !dbg !593
  %55 = phi i32 [ %51, %47 ], [ %7, %24 ], !dbg !592
  %56 = phi ptr addrspace(271) [ %49, %47 ], [ %5, %24 ], !dbg !591
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 260, !dbg !594
  %58 = or i32 %55, %54, !dbg !595
  store i32 %58, ptr addrspace(271) %57, align 4, !dbg !596
  br label %92, !dbg !597

59:                                               ; preds = %59, %22
  %60 = phi i64 [ 0, %22 ], [ %77, %59 ]
  %61 = phi i64 [ 0, %22 ], [ %78, %59 ]
    #dbg_value(i64 %60, !549, !DIExpression(), !550)
  %62 = load ptr addrspace(271), ptr %4, align 4, !dbg !598
  %63 = load i32, ptr %8, align 8, !dbg !600
  %64 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %62, i32 %63, !dbg !601
  %65 = trunc nuw nsw i64 %60 to i32, !dbg !601
  %66 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %64, i32 %65, !dbg !601
  %67 = load i64, ptr addrspace(271) %66, align 8, !dbg !602
  %68 = getelementptr inbounds nuw i64, ptr %18, i64 %60, !dbg !603
  store i64 %67, ptr %68, align 8, !dbg !604
  %69 = or disjoint i64 %60, 1, !dbg !605
    #dbg_value(i64 %69, !549, !DIExpression(), !550)
  %70 = load ptr addrspace(271), ptr %4, align 4, !dbg !598
  %71 = load i32, ptr %8, align 8, !dbg !600
  %72 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %70, i32 %71, !dbg !601
  %73 = trunc nuw nsw i64 %69 to i32, !dbg !601
  %74 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %72, i32 %73, !dbg !601
  %75 = load i64, ptr addrspace(271) %74, align 8, !dbg !606
  %76 = getelementptr inbounds nuw i64, ptr %18, i64 %69, !dbg !603
  store i64 %75, ptr %76, align 8, !dbg !607
  %77 = add nuw nsw i64 %60, 2, !dbg !608
    #dbg_value(i64 %77, !549, !DIExpression(), !550)
  %78 = add i64 %61, 2, !dbg !609
  %79 = icmp eq i64 %78, %23, !dbg !609
  br i1 %79, label %80, label %59, !dbg !609, !llvm.loop !610

80:                                               ; preds = %59
  %81 = icmp eq i64 %20, 0, !dbg !564
  br i1 %81, label %92, label %82, !dbg !564

82:                                               ; preds = %80, %17
  %83 = phi i64 [ 0, %17 ], [ %77, %80 ]
  %84 = icmp ne i64 %20, 0, !dbg !612
  tail call void @llvm.assume(i1 %84), !dbg !612
    #dbg_value(i64 %83, !549, !DIExpression(), !550)
  %85 = load ptr addrspace(271), ptr %4, align 4, !dbg !598
  %86 = load i32, ptr %8, align 8, !dbg !600
  %87 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %85, i32 %86, !dbg !601
  %88 = trunc nuw nsw i64 %83 to i32, !dbg !601
  %89 = getelementptr %struct.EftAbTexEntry, ptr addrspace(271) %87, i32 %88, !dbg !601
  %90 = load i64, ptr addrspace(271) %89, align 8, !dbg !613
  %91 = getelementptr inbounds nuw i64, ptr %18, i64 %83, !dbg !603
  store i64 %90, ptr %91, align 8, !dbg !614
    #dbg_value(i64 %83, !549, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br label %92, !dbg !615

92:                                               ; preds = %82, %80, %16, %53
  ret void, !dbg !615
}

; Function Attrs: noimplicitfloat
declare !dbg !616 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !619 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_LoadKey(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !622 {
    #dbg_value(ptr %0, !627, !DIExpression(), !636)
    #dbg_value(ptr %1, !628, !DIExpression(), !636)
    #dbg_value(i32 %2, !629, !DIExpression(), !636)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !637
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !638
    #dbg_value(ptr addrspace(271) %5, !633, !DIExpression(), !636)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !639
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !640
    #dbg_value(ptr addrspace(271) %7, !634, !DIExpression(), !636)
  %8 = getelementptr inbounds %union.EftRbnVec, ptr addrspace(271) %7, i32 %2, !dbg !641
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !642
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %9) #11, !dbg !643
    #dbg_value(i32 0, !635, !DIExpression(), !636)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96
  %11 = getelementptr inbounds [2 x float], ptr addrspace(271) %10, i32 %2
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 120
  %13 = getelementptr inbounds [2 x float], ptr addrspace(271) %12, i32 %2
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144
  %15 = getelementptr inbounds [2 x float], ptr addrspace(271) %14, i32 %2
    #dbg_value(i64 0, !635, !DIExpression(), !636)
  %16 = load float, ptr addrspace(271) %11, align 4, !dbg !644
    #dbg_value(float %16, !630, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !636)
  %17 = load float, ptr addrspace(271) %13, align 4, !dbg !647
    #dbg_value(float %17, !631, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !636)
  %18 = load float, ptr addrspace(271) %15, align 4, !dbg !648
    #dbg_value(float %18, !632, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !636)
    #dbg_value(i64 1, !635, !DIExpression(), !636)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !649
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !650
    #dbg_value(float %20, !630, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !636)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !651
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !652
    #dbg_value(float %22, !631, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !636)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !653
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !654
    #dbg_value(float %24, !632, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !636)
    #dbg_value(i64 2, !635, !DIExpression(), !636)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !655
  store float %16, ptr %25, align 16, !dbg !656
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !657
  store float %17, ptr %26, align 4, !dbg !658
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !659
  store float %18, ptr %27, align 8, !dbg !660
  %28 = fsub float %20, %16, !dbg !661
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !662
  store float %28, ptr %29, align 4, !dbg !663
  %30 = fsub float %22, %17, !dbg !664
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !665
  store float %30, ptr %31, align 16, !dbg !666
  %32 = fsub float %24, %18, !dbg !667
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !668
  store float %32, ptr %33, align 4, !dbg !669
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 168, !dbg !670
  %35 = getelementptr inbounds float, ptr addrspace(271) %34, i32 %2, !dbg !671
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !671
  %37 = fmul float %36, 3.000000e+01, !dbg !672
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !673
  store float %37, ptr %38, align 8, !dbg !674
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !675
  %40 = getelementptr inbounds float, ptr addrspace(271) %39, i32 %2, !dbg !676
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !677
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !678
  store float %41, ptr %42, align 4, !dbg !679
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !680
  %44 = getelementptr inbounds float, ptr addrspace(271) %43, i32 %2, !dbg !681
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !682
    #dbg_value(float %45, !630, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !636)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !683
  %47 = getelementptr inbounds float, ptr addrspace(271) %46, i32 %2, !dbg !684
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !685
    #dbg_value(float %48, !630, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !636)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !686
  store float %45, ptr %49, align 16, !dbg !687
  %50 = fsub float %48, %45, !dbg !688
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !689
  store float %50, ptr %51, align 4, !dbg !690
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !691
  %53 = getelementptr inbounds float, ptr addrspace(271) %52, i32 %2, !dbg !692
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !692
  %55 = fmul float %54, 3.000000e+01, !dbg !693
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !694
  store float %55, ptr %56, align 8, !dbg !695
  %57 = load i32, ptr addrspace(271) %5, align 4, !dbg !696
  %58 = and i32 %57, 4, !dbg !698
  %59 = icmp eq i32 %58, 0, !dbg !699
  br i1 %59, label %69, label %60, !dbg !700

60:                                               ; preds = %3
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !701
  %62 = getelementptr inbounds float, ptr addrspace(271) %61, i32 %2, !dbg !703
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !704
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !705
  store float %63, ptr %64, align 4, !dbg !706
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !707
  %66 = getelementptr inbounds float, ptr addrspace(271) %65, i32 %2, !dbg !708
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !709
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !710
  store float %67, ptr %68, align 16, !dbg !711
  br label %69, !dbg !712

69:                                               ; preds = %60, %3
  ret void, !dbg !713
}

; Function Attrs: noimplicitfloat
declare !dbg !714 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_UpdateKeys(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !718 {
  %2 = alloca %union.EftRbnVec, align 16, !DIAssignID !735
    #dbg_assign(i1 poison, !721, !DIExpression(), !735, ptr %2, !DIExpression(), !736)
    #dbg_value(ptr %0, !720, !DIExpression(), !736)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !737
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !738
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !739
    #dbg_value(ptr addrspace(271) %4, !725, !DIExpression(), !736)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !740
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !741
    #dbg_value(ptr addrspace(271) %6, !727, !DIExpression(), !736)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !742
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !743
    #dbg_value(ptr addrspace(271) %8, !729, !DIExpression(), !736)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !744
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !745
    #dbg_value(ptr addrspace(271) %10, !730, !DIExpression(), !736)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !746
  %12 = load float, ptr %11, align 8, !dbg !746
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !748
  %14 = load float, ptr %13, align 16, !dbg !748
  %15 = fcmp olt float %12, %14, !dbg !749
  br i1 %15, label %16, label %18, !dbg !750

16:                                               ; preds = %1
  %17 = fdiv float %12, %14, !dbg !751
    #dbg_value(float %17, !731, !DIExpression(), !736)
    #dbg_value(i32 0, !732, !DIExpression(), !736)
    #dbg_value(i32 1, !733, !DIExpression(), !736)
  br label %24, !dbg !753

18:                                               ; preds = %1
  %19 = fsub float %12, %14, !dbg !754
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !756
  %21 = load float, ptr %20, align 4, !dbg !756
  %22 = fsub float %21, %14, !dbg !757
  %23 = fdiv float %19, %22, !dbg !758
    #dbg_value(float %23, !731, !DIExpression(), !736)
    #dbg_value(i32 1, !732, !DIExpression(), !736)
    #dbg_value(i32 2, !733, !DIExpression(), !736)
  br label %24

24:                                               ; preds = %18, %16
  %25 = phi float [ %17, %16 ], [ %23, %18 ], !dbg !759
  %26 = phi i32 [ 0, %16 ], [ 1, %18 ], !dbg !759
  %27 = phi i32 [ 1, %16 ], [ 2, %18 ], !dbg !759
    #dbg_value(i64 poison, !733, !DIExpression(), !736)
    #dbg_value(i64 poison, !732, !DIExpression(), !736)
    #dbg_value(float %25, !731, !DIExpression(), !736)
  %28 = getelementptr inbounds nuw %union.EftRbnVec, ptr addrspace(271) %8, i32 %27, !dbg !760
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !761
  %30 = getelementptr inbounds nuw %union.EftRbnVec, ptr addrspace(271) %8, i32 %26, !dbg !762
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !763
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %29, ptr noundef %31) #11, !dbg !764
  %32 = load float, ptr addrspace(271) %30, align 16, !dbg !765
  %33 = load float, ptr %2, align 16, !dbg !766
  %34 = fmul float %25, %33, !dbg !767
  %35 = fadd float %32, %34, !dbg !768
  store float %35, ptr addrspace(271) %6, align 16, !dbg !769
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !770
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !770
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !771
  %39 = load float, ptr %38, align 4, !dbg !771
  %40 = fmul float %25, %39, !dbg !772
  %41 = fadd float %37, %40, !dbg !773
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !774
  store float %41, ptr addrspace(271) %42, align 4, !dbg !775
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !776
  %44 = load float, ptr addrspace(271) %43, align 8, !dbg !776
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !777
  %46 = load float, ptr %45, align 8, !dbg !777
  %47 = fmul float %25, %46, !dbg !778
  %48 = fadd float %44, %47, !dbg !779
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !780
  store float %48, ptr addrspace(271) %49, align 8, !dbg !781
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !782
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !782
  %52 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !783
  %53 = load float, ptr %52, align 4, !dbg !783
  %54 = fmul float %25, %53, !dbg !784
  %55 = fadd float %51, %54, !dbg !785
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !786
  store float %55, ptr addrspace(271) %56, align 4, !dbg !787
    #dbg_value(i32 0, !734, !DIExpression(), !736)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96
  %58 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %57, i32 %27
  %59 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %57, i32 %26
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 120
  %61 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %60, i32 %27
  %62 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %60, i32 %26
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144
  %64 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %63, i32 %27
  %65 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %63, i32 %26
    #dbg_value(i64 0, !734, !DIExpression(), !736)
  %66 = load float, ptr addrspace(271) %58, align 4, !dbg !788
  %67 = load float, ptr addrspace(271) %59, align 4, !dbg !791
  %68 = fsub float %66, %67, !dbg !792
    #dbg_assign(float %68, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !793, ptr %2, !DIExpression(), !736)
  %69 = load float, ptr addrspace(271) %61, align 4, !dbg !794
  %70 = load float, ptr addrspace(271) %62, align 4, !dbg !795
  %71 = fsub float %69, %70, !dbg !796
    #dbg_assign(float %71, !721, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !797, ptr %38, !DIExpression(), !736)
  %72 = load float, ptr addrspace(271) %64, align 4, !dbg !798
  %73 = load float, ptr addrspace(271) %65, align 4, !dbg !799
  %74 = fsub float %72, %73, !dbg !800
    #dbg_assign(float %74, !721, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !801, ptr %45, !DIExpression(), !736)
  %75 = fmul float %25, %68, !dbg !802
  %76 = fadd float %75, %67, !dbg !803
    #dbg_value(float %76, !722, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !736)
  %77 = fmul float %25, %71, !dbg !804
  %78 = fadd float %77, %70, !dbg !805
    #dbg_value(float %78, !723, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !736)
  %79 = fmul float %25, %74, !dbg !806
  %80 = fadd float %79, %73, !dbg !807
    #dbg_value(float %80, !724, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !736)
    #dbg_value(i64 1, !734, !DIExpression(), !736)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !788
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !788
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !791
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !791
  %85 = fsub float %82, %84, !dbg !808
    #dbg_assign(float %85, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !793, ptr %2, !DIExpression(), !736)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !794
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !794
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !795
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !795
  %90 = fsub float %87, %89, !dbg !809
    #dbg_assign(float %90, !721, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !797, ptr %38, !DIExpression(), !736)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 4, !dbg !798
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !798
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !799
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !799
  %95 = fsub float %92, %94, !dbg !810
    #dbg_assign(float %95, !721, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !801, ptr %45, !DIExpression(), !736)
  %96 = fmul float %25, %85, !dbg !802
  %97 = fadd float %96, %84, !dbg !811
    #dbg_value(float %97, !722, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !736)
  %98 = fmul float %25, %90, !dbg !804
  %99 = fadd float %98, %89, !dbg !812
    #dbg_value(float %99, !723, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !736)
  %100 = fmul float %25, %95, !dbg !806
  %101 = fadd float %100, %94, !dbg !813
    #dbg_value(float %101, !724, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !736)
    #dbg_value(i64 2, !734, !DIExpression(), !736)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !814
  store float %76, ptr addrspace(271) %102, align 16, !dbg !815
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !816
  store float %78, ptr addrspace(271) %103, align 4, !dbg !817
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !818
  store float %80, ptr addrspace(271) %104, align 8, !dbg !819
  %105 = fsub float %97, %76, !dbg !820
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !821
  store float %105, ptr addrspace(271) %106, align 4, !dbg !822
  %107 = fsub float %99, %78, !dbg !823
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !824
  store float %107, ptr addrspace(271) %108, align 16, !dbg !825
  %109 = fsub float %101, %80, !dbg !826
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !827
  store float %109, ptr addrspace(271) %110, align 4, !dbg !828
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 168, !dbg !829
  %112 = getelementptr inbounds nuw float, ptr addrspace(271) %111, i32 %27, !dbg !830
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !830
  %114 = getelementptr inbounds nuw float, ptr addrspace(271) %111, i32 %26, !dbg !831
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !831
  %116 = fsub float %113, %115, !dbg !832
    #dbg_assign(float %116, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !833, ptr %2, !DIExpression(), !736)
  %117 = fmul float %25, %116, !dbg !834
  %118 = fadd float %115, %117, !dbg !835
  %119 = fmul float %118, 3.000000e+01, !dbg !836
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !837
  store float %119, ptr addrspace(271) %120, align 8, !dbg !838
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !839
  %122 = getelementptr inbounds nuw float, ptr addrspace(271) %121, i32 %27, !dbg !840
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !840
  %124 = getelementptr inbounds nuw float, ptr addrspace(271) %121, i32 %26, !dbg !841
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !841
  %126 = fsub float %123, %125, !dbg !842
    #dbg_assign(float %126, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !843, ptr %2, !DIExpression(), !736)
  %127 = fmul float %25, %126, !dbg !844
  %128 = fadd float %125, %127, !dbg !845
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !846
  store float %128, ptr addrspace(271) %129, align 4, !dbg !847
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !848
  %131 = getelementptr inbounds nuw float, ptr addrspace(271) %130, i32 %27, !dbg !849
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !849
  %133 = getelementptr inbounds nuw float, ptr addrspace(271) %130, i32 %26, !dbg !850
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !850
  %135 = fsub float %132, %134, !dbg !851
    #dbg_assign(float %135, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852, ptr %2, !DIExpression(), !736)
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !853
  %137 = getelementptr inbounds nuw float, ptr addrspace(271) %136, i32 %27, !dbg !854
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !854
  %139 = getelementptr inbounds nuw float, ptr addrspace(271) %136, i32 %26, !dbg !855
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !855
  %141 = fsub float %138, %140, !dbg !856
    #dbg_assign(float %141, !721, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !857, ptr %38, !DIExpression(), !736)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !858
  %143 = getelementptr inbounds nuw float, ptr addrspace(271) %142, i32 %27, !dbg !859
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !859
  %145 = getelementptr inbounds nuw float, ptr addrspace(271) %142, i32 %26, !dbg !860
  %146 = load float, ptr addrspace(271) %145, align 4, !dbg !860
  %147 = fsub float %144, %146, !dbg !861
    #dbg_assign(float %147, !721, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !862, ptr %45, !DIExpression(), !736)
  %148 = fmul float %25, %135, !dbg !863
  %149 = fadd float %148, %134, !dbg !864
    #dbg_value(float %149, !722, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !736)
  %150 = fmul float %25, %141, !dbg !865
  %151 = fadd float %150, %140, !dbg !866
    #dbg_value(float %151, !722, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !736)
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !867
  store float %149, ptr addrspace(271) %152, align 16, !dbg !868
  %153 = fsub float %151, %149, !dbg !869
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !870
  store float %153, ptr addrspace(271) %154, align 4, !dbg !871
  %155 = load float, ptr addrspace(271) %145, align 4, !dbg !872
  %156 = fmul float %25, %147, !dbg !873
  %157 = fadd float %156, %155, !dbg !874
  %158 = fmul float %157, 3.000000e+01, !dbg !875
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !876
  store float %158, ptr addrspace(271) %159, align 8, !dbg !877
  %160 = load i32, ptr addrspace(271) %10, align 4, !dbg !878
  %161 = and i32 %160, 4, !dbg !880
  %162 = icmp eq i32 %161, 0, !dbg !881
  br i1 %162, label %182, label %163, !dbg !882

163:                                              ; preds = %24
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 72, !dbg !883
  %165 = getelementptr inbounds nuw float, ptr addrspace(271) %164, i32 %27, !dbg !885
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !885
  %167 = getelementptr inbounds nuw float, ptr addrspace(271) %164, i32 %26, !dbg !886
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !886
  %169 = fsub float %166, %168, !dbg !887
    #dbg_assign(float %169, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !888, ptr %2, !DIExpression(), !736)
  %170 = fmul float %25, %169, !dbg !889
  %171 = fadd float %168, %170, !dbg !890
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 60, !dbg !891
  store float %171, ptr addrspace(271) %172, align 4, !dbg !892
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 84, !dbg !893
  %174 = getelementptr inbounds nuw float, ptr addrspace(271) %173, i32 %27, !dbg !894
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !894
  %176 = getelementptr inbounds nuw float, ptr addrspace(271) %173, i32 %26, !dbg !895
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !895
  %178 = fsub float %175, %177, !dbg !896
    #dbg_assign(float %178, !721, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !897, ptr %2, !DIExpression(), !736)
  %179 = fmul float %25, %178, !dbg !898
  %180 = fadd float %177, %179, !dbg !899
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !900
  store float %180, ptr addrspace(271) %181, align 16, !dbg !901
  br label %182, !dbg !902

182:                                              ; preds = %163, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !903
  ret void, !dbg !904
}

; Function Attrs: noimplicitfloat
declare !dbg !905 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_AddNode(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !908 {
    #dbg_value(ptr %0, !912, !DIExpression(), !915)
    #dbg_value(ptr %1, !913, !DIExpression(), !915)
    #dbg_value(ptr %0, !419, !DIExpression(), !916)
    #dbg_value(ptr addrspace(271) null, !420, !DIExpression(), !916)
  %3 = load ptr addrspace(271), ptr @gEftRibbonMgr, align 4, !dbg !918
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !919
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !920
    #dbg_value(i32 %5, !421, !DIExpression(), !916)
    #dbg_value(i32 0, !422, !DIExpression(), !916)
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4
  br label %7, !dbg !921

7:                                                ; preds = %33, %2
  %8 = phi i32 [ 0, %2 ], [ %37, %33 ]
  %9 = phi i32 [ %5, %2 ], [ %36, %33 ]
    #dbg_value(i32 %8, !422, !DIExpression(), !916)
    #dbg_value(i32 %9, !421, !DIExpression(), !916)
  %10 = getelementptr inbounds %struct.EftRbnNode, ptr addrspace(271) %6, i32 %9, !dbg !922
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !923
  %12 = icmp eq i32 %11, 0, !dbg !924
  br i1 %12, label %13, label %26, !dbg !925

13:                                               ; preds = %26, %7
  %14 = phi i32 [ %9, %7 ], [ %29, %26 ]
  %15 = phi ptr addrspace(271) [ %10, %7 ], [ %30, %26 ], !dbg !922
    #dbg_value(ptr addrspace(271) %15, !420, !DIExpression(), !916)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !926
  %17 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 80) #11, !dbg !927
  %18 = add nsw i32 %14, 1, !dbg !928
  %19 = load ptr addrspace(271), ptr @gEftRibbonMgr, align 4, !dbg !929
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !930
  store i32 %18, ptr addrspace(271) %20, align 4, !dbg !931
  %21 = load ptr addrspace(271), ptr @gEftRibbonMgr, align 4, !dbg !932
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !933
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !933
  %24 = icmp sgt i32 %23, 499, !dbg !934
  br i1 %24, label %25, label %39, !dbg !935

25:                                               ; preds = %13
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !936
  br label %39, !dbg !937

26:                                               ; preds = %7
  %27 = add nsw i32 %9, 1, !dbg !938
    #dbg_value(i32 %27, !421, !DIExpression(), !916)
  %28 = icmp sgt i32 %9, 498, !dbg !939
  %29 = select i1 %28, i32 0, i32 %27, !dbg !940
    #dbg_value(i32 %29, !421, !DIExpression(), !916)
    #dbg_value(i32 %8, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !916)
  %30 = getelementptr inbounds %struct.EftRbnNode, ptr addrspace(271) %6, i32 %29, !dbg !922
  %31 = load i32, ptr addrspace(271) %30, align 16, !dbg !923
  %32 = icmp eq i32 %31, 0, !dbg !941
  br i1 %32, label %13, label %33, !dbg !942

33:                                               ; preds = %26
  %34 = add nsw i32 %29, 1, !dbg !943
    #dbg_value(i32 %34, !421, !DIExpression(), !916)
  %35 = icmp sgt i32 %29, 498, !dbg !944
  %36 = select i1 %35, i32 0, i32 %34, !dbg !945
    #dbg_value(i32 %36, !421, !DIExpression(), !916)
  %37 = add nuw nsw i32 %8, 2, !dbg !946
    #dbg_value(i32 %37, !422, !DIExpression(), !916)
  %38 = icmp eq i32 %37, 500, !dbg !947
  br i1 %38, label %63, label %7, !dbg !948, !llvm.loop !949

39:                                               ; preds = %25, %13
    #dbg_value(ptr addrspace(271) %15, !420, !DIExpression(), !916)
  %40 = icmp eq ptr addrspace(271) %15, null, !dbg !952
  br i1 %40, label %63, label %41, !dbg !953

41:                                               ; preds = %39
  %42 = load ptr addrspace(271), ptr %0, align 16, !dbg !954
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !955
  br i1 %43, label %44, label %45, !dbg !956

44:                                               ; preds = %41
  store ptr addrspace(271) %15, ptr %0, align 16, !dbg !957
  br label %45, !dbg !958

45:                                               ; preds = %44, %41
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !959
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !959
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !960
  br i1 %48, label %53, label %49, !dbg !961

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 68, !dbg !962
  store ptr addrspace(271) %47, ptr addrspace(271) %50, align 4, !dbg !963
  %51 = load ptr addrspace(271), ptr %46, align 4, !dbg !964
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 64, !dbg !965
  store ptr addrspace(271) %15, ptr addrspace(271) %52, align 16, !dbg !966
  br label %53

53:                                               ; preds = %49, %45
  store ptr addrspace(271) %15, ptr %46, align 4, !dbg !967
    #dbg_value(ptr addrspace(271) %15, !914, !DIExpression(), !915)
  %54 = load i32, ptr addrspace(271) %15, align 16, !dbg !968
  %55 = or i32 %54, 1, !dbg !971
  store i32 %55, ptr addrspace(271) %15, align 16, !dbg !972
  %56 = load ptr addrspace(271), ptr %46, align 4, !dbg !973
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !975
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !976
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !976
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !977
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !977
  %62 = select i1 %57, ptr %1, ptr %61, !dbg !977
  tail call void @Vec4_Copy(ptr noundef %59, ptr noundef %62) #11, !dbg !976
  br label %63, !dbg !978

63:                                               ; preds = %33, %53, %39
  %64 = phi i32 [ 0, %39 ], [ 1, %53 ], [ 0, %33 ], !dbg !915
  ret i32 %64, !dbg !978
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_InitNodes(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !979 {
    #dbg_value(ptr %0, !983, !DIExpression(), !988)
    #dbg_value(ptr %1, !984, !DIExpression(), !988)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !989
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !990
    #dbg_value(ptr addrspace(271) %4, !985, !DIExpression(), !988)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !991
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !992
    #dbg_value(ptr addrspace(271) %6, !986, !DIExpression(), !988)
  %7 = load i32, ptr addrspace(271) %4, align 4, !dbg !993
  %8 = and i32 %7, 4, !dbg !995
  %9 = icmp eq i32 %8, 0, !dbg !996
  br i1 %9, label %15, label %10, !dbg !997

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !998
  %12 = load i32, ptr %11, align 16, !dbg !1000
  %13 = or i32 %12, 32, !dbg !1001
  store i32 %13, ptr %11, align 16, !dbg !1002
  %14 = load i32, ptr addrspace(271) %4, align 4, !dbg !1003
  br label %15, !dbg !1005

15:                                               ; preds = %10, %2
  %16 = phi i32 [ %14, %10 ], [ %7, %2 ], !dbg !1003
  %17 = and i32 %16, 2, !dbg !1006
  %18 = icmp eq i32 %17, 0, !dbg !1007
  br i1 %18, label %27, label %19, !dbg !1008

19:                                               ; preds = %15
  %20 = tail call i32 @Port_Rand() #11, !dbg !1009
  %21 = and i32 %20, 1, !dbg !1012
  %22 = icmp eq i32 %21, 0, !dbg !1013
  br i1 %22, label %23, label %27, !dbg !1014

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1015
  %25 = load i32, ptr %24, align 16, !dbg !1017
  %26 = or i32 %25, 64, !dbg !1018
  store i32 %26, ptr %24, align 16, !dbg !1019
  br label %27, !dbg !1020

27:                                               ; preds = %19, %23, %15
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1021
  tail call void @Vec4_Copy(ptr noundef nonnull %28, ptr noundef nonnull %1) #11, !dbg !1022
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !1023
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !1024
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !1025
  store float %30, ptr %31, align 4, !dbg !1026
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1027
  tail call void @Vec3_Copy(ptr noundef nonnull %32, ptr noundef nonnull %5) #11, !dbg !1028
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1029
  store float 0.000000e+00, ptr %33, align 4, !dbg !1030
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1031
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1031
  %36 = fmul float %35, 3.000000e+01, !dbg !1032
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !1033
  store float %36, ptr %37, align 8, !dbg !1034
  %38 = fcmp ugt float %36, 0.000000e+00, !dbg !1035
  br i1 %38, label %43, label %39, !dbg !1037

39:                                               ; preds = %27
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1038
  %41 = load i32, ptr %40, align 16, !dbg !1040
  %42 = or i32 %41, 128, !dbg !1041
  store i32 %42, ptr %40, align 16, !dbg !1042
  br label %43, !dbg !1043

43:                                               ; preds = %39, %27
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1044
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !1044
  %46 = fmul float %45, 3.000000e+01, !dbg !1045
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !1046
  store float %46, ptr %47, align 4, !dbg !1047
  %48 = fcmp ugt float %46, 0.000000e+00, !dbg !1048
  br i1 %48, label %53, label %49, !dbg !1050

49:                                               ; preds = %43
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1051
  %51 = load i32, ptr %50, align 16, !dbg !1053
  %52 = or i32 %51, 256, !dbg !1054
  store i32 %52, ptr %50, align 16, !dbg !1055
  br label %57, !dbg !1056

53:                                               ; preds = %43
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1057
  store float %46, ptr %54, align 4, !dbg !1059
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 208
  %56 = load i32, ptr %55, align 16, !dbg !1060
  br label %57

57:                                               ; preds = %53, %49
  %58 = phi i32 [ %56, %53 ], [ %52, %49 ], !dbg !1060
  %59 = and i32 %58, 32, !dbg !1062
  %60 = icmp eq i32 %59, 0, !dbg !1063
  br i1 %60, label %68, label %61, !dbg !1064

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 60, !dbg !1065
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !1067
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !1068
  store float %63, ptr %64, align 16, !dbg !1069
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !1070
  %66 = load float, ptr addrspace(271) %65, align 16, !dbg !1071
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !1072
  store float %66, ptr %67, align 4, !dbg !1073
  br label %68, !dbg !1074

68:                                               ; preds = %61, %57
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5, !dbg !1075
  %70 = load i8, ptr addrspace(271) %69, align 1, !dbg !1075
  switch i8 %70, label %79 [
    i8 0, label %71
    i8 1, label %76
  ], !dbg !1077

71:                                               ; preds = %68
  %72 = select i1 %60, i32 3, i32 4, !dbg !1078
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !1081
  store i32 %72, ptr %73, align 4, !dbg !1081
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1082
  store i32 32, ptr %74, align 4, !dbg !1083
  %75 = zext nneg i32 %72 to i64, !dbg !1084
  br label %82, !dbg !1086

76:                                               ; preds = %68
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !1087
  store i32 1, ptr %77, align 4, !dbg !1090
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1091
  store i32 16, ptr %78, align 4, !dbg !1092
  br label %82, !dbg !1093

79:                                               ; preds = %68
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !1094
  store i32 4, ptr %80, align 4, !dbg !1096
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1097
  store i32 20, ptr %81, align 4, !dbg !1098
  br label %82

82:                                               ; preds = %71, %79, %76
  %83 = phi i64 [ 1, %76 ], [ 4, %79 ], [ %75, %71 ]
    #dbg_value(i32 0, !987, !DIExpression(), !988)
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %85 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 304
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 56
  br label %88, !dbg !1099

88:                                               ; preds = %82, %88
  %89 = phi i64 [ 0, %82 ], [ %99, %88 ]
    #dbg_value(i64 %89, !987, !DIExpression(), !988)
  %90 = load ptr addrspace(271), ptr %84, align 4, !dbg !1100
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !1102
  %92 = load i32, ptr %85, align 8, !dbg !1103
  %93 = trunc nuw nsw i64 %89 to i32, !dbg !1104
  %94 = add nsw i32 %92, %93, !dbg !1104
    #dbg_value(ptr %0, !524, !DIExpression(), !1105)
    #dbg_value(i64 %89, !525, !DIExpression(), !1105)
    #dbg_value(ptr %91, !526, !DIExpression(), !1105)
    #dbg_value(i32 %94, !527, !DIExpression(), !1105)
    #dbg_value(i32 %94, !528, !DIExpression(), !1105)
  %95 = getelementptr inbounds nuw [2 x %struct.EftAbTexEntry], ptr %86, i64 %89, !dbg !1107
  %96 = sext i32 %94 to i64, !dbg !1108
  %97 = getelementptr inbounds %struct.EftAbTexEntry, ptr %91, i64 %96, !dbg !1108
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %95, ptr noundef nonnull readonly align 8 dereferenceable(16) %97, i64 16, i1 false), !dbg !1109
  %98 = getelementptr inbounds nuw i8, ptr %95, i64 16, !dbg !1110
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %98, ptr noundef nonnull readonly align 8 dereferenceable(16) %97, i64 16, i1 false), !dbg !1111
  store i32 %94, ptr %87, align 8, !dbg !1112
  %99 = add nuw nsw i64 %89, 1, !dbg !1113
    #dbg_value(i64 %99, !987, !DIExpression(), !988)
  %100 = icmp eq i64 %99, %83, !dbg !1084
  br i1 %100, label %101, label %88, !dbg !1114, !llvm.loop !1115

101:                                              ; preds = %88
  ret void, !dbg !1118
}

; Function Attrs: noimplicitfloat
declare !dbg !1119 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1122 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_PlaceStrip(ptr readnone captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1123 {
  %4 = alloca %union.EftRbnVec, align 16, !DIAssignID !1137
    #dbg_assign(i1 poison, !1130, !DIExpression(), !1137, ptr %4, !DIExpression(), !1138)
  %5 = alloca %union.EftRbnVec, align 16, !DIAssignID !1139
    #dbg_assign(i1 poison, !1131, !DIExpression(), !1139, ptr %5, !DIExpression(), !1138)
    #dbg_value(ptr poison, !1127, !DIExpression(), !1138)
    #dbg_value(ptr %1, !1128, !DIExpression(), !1138)
    #dbg_value(ptr %2, !1129, !DIExpression(), !1138)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1140
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1141
    #dbg_value(i32 0, !1136, !DIExpression(), !1138)
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %2) #11, !dbg !1142
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1143
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %4) #11, !dbg !1144
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 228, !dbg !1145
  %8 = load i32, ptr %7, align 4, !dbg !1145
  %9 = sitofp i32 %8 to float, !dbg !1146
  call void @Vec3_Div(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %9) #11, !dbg !1147
  %10 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1148
    #dbg_value(ptr addrspace(271) %10, !1132, !DIExpression(), !1138)
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1149
  store float 0.000000e+00, ptr %11, align 4, !dbg !1150, !DIAssignID !1151
    #dbg_assign(float 0.000000e+00, !1131, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1151, ptr %11, !DIExpression(), !1138)
  %12 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !1152
    #dbg_value(ptr addrspace(271) %12, !1134, !DIExpression(), !1138)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1153
  br i1 %13, label %77, label %14, !dbg !1155

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176
  %16 = addrspacecast ptr addrspace(271) %15 to ptr
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 208
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 192
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 228
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 160
  %21 = addrspacecast ptr addrspace(271) %20 to ptr
    #dbg_value(i32 0, !1136, !DIExpression(), !1138)
    #dbg_value(ptr addrspace(271) %10, !1132, !DIExpression(), !1138)
    #dbg_value(ptr addrspace(271) %12, !1134, !DIExpression(), !1138)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1156
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1159
  call void @Vec3_Copy(ptr noundef %23, ptr noundef nonnull %4) #11, !dbg !1160
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1161
  store i8 0, ptr addrspace(271) %24, align 4, !dbg !1164
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !1165
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1166
  call void @Vec4_Copy(ptr noundef %26, ptr noundef %16) #11, !dbg !1167
  %27 = load i32, ptr %17, align 16, !dbg !1168
  %28 = and i32 %27, 32, !dbg !1170
  %29 = icmp eq i32 %28, 0, !dbg !1171
  br i1 %29, label %34, label %30, !dbg !1172

30:                                               ; preds = %14
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1173
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1175
  call void @Vec4_Copy(ptr noundef %32, ptr noundef nonnull %18) #11, !dbg !1176
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !1177
  store float 0.000000e+00, ptr addrspace(271) %33, align 4, !dbg !1180
  br label %34, !dbg !1181

34:                                               ; preds = %30, %14
    #dbg_value(ptr addrspace(271) %10, !1132, !DIExpression(), !1138)
  %35 = load i32, ptr addrspace(271) %19, align 4, !dbg !1182
  %36 = icmp sgt i32 %35, 2, !dbg !1184
  br i1 %36, label %38, label %37, !dbg !1185

37:                                               ; preds = %34
  call void @Vec3_Copy(ptr noundef nonnull %4, ptr noundef nonnull %21) #11, !dbg !1186
  br label %39

38:                                               ; preds = %34
  call void @Vec3_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !1188
  br label %39, !dbg !1190

39:                                               ; preds = %38, %37
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !1191
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 16, !dbg !1192
    #dbg_value(ptr addrspace(271) %41, !1135, !DIExpression(), !1138)
    #dbg_value(i32 1, !1136, !DIExpression(), !1138)
    #dbg_value(ptr addrspace(271) %41, !1134, !DIExpression(), !1138)
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !1193
  br i1 %42, label %77, label %43, !dbg !1194

43:                                               ; preds = %39, %72
  %44 = phi ptr addrspace(271) [ %74, %72 ], [ %41, %39 ], !dbg !1138
  %45 = phi i32 [ %75, %72 ], [ 1, %39 ], !dbg !1138
    #dbg_value(i32 %45, !1136, !DIExpression(), !1138)
    #dbg_value(ptr addrspace(271) %10, !1132, !DIExpression(), !1138)
    #dbg_value(ptr addrspace(271) %44, !1134, !DIExpression(), !1138)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !1156
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1159
  call void @Vec3_Copy(ptr noundef %47, ptr noundef nonnull %4) #11, !dbg !1160
  %48 = load i32, ptr %7, align 4, !dbg !1195
  %49 = add nsw i32 %48, -2, !dbg !1197
  %50 = icmp slt i32 %45, %49, !dbg !1198
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !1199
  %52 = select i1 %50, i8 1, i8 2
  store i8 %52, ptr addrspace(271) %51, align 4, !dbg !1199
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !1165
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1166
  call void @Vec4_Copy(ptr noundef %54, ptr noundef nonnull %16) #11, !dbg !1167
  %55 = load i32, ptr %17, align 16, !dbg !1168
  %56 = and i32 %55, 32, !dbg !1170
  %57 = icmp eq i32 %56, 0, !dbg !1200
  br i1 %57, label %66, label %58, !dbg !1201

58:                                               ; preds = %43
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !1173
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1175
  call void @Vec4_Copy(ptr noundef %60, ptr noundef nonnull %18) #11, !dbg !1176
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !1202
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 16, !dbg !1202
  %63 = icmp eq ptr addrspace(271) %62, null, !dbg !1203
  br i1 %63, label %64, label %66, !dbg !1204

64:                                               ; preds = %58
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 60, !dbg !1177
  store float 0.000000e+00, ptr addrspace(271) %65, align 4, !dbg !1205
  br label %66, !dbg !1181

66:                                               ; preds = %58, %64, %43
    #dbg_value(ptr addrspace(271) %10, !1132, !DIExpression(), !1138)
  %67 = load i32, ptr addrspace(271) %19, align 4, !dbg !1182
  %68 = add nsw i32 %67, -2, !dbg !1206
  %69 = icmp slt i32 %45, %68, !dbg !1207
  br i1 %69, label %70, label %71, !dbg !1208

70:                                               ; preds = %66
  call void @Vec3_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !1188
  br label %72, !dbg !1190

71:                                               ; preds = %66
  call void @Vec3_Copy(ptr noundef nonnull %4, ptr noundef nonnull %21) #11, !dbg !1186
  br label %72

72:                                               ; preds = %71, %70
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !1191
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 16, !dbg !1209
    #dbg_value(ptr addrspace(271) %74, !1135, !DIExpression(), !1138)
  %75 = add nuw nsw i32 %45, 1, !dbg !1210
    #dbg_value(i32 %75, !1136, !DIExpression(), !1138)
    #dbg_value(ptr addrspace(271) %74, !1134, !DIExpression(), !1138)
  %76 = icmp eq ptr addrspace(271) %74, null, !dbg !1211
  br i1 %76, label %77, label %43, !dbg !1212, !llvm.loop !1213

77:                                               ; preds = %72, %39, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1217
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1217
  ret void, !dbg !1218
}

; Function Attrs: noimplicitfloat
declare !dbg !1219 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1220 dso_local void @Vec3_Div(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1223 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_PlaceTrail1(ptr noundef readnone captures(none) %0, ptr noundef %1, ptr noundef readnone captures(none) %2) local_unnamed_addr #0 !dbg !1224 {
  %4 = alloca %union.EftRbnVec, align 16, !DIAssignID !1233
    #dbg_assign(i1 poison, !1229, !DIExpression(), !1233, ptr %4, !DIExpression(), !1234)
  %5 = alloca %union.EftRbnVec, align 16, !DIAssignID !1235
    #dbg_assign(i1 poison, !1230, !DIExpression(), !1235, ptr %5, !DIExpression(), !1234)
    #dbg_value(ptr %0, !1226, !DIExpression(), !1234)
    #dbg_value(ptr %1, !1227, !DIExpression(), !1234)
    #dbg_value(ptr %2, !1228, !DIExpression(), !1234)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1236
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1237
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1238
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %6) #11, !dbg !1239
  %7 = load ptr addrspace(271), ptr %1, align 16, !dbg !1240
    #dbg_value(ptr addrspace(271) %7, !1231, !DIExpression(), !1234)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1241
  br i1 %8, label %17, label %9, !dbg !1243

9:                                                ; preds = %3, %9
  %10 = phi ptr addrspace(271) [ %15, %9 ], [ %7, %3 ], !dbg !1234
    #dbg_value(ptr addrspace(271) %10, !1231, !DIExpression(), !1234)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1244
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1247
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %12) #11, !dbg !1248
  call void @Vec4_Copy(ptr noundef %12, ptr noundef nonnull %4) #11, !dbg !1249
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !1250
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1251
  store i8 0, ptr addrspace(271) %13, align 4, !dbg !1252
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !1253
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 16, !dbg !1254
    #dbg_value(ptr addrspace(271) %15, !1232, !DIExpression(), !1234)
    #dbg_value(ptr addrspace(271) %15, !1231, !DIExpression(), !1234)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1255
  br i1 %16, label %17, label %9, !dbg !1256, !llvm.loop !1257

17:                                               ; preds = %9, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1260
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1260
  ret void, !dbg !1261
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_PlaceTrail2(ptr readnone captures(none) %0, ptr noundef %1, ptr readnone captures(none) %2) local_unnamed_addr #0 !dbg !1262 {
  %4 = alloca %union.EftRbnVec, align 16, !DIAssignID !1273
    #dbg_assign(i1 poison, !1267, !DIExpression(), !1273, ptr %4, !DIExpression(), !1274)
  %5 = alloca %union.EftRbnVec, align 16, !DIAssignID !1275
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1275, ptr %5, !DIExpression(), !1274)
    #dbg_value(ptr poison, !1264, !DIExpression(), !1274)
    #dbg_value(ptr %1, !1265, !DIExpression(), !1274)
    #dbg_value(ptr poison, !1266, !DIExpression(), !1274)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1276
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1277
    #dbg_value(i32 0, !1272, !DIExpression(), !1274)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1278
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %6) #11, !dbg !1279
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1280
    #dbg_value(ptr addrspace(271) %7, !1269, !DIExpression(), !1274)
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !1281
    #dbg_value(ptr addrspace(271) %8, !1270, !DIExpression(), !1274)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1282
  br i1 %9, label %38, label %10, !dbg !1284

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 228
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
    #dbg_value(i32 0, !1272, !DIExpression(), !1274)
    #dbg_value(ptr addrspace(271) %7, !1269, !DIExpression(), !1274)
    #dbg_value(ptr addrspace(271) %8, !1270, !DIExpression(), !1274)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1285
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1288
  call void @Vec3_Copy(ptr noundef nonnull %5, ptr noundef %15) #11, !dbg !1289
  call void @Vec3_Copy(ptr noundef %15, ptr noundef nonnull %4) #11, !dbg !1290
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1291
  store i8 2, ptr addrspace(271) %16, align 4, !dbg !1294
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !1295
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1296
  call void @Vec4_Copy(ptr noundef %18, ptr noundef %13) #11, !dbg !1297
    #dbg_value(i32 1, !1272, !DIExpression(), !1274)
  call void @Vec3_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !1298
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !1299
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 16, !dbg !1300
    #dbg_value(ptr addrspace(271) %20, !1271, !DIExpression(), !1274)
    #dbg_value(ptr addrspace(271) %20, !1270, !DIExpression(), !1274)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !1301
  br i1 %21, label %38, label %22, !dbg !1302

22:                                               ; preds = %10, %22
  %23 = phi ptr addrspace(271) [ %36, %22 ], [ %20, %10 ], !dbg !1274
  %24 = phi i32 [ %34, %22 ], [ 1, %10 ], !dbg !1274
    #dbg_value(i32 %24, !1272, !DIExpression(), !1274)
    #dbg_value(ptr addrspace(271) %7, !1269, !DIExpression(), !1274)
    #dbg_value(ptr addrspace(271) %23, !1270, !DIExpression(), !1274)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !1285
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1288
  call void @Vec3_Copy(ptr noundef nonnull %5, ptr noundef %26) #11, !dbg !1289
  call void @Vec3_Copy(ptr noundef %26, ptr noundef nonnull %4) #11, !dbg !1290
  %27 = load i32, ptr addrspace(271) %11, align 4, !dbg !1303
  %28 = add nsw i32 %27, -2, !dbg !1306
  %29 = icmp slt i32 %24, %28, !dbg !1307
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !1308
  %31 = zext i1 %29 to i8
  store i8 %31, ptr addrspace(271) %30, align 4, !dbg !1308
    #dbg_value(ptr addrspace(271) %7, !1269, !DIExpression(), !1274)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 32, !dbg !1295
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1296
  call void @Vec4_Copy(ptr noundef %33, ptr noundef %13) #11, !dbg !1297
  %34 = add nuw nsw i32 %24, 1, !dbg !1309
    #dbg_value(i32 %34, !1272, !DIExpression(), !1274)
  call void @Vec3_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #11, !dbg !1298
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 64, !dbg !1299
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 16, !dbg !1310
    #dbg_value(ptr addrspace(271) %36, !1271, !DIExpression(), !1274)
    #dbg_value(ptr addrspace(271) %36, !1270, !DIExpression(), !1274)
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !1311
  br i1 %37, label %38, label %22, !dbg !1312, !llvm.loop !1313

38:                                               ; preds = %22, %10, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1316
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1316
  ret void, !dbg !1317
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_DrawStrip(ptr noundef readonly captures(none) %0, ptr readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !1318 {
  %4 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1352
    #dbg_assign(i1 poison, !1325, !DIExpression(), !1352, ptr %4, !DIExpression(), !1353)
  %5 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1354
    #dbg_assign(i1 poison, !1327, !DIExpression(), !1354, ptr %5, !DIExpression(), !1353)
  %6 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1355
    #dbg_assign(i1 poison, !1328, !DIExpression(), !1355, ptr %6, !DIExpression(), !1353)
  %7 = alloca [2 x %union.EftRbnVec], align 16, !DIAssignID !1356
    #dbg_assign(i1 poison, !1329, !DIExpression(), !1356, ptr %7, !DIExpression(), !1353)
  %8 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1357
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1357, ptr %8, !DIExpression(), !1353)
  %9 = alloca [2 x %union.EftRbnVec], align 16, !DIAssignID !1358
    #dbg_assign(i1 poison, !1332, !DIExpression(), !1358, ptr %9, !DIExpression(), !1353)
  %10 = alloca %union.EftRbnVec, align 16, !DIAssignID !1359
    #dbg_assign(i1 poison, !1333, !DIExpression(), !1359, ptr %10, !DIExpression(), !1353)
  %11 = alloca %union.EftRbnVec, align 16, !DIAssignID !1360
    #dbg_assign(i1 poison, !1334, !DIExpression(), !1360, ptr %11, !DIExpression(), !1353)
  %12 = alloca %union.EftRbnVec, align 16, !DIAssignID !1361
    #dbg_assign(i1 poison, !1335, !DIExpression(), !1361, ptr %12, !DIExpression(), !1353)
  %13 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1362
    #dbg_assign(i1 poison, !1336, !DIExpression(), !1362, ptr %13, !DIExpression(), !1353)
  %14 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1363
    #dbg_assign(i1 poison, !1337, !DIExpression(), !1363, ptr %14, !DIExpression(), !1353)
  %15 = alloca [4 x %union.EftRbnVec], align 16, !DIAssignID !1364
    #dbg_assign(i1 poison, !1338, !DIExpression(), !1364, ptr %15, !DIExpression(), !1353)
  %16 = alloca %union.EftRbnVec, align 16, !DIAssignID !1365
    #dbg_assign(i1 poison, !1339, !DIExpression(), !1365, ptr %16, !DIExpression(), !1353)
  %17 = alloca [3 x %struct.EftRbnVert], align 16, !DIAssignID !1366
    #dbg_assign(i1 poison, !1340, !DIExpression(), !1366, ptr %17, !DIExpression(), !1353)
    #dbg_value(ptr %0, !1322, !DIExpression(), !1353)
    #dbg_value(ptr poison, !1323, !DIExpression(), !1353)
    #dbg_value(ptr %2, !1324, !DIExpression(), !1353)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1367
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftRibbon_DrawStrip.uvA, i64 64, i1 false), !dbg !1368, !DIAssignID !1369
    #dbg_assign(i1 poison, !1325, !DIExpression(), !1369, ptr %4, !DIExpression(), !1353)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1370
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftRibbon_DrawStrip.uvB, i64 64, i1 false), !dbg !1371, !DIAssignID !1372
    #dbg_assign(i1 poison, !1327, !DIExpression(), !1372, ptr %5, !DIExpression(), !1353)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1373
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1374
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1375
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !1376
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !1377
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !1378
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #12, !dbg !1379
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #12, !dbg !1380
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #12, !dbg !1381
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #12, !dbg !1382
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #12, !dbg !1383
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, i8 0, i64 16, i1 false), !dbg !1384, !DIAssignID !1385
    #dbg_assign(i8 0, !1339, !DIExpression(), !1385, ptr %16, !DIExpression(), !1353)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #12, !dbg !1386
    #dbg_value(i32 1, !1348, !DIExpression(), !1353)
  %18 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1387
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 544, !dbg !1388
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1389
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef %20) #11, !dbg !1390
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1391
  %22 = load i32, ptr %21, align 16, !dbg !1391
  %23 = and i32 %22, 64, !dbg !1393
  %24 = icmp eq i32 %23, 0, !dbg !1394
    #dbg_value(i64 1, !1351, !DIExpression(), !1353)
    #dbg_value(i64 1, !1351, !DIExpression(), !1353)
  %25 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !1395
    #dbg_value(i64 2, !1351, !DIExpression(), !1353)
    #dbg_value(i64 2, !1351, !DIExpression(), !1353)
  %26 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !1395
    #dbg_value(i64 3, !1351, !DIExpression(), !1353)
    #dbg_value(i64 3, !1351, !DIExpression(), !1353)
  %27 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !1395
  br i1 %24, label %35, label %28, !dbg !1396

28:                                               ; preds = %3
    #dbg_value(i64 0, !1351, !DIExpression(), !1353)
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %5) #11, !dbg !1397
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !1401
  call void @Vec4_Copy(ptr noundef nonnull %25, ptr noundef nonnull %29) #11, !dbg !1397
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !1401
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef nonnull %30) #11, !dbg !1397
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !1401
  call void @Vec4_Copy(ptr noundef nonnull %27, ptr noundef nonnull %31) #11, !dbg !1397
    #dbg_value(i64 4, !1351, !DIExpression(), !1353)
  %32 = load i32, ptr %21, align 16, !dbg !1402
  %33 = and i32 %32, 32, !dbg !1404
  %34 = icmp eq i32 %33, 0, !dbg !1405
  br i1 %34, label %63, label %42, !dbg !1406

35:                                               ; preds = %3
    #dbg_value(i64 0, !1351, !DIExpression(), !1353)
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %4) #11, !dbg !1407
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1411
  call void @Vec4_Copy(ptr noundef nonnull %25, ptr noundef nonnull %36) #11, !dbg !1407
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !1411
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef nonnull %37) #11, !dbg !1407
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !1411
  call void @Vec4_Copy(ptr noundef nonnull %27, ptr noundef nonnull %38) #11, !dbg !1407
    #dbg_value(i64 4, !1351, !DIExpression(), !1353)
  %39 = load i32, ptr %21, align 16, !dbg !1412
  %40 = and i32 %39, 32, !dbg !1414
  %41 = icmp eq i32 %40, 0, !dbg !1415
  br i1 %41, label %63, label %42, !dbg !1416

42:                                               ; preds = %28, %35
  %43 = phi ptr [ %4, %35 ], [ %5, %28 ]
  %44 = phi ptr [ %36, %35 ], [ %29, %28 ]
  %45 = phi ptr [ %37, %35 ], [ %30, %28 ]
  %46 = phi ptr [ %38, %35 ], [ %31, %28 ]
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 296
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef nonnull %43) #11, !dbg !1395
  %48 = load float, ptr %47, align 8, !dbg !1395
  %49 = load float, ptr %14, align 16, !dbg !1395
  %50 = fadd float %48, %49, !dbg !1395
  store float %50, ptr %14, align 16, !dbg !1395
  %51 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !1395
  call void @Vec4_Copy(ptr noundef nonnull %51, ptr noundef nonnull %44) #11, !dbg !1395
  %52 = load float, ptr %47, align 8, !dbg !1395
  %53 = load float, ptr %51, align 16, !dbg !1395
  %54 = fadd float %52, %53, !dbg !1395
  store float %54, ptr %51, align 16, !dbg !1395
  %55 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !1395
  call void @Vec4_Copy(ptr noundef nonnull %55, ptr noundef nonnull %45) #11, !dbg !1395
  %56 = load float, ptr %47, align 8, !dbg !1395
  %57 = load float, ptr %55, align 16, !dbg !1395
  %58 = fadd float %56, %57, !dbg !1395
  store float %58, ptr %55, align 16, !dbg !1395
  %59 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !1395
  call void @Vec4_Copy(ptr noundef nonnull %59, ptr noundef nonnull %46) #11, !dbg !1395
  %60 = load float, ptr %47, align 8, !dbg !1395
  %61 = load float, ptr %59, align 16, !dbg !1395
  %62 = fadd float %60, %61, !dbg !1395
  store float %62, ptr %59, align 16, !dbg !1395
  br label %63, !dbg !1417

63:                                               ; preds = %42, %28, %35
  %64 = load ptr addrspace(271), ptr %0, align 16, !dbg !1417
    #dbg_value(ptr addrspace(271) %64, !1349, !DIExpression(), !1353)
    #dbg_value(i32 1, !1348, !DIExpression(), !1353)
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !1418
  br i1 %65, label %158, label %66, !dbg !1420

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 260
  %68 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %69 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %70 = getelementptr inbounds nuw i8, ptr %6, i64 28
  %71 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %72 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %73 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %74 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 60
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 288
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 28
  %80 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %82 = getelementptr inbounds nuw i8, ptr %8, i64 48
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 44
  %84 = getelementptr inbounds nuw i8, ptr %8, i64 60
  %85 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %86 = getelementptr inbounds nuw i8, ptr %15, i64 32
  %87 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %88 = getelementptr inbounds nuw i8, ptr %17, i64 48
  %89 = getelementptr inbounds nuw i8, ptr %17, i64 96
  %90 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 432
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 456
  %93 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %94 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %95 = getelementptr inbounds nuw i8, ptr %13, i64 48
  %96 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %97 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %98 = getelementptr inbounds nuw i8, ptr %14, i64 48
  br label %99, !dbg !1420

99:                                               ; preds = %66, %155
  %100 = phi i1 [ false, %66 ], [ true, %155 ]
  %101 = phi ptr addrspace(271) [ %64, %66 ], [ %156, %155 ]
    #dbg_value(i32 poison, !1348, !DIExpression(), !1353)
    #dbg_value(ptr addrspace(271) %101, !1349, !DIExpression(), !1353)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 64, !dbg !1421
  %103 = load ptr addrspace(271), ptr addrspace(271) %102, align 16, !dbg !1423
    #dbg_value(ptr addrspace(271) %103, !1350, !DIExpression(), !1353)
  %104 = icmp eq ptr addrspace(271) %103, null, !dbg !1424
  br i1 %104, label %158, label %105, !dbg !1426

105:                                              ; preds = %99
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 16, !dbg !1427
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1429
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !1430
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !1431
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef %107, ptr noundef %109) #11, !dbg !1432
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef %109, ptr noundef nonnull %10) #11, !dbg !1433
  call void @Vec3_Cross(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %12) #11, !dbg !1434
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #11, !dbg !1435
  %110 = load float, ptr %67, align 4, !dbg !1436
  call void @Vec3_Scale(ptr noundef nonnull %16, ptr noundef nonnull %11, float noundef %110) #11, !dbg !1437
  br i1 %100, label %112, label %111, !dbg !1438

111:                                              ; preds = %105
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef %109, ptr noundef nonnull %16) #11, !dbg !1440
  call void @Vec3_Add(ptr noundef nonnull %68, ptr noundef %109, ptr noundef nonnull %16) #11, !dbg !1442
  store float 1.000000e+00, ptr %69, align 4, !dbg !1443, !DIAssignID !1444
    #dbg_assign(float 1.000000e+00, !1328, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1444, ptr %69, !DIExpression(), !1353)
  store float 1.000000e+00, ptr %70, align 4, !dbg !1445, !DIAssignID !1446
    #dbg_assign(float 1.000000e+00, !1328, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1446, ptr %70, !DIExpression(), !1353)
  br label %113, !dbg !1447

112:                                              ; preds = %105
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %7) #11, !dbg !1448
  call void @Vec4_Copy(ptr noundef nonnull %68, ptr noundef nonnull %71) #11, !dbg !1450
  br label %113

113:                                              ; preds = %112, %111
  call void @Vec3_Sub(ptr noundef nonnull %72, ptr noundef %107, ptr noundef nonnull %16) #11, !dbg !1451
  call void @Vec3_Add(ptr noundef nonnull %73, ptr noundef %107, ptr noundef nonnull %16) #11, !dbg !1452
  store float 1.000000e+00, ptr %74, align 4, !dbg !1453, !DIAssignID !1454
    #dbg_assign(float 1.000000e+00, !1328, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1454, ptr %74, !DIExpression(), !1353)
  store float 1.000000e+00, ptr %75, align 4, !dbg !1455, !DIAssignID !1456
    #dbg_assign(float 1.000000e+00, !1328, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1456, ptr %75, !DIExpression(), !1353)
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %72) #11, !dbg !1457
  call void @Vec4_Copy(ptr noundef nonnull %71, ptr noundef nonnull %73) #11, !dbg !1458
  %114 = load i32, ptr %21, align 16, !dbg !1459
  %115 = and i32 %114, 32, !dbg !1461
  %116 = icmp eq i32 %115, 0, !dbg !1462
  br i1 %116, label %123, label %117, !dbg !1463

117:                                              ; preds = %113
  br i1 %100, label %120, label %118, !dbg !1464

118:                                              ; preds = %117
  %119 = load float, ptr %76, align 16, !dbg !1467
  call void @Vec3_Scale(ptr noundef nonnull %16, ptr noundef nonnull %11, float noundef %119) #11, !dbg !1469
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef %109, ptr noundef nonnull %16) #11, !dbg !1470
  call void @Vec3_Add(ptr noundef nonnull %77, ptr noundef %109, ptr noundef nonnull %16) #11, !dbg !1471
  store float 1.000000e+00, ptr %78, align 4, !dbg !1472, !DIAssignID !1473
    #dbg_assign(float 1.000000e+00, !1331, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1473, ptr %78, !DIExpression(), !1353)
  store float 1.000000e+00, ptr %79, align 4, !dbg !1474, !DIAssignID !1475
    #dbg_assign(float 1.000000e+00, !1331, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1475, ptr %79, !DIExpression(), !1353)
  br label %121, !dbg !1476

120:                                              ; preds = %117
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %9) #11, !dbg !1477
  call void @Vec4_Copy(ptr noundef nonnull %77, ptr noundef nonnull %80) #11, !dbg !1479
  br label %121

121:                                              ; preds = %120, %118
  %122 = load float, ptr %76, align 16, !dbg !1480
  call void @Vec3_Scale(ptr noundef nonnull %16, ptr noundef nonnull %11, float noundef %122) #11, !dbg !1481
  call void @Vec3_Sub(ptr noundef nonnull %81, ptr noundef %107, ptr noundef nonnull %16) #11, !dbg !1482
  call void @Vec3_Add(ptr noundef nonnull %82, ptr noundef %107, ptr noundef nonnull %16) #11, !dbg !1483
  store float 1.000000e+00, ptr %83, align 4, !dbg !1484, !DIAssignID !1485
    #dbg_assign(float 1.000000e+00, !1331, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1485, ptr %83, !DIExpression(), !1353)
  store float 1.000000e+00, ptr %84, align 4, !dbg !1486, !DIAssignID !1487
    #dbg_assign(float 1.000000e+00, !1331, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1487, ptr %84, !DIExpression(), !1353)
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %81) #11, !dbg !1488
  call void @Vec4_Copy(ptr noundef nonnull %80, ptr noundef nonnull %82) #11, !dbg !1489
  br label %123, !dbg !1490

123:                                              ; preds = %121, %113
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 32, !dbg !1491
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !1492
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %125) #11, !dbg !1493
  call void @Vec4_Copy(ptr noundef nonnull %85, ptr noundef %125) #11, !dbg !1494
    #dbg_value(i32 0, !1348, !DIExpression(), !1353)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 32, !dbg !1495
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !1496
  call void @Vec4_Copy(ptr noundef nonnull %86, ptr noundef %127) #11, !dbg !1497
  call void @Vec4_Copy(ptr noundef nonnull %87, ptr noundef %127) #11, !dbg !1498
    #dbg_value(i32 0, !1351, !DIExpression(), !1353)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 4
    #dbg_value(i64 0, !1351, !DIExpression(), !1353)
  call void @ClipVtx_Set(ptr noundef nonnull %17, ptr noundef nonnull %6, ptr noundef nonnull %13, ptr noundef nonnull %15) #11, !dbg !1499
  call void @ClipVtx_Set(ptr noundef nonnull %88, ptr noundef nonnull %68, ptr noundef nonnull %93, ptr noundef nonnull %85) #11, !dbg !1502
  call void @ClipVtx_Set(ptr noundef nonnull %89, ptr noundef nonnull %72, ptr noundef nonnull %94, ptr noundef nonnull %86) #11, !dbg !1503
  %129 = load i8, ptr %90, align 4, !dbg !1504
  %130 = zext i8 %129 to i32, !dbg !1505
  %131 = load i8, ptr addrspace(271) %128, align 4, !dbg !1506
  %132 = zext i8 %131 to i64, !dbg !1507
  %133 = getelementptr inbounds nuw i64, ptr %91, i64 %132, !dbg !1507
  %134 = load i64, ptr %133, align 8, !dbg !1507
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %17, i32 noundef %130, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %134, float noundef 1.000000e+00) #11, !dbg !1508
    #dbg_value(i64 1, !1351, !DIExpression(), !1353)
  call void @ClipVtx_Set(ptr noundef nonnull %17, ptr noundef nonnull %68, ptr noundef nonnull %93, ptr noundef nonnull %85) #11, !dbg !1499
  call void @ClipVtx_Set(ptr noundef nonnull %88, ptr noundef nonnull %72, ptr noundef nonnull %94, ptr noundef nonnull %86) #11, !dbg !1502
  call void @ClipVtx_Set(ptr noundef nonnull %89, ptr noundef nonnull %73, ptr noundef nonnull %95, ptr noundef nonnull %87) #11, !dbg !1503
  %135 = load i8, ptr %90, align 4, !dbg !1504
  %136 = zext i8 %135 to i32, !dbg !1505
  %137 = load i8, ptr addrspace(271) %128, align 4, !dbg !1506
  %138 = zext i8 %137 to i64, !dbg !1507
  %139 = getelementptr inbounds nuw i64, ptr %91, i64 %138, !dbg !1507
  %140 = load i64, ptr %139, align 8, !dbg !1507
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %17, i32 noundef %136, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %140, float noundef 1.000000e+00) #11, !dbg !1508
    #dbg_value(i64 2, !1351, !DIExpression(), !1353)
  %141 = load i32, ptr %21, align 16, !dbg !1509
  %142 = and i32 %141, 32, !dbg !1511
  %143 = icmp eq i32 %142, 0, !dbg !1512
  br i1 %143, label %155, label %144, !dbg !1513

144:                                              ; preds = %123
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 48, !dbg !1514
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !1516
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %146) #11, !dbg !1517
  call void @Vec4_Copy(ptr noundef nonnull %85, ptr noundef %146) #11, !dbg !1518
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 48, !dbg !1519
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !1520
  call void @Vec4_Copy(ptr noundef nonnull %86, ptr noundef %148) #11, !dbg !1521
  call void @Vec4_Copy(ptr noundef nonnull %87, ptr noundef %148) #11, !dbg !1522
    #dbg_value(i64 0, !1351, !DIExpression(), !1353)
  call void @ClipVtx_Set(ptr noundef nonnull %17, ptr noundef nonnull %6, ptr noundef nonnull %14, ptr noundef nonnull %15) #11, !dbg !1523
  call void @ClipVtx_Set(ptr noundef nonnull %88, ptr noundef nonnull %68, ptr noundef nonnull %96, ptr noundef nonnull %85) #11, !dbg !1526
  call void @ClipVtx_Set(ptr noundef nonnull %89, ptr noundef nonnull %72, ptr noundef nonnull %97, ptr noundef nonnull %86) #11, !dbg !1527
  %149 = load i8, ptr %90, align 4, !dbg !1528
  %150 = zext i8 %149 to i32, !dbg !1529
  %151 = load i64, ptr %92, align 8, !dbg !1530
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %17, i32 noundef %150, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %151, float noundef 1.000000e+00) #11, !dbg !1531
    #dbg_value(i64 1, !1351, !DIExpression(), !1353)
  call void @ClipVtx_Set(ptr noundef nonnull %17, ptr noundef nonnull %68, ptr noundef nonnull %96, ptr noundef nonnull %85) #11, !dbg !1523
  call void @ClipVtx_Set(ptr noundef nonnull %88, ptr noundef nonnull %72, ptr noundef nonnull %97, ptr noundef nonnull %86) #11, !dbg !1526
  call void @ClipVtx_Set(ptr noundef nonnull %89, ptr noundef nonnull %73, ptr noundef nonnull %98, ptr noundef nonnull %87) #11, !dbg !1527
  %152 = load i8, ptr %90, align 4, !dbg !1528
  %153 = zext i8 %152 to i32, !dbg !1529
  %154 = load i64, ptr %92, align 8, !dbg !1530
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %17, i32 noundef %153, i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %154, float noundef 1.000000e+00) #11, !dbg !1531
    #dbg_value(i64 2, !1351, !DIExpression(), !1353)
  br label %155, !dbg !1532

155:                                              ; preds = %144, %123
  %156 = load ptr addrspace(271), ptr addrspace(271) %102, align 16, !dbg !1532
    #dbg_value(i32 0, !1348, !DIExpression(), !1353)
    #dbg_value(ptr addrspace(271) %156, !1349, !DIExpression(), !1353)
  %157 = icmp eq ptr addrspace(271) %156, null, !dbg !1533
  br i1 %157, label %158, label %99, !dbg !1534, !llvm.loop !1535

158:                                              ; preds = %99, %155, %63
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1538
  ret void, !dbg !1539
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !1540 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1541 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1542 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1543 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1547 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_DrawKind1(ptr noundef %0, ptr readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !1550 {
  %4 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1596
    #dbg_assign(i1 poison, !1555, !DIExpression(), !1596, ptr %4, !DIExpression(), !1597)
  %5 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1598
    #dbg_assign(i1 poison, !1557, !DIExpression(), !1598, ptr %5, !DIExpression(), !1597)
  %6 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1599
    #dbg_assign(i1 poison, !1558, !DIExpression(), !1599, ptr %6, !DIExpression(), !1597)
  %7 = alloca [2 x %struct.EftAcVec], align 16, !DIAssignID !1600
    #dbg_assign(i1 poison, !1559, !DIExpression(), !1600, ptr %7, !DIExpression(), !1597)
  %8 = alloca %struct.EftAcVec, align 16, !DIAssignID !1601
    #dbg_assign(i1 poison, !1561, !DIExpression(), !1601, ptr %8, !DIExpression(), !1597)
  %9 = alloca %struct.EftAcVec, align 16, !DIAssignID !1602
    #dbg_assign(i1 poison, !1562, !DIExpression(), !1602, ptr %9, !DIExpression(), !1597)
  %10 = alloca %struct.EftAcVec, align 16, !DIAssignID !1603
    #dbg_assign(i1 poison, !1563, !DIExpression(), !1603, ptr %10, !DIExpression(), !1597)
  %11 = alloca %struct.EftAcVec, align 16, !DIAssignID !1604
    #dbg_assign(i1 poison, !1564, !DIExpression(), !1604, ptr %11, !DIExpression(), !1597)
  %12 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1605
    #dbg_assign(i1 poison, !1565, !DIExpression(), !1605, ptr %12, !DIExpression(), !1597)
  %13 = alloca %struct.EftAcVec, align 16, !DIAssignID !1606
    #dbg_assign(i1 poison, !1566, !DIExpression(), !1606, ptr %13, !DIExpression(), !1597)
  %14 = alloca %struct.EftAcVec, align 16, !DIAssignID !1607
    #dbg_assign(i1 poison, !1568, !DIExpression(), !1607, ptr %14, !DIExpression(), !1597)
  %15 = alloca [4 x %struct.EftAcScr], align 16, !DIAssignID !1608
    #dbg_assign(i1 poison, !1570, !DIExpression(), !1608, ptr %15, !DIExpression(), !1597)
  %16 = alloca [9 x %struct.EftAcVert], align 16, !DIAssignID !1609
    #dbg_assign(i1 poison, !1579, !DIExpression(), !1609, ptr %16, !DIExpression(), !1597)
    #dbg_value(ptr %0, !1552, !DIExpression(), !1597)
    #dbg_value(ptr poison, !1553, !DIExpression(), !1597)
    #dbg_value(ptr %2, !1554, !DIExpression(), !1597)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1610
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftZap_Draw.uv, i64 64, i1 false), !dbg !1611, !DIAssignID !1612
    #dbg_assign(i1 poison, !1555, !DIExpression(), !1612, ptr %4, !DIExpression(), !1597)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1613
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftRibbon_DrawKind1.uvB, i64 64, i1 false), !dbg !1614, !DIAssignID !1615
    #dbg_assign(i1 poison, !1557, !DIExpression(), !1615, ptr %5, !DIExpression(), !1597)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1616
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1617
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1618
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !1619
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !1620
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !1621
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #12, !dbg !1622
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #12, !dbg !1623
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #12, !dbg !1624
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #12, !dbg !1625
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #12, !dbg !1626
    #dbg_value(i32 1, !1586, !DIExpression(), !1597)
    #dbg_value(i32 0, !1587, !DIExpression(), !1597)
    #dbg_value(float 1.000000e+00, !1589, !DIExpression(), !1597)
  %17 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1627
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 544, !dbg !1628
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1629
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %19) #11, !dbg !1630
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !1631
  %21 = load i32, ptr %20, align 4, !dbg !1631
  %22 = sitofp i32 %21 to float, !dbg !1632
  %23 = fdiv float -1.000000e+00, %22, !dbg !1633
    #dbg_value(float %23, !1591, !DIExpression(), !1597)
    #dbg_value(float poison, !1590, !DIExpression(), !1597)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1634
  %25 = load i32, ptr %24, align 16, !dbg !1634
  %26 = and i32 %25, 64, !dbg !1636
  %27 = icmp eq i32 %26, 0, !dbg !1637
    #dbg_value(i64 1, !1588, !DIExpression(), !1597)
  %28 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !1638
    #dbg_value(i64 2, !1588, !DIExpression(), !1597)
  %29 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !1638
    #dbg_value(i64 3, !1588, !DIExpression(), !1597)
  %30 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !1638
    #dbg_value(i64 0, !1588, !DIExpression(), !1597)
  %31 = select i1 %27, ptr %4, ptr %5, !dbg !1639
  call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef nonnull %31) #11, !dbg !1638
  %32 = select i1 %27, ptr %4, ptr %5, !dbg !1638
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 16, !dbg !1638
  call void @Vec4_Copy(ptr noundef nonnull %28, ptr noundef nonnull %33) #11, !dbg !1638
  %34 = select i1 %27, ptr %4, ptr %5, !dbg !1638
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 32, !dbg !1638
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %35) #11, !dbg !1638
  %36 = select i1 %27, ptr %4, ptr %5, !dbg !1638
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 48, !dbg !1638
  call void @Vec4_Copy(ptr noundef nonnull %30, ptr noundef nonnull %37) #11, !dbg !1638
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1639
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %38) #11, !dbg !1640
  %39 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1641
    #dbg_value(ptr addrspace(271) %39, !1583, !DIExpression(), !1597)
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 16, !dbg !1642
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !1643
  br i1 %41, label %114, label %42, !dbg !1644

42:                                               ; preds = %3
  %43 = fadd float %23, 1.000000e+00, !dbg !1645
    #dbg_value(float %43, !1590, !DIExpression(), !1597)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 260
  %45 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 28
  %48 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %50 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %51 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %52 = getelementptr inbounds nuw i8, ptr %6, i64 60
  %53 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %54 = getelementptr inbounds nuw i8, ptr %12, i64 32
  %55 = getelementptr inbounds nuw i8, ptr %12, i64 48
  %56 = getelementptr inbounds nuw i8, ptr %16, i64 48
  %57 = getelementptr inbounds nuw i8, ptr %16, i64 96
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 432
  br label %60, !dbg !1644

60:                                               ; preds = %42, %103
  %61 = phi ptr addrspace(271) [ %40, %42 ], [ %104, %103 ]
  %62 = phi i32 [ 1, %42 ], [ %105, %103 ]
  %63 = phi float [ %43, %42 ], [ %111, %103 ]
  %64 = phi float [ 1.000000e+00, %42 ], [ %106, %103 ]
  %65 = phi i32 [ 0, %42 ], [ %112, %103 ]
    #dbg_value(i32 %62, !1586, !DIExpression(), !1597)
    #dbg_value(float %63, !1590, !DIExpression(), !1597)
    #dbg_value(float %64, !1589, !DIExpression(), !1597)
    #dbg_value(i32 %65, !1587, !DIExpression(), !1597)
    #dbg_value(ptr addrspace(271) %61, !1585, !DIExpression(), !1597)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 64, !dbg !1646
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1646
  %68 = icmp eq ptr addrspace(271) %67, null, !dbg !1647
  br i1 %68, label %103, label %69, !dbg !1648

69:                                               ; preds = %60
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !1649
    #dbg_value(ptr addrspace(271) %70, !1592, !DIExpression(), !1650)
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1651
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !1652
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1653
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef %71, ptr noundef %73) #11, !dbg !1654
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef %73, ptr noundef nonnull %8) #11, !dbg !1655
  call void @Vec3_Cross(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %11) #11, !dbg !1656
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %9) #11, !dbg !1657
  %74 = load float, ptr %44, align 4, !dbg !1658
  call void @Vec4_Scale(ptr noundef nonnull %14, ptr noundef nonnull %9, float noundef %74) #11, !dbg !1659
  %75 = icmp eq i32 %62, 0, !dbg !1660
  br i1 %75, label %77, label %76, !dbg !1662

76:                                               ; preds = %69
  call void @Vec3_Add(ptr noundef nonnull %6, ptr noundef %73, ptr noundef nonnull %14) #11, !dbg !1663
    #dbg_value(i32 0, !1586, !DIExpression(), !1597)
  store float 1.000000e+00, ptr %45, align 4, !dbg !1665, !DIAssignID !1666
    #dbg_assign(float 1.000000e+00, !1558, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1666, ptr %45, !DIExpression(), !1597)
  call void @Vec3_Sub(ptr noundef nonnull %46, ptr noundef %73, ptr noundef nonnull %14) #11, !dbg !1667
  store float 1.000000e+00, ptr %47, align 4, !dbg !1668, !DIAssignID !1669
    #dbg_assign(float 1.000000e+00, !1558, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1669, ptr %47, !DIExpression(), !1597)
  br label %87, !dbg !1670

77:                                               ; preds = %69
  %78 = call float @Vec3_Dot(ptr noundef nonnull %9, ptr noundef nonnull %10) #11, !dbg !1671
  %79 = fcmp olt float %78, 0.000000e+00, !dbg !1674
  br i1 %79, label %80, label %81, !dbg !1675

80:                                               ; preds = %77
  call void @Vec3_Scale(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef -1.000000e+00) #11, !dbg !1676
  call void @Vec3_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef -1.000000e+00) #11, !dbg !1678
  br label %81, !dbg !1679

81:                                               ; preds = %80, %77
  %82 = call float @Vec3_Dot(ptr noundef nonnull %9, ptr noundef nonnull %10) #11, !dbg !1680
  %83 = fcmp olt float %82, 0x3FEA3D70A0000000, !dbg !1682
  br i1 %83, label %84, label %86, !dbg !1683

84:                                               ; preds = %81
  %85 = call float @Vec3_Dist(ptr noundef %73, ptr noundef %71) #11, !dbg !1684
  br label %86, !dbg !1686

86:                                               ; preds = %84, %81
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %7) #11, !dbg !1687
  call void @Vec4_Copy(ptr noundef nonnull %46, ptr noundef nonnull %48) #11, !dbg !1688
  br label %87

87:                                               ; preds = %86, %76
    #dbg_value(i32 0, !1586, !DIExpression(), !1597)
  call void @Vec3_Add(ptr noundef nonnull %49, ptr noundef %71, ptr noundef nonnull %14) #11, !dbg !1689
  store float 1.000000e+00, ptr %50, align 4, !dbg !1690, !DIAssignID !1691
    #dbg_assign(float 1.000000e+00, !1558, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1691, ptr %50, !DIExpression(), !1597)
  call void @Vec3_Sub(ptr noundef nonnull %51, ptr noundef %71, ptr noundef nonnull %14) #11, !dbg !1692
  store float 1.000000e+00, ptr %52, align 4, !dbg !1693, !DIAssignID !1694
    #dbg_assign(float 1.000000e+00, !1558, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1694, ptr %52, !DIExpression(), !1597)
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %49) #11, !dbg !1695
  call void @Vec4_Copy(ptr noundef nonnull %48, ptr noundef nonnull %51) #11, !dbg !1696
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %9) #11, !dbg !1697
  %88 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %15, ptr noundef nonnull %6, i32 noundef 4) #11, !dbg !1698
  store float %64, ptr %12, align 16, !dbg !1699, !DIAssignID !1700
    #dbg_assign(float %64, !1565, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1700, ptr %12, !DIExpression(), !1597)
  store float %64, ptr %53, align 16, !dbg !1701, !DIAssignID !1702
    #dbg_assign(float %64, !1565, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1702, ptr %53, !DIExpression(), !1597)
  store float %63, ptr %54, align 16, !dbg !1703, !DIAssignID !1704
    #dbg_assign(float %63, !1565, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1704, ptr %54, !DIExpression(), !1597)
  store float %63, ptr %55, align 16, !dbg !1705, !DIAssignID !1706
    #dbg_assign(float %63, !1565, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1706, ptr %55, !DIExpression(), !1597)
    #dbg_value(i32 0, !1588, !DIExpression(), !1597)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4
    #dbg_value(i64 0, !1588, !DIExpression(), !1597)
  call void @ClipVtx_Set(ptr noundef nonnull %16, ptr noundef nonnull %6, ptr noundef nonnull %12, ptr noundef nonnull %13) #11, !dbg !1707
  call void @ClipVtx_Set(ptr noundef nonnull %56, ptr noundef nonnull %46, ptr noundef nonnull %53, ptr noundef nonnull %13) #11, !dbg !1710
  call void @ClipVtx_Set(ptr noundef nonnull %57, ptr noundef nonnull %49, ptr noundef nonnull %54, ptr noundef nonnull %13) #11, !dbg !1711
  %90 = load i8, ptr %58, align 4, !dbg !1712
  %91 = zext i8 %90 to i32, !dbg !1713
  %92 = load i8, ptr addrspace(271) %89, align 4, !dbg !1714
  %93 = zext i8 %92 to i64, !dbg !1715
  %94 = getelementptr inbounds nuw i64, ptr %59, i64 %93, !dbg !1715
  %95 = load i64, ptr %94, align 8, !dbg !1715
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %16, i32 noundef %91, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %95, float noundef 1.000000e+00) #11, !dbg !1716
    #dbg_value(i64 1, !1588, !DIExpression(), !1597)
  call void @ClipVtx_Set(ptr noundef nonnull %16, ptr noundef nonnull %46, ptr noundef nonnull %53, ptr noundef nonnull %13) #11, !dbg !1707
  call void @ClipVtx_Set(ptr noundef nonnull %56, ptr noundef nonnull %49, ptr noundef nonnull %54, ptr noundef nonnull %13) #11, !dbg !1710
  call void @ClipVtx_Set(ptr noundef nonnull %57, ptr noundef nonnull %51, ptr noundef nonnull %55, ptr noundef nonnull %13) #11, !dbg !1711
  %96 = load i8, ptr %58, align 4, !dbg !1712
  %97 = zext i8 %96 to i32, !dbg !1713
  %98 = load i8, ptr addrspace(271) %89, align 4, !dbg !1714
  %99 = zext i8 %98 to i64, !dbg !1715
  %100 = getelementptr inbounds nuw i64, ptr %59, i64 %99, !dbg !1715
  %101 = load i64, ptr %100, align 8, !dbg !1715
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %16, i32 noundef %97, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %101, float noundef 1.000000e+00) #11, !dbg !1716
    #dbg_value(i64 2, !1588, !DIExpression(), !1597)
  %102 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1642
  br label %103, !dbg !1717

103:                                              ; preds = %87, %60
  %104 = phi ptr addrspace(271) [ null, %60 ], [ %102, %87 ], !dbg !1642
  %105 = phi i32 [ %62, %60 ], [ 0, %87 ], !dbg !1597
    #dbg_value(i32 %105, !1586, !DIExpression(), !1597)
  %106 = fadd float %23, %64, !dbg !1717
    #dbg_value(float %106, !1589, !DIExpression(), !1597)
  %107 = fadd float %23, %63, !dbg !1718
    #dbg_value(float %107, !1590, !DIExpression(), !1597)
  %108 = load i32, ptr %20, align 4, !dbg !1719
  %109 = add nsw i32 %108, -2, !dbg !1721
  %110 = icmp slt i32 %65, %109, !dbg !1722
  %111 = select i1 %110, float %107, float 0.000000e+00, !dbg !1723
    #dbg_value(float %111, !1590, !DIExpression(), !1597)
  %112 = add nuw nsw i32 %65, 1, !dbg !1724
    #dbg_value(ptr addrspace(271) %66, !1583, !DIExpression(), !1597)
    #dbg_value(i32 %112, !1587, !DIExpression(), !1597)
  %113 = icmp eq ptr addrspace(271) %104, null, !dbg !1725
  br i1 %113, label %114, label %60, !dbg !1726, !llvm.loop !1727

114:                                              ; preds = %103, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1730
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1730
  ret void, !dbg !1731
}

; Function Attrs: noimplicitfloat
declare !dbg !1732 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1733 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1736 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1737 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_DrawKind2(ptr noundef readonly captures(none) %0, ptr readnone captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !1741 {
  %4 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1771
    #dbg_assign(i1 poison, !1746, !DIExpression(), !1771, ptr %4, !DIExpression(), !1772)
  %5 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1773
    #dbg_assign(i1 poison, !1747, !DIExpression(), !1773, ptr %5, !DIExpression(), !1772)
  %6 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1774
    #dbg_assign(i1 poison, !1748, !DIExpression(), !1774, ptr %6, !DIExpression(), !1772)
  %7 = alloca %struct.EftAcVec, align 16, !DIAssignID !1775
    #dbg_assign(i1 poison, !1749, !DIExpression(), !1775, ptr %7, !DIExpression(), !1772)
  %8 = alloca %struct.EftAcVec, align 16, !DIAssignID !1776
    #dbg_assign(i1 poison, !1750, !DIExpression(), !1776, ptr %8, !DIExpression(), !1772)
  %9 = alloca %struct.EftAcVec, align 16, !DIAssignID !1777
    #dbg_assign(i1 poison, !1751, !DIExpression(), !1777, ptr %9, !DIExpression(), !1772)
  %10 = alloca %struct.EftAcVec, align 16, !DIAssignID !1778
    #dbg_assign(i1 poison, !1752, !DIExpression(), !1778, ptr %10, !DIExpression(), !1772)
  %11 = alloca %struct.EftAcVec, align 16, !DIAssignID !1779
    #dbg_assign(i1 poison, !1753, !DIExpression(), !1779, ptr %11, !DIExpression(), !1772)
  %12 = alloca %struct.EftAcVec, align 16, !DIAssignID !1780
    #dbg_assign(i1 poison, !1754, !DIExpression(), !1780, ptr %12, !DIExpression(), !1772)
  %13 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1781
    #dbg_assign(i1 poison, !1755, !DIExpression(), !1781, ptr %13, !DIExpression(), !1772)
  %14 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !1782
    #dbg_assign(i1 poison, !1756, !DIExpression(), !1782, ptr %14, !DIExpression(), !1772)
  %15 = alloca %struct.EftAcVec, align 16, !DIAssignID !1783
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1783, ptr %15, !DIExpression(), !1772)
  %16 = alloca %struct.EftAcVec, align 16, !DIAssignID !1784
    #dbg_assign(i1 poison, !1758, !DIExpression(), !1784, ptr %16, !DIExpression(), !1772)
  %17 = alloca %struct.EftAcVec, align 16, !DIAssignID !1785
    #dbg_assign(i1 poison, !1759, !DIExpression(), !1785, ptr %17, !DIExpression(), !1772)
  %18 = alloca [9 x %struct.EftAcVert], align 16, !DIAssignID !1786
    #dbg_assign(i1 poison, !1760, !DIExpression(), !1786, ptr %18, !DIExpression(), !1772)
    #dbg_value(ptr %0, !1743, !DIExpression(), !1772)
    #dbg_value(ptr poison, !1744, !DIExpression(), !1772)
    #dbg_value(ptr %2, !1745, !DIExpression(), !1772)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1787
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %4, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftRibbon_DrawKind2.uvA, i64 64, i1 false), !dbg !1788, !DIAssignID !1789
    #dbg_assign(i1 poison, !1746, !DIExpression(), !1789, ptr %4, !DIExpression(), !1772)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1790
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %5, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftRibbon_DrawKind2.uvB, i64 64, i1 false), !dbg !1791, !DIAssignID !1792
    #dbg_assign(i1 poison, !1747, !DIExpression(), !1792, ptr %5, !DIExpression(), !1772)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1793
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1794
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1795
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !1796
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !1797
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !1798
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #12, !dbg !1799
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #12, !dbg !1800
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #12, !dbg !1801
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #12, !dbg !1802
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #12, !dbg !1803
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #12, !dbg !1804
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %17, i8 0, i64 16, i1 false), !dbg !1805, !DIAssignID !1806
    #dbg_assign(i8 0, !1759, !DIExpression(), !1806, ptr %17, !DIExpression(), !1772)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #12, !dbg !1807
    #dbg_value(i32 1, !1764, !DIExpression(), !1772)
    #dbg_value(i32 0, !1766, !DIExpression(), !1772)
  %19 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1808
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 544, !dbg !1809
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1810
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %21) #11, !dbg !1811
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1812
  %23 = load i32, ptr %22, align 16, !dbg !1812
  %24 = and i32 %23, 64, !dbg !1814
  %25 = icmp eq i32 %24, 0, !dbg !1815
    #dbg_value(i64 1, !1767, !DIExpression(), !1772)
  %26 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !1816
    #dbg_value(i64 2, !1767, !DIExpression(), !1772)
  %27 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !1816
    #dbg_value(i64 3, !1767, !DIExpression(), !1772)
  %28 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !1816
    #dbg_value(i64 0, !1767, !DIExpression(), !1772)
  %29 = select i1 %25, ptr %4, ptr %5, !dbg !1817
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %29) #11, !dbg !1816
  %30 = select i1 %25, ptr %4, ptr %5, !dbg !1816
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16, !dbg !1816
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef nonnull %31) #11, !dbg !1816
  %32 = select i1 %25, ptr %4, ptr %5, !dbg !1816
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 32, !dbg !1816
  call void @Vec4_Copy(ptr noundef nonnull %27, ptr noundef nonnull %33) #11, !dbg !1816
  %34 = select i1 %25, ptr %4, ptr %5, !dbg !1816
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 48, !dbg !1816
  call void @Vec4_Copy(ptr noundef nonnull %28, ptr noundef nonnull %35) #11, !dbg !1816
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !1817
  %37 = load float, ptr %36, align 4, !dbg !1817
  %38 = fmul float %37, 9.500000e+00, !dbg !1818
    #dbg_value(float %38, !1768, !DIExpression(), !1772)
  %39 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1819
    #dbg_value(ptr addrspace(271) %39, !1761, !DIExpression(), !1772)
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 16, !dbg !1820
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !1821
  br i1 %41, label %148, label %42, !dbg !1822

42:                                               ; preds = %3
  %43 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %44 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %45 = getelementptr inbounds nuw i8, ptr %6, i64 28
  %46 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %47 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %48 = getelementptr inbounds nuw i8, ptr %16, i64 12
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 228
  %50 = getelementptr inbounds nuw i8, ptr %15, i64 12
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 456
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %54 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 60
  %57 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %58 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %59 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %60 = getelementptr inbounds nuw i8, ptr %18, i64 48
  %61 = getelementptr inbounds nuw i8, ptr %18, i64 96
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 432
  %63 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %64 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %65 = getelementptr inbounds nuw i8, ptr %13, i64 48
  br label %66, !dbg !1822

66:                                               ; preds = %42, %144
  %67 = phi ptr addrspace(271) [ %40, %42 ], [ %145, %144 ]
  %68 = phi i1 [ false, %42 ], [ true, %144 ]
  %69 = phi i32 [ 0, %42 ], [ %146, %144 ]
    #dbg_value(i32 poison, !1764, !DIExpression(), !1772)
    #dbg_value(i32 %69, !1766, !DIExpression(), !1772)
    #dbg_value(ptr addrspace(271) %67, !1762, !DIExpression(), !1772)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 64, !dbg !1823
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !1825
    #dbg_value(ptr addrspace(271) %71, !1763, !DIExpression(), !1772)
  %72 = icmp eq ptr addrspace(271) %71, null, !dbg !1826
  br i1 %72, label %148, label %73, !dbg !1828

73:                                               ; preds = %66
    #dbg_value(i32 0, !1765, !DIExpression(), !1772)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 16, !dbg !1829
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1831
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !1832
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1833
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef %75, ptr noundef %77) #11, !dbg !1834
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef %77, ptr noundef nonnull %9) #11, !dbg !1835
  call void @Vec3_Cross(ptr noundef nonnull %10, ptr noundef nonnull %10, ptr noundef nonnull %12) #11, !dbg !1836
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef nonnull %10) #11, !dbg !1837
  %78 = load float, ptr %36, align 4, !dbg !1838
  call void @Vec3_Scale(ptr noundef nonnull %17, ptr noundef nonnull %10, float noundef %78) #11, !dbg !1839
  br i1 %68, label %80, label %79, !dbg !1840

79:                                               ; preds = %73
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef %77, ptr noundef nonnull %17) #11, !dbg !1842
  store float 1.000000e+00, ptr %43, align 4, !dbg !1844, !DIAssignID !1845
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1845, ptr %43, !DIExpression(), !1772)
  call void @Vec3_Add(ptr noundef nonnull %44, ptr noundef %77, ptr noundef nonnull %17) #11, !dbg !1846
  store float 1.000000e+00, ptr %45, align 4, !dbg !1847, !DIAssignID !1848
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1848, ptr %45, !DIExpression(), !1772)
    #dbg_value(i32 poison, !1765, !DIExpression(), !1772)
    #dbg_value(i32 0, !1764, !DIExpression(), !1772)
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1849, ptr %54, !DIExpression(), !1772)
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1850, ptr %56, !DIExpression(), !1772)
  br label %126, !dbg !1851

80:                                               ; preds = %73
  %81 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %11) #11, !dbg !1853
  %82 = fcmp olt float %81, 0.000000e+00, !dbg !1856
  br i1 %82, label %83, label %84, !dbg !1857

83:                                               ; preds = %80
  call void @Vec3_Scale(ptr noundef nonnull %17, ptr noundef nonnull %17, float noundef -1.000000e+00) #11, !dbg !1858
  call void @Vec3_Scale(ptr noundef nonnull %10, ptr noundef nonnull %10, float noundef -1.000000e+00) #11, !dbg !1860
  br label %84, !dbg !1861

84:                                               ; preds = %83, %80
  %85 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %11) #11, !dbg !1862
  %86 = fcmp olt float %85, 0x3FEA3D70A0000000, !dbg !1864
  br i1 %86, label %87, label %125, !dbg !1865

87:                                               ; preds = %84
  %88 = call float @Vec3_Dist(ptr noundef %77, ptr noundef %75) #11, !dbg !1866
  %89 = fcmp ogt float %88, 0x3FE9999980000000, !dbg !1867
  br i1 %89, label %90, label %125, !dbg !1868

90:                                               ; preds = %87
    #dbg_value(i32 1, !1765, !DIExpression(), !1772)
  %91 = load float, ptr addrspace(271) %76, align 4, !dbg !1869
  %92 = load float, ptr addrspace(271) %74, align 4, !dbg !1871
  %93 = fadd float %91, %92, !dbg !1872
  %94 = fmul float %93, 5.000000e-01, !dbg !1873
  store float %94, ptr %16, align 16, !dbg !1874, !DIAssignID !1875
    #dbg_assign(float %94, !1758, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1875, ptr %16, !DIExpression(), !1772)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 20, !dbg !1876
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !1876
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 20, !dbg !1877
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !1877
  %99 = fadd float %96, %98, !dbg !1878
  %100 = fmul float %99, 5.000000e-01, !dbg !1879
  store float %100, ptr %46, align 4, !dbg !1880, !DIAssignID !1881
    #dbg_assign(float %100, !1758, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1881, ptr %46, !DIExpression(), !1772)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 24, !dbg !1882
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !1882
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 24, !dbg !1883
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !1883
  %105 = fadd float %102, %104, !dbg !1884
  %106 = fmul float %105, 5.000000e-01, !dbg !1885
  store float %106, ptr %47, align 8, !dbg !1886, !DIAssignID !1887
    #dbg_assign(float %106, !1758, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1887, ptr %47, !DIExpression(), !1772)
  store float 1.000000e+00, ptr %48, align 4, !dbg !1888, !DIAssignID !1889
    #dbg_assign(float 1.000000e+00, !1758, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1889, ptr %48, !DIExpression(), !1772)
  %107 = load i32, ptr %49, align 4, !dbg !1890
  %108 = sdiv i32 %69, %107, !dbg !1891
  %109 = sitofp i32 %108 to float, !dbg !1892
    #dbg_value(float %109, !1770, !DIExpression(), !1772)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 32, !dbg !1893
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1894
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %111) #11, !dbg !1895
  %112 = fsub float 1.000000e+00, %109, !dbg !1896
    #dbg_value(float %112, !1770, !DIExpression(), !1772)
  %113 = fmul float %38, %112, !dbg !1897
    #dbg_value(float %113, !1769, !DIExpression(), !1772)
  %114 = load float, ptr %50, align 4, !dbg !1898
  %115 = fmul float %114, %112, !dbg !1899
  store float %115, ptr %50, align 4, !dbg !1900, !DIAssignID !1901
    #dbg_assign(float %115, !1757, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1901, ptr %50, !DIExpression(), !1772)
  %116 = load i8, ptr %51, align 4, !dbg !1902
  %117 = zext i8 %116 to i32, !dbg !1903
  %118 = load i64, ptr %52, align 8, !dbg !1904
  call void @EftGfx_DrawSprite(ptr noundef %77, ptr noundef nonnull %15, float noundef %113, float noundef %113, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, i32 noundef %117, i32 noundef 0, i64 noundef %118) #11, !dbg !1905
  %119 = load i8, ptr %51, align 4, !dbg !1906
  %120 = zext i8 %119 to i32, !dbg !1907
  %121 = load i64, ptr %52, align 8, !dbg !1908
  call void @EftGfx_DrawSprite(ptr noundef nonnull %16, ptr noundef nonnull %15, float noundef %113, float noundef %113, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, i32 noundef %120, i32 noundef 0, i64 noundef %121) #11, !dbg !1909
  %122 = load i8, ptr %51, align 4, !dbg !1910
  %123 = zext i8 %122 to i32, !dbg !1911
  %124 = load i64, ptr %52, align 8, !dbg !1912
  call void @EftGfx_DrawSprite(ptr noundef %75, ptr noundef nonnull %15, float noundef %113, float noundef %113, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, i32 noundef %123, i32 noundef 0, i64 noundef %124) #11, !dbg !1913
    #dbg_value(i32 poison, !1765, !DIExpression(), !1772)
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %7) #11, !dbg !1914
  call void @Vec4_Copy(ptr noundef nonnull %44, ptr noundef nonnull %8) #11, !dbg !1915
  call void @Vec3_Sub(ptr noundef nonnull %53, ptr noundef %75, ptr noundef nonnull %17) #11, !dbg !1916
    #dbg_value(i32 0, !1764, !DIExpression(), !1772)
  store float 1.000000e+00, ptr %54, align 4, !dbg !1917, !DIAssignID !1849
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1849, ptr %54, !DIExpression(), !1772)
  call void @Vec3_Add(ptr noundef nonnull %55, ptr noundef %75, ptr noundef nonnull %17) #11, !dbg !1918
  store float 1.000000e+00, ptr %56, align 4, !dbg !1919, !DIAssignID !1850
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1850, ptr %56, !DIExpression(), !1772)
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %53) #11, !dbg !1920
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %55) #11, !dbg !1921
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef nonnull %10) #11, !dbg !1922
  br label %144, !dbg !1851

125:                                              ; preds = %87, %84
    #dbg_value(i32 poison, !1765, !DIExpression(), !1772)
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %7) #11, !dbg !1914
  call void @Vec4_Copy(ptr noundef nonnull %44, ptr noundef nonnull %8) #11, !dbg !1915
    #dbg_value(i32 0, !1764, !DIExpression(), !1772)
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1849, ptr %54, !DIExpression(), !1772)
    #dbg_assign(float 1.000000e+00, !1748, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1850, ptr %56, !DIExpression(), !1772)
  br label %126, !dbg !1851

126:                                              ; preds = %125, %79
  call void @Vec3_Sub(ptr noundef nonnull %53, ptr noundef %75, ptr noundef nonnull %17) #11, !dbg !1916
  store float 1.000000e+00, ptr %54, align 4, !dbg !1923, !DIAssignID !1849
  call void @Vec3_Add(ptr noundef nonnull %55, ptr noundef %75, ptr noundef nonnull %17) #11, !dbg !1918
  store float 1.000000e+00, ptr %56, align 4, !dbg !1924, !DIAssignID !1850
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %53) #11, !dbg !1920
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %55) #11, !dbg !1921
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef nonnull %10) #11, !dbg !1922
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 32, !dbg !1925
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1927
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %128) #11, !dbg !1928
  call void @Vec4_Copy(ptr noundef nonnull %57, ptr noundef %128) #11, !dbg !1929
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 32, !dbg !1930
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !1931
  call void @Vec4_Copy(ptr noundef nonnull %58, ptr noundef %130) #11, !dbg !1932
  call void @Vec4_Copy(ptr noundef nonnull %59, ptr noundef %130) #11, !dbg !1933
    #dbg_value(i32 0, !1767, !DIExpression(), !1772)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4
    #dbg_value(i64 0, !1767, !DIExpression(), !1772)
  call void @ClipVtx_Set(ptr noundef nonnull %18, ptr noundef nonnull %6, ptr noundef nonnull %13, ptr noundef nonnull %14) #11, !dbg !1934
  call void @ClipVtx_Set(ptr noundef nonnull %60, ptr noundef nonnull %44, ptr noundef nonnull %63, ptr noundef nonnull %57) #11, !dbg !1937
  call void @ClipVtx_Set(ptr noundef nonnull %61, ptr noundef nonnull %53, ptr noundef nonnull %64, ptr noundef nonnull %58) #11, !dbg !1938
  %132 = load i8, ptr %51, align 4, !dbg !1939
  %133 = zext i8 %132 to i32, !dbg !1940
  %134 = load i8, ptr addrspace(271) %131, align 4, !dbg !1941
  %135 = zext i8 %134 to i64, !dbg !1942
  %136 = getelementptr inbounds nuw i64, ptr %62, i64 %135, !dbg !1942
  %137 = load i64, ptr %136, align 8, !dbg !1942
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %18, i32 noundef %133, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %137, float noundef 1.000000e+00) #11, !dbg !1943
    #dbg_value(i64 1, !1767, !DIExpression(), !1772)
  call void @ClipVtx_Set(ptr noundef nonnull %18, ptr noundef nonnull %44, ptr noundef nonnull %63, ptr noundef nonnull %57) #11, !dbg !1934
  call void @ClipVtx_Set(ptr noundef nonnull %60, ptr noundef nonnull %53, ptr noundef nonnull %64, ptr noundef nonnull %58) #11, !dbg !1937
  call void @ClipVtx_Set(ptr noundef nonnull %61, ptr noundef nonnull %55, ptr noundef nonnull %65, ptr noundef nonnull %59) #11, !dbg !1938
  %138 = load i8, ptr %51, align 4, !dbg !1939
  %139 = zext i8 %138 to i32, !dbg !1940
  %140 = load i8, ptr addrspace(271) %131, align 4, !dbg !1941
  %141 = zext i8 %140 to i64, !dbg !1942
  %142 = getelementptr inbounds nuw i64, ptr %62, i64 %141, !dbg !1942
  %143 = load i64, ptr %142, align 8, !dbg !1942
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %18, i32 noundef %139, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i64 noundef %143, float noundef 1.000000e+00) #11, !dbg !1943
    #dbg_value(i64 2, !1767, !DIExpression(), !1772)
  br label %144, !dbg !1944

144:                                              ; preds = %90, %126
  %145 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !1820
    #dbg_value(i32 0, !1764, !DIExpression(), !1772)
  %146 = add nuw nsw i32 %69, 1, !dbg !1944
    #dbg_value(ptr addrspace(271) %70, !1761, !DIExpression(), !1772)
    #dbg_value(i32 %146, !1766, !DIExpression(), !1772)
  %147 = icmp eq ptr addrspace(271) %145, null, !dbg !1945
  br i1 %147, label %148, label %66, !dbg !1946, !llvm.loop !1947

148:                                              ; preds = %66, %144, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1950
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1950
  ret void, !dbg !1951
}

; Function Attrs: noimplicitfloat
declare !dbg !1952 dso_local void @EftGfx_DrawSprite(ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1955 {
    #dbg_value(ptr %0, !1972, !DIExpression(), !1978)
    #dbg_value(ptr %1, !1973, !DIExpression(), !1978)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1979
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1980
    #dbg_value(ptr addrspace(271) %4, !1974, !DIExpression(), !1978)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1981
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !1982
    #dbg_value(ptr addrspace(271) %6, !1975, !DIExpression(), !1978)
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1983
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 480) #11, !dbg !1984
    #dbg_value(ptr addrspace(271) %4, !1976, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !1978)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1985
  %p32fix.71 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %p32fix.71, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !1986
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !1987
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !1988
  %12 = or i32 %11, 1, !dbg !1989
  store i32 %12, ptr addrspace(271) %10, align 16, !dbg !1990
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5, !dbg !1991
  %14 = load i8, ptr addrspace(271) %13, align 1, !dbg !1992
  %15 = zext i8 %14 to i32, !dbg !1993
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !1994
  store i32 %15, ptr addrspace(271) %16, align 4, !dbg !1995
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1996
  %18 = load i32, ptr %17, align 8, !dbg !1997
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !1998
  store i32 %18, ptr addrspace(271) %19, align 8, !dbg !1999
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2000
  %21 = load float, ptr %20, align 4, !dbg !2000
  %22 = fcmp ugt float %21, 0.000000e+00, !dbg !2002
  br i1 %22, label %25, label %23, !dbg !2003

23:                                               ; preds = %2
  %24 = or i32 %11, 17, !dbg !2004
  store i32 %24, ptr addrspace(271) %10, align 16, !dbg !2006
  br label %28, !dbg !2007

25:                                               ; preds = %2
  %26 = fmul float %21, 3.000000e+01, !dbg !2008
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !2010
  store float %26, ptr addrspace(271) %27, align 8, !dbg !2011
  br label %28

28:                                               ; preds = %25, %23
  %29 = load i32, ptr addrspace(271) %6, align 4, !dbg !2012
  %30 = and i32 %29, 1, !dbg !2014
  %31 = icmp eq i32 %30, 0, !dbg !2015
  br i1 %31, label %41, label %32, !dbg !2016

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2017
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !2017
  %35 = fmul float %34, 3.000000e+01, !dbg !2019
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !2020
  store float %35, ptr addrspace(271) %36, align 4, !dbg !2021
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !2022
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !2022
  %39 = fmul float %35, %38, !dbg !2023
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !2024
  store float %39, ptr addrspace(271) %40, align 16, !dbg !2025
  br label %41, !dbg !2026

41:                                               ; preds = %28, %32
  %42 = phi i32 [ 0, %32 ], [ 2, %28 ]
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2027
    #dbg_value(ptr addrspace(271) %43, !1976, !DIExpression(), !1978)
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2028
  %45 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2028
  tail call void @EftRibbon_LoadKey(ptr noundef %44, ptr noundef %45, i32 noundef %42) #11, !dbg !2028
  tail call void @EftRibbon_InitNodes(ptr noundef %7, ptr noundef nonnull %1) #11, !dbg !2029
  ret void, !dbg !2030
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftRibbon_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !2031 {
    #dbg_value(ptr %0, !2035, !DIExpression(), !2037)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2038
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2039
    #dbg_value(ptr addrspace(271) %3, !2036, !DIExpression(), !2037)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !2040
  store i32 0, ptr addrspace(271) %4, align 16, !dbg !2041
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2042
    #dbg_value(ptr %5, !496, !DIExpression(), !2043)
  %6 = load ptr addrspace(271), ptr %5, align 16, !dbg !2045
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2046
  br i1 %7, label %13, label %8, !dbg !2047

8:                                                ; preds = %1, %8
  %9 = phi ptr addrspace(271) [ %11, %8 ], [ %6, %1 ], !dbg !2048
    #dbg_value(ptr addrspace(271) %9, !497, !DIExpression(), !2043)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !2049
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !2050
    #dbg_value(ptr addrspace(271) %11, !498, !DIExpression(), !2043)
  store i32 0, ptr addrspace(271) %9, align 16, !dbg !2051
    #dbg_value(ptr addrspace(271) %11, !497, !DIExpression(), !2043)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2052
  br i1 %12, label %13, label %8, !dbg !2053, !llvm.loop !2054

13:                                               ; preds = %8, %1
  store ptr addrspace(271) null, ptr %5, align 16, !dbg !2057
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2058
  store ptr addrspace(271) null, ptr %14, align 4, !dbg !2059
  ret void, !dbg !2060
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_Update(ptr noundef %0) #0 !dbg !2061 {
  %2 = alloca %union.EftRbnVec, align 16, !DIAssignID !2073
    #dbg_assign(i1 poison, !1229, !DIExpression(), !2073, ptr %2, !DIExpression(), !2074)
  %3 = alloca %union.EftRbnVec, align 16, !DIAssignID !2083
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2084
    #dbg_assign(i1 poison, !2069, !DIExpression(), !2084, ptr %4, !DIExpression(), !2085)
    #dbg_value(ptr %0, !2063, !DIExpression(), !2085)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2086
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2087
    #dbg_value(ptr addrspace(271) %6, !2064, !DIExpression(), !2085)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2088
    #dbg_value(ptr addrspace(271) %7, !2065, !DIExpression(), !2085)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !2089
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !2090
    #dbg_value(ptr addrspace(271) %9, !2067, !DIExpression(), !2085)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2091
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !2092
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2092
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !2093
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2093
  %14 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %11, i32 noundef %13) #11, !dbg !2094
  %15 = icmp eq i32 %14, 0, !dbg !2095
  br i1 %15, label %19, label %16, !dbg !2096

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208
  %18 = load i32, ptr addrspace(271) %17, align 16, !dbg !2097
  br label %334, !dbg !2096

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 236, !dbg !2099
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2099
  %22 = fcmp ugt float %21, 0.000000e+00, !dbg !2100
  br i1 %22, label %309, label %23, !dbg !2101

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !2102
    #dbg_value(ptr addrspace(271) %24, !2068, !DIExpression(), !2085)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 124, !dbg !2103
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !2104
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 260, !dbg !2105
  store float %26, ptr addrspace(271) %27, align 4, !dbg !2106
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 140, !dbg !2107
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2108
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288, !dbg !2109
  store float %29, ptr addrspace(271) %30, align 16, !dbg !2110
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !2111
  %32 = load float, ptr addrspace(271) %31, align 16, !dbg !2112
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 292, !dbg !2113
  store float %32, ptr addrspace(271) %33, align 4, !dbg !2114
  %34 = load i32, ptr addrspace(271) %9, align 4, !dbg !2115
  %35 = and i32 %34, 8, !dbg !2117
  %36 = icmp eq i32 %35, 0, !dbg !2118
  br i1 %36, label %69, label %37, !dbg !2119

37:                                               ; preds = %23
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 136, !dbg !2120
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !2120
  %40 = fcmp ogt float %39, 0.000000e+00, !dbg !2121
  br i1 %40, label %41, label %69, !dbg !2122

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !2123
  %43 = load float, ptr addrspace(271) %42, align 8, !dbg !2123
  %44 = fdiv float %43, %39, !dbg !2125
    #dbg_value(float %44, !2071, !DIExpression(), !2085)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !2126
  %46 = load float, ptr addrspace(271) %45, align 8, !dbg !2126
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !2127
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2127
  %49 = fmul float %44, %48, !dbg !2128
  %50 = fadd float %46, %49, !dbg !2129
    #dbg_value(float %50, !2072, !DIExpression(), !2085)
  %51 = fmul float %26, %50, !dbg !2130
  %52 = fmul float %29, %50, !dbg !2131
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208, !dbg !2132
  %54 = load i32, ptr addrspace(271) %53, align 16, !dbg !2132
  %55 = and i32 %54, 512, !dbg !2134
  %56 = icmp eq i32 %55, 0, !dbg !2135
  br i1 %56, label %57, label %62, !dbg !2136

57:                                               ; preds = %41
  %58 = fadd float %43, 1.000000e+00, !dbg !2137
  store float %58, ptr addrspace(271) %42, align 8, !dbg !2139
  %59 = fcmp ugt float %39, %58, !dbg !2140
  br i1 %59, label %69, label %60, !dbg !2142

60:                                               ; preds = %57
  store float %39, ptr addrspace(271) %42, align 8, !dbg !2143
  %61 = or disjoint i32 %54, 512, !dbg !2145
  br label %67, !dbg !2146

62:                                               ; preds = %41
  %63 = fadd float %43, -1.000000e+00, !dbg !2147
  store float %63, ptr addrspace(271) %42, align 8, !dbg !2149
  %64 = fcmp ugt float %63, 0.000000e+00, !dbg !2150
  br i1 %64, label %69, label %65, !dbg !2152

65:                                               ; preds = %62
  store float 0.000000e+00, ptr addrspace(271) %42, align 8, !dbg !2153
  %66 = and i32 %54, -513, !dbg !2155
  br label %67, !dbg !2156

67:                                               ; preds = %65, %60
  %68 = phi i32 [ %61, %60 ], [ %66, %65 ]
  store i32 %68, ptr addrspace(271) %53, align 16, !dbg !2157
  br label %69, !dbg !2158

69:                                               ; preds = %67, %57, %62, %37, %23
  %70 = phi float [ %29, %37 ], [ %52, %57 ], [ %29, %23 ], [ %52, %62 ], [ %52, %67 ], !dbg !2159
  %71 = phi float [ %26, %37 ], [ %51, %57 ], [ %26, %23 ], [ %51, %62 ], [ %51, %67 ], !dbg !2160
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !2158
  %73 = load float, ptr addrspace(271) %72, align 16, !dbg !2158
  %74 = fmul float %73, %71, !dbg !2161
  store float %74, ptr addrspace(271) %27, align 4, !dbg !2162
  %75 = fmul float %73, %70, !dbg !2163
  store float %75, ptr addrspace(271) %30, align 16, !dbg !2164
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208, !dbg !2165
  %77 = load i32, ptr addrspace(271) %76, align 16, !dbg !2165
  %78 = and i32 %77, 128, !dbg !2167
  %79 = icmp eq i32 %78, 0, !dbg !2168
  br i1 %79, label %80, label %93, !dbg !2169

80:                                               ; preds = %69
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 272, !dbg !2170
  %82 = load float, ptr addrspace(271) %81, align 16, !dbg !2170
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 280, !dbg !2172
  %84 = load float, ptr addrspace(271) %83, align 8, !dbg !2172
    #dbg_value(float poison, !2071, !DIExpression(), !2085)
  %85 = fadd float %82, 1.000000e+00, !dbg !2173
  store float %85, ptr addrspace(271) %81, align 16, !dbg !2174
  %86 = fcmp ugt float %84, %85, !dbg !2175
  br i1 %86, label %89, label %87, !dbg !2177

87:                                               ; preds = %80
  %88 = or disjoint i32 %77, 128, !dbg !2178
  store i32 %88, ptr addrspace(271) %76, align 16, !dbg !2180
  br label %93, !dbg !2181

89:                                               ; preds = %80
  %90 = fdiv float %82, %84, !dbg !2182
    #dbg_value(float %90, !2071, !DIExpression(), !2085)
  %91 = fmul float %74, %90, !dbg !2183
  store float %91, ptr addrspace(271) %27, align 4, !dbg !2185
  %92 = fmul float %75, %90, !dbg !2186
  store float %92, ptr addrspace(271) %30, align 16, !dbg !2187
  br label %93

93:                                               ; preds = %87, %89, %69
  %94 = phi float [ %75, %87 ], [ %92, %89 ], [ %75, %69 ]
  %95 = phi float [ %74, %87 ], [ %91, %89 ], [ %74, %69 ]
  %96 = phi i32 [ %88, %87 ], [ %77, %89 ], [ %77, %69 ], !dbg !2188
  %97 = and i32 %96, 2, !dbg !2190
  %98 = icmp eq i32 %97, 0, !dbg !2191
  br i1 %98, label %119, label %99, !dbg !2192

99:                                               ; preds = %93
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !2193
  %101 = load float, ptr addrspace(271) %100, align 16, !dbg !2193
  %102 = fcmp ugt float %101, 0.000000e+00, !dbg !2196
  br i1 %102, label %119, label %103, !dbg !2197

103:                                              ; preds = %99
  %104 = and i32 %96, 256, !dbg !2198
  %105 = icmp eq i32 %104, 0, !dbg !2201
  br i1 %105, label %106, label %118, !dbg !2202

106:                                              ; preds = %103
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 276, !dbg !2203
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2203
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 284, !dbg !2205
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !2205
  %111 = fdiv float %108, %110, !dbg !2206
    #dbg_value(float %111, !2071, !DIExpression(), !2085)
  %112 = fadd float %108, -1.000000e+00, !dbg !2207
  store float %112, ptr addrspace(271) %107, align 4, !dbg !2208
  %113 = fmul float %111, %95, !dbg !2209
  store float %113, ptr addrspace(271) %27, align 4, !dbg !2210
  %114 = fmul float %111, %94, !dbg !2211
  store float %114, ptr addrspace(271) %30, align 16, !dbg !2212
  %115 = fcmp ugt float %112, 0.000000e+00, !dbg !2213
  br i1 %115, label %119, label %116, !dbg !2215

116:                                              ; preds = %106
  %117 = or disjoint i32 %96, 256, !dbg !2216
  store i32 %117, ptr addrspace(271) %76, align 16, !dbg !2218
  br label %118, !dbg !2219

118:                                              ; preds = %103, %116
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !2220
  store float 0.000000e+00, ptr addrspace(271) %30, align 16, !dbg !2220
  br label %119, !dbg !2221

119:                                              ; preds = %118, %99, %106, %93
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 176, !dbg !2221
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !2222
  %122 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2223
  tail call void @Vec4_Copy(ptr noundef %121, ptr noundef %122) #11, !dbg !2224
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !2225
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !2226
  tail call void @Vec4_Copy(ptr noundef %124, ptr noundef %122) #11, !dbg !2227
  %125 = load i32, ptr addrspace(271) %9, align 4, !dbg !2228
  %126 = and i32 %125, 16, !dbg !2230
  %127 = icmp eq i32 %126, 0, !dbg !2231
  br i1 %127, label %128, label %130, !dbg !2232

128:                                              ; preds = %119
  %129 = load i32, ptr addrspace(271) %76, align 16, !dbg !2233
  br label %185, !dbg !2232

130:                                              ; preds = %119
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 120, !dbg !2235
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !2235
  %133 = fcmp ogt float %132, 0.000000e+00, !dbg !2236
  %134 = load i32, ptr addrspace(271) %76, align 16, !dbg !2233
  br i1 %133, label %135, label %185, !dbg !2237

135:                                              ; preds = %130
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 268, !dbg !2238
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !2238
  %138 = fdiv float %137, %132, !dbg !2240
    #dbg_value(float %138, !2071, !DIExpression(), !2085)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !2241
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !2242
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 108, !dbg !2243
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !2244
  %143 = fmul float %138, %142, !dbg !2245
  %144 = fadd float %140, %143, !dbg !2246
    #dbg_value(float %144, !2072, !DIExpression(), !2085)
  %145 = load float, ptr addrspace(271) %120, align 16, !dbg !2247
  %146 = fmul float %145, %144, !dbg !2248
  store float %146, ptr addrspace(271) %120, align 16, !dbg !2249
  %147 = load float, ptr addrspace(271) %123, align 16, !dbg !2250
  %148 = fmul float %144, %147, !dbg !2251
  store float %148, ptr addrspace(271) %123, align 16, !dbg !2252
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !2253
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !2253
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !2254
  %152 = load float, ptr addrspace(271) %151, align 16, !dbg !2254
  %153 = fmul float %138, %152, !dbg !2255
  %154 = fadd float %150, %153, !dbg !2256
    #dbg_value(float %154, !2072, !DIExpression(), !2085)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 180, !dbg !2257
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !2258
  %157 = fmul float %156, %154, !dbg !2259
  store float %157, ptr addrspace(271) %155, align 4, !dbg !2260
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 196, !dbg !2261
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !2262
  %160 = fmul float %154, %159, !dbg !2263
  store float %160, ptr addrspace(271) %158, align 4, !dbg !2264
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !2265
  %162 = load float, ptr addrspace(271) %161, align 8, !dbg !2265
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !2266
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !2266
  %165 = fmul float %138, %164, !dbg !2267
  %166 = fadd float %162, %165, !dbg !2268
    #dbg_value(float %166, !2072, !DIExpression(), !2085)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 184, !dbg !2269
  %168 = load float, ptr addrspace(271) %167, align 8, !dbg !2270
  %169 = fmul float %168, %166, !dbg !2271
  store float %169, ptr addrspace(271) %167, align 8, !dbg !2272
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !2273
  %171 = load float, ptr addrspace(271) %170, align 8, !dbg !2274
  %172 = fmul float %166, %171, !dbg !2275
  store float %172, ptr addrspace(271) %170, align 8, !dbg !2276
  %173 = and i32 %134, 1024, !dbg !2277
  %174 = icmp eq i32 %173, 0, !dbg !2279
  br i1 %174, label %175, label %180, !dbg !2280

175:                                              ; preds = %135
  %176 = fadd float %137, 1.000000e+00, !dbg !2281
  store float %176, ptr addrspace(271) %136, align 4, !dbg !2283
  %177 = fcmp ugt float %132, %176, !dbg !2284
  br i1 %177, label %185, label %178, !dbg !2286

178:                                              ; preds = %175
  store float %132, ptr addrspace(271) %136, align 4, !dbg !2287
  %179 = or disjoint i32 %134, 1024, !dbg !2289
  store i32 %179, ptr addrspace(271) %76, align 16, !dbg !2290
  br label %185, !dbg !2291

180:                                              ; preds = %135
  %181 = fadd float %137, -1.000000e+00, !dbg !2292
  store float %181, ptr addrspace(271) %136, align 4, !dbg !2294
  %182 = fcmp ugt float %181, 0.000000e+00, !dbg !2295
  br i1 %182, label %185, label %183, !dbg !2297

183:                                              ; preds = %180
  store float 0.000000e+00, ptr addrspace(271) %136, align 4, !dbg !2298
  %184 = and i32 %134, -1025, !dbg !2300
  store i32 %184, ptr addrspace(271) %76, align 16, !dbg !2301
  br label %185, !dbg !2302

185:                                              ; preds = %128, %178, %175, %183, %180, %130
  %186 = phi i32 [ %129, %128 ], [ %179, %178 ], [ %134, %175 ], [ %184, %183 ], [ %134, %180 ], [ %134, %130 ], !dbg !2233
  %187 = and i32 %186, 32, !dbg !2303
  %188 = icmp eq i32 %187, 0, !dbg !2304
  br i1 %188, label %200, label %189, !dbg !2305

189:                                              ; preds = %185
  %190 = load float, ptr addrspace(271) %33, align 4, !dbg !2306
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 296, !dbg !2308
  %192 = load float, ptr addrspace(271) %191, align 8, !dbg !2309
  %193 = fadd float %190, %192, !dbg !2310
  store float %193, ptr addrspace(271) %191, align 8, !dbg !2311
  %194 = fcmp ult float %193, 1.000000e+00, !dbg !2312
  br i1 %194, label %195, label %197, !dbg !2314

195:                                              ; preds = %189
  %196 = fcmp ugt float %193, -1.000000e+00, !dbg !2315
  br i1 %196, label %200, label %197, !dbg !2317

197:                                              ; preds = %195, %189
  %198 = phi float [ -1.000000e+00, %189 ], [ 1.000000e+00, %195 ]
  %199 = fadd float %193, %198, !dbg !2318
  store float %199, ptr addrspace(271) %191, align 8, !dbg !2318
  br label %200, !dbg !2319

200:                                              ; preds = %197, %195, %185
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 188, !dbg !2319
  %202 = load float, ptr addrspace(271) %201, align 4, !dbg !2319
  %203 = fcmp ugt float %202, 0.000000e+00, !dbg !2321
  br i1 %203, label %204, label %207, !dbg !2322

204:                                              ; preds = %200
  %205 = load float, ptr addrspace(271) %27, align 4, !dbg !2323
  %206 = fcmp ugt float %205, 0.000000e+00, !dbg !2324
  br i1 %206, label %209, label %207, !dbg !2325

207:                                              ; preds = %204, %200
  %208 = and i32 %186, -9, !dbg !2326
  br label %211, !dbg !2328

209:                                              ; preds = %204
  %210 = or i32 %186, 8, !dbg !2329
  br label %211

211:                                              ; preds = %209, %207
  %212 = phi i32 [ %210, %209 ], [ %208, %207 ], !dbg !2331
  store i32 %212, ptr addrspace(271) %76, align 16, !dbg !2331
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 5, !dbg !2332
  %214 = load i8, ptr addrspace(271) %213, align 1, !dbg !2332
  %215 = icmp eq i8 %214, 0, !dbg !2334
  br i1 %215, label %216, label %226, !dbg !2335

216:                                              ; preds = %211
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !2336
  %218 = addrspacecast ptr addrspace(271) %217 to ptr, !dbg !2338
  %219 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2339
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %218, ptr noundef %219) #11, !dbg !2340
  %220 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #11, !dbg !2341
  %221 = call float @Port_sqrtf(float noundef %220) #11, !dbg !2342
  %222 = fdiv float %221, 6.000000e+01, !dbg !2343
  %223 = fadd float %222, 4.000000e+00, !dbg !2344
  %224 = fptosi float %223 to i32, !dbg !2345
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224, !dbg !2346
  store i32 %224, ptr addrspace(271) %225, align 16, !dbg !2347
  br label %230, !dbg !2348

226:                                              ; preds = %211
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224, !dbg !2349
  %228 = load i32, ptr addrspace(271) %227, align 16, !dbg !2351
  %229 = add nsw i32 %228, 1, !dbg !2352
  store i32 %229, ptr addrspace(271) %227, align 16, !dbg !2353
  br label %230

230:                                              ; preds = %226, %216
  %231 = phi i32 [ %229, %226 ], [ %224, %216 ], !dbg !2354
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 220, !dbg !2356
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !2356
  %234 = icmp sgt i32 %231, %233, !dbg !2357
  br i1 %234, label %235, label %237, !dbg !2358

235:                                              ; preds = %230
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224, !dbg !2354
  store i32 %233, ptr addrspace(271) %236, align 16, !dbg !2359
  br label %237, !dbg !2361

237:                                              ; preds = %235, %230
  %238 = phi i32 [ %233, %235 ], [ %231, %230 ], !dbg !2362
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 228, !dbg !2364
  %240 = load i32, ptr addrspace(271) %239, align 4, !dbg !2364
  %241 = icmp slt i32 %240, %238, !dbg !2365
  br i1 %241, label %242, label %256, !dbg !2366

242:                                              ; preds = %237
  %243 = sub nsw i32 %238, %240, !dbg !2367
    #dbg_value(i32 %243, !2070, !DIExpression(), !2085)
  %244 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2369
  %245 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2373
  %246 = icmp eq i32 %243, 0, !dbg !2374
  br i1 %246, label %256, label %247, !dbg !2375

247:                                              ; preds = %242, %251
  %248 = phi i32 [ %254, %251 ], [ %243, %242 ]
    #dbg_value(i32 %248, !2070, !DIExpression(), !2085)
  %249 = call i32 @EftRibbon_AddNode(ptr noundef %244, ptr noundef %245) #11, !dbg !2376
  %250 = icmp eq i32 %249, 0, !dbg !2377
  br i1 %250, label %256, label %251, !dbg !2378

251:                                              ; preds = %247
  %252 = load i32, ptr addrspace(271) %239, align 4, !dbg !2379
  %253 = add nsw i32 %252, 1, !dbg !2381
  store i32 %253, ptr addrspace(271) %239, align 4, !dbg !2382
  %254 = add nsw i32 %248, -1, !dbg !2383
    #dbg_value(i32 %254, !2070, !DIExpression(), !2085)
  %255 = icmp eq i32 %254, 0, !dbg !2384
  br i1 %255, label %256, label %247, !dbg !2385, !llvm.loop !2386

256:                                              ; preds = %247, %251, %242, %237
  %257 = load i8, ptr addrspace(271) %213, align 1, !dbg !2389
  %258 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2390
  switch i8 %257, label %274 [
    i8 0, label %259
    i8 1, label %261
  ], !dbg !2391

259:                                              ; preds = %256
  %260 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2392
  call void @EftRibbon_PlaceStrip(ptr poison, ptr noundef %258, ptr noundef %260) #11, !dbg !2394
  br label %275, !dbg !2395

261:                                              ; preds = %256
    #dbg_assign(i1 poison, !1230, !DIExpression(), !2083, ptr %3, !DIExpression(), !2074)
    #dbg_value(ptr poison, !1226, !DIExpression(), !2074)
    #dbg_value(ptr %258, !1227, !DIExpression(), !2074)
    #dbg_value(ptr poison, !1228, !DIExpression(), !2074)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2396
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2397
  %262 = getelementptr inbounds nuw i8, ptr %258, i64 160, !dbg !2398
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %262) #11, !dbg !2399
  %263 = load ptr addrspace(271), ptr %258, align 16, !dbg !2400
    #dbg_value(ptr addrspace(271) %263, !1231, !DIExpression(), !2074)
  %264 = icmp eq ptr addrspace(271) %263, null, !dbg !2401
  br i1 %264, label %273, label %265, !dbg !2402

265:                                              ; preds = %261, %265
  %266 = phi ptr addrspace(271) [ %271, %265 ], [ %263, %261 ], !dbg !2074
    #dbg_value(ptr addrspace(271) %266, !1231, !DIExpression(), !2074)
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 16, !dbg !2403
  %268 = addrspacecast ptr addrspace(271) %267 to ptr, !dbg !2404
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %268) #11, !dbg !2405
  call void @Vec4_Copy(ptr noundef %268, ptr noundef nonnull %2) #11, !dbg !2406
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %3) #11, !dbg !2407
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 4, !dbg !2408
  store i8 0, ptr addrspace(271) %269, align 4, !dbg !2409
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 64, !dbg !2410
  %271 = load ptr addrspace(271), ptr addrspace(271) %270, align 16, !dbg !2411
    #dbg_value(ptr addrspace(271) %271, !1232, !DIExpression(), !2074)
    #dbg_value(ptr addrspace(271) %271, !1231, !DIExpression(), !2074)
  %272 = icmp eq ptr addrspace(271) %271, null, !dbg !2412
  br i1 %272, label %273, label %265, !dbg !2413, !llvm.loop !2414

273:                                              ; preds = %265, %261
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2417
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2417
  br label %275, !dbg !2418

274:                                              ; preds = %256
  call void @EftRibbon_PlaceTrail2(ptr poison, ptr noundef %258, ptr poison) #11, !dbg !2419
  br label %275

275:                                              ; preds = %273, %274, %259
  %276 = load i32, ptr addrspace(271) %9, align 4, !dbg !2421
  %277 = and i32 %276, 1, !dbg !2423
  %278 = icmp eq i32 %277, 0, !dbg !2424
  br i1 %278, label %293, label %279, !dbg !2425

279:                                              ; preds = %275
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 248, !dbg !2426
  %281 = load float, ptr addrspace(271) %280, align 8, !dbg !2426
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 252, !dbg !2427
  %283 = load float, ptr addrspace(271) %282, align 4, !dbg !2427
  %284 = fcmp ugt float %281, %283, !dbg !2428
  br i1 %284, label %293, label %285, !dbg !2429

285:                                              ; preds = %279
  %286 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2430
  call void @EftRibbon_UpdateKeys(ptr noundef %286) #11, !dbg !2432
  %287 = load float, ptr addrspace(271) %280, align 8, !dbg !2433
  %288 = fadd float %287, 1.000000e+00, !dbg !2434
  store float %288, ptr addrspace(271) %280, align 8, !dbg !2435
  %289 = load float, ptr addrspace(271) %282, align 4, !dbg !2436
  %290 = fcmp ugt float %289, %288, !dbg !2438
  br i1 %290, label %293, label %291, !dbg !2439

291:                                              ; preds = %285
  %292 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2440
  call void @EftRibbon_LoadKey(ptr noundef %122, ptr noundef %292, i32 noundef 2) #11, !dbg !2442
  br label %293, !dbg !2443

293:                                              ; preds = %285, %291, %279, %275
  %294 = load i32, ptr addrspace(271) %76, align 16, !dbg !2444
  %295 = and i32 %294, 16, !dbg !2446
  %296 = icmp eq i32 %295, 0, !dbg !2447
  br i1 %296, label %297, label %313, !dbg !2448

297:                                              ; preds = %293
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 232, !dbg !2449
  %299 = load float, ptr addrspace(271) %298, align 8, !dbg !2451
  %300 = fadd float %299, -1.000000e+00, !dbg !2452
  store float %300, ptr addrspace(271) %298, align 8, !dbg !2453
  %301 = fcmp ugt float %300, 0.000000e+00, !dbg !2454
  br i1 %301, label %313, label %302, !dbg !2456

302:                                              ; preds = %297
  %303 = or i32 %294, 2, !dbg !2457
  store i32 %303, ptr addrspace(271) %76, align 16, !dbg !2459
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 244, !dbg !2460
  %305 = load float, ptr addrspace(271) %304, align 4, !dbg !2460
  %306 = fcmp ogt float %305, 0.000000e+00, !dbg !2462
  br i1 %306, label %307, label %313, !dbg !2463

307:                                              ; preds = %302
  %308 = or i32 %294, 4098, !dbg !2464
  store i32 %308, ptr addrspace(271) %76, align 16, !dbg !2466
  br label %313, !dbg !2467

309:                                              ; preds = %19
  %310 = fadd float %21, -1.000000e+00, !dbg !2468
  store float %310, ptr addrspace(271) %20, align 4, !dbg !2470
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208
  %312 = load i32, ptr addrspace(271) %311, align 16, !dbg !2471
  br label %313

313:                                              ; preds = %293, %302, %307, %297, %309
  %314 = phi i32 [ %294, %293 ], [ %303, %302 ], [ %308, %307 ], [ %294, %297 ], [ %312, %309 ], !dbg !2471
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208, !dbg !2471
  %316 = and i32 %314, 2, !dbg !2473
  %317 = icmp eq i32 %316, 0, !dbg !2474
  br i1 %317, label %334, label %318, !dbg !2475

318:                                              ; preds = %313
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !2476
  %320 = load float, ptr addrspace(271) %319, align 16, !dbg !2476
  %321 = fcmp ogt float %320, 0.000000e+00, !dbg !2479
  br i1 %321, label %322, label %324, !dbg !2480

322:                                              ; preds = %318
  %323 = fadd float %320, -1.000000e+00, !dbg !2481
  store float %323, ptr addrspace(271) %319, align 16, !dbg !2483
  br label %324, !dbg !2484

324:                                              ; preds = %322, %318
  %325 = phi float [ %323, %322 ], [ %320, %318 ], !dbg !2485
  %326 = fcmp ugt float %325, 0.000000e+00, !dbg !2487
  br i1 %326, label %334, label %327, !dbg !2488

327:                                              ; preds = %324
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 260, !dbg !2489
  %329 = load float, ptr addrspace(271) %328, align 4, !dbg !2489
  %330 = fcmp ugt float %329, 0.000000e+00, !dbg !2490
  br i1 %330, label %334, label %331, !dbg !2491

331:                                              ; preds = %327
  %332 = load i32, ptr addrspace(271) %315, align 16, !dbg !2492
  %333 = or i32 %332, 4, !dbg !2494
  store i32 %333, ptr addrspace(271) %315, align 16, !dbg !2495
  br label %334, !dbg !2496

334:                                              ; preds = %16, %313, %331, %327, %324
  %335 = phi i32 [ %18, %16 ], [ %314, %313 ], [ %333, %331 ], [ %314, %327 ], [ %314, %324 ], !dbg !2097
  %336 = and i32 %335, 4, !dbg !2497
  %337 = icmp eq i32 %336, 0, !dbg !2498
  br i1 %337, label %339, label %338, !dbg !2499

338:                                              ; preds = %334
  call void @BtlTask_SetDead(ptr noundef %0) #11, !dbg !2500
  br label %342, !dbg !2502

339:                                              ; preds = %334
  %340 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2503
  %341 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2505
  call void @EftRibbon_UpdateTex(ptr poison, ptr noundef %340, ptr noundef %341) #11, !dbg !2506
  br label %342

342:                                              ; preds = %339, %338
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2507
  ret void, !dbg !2508
}

; Function Attrs: noimplicitfloat
declare !dbg !2509 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2512 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2515 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRibbon_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !2516 {
    #dbg_value(ptr %0, !2518, !DIExpression(), !2519)
  ret void, !dbg !2520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !2521 {
    #dbg_value(ptr %0, !2523, !DIExpression(), !2524)
  tail call void @BtlTask_SetDead(ptr noundef %0) #11, !dbg !2525
  ret void, !dbg !2526
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbon_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2527 {
    #dbg_value(ptr %0, !2529, !DIExpression(), !2533)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2534
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2535
    #dbg_value(ptr addrspace(271) %3, !2530, !DIExpression(), !2533)
    #dbg_value(ptr addrspace(271) %3, !2531, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !2533)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !2536
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2537
    #dbg_value(ptr addrspace(271) %5, !2532, !DIExpression(), !2533)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !2538
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2538
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !2540
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !2540
  %10 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %7, i32 noundef %9) #11, !dbg !2541
  %11 = icmp eq i32 %10, 0, !dbg !2542
  br i1 %11, label %12, label %28, !dbg !2543

12:                                               ; preds = %1
  tail call void @Vu0Cur_Push() #11, !dbg !2544
  %13 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2545
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 320, !dbg !2546
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2547
  tail call void @Vu0Cur_LoadMtx(ptr noundef %15) #11, !dbg !2548
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 212, !dbg !2549
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2549
  switch i32 %17, label %27 [
    i32 0, label %18
    i32 1, label %21
    i32 2, label %24
  ], !dbg !2551

18:                                               ; preds = %12
  %19 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2552
  %20 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2554
  tail call void @EftRibbon_DrawStrip(ptr noundef %19, ptr poison, ptr noundef %20) #11, !dbg !2555
  br label %27, !dbg !2556

21:                                               ; preds = %12
  %22 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2557
  %23 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2560
  tail call void @EftRibbon_DrawKind1(ptr noundef %22, ptr poison, ptr noundef %23) #13, !dbg !2561
  br label %27, !dbg !2562

24:                                               ; preds = %12
  %25 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2563
  %26 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2566
  tail call void @EftRibbon_DrawKind2(ptr noundef %25, ptr poison, ptr noundef %26) #13, !dbg !2567
  br label %27, !dbg !2568

27:                                               ; preds = %12, %21, %24, %18
  tail call void @Vu0Cur_Pop() #11, !dbg !2569
  br label %28, !dbg !2570

28:                                               ; preds = %1, %27
  ret void, !dbg !2571
}

; Function Attrs: noimplicitfloat
declare !dbg !2572 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2573 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2576 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2580 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbonMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !2581 {
    #dbg_value(ptr %0, !2583, !DIExpression(), !2589)
    #dbg_value(i64 296, !2584, !DIExpression(), !2590)
  %2 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !2591
    #dbg_value(i32 %2, !2586, !DIExpression(), !2590)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 296) #11, !dbg !2592
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2593
  store ptr addrspace(271) %4, ptr addrspace(271) addrspacecast (ptr @gEftRibbonMgr to ptr addrspace(271)), align 4, !dbg !2594
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 296) #11, !dbg !2595
  %6 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !2596
    #dbg_value(i32 %6, !2587, !DIExpression(), !2597)
  %7 = tail call ptr @BtlPool_Alloc(i32 noundef %6, i32 noundef 40000) #11, !dbg !2598
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2599
  %9 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftRibbonMgr to ptr addrspace(271)), align 4, !dbg !2600
  store ptr addrspace(271) %8, ptr addrspace(271) %9, align 4, !dbg !2601
  %10 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftRibbonMgr to ptr addrspace(271)), align 4, !dbg !2602
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2603
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2604
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 40000) #11, !dbg !2605
  %14 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 40, i32 noundef 480) #11, !dbg !2606
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !2607
  store ptr addrspace(271) %15, ptr @gEftRibbonTasks, align 4, !dbg !2608
  ret void, !dbg !2609
}

; Function Attrs: noimplicitfloat
declare !dbg !2610 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2611 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2614 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftRibbonMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !2617 {
    #dbg_value(ptr %0, !2619, !DIExpression(), !2626)
  %2 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftRibbonMgr to ptr addrspace(271)), align 4, !dbg !2627
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2628
    #dbg_value(ptr addrspace(271) %3, !2620, !DIExpression(), !2629)
  %4 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !2630
    #dbg_value(i32 %4, !2622, !DIExpression(), !2629)
  %5 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2631
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #11, !dbg !2632
  %6 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gEftRibbonMgr to ptr addrspace(271)), align 4, !dbg !2633
    #dbg_value(ptr addrspace(271) %6, !2623, !DIExpression(), !2634)
  %7 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !2635
    #dbg_value(i32 %7, !2625, !DIExpression(), !2634)
  %8 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2636
  tail call void @BtlPool_Free(i32 noundef %7, ptr noundef %8) #11, !dbg !2637
  store ptr addrspace(271) null, ptr addrspace(271) addrspacecast (ptr @gEftRibbonMgr to ptr addrspace(271)), align 4, !dbg !2638
  ret void, !dbg !2639
}

; Function Attrs: noimplicitfloat
declare !dbg !2640 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRibbonMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !2643 {
    #dbg_value(ptr %0, !2645, !DIExpression(), !2646)
  ret void, !dbg !2647
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftRibbonMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !2648 {
    #dbg_value(ptr %0, !2650, !DIExpression(), !2651)
  ret void, !dbg !2652
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftRibbon_Create(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2653 {
  %2 = alloca %struct.EftRibbonArg, align 16, !DIAssignID !2659
    #dbg_assign(i1 poison, !2658, !DIExpression(), !2659, ptr %2, !DIExpression(), !2660)
    #dbg_value(ptr %0, !2657, !DIExpression(), !2660)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2661
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %2, ptr noundef nonnull align 16 dereferenceable(64) %0, i64 64, i1 false), !dbg !2662, !DIAssignID !2663
    #dbg_assign(i1 poison, !2658, !DIExpression(), !2663, ptr %2, !DIExpression(), !2660)
  %3 = load ptr addrspace(271), ptr @gEftRibbonTasks, align 4, !dbg !2664
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2664
  %5 = call ptr @BtlTaskList_AddTail(ptr noundef %4, ptr noundef nonnull @gEftRibbonClass, ptr noundef nonnull %2) #11, !dbg !2665
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2666
  ret ptr %5, !dbg !2667
}

; Function Attrs: noimplicitfloat
declare !dbg !2668 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2672 {
    #dbg_value(ptr %0, !2676, !DIExpression(), !2678)
  %2 = icmp eq ptr %0, null, !dbg !2679
  br i1 %2, label %12, label %3, !dbg !2681

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2682
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2683
    #dbg_value(ptr addrspace(271) %5, !2677, !DIExpression(), !2678)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !2684
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !2684
  %8 = and i32 %7, 1, !dbg !2686
  %9 = icmp eq i32 %8, 0, !dbg !2687
  br i1 %9, label %12, label %10, !dbg !2688

10:                                               ; preds = %3
  %11 = or i32 %7, 2, !dbg !2689
  store i32 %11, ptr addrspace(271) %6, align 16, !dbg !2690
  br label %12, !dbg !2691

12:                                               ; preds = %3, %1, %10
  %13 = phi i32 [ 0, %1 ], [ 1, %10 ], [ 0, %3 ], !dbg !2678
  ret i32 %13, !dbg !2692
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2693 {
    #dbg_value(ptr %0, !2695, !DIExpression(), !2697)
  %2 = icmp eq ptr %0, null, !dbg !2698
  br i1 %2, label %12, label %3, !dbg !2700

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2701
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2702
    #dbg_value(ptr addrspace(271) %5, !2696, !DIExpression(), !2697)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !2703
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !2703
  %8 = and i32 %7, 1, !dbg !2705
  %9 = icmp eq i32 %8, 0, !dbg !2706
  br i1 %9, label %12, label %10, !dbg !2707

10:                                               ; preds = %3
  %11 = or i32 %7, 4, !dbg !2708
  store i32 %11, ptr addrspace(271) %6, align 16, !dbg !2709
  br label %12, !dbg !2710

12:                                               ; preds = %3, %1, %10
  %13 = phi i32 [ 0, %1 ], [ 1, %10 ], [ 0, %3 ], !dbg !2697
  ret i32 %13, !dbg !2711
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_StopAndKill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2712 {
    #dbg_value(ptr %0, !2714, !DIExpression(), !2716)
  %2 = icmp eq ptr %0, null, !dbg !2717
  br i1 %2, label %12, label %3, !dbg !2719

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2720
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2721
    #dbg_value(ptr addrspace(271) %5, !2715, !DIExpression(), !2716)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !2722
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !2722
  %8 = and i32 %7, 1, !dbg !2724
  %9 = icmp eq i32 %8, 0, !dbg !2725
  br i1 %9, label %12, label %10, !dbg !2726

10:                                               ; preds = %3
  %11 = or i32 %7, 6, !dbg !2727
  store i32 %11, ptr addrspace(271) %6, align 16, !dbg !2728
  br label %12, !dbg !2729

12:                                               ; preds = %3, %1, %10
  %13 = phi i32 [ 0, %1 ], [ 1, %10 ], [ 0, %3 ], !dbg !2716
  ret i32 %13, !dbg !2730
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #9 !dbg !2731 {
    #dbg_value(ptr %0, !2733, !DIExpression(), !2734)
  %2 = icmp eq ptr %0, null, !dbg !2735
  br i1 %2, label %14, label %3, !dbg !2737

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2738
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2738
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2740
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2741
  br i1 %7, label %8, label %14, !dbg !2742

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2743
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2743
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 208, !dbg !2745
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2745
  %13 = and i32 %12, 1, !dbg !2746
  br label %14, !dbg !2734

14:                                               ; preds = %8, %3, %1
  %15 = phi i32 [ 0, %1 ], [ %13, %8 ], [ 0, %3 ], !dbg !2734
  ret i32 %15, !dbg !2747
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2748 {
    #dbg_value(ptr %0, !2752, !DIExpression(), !2755)
    #dbg_value(ptr %1, !2753, !DIExpression(), !2755)
  %3 = icmp eq ptr %0, null, !dbg !2756
  br i1 %3, label %19, label %4, !dbg !2758

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2759
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2759
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2761
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2762
  br i1 %8, label %9, label %19, !dbg !2763

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2764
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2765
    #dbg_value(ptr addrspace(271) %11, !2754, !DIExpression(), !2755)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !2766
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2766
  %14 = and i32 %13, 1, !dbg !2768
  %15 = icmp eq i32 %14, 0, !dbg !2769
  br i1 %15, label %19, label %16, !dbg !2770

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !2771
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2772
  tail call void @Vec4_Copy(ptr noundef %18, ptr noundef %1) #11, !dbg !2773
  br label %19, !dbg !2774

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !2755
  ret i32 %20, !dbg !2775
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetEnd(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2776 {
    #dbg_value(ptr %0, !2780, !DIExpression(), !2788)
    #dbg_value(ptr %1, !2781, !DIExpression(), !2788)
    #dbg_value(i32 %2, !2782, !DIExpression(), !2788)
  %4 = icmp eq ptr %0, null, !dbg !2789
  br i1 %4, label %31, label %5, !dbg !2791

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2792
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2792
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2794
  %9 = icmp eq ptr addrspace(271) %8, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2795
  br i1 %9, label %10, label %31, !dbg !2796

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2797
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !2798
    #dbg_value(ptr addrspace(271) %12, !2783, !DIExpression(), !2788)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 208, !dbg !2799
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !2799
  %15 = and i32 %14, 1, !dbg !2801
  %16 = icmp eq i32 %15, 0, !dbg !2802
  br i1 %16, label %31, label %17, !dbg !2803

17:                                               ; preds = %10
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 160, !dbg !2804
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2805
  tail call void @Vec4_Copy(ptr noundef %19, ptr noundef %1) #11, !dbg !2806
  %20 = icmp eq i32 %2, 0, !dbg !2807
  br i1 %20, label %31, label %21, !dbg !2808

21:                                               ; preds = %17
    #dbg_value(ptr addrspace(271) %12, !2784, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !2809)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !2810
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !2811
    #dbg_value(ptr addrspace(271) %23, !2787, !DIExpression(), !2809)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5, !dbg !2812
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !2812
  %26 = icmp eq i8 %25, 0, !dbg !2814
  br i1 %26, label %27, label %31, !dbg !2815

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !2816
    #dbg_value(ptr addrspace(271) %28, !2784, !DIExpression(), !2809)
  %29 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2817
  %30 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2819
  tail call void @EftRibbon_PlaceStrip(ptr poison, ptr noundef %29, ptr noundef %30) #11, !dbg !2820
  br label %31, !dbg !2821

31:                                               ; preds = %17, %27, %21, %10, %5, %3
  %32 = phi i32 [ 0, %3 ], [ 0, %10 ], [ 0, %5 ], [ 1, %21 ], [ 1, %27 ], [ 1, %17 ], !dbg !2788
  ret i32 %32, !dbg !2822
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #8 !dbg !2823 {
    #dbg_value(ptr %0, !2827, !DIExpression(), !2830)
    #dbg_value(float %1, !2828, !DIExpression(), !2830)
  %3 = icmp eq ptr %0, null, !dbg !2831
  br i1 %3, label %18, label %4, !dbg !2833

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2834
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2834
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2836
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2837
  br i1 %8, label %9, label %18, !dbg !2838

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2839
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2840
    #dbg_value(ptr addrspace(271) %11, !2829, !DIExpression(), !2830)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !2841
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2841
  %14 = and i32 %13, 1, !dbg !2843
  %15 = icmp eq i32 %14, 0, !dbg !2844
  br i1 %15, label %18, label %16, !dbg !2845

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !2846
  store float %1, ptr addrspace(271) %17, align 16, !dbg !2847
  br label %18, !dbg !2848

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !2830
  ret i32 %19, !dbg !2849
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetMaxNodes(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2850 {
    #dbg_value(ptr %0, !2854, !DIExpression(), !2857)
    #dbg_value(i32 %1, !2855, !DIExpression(), !2857)
  %3 = icmp eq ptr %0, null, !dbg !2858
  br i1 %3, label %20, label %4, !dbg !2860

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2861
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2861
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2863
  %8 = icmp ne ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2864
  %9 = icmp slt i32 %1, 3
  %10 = or i1 %9, %8, !dbg !2865
  br i1 %10, label %20, label %11, !dbg !2865

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2866
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2867
    #dbg_value(ptr addrspace(271) %13, !2856, !DIExpression(), !2857)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 208, !dbg !2868
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !2868
  %16 = and i32 %15, 1, !dbg !2870
  %17 = icmp eq i32 %16, 0, !dbg !2871
  br i1 %17, label %20, label %18, !dbg !2872

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 220, !dbg !2873
  store i32 %1, ptr addrspace(271) %19, align 4, !dbg !2874
  br label %20, !dbg !2875

20:                                               ; preds = %11, %4, %2, %18
  %21 = phi i32 [ 0, %2 ], [ 0, %4 ], [ 1, %18 ], [ 0, %11 ], !dbg !2857
  ret i32 %21, !dbg !2876
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #8 !dbg !2877 {
    #dbg_value(ptr %0, !2879, !DIExpression(), !2882)
    #dbg_value(float %1, !2880, !DIExpression(), !2882)
  %3 = icmp eq ptr %0, null, !dbg !2883
  br i1 %3, label %18, label %4, !dbg !2885

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2886
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2886
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2888
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2889
  br i1 %8, label %9, label %18, !dbg !2890

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2891
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2892
    #dbg_value(ptr addrspace(271) %11, !2881, !DIExpression(), !2882)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !2893
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2893
  %14 = and i32 %13, 1, !dbg !2895
  %15 = icmp eq i32 %14, 0, !dbg !2896
  br i1 %15, label %18, label %16, !dbg !2897

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 236, !dbg !2898
  store float %1, ptr addrspace(271) %17, align 4, !dbg !2899
  br label %18, !dbg !2900

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !2882
  ret i32 %19, !dbg !2901
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetFadeDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #8 !dbg !2902 {
    #dbg_value(ptr %0, !2904, !DIExpression(), !2907)
    #dbg_value(float %1, !2905, !DIExpression(), !2907)
  %3 = icmp eq ptr %0, null, !dbg !2908
  br i1 %3, label %18, label %4, !dbg !2910

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2911
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2911
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2913
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2914
  br i1 %8, label %9, label %18, !dbg !2915

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2916
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2917
    #dbg_value(ptr addrspace(271) %11, !2906, !DIExpression(), !2907)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !2918
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2918
  %14 = and i32 %13, 1, !dbg !2920
  %15 = icmp eq i32 %14, 0, !dbg !2921
  br i1 %15, label %18, label %16, !dbg !2922

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 240, !dbg !2923
  store float %1, ptr addrspace(271) %17, align 16, !dbg !2924
  br label %18, !dbg !2925

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !2907
  ret i32 %19, !dbg !2926
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetFadeTime(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #8 !dbg !2927 {
    #dbg_value(ptr %0, !2929, !DIExpression(), !2932)
    #dbg_value(float %1, !2930, !DIExpression(), !2932)
  %3 = icmp eq ptr %0, null, !dbg !2933
  br i1 %3, label %22, label %4, !dbg !2935

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2936
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2936
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2938
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2939
  br i1 %8, label %9, label %22, !dbg !2940

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2941
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2942
    #dbg_value(ptr addrspace(271) %11, !2931, !DIExpression(), !2932)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !2943
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2943
  %14 = and i32 %13, 1, !dbg !2945
  %15 = icmp eq i32 %14, 0, !dbg !2946
  br i1 %15, label %22, label %16, !dbg !2947

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 244, !dbg !2948
  store float %1, ptr addrspace(271) %17, align 4, !dbg !2949
  %18 = fcmp ogt float %1, 0.000000e+00, !dbg !2950
  br i1 %18, label %19, label %22, !dbg !2952

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 284, !dbg !2953
  store float %1, ptr addrspace(271) %20, align 4, !dbg !2955
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 276, !dbg !2956
  store float %1, ptr addrspace(271) %21, align 4, !dbg !2959
  br label %22

22:                                               ; preds = %16, %19, %9, %4, %2
  %23 = phi i32 [ 0, %2 ], [ 0, %9 ], [ 0, %4 ], [ 1, %19 ], [ 1, %16 ], !dbg !2932
  ret i32 %23, !dbg !2960
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetTexFrame(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #8 !dbg !2961 {
    #dbg_value(ptr %0, !2965, !DIExpression(), !2971)
    #dbg_value(i32 %1, !2966, !DIExpression(), !2971)
    #dbg_value(ptr %2, !2967, !DIExpression(), !2971)
    #dbg_value(i32 %3, !2968, !DIExpression(), !2971)
    #dbg_value(i32 %4, !2969, !DIExpression(), !2971)
  %6 = icmp eq ptr %0, null, !dbg !2972
  br i1 %6, label %30, label %7, !dbg !2974

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2975
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2975
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2977
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !2978
  br i1 %11, label %12, label %30, !dbg !2979

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2980
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2981
    #dbg_value(ptr addrspace(271) %14, !2970, !DIExpression(), !2971)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 208, !dbg !2982
  %16 = load i32, ptr addrspace(271) %15, align 16, !dbg !2982
  %17 = and i32 %16, 1, !dbg !2984
  %18 = icmp eq i32 %17, 0, !dbg !2985
  br i1 %18, label %30, label %19, !dbg !2986

19:                                               ; preds = %12
  %20 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2987
    #dbg_value(ptr %20, !524, !DIExpression(), !2988)
    #dbg_value(i32 %1, !525, !DIExpression(), !2988)
    #dbg_value(ptr %2, !526, !DIExpression(), !2988)
    #dbg_value(i32 %3, !527, !DIExpression(), !2988)
    #dbg_value(i32 %4, !528, !DIExpression(), !2988)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 304, !dbg !2990
  %22 = sext i32 %1 to i64, !dbg !2991
  %23 = getelementptr inbounds [2 x %struct.EftAbTexEntry], ptr %21, i64 %22, !dbg !2991
  %24 = sext i32 %3 to i64, !dbg !2992
  %25 = getelementptr inbounds %struct.EftAbTexEntry, ptr %2, i64 %24, !dbg !2992
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %23, ptr noundef nonnull readonly align 8 dereferenceable(16) %25, i64 16, i1 false), !dbg !2993
  %26 = getelementptr inbounds nuw i8, ptr %23, i64 16, !dbg !2994
  %27 = sext i32 %4 to i64, !dbg !2995
  %28 = getelementptr inbounds %struct.EftAbTexEntry, ptr %2, i64 %27, !dbg !2995
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %26, ptr noundef nonnull readonly align 8 dereferenceable(16) %28, i64 16, i1 false), !dbg !2996
  %29 = getelementptr inbounds nuw i8, ptr %20, i64 56, !dbg !2997
  store i32 %4, ptr %29, align 8, !dbg !2998
  br label %30, !dbg !2999

30:                                               ; preds = %12, %7, %5, %19
  %31 = phi i32 [ 0, %5 ], [ 1, %19 ], [ 0, %7 ], [ 0, %12 ], !dbg !2971
  ret i32 %31, !dbg !3000
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetUnkD8(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !3001 {
    #dbg_value(ptr %0, !3003, !DIExpression(), !3006)
    #dbg_value(i32 %1, !3004, !DIExpression(), !3006)
  %3 = icmp eq ptr %0, null, !dbg !3007
  br i1 %3, label %18, label %4, !dbg !3009

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3010
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3010
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3012
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !3013
  br i1 %8, label %9, label %18, !dbg !3014

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3015
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3016
    #dbg_value(ptr addrspace(271) %11, !3005, !DIExpression(), !3006)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !3017
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !3017
  %14 = and i32 %13, 1, !dbg !3019
  %15 = icmp eq i32 %14, 0, !dbg !3020
  br i1 %15, label %18, label %16, !dbg !3021

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 216, !dbg !3022
  store i32 %1, ptr addrspace(271) %17, align 8, !dbg !3023
  br label %18, !dbg !3024

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !3006
  ret i32 %19, !dbg !3025
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftRibbon_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !3026 {
    #dbg_value(ptr %0, !3028, !DIExpression(), !3031)
    #dbg_value(i32 %1, !3029, !DIExpression(), !3031)
  %3 = icmp eq ptr %0, null, !dbg !3032
  br i1 %3, label %18, label %4, !dbg !3034

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3035
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !3035
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3037
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftRibbon_Update to ptr addrspace(271)), !dbg !3038
  br i1 %8, label %9, label %18, !dbg !3039

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3040
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3041
    #dbg_value(ptr addrspace(271) %11, !3030, !DIExpression(), !3031)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !3042
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !3042
  %14 = and i32 %13, 1, !dbg !3044
  %15 = icmp eq i32 %14, 0, !dbg !3045
  br i1 %15, label %18, label %16, !dbg !3046

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !3047
  store i32 %1, ptr addrspace(271) %17, align 16, !dbg !3048
  br label %18, !dbg !3049

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %2 ], [ 1, %16 ], [ 0, %4 ], [ 0, %9 ], !dbg !3031
  ret i32 %19, !dbg !3050
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZapMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !3051 {
    #dbg_value(ptr %0, !3053, !DIExpression(), !3057)
    #dbg_value(i64 7856, !3054, !DIExpression(), !3058)
  %2 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !3059
    #dbg_value(i32 %2, !3056, !DIExpression(), !3058)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 7856) #11, !dbg !3060
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3061
  store ptr addrspace(271) %4, ptr @gEftZapMgr, align 4, !dbg !3062
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 7856) #11, !dbg !3063
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 5, i32 noundef 400) #11, !dbg !3064
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3065
  %8 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3066
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 16, !dbg !3067
  %9 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3068
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 7776, !dbg !3069
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3070
  tail call void @Mtx_StoreIdentity(ptr noundef %11) #11, !dbg !3071
  ret void, !dbg !3072
}

; Function Attrs: noimplicitfloat
declare !dbg !3073 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftZapMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !3074 {
    #dbg_value(ptr %0, !3076, !DIExpression(), !3077)
  ret void, !dbg !3078
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftZapMgr_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !3079 {
    #dbg_value(ptr %0, !3081, !DIExpression(), !3082)
  ret void, !dbg !3083
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftZapMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !3084 {
    #dbg_value(ptr %0, !3086, !DIExpression(), !3087)
  ret void, !dbg !3088
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZapMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !3089 {
    #dbg_value(ptr %0, !3091, !DIExpression(), !3167)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3168
    #dbg_value(ptr addrspace(271) %2, !3092, !DIExpression(), !3169)
  %3 = tail call i32 @BtlPool_GetCurrent() #11, !dbg !3170
    #dbg_value(i32 %3, !3166, !DIExpression(), !3169)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !3171
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #11, !dbg !3172
  store ptr addrspace(271) null, ptr @gEftZapMgr, align 4, !dbg !3173
  ret void, !dbg !3174
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3175 {
    #dbg_value(ptr %0, !3257, !DIExpression(), !3310)
    #dbg_value(ptr %1, !3258, !DIExpression(), !3310)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3311
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3312
    #dbg_value(ptr addrspace(271) %4, !3259, !DIExpression(), !3310)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3313
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 400) #11, !dbg !3314
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3315
  %p32fix.77 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %p32fix.77, ptr noundef nonnull align 16 dereferenceable(80) %1, i64 80, i1 false), !dbg !3316
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !3317
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 180, !dbg !3319
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3319
  %11 = and i32 %10, 16, !dbg !3320
  %12 = icmp eq i32 %11, 0, !dbg !3321
  br i1 %12, label %17, label %13, !dbg !3322

13:                                               ; preds = %2
  tail call void @EftZap_InitKeys(ptr noundef nonnull %0) #13, !dbg !3323
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !3325
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3326
  %16 = or i32 %15, 16384, !dbg !3327
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !3328
  br label %18, !dbg !3329

17:                                               ; preds = %2
  tail call void @EftZap_LoadKey(ptr noundef %5, i32 noundef 2) #11, !dbg !3330
  br label %18

18:                                               ; preds = %17, %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !3332
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !3332
  %21 = fcmp ogt float %20, 0.000000e+00, !dbg !3334
  br i1 %21, label %22, label %27, !dbg !3335

22:                                               ; preds = %18
  %23 = fmul float %20, 3.000000e+01, !dbg !3336
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 372, !dbg !3338
  store float %23, ptr addrspace(271) %24, align 4, !dbg !3339
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3340
  br label %31, !dbg !3341

27:                                               ; preds = %18
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !3342
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !3344
  %30 = or i32 %29, 262144, !dbg !3345
  br label %31

31:                                               ; preds = %27, %22
  %32 = phi i32 [ %30, %27 ], [ %26, %22 ], !dbg !3340
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !3346
  %34 = or i32 %32, 1, !dbg !3347
  store i32 %34, ptr addrspace(271) %33, align 4, !dbg !3348
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !3349
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 8, !dbg !3349
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3350
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !3351
  %39 = load i32, ptr addrspace(271) %38, align 8, !dbg !3351
  tail call void @EftZap_SetTexPair(ptr noundef %5, ptr noundef %37, i32 noundef %39, i32 noundef %39) #11, !dbg !3352
  ret void, !dbg !3353
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_InitKeys(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3354 {
    #dbg_value(ptr %0, !3356, !DIExpression(), !3361)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3362
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3363
    #dbg_value(ptr addrspace(271) %3, !3357, !DIExpression(), !3361)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3364
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3365
    #dbg_value(ptr addrspace(271) %5, !3358, !DIExpression(), !3361)
    #dbg_value(ptr addrspace(271) poison, !3359, !DIExpression(), !3361)
    #dbg_value(i32 0, !3360, !DIExpression(), !3361)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 368, !dbg !3366
  %7 = load float, ptr addrspace(271) %6, align 16, !dbg !3366
  %8 = fcmp ugt float %7, 0.000000e+00, !dbg !3368
  br i1 %8, label %9, label %12, !dbg !3369

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 348
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !3370
  br label %23, !dbg !3369

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3372
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 16, !dbg !3373
    #dbg_value(ptr addrspace(271) %14, !3359, !DIExpression(), !3361)
    #dbg_value(i32 1, !3360, !DIExpression(), !3361)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !3374
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !3374
  %17 = fmul float %16, 3.000000e+01, !dbg !3376
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 344, !dbg !3377
  store float %17, ptr addrspace(271) %18, align 8, !dbg !3378
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 156, !dbg !3379
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !3379
  %21 = fmul float %17, %20, !dbg !3380
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 348, !dbg !3381
  store float %21, ptr addrspace(271) %22, align 4, !dbg !3382
  br label %23, !dbg !3383

23:                                               ; preds = %9, %12
  %24 = phi float [ %11, %9 ], [ %21, %12 ], !dbg !3370
    #dbg_value(i32 poison, !3360, !DIExpression(), !3361)
  %25 = fcmp ugt float %24, %7, !dbg !3384
  br i1 %25, label %33, label %26, !dbg !3385

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 380, !dbg !3386
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !3386
  %29 = and i32 %28, 32768, !dbg !3389
  %30 = icmp eq i32 %29, 0, !dbg !3390
  br i1 %30, label %31, label %33, !dbg !3391

31:                                               ; preds = %26
  %32 = or disjoint i32 %28, 32768, !dbg !3392
  store i32 %32, ptr addrspace(271) %27, align 4, !dbg !3394
    #dbg_value(i32 2, !3360, !DIExpression(), !3361)
  br label %34, !dbg !3395

33:                                               ; preds = %26, %23
    #dbg_value(i32 poison, !3360, !DIExpression(), !3361)
  br i1 %8, label %124, label %34, !dbg !3397

34:                                               ; preds = %31, %33
  %35 = phi i32 [ 2, %31 ], [ 1, %33 ]
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !3398
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3400
  %38 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %5, i32 %35, !dbg !3401
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3402
  %40 = add nsw i32 %35, -1, !dbg !3403
  %41 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %5, i32 %40, !dbg !3404
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3405
  tail call void @Vec4_Sub(ptr noundef %37, ptr noundef %39, ptr noundef %42) #11, !dbg !3406
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !3407
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3408
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !3409
  %46 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %45, i32 %35, !dbg !3410
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !3411
  %48 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %45, i32 %40, !dbg !3412
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !3413
  tail call void @Vec4_Sub(ptr noundef %44, ptr noundef %47, ptr noundef %49) #11, !dbg !3414
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !3415
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !3416
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3417
  %53 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %52, i32 %35, !dbg !3418
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !3419
  %55 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %52, i32 %40, !dbg !3420
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !3421
  tail call void @Vec4_Sub(ptr noundef %51, ptr noundef %54, ptr noundef %56) #11, !dbg !3422
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 256, !dbg !3423
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !3424
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !3425
  %60 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %59, i32 %35, !dbg !3426
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !3427
  %62 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %59, i32 %40, !dbg !3428
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !3429
  tail call void @Vec4_Sub(ptr noundef %58, ptr noundef %61, ptr noundef %63) #11, !dbg !3430
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !3431
  %65 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %64, i32 %35, !dbg !3432
  %66 = load float, ptr addrspace(271) %65, align 8, !dbg !3432
  %67 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %64, i32 %40, !dbg !3433
  %68 = load float, ptr addrspace(271) %67, align 8, !dbg !3433
  %69 = fsub float %66, %68, !dbg !3434
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 280, !dbg !3435
  store float %69, ptr addrspace(271) %70, align 8, !dbg !3436
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !3437
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !3437
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !3438
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !3438
  %75 = fsub float %72, %74, !dbg !3439
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 284, !dbg !3440
  store float %75, ptr addrspace(271) %76, align 4, !dbg !3441
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216, !dbg !3442
  %78 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %77, i32 %35, !dbg !3443
  %79 = load float, ptr addrspace(271) %78, align 8, !dbg !3443
  %80 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %77, i32 %40, !dbg !3444
  %81 = load float, ptr addrspace(271) %80, align 8, !dbg !3444
  %82 = fsub float %79, %81, !dbg !3445
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 296, !dbg !3446
  store float %82, ptr addrspace(271) %83, align 8, !dbg !3447
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !3448
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !3448
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !3449
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !3449
  %88 = fsub float %85, %87, !dbg !3450
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 300, !dbg !3451
  store float %88, ptr addrspace(271) %89, align 4, !dbg !3452
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !3453
  %91 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %90, i32 %35, !dbg !3454
  %92 = load float, ptr addrspace(271) %91, align 8, !dbg !3454
  %93 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %90, i32 %40, !dbg !3455
  %94 = load float, ptr addrspace(271) %93, align 8, !dbg !3455
  %95 = fsub float %92, %94, !dbg !3456
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 312, !dbg !3457
  store float %95, ptr addrspace(271) %96, align 8, !dbg !3458
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !3459
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !3459
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !3460
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !3460
  %101 = fsub float %98, %100, !dbg !3461
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 316, !dbg !3462
  store float %101, ptr addrspace(271) %102, align 4, !dbg !3463
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 264, !dbg !3464
  %104 = getelementptr inbounds nuw float, ptr addrspace(271) %103, i32 %35, !dbg !3465
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !3465
  %106 = getelementptr inbounds nuw float, ptr addrspace(271) %103, i32 %40, !dbg !3466
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !3466
  %108 = fsub float %105, %107, !dbg !3467
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 324, !dbg !3468
  store float %108, ptr addrspace(271) %109, align 4, !dbg !3469
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 276, !dbg !3470
  %111 = getelementptr inbounds nuw float, ptr addrspace(271) %110, i32 %35, !dbg !3471
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !3471
  %113 = getelementptr inbounds nuw float, ptr addrspace(271) %110, i32 %40, !dbg !3472
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !3472
  %115 = fsub float %112, %114, !dbg !3473
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 332, !dbg !3474
  store float %115, ptr addrspace(271) %116, align 4, !dbg !3475
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !3476
  %118 = getelementptr inbounds nuw float, ptr addrspace(271) %117, i32 %35, !dbg !3477
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !3477
  %120 = getelementptr inbounds nuw float, ptr addrspace(271) %117, i32 %40, !dbg !3478
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !3478
  %122 = fsub float %119, %121, !dbg !3479
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 340, !dbg !3480
  store float %122, ptr addrspace(271) %123, align 4, !dbg !3481
  br label %124, !dbg !3482

124:                                              ; preds = %34, %33
  ret void, !dbg !3483
}

; Function Attrs: noimplicitfloat
declare !dbg !3484 dso_local void @EftZap_LoadKey(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3488 dso_local void @EftZap_SetTexPair(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !3492 {
  %2 = alloca %struct.EftAcVec, align 16, !DIAssignID !3508
    #dbg_assign(i1 poison, !3506, !DIExpression(), !3508, ptr %2, !DIExpression(), !3509)
    #dbg_value(ptr %0, !3494, !DIExpression(), !3510)
    #dbg_value(float 1.000000e+00, !3495, !DIExpression(), !3510)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3511
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3512
    #dbg_value(ptr addrspace(271) %4, !3496, !DIExpression(), !3510)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3513
    #dbg_value(ptr addrspace(271) %5, !3497, !DIExpression(), !3510)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !3514
    #dbg_value(ptr addrspace(271) %6, !3499, !DIExpression(), !3510)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !3515
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3515
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !3516
  %10 = load i8, ptr addrspace(271) %9, align 16, !dbg !3516
  %11 = zext i8 %10 to i32, !dbg !3517
  %12 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %8, i32 noundef %11) #11, !dbg !3518
  %13 = icmp eq i32 %12, 0, !dbg !3519
  br i1 %13, label %14, label %181, !dbg !3520

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 352, !dbg !3521
  %16 = load float, ptr addrspace(271) %15, align 16, !dbg !3521
  %17 = fcmp ogt float %16, 0.000000e+00, !dbg !3523
  br i1 %17, label %18, label %20, !dbg !3524

18:                                               ; preds = %14
  %19 = fadd float %16, -1.000000e+00, !dbg !3525
  store float %19, ptr addrspace(271) %15, align 16, !dbg !3527
  br label %20, !dbg !3528

20:                                               ; preds = %18, %14
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !3529
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3529
  %23 = and i32 %22, 20, !dbg !3530
  %24 = icmp eq i32 %23, 16, !dbg !3530
  br i1 %24, label %25, label %33, !dbg !3530

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 360, !dbg !3531
  %27 = load float, ptr addrspace(271) %26, align 8, !dbg !3531
    #dbg_value(float poison, !3501, !DIExpression(), !3532)
  %28 = fadd float %27, -1.000000e+00, !dbg !3533
  store float %28, ptr addrspace(271) %26, align 8, !dbg !3534
  %29 = fcmp olt float %28, 0.000000e+00, !dbg !3535
  br i1 %29, label %30, label %33, !dbg !3537

30:                                               ; preds = %25
  %31 = and i32 %22, -8, !dbg !3538
  %32 = or disjoint i32 %31, 2, !dbg !3540
  store i32 %32, ptr addrspace(271) %21, align 4, !dbg !3541
  br label %33, !dbg !3542

33:                                               ; preds = %25, %30, %20
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3543
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !3544, !DIAssignID !3545
    #dbg_assign(i8 0, !3506, !DIExpression(), !3545, ptr %2, !DIExpression(), !3509)
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3546
  store float 1.000000e+00, ptr %34, align 4, !dbg !3547, !DIAssignID !3548
    #dbg_assign(float 1.000000e+00, !3506, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3548, ptr %34, !DIExpression(), !3509)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !3549
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !3550
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 140, !dbg !3551
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !3551
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef %36, float noundef %38) #11, !dbg !3552
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !3553
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !3554
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !3555
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3556
  call void @Vec3_Add(ptr noundef %40, ptr noundef %42, ptr noundef nonnull %2) #11, !dbg !3557
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !3558
  %43 = load i32, ptr addrspace(271) %21, align 4, !dbg !3559
  %44 = and i32 %43, 16384, !dbg !3561
  %45 = icmp eq i32 %44, 0, !dbg !3562
  br i1 %45, label %48, label %46, !dbg !3563

46:                                               ; preds = %33
  call void @EftZap_StepKeys(ptr noundef nonnull %0) #13, !dbg !3564
  %47 = load i32, ptr addrspace(271) %21, align 4, !dbg !3566
  br label %48, !dbg !3568

48:                                               ; preds = %46, %33
  %49 = phi i32 [ %47, %46 ], [ %43, %33 ], !dbg !3566
  %50 = and i32 %49, 8, !dbg !3569
  %51 = icmp eq i32 %50, 0, !dbg !3570
  br i1 %51, label %52, label %121, !dbg !3571

52:                                               ; preds = %48
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 368, !dbg !3572
  %54 = load float, ptr addrspace(271) %53, align 16, !dbg !3572
  %55 = fptosi float %54 to i32, !dbg !3575
  %56 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !3576
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 176, !dbg !3577
  %58 = load i8, ptr addrspace(271) %57, align 4, !dbg !3577
  %59 = zext i8 %58 to i32, !dbg !3578
  %60 = srem i32 %55, %59, !dbg !3579
  %61 = icmp eq i32 %60, 0, !dbg !3580
  br i1 %61, label %62, label %121, !dbg !3581

62:                                               ; preds = %52
    #dbg_value(i32 0, !3500, !DIExpression(), !3510)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 177, !dbg !3582
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !3582
  %65 = icmp eq i8 %64, 0, !dbg !3585
  br i1 %65, label %121, label %66, !dbg !3586

66:                                               ; preds = %62
  %67 = addrspacecast ptr addrspace(271) %4 to ptr
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 384
  %69 = getelementptr inbounds nuw i8, ptr %67, i64 388
  br label %70, !dbg !3586

70:                                               ; preds = %66, %114
  %71 = phi i32 [ 0, %66 ], [ %115, %114 ]
    #dbg_value(i32 %71, !3500, !DIExpression(), !3510)
    #dbg_value(ptr %67, !3587, !DIExpression(), !3594)
  %72 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3597
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 7840, !dbg !3599
  %74 = load i8, ptr addrspace(271) %73, align 16, !dbg !3599
  %75 = icmp ugt i8 %74, 19, !dbg !3600
  br i1 %75, label %76, label %80, !dbg !3601

76:                                               ; preds = %70
  store i8 0, ptr addrspace(271) %73, align 16, !dbg !3602
  %77 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3604
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 7840
  %79 = load i8, ptr addrspace(271) %78, align 16, !dbg !3605
  br label %80, !dbg !3606

80:                                               ; preds = %76, %70
  %81 = phi i8 [ %79, %76 ], [ %74, %70 ], !dbg !3605
  %82 = phi ptr addrspace(271) [ %77, %76 ], [ %72, %70 ], !dbg !3604
    #dbg_value(i8 %81, !3593, !DIExpression(), !3594)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 16
  br label %84, !dbg !3607

84:                                               ; preds = %112, %80
  %85 = phi i8 [ %81, %80 ], [ %90, %112 ], !dbg !3594
    #dbg_value(i8 %85, !3593, !DIExpression(), !3594)
  %86 = zext i8 %85 to i32, !dbg !3608
  %87 = getelementptr inbounds nuw %struct.EftZapStrand, ptr addrspace(271) %83, i32 %86, !dbg !3608
    #dbg_value(ptr addrspace(271) %87, !3592, !DIExpression(), !3594)
  %88 = add i8 %85, 1, !dbg !3610
    #dbg_value(i8 %88, !3593, !DIExpression(), !3594)
  %89 = icmp ugt i8 %88, 19, !dbg !3611
  %90 = select i1 %89, i8 0, i8 %88, !dbg !3613
    #dbg_value(i8 %90, !3593, !DIExpression(), !3594)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 276, !dbg !3614
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !3614
  %93 = icmp eq i32 %92, 0, !dbg !3616
  br i1 %93, label %94, label %112, !dbg !3617

94:                                               ; preds = %84
  %95 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !3618
  %96 = call i32 @EftZap_InitLine(ptr noundef %95, ptr noundef %67) #13, !dbg !3621
  %97 = icmp eq i32 %96, 0, !dbg !3622
  br i1 %97, label %114, label %98, !dbg !3623

98:                                               ; preds = %94
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 276
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !3624
  %101 = or i32 %100, 1, !dbg !3626
  store i32 %101, ptr addrspace(271) %99, align 4, !dbg !3627
  %102 = load ptr addrspace(271), ptr %68, align 16, !dbg !3628
  %103 = icmp eq ptr addrspace(271) %102, null, !dbg !3630
  br i1 %103, label %104, label %105, !dbg !3631

104:                                              ; preds = %98
  store ptr addrspace(271) %87, ptr %68, align 16, !dbg !3632
  br label %109, !dbg !3634

105:                                              ; preds = %98
  %106 = load ptr addrspace(271), ptr %69, align 4, !dbg !3635
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 292, !dbg !3637
  store ptr addrspace(271) %106, ptr addrspace(271) %107, align 4, !dbg !3638
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 288, !dbg !3639
  store ptr addrspace(271) %87, ptr addrspace(271) %108, align 16, !dbg !3640
  br label %109

109:                                              ; preds = %105, %104
  store ptr addrspace(271) %87, ptr %69, align 4, !dbg !3641
  %110 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3642
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 7840, !dbg !3643
  store i8 %90, ptr addrspace(271) %111, align 16, !dbg !3644
  br label %114, !dbg !3645

112:                                              ; preds = %84
  %113 = icmp eq i8 %90, %81, !dbg !3646
  br i1 %113, label %114, label %84, !dbg !3647, !llvm.loop !3648

114:                                              ; preds = %112, %94, %109
  %115 = add nuw nsw i32 %71, 1, !dbg !3650
    #dbg_value(i32 %115, !3500, !DIExpression(), !3510)
  %116 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !3651
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 177, !dbg !3582
  %118 = load i8, ptr addrspace(271) %117, align 1, !dbg !3582
  %119 = zext i8 %118 to i32, !dbg !3652
  %120 = icmp samesign ult i32 %115, %119, !dbg !3653
  br i1 %120, label %70, label %121, !dbg !3654, !llvm.loop !3655

121:                                              ; preds = %114, %62, %52, %48
  %122 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3658
  call void @EftZap_UpdateLines(ptr noundef %122) #13, !dbg !3659
  %123 = load i32, ptr addrspace(271) %21, align 4, !dbg !3660
  %124 = and i32 %123, 262144, !dbg !3662
  %125 = icmp eq i32 %124, 0, !dbg !3663
  br i1 %125, label %126, label %146, !dbg !3664

126:                                              ; preds = %121
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 372, !dbg !3665
  %128 = load float, ptr addrspace(271) %127, align 4, !dbg !3667
  %129 = fadd float %128, -1.000000e+00, !dbg !3668
  store float %129, ptr addrspace(271) %127, align 4, !dbg !3669
  %130 = fcmp olt float %129, 0.000000e+00, !dbg !3670
  br i1 %130, label %131, label %146, !dbg !3672

131:                                              ; preds = %126
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 360, !dbg !3673
  %133 = load float, ptr addrspace(271) %132, align 8, !dbg !3673
  %134 = fcmp ogt float %133, 0.000000e+00, !dbg !3676
  br i1 %134, label %135, label %137, !dbg !3677

135:                                              ; preds = %131
  %136 = or i32 %123, 16, !dbg !3678
  br label %144, !dbg !3680

137:                                              ; preds = %131
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 180, !dbg !3681
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !3681
  %140 = lshr i32 %139, 3, !dbg !3684
  %141 = and i32 %140, 32, !dbg !3684
  %142 = or i32 %123, %141, !dbg !3684
  %143 = or i32 %142, 8, !dbg !3685
  br label %144

144:                                              ; preds = %135, %137
  %145 = phi i32 [ %143, %137 ], [ %136, %135 ]
  store i32 %145, ptr addrspace(271) %21, align 4, !dbg !3686
  br label %146, !dbg !3687

146:                                              ; preds = %144, %126, %121
  %147 = phi i32 [ %123, %126 ], [ %123, %121 ], [ %145, %144 ], !dbg !3689
  %148 = and i32 %147, 4, !dbg !3687
  %149 = icmp eq i32 %148, 0, !dbg !3690
  br i1 %149, label %161, label %150, !dbg !3691

150:                                              ; preds = %146
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 356, !dbg !3692
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !3694
  %153 = fadd float %152, -1.000000e+00, !dbg !3695
  store float %153, ptr addrspace(271) %151, align 4, !dbg !3696
  %154 = fcmp olt float %153, 0.000000e+00, !dbg !3697
  br i1 %154, label %155, label %161, !dbg !3699

155:                                              ; preds = %150
  %156 = and i32 %147, -5, !dbg !3700
  store i32 %156, ptr addrspace(271) %21, align 4, !dbg !3702
  %157 = and i32 %147, 16, !dbg !3703
  %158 = icmp eq i32 %157, 0, !dbg !3705
  br i1 %158, label %159, label %161, !dbg !3706

159:                                              ; preds = %155
  %160 = or i32 %156, 8, !dbg !3707
  store i32 %160, ptr addrspace(271) %21, align 4, !dbg !3709
  br label %161, !dbg !3710

161:                                              ; preds = %150, %159, %155, %146
  %162 = phi i32 [ %147, %150 ], [ %160, %159 ], [ %156, %155 ], [ %147, %146 ]
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !3711
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 16, !dbg !3711
  %165 = icmp ne ptr addrspace(271) %164, null, !dbg !3713
  %166 = and i32 %162, 8
  %167 = icmp eq i32 %166, 0
  %168 = or i1 %165, %167, !dbg !3714
  br i1 %168, label %172, label %169, !dbg !3714

169:                                              ; preds = %161
  %170 = and i32 %162, -4, !dbg !3715
  %171 = or disjoint i32 %170, 2, !dbg !3719
  store i32 %171, ptr addrspace(271) %21, align 4, !dbg !3720
  br label %172, !dbg !3721

172:                                              ; preds = %169, %161
  %173 = phi i32 [ %162, %161 ], [ %171, %169 ], !dbg !3722
  %174 = and i32 %173, 66, !dbg !3724
  %175 = icmp eq i32 %174, 0, !dbg !3724
  br i1 %175, label %177, label %176, !dbg !3724

176:                                              ; preds = %172
  call void @BtlTask_SetDead(ptr noundef %0) #11, !dbg !3725
  br label %177, !dbg !3727

177:                                              ; preds = %172, %176
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 368, !dbg !3728
  %179 = load float, ptr addrspace(271) %178, align 16, !dbg !3729
  %180 = fadd float %179, 1.000000e+00, !dbg !3730
  store float %180, ptr addrspace(271) %178, align 16, !dbg !3731
  br label %181, !dbg !3732

181:                                              ; preds = %177, %1
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !3733
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !3733
  %184 = and i32 %183, 16384, !dbg !3735
  %185 = icmp eq i32 %184, 0, !dbg !3736
  br i1 %185, label %198, label %186, !dbg !3737

186:                                              ; preds = %181
  call void @EftZap_InitKeys(ptr noundef %0) #13, !dbg !3738
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 368, !dbg !3740
  %188 = load float, ptr addrspace(271) %187, align 16, !dbg !3740
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 344, !dbg !3742
  %190 = load float, ptr addrspace(271) %189, align 8, !dbg !3742
  %191 = fcmp ult float %188, %190, !dbg !3743
  br i1 %191, label %192, label %194, !dbg !3744

192:                                              ; preds = %186
  %193 = load i32, ptr addrspace(271) %182, align 4, !dbg !3745
  br label %198, !dbg !3744

194:                                              ; preds = %186
  %195 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3747
  call void @EftZap_LoadKey(ptr noundef %195, i32 noundef 2) #11, !dbg !3749
  %196 = load i32, ptr addrspace(271) %182, align 4, !dbg !3750
  %197 = and i32 %196, -16385, !dbg !3751
  store i32 %197, ptr addrspace(271) %182, align 4, !dbg !3752
  br label %198, !dbg !3753

198:                                              ; preds = %192, %194, %181
  %199 = phi i32 [ %193, %192 ], [ %197, %194 ], [ %183, %181 ], !dbg !3745
  %200 = and i32 %199, 66, !dbg !3754
  %201 = icmp eq i32 %200, 0, !dbg !3754
  br i1 %201, label %202, label %204, !dbg !3754

202:                                              ; preds = %198
  %203 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3755
  call void @EftZap_LoadTex(ptr noundef %203) #11, !dbg !3759
  br label %204, !dbg !3760

204:                                              ; preds = %202, %198
  ret void, !dbg !3761
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_StepKeys(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3762 {
  %2 = alloca %struct.EftAcVec, align 16, !DIAssignID !3770
    #dbg_assign(i1 poison, !3769, !DIExpression(), !3770, ptr %2, !DIExpression(), !3771)
    #dbg_value(ptr %0, !3764, !DIExpression(), !3771)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3772
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3773
    #dbg_value(ptr addrspace(271) %4, !3765, !DIExpression(), !3771)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !3774
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3775
    #dbg_value(ptr addrspace(271) %6, !3766, !DIExpression(), !3771)
    #dbg_value(i32 0, !3767, !DIExpression(), !3771)
    #dbg_value(float 0.000000e+00, !3768, !DIExpression(), !3771)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3776
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !3777, !DIAssignID !3778
    #dbg_assign(i8 0, !3769, !DIExpression(), !3778, ptr %2, !DIExpression(), !3771)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !3779
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !3779
  %9 = and i32 %8, 32768, !dbg !3781
  %10 = icmp eq i32 %9, 0, !dbg !3782
  br i1 %10, label %11, label %19, !dbg !3783

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 348, !dbg !3784
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !3784
  %14 = fcmp ogt float %13, 0.000000e+00, !dbg !3787
  br i1 %14, label %15, label %29, !dbg !3788

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 368, !dbg !3789
  %17 = load float, ptr addrspace(271) %16, align 16, !dbg !3789
  %18 = fdiv float %17, %13, !dbg !3791
    #dbg_value(float %18, !3768, !DIExpression(), !3771)
  br label %29, !dbg !3792

19:                                               ; preds = %1
    #dbg_value(i32 1, !3767, !DIExpression(), !3771)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 368, !dbg !3793
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !3793
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 348, !dbg !3795
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !3795
  %24 = fsub float %21, %23, !dbg !3796
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 344, !dbg !3797
  %26 = load float, ptr addrspace(271) %25, align 8, !dbg !3797
  %27 = fsub float %26, %23, !dbg !3798
  %28 = fdiv float %24, %27, !dbg !3799
    #dbg_value(float %28, !3768, !DIExpression(), !3771)
  br label %29

29:                                               ; preds = %11, %15, %19
  %30 = phi i32 [ 1, %19 ], [ 0, %15 ], [ 0, %11 ], !dbg !3771
  %31 = phi float [ %28, %19 ], [ %18, %15 ], [ 0.000000e+00, %11 ], !dbg !3771
    #dbg_value(float %31, !3768, !DIExpression(), !3771)
    #dbg_value(i64 poison, !3767, !DIExpression(), !3771)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !3800
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !3801
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %33, float noundef %31) #11, !dbg !3802
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3803
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3804
  %36 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %6, i32 %30, !dbg !3805
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3806
  call void @Vec4_Add(ptr noundef %35, ptr noundef %37, ptr noundef nonnull %2) #11, !dbg !3807
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !3808
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3809
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %39, float noundef %31) #11, !dbg !3810
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 208, !dbg !3811
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3812
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !3813
  %43 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %42, i32 %30, !dbg !3814
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3815
  call void @Vec4_Add(ptr noundef %41, ptr noundef %44, ptr noundef nonnull %2) #11, !dbg !3816
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !3817
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !3818
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %46, float noundef %31) #11, !dbg !3819
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !3820
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !3821
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !3822
  %50 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %49, i32 %30, !dbg !3823
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !3824
  call void @Vec4_Add(ptr noundef %48, ptr noundef %51, ptr noundef nonnull %2) #11, !dbg !3825
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !3826
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !3827
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %53, float noundef %31) #11, !dbg !3828
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !3829
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !3830
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !3831
  %57 = getelementptr inbounds nuw %struct.EftAcVec, ptr addrspace(271) %56, i32 %30, !dbg !3832
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !3833
  call void @Vec4_Add(ptr noundef %55, ptr noundef %58, ptr noundef nonnull %2) #11, !dbg !3834
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !3835
  %60 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %59, i32 %30, !dbg !3836
  %61 = load float, ptr addrspace(271) %60, align 8, !dbg !3836
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 272, !dbg !3837
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !3838
  %64 = load float, ptr addrspace(271) %63, align 8, !dbg !3839
  %65 = fmul float %31, %64, !dbg !3840
  %66 = fadd float %61, %65, !dbg !3841
  store float %66, ptr addrspace(271) %62, align 16, !dbg !3842
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !3843
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !3843
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 284, !dbg !3844
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !3844
  %71 = fmul float %31, %70, !dbg !3845
  %72 = fadd float %68, %71, !dbg !3846
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !3847
  store float %72, ptr addrspace(271) %73, align 4, !dbg !3848
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 216, !dbg !3849
  %75 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %74, i32 %30, !dbg !3850
  %76 = load float, ptr addrspace(271) %75, align 8, !dbg !3850
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !3851
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !3852
  %79 = load float, ptr addrspace(271) %78, align 8, !dbg !3853
  %80 = fmul float %31, %79, !dbg !3854
  %81 = fadd float %76, %80, !dbg !3855
  store float %81, ptr addrspace(271) %77, align 16, !dbg !3856
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !3857
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !3857
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !3858
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !3858
  %86 = fmul float %31, %85, !dbg !3859
  %87 = fadd float %83, %86, !dbg !3860
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 292, !dbg !3861
  store float %87, ptr addrspace(271) %88, align 4, !dbg !3862
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !3863
  %90 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %89, i32 %30, !dbg !3864
  %91 = load float, ptr addrspace(271) %90, align 8, !dbg !3864
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 304, !dbg !3865
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !3866
  %94 = load float, ptr addrspace(271) %93, align 8, !dbg !3867
  %95 = fmul float %31, %94, !dbg !3868
  %96 = fadd float %91, %95, !dbg !3869
  store float %96, ptr addrspace(271) %92, align 16, !dbg !3870
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !3871
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !3871
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 316, !dbg !3872
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !3872
  %101 = fmul float %31, %100, !dbg !3873
  %102 = fadd float %98, %101, !dbg !3874
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 308, !dbg !3875
  store float %102, ptr addrspace(271) %103, align 4, !dbg !3876
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !3877
  %105 = getelementptr inbounds nuw float, ptr addrspace(271) %104, i32 %30, !dbg !3878
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !3878
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 320, !dbg !3879
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !3880
  %109 = load float, ptr addrspace(271) %108, align 4, !dbg !3880
  %110 = fmul float %31, %109, !dbg !3881
  %111 = fadd float %106, %110, !dbg !3882
  store float %111, ptr addrspace(271) %107, align 16, !dbg !3883
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 276, !dbg !3884
  %113 = getelementptr inbounds nuw float, ptr addrspace(271) %112, i32 %30, !dbg !3885
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !3885
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 328, !dbg !3886
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 332, !dbg !3887
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !3887
  %118 = fmul float %31, %117, !dbg !3888
  %119 = fadd float %114, %118, !dbg !3889
  store float %119, ptr addrspace(271) %115, align 8, !dbg !3890
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288, !dbg !3891
  %121 = getelementptr inbounds nuw float, ptr addrspace(271) %120, i32 %30, !dbg !3892
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !3892
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !3893
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 340, !dbg !3894
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !3894
  %126 = fmul float %31, %125, !dbg !3895
  %127 = fadd float %122, %126, !dbg !3896
  store float %127, ptr addrspace(271) %123, align 16, !dbg !3897
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !3898
  ret void, !dbg !3899
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_SpawnLine(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3588 {
    #dbg_value(ptr %0, !3587, !DIExpression(), !3900)
  %2 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3901
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 7840, !dbg !3902
  %4 = load i8, ptr addrspace(271) %3, align 16, !dbg !3902
  %5 = icmp ugt i8 %4, 19, !dbg !3903
  br i1 %5, label %6, label %10, !dbg !3904

6:                                                ; preds = %1
  store i8 0, ptr addrspace(271) %3, align 16, !dbg !3905
  %7 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3906
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 7840
  %9 = load i8, ptr addrspace(271) %8, align 16, !dbg !3907
  br label %10, !dbg !3908

10:                                               ; preds = %6, %1
  %11 = phi i8 [ %9, %6 ], [ %4, %1 ], !dbg !3907
  %12 = phi ptr addrspace(271) [ %7, %6 ], [ %2, %1 ], !dbg !3906
    #dbg_value(i8 %11, !3593, !DIExpression(), !3900)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16
  br label %14, !dbg !3909

14:                                               ; preds = %45, %10
  %15 = phi i8 [ %11, %10 ], [ %20, %45 ], !dbg !3900
    #dbg_value(i8 %15, !3593, !DIExpression(), !3900)
  %16 = zext i8 %15 to i32, !dbg !3910
  %17 = getelementptr inbounds nuw %struct.EftZapStrand, ptr addrspace(271) %13, i32 %16, !dbg !3910
    #dbg_value(ptr addrspace(271) %17, !3592, !DIExpression(), !3900)
  %18 = add i8 %15, 1, !dbg !3911
    #dbg_value(i8 %18, !3593, !DIExpression(), !3900)
  %19 = icmp ugt i8 %18, 19, !dbg !3912
  %20 = select i1 %19, i8 0, i8 %18, !dbg !3913
    #dbg_value(i8 %20, !3593, !DIExpression(), !3900)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 276, !dbg !3914
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3914
  %23 = icmp eq i32 %22, 0, !dbg !3915
  br i1 %23, label %24, label %45, !dbg !3916

24:                                               ; preds = %14
  %25 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3917
  %26 = tail call i32 @EftZap_InitLine(ptr noundef %25, ptr noundef %0) #13, !dbg !3918
  %27 = icmp eq i32 %26, 0, !dbg !3919
  br i1 %27, label %47, label %28, !dbg !3920

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 276
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3921
  %31 = or i32 %30, 1, !dbg !3922
  store i32 %31, ptr addrspace(271) %29, align 4, !dbg !3923
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !3924
  %33 = load ptr addrspace(271), ptr %32, align 16, !dbg !3924
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !3925
  br i1 %34, label %35, label %37, !dbg !3926

35:                                               ; preds = %28
  store ptr addrspace(271) %17, ptr %32, align 16, !dbg !3927
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 388, !dbg !3928
  store ptr addrspace(271) %17, ptr %36, align 4, !dbg !3929
  br label %42, !dbg !3930

37:                                               ; preds = %28
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 388, !dbg !3931
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !3932
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 292, !dbg !3933
  store ptr addrspace(271) %39, ptr addrspace(271) %40, align 4, !dbg !3934
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 288, !dbg !3935
  store ptr addrspace(271) %17, ptr addrspace(271) %41, align 16, !dbg !3936
  store ptr addrspace(271) %17, ptr %38, align 4, !dbg !3937
  br label %42

42:                                               ; preds = %37, %35
  %43 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !3938
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 7840, !dbg !3939
  store i8 %20, ptr addrspace(271) %44, align 16, !dbg !3940
  br label %47, !dbg !3941

45:                                               ; preds = %14
  %46 = icmp eq i8 %20, %11, !dbg !3942
  br i1 %46, label %47, label %14, !dbg !3943, !llvm.loop !3944

47:                                               ; preds = %45, %24, %42
  ret void, !dbg !3946
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_UpdateLines(ptr noundef %0) local_unnamed_addr #0 !dbg !3947 {
  %2 = alloca %struct.EftAcVec, align 16, !DIAssignID !3990
    #dbg_assign(i1 poison, !3953, !DIExpression(), !3990, ptr %2, !DIExpression(), !3991)
  %3 = alloca %struct.EftAcVec, align 16, !DIAssignID !3992
    #dbg_assign(i1 poison, !3954, !DIExpression(), !3992, ptr %3, !DIExpression(), !3991)
    #dbg_value(ptr %0, !3949, !DIExpression(), !3991)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3993
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3994
    #dbg_value(ptr addrspace(271) %5, !3950, !DIExpression(), !3991)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !3995
    #dbg_value(ptr addrspace(271) %6, !3951, !DIExpression(), !3991)
    #dbg_value(float 0.000000e+00, !3952, !DIExpression(), !3991)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3996
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, i8 0, i64 16, i1 false), !dbg !3997, !DIAssignID !3998
    #dbg_assign(i8 0, !3953, !DIExpression(), !3998, ptr %2, !DIExpression(), !3991)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !3999
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, i8 0, i64 16, i1 false), !dbg !4000, !DIAssignID !4001
    #dbg_assign(i8 0, !3954, !DIExpression(), !4001, ptr %3, !DIExpression(), !3991)
    #dbg_value(float poison, !3955, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3991)
    #dbg_value(float poison, !3955, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3991)
    #dbg_value(float poison, !3955, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3991)
    #dbg_value(float 0.000000e+00, !3956, !DIExpression(), !3991)
    #dbg_value(float 1.000000e+00, !3957, !DIExpression(), !3991)
    #dbg_value(float 0.000000e+00, !3958, !DIExpression(), !3991)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 169, !dbg !4002
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !4003
  switch i8 %8, label %43 [
    i8 0, label %9
    i8 1, label %20
  ], !dbg !4004

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !4005
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !4007
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !4007
  %13 = fneg float %12, !dbg !4008
  %14 = tail call float @Mathf_Asin(float noundef %13) #11, !dbg !4009
  %15 = tail call float @EftMath_WrapAngle(float noundef %14) #11, !dbg !4010
    #dbg_value(float %15, !3956, !DIExpression(), !3991)
  %16 = load float, ptr addrspace(271) %10, align 16, !dbg !4011
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !4012
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !4012
  %19 = tail call float @Port_atan2f(float noundef %16, float noundef %18) #11, !dbg !4013
    #dbg_value(float %42, !3958, !DIExpression(), !3991)
  br label %39, !dbg !4014

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !4015
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !4016
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !4016
  %24 = fneg float %23, !dbg !4017
  %25 = tail call float @Mathf_Asin(float noundef %24) #11, !dbg !4018
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !4019
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !4020
  %28 = fmul float %27, 0x400921FB40000000, !dbg !4021
  %29 = fadd float %25, %28, !dbg !4022
  %30 = tail call float @EftMath_WrapAngle(float noundef %29) #11, !dbg !4023
    #dbg_value(float %30, !3956, !DIExpression(), !3991)
  %31 = load float, ptr addrspace(271) %21, align 16, !dbg !4024
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !4025
  %33 = load float, ptr addrspace(271) %32, align 8, !dbg !4025
  %34 = tail call float @Port_atan2f(float noundef %31, float noundef %33) #11, !dbg !4026
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 136, !dbg !4027
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !4027
  %37 = fmul float %36, 0x400921FB40000000, !dbg !4028
  %38 = fadd float %34, %37, !dbg !4029
    #dbg_value(float %42, !3958, !DIExpression(), !3991)
  br label %39, !dbg !4030

39:                                               ; preds = %9, %20
  %40 = phi float [ %38, %20 ], [ %19, %9 ]
  %41 = phi float [ %30, %20 ], [ %15, %9 ]
  %42 = tail call float @EftMath_WrapAngle(float noundef %40) #11, !dbg !4031
  br label %43, !dbg !4032

43:                                               ; preds = %39, %1
  %44 = phi float [ 0.000000e+00, %1 ], [ %42, %39 ], !dbg !3991
  %45 = phi float [ 0.000000e+00, %1 ], [ %41, %39 ], !dbg !3991
    #dbg_value(float %45, !3956, !DIExpression(), !3991)
    #dbg_value(float %44, !3958, !DIExpression(), !3991)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !4032
  %47 = load ptr addrspace(271), ptr %46, align 16, !dbg !4033
    #dbg_value(ptr addrspace(271) %47, !3959, !DIExpression(), !3991)
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !4034
  br i1 %48, label %487, label %49, !dbg !4035

49:                                               ; preds = %43
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 180
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 380
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 388
  br label %55, !dbg !4035

55:                                               ; preds = %49, %483
  %56 = phi ptr addrspace(271) [ %47, %49 ], [ %485, %483 ]
    #dbg_value(ptr addrspace(271) %56, !3959, !DIExpression(), !3991)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 260, !dbg !4036
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !4036
  %59 = fcmp ogt float %58, 0.000000e+00, !dbg !4038
  br i1 %59, label %60, label %62, !dbg !4039

60:                                               ; preds = %55
  %61 = fadd float %58, -1.000000e+00, !dbg !4040
  store float %61, ptr addrspace(271) %57, align 4, !dbg !4042
  br label %483, !dbg !4043

62:                                               ; preds = %55
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 268, !dbg !4044
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !4044
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 264, !dbg !4045
  %66 = load float, ptr addrspace(271) %65, align 8, !dbg !4045
  %67 = fdiv float %64, %66, !dbg !4046
  %68 = fcmp olt float %67, 0.000000e+00, !dbg !4047
  br i1 %68, label %72, label %69, !dbg !4048

69:                                               ; preds = %62
  %70 = fcmp ogt float %67, 1.000000e+00, !dbg !4049
  br i1 %70, label %72, label %71, !dbg !4050

71:                                               ; preds = %69
  br label %72, !dbg !4051

72:                                               ; preds = %71, %69, %62
  %73 = phi float [ 0.000000e+00, %62 ], [ %67, %71 ], [ 1.000000e+00, %69 ], !dbg !4052
    #dbg_value(float %73, !3952, !DIExpression(), !3991)
  %74 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !4053
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 24, !dbg !4055
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !4055
  %77 = fcmp olt float %73, %76, !dbg !4056
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 276, !dbg !4057
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !4057
  %80 = and i32 %79, 4096, !dbg !4057
  %81 = icmp eq i32 %80, 0, !dbg !4057
  br i1 %77, label %82, label %110, !dbg !4058

82:                                               ; preds = %72
  br i1 %81, label %89, label %83, !dbg !4059

83:                                               ; preds = %82
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 172, !dbg !4062
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !4064
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 148, !dbg !4065
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !4066
  %88 = fadd float %85, %87, !dbg !4067
  store float %88, ptr addrspace(271) %86, align 4, !dbg !4068
  br label %89, !dbg !4069

89:                                               ; preds = %83, %82
  %90 = and i32 %79, 2048, !dbg !4070
  %91 = icmp eq i32 %90, 0, !dbg !4072
  br i1 %91, label %98, label %92, !dbg !4073

92:                                               ; preds = %89
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 180, !dbg !4074
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !4076
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 152, !dbg !4077
  %96 = load float, ptr addrspace(271) %95, align 8, !dbg !4078
  %97 = fadd float %94, %96, !dbg !4079
  store float %97, ptr addrspace(271) %95, align 8, !dbg !4080
  br label %98, !dbg !4081

98:                                               ; preds = %92, %89
  %99 = and i32 %79, 512, !dbg !4082
  %100 = icmp eq i32 %99, 0, !dbg !4084
  br i1 %100, label %107, label %101, !dbg !4085

101:                                              ; preds = %98
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 188, !dbg !4086
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !4088
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 160, !dbg !4089
  %105 = load float, ptr addrspace(271) %104, align 16, !dbg !4090
  %106 = fadd float %103, %105, !dbg !4091
  store float %106, ptr addrspace(271) %104, align 16, !dbg !4092
  br label %107, !dbg !4093

107:                                              ; preds = %101, %98
  %108 = and i32 %79, 1024, !dbg !4094
  %109 = icmp eq i32 %108, 0, !dbg !4096
  br i1 %109, label %145, label %138, !dbg !4097

110:                                              ; preds = %72
  br i1 %81, label %117, label %111, !dbg !4098

111:                                              ; preds = %110
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 176, !dbg !4101
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !4101
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 148, !dbg !4103
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !4104
  %116 = fadd float %113, %115, !dbg !4105
  store float %116, ptr addrspace(271) %114, align 4, !dbg !4106
  br label %117, !dbg !4107

117:                                              ; preds = %111, %110
  %118 = and i32 %79, 2048, !dbg !4108
  %119 = icmp eq i32 %118, 0, !dbg !4110
  br i1 %119, label %126, label %120, !dbg !4111

120:                                              ; preds = %117
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 184, !dbg !4112
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !4112
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 152, !dbg !4114
  %124 = load float, ptr addrspace(271) %123, align 8, !dbg !4115
  %125 = fadd float %122, %124, !dbg !4116
  store float %125, ptr addrspace(271) %123, align 8, !dbg !4117
  br label %126, !dbg !4118

126:                                              ; preds = %120, %117
  %127 = and i32 %79, 512, !dbg !4119
  %128 = icmp eq i32 %127, 0, !dbg !4121
  br i1 %128, label %135, label %129, !dbg !4122

129:                                              ; preds = %126
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 192, !dbg !4123
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !4123
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 160, !dbg !4125
  %133 = load float, ptr addrspace(271) %132, align 16, !dbg !4126
  %134 = fadd float %131, %133, !dbg !4127
  store float %134, ptr addrspace(271) %132, align 16, !dbg !4128
  br label %135, !dbg !4129

135:                                              ; preds = %129, %126
  %136 = and i32 %79, 1024, !dbg !4130
  %137 = icmp eq i32 %136, 0, !dbg !4132
  br i1 %137, label %145, label %138, !dbg !4133

138:                                              ; preds = %135, %107
  %139 = phi i32 [ 164, %107 ], [ 168, %135 ]
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 %139, !dbg !4057
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !4057
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 144, !dbg !4057
  %143 = load float, ptr addrspace(271) %142, align 16, !dbg !4057
  %144 = fadd float %141, %143, !dbg !4057
  store float %144, ptr addrspace(271) %142, align 16, !dbg !4057
  br label %145, !dbg !4134

145:                                              ; preds = %138, %135, %107
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 276, !dbg !4134
  %147 = and i32 %79, 8192, !dbg !4135
  %148 = icmp eq i32 %147, 0, !dbg !4136
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 148, !dbg !4137
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !4137
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 156, !dbg !4137
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !4137
  %153 = fneg float %150, !dbg !4138
  %154 = select i1 %148, float %150, float %153, !dbg !4138
  %155 = fadd float %152, %154, !dbg !4138
  store float %155, ptr addrspace(271) %151, align 4, !dbg !4137
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 156, !dbg !4139
  %157 = call float @EftMath_WrapAngle(float noundef %155) #11, !dbg !4140
  store float %157, ptr addrspace(271) %156, align 4, !dbg !4141
  %158 = load i8, ptr addrspace(271) %7, align 1, !dbg !4142
  switch i8 %158, label %210 [
    i8 0, label %159
    i8 1, label %179
  ], !dbg !4143

159:                                              ; preds = %145
  %160 = call float @Port_cosf(float noundef %157) #11, !dbg !4144
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 152, !dbg !4146
  %162 = load float, ptr addrspace(271) %161, align 8, !dbg !4146
  %163 = fmul float %160, %162, !dbg !4147
  %164 = load float, ptr addrspace(271) %50, align 16, !dbg !4148
  %165 = fmul float %163, %164, !dbg !4149
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 48, !dbg !4150
  store float %165, ptr addrspace(271) %166, align 16, !dbg !4151
  %167 = load float, ptr addrspace(271) %156, align 4, !dbg !4152
  %168 = call float @Port_sinf(float noundef %167) #11, !dbg !4153
  %169 = load float, ptr addrspace(271) %161, align 8, !dbg !4154
  %170 = fmul float %168, %169, !dbg !4155
  %171 = load float, ptr addrspace(271) %50, align 16, !dbg !4156
  %172 = fmul float %170, %171, !dbg !4157
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 52, !dbg !4158
  store float %172, ptr addrspace(271) %173, align 4, !dbg !4159
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 160, !dbg !4160
  %175 = load float, ptr addrspace(271) %174, align 16, !dbg !4160
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 56, !dbg !4161
  %177 = load float, ptr addrspace(271) %176, align 8, !dbg !4162
  %178 = fadd float %175, %177, !dbg !4163
  store float %178, ptr addrspace(271) %176, align 8, !dbg !4164
  br label %208, !dbg !4165

179:                                              ; preds = %145
  %180 = call float @Port_cosf(float noundef %157) #11, !dbg !4166
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 152, !dbg !4167
  %182 = load float, ptr addrspace(271) %181, align 8, !dbg !4167
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 244, !dbg !4168
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !4168
  %185 = call float @Port_cosf(float noundef %184) #11, !dbg !4169
  %186 = fmul float %182, %185, !dbg !4170
  %187 = fmul float %180, %186, !dbg !4171
  %188 = load float, ptr addrspace(271) %50, align 16, !dbg !4172
  %189 = fmul float %188, %187, !dbg !4173
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 48, !dbg !4174
  store float %189, ptr addrspace(271) %190, align 16, !dbg !4175
  %191 = load float, ptr addrspace(271) %156, align 4, !dbg !4176
  %192 = call float @Port_sinf(float noundef %191) #11, !dbg !4177
  %193 = load float, ptr addrspace(271) %181, align 8, !dbg !4178
  %194 = load float, ptr addrspace(271) %183, align 4, !dbg !4179
  %195 = call float @Port_cosf(float noundef %194) #11, !dbg !4180
  %196 = fmul float %193, %195, !dbg !4181
  %197 = fmul float %192, %196, !dbg !4182
  %198 = load float, ptr addrspace(271) %50, align 16, !dbg !4183
  %199 = fmul float %198, %197, !dbg !4184
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 52, !dbg !4185
  store float %199, ptr addrspace(271) %200, align 4, !dbg !4186
  %201 = load float, ptr addrspace(271) %183, align 4, !dbg !4187
  %202 = call float @Port_sinf(float noundef %201) #11, !dbg !4188
  %203 = load float, ptr addrspace(271) %181, align 8, !dbg !4189
  %204 = fmul float %202, %203, !dbg !4190
  %205 = load float, ptr addrspace(271) %50, align 16, !dbg !4191
  %206 = fmul float %204, %205, !dbg !4192
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 56, !dbg !4193
  store float %206, ptr addrspace(271) %207, align 8, !dbg !4194
  br label %208, !dbg !4195

208:                                              ; preds = %159, %179
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 60, !dbg !4196
  store float 1.000000e+00, ptr addrspace(271) %209, align 4, !dbg !4196
  br label %210, !dbg !4197

210:                                              ; preds = %208, %145
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 48, !dbg !4197
  %212 = addrspacecast ptr addrspace(271) %211 to ptr, !dbg !4198
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %212) #11, !dbg !4199
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 80, !dbg !4200
  %214 = addrspacecast ptr addrspace(271) %213 to ptr, !dbg !4201
  %215 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !4202
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 7776, !dbg !4203
  %217 = addrspacecast ptr addrspace(271) %216 to ptr, !dbg !4204
  call void @Mtx_RotateX(ptr noundef %214, ptr noundef %217, float noundef %45) #11, !dbg !4205
  call void @Mtx_RotateY(ptr noundef %214, ptr noundef %214, float noundef %44) #11, !dbg !4206
  call void @Mtx_Translate(ptr noundef %214, ptr noundef %214, ptr noundef nonnull %51) #11, !dbg !4207
    #dbg_value(float 0.000000e+00, !3964, !DIExpression(), !3991)
  %218 = load i32, ptr addrspace(271) %52, align 4, !dbg !4208
  %219 = and i32 %218, 32, !dbg !4210
  %220 = icmp eq i32 %219, 0, !dbg !4211
  br i1 %220, label %267, label %221, !dbg !4212

221:                                              ; preds = %210
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 220, !dbg !4213
  %223 = load float, ptr addrspace(271) %222, align 4, !dbg !4213
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 224, !dbg !4215
  %225 = load float, ptr addrspace(271) %224, align 16, !dbg !4215
  %226 = fdiv float %223, %225, !dbg !4216
  %227 = fcmp olt float %226, 0.000000e+00, !dbg !4217
  br i1 %227, label %231, label %228, !dbg !4218

228:                                              ; preds = %221
  %229 = fcmp ogt float %226, 1.000000e+00, !dbg !4219
  br i1 %229, label %231, label %230, !dbg !4220

230:                                              ; preds = %228
  br label %231, !dbg !4221

231:                                              ; preds = %230, %228, %221
  %232 = phi float [ 0.000000e+00, %221 ], [ %226, %230 ], [ 1.000000e+00, %228 ], !dbg !4222
    #dbg_value(float %232, !3964, !DIExpression(), !3991)
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 196, !dbg !4223
  %234 = load float, ptr addrspace(271) %233, align 4, !dbg !4224
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 208, !dbg !4225
  %236 = load float, ptr addrspace(271) %235, align 16, !dbg !4226
  %237 = fmul float %232, %236, !dbg !4227
  %238 = fadd float %234, %237, !dbg !4228
    #dbg_value(float %238, !3955, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3991)
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 200, !dbg !4229
  %240 = load float, ptr addrspace(271) %239, align 8, !dbg !4229
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 212, !dbg !4230
  %242 = load float, ptr addrspace(271) %241, align 4, !dbg !4230
  %243 = fmul float %232, %242, !dbg !4231
  %244 = fadd float %240, %243, !dbg !4232
    #dbg_value(float %244, !3955, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3991)
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 204, !dbg !4233
  %246 = load float, ptr addrspace(271) %245, align 4, !dbg !4233
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 216, !dbg !4234
  %248 = load float, ptr addrspace(271) %247, align 8, !dbg !4234
  %249 = fmul float %232, %248, !dbg !4235
  %250 = fadd float %246, %249, !dbg !4236
    #dbg_value(float %250, !3955, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3991)
  %251 = load i32, ptr addrspace(271) %146, align 4, !dbg !4237
  %252 = and i32 %251, 65536, !dbg !4239
  %253 = icmp eq i32 %252, 0, !dbg !4240
  %254 = select i1 %253, float 1.000000e+00, float -1.000000e+00, !dbg !4241
  %255 = fadd float %223, %254, !dbg !4241
  store float %255, ptr addrspace(271) %222, align 4, !dbg !4242
  %256 = fcmp olt float %255, 0.000000e+00, !dbg !4243
  br i1 %256, label %257, label %259, !dbg !4245

257:                                              ; preds = %231
  %258 = xor i32 %251, 65536, !dbg !4246
  store i32 %258, ptr addrspace(271) %146, align 4, !dbg !4248
  br label %265, !dbg !4249

259:                                              ; preds = %231
  %260 = fcmp ult float %255, %225, !dbg !4250
  br i1 %260, label %267, label %261, !dbg !4251

261:                                              ; preds = %259
  %262 = xor i32 %251, 65536, !dbg !4252
  store i32 %262, ptr addrspace(271) %146, align 4, !dbg !4253
  %263 = fcmp olt float %225, %255, !dbg !4254
  %264 = select i1 %263, float %225, float %255, !dbg !4255
  br label %265, !dbg !4255

265:                                              ; preds = %257, %261
  %266 = phi float [ 0.000000e+00, %257 ], [ %264, %261 ], !dbg !4256
  store float %266, ptr addrspace(271) %222, align 4, !dbg !4257
  br label %267, !dbg !4258

267:                                              ; preds = %210, %259, %265
  %268 = phi float [ %238, %265 ], [ %238, %259 ], [ 1.000000e+00, %210 ], !dbg !4259
  %269 = phi float [ %244, %265 ], [ %244, %259 ], [ 1.000000e+00, %210 ], !dbg !4259
  %270 = phi float [ %250, %265 ], [ %250, %259 ], [ 1.000000e+00, %210 ], !dbg !4259
    #dbg_value(float %270, !3955, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3991)
    #dbg_value(float %269, !3955, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3991)
    #dbg_value(float %268, !3955, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3991)
    #dbg_value(float 1.000000e+00, !3962, !DIExpression(), !3991)
    #dbg_value(float 0.000000e+00, !3961, !DIExpression(), !3991)
  %271 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !4260
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 16, !dbg !4262
  %273 = load float, ptr addrspace(271) %272, align 4, !dbg !4262
  %274 = fcmp olt float %73, %273, !dbg !4263
  br i1 %274, label %275, label %282, !dbg !4264

275:                                              ; preds = %267
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 248, !dbg !4265
  %277 = load float, ptr addrspace(271) %276, align 8, !dbg !4265
  %278 = fcmp ogt float %277, 0.000000e+00, !dbg !4268
  br i1 %278, label %279, label %282, !dbg !4269

279:                                              ; preds = %275
  %280 = load float, ptr addrspace(271) %63, align 4, !dbg !4270
  %281 = fdiv float %280, %277, !dbg !4272
    #dbg_value(float %281, !3961, !DIExpression(), !3991)
  br label %282, !dbg !4273

282:                                              ; preds = %267, %275, %279
  %283 = phi float [ %281, %279 ], [ 1.000000e+00, %275 ], [ 1.000000e+00, %267 ], !dbg !4274
    #dbg_value(float %283, !3961, !DIExpression(), !3991)
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 20, !dbg !4275
  %285 = load float, ptr addrspace(271) %284, align 4, !dbg !4275
  %286 = fcmp ugt float %285, %73, !dbg !4277
  br i1 %286, label %298, label %287, !dbg !4278

287:                                              ; preds = %282
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 252, !dbg !4279
  %289 = load float, ptr addrspace(271) %288, align 4, !dbg !4279
  %290 = fcmp ogt float %289, 0.000000e+00, !dbg !4282
  br i1 %290, label %291, label %298, !dbg !4283

291:                                              ; preds = %287
  %292 = load float, ptr addrspace(271) %63, align 4, !dbg !4284
  %293 = load float, ptr addrspace(271) %65, align 8, !dbg !4286
  %294 = fsub float %293, %289, !dbg !4287
  %295 = fsub float %292, %294, !dbg !4288
  %296 = fdiv float %295, %289, !dbg !4289
  %297 = fsub float 1.000000e+00, %296, !dbg !4290
    #dbg_value(float %297, !3961, !DIExpression(), !3991)
  br label %298, !dbg !4291

298:                                              ; preds = %287, %291, %282
  %299 = phi float [ %297, %291 ], [ %283, %282 ], [ 0.000000e+00, %287 ], !dbg !4292
    #dbg_value(float %299, !3961, !DIExpression(), !3991)
  %300 = load i32, ptr %53, align 4, !dbg !4293
  %301 = and i32 %300, 32, !dbg !4295
  %302 = icmp eq i32 %301, 0, !dbg !4296
  br i1 %302, label %320, label %303, !dbg !4297

303:                                              ; preds = %298
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 256, !dbg !4298
  %305 = load float, ptr addrspace(271) %304, align 16, !dbg !4298
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 252, !dbg !4300
  %307 = load float, ptr addrspace(271) %306, align 4, !dbg !4300
  %308 = fdiv float %305, %307, !dbg !4301
  %309 = fcmp olt float %308, 0.000000e+00, !dbg !4302
  br i1 %309, label %313, label %310, !dbg !4303

310:                                              ; preds = %303
  %311 = fcmp ogt float %308, 1.000000e+00, !dbg !4304
  br i1 %311, label %313, label %312, !dbg !4305

312:                                              ; preds = %310
  br label %313, !dbg !4306

313:                                              ; preds = %312, %310, %303
  %314 = phi float [ 0.000000e+00, %303 ], [ %308, %312 ], [ 1.000000e+00, %310 ], !dbg !4307
    #dbg_value(float %314, !3962, !DIExpression(), !3991)
  %315 = fadd float %305, -1.000000e+00, !dbg !4308
  store float %315, ptr addrspace(271) %304, align 16, !dbg !4309
  %316 = fcmp ugt float %315, 0.000000e+00, !dbg !4310
  br i1 %316, label %320, label %317, !dbg !4312

317:                                              ; preds = %313
  %318 = load i32, ptr addrspace(271) %146, align 4, !dbg !4313
  %319 = or i32 %318, 8, !dbg !4315
  store i32 %319, ptr addrspace(271) %146, align 4, !dbg !4316
  br label %320, !dbg !4317

320:                                              ; preds = %313, %317, %298
  %321 = phi float [ %314, %317 ], [ %314, %313 ], [ 1.000000e+00, %298 ], !dbg !4292
    #dbg_value(float %321, !3962, !DIExpression(), !3991)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 232, !dbg !4318
  %323 = load float, ptr addrspace(271) %322, align 8, !dbg !4318
  %324 = fcmp ogt float %323, 0.000000e+00, !dbg !4320
  br i1 %324, label %325, label %333, !dbg !4321

325:                                              ; preds = %320
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 228, !dbg !4322
  %327 = load float, ptr addrspace(271) %326, align 4, !dbg !4322
  %328 = fdiv float %327, %323, !dbg !4324
  %329 = fcmp olt float %328, 0.000000e+00, !dbg !4325
  br i1 %329, label %333, label %330, !dbg !4326

330:                                              ; preds = %325
  %331 = fcmp ogt float %328, 1.000000e+00, !dbg !4327
  br i1 %331, label %333, label %332, !dbg !4328

332:                                              ; preds = %330
  br label %333, !dbg !4329

333:                                              ; preds = %320, %325, %330, %332
  %334 = phi float [ 1.000000e+00, %330 ], [ 0.000000e+00, %325 ], [ %328, %332 ], [ 1.000000e+00, %320 ], !dbg !4330
    #dbg_value(float %334, !3963, !DIExpression(), !3991)
  %335 = load i32, ptr addrspace(271) %146, align 4, !dbg !4331
  %336 = and i32 %335, 256, !dbg !4333
  %337 = icmp eq i32 %336, 0, !dbg !4334
  %338 = load float, ptr addrspace(271) %56, align 16, !dbg !4335
  br i1 %337, label %356, label %339, !dbg !4336

339:                                              ; preds = %333
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !4337
  %341 = load float, ptr addrspace(271) %340, align 16, !dbg !4339
  %342 = fmul float %334, %341, !dbg !4340
  %343 = fadd float %338, %342, !dbg !4341
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !4342
  %345 = load float, ptr addrspace(271) %344, align 4, !dbg !4342
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 20, !dbg !4343
  %347 = load float, ptr addrspace(271) %346, align 4, !dbg !4343
  %348 = fmul float %334, %347, !dbg !4344
  %349 = fadd float %345, %348, !dbg !4345
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !4346
  %351 = load float, ptr addrspace(271) %350, align 8, !dbg !4346
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 24, !dbg !4347
  %353 = load float, ptr addrspace(271) %352, align 8, !dbg !4347
  %354 = fmul float %334, %353, !dbg !4348
  %355 = fadd float %351, %354, !dbg !4349
  br label %364, !dbg !4350

356:                                              ; preds = %333
  %357 = fmul float %334, %338, !dbg !4351
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !4353
  %359 = load float, ptr addrspace(271) %358, align 4, !dbg !4353
  %360 = fmul float %334, %359, !dbg !4354
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !4355
  %362 = load float, ptr addrspace(271) %361, align 8, !dbg !4355
  %363 = fmul float %334, %362, !dbg !4356
  br label %364

364:                                              ; preds = %356, %339
  %365 = phi float [ %357, %356 ], [ %343, %339 ]
  %366 = phi float [ %360, %356 ], [ %349, %339 ]
  %367 = phi float [ %363, %356 ], [ %355, %339 ]
  %368 = fmul float %270, %367, !dbg !4335
  %369 = fmul float %269, %366, !dbg !4335
  %370 = fmul float %268, %365, !dbg !4335
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 32, !dbg !4335
  store float %370, ptr addrspace(271) %371, align 16, !dbg !4335
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 36, !dbg !4335
  store float %369, ptr addrspace(271) %372, align 4, !dbg !4335
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 40, !dbg !4335
  store float %368, ptr addrspace(271) %373, align 8, !dbg !4335
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 236, !dbg !4357
  %375 = load float, ptr addrspace(271) %374, align 4, !dbg !4357
  %376 = fcmp ugt float %375, %73, !dbg !4359
  br i1 %376, label %385, label %377, !dbg !4360

377:                                              ; preds = %364
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 240, !dbg !4361
  %379 = load float, ptr addrspace(271) %378, align 16, !dbg !4361
  %380 = fcmp olt float %73, %379, !dbg !4362
  br i1 %380, label %381, label %385, !dbg !4363

381:                                              ; preds = %377
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 228, !dbg !4364
  %383 = load float, ptr addrspace(271) %382, align 4, !dbg !4366
  %384 = fadd float %383, 1.000000e+00, !dbg !4367
  store float %384, ptr addrspace(271) %382, align 4, !dbg !4368
  br label %385, !dbg !4369

385:                                              ; preds = %381, %377, %364
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !4370
  %387 = load float, ptr addrspace(271) %386, align 4, !dbg !4370
  %388 = fmul float %299, %387, !dbg !4371
  %389 = fmul float %321, %388, !dbg !4372
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 44, !dbg !4373
  store float %389, ptr addrspace(271) %390, align 4, !dbg !4374
  %391 = fcmp ugt float %389, 0.000000e+00, !dbg !4375
  br i1 %391, label %397, label %392, !dbg !4377

392:                                              ; preds = %385
  %393 = load i32, ptr %53, align 4, !dbg !4378
  %394 = lshr i32 %393, 2, !dbg !4379
  %395 = and i32 %394, 8, !dbg !4379
  %396 = or i32 %335, %395, !dbg !4379
  br label %397, !dbg !4379

397:                                              ; preds = %392, %385
  %398 = phi i32 [ %335, %385 ], [ %396, %392 ]
  %399 = fcmp ogt float %389, 0.000000e+00, !dbg !4380
  br i1 %399, label %400, label %406, !dbg !4382

400:                                              ; preds = %397
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 144, !dbg !4383
  %402 = load float, ptr addrspace(271) %401, align 16, !dbg !4383
  %403 = fcmp ogt float %402, 0.000000e+00, !dbg !4384
  br i1 %403, label %404, label %406, !dbg !4385

404:                                              ; preds = %400
  %405 = or i32 %398, 128, !dbg !4386
  br label %408, !dbg !4388

406:                                              ; preds = %400, %397
  %407 = and i32 %398, -129, !dbg !4389
  br label %408

408:                                              ; preds = %406, %404
  %409 = phi i32 [ %407, %406 ], [ %405, %404 ], !dbg !4391
  store i32 %409, ptr addrspace(271) %146, align 4, !dbg !4391
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 280, !dbg !4392
    #dbg_value(ptr addrspace(271) poison, !3960, !DIExpression(), !3991)
  %411 = load ptr addrspace(271), ptr addrspace(271) %410, align 4, !dbg !4393
  %412 = icmp eq ptr addrspace(271) %411, null, !dbg !4394
  br i1 %412, label %419, label %413, !dbg !4396

413:                                              ; preds = %408, %413
  %414 = phi ptr addrspace(271) [ %417, %413 ], [ %411, %408 ]
  %415 = addrspacecast ptr addrspace(271) %414 to ptr, !dbg !4397
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %415) #11, !dbg !4399
  call void @Vec4_Copy(ptr noundef %415, ptr noundef nonnull %3) #11, !dbg !4400
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %2) #11, !dbg !4401
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 36, !dbg !4402
    #dbg_value(ptr addrspace(271) poison, !3960, !DIExpression(), !3991)
  %417 = load ptr addrspace(271), ptr addrspace(271) %416, align 4, !dbg !4403
    #dbg_value(ptr addrspace(271) %417, !3960, !DIExpression(), !3991)
  %418 = icmp eq ptr addrspace(271) %417, null, !dbg !4404
  br i1 %418, label %419, label %413, !dbg !4405, !llvm.loop !4406

419:                                              ; preds = %413, %408
  %420 = load float, ptr addrspace(271) %63, align 4, !dbg !4409
  %421 = fadd float %420, 1.000000e+00, !dbg !4410
  store float %421, ptr addrspace(271) %63, align 4, !dbg !4411
  %422 = load float, ptr addrspace(271) %65, align 8, !dbg !4412
  %423 = fcmp ugt float %422, %421, !dbg !4413
  br i1 %423, label %424, label %428, !dbg !4414

424:                                              ; preds = %419
  %425 = load i32, ptr addrspace(271) %146, align 4, !dbg !4415
  %426 = and i32 %425, 8, !dbg !4416
  %427 = icmp eq i32 %426, 0, !dbg !4417
  br i1 %427, label %483, label %428, !dbg !4418

428:                                              ; preds = %424, %419
    #dbg_value(ptr addrspace(271) poison, !3960, !DIExpression(), !3991)
  %429 = load ptr addrspace(271), ptr addrspace(271) %410, align 4, !dbg !4419
  %430 = icmp eq ptr addrspace(271) %429, null, !dbg !4420
  br i1 %430, label %461, label %431, !dbg !4421

431:                                              ; preds = %428
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 284
  br label %433, !dbg !4421

433:                                              ; preds = %431, %457
  %434 = phi ptr addrspace(271) [ %429, %431 ], [ %459, %457 ]
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %434, i32 32, !dbg !4422
  store i32 0, ptr addrspace(271) %435, align 16, !dbg !4423
  %436 = load ptr addrspace(271), ptr addrspace(271) %410, align 8, !dbg !4424
  %437 = icmp eq ptr addrspace(271) %436, null, !dbg !4425
  br i1 %437, label %457, label %438, !dbg !4426

438:                                              ; preds = %433
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %434, i32 40, !dbg !4427
  %440 = load ptr addrspace(271), ptr addrspace(271) %439, align 8, !dbg !4428
    #dbg_value(ptr addrspace(271) %440, !3970, !DIExpression(), !4429)
  %441 = icmp eq ptr addrspace(271) %440, null, !dbg !4430
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %434, i32 36, !dbg !4431
  %443 = load ptr addrspace(271), ptr addrspace(271) %442, align 4, !dbg !4432
  %444 = icmp eq ptr addrspace(271) %443, null, !dbg !4433
  br i1 %441, label %445, label %449, !dbg !4434

445:                                              ; preds = %438
    #dbg_value(ptr addrspace(271) %443, !3977, !DIExpression(), !4435)
  br i1 %444, label %446, label %447, !dbg !4436

446:                                              ; preds = %445
  store ptr addrspace(271) null, ptr addrspace(271) %410, align 8, !dbg !4438
  store ptr addrspace(271) null, ptr addrspace(271) %432, align 4, !dbg !4440
  br label %457, !dbg !4441

447:                                              ; preds = %445
  store ptr addrspace(271) %443, ptr addrspace(271) %410, align 8, !dbg !4442
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 40, !dbg !4444
  store ptr addrspace(271) null, ptr addrspace(271) %448, align 8, !dbg !4445
  br label %457

449:                                              ; preds = %438
    #dbg_value(ptr addrspace(271) %443, !3980, !DIExpression(), !4446)
  br i1 %444, label %450, label %452, !dbg !4447

450:                                              ; preds = %449
  store ptr addrspace(271) %440, ptr addrspace(271) %432, align 4, !dbg !4449
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %440, i32 36, !dbg !4451
  store ptr addrspace(271) null, ptr addrspace(271) %451, align 4, !dbg !4452
  br label %457, !dbg !4453

452:                                              ; preds = %449
  %453 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 40, !dbg !4454
  store ptr addrspace(271) %440, ptr addrspace(271) %453, align 8, !dbg !4456
  %454 = load ptr addrspace(271), ptr addrspace(271) %442, align 4, !dbg !4457
  %455 = load ptr addrspace(271), ptr addrspace(271) %439, align 8, !dbg !4458
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %455, i32 36, !dbg !4459
  store ptr addrspace(271) %454, ptr addrspace(271) %456, align 4, !dbg !4460
  br label %457

457:                                              ; preds = %447, %446, %452, %450, %433
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %434, i32 36, !dbg !4461
    #dbg_value(ptr addrspace(271) poison, !3960, !DIExpression(), !3991)
  %459 = load ptr addrspace(271), ptr addrspace(271) %458, align 4, !dbg !4462
    #dbg_value(ptr addrspace(271) %459, !3960, !DIExpression(), !3991)
  %460 = icmp eq ptr addrspace(271) %459, null, !dbg !4463
  br i1 %460, label %461, label %433, !dbg !4464, !llvm.loop !4465

461:                                              ; preds = %457, %428
  store i32 0, ptr addrspace(271) %146, align 4, !dbg !4468
  %462 = load ptr addrspace(271), ptr %46, align 16, !dbg !4469
  %463 = icmp eq ptr addrspace(271) %462, null, !dbg !4470
  br i1 %463, label %483, label %464, !dbg !4471

464:                                              ; preds = %461
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 292, !dbg !4472
  %466 = load ptr addrspace(271), ptr addrspace(271) %465, align 4, !dbg !4473
    #dbg_value(ptr addrspace(271) %466, !3982, !DIExpression(), !4474)
  %467 = icmp eq ptr addrspace(271) %466, null, !dbg !4475
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 288, !dbg !4476
  %469 = load ptr addrspace(271), ptr addrspace(271) %468, align 16, !dbg !4477
  %470 = icmp eq ptr addrspace(271) %469, null, !dbg !4478
  br i1 %467, label %471, label %475, !dbg !4479

471:                                              ; preds = %464
    #dbg_value(ptr addrspace(271) %469, !3985, !DIExpression(), !4480)
  br i1 %470, label %472, label %473, !dbg !4481

472:                                              ; preds = %471
  store ptr addrspace(271) null, ptr %46, align 16, !dbg !4483
  store ptr addrspace(271) null, ptr %54, align 4, !dbg !4485
  br label %483, !dbg !4486

473:                                              ; preds = %471
  store ptr addrspace(271) %469, ptr %46, align 16, !dbg !4487
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 292, !dbg !4489
  store ptr addrspace(271) null, ptr addrspace(271) %474, align 4, !dbg !4490
  br label %483

475:                                              ; preds = %464
    #dbg_value(ptr addrspace(271) %469, !3988, !DIExpression(), !4491)
  br i1 %470, label %476, label %478, !dbg !4492

476:                                              ; preds = %475
  store ptr addrspace(271) %466, ptr %54, align 4, !dbg !4494
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %466, i32 288, !dbg !4496
  store ptr addrspace(271) null, ptr addrspace(271) %477, align 16, !dbg !4497
  br label %483, !dbg !4498

478:                                              ; preds = %475
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 292, !dbg !4499
  store ptr addrspace(271) %466, ptr addrspace(271) %479, align 4, !dbg !4501
  %480 = load ptr addrspace(271), ptr addrspace(271) %468, align 16, !dbg !4502
  %481 = load ptr addrspace(271), ptr addrspace(271) %465, align 4, !dbg !4503
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %481, i32 288, !dbg !4504
  store ptr addrspace(271) %480, ptr addrspace(271) %482, align 16, !dbg !4505
  br label %483

483:                                              ; preds = %473, %472, %478, %476, %424, %461, %60
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 288, !dbg !4506
  %485 = load ptr addrspace(271), ptr addrspace(271) %484, align 16, !dbg !4507
    #dbg_value(ptr addrspace(271) %485, !3959, !DIExpression(), !3991)
  %486 = icmp eq ptr addrspace(271) %485, null, !dbg !4508
  br i1 %486, label %487, label %55, !dbg !4509, !llvm.loop !4510

487:                                              ; preds = %483, %43
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !4513
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !4513
  ret void, !dbg !4514
}

; Function Attrs: noimplicitfloat
declare !dbg !4515 dso_local void @EftZap_LoadTex(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftZap_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !4516 {
    #dbg_value(ptr %0, !4518, !DIExpression(), !4519)
  ret void, !dbg !4520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4521 {
  %2 = alloca [4 x %struct.EftAcScr], align 16, !DIAssignID !4550
    #dbg_assign(i1 poison, !4528, !DIExpression(), !4550, ptr %2, !DIExpression(), !4551)
  %3 = alloca %struct.EftAcVec, align 16, !DIAssignID !4552
    #dbg_assign(i1 poison, !4529, !DIExpression(), !4552, ptr %3, !DIExpression(), !4551)
  %4 = alloca %struct.EftAcVec, align 16, !DIAssignID !4553
    #dbg_assign(i1 poison, !4530, !DIExpression(), !4553, ptr %4, !DIExpression(), !4551)
  %5 = alloca %struct.EftAcVec, align 16, !DIAssignID !4554
    #dbg_assign(i1 poison, !4531, !DIExpression(), !4554, ptr %5, !DIExpression(), !4551)
  %6 = alloca %struct.EftAcVec, align 16, !DIAssignID !4555
    #dbg_assign(i1 poison, !4532, !DIExpression(), !4555, ptr %6, !DIExpression(), !4551)
  %7 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !4556
    #dbg_assign(i1 poison, !4533, !DIExpression(), !4556, ptr %7, !DIExpression(), !4551)
  %8 = alloca %struct.EftAcVec, align 16, !DIAssignID !4557
    #dbg_assign(i1 poison, !4534, !DIExpression(), !4557, ptr %8, !DIExpression(), !4551)
  %9 = alloca %struct.EftAcVec, align 16, !DIAssignID !4558
    #dbg_assign(i1 poison, !4535, !DIExpression(), !4558, ptr %9, !DIExpression(), !4551)
  %10 = alloca %struct.EftAcVec, align 16, !DIAssignID !4559
    #dbg_assign(i1 poison, !4536, !DIExpression(), !4559, ptr %10, !DIExpression(), !4551)
  %11 = alloca %struct.EftAcVec, align 16, !DIAssignID !4560
    #dbg_assign(i1 poison, !4537, !DIExpression(), !4560, ptr %11, !DIExpression(), !4551)
  %12 = alloca %struct.EftAcVec, align 16, !DIAssignID !4561
    #dbg_assign(i1 poison, !4538, !DIExpression(), !4561, ptr %12, !DIExpression(), !4551)
  %13 = alloca %struct.EftAcVec, align 16, !DIAssignID !4562
    #dbg_assign(i1 poison, !4539, !DIExpression(), !4562, ptr %13, !DIExpression(), !4551)
  %14 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !4563
    #dbg_assign(i1 poison, !4540, !DIExpression(), !4563, ptr %14, !DIExpression(), !4551)
  %15 = alloca [9 x %struct.EftAcVert], align 16, !DIAssignID !4564
    #dbg_assign(i1 poison, !4541, !DIExpression(), !4564, ptr %15, !DIExpression(), !4551)
  %16 = alloca %struct.EftAcVec, align 16
    #dbg_value(ptr %0, !4523, !DIExpression(), !4565)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4566
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !4567
    #dbg_value(ptr addrspace(271) %18, !4524, !DIExpression(), !4565)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !4568
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 16, !dbg !4569
    #dbg_value(ptr addrspace(271) %20, !4525, !DIExpression(), !4565)
  tail call void @Vu0Cur_Push() #11, !dbg !4570
  %21 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4571
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 320, !dbg !4572
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4573
  tail call void @Vu0Cur_LoadMtx(ptr noundef %23) #11, !dbg !4574
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @ClipVtx_Set to ptr addrspace(271)), !4526, !DIExpression(), !4551)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !4575
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !4576
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !4577
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !4578
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !4579
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !4580
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !4581
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !4582
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !4583
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !4584
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, i8 0, i64 16, i1 false), !dbg !4585, !DIAssignID !4586
    #dbg_assign(i8 0, !4537, !DIExpression(), !4586, ptr %11, !DIExpression(), !4551)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #12, !dbg !4587
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, i8 0, i64 16, i1 false), !dbg !4588, !DIAssignID !4589
    #dbg_assign(i8 0, !4538, !DIExpression(), !4589, ptr %12, !DIExpression(), !4551)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #12, !dbg !4590
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %13, i8 0, i64 16, i1 false), !dbg !4591, !DIAssignID !4592
    #dbg_assign(i8 0, !4539, !DIExpression(), !4592, ptr %13, !DIExpression(), !4551)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #12, !dbg !4593
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %14, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftZap_Draw.uv, i64 64, i1 false), !dbg !4594, !DIAssignID !4595
    #dbg_assign(i1 poison, !4540, !DIExpression(), !4595, ptr %14, !DIExpression(), !4551)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #12, !dbg !4596
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(432) %15, i8 0, i64 432, i1 false), !dbg !4597, !DIAssignID !4598
    #dbg_assign(i8 0, !4541, !DIExpression(), !4598, ptr %15, !DIExpression(), !4551)
    #dbg_value(float poison, !4542, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4551)
    #dbg_value(float poison, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
  %24 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4599
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 544, !dbg !4600
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !4601
  call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef %26) #11, !dbg !4602
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 384, !dbg !4603
    #dbg_value(ptr addrspace(271) poison, !4543, !DIExpression(), !4551)
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !4604
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !4605
  br i1 %29, label %197, label %30, !dbg !4607

30:                                               ; preds = %1
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 96
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 180
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 168
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 380
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 56
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 376
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 169
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 128
  %39 = addrspacecast ptr addrspace(271) %38 to ptr
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 28
  %42 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 60
  %46 = getelementptr inbounds nuw i8, ptr %7, i64 44
  %47 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %48 = getelementptr inbounds nuw i8, ptr %14, i64 32
  %49 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %50 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %51 = getelementptr inbounds nuw i8, ptr %15, i64 96
  %52 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %53 = getelementptr inbounds nuw i8, ptr %14, i64 20
  %54 = getelementptr inbounds nuw i8, ptr %14, i64 36
  %55 = getelementptr inbounds nuw i8, ptr %14, i64 52
  br label %56, !dbg !4607

56:                                               ; preds = %30, %193
  %57 = phi ptr addrspace(271) [ %28, %30 ], [ %195, %193 ]
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 276, !dbg !4608
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !4608
  %60 = and i32 %59, 128, !dbg !4611
  %61 = icmp eq i32 %60, 0, !dbg !4612
  br i1 %61, label %193, label %62, !dbg !4613

62:                                               ; preds = %56
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 144, !dbg !4614
  %64 = load float, ptr addrspace(271) %63, align 16, !dbg !4614
  %65 = fmul float %64, 5.000000e-01, !dbg !4616
  %66 = load float, ptr addrspace(271) %31, align 16, !dbg !4617
  %67 = fmul float %65, %66, !dbg !4618
    #dbg_value(float %67, !4548, !DIExpression(), !4551)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 280, !dbg !4619
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 8, !dbg !4620
    #dbg_value(ptr addrspace(271) %69, !4544, !DIExpression(), !4551)
  %70 = load i32, ptr addrspace(271) %32, align 4, !dbg !4621
  %71 = and i32 %70, 64, !dbg !4623
  %72 = icmp eq i32 %71, 0, !dbg !4624
  br i1 %72, label %104, label %73, !dbg !4625

73:                                               ; preds = %62
    #dbg_value(ptr addrspace(271) %69, !4544, !DIExpression(), !4551)
  %74 = icmp eq ptr addrspace(271) %69, null, !dbg !4626
  br i1 %74, label %193, label %75, !dbg !4629

75:                                               ; preds = %73
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80
  %77 = addrspacecast ptr addrspace(271) %76 to ptr
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32
  %79 = addrspacecast ptr addrspace(271) %78 to ptr
  %80 = fmul float %67, 1.600000e+01
  br label %81, !dbg !4629

81:                                               ; preds = %75, %100
  %82 = phi ptr addrspace(271) [ %69, %75 ], [ %102, %100 ]
    #dbg_value(ptr addrspace(271) %82, !4544, !DIExpression(), !4551)
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !4630
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef %77, ptr noundef %83) #11, !dbg !4632
  %84 = load i32, ptr addrspace(271) %32, align 4, !dbg !4633
  %85 = and i32 %84, 128, !dbg !4635
  %86 = icmp eq i32 %85, 0, !dbg !4636
  %87 = load i8, ptr addrspace(271) %33, align 4, !dbg !4637
  %88 = zext i8 %87 to i32, !dbg !4637
  %89 = load i32, ptr addrspace(271) %34, align 4, !dbg !4637
  %90 = lshr i32 %89, 17, !dbg !4637
  %91 = and i32 %90, 1, !dbg !4637
  %92 = load ptr addrspace(271), ptr addrspace(271) %35, align 8, !dbg !4637
  %93 = load i8, ptr addrspace(271) %36, align 8, !dbg !4637
  %94 = zext i8 %93 to i32, !dbg !4637
  %95 = shl nuw nsw i32 %94, 4, !dbg !4637
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 %95, !dbg !4637
  %97 = load i64, ptr addrspace(271) %96, align 8, !dbg !4637
  br i1 %86, label %99, label %98, !dbg !4638

98:                                               ; preds = %81
  call void @EftPrim_DrawQuadDepth(ptr noundef nonnull %10, ptr noundef %79, i32 noundef %88, i32 noundef %91, i64 noundef %97, float noundef %67, float noundef %67, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !4639
  br label %100, !dbg !4641

99:                                               ; preds = %81
  call void @EftGfx_DrawSprite(ptr noundef nonnull %10, ptr noundef %79, float noundef %80, float noundef %80, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, i32 noundef %88, i32 noundef %91, i64 noundef %97) #11, !dbg !4642
  br label %100

100:                                              ; preds = %98, %99
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 36, !dbg !4644
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !4645
    #dbg_value(ptr addrspace(271) %102, !4544, !DIExpression(), !4551)
  %103 = icmp eq ptr addrspace(271) %102, null, !dbg !4646
  br i1 %103, label %193, label %81, !dbg !4647, !llvm.loop !4648

104:                                              ; preds = %62
    #dbg_value(i32 1, !4546, !DIExpression(), !4551)
    #dbg_value(float 0.000000e+00, !4549, !DIExpression(), !4551)
    #dbg_value(float 0.000000e+00, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
    #dbg_value(float 0.000000e+00, !4542, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4551)
    #dbg_value(i32 0, !4545, !DIExpression(), !4551)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 272, !dbg !4651
  %106 = load i32, ptr addrspace(271) %105, align 16, !dbg !4651
  %107 = sitofp i32 %106 to float, !dbg !4653
  %108 = fdiv float -1.000000e+00, %107, !dbg !4654
    #dbg_value(float %108, !4549, !DIExpression(), !4551)
    #dbg_value(float poison, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
    #dbg_value(ptr addrspace(271) %69, !4544, !DIExpression(), !4551)
    #dbg_value(float 0.000000e+00, !4542, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4551)
  %109 = icmp eq ptr addrspace(271) %69, null, !dbg !4655
  br i1 %109, label %193, label %110, !dbg !4657

110:                                              ; preds = %104
  %111 = fadd float %108, 0.000000e+00, !dbg !4658
    #dbg_value(float %111, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 80
  %113 = addrspacecast ptr addrspace(271) %112 to ptr
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 32
  %115 = addrspacecast ptr addrspace(271) %114 to ptr
  br label %116, !dbg !4657

116:                                              ; preds = %110, %182
  %117 = phi float [ %111, %110 ], [ %189, %182 ]
  %118 = phi i32 [ 1, %110 ], [ %183, %182 ]
  %119 = phi i32 [ 0, %110 ], [ %190, %182 ]
  %120 = phi ptr addrspace(271) [ %69, %110 ], [ %191, %182 ]
  %121 = phi float [ 0.000000e+00, %110 ], [ %184, %182 ]
    #dbg_value(float %117, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
    #dbg_value(i32 %118, !4546, !DIExpression(), !4551)
    #dbg_value(i32 %119, !4545, !DIExpression(), !4551)
    #dbg_value(ptr addrspace(271) %120, !4544, !DIExpression(), !4551)
    #dbg_value(float %121, !4542, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4551)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 36, !dbg !4659
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !4659
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !4662
  br i1 %124, label %182, label %125, !dbg !4663

125:                                              ; preds = %116
  %126 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !4664
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef %113, ptr noundef %126) #11, !dbg !4666
  %127 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !4667
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !4668
  call void @Mtx_MulVec4(ptr noundef nonnull %11, ptr noundef %113, ptr noundef %128) #11, !dbg !4669
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %11, ptr noundef nonnull %10) #11, !dbg !4670
  %129 = load i8, ptr addrspace(271) %37, align 1, !dbg !4671
  switch i8 %129, label %132 [
    i8 0, label %130
    i8 1, label %131
  ], !dbg !4672

130:                                              ; preds = %125
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %10, ptr noundef nonnull %12) #11, !dbg !4673
  br label %132, !dbg !4675

131:                                              ; preds = %125
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef nonnull %10, ptr noundef %39) #11, !dbg !4676
  br label %132, !dbg !4677

132:                                              ; preds = %125, %131, %130
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #11, !dbg !4678
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #11, !dbg !4679
  call void @Vec3_Scale(ptr noundef nonnull %13, ptr noundef nonnull %5, float noundef %67) #11, !dbg !4680
  %133 = icmp eq i32 %118, 0, !dbg !4681
  br i1 %133, label %135, label %134, !dbg !4683

134:                                              ; preds = %132
  call void @Vec3_Add(ptr noundef nonnull %7, ptr noundef nonnull %10, ptr noundef nonnull %13) #11, !dbg !4684
  call void @Vec3_Sub(ptr noundef nonnull %40, ptr noundef nonnull %10, ptr noundef nonnull %13) #11, !dbg !4686
    #dbg_value(i32 0, !4546, !DIExpression(), !4551)
  store float 1.000000e+00, ptr %41, align 4, !dbg !4687, !DIAssignID !4688
    #dbg_assign(float 1.000000e+00, !4533, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4688, ptr %41, !DIExpression(), !4551)
  store float 1.000000e+00, ptr %42, align 4, !dbg !4689, !DIAssignID !4690
    #dbg_assign(float 1.000000e+00, !4533, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4690, ptr %42, !DIExpression(), !4551)
  br label %140, !dbg !4691

135:                                              ; preds = %132
  %136 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %6) #11, !dbg !4692
  %137 = fcmp olt float %136, 0.000000e+00, !dbg !4695
  br i1 %137, label %138, label %139, !dbg !4696

138:                                              ; preds = %135
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef -1.000000e+00) #11, !dbg !4697
  call void @Vec3_Scale(ptr noundef nonnull %13, ptr noundef nonnull %13, float noundef -1.000000e+00) #11, !dbg !4699
  br label %139, !dbg !4700

139:                                              ; preds = %138, %135
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %8) #11, !dbg !4701
  call void @Vec4_Copy(ptr noundef nonnull %40, ptr noundef nonnull %9) #11, !dbg !4702
  br label %140

140:                                              ; preds = %139, %134
    #dbg_value(i32 0, !4546, !DIExpression(), !4551)
  call void @Vec3_Add(ptr noundef nonnull %43, ptr noundef nonnull %11, ptr noundef nonnull %13) #11, !dbg !4703
  call void @Vec3_Sub(ptr noundef nonnull %44, ptr noundef nonnull %11, ptr noundef nonnull %13) #11, !dbg !4704
  store float 1.000000e+00, ptr %45, align 4, !dbg !4705, !DIAssignID !4706
    #dbg_assign(float 1.000000e+00, !4533, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4706, ptr %45, !DIExpression(), !4551)
  store float 1.000000e+00, ptr %46, align 4, !dbg !4707, !DIAssignID !4708
    #dbg_assign(float 1.000000e+00, !4533, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4708, ptr %46, !DIExpression(), !4551)
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %43) #11, !dbg !4709
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %44) #11, !dbg !4710
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %5) #11, !dbg !4711
  store float %121, ptr %14, align 16, !dbg !4712, !DIAssignID !4713
    #dbg_assign(float %121, !4540, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4713, ptr %14, !DIExpression(), !4551)
  store float %121, ptr %47, align 16, !dbg !4714, !DIAssignID !4715
    #dbg_assign(float %121, !4540, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4715, ptr %47, !DIExpression(), !4551)
  store float %117, ptr %48, align 16, !dbg !4716, !DIAssignID !4717
    #dbg_assign(float %117, !4540, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4717, ptr %48, !DIExpression(), !4551)
  store float %117, ptr %49, align 16, !dbg !4718, !DIAssignID !4719
    #dbg_assign(float %117, !4540, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4719, ptr %49, !DIExpression(), !4551)
  %141 = load i32, ptr addrspace(271) %32, align 4, !dbg !4720
  %142 = and i32 %141, 128, !dbg !4722
  %143 = icmp eq i32 %142, 0, !dbg !4723
  br i1 %143, label %168, label %144, !dbg !4724

144:                                              ; preds = %140
  %145 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %2, ptr noundef nonnull %7, i32 noundef 4) #11, !dbg !4725
    #dbg_value(i64 0, !4547, !DIExpression(), !4551)
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef nonnull %7, ptr noundef nonnull %14, ptr noundef %115) #11, !dbg !4727
  call void @ClipVtx_Set(ptr noundef nonnull %50, ptr noundef nonnull %40, ptr noundef nonnull %47, ptr noundef %115) #11, !dbg !4730
  call void @ClipVtx_Set(ptr noundef nonnull %51, ptr noundef nonnull %43, ptr noundef nonnull %48, ptr noundef %115) #11, !dbg !4731
  %146 = load i8, ptr addrspace(271) %33, align 4, !dbg !4732
  %147 = zext i8 %146 to i32, !dbg !4733
  %148 = load i32, ptr addrspace(271) %34, align 4, !dbg !4734
  %149 = lshr i32 %148, 17, !dbg !4735
  %150 = and i32 %149, 1, !dbg !4736
  %151 = load ptr addrspace(271), ptr addrspace(271) %35, align 8, !dbg !4737
  %152 = load i8, ptr addrspace(271) %36, align 8, !dbg !4738
  %153 = zext i8 %152 to i32, !dbg !4739
  %154 = shl nuw nsw i32 %153, 4, !dbg !4740
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 %154, !dbg !4741
  %156 = load i64, ptr addrspace(271) %155, align 8, !dbg !4741
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %15, i32 noundef %147, i32 noundef 0, i32 noundef 0, i32 noundef %150, i32 noundef 0, i64 noundef %156, float noundef 2.000000e+00) #11, !dbg !4742
    #dbg_value(i64 1, !4547, !DIExpression(), !4551)
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef nonnull %40, ptr noundef nonnull %47, ptr noundef %115) #11, !dbg !4727
  call void @ClipVtx_Set(ptr noundef nonnull %50, ptr noundef nonnull %43, ptr noundef nonnull %48, ptr noundef %115) #11, !dbg !4730
  call void @ClipVtx_Set(ptr noundef nonnull %51, ptr noundef nonnull %44, ptr noundef nonnull %49, ptr noundef %115) #11, !dbg !4731
  %157 = load i8, ptr addrspace(271) %33, align 4, !dbg !4732
  %158 = zext i8 %157 to i32, !dbg !4733
  %159 = load i32, ptr addrspace(271) %34, align 4, !dbg !4734
  %160 = lshr i32 %159, 17, !dbg !4735
  %161 = and i32 %160, 1, !dbg !4736
  %162 = load ptr addrspace(271), ptr addrspace(271) %35, align 8, !dbg !4737
  %163 = load i8, ptr addrspace(271) %36, align 8, !dbg !4738
  %164 = zext i8 %163 to i32, !dbg !4739
  %165 = shl nuw nsw i32 %164, 4, !dbg !4740
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 %165, !dbg !4741
  %167 = load i64, ptr addrspace(271) %166, align 8, !dbg !4741
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %15, i32 noundef %158, i32 noundef 0, i32 noundef 0, i32 noundef %161, i32 noundef 0, i64 noundef %167, float noundef 2.000000e+00) #11, !dbg !4742
    #dbg_value(i64 2, !4547, !DIExpression(), !4551)
  br label %182, !dbg !4743

168:                                              ; preds = %140
  %169 = load float, ptr %52, align 4, !dbg !4744
  %170 = load float, ptr %53, align 4, !dbg !4746
  %171 = load float, ptr %54, align 4, !dbg !4747
  %172 = load float, ptr %55, align 4, !dbg !4748
  %173 = load i8, ptr addrspace(271) %33, align 4, !dbg !4749
  %174 = zext i8 %173 to i32, !dbg !4750
  %175 = load i8, ptr addrspace(271) %36, align 8, !dbg !4751
  %176 = zext i8 %175 to i32, !dbg !4752
  %177 = load i32, ptr addrspace(271) %34, align 4, !dbg !4753
  %178 = lshr i32 %177, 17, !dbg !4754
  %179 = and i32 %178, 1, !dbg !4755
  %180 = load ptr addrspace(271), ptr addrspace(271) %35, align 8, !dbg !4756
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !4757
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #12, !dbg !4758
  %p32fix.114 = addrspacecast ptr addrspace(271) %114 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.114, i64 16, i1 false), !dbg !4758
  call void @EftZap_DrawQuad(ptr noundef nonnull %7, ptr dead_on_return noundef nonnull %16, float noundef %121, float noundef %169, float noundef %121, float noundef %170, float noundef %117, float noundef %171, float noundef %117, float noundef %172, i32 noundef %174, i32 noundef %176, i32 noundef %179, ptr noundef %181) #13, !dbg !4758
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #12, !dbg !4758
  br label %182

182:                                              ; preds = %144, %168, %116
  %183 = phi i32 [ %118, %116 ], [ 0, %168 ], [ 0, %144 ], !dbg !4759
    #dbg_value(i32 %183, !4546, !DIExpression(), !4551)
  %184 = fadd float %108, %121, !dbg !4743
    #dbg_value(float %184, !4542, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4551)
  %185 = fadd float %108, %117, !dbg !4760
    #dbg_value(float %185, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
  %186 = load i32, ptr addrspace(271) %105, align 16, !dbg !4761
  %187 = add nsw i32 %186, -2, !dbg !4763
  %188 = icmp slt i32 %119, %187, !dbg !4764
  %189 = select i1 %188, float %185, float 0.000000e+00, !dbg !4765
    #dbg_value(float %189, !4542, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4551)
  %190 = add nuw nsw i32 %119, 1, !dbg !4766
    #dbg_value(i32 %190, !4545, !DIExpression(), !4551)
  %191 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !4767
    #dbg_value(ptr addrspace(271) %191, !4544, !DIExpression(), !4551)
    #dbg_value(float %184, !4542, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4551)
  %192 = icmp eq ptr addrspace(271) %191, null, !dbg !4768
  br i1 %192, label %193, label %116, !dbg !4769, !llvm.loop !4770

193:                                              ; preds = %100, %182, %73, %104, %56
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 288, !dbg !4773
    #dbg_value(ptr addrspace(271) poison, !4543, !DIExpression(), !4551)
  %195 = load ptr addrspace(271), ptr addrspace(271) %194, align 16, !dbg !4774
    #dbg_value(ptr addrspace(271) %195, !4543, !DIExpression(), !4551)
  %196 = icmp eq ptr addrspace(271) %195, null, !dbg !4775
  br i1 %196, label %197, label %56, !dbg !4776, !llvm.loop !4777

197:                                              ; preds = %193, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !4780
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !4780
  call void @Vu0Cur_Pop() #11, !dbg !4781
  ret void, !dbg !4782
}

; Function Attrs: noimplicitfloat
declare !dbg !4783 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4786 dso_local void @EftPrim_DrawQuadDepth(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i64 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_DrawQuad(ptr noundef %0, ptr dead_on_return noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, i32 noundef %10, i32 noundef %11, i32 noundef %12, ptr noundef readonly captures(none) %13) local_unnamed_addr #0 !dbg !4789 {
  %15 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !4825
    #dbg_assign(i1 poison, !4808, !DIExpression(), !4825, ptr %15, !DIExpression(), !4826)
  %16 = alloca [4 x %struct.EftAcVec], align 16, !DIAssignID !4827
    #dbg_assign(i1 poison, !4809, !DIExpression(), !4827, ptr %16, !DIExpression(), !4826)
  %17 = alloca [4 x %struct.EftAcScr], align 16, !DIAssignID !4828
    #dbg_assign(i1 poison, !4810, !DIExpression(), !4828, ptr %17, !DIExpression(), !4826)
  %18 = alloca %struct.EftAcScr, align 16, !DIAssignID !4829
    #dbg_assign(i1 poison, !4811, !DIExpression(), !4829, ptr %18, !DIExpression(), !4826)
    #dbg_value(ptr %0, !4794, !DIExpression(), !4826)
    #dbg_value(ptr %1, !4795, !DIExpression(DW_OP_deref), !4826)
    #dbg_value(float %2, !4796, !DIExpression(), !4826)
    #dbg_value(float %3, !4797, !DIExpression(), !4826)
    #dbg_value(float %4, !4798, !DIExpression(), !4826)
    #dbg_value(float %5, !4799, !DIExpression(), !4826)
    #dbg_value(float %6, !4800, !DIExpression(), !4826)
    #dbg_value(float %7, !4801, !DIExpression(), !4826)
    #dbg_value(float %8, !4802, !DIExpression(), !4826)
    #dbg_value(float %9, !4803, !DIExpression(), !4826)
    #dbg_value(i32 %10, !4804, !DIExpression(), !4826)
    #dbg_value(i32 %11, !4805, !DIExpression(), !4826)
    #dbg_value(i32 %12, !4806, !DIExpression(), !4826)
    #dbg_value(ptr %13, !4807, !DIExpression(), !4826)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #12, !dbg !4830
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #12, !dbg !4831
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #12, !dbg !4832
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #12, !dbg !4833
    #dbg_value(i32 1, !4820, !DIExpression(), !4826)
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef %2, float noundef %3, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !4834
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !4835
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %4, float noundef %5, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !4836
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !4837
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %6, float noundef %7, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !4838
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !4839
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %8, float noundef %9, float noundef 1.000000e+00, float noundef 1.000000e+00) #11, !dbg !4840
  %22 = call i32 @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %17, ptr noundef nonnull %16, ptr noundef %0, ptr noundef nonnull %15, i32 noundef 4) #11, !dbg !4841
  %23 = icmp eq i32 %22, 0, !dbg !4843
  br i1 %23, label %221, label %24, !dbg !4844

24:                                               ; preds = %14
  %25 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !4845
    #dbg_value(ptr addrspace(271) %25, !4812, !DIExpression(), !4826)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 144, !dbg !4846
  store ptr addrspace(271) %26, ptr @gOtCur, align 4, !dbg !4847
  %27 = icmp eq ptr addrspace(271) %25, null, !dbg !4848
  br i1 %27, label %221, label %28, !dbg !4850

28:                                               ; preds = %24
  %29 = icmp sgt i32 %10, 1, !dbg !4851
    #dbg_value(i1 %29, !4821, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4826)
  %30 = select i1 %29, i64 604, i64 92, !dbg !4852
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 32, !dbg !4853
  store i64 %30, ptr addrspace(271) %31, align 8, !dbg !4854
  store i32 536870920, ptr addrspace(271) %25, align 8, !dbg !4855
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !4856
  store i32 268435456, ptr addrspace(271) %32, align 8, !dbg !4857
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 12, !dbg !4858
  store i32 1342177288, ptr addrspace(271) %33, align 4, !dbg !4859
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !4860
  store i64 -2017612633061949439, ptr addrspace(271) %34, align 8, !dbg !4861
  %35 = select i1 %29, i64 18599481537995120, i64 18599481537995104, !dbg !4862
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 24, !dbg !4863
  store i64 %35, ptr addrspace(271) %36, align 8, !dbg !4864
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !4865
  store ptr addrspace(271) null, ptr addrspace(271) %37, align 4, !dbg !4866
  %38 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !4867
  %39 = load i32, ptr %38, align 8, !dbg !4867
  %40 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !4868
  %41 = getelementptr inbounds nuw i8, ptr %17, i64 24, !dbg !4869
  %42 = load i32, ptr %41, align 8, !dbg !4869
  %43 = add nsw i32 %42, %39, !dbg !4870
  %44 = getelementptr inbounds nuw i8, ptr %17, i64 32, !dbg !4871
  %45 = getelementptr inbounds nuw i8, ptr %17, i64 40, !dbg !4872
  %46 = load i32, ptr %45, align 8, !dbg !4872
  %47 = add nsw i32 %43, %46, !dbg !4873
  %48 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !4874
  %49 = getelementptr inbounds nuw i8, ptr %17, i64 56, !dbg !4875
  %50 = load i32, ptr %49, align 8, !dbg !4875
  %51 = add nsw i32 %47, %50, !dbg !4876
  %52 = ashr i32 %51, 10, !dbg !4877
    #dbg_value(i32 %52, !4823, !DIExpression(), !4826)
  %53 = icmp eq i32 %12, 0, !dbg !4878
  br i1 %53, label %55, label %54, !dbg !4880

54:                                               ; preds = %28
  store i32 16777215, ptr %38, align 8, !dbg !4881, !DIAssignID !4883
    #dbg_assign(i32 16777215, !4810, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4883, ptr %38, !DIExpression(), !4826)
  store i32 16777215, ptr %41, align 8, !dbg !4884, !DIAssignID !4885
    #dbg_assign(i32 16777215, !4810, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4885, ptr %41, !DIExpression(), !4826)
  store i32 16777215, ptr %45, align 8, !dbg !4886, !DIAssignID !4887
    #dbg_assign(i32 16777215, !4810, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4887, ptr %45, !DIExpression(), !4826)
  store i32 16777215, ptr %49, align 8, !dbg !4888, !DIAssignID !4889
    #dbg_assign(i32 16777215, !4810, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4889, ptr %49, !DIExpression(), !4826)
  br label %55, !dbg !4890

55:                                               ; preds = %54, %28
  call void @Vec4_ToInt(ptr noundef nonnull %18, ptr noundef %1) #11, !dbg !4891
  %56 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !4892
  %57 = shl i32 %11, 4, !dbg !4893
  %58 = getelementptr inbounds i8, ptr addrspace(271) %56, i32 %57, !dbg !4894
    #dbg_value(ptr addrspace(271) %58, !4824, !DIExpression(), !4826)
    #dbg_value(i32 %10, !4822, !DIExpression(), !4826)
  %59 = add nsw i32 %10, -2
  %60 = select i1 %29, i32 %59, i32 %10, !dbg !4895
    #dbg_value(i32 %60, !4822, !DIExpression(), !4826)
  %61 = load i32, ptr %18, align 16, !dbg !4897
  %62 = trunc i32 %61 to i8, !dbg !4898
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !4899
  store i8 %62, ptr addrspace(271) %63, align 8, !dbg !4900
  %64 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !4901
  %65 = load i32, ptr %64, align 4, !dbg !4902
  %66 = trunc i32 %65 to i8, !dbg !4903
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 49, !dbg !4904
  store i8 %66, ptr addrspace(271) %67, align 1, !dbg !4905
  %68 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !4906
  %69 = load i32, ptr %68, align 8, !dbg !4907
  %70 = trunc i32 %69 to i8, !dbg !4908
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 50, !dbg !4909
  store i8 %70, ptr addrspace(271) %71, align 2, !dbg !4910
  %72 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !4911
  %73 = load i32, ptr %72, align 4, !dbg !4912
  %74 = trunc i32 %73 to i8, !dbg !4913
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 51, !dbg !4914
  store i8 %74, ptr addrspace(271) %75, align 1, !dbg !4915
  %76 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !4916
  %77 = load float, ptr %76, align 8, !dbg !4917
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 52, !dbg !4918
  store float %77, ptr addrspace(271) %78, align 4, !dbg !4919
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 72, !dbg !4920
  store i8 %62, ptr addrspace(271) %79, align 8, !dbg !4921
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 73, !dbg !4922
  store i8 %66, ptr addrspace(271) %80, align 1, !dbg !4923
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 74, !dbg !4924
  store i8 %70, ptr addrspace(271) %81, align 2, !dbg !4925
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 75, !dbg !4926
  store i8 %74, ptr addrspace(271) %82, align 1, !dbg !4927
  %83 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !4928
  %84 = getelementptr inbounds nuw i8, ptr %16, i64 24, !dbg !4929
  %85 = load float, ptr %84, align 8, !dbg !4930
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 76, !dbg !4931
  store float %85, ptr addrspace(271) %86, align 4, !dbg !4932
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 96, !dbg !4933
  store i8 %62, ptr addrspace(271) %87, align 8, !dbg !4934
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 97, !dbg !4935
  store i8 %66, ptr addrspace(271) %88, align 1, !dbg !4936
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 98, !dbg !4937
  store i8 %70, ptr addrspace(271) %89, align 2, !dbg !4938
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 99, !dbg !4939
  store i8 %74, ptr addrspace(271) %90, align 1, !dbg !4940
  %91 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !4941
  %92 = getelementptr inbounds nuw i8, ptr %16, i64 40, !dbg !4942
  %93 = load float, ptr %92, align 8, !dbg !4943
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 100, !dbg !4944
  store float %93, ptr addrspace(271) %94, align 4, !dbg !4945
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 120, !dbg !4946
  store i8 %62, ptr addrspace(271) %95, align 8, !dbg !4947
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 121, !dbg !4948
  store i8 %66, ptr addrspace(271) %96, align 1, !dbg !4949
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 122, !dbg !4950
  store i8 %70, ptr addrspace(271) %97, align 2, !dbg !4951
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 123, !dbg !4952
  store i8 %74, ptr addrspace(271) %98, align 1, !dbg !4953
  %99 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !4954
  %100 = getelementptr inbounds nuw i8, ptr %16, i64 56, !dbg !4955
  %101 = load float, ptr %100, align 8, !dbg !4956
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 124, !dbg !4957
  store float %101, ptr addrspace(271) %102, align 4, !dbg !4958
  %103 = load float, ptr %16, align 16, !dbg !4959
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 56, !dbg !4960
  store float %103, ptr addrspace(271) %104, align 8, !dbg !4961
  %105 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !4962
  %106 = load float, ptr %105, align 4, !dbg !4963
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 60, !dbg !4964
  store float %106, ptr addrspace(271) %107, align 4, !dbg !4965
  %108 = load float, ptr %83, align 16, !dbg !4966
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 80, !dbg !4967
  store float %108, ptr addrspace(271) %109, align 8, !dbg !4968
  %110 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !4969
  %111 = load float, ptr %110, align 4, !dbg !4970
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 84, !dbg !4971
  store float %111, ptr addrspace(271) %112, align 4, !dbg !4972
  %113 = load float, ptr %91, align 16, !dbg !4973
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 104, !dbg !4974
  store float %113, ptr addrspace(271) %114, align 8, !dbg !4975
  %115 = getelementptr inbounds nuw i8, ptr %16, i64 36, !dbg !4976
  %116 = load float, ptr %115, align 4, !dbg !4977
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 108, !dbg !4978
  store float %116, ptr addrspace(271) %117, align 4, !dbg !4979
  %118 = load float, ptr %99, align 16, !dbg !4980
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !4981
  store float %118, ptr addrspace(271) %119, align 8, !dbg !4982
  %120 = getelementptr inbounds nuw i8, ptr %16, i64 52, !dbg !4983
  %121 = load float, ptr %120, align 4, !dbg !4984
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 132, !dbg !4985
  store float %121, ptr addrspace(271) %122, align 4, !dbg !4986
  %123 = load i32, ptr %17, align 16, !dbg !4987
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !4988
  %125 = load i64, ptr addrspace(271) %124, align 8, !dbg !4989
  %126 = and i32 %123, 65535, !dbg !4989
  %127 = zext nneg i32 %126 to i64, !dbg !4989
  %128 = and i64 %125, -65536, !dbg !4989
  %129 = or disjoint i64 %128, %127, !dbg !4990
  store i64 %129, ptr addrspace(271) %124, align 8, !dbg !4991
  %130 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !4992
  %131 = load i32, ptr %130, align 4, !dbg !4992
  %132 = shl i32 %131, 16, !dbg !4993
  %133 = zext i32 %132 to i64, !dbg !4993
  %134 = and i64 %129, -4294901761, !dbg !4993
  %135 = or disjoint i64 %134, %133, !dbg !4994
  store i64 %135, ptr addrspace(271) %124, align 8, !dbg !4995
  %136 = load i32, ptr %38, align 8, !dbg !4996
  %137 = and i32 %136, 16777215, !dbg !4997
  %138 = zext nneg i32 %137 to i64, !dbg !4997
  %139 = shl nuw nsw i64 %138, 32, !dbg !4997
  %140 = and i64 %135, 4294967295, !dbg !4997
  %141 = or disjoint i64 %139, %140, !dbg !4998
  %142 = or disjoint i64 %141, -72057594037927936, !dbg !4999
  store i64 %142, ptr addrspace(271) %124, align 8, !dbg !5000
  %143 = load i32, ptr %40, align 16, !dbg !5001
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 88, !dbg !5002
  %145 = load i64, ptr addrspace(271) %144, align 8, !dbg !5003
  %146 = and i32 %143, 65535, !dbg !5003
  %147 = zext nneg i32 %146 to i64, !dbg !5003
  %148 = and i64 %145, -65536, !dbg !5003
  %149 = or disjoint i64 %148, %147, !dbg !5004
  store i64 %149, ptr addrspace(271) %144, align 8, !dbg !5005
  %150 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !5006
  %151 = load i32, ptr %150, align 4, !dbg !5006
  %152 = shl i32 %151, 16, !dbg !5007
  %153 = zext i32 %152 to i64, !dbg !5007
  %154 = and i64 %149, -4294901761, !dbg !5007
  %155 = or disjoint i64 %154, %153, !dbg !5008
  store i64 %155, ptr addrspace(271) %144, align 8, !dbg !5009
  %156 = load i32, ptr %41, align 8, !dbg !5010
  %157 = and i32 %156, 16777215, !dbg !5011
  %158 = zext nneg i32 %157 to i64, !dbg !5011
  %159 = shl nuw nsw i64 %158, 32, !dbg !5011
  %160 = and i64 %155, 4294967295, !dbg !5011
  %161 = or disjoint i64 %159, %160, !dbg !5012
  %162 = or disjoint i64 %161, -72057594037927936, !dbg !5013
  store i64 %162, ptr addrspace(271) %144, align 8, !dbg !5014
  %163 = load i32, ptr %44, align 16, !dbg !5015
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 112, !dbg !5016
  %165 = load i64, ptr addrspace(271) %164, align 8, !dbg !5017
  %166 = and i32 %163, 65535, !dbg !5017
  %167 = zext nneg i32 %166 to i64, !dbg !5017
  %168 = and i64 %165, -65536, !dbg !5017
  %169 = or disjoint i64 %168, %167, !dbg !5018
  store i64 %169, ptr addrspace(271) %164, align 8, !dbg !5019
  %170 = getelementptr inbounds nuw i8, ptr %17, i64 36, !dbg !5020
  %171 = load i32, ptr %170, align 4, !dbg !5020
  %172 = shl i32 %171, 16, !dbg !5021
  %173 = zext i32 %172 to i64, !dbg !5021
  %174 = and i64 %169, -4294901761, !dbg !5021
  %175 = or disjoint i64 %174, %173, !dbg !5022
  store i64 %175, ptr addrspace(271) %164, align 8, !dbg !5023
  %176 = load i32, ptr %45, align 8, !dbg !5024
  %177 = and i32 %176, 16777215, !dbg !5025
  %178 = zext nneg i32 %177 to i64, !dbg !5025
  %179 = shl nuw nsw i64 %178, 32, !dbg !5025
  %180 = and i64 %175, 4294967295, !dbg !5025
  %181 = or disjoint i64 %179, %180, !dbg !5026
  %182 = or disjoint i64 %181, -72057594037927936, !dbg !5027
  store i64 %182, ptr addrspace(271) %164, align 8, !dbg !5028
  %183 = load i32, ptr %48, align 16, !dbg !5029
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 136, !dbg !5030
  %185 = load i64, ptr addrspace(271) %184, align 8, !dbg !5031
  %186 = and i32 %183, 65535, !dbg !5031
  %187 = zext nneg i32 %186 to i64, !dbg !5031
  %188 = and i64 %185, -65536, !dbg !5031
  %189 = or disjoint i64 %188, %187, !dbg !5032
  store i64 %189, ptr addrspace(271) %184, align 8, !dbg !5033
  %190 = getelementptr inbounds nuw i8, ptr %17, i64 52, !dbg !5034
  %191 = load i32, ptr %190, align 4, !dbg !5034
  %192 = shl i32 %191, 16, !dbg !5035
  %193 = zext i32 %192 to i64, !dbg !5035
  %194 = and i64 %189, -4294901761, !dbg !5035
  %195 = or disjoint i64 %194, %193, !dbg !5036
  store i64 %195, ptr addrspace(271) %184, align 8, !dbg !5037
  %196 = load i32, ptr %49, align 8, !dbg !5038
  %197 = and i32 %196, 16777215, !dbg !5039
  %198 = zext nneg i32 %197 to i64, !dbg !5039
  %199 = shl nuw nsw i64 %198, 32, !dbg !5039
  %200 = and i64 %195, 4294967295, !dbg !5039
  %201 = or disjoint i64 %199, %200, !dbg !5040
  %202 = or disjoint i64 %201, -72057594037927936, !dbg !5041
  store i64 %202, ptr addrspace(271) %184, align 8, !dbg !5042
  %203 = load i64, ptr addrspace(271) %58, align 8, !dbg !5043
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 40, !dbg !5044
  store i64 %203, ptr addrspace(271) %204, align 8, !dbg !5045
  %205 = icmp slt i32 %52, 0, !dbg !5046
  br i1 %205, label %206, label %208, !dbg !5048

206:                                              ; preds = %55
  %207 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !5049
    #dbg_value(ptr addrspace(271) %217, !4813, !DIExpression(), !4826)
  br label %215, !dbg !5051

208:                                              ; preds = %55
  %209 = icmp samesign ugt i32 %52, 4095, !dbg !5052
  %210 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !5054
    #dbg_value(ptr addrspace(271) %217, !4813, !DIExpression(), !4826)
    #dbg_value(ptr addrspace(271) %217, !4813, !DIExpression(), !4826)
  br i1 %209, label %211, label %213, !dbg !5055

211:                                              ; preds = %208
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 65520, !dbg !5056
  br label %215, !dbg !5058

213:                                              ; preds = %208
  %214 = getelementptr inbounds nuw %struct.EftAcOtSlot, ptr addrspace(271) %210, i32 %52, !dbg !5059
  br label %215

215:                                              ; preds = %211, %213, %206
  %216 = phi ptr addrspace(271) [ %212, %211 ], [ %214, %213 ], [ %207, %206 ]
  %217 = getelementptr inbounds %struct.EftAcOtEntry, ptr addrspace(271) %216, i32 %60, !dbg !5061
    #dbg_value(ptr addrspace(271) %217, !4813, !DIExpression(), !4826)
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 4, !dbg !5062
  %219 = load ptr addrspace(271), ptr addrspace(271) %218, align 4, !dbg !5062
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 4, !dbg !5063
  store ptr addrspace(271) %25, ptr addrspace(271) %220, align 4, !dbg !5064
  store ptr addrspace(271) %25, ptr addrspace(271) %218, align 4, !dbg !5065
  br label %221, !dbg !5066

221:                                              ; preds = %24, %14, %215
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #12, !dbg !5066
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #12, !dbg !5066
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #12, !dbg !5066
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #12, !dbg !5066
  ret void, !dbg !5067
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftZap_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !5068 {
    #dbg_value(ptr %0, !5070, !DIExpression(), !5071)
  tail call void @BtlTask_SetDead(ptr noundef %0) #11, !dbg !5072
  ret void, !dbg !5073
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftZap_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !5074 {
    #dbg_value(ptr %0, !5076, !DIExpression(), !5100)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5101
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !5102
    #dbg_value(ptr addrspace(271) %3, !5077, !DIExpression(), !5100)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !5103
    #dbg_value(ptr addrspace(271) poison, !5078, !DIExpression(), !5100)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !5104
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !5105
  br i1 %6, label %71, label %7, !dbg !5106

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 388
  br label %9, !dbg !5106

9:                                                ; preds = %7, %67
  %10 = phi ptr addrspace(271) [ %5, %7 ], [ %69, %67 ]
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 280, !dbg !5107
    #dbg_value(ptr addrspace(271) poison, !5079, !DIExpression(), !5100)
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !5108
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !5109
  br i1 %13, label %44, label %14, !dbg !5110

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 284
  br label %16, !dbg !5110

16:                                               ; preds = %14, %40
  %17 = phi ptr addrspace(271) [ %12, %14 ], [ %42, %40 ]
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !5111
  store i32 0, ptr addrspace(271) %18, align 16, !dbg !5112
  %19 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !5113
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !5114
  br i1 %20, label %40, label %21, !dbg !5115

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !5116
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !5117
    #dbg_value(ptr addrspace(271) %23, !5080, !DIExpression(), !5118)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !5119
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !5120
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !5121
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !5122
  br i1 %24, label %28, label %32, !dbg !5123

28:                                               ; preds = %21
    #dbg_value(ptr addrspace(271) %26, !5087, !DIExpression(), !5124)
  br i1 %27, label %29, label %30, !dbg !5125

29:                                               ; preds = %28
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 8, !dbg !5127
  store ptr addrspace(271) null, ptr addrspace(271) %15, align 4, !dbg !5129
  br label %40, !dbg !5130

30:                                               ; preds = %28
  store ptr addrspace(271) %26, ptr addrspace(271) %11, align 8, !dbg !5131
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !5133
  store ptr addrspace(271) null, ptr addrspace(271) %31, align 8, !dbg !5134
  br label %40

32:                                               ; preds = %21
    #dbg_value(ptr addrspace(271) %26, !5090, !DIExpression(), !5135)
  br i1 %27, label %33, label %35, !dbg !5136

33:                                               ; preds = %32
  store ptr addrspace(271) %23, ptr addrspace(271) %15, align 4, !dbg !5138
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 36, !dbg !5140
  store ptr addrspace(271) null, ptr addrspace(271) %34, align 4, !dbg !5141
  br label %40, !dbg !5142

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !5143
  store ptr addrspace(271) %23, ptr addrspace(271) %36, align 8, !dbg !5145
  %37 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !5146
  %38 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !5147
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 36, !dbg !5148
  store ptr addrspace(271) %37, ptr addrspace(271) %39, align 4, !dbg !5149
  br label %40

40:                                               ; preds = %30, %29, %35, %33, %16
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 36, !dbg !5150
    #dbg_value(ptr addrspace(271) poison, !5079, !DIExpression(), !5100)
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !5151
    #dbg_value(ptr addrspace(271) %42, !5079, !DIExpression(), !5100)
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !5152
  br i1 %43, label %44, label %16, !dbg !5153, !llvm.loop !5154

44:                                               ; preds = %40, %9
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 276, !dbg !5157
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !5158
  %46 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !5159
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !5160
  br i1 %47, label %67, label %48, !dbg !5161

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 292, !dbg !5162
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !5163
    #dbg_value(ptr addrspace(271) %50, !5092, !DIExpression(), !5164)
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !5165
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 288, !dbg !5166
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 16, !dbg !5167
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !5168
  br i1 %51, label %55, label %59, !dbg !5169

55:                                               ; preds = %48
    #dbg_value(ptr addrspace(271) %53, !5095, !DIExpression(), !5170)
  br i1 %54, label %56, label %57, !dbg !5171

56:                                               ; preds = %55
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 16, !dbg !5173
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !5175
  br label %67, !dbg !5176

57:                                               ; preds = %55
  store ptr addrspace(271) %53, ptr addrspace(271) %4, align 16, !dbg !5177
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 292, !dbg !5179
  store ptr addrspace(271) null, ptr addrspace(271) %58, align 4, !dbg !5180
  br label %67

59:                                               ; preds = %48
    #dbg_value(ptr addrspace(271) %53, !5098, !DIExpression(), !5181)
  br i1 %54, label %60, label %62, !dbg !5182

60:                                               ; preds = %59
  store ptr addrspace(271) %50, ptr addrspace(271) %8, align 4, !dbg !5184
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 288, !dbg !5186
  store ptr addrspace(271) null, ptr addrspace(271) %61, align 16, !dbg !5187
  br label %67, !dbg !5188

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 292, !dbg !5189
  store ptr addrspace(271) %50, ptr addrspace(271) %63, align 4, !dbg !5191
  %64 = load ptr addrspace(271), ptr addrspace(271) %52, align 16, !dbg !5192
  %65 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !5193
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 288, !dbg !5194
  store ptr addrspace(271) %64, ptr addrspace(271) %66, align 16, !dbg !5195
  br label %67

67:                                               ; preds = %57, %56, %62, %60, %44
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 288, !dbg !5196
    #dbg_value(ptr addrspace(271) poison, !5078, !DIExpression(), !5100)
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 16, !dbg !5197
    #dbg_value(ptr addrspace(271) %69, !5078, !DIExpression(), !5100)
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !5198
  br i1 %70, label %71, label %9, !dbg !5199, !llvm.loop !5200

71:                                               ; preds = %67, %1
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 380, !dbg !5203
  store i32 0, ptr addrspace(271) %72, align 4, !dbg !5204
  ret void, !dbg !5205
}

; Function Attrs: noimplicitfloat
declare !dbg !5206 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftZap_InitLine(ptr noundef initializes((264, 272)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !5207 {
  %3 = alloca %struct.EftAcVec, align 16, !DIAssignID !5237
    #dbg_assign(i1 poison, !5220, !DIExpression(), !5237, ptr %3, !DIExpression(), !5238)
    #dbg_value(ptr %0, !5212, !DIExpression(), !5239)
    #dbg_value(ptr %1, !5213, !DIExpression(), !5239)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !5240
  %5 = load ptr addrspace(271), ptr %4, align 16, !dbg !5241
    #dbg_value(ptr addrspace(271) %5, !5214, !DIExpression(), !5239)
    #dbg_value(float 3.000000e+01, !5215, !DIExpression(), !5239)
    #dbg_value(float 0.000000e+00, !5216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5239)
    #dbg_value(float 0.000000e+00, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
    #dbg_value(float 0.000000e+00, !5216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5239)
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !5242
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !5243
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !5243
  %9 = fadd float %6, %8, !dbg !5244
  %10 = tail call float @Rand_FloatRange(float noundef %6, float noundef %9) #11, !dbg !5245
  %11 = fmul float %10, 3.000000e+01, !dbg !5246
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !5247
  store float %11, ptr %12, align 8, !dbg !5248
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !5249
  store float 0.000000e+00, ptr %13, align 4, !dbg !5250
  %14 = fcmp ugt float %11, 0.000000e+00, !dbg !5251
  br i1 %14, label %15, label %483, !dbg !5253

15:                                               ; preds = %2
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !5254
  store ptr addrspace(271) null, ptr %16, align 8, !dbg !5255
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !5256
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !5257
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !5258
  store ptr addrspace(271) null, ptr %18, align 16, !dbg !5259
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !5260
  store ptr addrspace(271) null, ptr %19, align 4, !dbg !5261
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 160, !dbg !5262
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !5262
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !5263
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !5263
  %24 = add nsw i32 %23, %21, !dbg !5264
  %25 = tail call i32 @Rand_IntRange(i32 noundef %21, i32 noundef %24) #11, !dbg !5265
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !5266
  store i32 %25, ptr %26, align 16, !dbg !5267
  %27 = icmp slt i32 %25, 1, !dbg !5268
  br i1 %27, label %483, label %28, !dbg !5270

28:                                               ; preds = %15
  %29 = load float, ptr %12, align 8, !dbg !5271
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !5272
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !5272
  %32 = fmul float %29, %31, !dbg !5273
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !5274
  store float %32, ptr %33, align 8, !dbg !5275
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !5276
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !5276
  %36 = fsub float 1.000000e+00, %35, !dbg !5277
  %37 = fmul float %29, %36, !dbg !5278
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !5279
  store float %37, ptr %38, align 4, !dbg !5280
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !5281
  store float %37, ptr %39, align 16, !dbg !5282
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 328, !dbg !5283
  %41 = load float, ptr %40, align 8, !dbg !5284
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !5285
  store float %41, ptr %42, align 4, !dbg !5286
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !5287
  %44 = load float, ptr %43, align 16, !dbg !5288
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !5289
  store float %44, ptr %45, align 16, !dbg !5290
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !5291
  store float 0.000000e+00, ptr %46, align 4, !dbg !5292
  %47 = fsub float %44, %41, !dbg !5293
  %48 = fmul float %29, %47, !dbg !5294
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !5295
  store float %48, ptr %49, align 8, !dbg !5296
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !5297
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !5297
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !5298
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !5298
  %54 = fadd float %51, %53, !dbg !5299
  %55 = tail call float @Rand_FloatRange(float noundef %51, float noundef %54) #11, !dbg !5300
  %56 = fmul float %55, 3.000000e+01, !dbg !5301
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !5302
  store float %56, ptr %57, align 4, !dbg !5303
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !5304
  %59 = load ptr addrspace(271), ptr @gEftZapMgr, align 4, !dbg !5305
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 7776, !dbg !5306
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !5307
  tail call void @Mtx_Copy(ptr noundef nonnull %58, ptr noundef %61) #11, !dbg !5308
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 171, !dbg !5309
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !5309
  switch i8 %63, label %72 [
    i8 0, label %68
    i8 2, label %64
  ], !dbg !5311

64:                                               ; preds = %28
  %65 = tail call i32 @Port_Rand() #11, !dbg !5312
  %66 = and i32 %65, 1, !dbg !5313
  %67 = icmp eq i32 %66, 0, !dbg !5314
  br i1 %67, label %68, label %72, !dbg !5315

68:                                               ; preds = %28, %64
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5316
  %70 = load i32, ptr %69, align 4, !dbg !5318
  %71 = or i32 %70, 512, !dbg !5319
  store i32 %71, ptr %69, align 4, !dbg !5320
  br label %72, !dbg !5321

72:                                               ; preds = %28, %68, %64
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76, !dbg !5322
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !5323
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !5324
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !5325
  %77 = fadd float %74, %76, !dbg !5326
  %78 = tail call float @Rand_FloatRange(float noundef %74, float noundef %77) #11, !dbg !5327
    #dbg_value(float %78, !5216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5239)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !5328
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !5328
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 92, !dbg !5329
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !5329
  %83 = fadd float %80, %82, !dbg !5330
  %84 = tail call float @Rand_FloatRange(float noundef %80, float noundef %83) #11, !dbg !5331
    #dbg_value(float %84, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !5332
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !5332
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !5333
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !5333
  %89 = fadd float %86, %88, !dbg !5334
  %90 = tail call float @Rand_FloatRange(float noundef %86, float noundef %89) #11, !dbg !5335
    #dbg_value(float %90, !5216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5239)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 180, !dbg !5336
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !5336
  %93 = and i32 %92, 1, !dbg !5338
  %94 = icmp eq i32 %93, 0, !dbg !5339
  %95 = fadd float %78, %90, !dbg !5340
  %96 = fmul float %95, 5.000000e-01, !dbg !5340
  %97 = select i1 %94, float %84, float %96, !dbg !5340
    #dbg_value(float %97, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %98 = fsub float %97, %78, !dbg !5341
  %99 = load float, ptr %12, align 8, !dbg !5342
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !5343
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !5343
  %102 = fmul float %99, %101, !dbg !5344
  %103 = fdiv float %98, %102, !dbg !5345
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !5346
  store float %103, ptr %104, align 4, !dbg !5347
  %105 = fsub float %90, %97, !dbg !5348
  %106 = load float, ptr addrspace(271) %100, align 4, !dbg !5349
  %107 = fsub float 1.000000e+00, %106, !dbg !5350
  %108 = fmul float %99, %107, !dbg !5351
  %109 = fdiv float %105, %108, !dbg !5352
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !5353
  store float %109, ptr %110, align 8, !dbg !5354
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !5355
  store float %78, ptr %111, align 16, !dbg !5356
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 173, !dbg !5357
  %113 = load i8, ptr addrspace(271) %112, align 1, !dbg !5357
  switch i8 %113, label %122 [
    i8 0, label %118
    i8 2, label %114
  ], !dbg !5359

114:                                              ; preds = %72
  %115 = tail call i32 @Port_Rand() #11, !dbg !5360
  %116 = and i32 %115, 1, !dbg !5361
  %117 = icmp eq i32 %116, 0, !dbg !5362
  br i1 %117, label %118, label %122, !dbg !5363

118:                                              ; preds = %72, %114
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5364
  %120 = load i32, ptr %119, align 4, !dbg !5366
  %121 = or i32 %120, 2048, !dbg !5367
  store i32 %121, ptr %119, align 4, !dbg !5368
  br label %122, !dbg !5369

122:                                              ; preds = %72, %118, %114
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !5370
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !5371
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !5372
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !5373
  %127 = fadd float %124, %126, !dbg !5374
  %128 = tail call float @Rand_FloatRange(float noundef %124, float noundef %127) #11, !dbg !5375
    #dbg_value(float %128, !5216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5239)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !5376
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !5376
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !5377
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !5377
  %133 = fadd float %130, %132, !dbg !5378
  %134 = tail call float @Rand_FloatRange(float noundef %130, float noundef %133) #11, !dbg !5379
    #dbg_value(float %134, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !5380
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !5380
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !5381
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !5381
  %139 = fadd float %136, %138, !dbg !5382
  %140 = tail call float @Rand_FloatRange(float noundef %136, float noundef %139) #11, !dbg !5383
    #dbg_value(float %140, !5216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5239)
  %141 = load i32, ptr addrspace(271) %91, align 4, !dbg !5384
  %142 = and i32 %141, 4, !dbg !5386
  %143 = icmp eq i32 %142, 0, !dbg !5387
  %144 = fadd float %128, %140, !dbg !5388
  %145 = fmul float %144, 5.000000e-01, !dbg !5388
  %146 = select i1 %143, float %134, float %145, !dbg !5388
    #dbg_value(float %146, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %147 = fsub float %146, %128, !dbg !5389
  %148 = load float, ptr %12, align 8, !dbg !5390
  %149 = load float, ptr addrspace(271) %100, align 4, !dbg !5391
  %150 = fmul float %148, %149, !dbg !5392
  %151 = fdiv float %147, %150, !dbg !5393
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !5394
  store float %151, ptr %152, align 4, !dbg !5395
  %153 = fsub float %140, %146, !dbg !5396
  %154 = load float, ptr addrspace(271) %100, align 4, !dbg !5397
  %155 = fsub float 1.000000e+00, %154, !dbg !5398
  %156 = fmul float %148, %155, !dbg !5399
  %157 = fdiv float %153, %156, !dbg !5400
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !5401
  store float %157, ptr %158, align 8, !dbg !5402
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !5403
  store float %128, ptr %159, align 8, !dbg !5404
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 174, !dbg !5405
  %161 = load i8, ptr addrspace(271) %160, align 2, !dbg !5405
  switch i8 %161, label %170 [
    i8 0, label %166
    i8 2, label %162
  ], !dbg !5407

162:                                              ; preds = %122
  %163 = tail call i32 @Port_Rand() #11, !dbg !5408
  %164 = and i32 %163, 1, !dbg !5409
  %165 = icmp eq i32 %164, 0, !dbg !5410
  br i1 %165, label %166, label %170, !dbg !5411

166:                                              ; preds = %122, %162
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5412
  %168 = load i32, ptr %167, align 4, !dbg !5414
  %169 = or i32 %168, 4096, !dbg !5415
  store i32 %169, ptr %167, align 4, !dbg !5416
  br label %170, !dbg !5417

170:                                              ; preds = %122, %166, %162
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 175, !dbg !5418
  %172 = load i8, ptr addrspace(271) %171, align 1, !dbg !5418
  switch i8 %172, label %181 [
    i8 1, label %177
    i8 2, label %173
  ], !dbg !5420

173:                                              ; preds = %170
  %174 = tail call i32 @Port_Rand() #11, !dbg !5421
  %175 = and i32 %174, 1, !dbg !5422
  %176 = icmp eq i32 %175, 0, !dbg !5423
  br i1 %176, label %177, label %181, !dbg !5424

177:                                              ; preds = %170, %173
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5425
  %179 = load i32, ptr %178, align 4, !dbg !5427
  %180 = or i32 %179, 8192, !dbg !5428
  store i32 %180, ptr %178, align 4, !dbg !5429
  br label %181, !dbg !5430

181:                                              ; preds = %170, %177, %173
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 124, !dbg !5431
  %183 = load float, ptr addrspace(271) %182, align 4, !dbg !5431
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !5432
  %185 = load float, ptr addrspace(271) %184, align 4, !dbg !5432
  %186 = fadd float %183, %185, !dbg !5433
  %187 = tail call float @Rand_FloatRange(float noundef %183, float noundef %186) #11, !dbg !5434
  %188 = fmul float %187, 0x401921FB40000000, !dbg !5435
  %189 = tail call float @EftMath_WrapAngle(float noundef %188) #11, !dbg !5436
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !5437
  store float %189, ptr %190, align 4, !dbg !5438
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !5439
  %192 = load float, ptr addrspace(271) %191, align 4, !dbg !5440
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !5441
  %194 = load float, ptr addrspace(271) %193, align 4, !dbg !5442
  %195 = fadd float %192, %194, !dbg !5443
  %196 = tail call float @Rand_FloatRange(float noundef %192, float noundef %195) #11, !dbg !5444
  %197 = fmul float %196, 0x400921FB40000000, !dbg !5445
    #dbg_value(float %197, !5216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5239)
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !5446
  %199 = load float, ptr addrspace(271) %198, align 4, !dbg !5446
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !5447
  %201 = load float, ptr addrspace(271) %200, align 4, !dbg !5447
  %202 = fadd float %199, %201, !dbg !5448
  %203 = tail call float @Rand_FloatRange(float noundef %199, float noundef %202) #11, !dbg !5449
  %204 = fmul float %203, 0x400921FB40000000, !dbg !5450
    #dbg_value(float %204, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 108, !dbg !5451
  %206 = load float, ptr addrspace(271) %205, align 4, !dbg !5451
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !5452
  %208 = load float, ptr addrspace(271) %207, align 4, !dbg !5452
  %209 = fadd float %206, %208, !dbg !5453
  %210 = tail call float @Rand_FloatRange(float noundef %206, float noundef %209) #11, !dbg !5454
  %211 = fmul float %210, 0x400921FB40000000, !dbg !5455
    #dbg_value(float %211, !5216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5239)
  %212 = load i32, ptr addrspace(271) %91, align 4, !dbg !5456
  %213 = and i32 %212, 8, !dbg !5458
  %214 = icmp eq i32 %213, 0, !dbg !5459
  %215 = fadd float %197, %211, !dbg !5460
  %216 = fmul float %215, 5.000000e-01, !dbg !5460
  %217 = select i1 %214, float %204, float %216, !dbg !5460
    #dbg_value(float %217, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %218 = fsub float %217, %197, !dbg !5461
  %219 = load float, ptr %12, align 8, !dbg !5462
  %220 = load float, ptr addrspace(271) %100, align 4, !dbg !5463
  %221 = fmul float %219, %220, !dbg !5464
  %222 = fdiv float %218, %221, !dbg !5465
  %223 = tail call float @EftMath_WrapAngle(float noundef %222) #11, !dbg !5466
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !5467
  store float %223, ptr %224, align 4, !dbg !5468
  %225 = fsub float %211, %217, !dbg !5469
  %226 = load float, ptr %12, align 8, !dbg !5470
  %227 = load float, ptr addrspace(271) %100, align 4, !dbg !5471
  %228 = fsub float 1.000000e+00, %227, !dbg !5472
  %229 = fmul float %226, %228, !dbg !5473
  %230 = fdiv float %225, %229, !dbg !5474
  %231 = tail call float @EftMath_WrapAngle(float noundef %230) #11, !dbg !5475
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !5476
  store float %231, ptr %232, align 8, !dbg !5477
  %233 = tail call float @EftMath_WrapAngle(float noundef %197) #11, !dbg !5478
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !5479
  store float %233, ptr %234, align 4, !dbg !5480
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 172, !dbg !5481
  %236 = load i8, ptr addrspace(271) %235, align 4, !dbg !5481
  switch i8 %236, label %245 [
    i8 0, label %241
    i8 2, label %237
  ], !dbg !5483

237:                                              ; preds = %181
  %238 = tail call i32 @Port_Rand() #11, !dbg !5484
  %239 = and i32 %238, 1, !dbg !5485
  %240 = icmp eq i32 %239, 0, !dbg !5486
  br i1 %240, label %241, label %245, !dbg !5487

241:                                              ; preds = %181, %237
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5488
  %243 = load i32, ptr %242, align 4, !dbg !5490
  %244 = or i32 %243, 1024, !dbg !5491
  store i32 %244, ptr %242, align 4, !dbg !5492
  br label %245, !dbg !5493

245:                                              ; preds = %181, %241, %237
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !5494
  %247 = load float, ptr addrspace(271) %246, align 4, !dbg !5495
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !5496
  %249 = load float, ptr addrspace(271) %248, align 4, !dbg !5497
  %250 = fadd float %247, %249, !dbg !5498
  %251 = tail call float @Rand_FloatRange(float noundef %247, float noundef %250) #11, !dbg !5499
    #dbg_value(float %251, !5216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5239)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !5500
  %253 = load float, ptr addrspace(271) %252, align 4, !dbg !5500
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !5501
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !5501
  %256 = fadd float %253, %255, !dbg !5502
  %257 = tail call float @Rand_FloatRange(float noundef %253, float noundef %256) #11, !dbg !5503
    #dbg_value(float %257, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !5504
  %259 = load float, ptr addrspace(271) %258, align 4, !dbg !5504
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !5505
  %261 = load float, ptr addrspace(271) %260, align 4, !dbg !5505
  %262 = fadd float %259, %261, !dbg !5506
  %263 = tail call float @Rand_FloatRange(float noundef %259, float noundef %262) #11, !dbg !5507
    #dbg_value(float %263, !5216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5239)
  %264 = load i32, ptr addrspace(271) %91, align 4, !dbg !5508
  %265 = and i32 %264, 2, !dbg !5510
  %266 = icmp eq i32 %265, 0, !dbg !5511
  %267 = fadd float %251, %263, !dbg !5512
  %268 = fmul float %267, 5.000000e-01, !dbg !5512
  %269 = select i1 %266, float %257, float %268, !dbg !5512
    #dbg_value(float %269, !5216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5239)
  %270 = load float, ptr %12, align 8, !dbg !5513
    #dbg_value(float %270, !5218, !DIExpression(), !5514)
  %271 = fsub float %269, %251, !dbg !5515
  %272 = load float, ptr addrspace(271) %100, align 4, !dbg !5516
  %273 = fmul float %270, %272, !dbg !5517
  %274 = fdiv float %271, %273, !dbg !5518
  %275 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !5519
  store float %274, ptr %275, align 4, !dbg !5520
  %276 = fsub float %263, %269, !dbg !5521
  %277 = load float, ptr addrspace(271) %100, align 4, !dbg !5522
  %278 = fsub float 1.000000e+00, %277, !dbg !5523
  %279 = fmul float %270, %278, !dbg !5524
  %280 = fdiv float %276, %279, !dbg !5525
  %281 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !5526
  store float %280, ptr %281, align 8, !dbg !5527
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !5528
  store float %251, ptr %282, align 16, !dbg !5529
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !5530
    #dbg_assign(i8 0, !5220, !DIExpression(), !5531, ptr %3, !DIExpression(), !5238)
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 170, !dbg !5532
  %284 = load i8, ptr addrspace(271) %283, align 2, !dbg !5532
  switch i8 %284, label %293 [
    i8 0, label %289
    i8 2, label %285
  ], !dbg !5534

285:                                              ; preds = %245
  %286 = tail call i32 @Port_Rand() #11, !dbg !5535
  %287 = and i32 %286, 1, !dbg !5536
  %288 = icmp eq i32 %287, 0, !dbg !5537
  br i1 %288, label %289, label %293, !dbg !5538

289:                                              ; preds = %245, %285
  %290 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !5539
  %291 = load i32, ptr %290, align 4, !dbg !5541
  %292 = or i32 %291, 256, !dbg !5542
  store i32 %292, ptr %290, align 4, !dbg !5543
  br label %293, !dbg !5544

293:                                              ; preds = %245, %289, %285
  %294 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !5545
  %295 = load float, ptr %294, align 16, !dbg !5546
  %296 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !5547
  %297 = load float, ptr %296, align 16, !dbg !5548
  %298 = fadd float %295, %297, !dbg !5549
  %299 = tail call float @Rand_FloatRange(float noundef %295, float noundef %298) #11, !dbg !5550
  store float %299, ptr %0, align 16, !dbg !5551
  %300 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !5552
  %301 = load float, ptr %300, align 4, !dbg !5552
  %302 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !5553
  %303 = load float, ptr %302, align 4, !dbg !5553
  %304 = fadd float %301, %303, !dbg !5554
  %305 = tail call float @Rand_FloatRange(float noundef %301, float noundef %304) #11, !dbg !5555
  %306 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !5556
  store float %305, ptr %306, align 4, !dbg !5557
  %307 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !5558
  %308 = load float, ptr %307, align 8, !dbg !5558
  %309 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !5559
  %310 = load float, ptr %309, align 8, !dbg !5559
  %311 = fadd float %308, %310, !dbg !5560
  %312 = tail call float @Rand_FloatRange(float noundef %308, float noundef %311) #11, !dbg !5561
  %313 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5562
  store float %312, ptr %313, align 8, !dbg !5563
  %314 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !5564
  %315 = load float, ptr %314, align 4, !dbg !5564
  %316 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !5565
  %317 = load float, ptr %316, align 4, !dbg !5565
  %318 = fadd float %315, %317, !dbg !5566
  %319 = tail call float @Rand_FloatRange(float noundef %315, float noundef %318) #11, !dbg !5567
  %320 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5568
  store float %319, ptr %320, align 4, !dbg !5569
  %321 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !5570
  %322 = load float, ptr %321, align 16, !dbg !5571
  %323 = getelementptr inbounds nuw i8, ptr %1, i64 240, !dbg !5572
  %324 = load float, ptr %323, align 16, !dbg !5573
  %325 = fadd float %322, %324, !dbg !5574
  %326 = tail call float @Rand_FloatRange(float noundef %322, float noundef %325) #11, !dbg !5575
  store float %326, ptr %3, align 16, !dbg !5576, !DIAssignID !5577
    #dbg_assign(float %326, !5220, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5577, ptr %3, !DIExpression(), !5238)
  %327 = getelementptr inbounds nuw i8, ptr %1, i64 212, !dbg !5578
  %328 = load float, ptr %327, align 4, !dbg !5578
  %329 = getelementptr inbounds nuw i8, ptr %1, i64 244, !dbg !5579
  %330 = load float, ptr %329, align 4, !dbg !5579
  %331 = fadd float %328, %330, !dbg !5580
  %332 = tail call float @Rand_FloatRange(float noundef %328, float noundef %331) #11, !dbg !5581
  %333 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !5582
  store float %332, ptr %333, align 4, !dbg !5583, !DIAssignID !5584
    #dbg_assign(float %332, !5220, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5584, ptr %333, !DIExpression(), !5238)
  %334 = getelementptr inbounds nuw i8, ptr %1, i64 216, !dbg !5585
  %335 = load float, ptr %334, align 8, !dbg !5585
  %336 = getelementptr inbounds nuw i8, ptr %1, i64 248, !dbg !5586
  %337 = load float, ptr %336, align 8, !dbg !5586
  %338 = fadd float %335, %337, !dbg !5587
  %339 = tail call float @Rand_FloatRange(float noundef %335, float noundef %338) #11, !dbg !5588
  %340 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !5589
  store float %339, ptr %340, align 8, !dbg !5590, !DIAssignID !5591
    #dbg_assign(float %339, !5220, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5591, ptr %340, !DIExpression(), !5238)
  %341 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !5592
  store float 0.000000e+00, ptr %341, align 4, !dbg !5593, !DIAssignID !5594
    #dbg_assign(float 0.000000e+00, !5220, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5594, ptr %341, !DIExpression(), !5238)
  tail call void @Vec4_Clamp(ptr noundef nonnull %0, ptr noundef nonnull %0, float noundef 0.000000e+00, float noundef 2.550000e+02) #11, !dbg !5595
  call void @Vec4_Clamp(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 2.550000e+02) #11, !dbg !5596
  %342 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !5597
  call void @Vec4_Copy(ptr noundef nonnull %342, ptr noundef nonnull %0) #11, !dbg !5598
  %343 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !5599
  store float 0.000000e+00, ptr %343, align 4, !dbg !5600
  %344 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !5601
  call void @Vec3_Sub(ptr noundef nonnull %344, ptr noundef nonnull %3, ptr noundef nonnull %342) #11, !dbg !5602
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !5603
  %345 = load i32, ptr addrspace(271) %91, align 4, !dbg !5604
  %346 = and i32 %345, 32, !dbg !5606
  %347 = icmp eq i32 %346, 0, !dbg !5607
  br i1 %347, label %380, label %348, !dbg !5608

348:                                              ; preds = %293
  %349 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !5609
  %350 = load float, ptr %349, align 16, !dbg !5611
  %351 = fmul float %350, 3.000000e+01, !dbg !5612
  %352 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !5613
  store float %351, ptr %352, align 16, !dbg !5614
  %353 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !5615
  store float 0.000000e+00, ptr %353, align 4, !dbg !5616
  %354 = fcmp ugt float %351, 0.000000e+00, !dbg !5617
  br i1 %354, label %355, label %483, !dbg !5619

355:                                              ; preds = %348
  %356 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !5620
  %357 = getelementptr inbounds nuw i8, ptr %1, i64 276, !dbg !5621
  %358 = load float, ptr %357, align 4, !dbg !5621
  %359 = load float, ptr %356, align 16, !dbg !5622
  %360 = fsub float %358, %359, !dbg !5623
  %361 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !5624
  store float %360, ptr %361, align 16, !dbg !5625
  %362 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !5626
  %363 = getelementptr inbounds nuw i8, ptr %1, i64 292, !dbg !5627
  %364 = load float, ptr %363, align 4, !dbg !5627
  %365 = load float, ptr %362, align 16, !dbg !5628
  %366 = fsub float %364, %365, !dbg !5629
  %367 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !5630
  store float %366, ptr %367, align 4, !dbg !5631
  %368 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !5632
  %369 = getelementptr inbounds nuw i8, ptr %1, i64 308, !dbg !5633
  %370 = load float, ptr %369, align 4, !dbg !5633
  %371 = load float, ptr %368, align 16, !dbg !5634
  %372 = fsub float %370, %371, !dbg !5635
  %373 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !5636
  store float %372, ptr %373, align 8, !dbg !5637
  %374 = load float, ptr %356, align 16, !dbg !5638
  %375 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !5639
  store float %374, ptr %375, align 4, !dbg !5640
  %376 = load float, ptr %362, align 16, !dbg !5641
  %377 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !5642
  store float %376, ptr %377, align 8, !dbg !5643
  %378 = load float, ptr %368, align 16, !dbg !5644
  %379 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !5645
  store float %378, ptr %379, align 4, !dbg !5646
  br label %380, !dbg !5647

380:                                              ; preds = %355, %293
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 169, !dbg !5648
  %382 = load i8, ptr addrspace(271) %381, align 1, !dbg !5649
  switch i8 %382, label %439 [
    i8 0, label %383
    i8 1, label %399
  ], !dbg !5650

383:                                              ; preds = %380
  %384 = load float, ptr %190, align 4, !dbg !5651
  %385 = call float @Port_cosf(float noundef %384) #11, !dbg !5653
  %386 = load float, ptr %159, align 8, !dbg !5654
  %387 = fmul float %385, %386, !dbg !5655
  %388 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !5656
  %389 = load float, ptr %388, align 16, !dbg !5656
  %390 = fmul float %387, %389, !dbg !5657
  %391 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !5658
  store float %390, ptr %391, align 16, !dbg !5659
  %392 = load float, ptr %190, align 4, !dbg !5660
  %393 = call float @Port_sinf(float noundef %392) #11, !dbg !5661
  %394 = load float, ptr %159, align 8, !dbg !5662
  %395 = fmul float %393, %394, !dbg !5663
  %396 = load float, ptr %388, align 16, !dbg !5664
  %397 = fmul float %395, %396, !dbg !5665
  %398 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !5666
  store float %397, ptr %398, align 4, !dbg !5667
  br label %435, !dbg !5668

399:                                              ; preds = %380
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !5669
  %401 = load float, ptr addrspace(271) %400, align 4, !dbg !5669
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !5670
  %403 = load float, ptr addrspace(271) %402, align 4, !dbg !5670
  %404 = call float @Rand_FloatRange(float noundef %401, float noundef %403) #11, !dbg !5671
  %405 = fmul float %404, 0x400921FB40000000, !dbg !5672
  %406 = call float @EftMath_WrapAngle(float noundef %405) #11, !dbg !5673
  %407 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !5674
  store float %406, ptr %407, align 4, !dbg !5675
  %408 = load float, ptr %190, align 4, !dbg !5676
  %409 = call float @Port_cosf(float noundef %408) #11, !dbg !5677
  %410 = load float, ptr %159, align 8, !dbg !5678
  %411 = load float, ptr %407, align 4, !dbg !5679
  %412 = call float @Port_cosf(float noundef %411) #11, !dbg !5680
  %413 = fmul float %410, %412, !dbg !5681
  %414 = fmul float %409, %413, !dbg !5682
  %415 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !5683
  %416 = load float, ptr %415, align 16, !dbg !5683
  %417 = fmul float %416, %414, !dbg !5684
  %418 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !5685
  store float %417, ptr %418, align 16, !dbg !5686
  %419 = load float, ptr %190, align 4, !dbg !5687
  %420 = call float @Port_sinf(float noundef %419) #11, !dbg !5688
  %421 = load float, ptr %159, align 8, !dbg !5689
  %422 = load float, ptr %407, align 4, !dbg !5690
  %423 = call float @Port_cosf(float noundef %422) #11, !dbg !5691
  %424 = fmul float %421, %423, !dbg !5692
  %425 = fmul float %420, %424, !dbg !5693
  %426 = load float, ptr %415, align 16, !dbg !5694
  %427 = fmul float %426, %425, !dbg !5695
  %428 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !5696
  store float %427, ptr %428, align 4, !dbg !5697
  %429 = load float, ptr %407, align 4, !dbg !5698
  %430 = call float @Port_sinf(float noundef %429) #11, !dbg !5699
  %431 = load float, ptr %159, align 8, !dbg !5700
  %432 = fmul float %430, %431, !dbg !5701
  %433 = load float, ptr %415, align 16, !dbg !5702
  %434 = fmul float %432, %433, !dbg !5703
  br label %435, !dbg !5704

435:                                              ; preds = %383, %399
  %436 = phi float [ %434, %399 ], [ 0.000000e+00, %383 ]
  %437 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !5705
  store float %436, ptr %437, align 8, !dbg !5705
  %438 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !5705
  store float 1.000000e+00, ptr %438, align 4, !dbg !5705
  br label %439, !dbg !5706

439:                                              ; preds = %435, %380
  %440 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !5706
  %441 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !5707
  call void @Vec3_Normalize(ptr noundef nonnull %440, ptr noundef nonnull %441) #11, !dbg !5708
    #dbg_value(i32 0, !5217, !DIExpression(), !5239)
  %442 = load i32, ptr %26, align 16, !dbg !5709
  %443 = icmp sgt i32 %442, 0, !dbg !5710
  br i1 %443, label %448, label %483, !dbg !5711

444:                                              ; preds = %448
  %445 = add nuw nsw i32 %449, 1, !dbg !5712
    #dbg_value(i32 %445, !5217, !DIExpression(), !5239)
  %446 = load i32, ptr %26, align 16, !dbg !5709
  %447 = icmp slt i32 %445, %446, !dbg !5713
  br i1 %447, label %448, label %483, !dbg !5714, !llvm.loop !5715

448:                                              ; preds = %439, %444
  %449 = phi i32 [ %445, %444 ], [ 0, %439 ]
    #dbg_value(i32 %449, !5217, !DIExpression(), !5239)
  %450 = call i32 @EftZap_AddNode(ptr noundef nonnull %0) #11, !dbg !5718
  %451 = icmp eq i32 %450, 0, !dbg !5719
    #dbg_value(i32 %449, !5217, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !5239)
  br i1 %451, label %452, label %444, !dbg !5720

452:                                              ; preds = %448
  %453 = load ptr addrspace(271), ptr %16, align 8, !dbg !5721
    #dbg_value(ptr addrspace(271) %453, !5222, !DIExpression(), !5722)
  %454 = icmp eq ptr addrspace(271) %453, null, !dbg !5723
  br i1 %454, label %483, label %455, !dbg !5724

455:                                              ; preds = %452, %479
  %456 = phi ptr addrspace(271) [ %481, %479 ], [ %453, %452 ]
    #dbg_value(ptr addrspace(271) %456, !5222, !DIExpression(), !5722)
  %457 = getelementptr inbounds nuw i8, ptr addrspace(271) %456, i32 32, !dbg !5725
  store i32 0, ptr addrspace(271) %457, align 16, !dbg !5726
  %458 = load ptr addrspace(271), ptr %16, align 8, !dbg !5727
  %459 = icmp eq ptr addrspace(271) %458, null, !dbg !5728
  br i1 %459, label %479, label %460, !dbg !5729

460:                                              ; preds = %455
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %456, i32 40, !dbg !5730
  %462 = load ptr addrspace(271), ptr addrspace(271) %461, align 8, !dbg !5731
    #dbg_value(ptr addrspace(271) %462, !5227, !DIExpression(), !5732)
  %463 = icmp eq ptr addrspace(271) %462, null, !dbg !5733
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %456, i32 36, !dbg !5734
  %465 = load ptr addrspace(271), ptr addrspace(271) %464, align 4, !dbg !5735
  %466 = icmp eq ptr addrspace(271) %465, null, !dbg !5736
  br i1 %463, label %467, label %471, !dbg !5737

467:                                              ; preds = %460
    #dbg_value(ptr addrspace(271) %465, !5232, !DIExpression(), !5738)
  br i1 %466, label %468, label %469, !dbg !5739

468:                                              ; preds = %467
  store ptr addrspace(271) null, ptr %16, align 8, !dbg !5741
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !5743
  br label %479, !dbg !5744

469:                                              ; preds = %467
  store ptr addrspace(271) %465, ptr %16, align 8, !dbg !5745
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 40, !dbg !5747
  store ptr addrspace(271) null, ptr addrspace(271) %470, align 8, !dbg !5748
  br label %479

471:                                              ; preds = %460
    #dbg_value(ptr addrspace(271) %465, !5235, !DIExpression(), !5749)
  br i1 %466, label %472, label %474, !dbg !5750

472:                                              ; preds = %471
  store ptr addrspace(271) %462, ptr %17, align 4, !dbg !5752
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %462, i32 36, !dbg !5754
  store ptr addrspace(271) null, ptr addrspace(271) %473, align 4, !dbg !5755
  br label %479, !dbg !5756

474:                                              ; preds = %471
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 40, !dbg !5757
  store ptr addrspace(271) %462, ptr addrspace(271) %475, align 8, !dbg !5759
  %476 = load ptr addrspace(271), ptr addrspace(271) %464, align 4, !dbg !5760
  %477 = load ptr addrspace(271), ptr addrspace(271) %461, align 8, !dbg !5761
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %477, i32 36, !dbg !5762
  store ptr addrspace(271) %476, ptr addrspace(271) %478, align 4, !dbg !5763
  br label %479

479:                                              ; preds = %469, %468, %474, %472, %455
  %480 = getelementptr inbounds nuw i8, ptr addrspace(271) %456, i32 36, !dbg !5764
  %481 = load ptr addrspace(271), ptr addrspace(271) %480, align 4, !dbg !5765
    #dbg_value(ptr addrspace(271) %481, !5222, !DIExpression(), !5722)
  %482 = icmp eq ptr addrspace(271) %481, null, !dbg !5766
  br i1 %482, label %483, label %455, !dbg !5767, !llvm.loop !5768

483:                                              ; preds = %444, %479, %439, %452, %348, %15, %2
  %484 = phi i32 [ 0, %452 ], [ 0, %2 ], [ 0, %15 ], [ 0, %348 ], [ 1, %439 ], [ 0, %479 ], [ 1, %444 ], !dbg !5239
  ret i32 %484, !dbg !5771
}

; Function Attrs: noimplicitfloat
declare !dbg !5772 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5775 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5776 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5779 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5782 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5785 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5786 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5787 dso_local i32 @EftZap_AddNode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5790 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5791 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5794 dso_local void @Mtx_RotateX(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5797 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5798 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5801 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5804 dso_local i32 @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5807 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!274, !275, !276, !277, !278, !279, !280}
!llvm.ident = !{!281}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_ab_c.c", directory: "/src")
!2 = !{!3, !6, !19, !20, !46, !47, !50, !53, !71, !76, !131, !196, !199, !202, !206, !209, !215, !220, !221, !74, !225, !112, !226, !268}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DISubroutineType(types: !8)
!8 = !{null, !9, !9}
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !11, line: 13, baseType: !12)
!11 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !11, line: 8, size: 128, elements: !13)
!13 = !{!14, !16, !17, !18}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !12, file: !11, line: 9, baseType: !15, size: 32)
!15 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !12, file: !11, line: 10, baseType: !15, size: 32, offset: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !12, file: !11, line: 11, baseType: !15, size: 32, offset: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !12, file: !11, line: 12, baseType: !15, size: 32, offset: 96)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcView", file: !22, line: 563, baseType: !23)
!22 = !DIFile(filename: "port/build/gen/src/src/battle/eft_ab_c.c", directory: "/src")
!23 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcView", file: !22, line: 556, size: 4480, elements: !24)
!24 = !{!25, !33, !34, !40, !41, !45}
!25 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !23, file: !22, line: 557, baseType: !26, size: 512)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !11, line: 27, baseType: !27)
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !11, line: 25, size: 512, elements: !28)
!28 = !{!29}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !27, file: !11, line: 26, baseType: !30, size: 512)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 512, elements: !31)
!31 = !{!32, !32}
!32 = !DISubrange(count: 4)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !23, file: !22, line: 558, baseType: !26, size: 512, offset: 512)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !23, file: !22, line: 559, baseType: !35, size: 1536, offset: 1024)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 1536, elements: !38)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !37)
!37 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!38 = !{!39}
!39 = !DISubrange(count: 192)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !23, file: !22, line: 560, baseType: !26, size: 512, offset: 2560)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !23, file: !22, line: 561, baseType: !42, size: 1280, offset: 3072)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 1280, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 160)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !23, file: !22, line: 562, baseType: !10, size: 128, offset: 4352)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !15)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!48 = !DISubroutineType(types: !49)
!49 = !{null, !9, !9, !9}
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !9, !9, !46}
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DISubroutineType(types: !55)
!55 = !{null, !56, !9, !9, !9}
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcVert", file: !58, line: 44, baseType: !59)
!58 = !DIFile(filename: "include/battle/eft_ac.h", directory: "/src")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcVert", file: !58, line: 40, size: 384, elements: !60)
!60 = !{!61, !69, !70}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !59, file: !58, line: 41, baseType: !62, size: 128, align: 128)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcVec", file: !58, line: 28, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcVec", file: !58, line: 26, size: 128, align: 128, elements: !64)
!64 = !{!65, !66, !67, !68}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !63, file: !58, line: 27, baseType: !46, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !63, file: !58, line: 27, baseType: !46, size: 32, offset: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !63, file: !58, line: 27, baseType: !46, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !63, file: !58, line: 27, baseType: !46, size: 32, offset: 96)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !59, file: !58, line: 42, baseType: !62, size: 128, align: 128, offset: 128)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !59, file: !58, line: 43, baseType: !62, size: 128, align: 128, offset: 256)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!72 = !DISubroutineType(types: !73)
!73 = !{null, !56, !74, !74, !74, !74, !74, !3, !46}
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !75)
!75 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!77 = !DISubroutineType(types: !78)
!78 = !{null, !79, !100, !74}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRibbonCur", file: !58, line: 146, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRibbonCur", file: !58, line: 134, size: 640, elements: !82)
!82 = !{!83, !84, !88, !89, !90, !91, !92, !93, !94, !95, !96}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !81, file: !58, line: 135, baseType: !10, size: 128)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !81, file: !58, line: 136, baseType: !85, size: 96, offset: 128)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 96, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 3)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "pulseAmp", scope: !81, file: !58, line: 137, baseType: !85, size: 96, offset: 224)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !81, file: !58, line: 138, baseType: !46, size: 32, offset: 320)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !81, file: !58, line: 139, baseType: !46, size: 32, offset: 352)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "widthBase", scope: !81, file: !58, line: 140, baseType: !46, size: 32, offset: 384)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "widthAmp", scope: !81, file: !58, line: 141, baseType: !46, size: 32, offset: 416)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "widthTime", scope: !81, file: !58, line: 142, baseType: !46, size: 32, offset: 448)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !81, file: !58, line: 143, baseType: !46, size: 32, offset: 480)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !81, file: !58, line: 144, baseType: !46, size: 32, offset: 512)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !81, file: !58, line: 145, baseType: !97, size: 96, offset: 544)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 96, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 12)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 64)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRibbonArg", file: !58, line: 131, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRibbonArg", file: !58, line: 120, size: 512, elements: !103)
!103 = !{!104, !105, !106, !107, !108, !109, !110, !111, !113, !129}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !102, file: !58, line: 121, baseType: !62, size: 128, align: 128)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !102, file: !58, line: 122, baseType: !62, size: 128, align: 128, offset: 128)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !102, file: !58, line: 123, baseType: !74, size: 32, offset: 256)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !102, file: !58, line: 124, baseType: !74, size: 32, offset: 288)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !102, file: !58, line: 125, baseType: !74, size: 32, offset: 320)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !102, file: !58, line: 126, baseType: !46, size: 32, offset: 352)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !102, file: !58, line: 127, baseType: !46, size: 32, offset: 384)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !102, file: !58, line: 128, baseType: !112, size: 32, offset: 416)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "prm", scope: !102, file: !58, line: 129, baseType: !114, size: 32, offset: 448)
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRibbonPrm", file: !58, line: 117, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRibbonPrm", file: !58, line: 108, size: 192, elements: !117)
!117 = !{!118, !119, !120, !121, !125, !126, !127, !128}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !116, file: !58, line: 109, baseType: !74, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !116, file: !58, line: 110, baseType: !36, size: 8, offset: 32)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !116, file: !58, line: 111, baseType: !36, size: 8, offset: 40)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !116, file: !58, line: 112, baseType: !122, size: 16, offset: 48)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 16, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 2)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !116, file: !58, line: 113, baseType: !46, size: 32, offset: 64)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !116, file: !58, line: 114, baseType: !46, size: 32, offset: 96)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "animTime", scope: !116, file: !58, line: 115, baseType: !46, size: 32, offset: 128)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !116, file: !58, line: 116, baseType: !46, size: 32, offset: 160)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !102, file: !58, line: 130, baseType: !130, size: 32, offset: 480)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !134, !100}
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 64)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRibbon", file: !58, line: 195, baseType: !136)
!136 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRibbon", file: !58, line: 160, size: 3840, elements: !137)
!137 = !{!138, !157, !158, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !192}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !136, file: !58, line: 161, baseType: !139, size: 32)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRibbonNode", file: !58, line: 157, baseType: !141)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRibbonNode", file: !58, line: 149, size: 544, elements: !142)
!142 = !{!143, !144, !145, !149, !150, !151, !155}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !141, file: !58, line: 150, baseType: !74, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !141, file: !58, line: 151, baseType: !36, size: 8, offset: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !141, file: !58, line: 152, baseType: !146, size: 88, offset: 40)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 88, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 11)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !141, file: !58, line: 153, baseType: !10, size: 128, offset: 128)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !141, file: !58, line: 154, baseType: !10, size: 128, offset: 256)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !141, file: !58, line: 155, baseType: !152, size: 128, offset: 384)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 128, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 16)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !141, file: !58, line: 156, baseType: !156, size: 32, offset: 512)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !136, file: !58, line: 162, baseType: !139, size: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !136, file: !58, line: 163, baseType: !159, size: 64, offset: 64)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 64, elements: !123)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !136, file: !58, line: 164, baseType: !101, size: 512, offset: 128)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !136, file: !58, line: 165, baseType: !80, size: 640, offset: 640)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !136, file: !58, line: 166, baseType: !10, size: 128, offset: 1280)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "scaleA", scope: !136, file: !58, line: 167, baseType: !10, size: 128, offset: 1408)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "scaleB", scope: !136, file: !58, line: 168, baseType: !10, size: 128, offset: 1536)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !136, file: !58, line: 169, baseType: !74, size: 32, offset: 1664)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !136, file: !58, line: 170, baseType: !74, size: 32, offset: 1696)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !136, file: !58, line: 171, baseType: !74, size: 32, offset: 1728)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "maxNodes", scope: !136, file: !58, line: 172, baseType: !74, size: 32, offset: 1760)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "wantNodes", scope: !136, file: !58, line: 173, baseType: !74, size: 32, offset: 1792)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "numNodes", scope: !136, file: !58, line: 174, baseType: !74, size: 32, offset: 1824)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !136, file: !58, line: 175, baseType: !46, size: 32, offset: 1856)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !136, file: !58, line: 176, baseType: !46, size: 32, offset: 1888)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "fadeDelay", scope: !136, file: !58, line: 177, baseType: !46, size: 32, offset: 1920)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !136, file: !58, line: 178, baseType: !46, size: 32, offset: 1952)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "animFrame", scope: !136, file: !58, line: 179, baseType: !46, size: 32, offset: 1984)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "animTime", scope: !136, file: !58, line: 180, baseType: !46, size: 32, offset: 2016)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !136, file: !58, line: 181, baseType: !46, size: 32, offset: 2048)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !136, file: !58, line: 182, baseType: !46, size: 32, offset: 2080)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "widthFrame", scope: !136, file: !58, line: 183, baseType: !46, size: 32, offset: 2112)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "pulseFrame", scope: !136, file: !58, line: 184, baseType: !46, size: 32, offset: 2144)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInFrame", scope: !136, file: !58, line: 185, baseType: !46, size: 32, offset: 2176)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutFrame", scope: !136, file: !58, line: 186, baseType: !46, size: 32, offset: 2208)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInTime", scope: !136, file: !58, line: 187, baseType: !46, size: 32, offset: 2240)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutTime", scope: !136, file: !58, line: 188, baseType: !46, size: 32, offset: 2272)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !136, file: !58, line: 189, baseType: !46, size: 32, offset: 2304)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !136, file: !58, line: 190, baseType: !46, size: 32, offset: 2336)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "scrollPos", scope: !136, file: !58, line: 191, baseType: !46, size: 32, offset: 2368)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "numTex", scope: !136, file: !58, line: 192, baseType: !74, size: 32, offset: 2400)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !136, file: !58, line: 193, baseType: !190, size: 1024, align: 128, offset: 2432)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 1024, align: 128, elements: !191)
!191 = !{!32, !124}
!192 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !136, file: !58, line: 194, baseType: !193, size: 384, offset: 3456)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 384, elements: !194)
!194 = !{!195}
!195 = !DISubrange(count: 6)
!196 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !197, size: 32)
!197 = !DISubroutineType(types: !198)
!198 = !{null, !134}
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !200, size: 32)
!200 = !DISubroutineType(types: !201)
!201 = !{!74, !134, !100}
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !203, size: 32)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205, !134, !100}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !207, size: 32)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !134, !100, !205}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 32)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !211, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRibbonMgr", file: !58, line: 214, baseType: !212)
!212 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRibbonMgr", file: !58, line: 211, size: 2368, elements: !213)
!213 = !{!214, !216}
!214 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !212, file: !58, line: 212, baseType: !215, size: 32)
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !212, file: !58, line: 213, baseType: !217, size: 2336, offset: 32)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 2336, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 292)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 32)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 32)
!222 = !DISubroutineType(types: !223)
!223 = !{null, !134, !74, !224, !74, !74}
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !227, size: 32)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcQuadPkt", file: !58, line: 88, baseType: !228)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcQuadPkt", file: !58, line: 74, size: 1152, elements: !229)
!229 = !{!230, !233, !234, !235, !236, !237, !238, !239, !240}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !228, file: !58, line: 75, baseType: !231, size: 32)
!231 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !232)
!232 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !228, file: !58, line: 76, baseType: !215, size: 32, offset: 32)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !228, file: !58, line: 77, baseType: !231, size: 32, offset: 64)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !228, file: !58, line: 78, baseType: !231, size: 32, offset: 96)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !228, file: !58, line: 79, baseType: !3, size: 64, offset: 128)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !228, file: !58, line: 80, baseType: !3, size: 64, offset: 192)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !228, file: !58, line: 81, baseType: !3, size: 64, offset: 256)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !228, file: !58, line: 82, baseType: !3, size: 64, offset: 320)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !228, file: !58, line: 87, baseType: !241, size: 768, offset: 384)
!241 = !DICompositeType(tag: DW_TAG_array_type, baseType: !242, size: 768, elements: !267)
!242 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !228, file: !58, line: 83, size: 192, elements: !243)
!243 = !{!244, !253, !259}
!244 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !242, file: !58, line: 84, baseType: !245, size: 64)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcRgbaq", file: !58, line: 68, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcRgbaq", file: !58, line: 65, size: 64, elements: !247)
!247 = !{!248, !249, !250, !251, !252}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !246, file: !58, line: 66, baseType: !36, size: 8)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !246, file: !58, line: 66, baseType: !36, size: 8, offset: 8)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !246, file: !58, line: 66, baseType: !36, size: 8, offset: 16)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !246, file: !58, line: 66, baseType: !36, size: 8, offset: 24)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !246, file: !58, line: 67, baseType: !46, size: 32, offset: 32)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !242, file: !58, line: 85, baseType: !254, size: 64, offset: 64)
!254 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcSt", file: !58, line: 72, baseType: !255)
!255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcSt", file: !58, line: 70, size: 64, elements: !256)
!256 = !{!257, !258}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !255, file: !58, line: 71, baseType: !46, size: 32)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !255, file: !58, line: 71, baseType: !46, size: 32, offset: 32)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !242, file: !58, line: 86, baseType: !260, size: 64, offset: 128)
!260 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcXyzf", file: !58, line: 63, baseType: !261)
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcXyzf", file: !58, line: 58, size: 64, elements: !262)
!262 = !{!263, !264, !265, !266}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !261, file: !58, line: 59, baseType: !3, size: 16, flags: DIFlagBitField, extraData: i64 0)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !261, file: !58, line: 60, baseType: !3, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !261, file: !58, line: 61, baseType: !3, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !261, file: !58, line: 62, baseType: !3, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!267 = !{!32}
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 32)
!269 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcOtPrim", file: !58, line: 94, baseType: !270)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcOtPrim", file: !58, line: 91, size: 64, elements: !271)
!271 = !{!272, !273}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !270, file: !58, line: 92, baseType: !231, size: 32)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !270, file: !58, line: 93, baseType: !215, size: 32, offset: 32)
!274 = !{i32 7, !"Dwarf Version", i32 4}
!275 = !{i32 2, !"Debug Info Version", i32 3}
!276 = !{i32 1, !"wchar_size", i32 2}
!277 = !{i32 8, !"PIC Level", i32 2}
!278 = !{i32 7, !"uwtable", i32 2}
!279 = !{i32 1, !"MaxTLSAlign", i32 65536}
!280 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!281 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!282 = distinct !DISubprogram(name: "EftRibbon_AllocNode", scope: !22, file: !22, line: 36, type: !283, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !418, keyInstructions: true)
!283 = !DISubroutineType(types: !284)
!284 = !{!285, !312}
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !286, size: 64)
!286 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnNode", file: !287, line: 423, baseType: !288)
!287 = !DIFile(filename: "include/battle/eft_ab.h", directory: "/src")
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbnNode", file: !287, line: 413, size: 640, elements: !289)
!289 = !{!290, !291, !292, !293, !306, !307, !308, !310, !311}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !288, file: !287, line: 414, baseType: !74, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !288, file: !287, line: 415, baseType: !36, size: 8, offset: 32)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !288, file: !287, line: 416, baseType: !146, size: 88, offset: 40)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !288, file: !287, line: 417, baseType: !294, size: 128, align: 128, offset: 128)
!294 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnVec", file: !287, line: 353, baseType: !295)
!295 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftRbnVec", file: !287, line: 348, size: 128, align: 128, elements: !296)
!296 = !{!297, !304}
!297 = !DIDerivedType(tag: DW_TAG_member, scope: !295, file: !287, line: 349, baseType: !298, size: 128)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !295, file: !287, line: 349, size: 128, elements: !299)
!299 = !{!300, !301, !302, !303}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !298, file: !287, line: 350, baseType: !46, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !298, file: !287, line: 350, baseType: !46, size: 32, offset: 32)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !298, file: !287, line: 350, baseType: !46, size: 32, offset: 64)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !298, file: !287, line: 350, baseType: !46, size: 32, offset: 96)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !295, file: !287, line: 352, baseType: !305, size: 128)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 128, elements: !267)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !288, file: !287, line: 418, baseType: !294, size: 128, align: 128, offset: 256)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !288, file: !287, line: 419, baseType: !294, size: 128, align: 128, offset: 384)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !288, file: !287, line: 420, baseType: !309, size: 32, offset: 512)
!309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !288, size: 32)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !288, file: !287, line: 421, baseType: !309, size: 32, offset: 544)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !288, file: !287, line: 422, baseType: !159, size: 64, offset: 576)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 64)
!313 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbn", file: !287, line: 457, baseType: !314)
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbn", file: !287, line: 428, size: 3840, elements: !315)
!315 = !{!316, !318, !319, !320, !378, !394, !395, !396, !397, !398, !399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !417}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !314, file: !287, line: 429, baseType: !317, size: 32)
!317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !286, size: 32)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !314, file: !287, line: 430, baseType: !317, size: 32, offset: 32)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !314, file: !287, line: 431, baseType: !159, size: 64, offset: 64)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !314, file: !287, line: 432, baseType: !321, size: 512, offset: 128)
!321 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnArg", file: !287, line: 395, baseType: !322)
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbnArg", file: !287, line: 384, size: 512, elements: !323)
!323 = !{!324, !325, !326, !327, !328, !329, !330, !331, !345, !364}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !322, file: !287, line: 385, baseType: !294, size: 128, align: 128)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !322, file: !287, line: 386, baseType: !294, size: 128, align: 128, offset: 128)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !322, file: !287, line: 387, baseType: !74, size: 32, offset: 256)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !322, file: !287, line: 388, baseType: !74, size: 32, offset: 288)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "texBase", scope: !322, file: !287, line: 389, baseType: !74, size: 32, offset: 320)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !322, file: !287, line: 390, baseType: !46, size: 32, offset: 352)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !322, file: !287, line: 391, baseType: !46, size: 32, offset: 384)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !322, file: !287, line: 392, baseType: !332, size: 32, offset: 416)
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !333, size: 32)
!333 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbTex", file: !287, line: 47, baseType: !334)
!334 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbTex", file: !287, line: 43, size: 2112, elements: !335)
!335 = !{!336, !343, !344}
!336 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !334, file: !287, line: 44, baseType: !337, size: 2048)
!337 = !DICompositeType(tag: DW_TAG_array_type, baseType: !338, size: 2048, elements: !153)
!338 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAbTexEntry", file: !287, line: 40, baseType: !339)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAbTexEntry", file: !287, line: 37, size: 128, elements: !340)
!340 = !{!341, !342}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !339, file: !287, line: 38, baseType: !3, size: 64)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !339, file: !287, line: 39, baseType: !3, size: 64, offset: 64)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !334, file: !287, line: 45, baseType: !74, size: 32, offset: 2048)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !334, file: !287, line: 46, baseType: !231, size: 32, offset: 2080)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "prm", scope: !322, file: !287, line: 393, baseType: !346, size: 32, offset: 448)
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 32)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnPrm", file: !287, line: 371, baseType: !348)
!348 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbnPrm", file: !287, line: 356, size: 768, elements: !349)
!349 = !{!350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363}
!350 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !348, file: !287, line: 357, baseType: !74, size: 32)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !348, file: !287, line: 358, baseType: !36, size: 8, offset: 32)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !348, file: !287, line: 359, baseType: !36, size: 8, offset: 40)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !348, file: !287, line: 360, baseType: !122, size: 16, offset: 48)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !348, file: !287, line: 361, baseType: !46, size: 32, offset: 64)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !348, file: !287, line: 362, baseType: !46, size: 32, offset: 96)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "animTime", scope: !348, file: !287, line: 363, baseType: !46, size: 32, offset: 128)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !348, file: !287, line: 364, baseType: !46, size: 32, offset: 160)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !348, file: !287, line: 365, baseType: !85, size: 96, offset: 192)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "widthLo", scope: !348, file: !287, line: 366, baseType: !85, size: 96, offset: 288)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "widthHi", scope: !348, file: !287, line: 367, baseType: !85, size: 96, offset: 384)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "widthTime", scope: !348, file: !287, line: 368, baseType: !85, size: 96, offset: 480)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !348, file: !287, line: 369, baseType: !85, size: 96, offset: 576)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !348, file: !287, line: 370, baseType: !85, size: 96, offset: 672)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !322, file: !287, line: 394, baseType: !365, size: 32, offset: 480)
!365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !366, size: 32)
!366 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnAnim", file: !287, line: 381, baseType: !367)
!367 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbnAnim", file: !287, line: 374, size: 1536, elements: !368)
!368 = !{!369, !371, !372, !375, !376, !377}
!369 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !367, file: !287, line: 375, baseType: !370, size: 384, align: 128)
!370 = !DICompositeType(tag: DW_TAG_array_type, baseType: !294, size: 384, align: 128, elements: !86)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !367, file: !287, line: 376, baseType: !370, size: 384, align: 128, offset: 384)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "pulseR", scope: !367, file: !287, line: 377, baseType: !373, size: 192, offset: 768)
!373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 192, elements: !374)
!374 = !{!87, !124}
!375 = !DIDerivedType(tag: DW_TAG_member, name: "pulseG", scope: !367, file: !287, line: 378, baseType: !373, size: 192, offset: 960)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "pulseB", scope: !367, file: !287, line: 379, baseType: !373, size: 192, offset: 1152)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !367, file: !287, line: 380, baseType: !85, size: 96, offset: 1344)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !314, file: !287, line: 433, baseType: !379, size: 640, offset: 640)
!379 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnCur", file: !287, line: 410, baseType: !380)
!380 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbnCur", file: !287, line: 398, size: 640, elements: !381)
!381 = !{!382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392}
!382 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !380, file: !287, line: 399, baseType: !294, size: 128, align: 128)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !380, file: !287, line: 400, baseType: !85, size: 96, offset: 128)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "pulseAmp", scope: !380, file: !287, line: 401, baseType: !85, size: 96, offset: 224)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !380, file: !287, line: 402, baseType: !46, size: 32, offset: 320)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !380, file: !287, line: 403, baseType: !46, size: 32, offset: 352)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "widthBase", scope: !380, file: !287, line: 404, baseType: !46, size: 32, offset: 384)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "widthAmp", scope: !380, file: !287, line: 405, baseType: !46, size: 32, offset: 416)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "widthTime", scope: !380, file: !287, line: 406, baseType: !46, size: 32, offset: 448)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !380, file: !287, line: 407, baseType: !46, size: 32, offset: 480)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !380, file: !287, line: 408, baseType: !46, size: 32, offset: 512)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !380, file: !287, line: 409, baseType: !393, size: 96, offset: 544)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 96, elements: !86)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !314, file: !287, line: 434, baseType: !294, size: 128, align: 128, offset: 1280)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !314, file: !287, line: 435, baseType: !294, size: 128, align: 128, offset: 1408)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !314, file: !287, line: 436, baseType: !294, size: 128, align: 128, offset: 1536)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !314, file: !287, line: 437, baseType: !74, size: 32, offset: 1664)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4", scope: !314, file: !287, line: 438, baseType: !159, size: 64, offset: 1696)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "maxNodes", scope: !314, file: !287, line: 439, baseType: !74, size: 32, offset: 1760)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !314, file: !287, line: 440, baseType: !74, size: 32, offset: 1792)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "numNodes", scope: !314, file: !287, line: 441, baseType: !74, size: 32, offset: 1824)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "unkE8", scope: !314, file: !287, line: 442, baseType: !305, size: 128, offset: 1856)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "animFrame", scope: !314, file: !287, line: 443, baseType: !46, size: 32, offset: 1984)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "animTime", scope: !314, file: !287, line: 444, baseType: !46, size: 32, offset: 2016)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "animSplit", scope: !314, file: !287, line: 445, baseType: !46, size: 32, offset: 2048)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !314, file: !287, line: 446, baseType: !46, size: 32, offset: 2080)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "unk108", scope: !314, file: !287, line: 447, baseType: !85, size: 96, offset: 2112)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutFrame", scope: !314, file: !287, line: 448, baseType: !46, size: 32, offset: 2208)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInTime", scope: !314, file: !287, line: 449, baseType: !46, size: 32, offset: 2240)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutTime", scope: !314, file: !287, line: 450, baseType: !46, size: 32, offset: 2272)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !314, file: !287, line: 451, baseType: !46, size: 32, offset: 2304)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !314, file: !287, line: 452, baseType: !46, size: 32, offset: 2336)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "scrollPos", scope: !314, file: !287, line: 453, baseType: !46, size: 32, offset: 2368)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "numTex", scope: !314, file: !287, line: 454, baseType: !74, size: 32, offset: 2400)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !314, file: !287, line: 455, baseType: !416, size: 1024, offset: 2432)
!416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !338, size: 1024, elements: !191)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !314, file: !287, line: 456, baseType: !193, size: 384, offset: 3456)
!418 = !{!419, !420, !421, !422}
!419 = !DILocalVariable(name: "w", arg: 1, scope: !282, file: !22, line: 36, type: !312)
!420 = !DILocalVariable(name: "node", scope: !282, file: !22, line: 37, type: !317)
!421 = !DILocalVariable(name: "i", scope: !282, file: !22, line: 38, type: !74)
!422 = !DILocalVariable(name: "n", scope: !282, file: !22, line: 39, type: !74)
!423 = !DILocation(line: 0, scope: !282)
!424 = !DILocation(line: 38, column: 13, scope: !282)
!425 = !DILocation(line: 38, column: 28, scope: !282)
!426 = !DILocation(line: 38, column: 28, scope: !282, atomGroup: 2, atomRank: 2)
!427 = !DILocation(line: 41, column: 5, scope: !282, atomGroup: 170, atomRank: 1)
!428 = !DILocation(line: 42, column: 13, scope: !429)
!429 = distinct !DILexicalBlock(scope: !430, file: !22, line: 42, column: 13)
!430 = distinct !DILexicalBlock(scope: !431, file: !22, line: 41, column: 31)
!431 = distinct !DILexicalBlock(scope: !282, file: !22, line: 41, column: 5)
!432 = !DILocation(line: 42, column: 37, scope: !429)
!433 = !DILocation(line: 42, column: 43, scope: !429, atomGroup: 6, atomRank: 2)
!434 = !DILocation(line: 42, column: 43, scope: !429, atomGroup: 6, atomRank: 1)
!435 = !DILocation(line: 44, column: 20, scope: !436)
!436 = distinct !DILexicalBlock(scope: !429, file: !22, line: 42, column: 49)
!437 = !DILocation(line: 44, column: 13, scope: !436)
!438 = !DILocation(line: 45, column: 37, scope: !436, atomGroup: 8, atomRank: 2)
!439 = !DILocation(line: 45, column: 13, scope: !436)
!440 = !DILocation(line: 45, column: 28, scope: !436)
!441 = !DILocation(line: 45, column: 33, scope: !436, atomGroup: 8, atomRank: 1)
!442 = !DILocation(line: 46, column: 17, scope: !443)
!443 = distinct !DILexicalBlock(scope: !436, file: !22, line: 46, column: 17)
!444 = !DILocation(line: 46, column: 32, scope: !443)
!445 = !DILocation(line: 46, column: 37, scope: !443, atomGroup: 9, atomRank: 2)
!446 = !DILocation(line: 46, column: 37, scope: !443, atomGroup: 9, atomRank: 1)
!447 = !DILocation(line: 47, column: 37, scope: !448, atomGroup: 10, atomRank: 1)
!448 = distinct !DILexicalBlock(scope: !443, file: !22, line: 46, column: 45)
!449 = !DILocation(line: 48, column: 13, scope: !448)
!450 = !DILocation(line: 51, column: 10, scope: !430, atomGroup: 12, atomRank: 2)
!451 = !DILocation(line: 52, column: 15, scope: !452, atomGroup: 13, atomRank: 2)
!452 = distinct !DILexicalBlock(scope: !430, file: !22, line: 52, column: 13)
!453 = !DILocation(line: 52, column: 15, scope: !452, atomGroup: 13, atomRank: 1)
!454 = !DILocation(line: 42, column: 43, scope: !429, atomGroup: 380, atomRank: 2)
!455 = !DILocation(line: 42, column: 43, scope: !429, atomGroup: 380, atomRank: 1)
!456 = !DILocation(line: 51, column: 10, scope: !430, atomGroup: 381, atomRank: 2)
!457 = !DILocation(line: 52, column: 15, scope: !452, atomGroup: 382, atomRank: 2)
!458 = !DILocation(line: 52, column: 15, scope: !452, atomGroup: 382, atomRank: 1)
!459 = !DILocation(line: 41, column: 27, scope: !431, atomGroup: 383, atomRank: 2)
!460 = !DILocation(line: 41, column: 19, scope: !431, atomGroup: 384, atomRank: 1)
!461 = !DILocation(line: 41, column: 5, scope: !282, atomGroup: 385, atomRank: 1)
!462 = distinct !{!462, !463, !464}
!463 = !DILocation(line: 41, column: 5, scope: !282)
!464 = !DILocation(line: 55, column: 5, scope: !282)
!465 = !DILocation(line: 56, column: 14, scope: !466, atomGroup: 17, atomRank: 2)
!466 = distinct !DILexicalBlock(scope: !282, file: !22, line: 56, column: 9)
!467 = !DILocation(line: 56, column: 14, scope: !466, atomGroup: 17, atomRank: 1)
!468 = !DILocation(line: 57, column: 16, scope: !469)
!469 = distinct !DILexicalBlock(scope: !470, file: !22, line: 57, column: 13)
!470 = distinct !DILexicalBlock(scope: !466, file: !22, line: 56, column: 20)
!471 = !DILocation(line: 57, column: 21, scope: !469, atomGroup: 18, atomRank: 2)
!472 = !DILocation(line: 57, column: 21, scope: !469, atomGroup: 18, atomRank: 1)
!473 = !DILocation(line: 58, column: 21, scope: !474, atomGroup: 19, atomRank: 1)
!474 = distinct !DILexicalBlock(scope: !469, file: !22, line: 57, column: 27)
!475 = !DILocation(line: 59, column: 9, scope: !474)
!476 = !DILocation(line: 60, column: 16, scope: !477)
!477 = distinct !DILexicalBlock(scope: !470, file: !22, line: 60, column: 13)
!478 = !DILocation(line: 60, column: 21, scope: !477, atomGroup: 20, atomRank: 2)
!479 = !DILocation(line: 60, column: 21, scope: !477, atomGroup: 20, atomRank: 1)
!480 = !DILocation(line: 63, column: 19, scope: !481)
!481 = distinct !DILexicalBlock(scope: !477, file: !22, line: 62, column: 16)
!482 = !DILocation(line: 63, column: 24, scope: !481, atomGroup: 22, atomRank: 1)
!483 = !DILocation(line: 64, column: 16, scope: !481)
!484 = !DILocation(line: 64, column: 22, scope: !481)
!485 = !DILocation(line: 64, column: 27, scope: !481, atomGroup: 23, atomRank: 1)
!486 = !DILocation(line: 0, scope: !477)
!487 = !DILocation(line: 68, column: 12, scope: !282, atomGroup: 26, atomRank: 2)
!488 = !DILocation(line: 68, column: 5, scope: !282, atomGroup: 26, atomRank: 1)
!489 = !DISubprogram(name: "memset", scope: !22, file: !22, line: 19, type: !490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DISubroutineType(types: !491)
!491 = !{!224, !224, !74, !231}
!492 = distinct !DISubprogram(name: "EftRibbon_FreeNodes", scope: !22, file: !22, line: 72, type: !493, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !495, keyInstructions: true)
!493 = !DISubroutineType(types: !494)
!494 = !{null, !312}
!495 = !{!496, !497, !498}
!496 = !DILocalVariable(name: "w", arg: 1, scope: !492, file: !22, line: 72, type: !312)
!497 = !DILocalVariable(name: "n", scope: !492, file: !22, line: 73, type: !317)
!498 = !DILocalVariable(name: "next", scope: !492, file: !22, line: 74, type: !317)
!499 = !DILocation(line: 0, scope: !492)
!500 = !DILocation(line: 76, column: 12, scope: !501)
!501 = distinct !DILexicalBlock(scope: !492, file: !22, line: 76, column: 9)
!502 = !DILocation(line: 76, column: 17, scope: !501, atomGroup: 1, atomRank: 2)
!503 = !DILocation(line: 76, column: 17, scope: !501, atomGroup: 1, atomRank: 1)
!504 = !DILocation(line: 0, scope: !505)
!505 = distinct !DILexicalBlock(scope: !501, file: !22, line: 76, column: 23)
!506 = !DILocation(line: 79, column: 23, scope: !507)
!507 = distinct !DILexicalBlock(scope: !505, file: !22, line: 78, column: 12)
!508 = !DILocation(line: 79, column: 23, scope: !507, atomGroup: 3, atomRank: 2)
!509 = !DILocation(line: 80, column: 22, scope: !507, atomGroup: 4, atomRank: 1)
!510 = !DILocation(line: 82, column: 23, scope: !505, atomGroup: 6, atomRank: 1)
!511 = !DILocation(line: 82, column: 9, scope: !507, atomGroup: 7, atomRank: 1)
!512 = distinct !{!512, !513, !514}
!513 = !DILocation(line: 78, column: 9, scope: !505)
!514 = !DILocation(line: 82, column: 27, scope: !505)
!515 = !DILocation(line: 84, column: 13, scope: !492, atomGroup: 8, atomRank: 1)
!516 = !DILocation(line: 85, column: 8, scope: !492)
!517 = !DILocation(line: 85, column: 13, scope: !492, atomGroup: 9, atomRank: 1)
!518 = !DILocation(line: 86, column: 1, scope: !492, atomGroup: 10, atomRank: 1)
!519 = distinct !DISubprogram(name: "EftRibbon_SetTexPair", scope: !22, file: !22, line: 89, type: !520, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !523, keyInstructions: true)
!520 = !DISubroutineType(types: !521)
!521 = !{null, !312, !74, !522, !74, !74}
!522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 64)
!523 = !{!524, !525, !526, !527, !528}
!524 = !DILocalVariable(name: "w", arg: 1, scope: !519, file: !22, line: 89, type: !312)
!525 = !DILocalVariable(name: "slot", arg: 2, scope: !519, file: !22, line: 89, type: !74)
!526 = !DILocalVariable(name: "tex", arg: 3, scope: !519, file: !22, line: 89, type: !522)
!527 = !DILocalVariable(name: "image", arg: 4, scope: !519, file: !22, line: 89, type: !74)
!528 = !DILocalVariable(name: "palette", arg: 5, scope: !519, file: !22, line: 89, type: !74)
!529 = !DILocation(line: 0, scope: !519)
!530 = !DILocation(line: 90, column: 11, scope: !519)
!531 = !DILocation(line: 90, column: 6, scope: !519)
!532 = !DILocation(line: 90, column: 31, scope: !519)
!533 = !DILocation(line: 90, column: 31, scope: !519, atomGroup: 1, atomRank: 1)
!534 = !DILocation(line: 91, column: 5, scope: !519)
!535 = !DILocation(line: 91, column: 31, scope: !519)
!536 = !DILocation(line: 91, column: 31, scope: !519, atomGroup: 2, atomRank: 1)
!537 = !DILocation(line: 92, column: 12, scope: !519)
!538 = !DILocation(line: 92, column: 20, scope: !519, atomGroup: 3, atomRank: 1)
!539 = !DILocation(line: 93, column: 1, scope: !519, atomGroup: 4, atomRank: 1)
!540 = distinct !DISubprogram(name: "EftRibbon_UpdateTex", scope: !22, file: !22, line: 96, type: !541, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !545, keyInstructions: true)
!541 = !DISubroutineType(types: !542)
!542 = !{null, !543, !312, !544}
!543 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 64)
!544 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !321, size: 64)
!545 = !{!546, !547, !548, !549}
!546 = !DILocalVariable(name: "prm", arg: 1, scope: !540, file: !22, line: 96, type: !543)
!547 = !DILocalVariable(name: "w", arg: 2, scope: !540, file: !22, line: 96, type: !312)
!548 = !DILocalVariable(name: "arg", arg: 3, scope: !540, file: !22, line: 96, type: !544)
!549 = !DILocalVariable(name: "i", scope: !540, file: !22, line: 97, type: !74)
!550 = !DILocation(line: 0, scope: !540)
!551 = !DILocation(line: 99, column: 16, scope: !552)
!552 = distinct !DILexicalBlock(scope: !540, file: !22, line: 99, column: 9)
!553 = !DILocation(line: 99, column: 21, scope: !552)
!554 = !DILocation(line: 99, column: 40, scope: !552)
!555 = !DILocation(line: 99, column: 32, scope: !552)
!556 = !DILocation(line: 99, column: 27, scope: !552)
!557 = !DILocation(line: 99, column: 27, scope: !552, atomGroup: 1, atomRank: 2)
!558 = !DILocation(line: 0, scope: !552)
!559 = !DILocation(line: 99, column: 9, scope: !552, atomGroup: 1, atomRank: 1)
!560 = !DILocation(line: 107, column: 9, scope: !561, atomGroup: 172, atomRank: 1)
!561 = distinct !DILexicalBlock(scope: !552, file: !22, line: 106, column: 12)
!562 = !DILocation(line: 107, column: 23, scope: !563, atomGroup: 12, atomRank: 1)
!563 = distinct !DILexicalBlock(scope: !561, file: !22, line: 107, column: 9)
!564 = !DILocation(line: 107, column: 9, scope: !561)
!565 = !DILocation(line: 100, column: 9, scope: !566, atomGroup: 174, atomRank: 1)
!566 = distinct !DILexicalBlock(scope: !552, file: !22, line: 99, column: 51)
!567 = !DILocation(line: 101, column: 44, scope: !568)
!568 = distinct !DILexicalBlock(scope: !569, file: !22, line: 100, column: 41)
!569 = distinct !DILexicalBlock(scope: !566, file: !22, line: 100, column: 9)
!570 = !DILocation(line: 101, column: 26, scope: !568, atomGroup: 5, atomRank: 2)
!571 = !DILocation(line: 101, column: 13, scope: !568)
!572 = !DILocation(line: 101, column: 24, scope: !568, atomGroup: 5, atomRank: 1)
!573 = !DILocation(line: 102, column: 49, scope: !568)
!574 = !DILocation(line: 102, column: 32, scope: !568)
!575 = !DILocation(line: 102, column: 65, scope: !568)
!576 = !DILocation(line: 102, column: 24, scope: !568)
!577 = !DILocation(line: 102, column: 24, scope: !568, atomGroup: 6, atomRank: 2)
!578 = !DILocation(line: 102, column: 24, scope: !568, atomGroup: 6, atomRank: 1)
!579 = !DILocation(line: 103, column: 18, scope: !568)
!580 = !DILocation(line: 103, column: 34, scope: !568)
!581 = !DILocation(line: 103, column: 13, scope: !568)
!582 = !DILocation(line: 103, column: 52, scope: !568, atomGroup: 7, atomRank: 1)
!583 = !DILocation(line: 100, column: 37, scope: !569, atomGroup: 8, atomRank: 2)
!584 = !DILocation(line: 100, column: 28, scope: !569)
!585 = !DILocation(line: 100, column: 23, scope: !569, atomGroup: 3, atomRank: 1)
!586 = !DILocation(line: 100, column: 9, scope: !566, atomGroup: 4, atomRank: 1)
!587 = distinct !{!587, !588, !589}
!588 = !DILocation(line: 100, column: 9, scope: !566)
!589 = !DILocation(line: 104, column: 9, scope: !566)
!590 = !DILocation(line: 105, column: 38, scope: !566)
!591 = !DILocation(line: 105, column: 14, scope: !566)
!592 = !DILocation(line: 105, column: 25, scope: !566)
!593 = !DILocation(line: 105, column: 30, scope: !566)
!594 = !DILocation(line: 105, column: 19, scope: !566)
!595 = !DILocation(line: 105, column: 25, scope: !566, atomGroup: 10, atomRank: 2)
!596 = !DILocation(line: 105, column: 25, scope: !566, atomGroup: 10, atomRank: 1)
!597 = !DILocation(line: 106, column: 5, scope: !566)
!598 = !DILocation(line: 108, column: 31, scope: !599)
!599 = distinct !DILexicalBlock(scope: !563, file: !22, line: 107, column: 41)
!600 = !DILocation(line: 108, column: 47, scope: !599)
!601 = !DILocation(line: 108, column: 26, scope: !599)
!602 = !DILocation(line: 108, column: 60, scope: !599, atomGroup: 14, atomRank: 2)
!603 = !DILocation(line: 108, column: 13, scope: !599)
!604 = !DILocation(line: 108, column: 24, scope: !599, atomGroup: 14, atomRank: 1)
!605 = !DILocation(line: 107, column: 37, scope: !563, atomGroup: 15, atomRank: 2)
!606 = !DILocation(line: 108, column: 60, scope: !599, atomGroup: 390, atomRank: 2)
!607 = !DILocation(line: 108, column: 24, scope: !599, atomGroup: 390, atomRank: 1)
!608 = !DILocation(line: 107, column: 37, scope: !563, atomGroup: 391, atomRank: 2)
!609 = !DILocation(line: 107, column: 9, scope: !561, atomGroup: 393, atomRank: 1)
!610 = distinct !{!610, !564, !611}
!611 = !DILocation(line: 109, column: 9, scope: !561)
!612 = !DILocation(line: 107, column: 9, scope: !561, atomGroup: 13, atomRank: 1)
!613 = !DILocation(line: 108, column: 60, scope: !599, atomGroup: 386, atomRank: 2)
!614 = !DILocation(line: 108, column: 24, scope: !599, atomGroup: 386, atomRank: 1)
!615 = !DILocation(line: 111, column: 1, scope: !540, atomGroup: 17, atomRank: 1)
!616 = !DISubprogram(name: "EftVram_AddImage", scope: !22, file: !22, line: 32, type: !617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!617 = !DISubroutineType(types: !618)
!618 = !{!3, !522, !74, !74}
!619 = !DISubprogram(name: "EftVram_AddClut", scope: !22, file: !22, line: 33, type: !620, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!620 = !DISubroutineType(types: !621)
!621 = !{!3, !522}
!622 = distinct !DISubprogram(name: "EftRibbon_LoadKey", scope: !22, file: !22, line: 114, type: !623, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !626, keyInstructions: true)
!623 = !DISubroutineType(types: !624)
!624 = !{null, !625, !544, !74}
!625 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 64)
!626 = !{!627, !628, !629, !630, !631, !632, !633, !634, !635}
!627 = !DILocalVariable(name: "cur", arg: 1, scope: !622, file: !22, line: 114, type: !625)
!628 = !DILocalVariable(name: "arg", arg: 2, scope: !622, file: !22, line: 114, type: !544)
!629 = !DILocalVariable(name: "key", arg: 3, scope: !622, file: !22, line: 114, type: !74)
!630 = !DILocalVariable(name: "r", scope: !622, file: !22, line: 115, type: !294)
!631 = !DILocalVariable(name: "g", scope: !622, file: !22, line: 116, type: !294)
!632 = !DILocalVariable(name: "b", scope: !622, file: !22, line: 117, type: !294)
!633 = !DILocalVariable(name: "prm", scope: !622, file: !22, line: 118, type: !346)
!634 = !DILocalVariable(name: "anim", scope: !622, file: !22, line: 119, type: !365)
!635 = !DILocalVariable(name: "i", scope: !622, file: !22, line: 120, type: !74)
!636 = !DILocation(line: 0, scope: !622)
!637 = !DILocation(line: 118, column: 43, scope: !622)
!638 = !DILocation(line: 118, column: 43, scope: !622, atomGroup: 1, atomRank: 2)
!639 = !DILocation(line: 119, column: 45, scope: !622)
!640 = !DILocation(line: 119, column: 45, scope: !622, atomGroup: 2, atomRank: 2)
!641 = !DILocation(line: 122, column: 29, scope: !622)
!642 = !DILocation(line: 122, column: 28, scope: !622)
!643 = !DILocation(line: 122, column: 5, scope: !622)
!644 = !DILocation(line: 124, column: 18, scope: !645, atomGroup: 6, atomRank: 2)
!645 = distinct !DILexicalBlock(scope: !646, file: !22, line: 123, column: 29)
!646 = distinct !DILexicalBlock(scope: !622, file: !22, line: 123, column: 5)
!647 = !DILocation(line: 125, column: 18, scope: !645, atomGroup: 7, atomRank: 2)
!648 = !DILocation(line: 126, column: 18, scope: !645, atomGroup: 8, atomRank: 2)
!649 = !DILocation(line: 124, column: 18, scope: !645)
!650 = !DILocation(line: 124, column: 18, scope: !645, atomGroup: 177, atomRank: 2)
!651 = !DILocation(line: 125, column: 18, scope: !645)
!652 = !DILocation(line: 125, column: 18, scope: !645, atomGroup: 178, atomRank: 2)
!653 = !DILocation(line: 126, column: 18, scope: !645)
!654 = !DILocation(line: 126, column: 18, scope: !645, atomGroup: 179, atomRank: 2)
!655 = !DILocation(line: 128, column: 10, scope: !622)
!656 = !DILocation(line: 128, column: 19, scope: !622, atomGroup: 11, atomRank: 1)
!657 = !DILocation(line: 129, column: 5, scope: !622)
!658 = !DILocation(line: 129, column: 19, scope: !622, atomGroup: 12, atomRank: 1)
!659 = !DILocation(line: 130, column: 5, scope: !622)
!660 = !DILocation(line: 130, column: 19, scope: !622, atomGroup: 13, atomRank: 1)
!661 = !DILocation(line: 131, column: 31, scope: !622, atomGroup: 14, atomRank: 2)
!662 = !DILocation(line: 131, column: 10, scope: !622)
!663 = !DILocation(line: 131, column: 22, scope: !622, atomGroup: 14, atomRank: 1)
!664 = !DILocation(line: 132, column: 31, scope: !622, atomGroup: 15, atomRank: 2)
!665 = !DILocation(line: 132, column: 5, scope: !622)
!666 = !DILocation(line: 132, column: 22, scope: !622, atomGroup: 15, atomRank: 1)
!667 = !DILocation(line: 133, column: 31, scope: !622, atomGroup: 16, atomRank: 2)
!668 = !DILocation(line: 133, column: 5, scope: !622)
!669 = !DILocation(line: 133, column: 22, scope: !622, atomGroup: 16, atomRank: 1)
!670 = !DILocation(line: 134, column: 28, scope: !622)
!671 = !DILocation(line: 134, column: 22, scope: !622)
!672 = !DILocation(line: 134, column: 43, scope: !622, atomGroup: 17, atomRank: 2)
!673 = !DILocation(line: 134, column: 10, scope: !622)
!674 = !DILocation(line: 134, column: 20, scope: !622, atomGroup: 17, atomRank: 1)
!675 = !DILocation(line: 135, column: 23, scope: !622)
!676 = !DILocation(line: 135, column: 18, scope: !622)
!677 = !DILocation(line: 135, column: 18, scope: !622, atomGroup: 18, atomRank: 2)
!678 = !DILocation(line: 135, column: 10, scope: !622)
!679 = !DILocation(line: 135, column: 16, scope: !622, atomGroup: 18, atomRank: 1)
!680 = !DILocation(line: 136, column: 19, scope: !622)
!681 = !DILocation(line: 136, column: 14, scope: !622)
!682 = !DILocation(line: 136, column: 14, scope: !622, atomGroup: 19, atomRank: 2)
!683 = !DILocation(line: 137, column: 19, scope: !622)
!684 = !DILocation(line: 137, column: 14, scope: !622)
!685 = !DILocation(line: 137, column: 14, scope: !622, atomGroup: 20, atomRank: 2)
!686 = !DILocation(line: 138, column: 10, scope: !622)
!687 = !DILocation(line: 138, column: 20, scope: !622, atomGroup: 21, atomRank: 1)
!688 = !DILocation(line: 139, column: 28, scope: !622, atomGroup: 22, atomRank: 2)
!689 = !DILocation(line: 139, column: 10, scope: !622)
!690 = !DILocation(line: 139, column: 19, scope: !622, atomGroup: 22, atomRank: 1)
!691 = !DILocation(line: 140, column: 27, scope: !622)
!692 = !DILocation(line: 140, column: 22, scope: !622)
!693 = !DILocation(line: 140, column: 42, scope: !622, atomGroup: 23, atomRank: 2)
!694 = !DILocation(line: 140, column: 10, scope: !622)
!695 = !DILocation(line: 140, column: 20, scope: !622, atomGroup: 23, atomRank: 1)
!696 = !DILocation(line: 141, column: 14, scope: !697)
!697 = distinct !DILexicalBlock(scope: !622, file: !22, line: 141, column: 9)
!698 = !DILocation(line: 141, column: 20, scope: !697)
!699 = !DILocation(line: 141, column: 20, scope: !697, atomGroup: 24, atomRank: 2)
!700 = !DILocation(line: 141, column: 20, scope: !697, atomGroup: 24, atomRank: 1)
!701 = !DILocation(line: 142, column: 27, scope: !702)
!702 = distinct !DILexicalBlock(scope: !697, file: !22, line: 141, column: 25)
!703 = !DILocation(line: 142, column: 22, scope: !702)
!704 = !DILocation(line: 142, column: 22, scope: !702, atomGroup: 25, atomRank: 2)
!705 = !DILocation(line: 142, column: 14, scope: !702)
!706 = !DILocation(line: 142, column: 20, scope: !702, atomGroup: 25, atomRank: 1)
!707 = !DILocation(line: 143, column: 28, scope: !702)
!708 = !DILocation(line: 143, column: 23, scope: !702)
!709 = !DILocation(line: 143, column: 23, scope: !702, atomGroup: 26, atomRank: 2)
!710 = !DILocation(line: 143, column: 14, scope: !702)
!711 = !DILocation(line: 143, column: 21, scope: !702, atomGroup: 26, atomRank: 1)
!712 = !DILocation(line: 144, column: 5, scope: !702)
!713 = !DILocation(line: 145, column: 1, scope: !622, atomGroup: 27, atomRank: 1)
!714 = !DISubprogram(name: "Vec4_Copy", scope: !22, file: !22, line: 22, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!715 = !DISubroutineType(types: !716)
!716 = !{null, !717, !717}
!717 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !294, size: 64)
!718 = distinct !DISubprogram(name: "EftRibbon_UpdateKeys", scope: !22, file: !22, line: 151, type: !493, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !719, keyInstructions: true)
!719 = !{!720, !721, !722, !723, !724, !725, !727, !729, !730, !731, !732, !733, !734}
!720 = !DILocalVariable(name: "w", arg: 1, scope: !718, file: !22, line: 151, type: !312)
!721 = !DILocalVariable(name: "d", scope: !718, file: !22, line: 152, type: !294)
!722 = !DILocalVariable(name: "r", scope: !718, file: !22, line: 153, type: !294)
!723 = !DILocalVariable(name: "g", scope: !718, file: !22, line: 154, type: !294)
!724 = !DILocalVariable(name: "b", scope: !718, file: !22, line: 155, type: !294)
!725 = !DILocalVariable(name: "arg", scope: !718, file: !22, line: 156, type: !726)
!726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !321, size: 32)
!727 = !DILocalVariable(name: "cur", scope: !718, file: !22, line: 157, type: !728)
!728 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 32)
!729 = !DILocalVariable(name: "anim", scope: !718, file: !22, line: 158, type: !365)
!730 = !DILocalVariable(name: "prm", scope: !718, file: !22, line: 159, type: !346)
!731 = !DILocalVariable(name: "t", scope: !718, file: !22, line: 160, type: !46)
!732 = !DILocalVariable(name: "k0", scope: !718, file: !22, line: 161, type: !74)
!733 = !DILocalVariable(name: "k1", scope: !718, file: !22, line: 162, type: !74)
!734 = !DILocalVariable(name: "i", scope: !718, file: !22, line: 163, type: !74)
!735 = distinct !DIAssignID()
!736 = !DILocation(line: 0, scope: !718)
!737 = !DILocation(line: 152, column: 5, scope: !718)
!738 = !DILocation(line: 156, column: 42, scope: !718, atomGroup: 1, atomRank: 3)
!739 = !DILocation(line: 156, column: 38, scope: !718, atomGroup: 1, atomRank: 2)
!740 = !DILocation(line: 157, column: 42, scope: !718, atomGroup: 2, atomRank: 3)
!741 = !DILocation(line: 157, column: 38, scope: !718, atomGroup: 2, atomRank: 2)
!742 = !DILocation(line: 158, column: 45, scope: !718)
!743 = !DILocation(line: 158, column: 45, scope: !718, atomGroup: 3, atomRank: 2)
!744 = !DILocation(line: 159, column: 43, scope: !718)
!745 = !DILocation(line: 159, column: 43, scope: !718, atomGroup: 4, atomRank: 2)
!746 = !DILocation(line: 165, column: 12, scope: !747)
!747 = distinct !DILexicalBlock(scope: !718, file: !22, line: 165, column: 9)
!748 = !DILocation(line: 165, column: 27, scope: !747)
!749 = !DILocation(line: 165, column: 22, scope: !747, atomGroup: 5, atomRank: 2)
!750 = !DILocation(line: 165, column: 22, scope: !747, atomGroup: 5, atomRank: 1)
!751 = !DILocation(line: 166, column: 26, scope: !752, atomGroup: 6, atomRank: 2)
!752 = distinct !DILexicalBlock(scope: !747, file: !22, line: 165, column: 38)
!753 = !DILocation(line: 169, column: 5, scope: !752)
!754 = !DILocation(line: 170, column: 27, scope: !755)
!755 = distinct !DILexicalBlock(scope: !747, file: !22, line: 169, column: 12)
!756 = !DILocation(line: 170, column: 49, scope: !755)
!757 = !DILocation(line: 170, column: 58, scope: !755)
!758 = !DILocation(line: 170, column: 43, scope: !755, atomGroup: 9, atomRank: 2)
!759 = !DILocation(line: 0, scope: !747)
!760 = !DILocation(line: 174, column: 19, scope: !718)
!761 = !DILocation(line: 174, column: 18, scope: !718)
!762 = !DILocation(line: 174, column: 37, scope: !718)
!763 = !DILocation(line: 174, column: 36, scope: !718)
!764 = !DILocation(line: 174, column: 5, scope: !718)
!765 = !DILocation(line: 175, column: 36, scope: !718)
!766 = !DILocation(line: 175, column: 42, scope: !718)
!767 = !DILocation(line: 175, column: 44, scope: !718)
!768 = !DILocation(line: 175, column: 38, scope: !718, atomGroup: 12, atomRank: 2)
!769 = !DILocation(line: 175, column: 18, scope: !718, atomGroup: 12, atomRank: 1)
!770 = !DILocation(line: 176, column: 36, scope: !718)
!771 = !DILocation(line: 176, column: 42, scope: !718)
!772 = !DILocation(line: 176, column: 44, scope: !718)
!773 = !DILocation(line: 176, column: 38, scope: !718, atomGroup: 13, atomRank: 2)
!774 = !DILocation(line: 176, column: 16, scope: !718)
!775 = !DILocation(line: 176, column: 18, scope: !718, atomGroup: 13, atomRank: 1)
!776 = !DILocation(line: 177, column: 36, scope: !718)
!777 = !DILocation(line: 177, column: 42, scope: !718)
!778 = !DILocation(line: 177, column: 44, scope: !718)
!779 = !DILocation(line: 177, column: 38, scope: !718, atomGroup: 14, atomRank: 2)
!780 = !DILocation(line: 177, column: 16, scope: !718)
!781 = !DILocation(line: 177, column: 18, scope: !718, atomGroup: 14, atomRank: 1)
!782 = !DILocation(line: 178, column: 36, scope: !718)
!783 = !DILocation(line: 178, column: 42, scope: !718)
!784 = !DILocation(line: 178, column: 44, scope: !718)
!785 = !DILocation(line: 178, column: 38, scope: !718, atomGroup: 15, atomRank: 2)
!786 = !DILocation(line: 178, column: 16, scope: !718)
!787 = !DILocation(line: 178, column: 18, scope: !718, atomGroup: 15, atomRank: 1)
!788 = !DILocation(line: 180, column: 18, scope: !789)
!789 = distinct !DILexicalBlock(scope: !790, file: !22, line: 179, column: 29)
!790 = distinct !DILexicalBlock(scope: !718, file: !22, line: 179, column: 5)
!791 = !DILocation(line: 180, column: 40, scope: !789)
!792 = !DILocation(line: 180, column: 38, scope: !789, atomGroup: 19, atomRank: 2)
!793 = distinct !DIAssignID()
!794 = !DILocation(line: 181, column: 18, scope: !789)
!795 = !DILocation(line: 181, column: 40, scope: !789)
!796 = !DILocation(line: 181, column: 38, scope: !789, atomGroup: 20, atomRank: 2)
!797 = distinct !DIAssignID()
!798 = !DILocation(line: 182, column: 18, scope: !789)
!799 = !DILocation(line: 182, column: 40, scope: !789)
!800 = !DILocation(line: 182, column: 38, scope: !789, atomGroup: 21, atomRank: 2)
!801 = distinct !DIAssignID()
!802 = !DILocation(line: 183, column: 47, scope: !789)
!803 = !DILocation(line: 183, column: 38, scope: !789, atomGroup: 22, atomRank: 2)
!804 = !DILocation(line: 184, column: 47, scope: !789)
!805 = !DILocation(line: 184, column: 38, scope: !789, atomGroup: 23, atomRank: 2)
!806 = !DILocation(line: 185, column: 47, scope: !789)
!807 = !DILocation(line: 185, column: 38, scope: !789, atomGroup: 24, atomRank: 2)
!808 = !DILocation(line: 180, column: 38, scope: !789, atomGroup: 185, atomRank: 2)
!809 = !DILocation(line: 181, column: 38, scope: !789, atomGroup: 186, atomRank: 2)
!810 = !DILocation(line: 182, column: 38, scope: !789, atomGroup: 187, atomRank: 2)
!811 = !DILocation(line: 183, column: 38, scope: !789, atomGroup: 188, atomRank: 2)
!812 = !DILocation(line: 184, column: 38, scope: !789, atomGroup: 189, atomRank: 2)
!813 = !DILocation(line: 185, column: 38, scope: !789, atomGroup: 190, atomRank: 2)
!814 = !DILocation(line: 187, column: 10, scope: !718)
!815 = !DILocation(line: 187, column: 19, scope: !718, atomGroup: 27, atomRank: 1)
!816 = !DILocation(line: 188, column: 5, scope: !718)
!817 = !DILocation(line: 188, column: 19, scope: !718, atomGroup: 28, atomRank: 1)
!818 = !DILocation(line: 189, column: 5, scope: !718)
!819 = !DILocation(line: 189, column: 19, scope: !718, atomGroup: 29, atomRank: 1)
!820 = !DILocation(line: 190, column: 31, scope: !718, atomGroup: 30, atomRank: 2)
!821 = !DILocation(line: 190, column: 10, scope: !718)
!822 = !DILocation(line: 190, column: 22, scope: !718, atomGroup: 30, atomRank: 1)
!823 = !DILocation(line: 191, column: 31, scope: !718, atomGroup: 31, atomRank: 2)
!824 = !DILocation(line: 191, column: 5, scope: !718)
!825 = !DILocation(line: 191, column: 22, scope: !718, atomGroup: 31, atomRank: 1)
!826 = !DILocation(line: 192, column: 31, scope: !718, atomGroup: 32, atomRank: 2)
!827 = !DILocation(line: 192, column: 5, scope: !718)
!828 = !DILocation(line: 192, column: 22, scope: !718, atomGroup: 32, atomRank: 1)
!829 = !DILocation(line: 193, column: 20, scope: !718)
!830 = !DILocation(line: 193, column: 14, scope: !718)
!831 = !DILocation(line: 193, column: 36, scope: !718)
!832 = !DILocation(line: 193, column: 34, scope: !718, atomGroup: 33, atomRank: 2)
!833 = distinct !DIAssignID()
!834 = !DILocation(line: 194, column: 52, scope: !718)
!835 = !DILocation(line: 194, column: 43, scope: !718)
!836 = !DILocation(line: 194, column: 57, scope: !718, atomGroup: 34, atomRank: 2)
!837 = !DILocation(line: 194, column: 10, scope: !718)
!838 = !DILocation(line: 194, column: 20, scope: !718, atomGroup: 34, atomRank: 1)
!839 = !DILocation(line: 195, column: 19, scope: !718)
!840 = !DILocation(line: 195, column: 14, scope: !718)
!841 = !DILocation(line: 195, column: 31, scope: !718)
!842 = !DILocation(line: 195, column: 29, scope: !718, atomGroup: 35, atomRank: 2)
!843 = distinct !DIAssignID()
!844 = !DILocation(line: 196, column: 42, scope: !718)
!845 = !DILocation(line: 196, column: 33, scope: !718, atomGroup: 36, atomRank: 2)
!846 = !DILocation(line: 196, column: 10, scope: !718)
!847 = !DILocation(line: 196, column: 16, scope: !718, atomGroup: 36, atomRank: 1)
!848 = !DILocation(line: 197, column: 19, scope: !718)
!849 = !DILocation(line: 197, column: 14, scope: !718)
!850 = !DILocation(line: 197, column: 33, scope: !718)
!851 = !DILocation(line: 197, column: 31, scope: !718, atomGroup: 37, atomRank: 2)
!852 = distinct !DIAssignID()
!853 = !DILocation(line: 198, column: 19, scope: !718)
!854 = !DILocation(line: 198, column: 14, scope: !718)
!855 = !DILocation(line: 198, column: 33, scope: !718)
!856 = !DILocation(line: 198, column: 31, scope: !718, atomGroup: 38, atomRank: 2)
!857 = distinct !DIAssignID()
!858 = !DILocation(line: 199, column: 19, scope: !718)
!859 = !DILocation(line: 199, column: 14, scope: !718)
!860 = !DILocation(line: 199, column: 35, scope: !718)
!861 = !DILocation(line: 199, column: 33, scope: !718, atomGroup: 39, atomRank: 2)
!862 = distinct !DIAssignID()
!863 = !DILocation(line: 200, column: 40, scope: !718)
!864 = !DILocation(line: 200, column: 31, scope: !718, atomGroup: 40, atomRank: 2)
!865 = !DILocation(line: 201, column: 40, scope: !718)
!866 = !DILocation(line: 201, column: 31, scope: !718, atomGroup: 41, atomRank: 2)
!867 = !DILocation(line: 202, column: 10, scope: !718)
!868 = !DILocation(line: 202, column: 20, scope: !718, atomGroup: 42, atomRank: 1)
!869 = !DILocation(line: 203, column: 28, scope: !718, atomGroup: 43, atomRank: 2)
!870 = !DILocation(line: 203, column: 10, scope: !718)
!871 = !DILocation(line: 203, column: 19, scope: !718, atomGroup: 43, atomRank: 1)
!872 = !DILocation(line: 204, column: 23, scope: !718)
!873 = !DILocation(line: 204, column: 51, scope: !718)
!874 = !DILocation(line: 204, column: 42, scope: !718)
!875 = !DILocation(line: 204, column: 56, scope: !718, atomGroup: 44, atomRank: 2)
!876 = !DILocation(line: 204, column: 10, scope: !718)
!877 = !DILocation(line: 204, column: 20, scope: !718, atomGroup: 44, atomRank: 1)
!878 = !DILocation(line: 205, column: 14, scope: !879)
!879 = distinct !DILexicalBlock(scope: !718, file: !22, line: 205, column: 9)
!880 = !DILocation(line: 205, column: 20, scope: !879)
!881 = !DILocation(line: 205, column: 20, scope: !879, atomGroup: 45, atomRank: 2)
!882 = !DILocation(line: 205, column: 20, scope: !879, atomGroup: 45, atomRank: 1)
!883 = !DILocation(line: 206, column: 23, scope: !884)
!884 = distinct !DILexicalBlock(scope: !879, file: !22, line: 205, column: 25)
!885 = !DILocation(line: 206, column: 18, scope: !884)
!886 = !DILocation(line: 206, column: 35, scope: !884)
!887 = !DILocation(line: 206, column: 33, scope: !884, atomGroup: 46, atomRank: 2)
!888 = distinct !DIAssignID()
!889 = !DILocation(line: 207, column: 46, scope: !884)
!890 = !DILocation(line: 207, column: 37, scope: !884, atomGroup: 47, atomRank: 2)
!891 = !DILocation(line: 207, column: 14, scope: !884)
!892 = !DILocation(line: 207, column: 20, scope: !884, atomGroup: 47, atomRank: 1)
!893 = !DILocation(line: 208, column: 23, scope: !884)
!894 = !DILocation(line: 208, column: 18, scope: !884)
!895 = !DILocation(line: 208, column: 36, scope: !884)
!896 = !DILocation(line: 208, column: 34, scope: !884, atomGroup: 48, atomRank: 2)
!897 = distinct !DIAssignID()
!898 = !DILocation(line: 209, column: 48, scope: !884)
!899 = !DILocation(line: 209, column: 39, scope: !884, atomGroup: 49, atomRank: 2)
!900 = !DILocation(line: 209, column: 14, scope: !884)
!901 = !DILocation(line: 209, column: 21, scope: !884, atomGroup: 49, atomRank: 1)
!902 = !DILocation(line: 210, column: 5, scope: !884)
!903 = !DILocation(line: 211, column: 1, scope: !718)
!904 = !DILocation(line: 211, column: 1, scope: !718, atomGroup: 50, atomRank: 1)
!905 = !DISubprogram(name: "Vec4_Sub", scope: !22, file: !22, line: 23, type: !906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!906 = !DISubroutineType(types: !907)
!907 = !{null, !717, !717, !717}
!908 = distinct !DISubprogram(name: "EftRibbon_AddNode", scope: !22, file: !22, line: 217, type: !909, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !911, keyInstructions: true)
!909 = !DISubroutineType(types: !910)
!910 = !{!74, !312, !717}
!911 = !{!912, !913, !914}
!912 = !DILocalVariable(name: "w", arg: 1, scope: !908, file: !22, line: 217, type: !312)
!913 = !DILocalVariable(name: "pos", arg: 2, scope: !908, file: !22, line: 217, type: !717)
!914 = !DILocalVariable(name: "n", scope: !908, file: !22, line: 218, type: !317)
!915 = !DILocation(line: 0, scope: !908)
!916 = !DILocation(line: 0, scope: !282, inlinedAt: !917)
!917 = distinct !DILocation(line: 218, column: 37, scope: !908)
!918 = !DILocation(line: 38, column: 13, scope: !282, inlinedAt: !917)
!919 = !DILocation(line: 38, column: 28, scope: !282, inlinedAt: !917)
!920 = !DILocation(line: 38, column: 28, scope: !282, inlinedAt: !917, atomGroup: 2, atomRank: 2)
!921 = !DILocation(line: 41, column: 5, scope: !282, inlinedAt: !917, atomGroup: 170, atomRank: 1)
!922 = !DILocation(line: 42, column: 13, scope: !429, inlinedAt: !917)
!923 = !DILocation(line: 42, column: 37, scope: !429, inlinedAt: !917)
!924 = !DILocation(line: 42, column: 43, scope: !429, inlinedAt: !917, atomGroup: 6, atomRank: 2)
!925 = !DILocation(line: 42, column: 43, scope: !429, inlinedAt: !917, atomGroup: 6, atomRank: 1)
!926 = !DILocation(line: 44, column: 20, scope: !436, inlinedAt: !917)
!927 = !DILocation(line: 44, column: 13, scope: !436, inlinedAt: !917)
!928 = !DILocation(line: 45, column: 37, scope: !436, inlinedAt: !917, atomGroup: 8, atomRank: 2)
!929 = !DILocation(line: 45, column: 13, scope: !436, inlinedAt: !917)
!930 = !DILocation(line: 45, column: 28, scope: !436, inlinedAt: !917)
!931 = !DILocation(line: 45, column: 33, scope: !436, inlinedAt: !917, atomGroup: 8, atomRank: 1)
!932 = !DILocation(line: 46, column: 17, scope: !443, inlinedAt: !917)
!933 = !DILocation(line: 46, column: 32, scope: !443, inlinedAt: !917)
!934 = !DILocation(line: 46, column: 37, scope: !443, inlinedAt: !917, atomGroup: 9, atomRank: 2)
!935 = !DILocation(line: 46, column: 37, scope: !443, inlinedAt: !917, atomGroup: 9, atomRank: 1)
!936 = !DILocation(line: 47, column: 37, scope: !448, inlinedAt: !917, atomGroup: 10, atomRank: 1)
!937 = !DILocation(line: 48, column: 13, scope: !448, inlinedAt: !917)
!938 = !DILocation(line: 51, column: 10, scope: !430, inlinedAt: !917, atomGroup: 12, atomRank: 2)
!939 = !DILocation(line: 52, column: 15, scope: !452, inlinedAt: !917, atomGroup: 13, atomRank: 2)
!940 = !DILocation(line: 52, column: 15, scope: !452, inlinedAt: !917, atomGroup: 13, atomRank: 1)
!941 = !DILocation(line: 42, column: 43, scope: !429, inlinedAt: !917, atomGroup: 394, atomRank: 2)
!942 = !DILocation(line: 42, column: 43, scope: !429, inlinedAt: !917, atomGroup: 394, atomRank: 1)
!943 = !DILocation(line: 51, column: 10, scope: !430, inlinedAt: !917, atomGroup: 395, atomRank: 2)
!944 = !DILocation(line: 52, column: 15, scope: !452, inlinedAt: !917, atomGroup: 396, atomRank: 2)
!945 = !DILocation(line: 52, column: 15, scope: !452, inlinedAt: !917, atomGroup: 396, atomRank: 1)
!946 = !DILocation(line: 41, column: 27, scope: !431, inlinedAt: !917, atomGroup: 397, atomRank: 2)
!947 = !DILocation(line: 41, column: 19, scope: !431, inlinedAt: !917, atomGroup: 398, atomRank: 1)
!948 = !DILocation(line: 41, column: 5, scope: !282, inlinedAt: !917, atomGroup: 399, atomRank: 1)
!949 = distinct !{!949, !950, !951}
!950 = !DILocation(line: 41, column: 5, scope: !282, inlinedAt: !917)
!951 = !DILocation(line: 55, column: 5, scope: !282, inlinedAt: !917)
!952 = !DILocation(line: 56, column: 14, scope: !466, inlinedAt: !917, atomGroup: 17, atomRank: 2)
!953 = !DILocation(line: 56, column: 14, scope: !466, inlinedAt: !917, atomGroup: 17, atomRank: 1)
!954 = !DILocation(line: 57, column: 16, scope: !469, inlinedAt: !917)
!955 = !DILocation(line: 57, column: 21, scope: !469, inlinedAt: !917, atomGroup: 18, atomRank: 2)
!956 = !DILocation(line: 57, column: 21, scope: !469, inlinedAt: !917, atomGroup: 18, atomRank: 1)
!957 = !DILocation(line: 58, column: 21, scope: !474, inlinedAt: !917, atomGroup: 19, atomRank: 1)
!958 = !DILocation(line: 59, column: 9, scope: !474, inlinedAt: !917)
!959 = !DILocation(line: 60, column: 16, scope: !477, inlinedAt: !917)
!960 = !DILocation(line: 60, column: 21, scope: !477, inlinedAt: !917, atomGroup: 20, atomRank: 2)
!961 = !DILocation(line: 60, column: 21, scope: !477, inlinedAt: !917, atomGroup: 20, atomRank: 1)
!962 = !DILocation(line: 63, column: 19, scope: !481, inlinedAt: !917)
!963 = !DILocation(line: 63, column: 24, scope: !481, inlinedAt: !917, atomGroup: 22, atomRank: 1)
!964 = !DILocation(line: 64, column: 16, scope: !481, inlinedAt: !917)
!965 = !DILocation(line: 64, column: 22, scope: !481, inlinedAt: !917)
!966 = !DILocation(line: 64, column: 27, scope: !481, inlinedAt: !917, atomGroup: 23, atomRank: 1)
!967 = !DILocation(line: 0, scope: !477, inlinedAt: !917)
!968 = !DILocation(line: 221, column: 18, scope: !969)
!969 = distinct !DILexicalBlock(scope: !970, file: !22, line: 220, column: 17)
!970 = distinct !DILexicalBlock(scope: !908, file: !22, line: 220, column: 9)
!971 = !DILocation(line: 221, column: 18, scope: !969, atomGroup: 3, atomRank: 2)
!972 = !DILocation(line: 221, column: 18, scope: !969, atomGroup: 3, atomRank: 1)
!973 = !DILocation(line: 222, column: 16, scope: !974)
!974 = distinct !DILexicalBlock(scope: !969, file: !22, line: 222, column: 13)
!975 = !DILocation(line: 222, column: 21, scope: !974, atomGroup: 4, atomRank: 2)
!976 = !DILocation(line: 0, scope: !974)
!977 = !DILocation(line: 222, column: 21, scope: !974, atomGroup: 4, atomRank: 1)
!978 = !DILocation(line: 230, column: 1, scope: !908, atomGroup: 7, atomRank: 1)
!979 = distinct !DISubprogram(name: "EftRibbon_InitNodes", scope: !22, file: !22, line: 233, type: !980, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !982, keyInstructions: true)
!980 = !DISubroutineType(types: !981)
!981 = !{null, !312, !544}
!982 = !{!983, !984, !985, !986, !987}
!983 = !DILocalVariable(name: "w", arg: 1, scope: !979, file: !22, line: 233, type: !312)
!984 = !DILocalVariable(name: "arg", arg: 2, scope: !979, file: !22, line: 233, type: !544)
!985 = !DILocalVariable(name: "prm", scope: !979, file: !22, line: 234, type: !346)
!986 = !DILocalVariable(name: "cur", scope: !979, file: !22, line: 235, type: !728)
!987 = !DILocalVariable(name: "i", scope: !979, file: !22, line: 236, type: !74)
!988 = !DILocation(line: 0, scope: !979)
!989 = !DILocation(line: 234, column: 43, scope: !979)
!990 = !DILocation(line: 234, column: 43, scope: !979, atomGroup: 1, atomRank: 2)
!991 = !DILocation(line: 235, column: 42, scope: !979, atomGroup: 2, atomRank: 3)
!992 = !DILocation(line: 235, column: 38, scope: !979, atomGroup: 2, atomRank: 2)
!993 = !DILocation(line: 238, column: 14, scope: !994)
!994 = distinct !DILexicalBlock(scope: !979, file: !22, line: 238, column: 9)
!995 = !DILocation(line: 238, column: 20, scope: !994)
!996 = !DILocation(line: 238, column: 20, scope: !994, atomGroup: 3, atomRank: 2)
!997 = !DILocation(line: 238, column: 20, scope: !994, atomGroup: 3, atomRank: 1)
!998 = !DILocation(line: 239, column: 12, scope: !999)
!999 = distinct !DILexicalBlock(scope: !994, file: !22, line: 238, column: 25)
!1000 = !DILocation(line: 239, column: 18, scope: !999)
!1001 = !DILocation(line: 239, column: 18, scope: !999, atomGroup: 4, atomRank: 2)
!1002 = !DILocation(line: 239, column: 18, scope: !999, atomGroup: 4, atomRank: 1)
!1003 = !DILocation(line: 241, column: 14, scope: !1004)
!1004 = distinct !DILexicalBlock(scope: !979, file: !22, line: 241, column: 9)
!1005 = !DILocation(line: 240, column: 5, scope: !999)
!1006 = !DILocation(line: 241, column: 20, scope: !1004)
!1007 = !DILocation(line: 241, column: 20, scope: !1004, atomGroup: 5, atomRank: 2)
!1008 = !DILocation(line: 241, column: 20, scope: !1004, atomGroup: 5, atomRank: 1)
!1009 = !DILocation(line: 242, column: 15, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1011, file: !22, line: 242, column: 13)
!1011 = distinct !DILexicalBlock(scope: !1004, file: !22, line: 241, column: 25)
!1012 = !DILocation(line: 242, column: 27, scope: !1010)
!1013 = !DILocation(line: 242, column: 27, scope: !1010, atomGroup: 6, atomRank: 2)
!1014 = !DILocation(line: 242, column: 13, scope: !1010, atomGroup: 6, atomRank: 1)
!1015 = !DILocation(line: 243, column: 16, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !1010, file: !22, line: 242, column: 33)
!1017 = !DILocation(line: 243, column: 22, scope: !1016)
!1018 = !DILocation(line: 243, column: 22, scope: !1016, atomGroup: 7, atomRank: 2)
!1019 = !DILocation(line: 243, column: 22, scope: !1016, atomGroup: 7, atomRank: 1)
!1020 = !DILocation(line: 244, column: 9, scope: !1016)
!1021 = !DILocation(line: 246, column: 19, scope: !979)
!1022 = !DILocation(line: 246, column: 5, scope: !979)
!1023 = !DILocation(line: 247, column: 21, scope: !979)
!1024 = !DILocation(line: 247, column: 21, scope: !979, atomGroup: 8, atomRank: 2)
!1025 = !DILocation(line: 247, column: 8, scope: !979)
!1026 = !DILocation(line: 247, column: 14, scope: !979, atomGroup: 8, atomRank: 1)
!1027 = !DILocation(line: 248, column: 19, scope: !979)
!1028 = !DILocation(line: 248, column: 5, scope: !979)
!1029 = !DILocation(line: 249, column: 14, scope: !979)
!1030 = !DILocation(line: 249, column: 16, scope: !979, atomGroup: 9, atomRank: 1)
!1031 = !DILocation(line: 250, column: 26, scope: !979)
!1032 = !DILocation(line: 250, column: 33, scope: !979, atomGroup: 10, atomRank: 2)
!1033 = !DILocation(line: 250, column: 8, scope: !979)
!1034 = !DILocation(line: 250, column: 19, scope: !979, atomGroup: 10, atomRank: 1)
!1035 = !DILocation(line: 251, column: 23, scope: !1036, atomGroup: 11, atomRank: 2)
!1036 = distinct !DILexicalBlock(scope: !979, file: !22, line: 251, column: 9)
!1037 = !DILocation(line: 251, column: 23, scope: !1036, atomGroup: 11, atomRank: 1)
!1038 = !DILocation(line: 252, column: 12, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !1036, file: !22, line: 251, column: 38)
!1040 = !DILocation(line: 252, column: 18, scope: !1039)
!1041 = !DILocation(line: 252, column: 18, scope: !1039, atomGroup: 12, atomRank: 2)
!1042 = !DILocation(line: 252, column: 18, scope: !1039, atomGroup: 12, atomRank: 1)
!1043 = !DILocation(line: 253, column: 5, scope: !1039)
!1044 = !DILocation(line: 254, column: 27, scope: !979)
!1045 = !DILocation(line: 254, column: 35, scope: !979, atomGroup: 13, atomRank: 2)
!1046 = !DILocation(line: 254, column: 8, scope: !979)
!1047 = !DILocation(line: 254, column: 20, scope: !979, atomGroup: 13, atomRank: 1)
!1048 = !DILocation(line: 255, column: 24, scope: !1049, atomGroup: 14, atomRank: 2)
!1049 = distinct !DILexicalBlock(scope: !979, file: !22, line: 255, column: 9)
!1050 = !DILocation(line: 255, column: 24, scope: !1049, atomGroup: 14, atomRank: 1)
!1051 = !DILocation(line: 256, column: 12, scope: !1052)
!1052 = distinct !DILexicalBlock(scope: !1049, file: !22, line: 255, column: 39)
!1053 = !DILocation(line: 256, column: 18, scope: !1052)
!1054 = !DILocation(line: 256, column: 18, scope: !1052, atomGroup: 15, atomRank: 2)
!1055 = !DILocation(line: 256, column: 18, scope: !1052, atomGroup: 15, atomRank: 1)
!1056 = !DILocation(line: 257, column: 5, scope: !1052)
!1057 = !DILocation(line: 258, column: 12, scope: !1058)
!1058 = distinct !DILexicalBlock(scope: !1049, file: !22, line: 257, column: 12)
!1059 = !DILocation(line: 258, column: 25, scope: !1058, atomGroup: 16, atomRank: 1)
!1060 = !DILocation(line: 260, column: 12, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !979, file: !22, line: 260, column: 9)
!1062 = !DILocation(line: 260, column: 18, scope: !1061)
!1063 = !DILocation(line: 260, column: 18, scope: !1061, atomGroup: 17, atomRank: 2)
!1064 = !DILocation(line: 260, column: 18, scope: !1061, atomGroup: 17, atomRank: 1)
!1065 = !DILocation(line: 261, column: 25, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1061, file: !22, line: 260, column: 26)
!1067 = !DILocation(line: 261, column: 25, scope: !1066, atomGroup: 18, atomRank: 2)
!1068 = !DILocation(line: 261, column: 12, scope: !1066)
!1069 = !DILocation(line: 261, column: 18, scope: !1066, atomGroup: 18, atomRank: 1)
!1070 = !DILocation(line: 262, column: 26, scope: !1066)
!1071 = !DILocation(line: 262, column: 26, scope: !1066, atomGroup: 19, atomRank: 2)
!1072 = !DILocation(line: 262, column: 12, scope: !1066)
!1073 = !DILocation(line: 262, column: 19, scope: !1066, atomGroup: 19, atomRank: 1)
!1074 = !DILocation(line: 263, column: 5, scope: !1066)
!1075 = !DILocation(line: 264, column: 14, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !979, file: !22, line: 264, column: 9)
!1077 = !DILocation(line: 264, column: 19, scope: !1076, atomGroup: 20, atomRank: 1)
!1078 = !DILocation(line: 265, column: 22, scope: !1079, atomGroup: 21, atomRank: 1)
!1079 = distinct !DILexicalBlock(scope: !1080, file: !22, line: 265, column: 13)
!1080 = distinct !DILexicalBlock(scope: !1076, file: !22, line: 264, column: 25)
!1081 = !DILocation(line: 0, scope: !1079)
!1082 = !DILocation(line: 270, column: 12, scope: !1080)
!1083 = !DILocation(line: 270, column: 21, scope: !1080, atomGroup: 24, atomRank: 1)
!1084 = !DILocation(line: 278, column: 19, scope: !1085, atomGroup: 31, atomRank: 1)
!1085 = distinct !DILexicalBlock(scope: !979, file: !22, line: 278, column: 5)
!1086 = !DILocation(line: 271, column: 5, scope: !1080)
!1087 = !DILocation(line: 272, column: 12, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1089, file: !22, line: 271, column: 32)
!1089 = distinct !DILexicalBlock(scope: !1076, file: !22, line: 271, column: 16)
!1090 = !DILocation(line: 272, column: 19, scope: !1088, atomGroup: 26, atomRank: 1)
!1091 = !DILocation(line: 273, column: 12, scope: !1088)
!1092 = !DILocation(line: 273, column: 21, scope: !1088, atomGroup: 27, atomRank: 1)
!1093 = !DILocation(line: 274, column: 5, scope: !1088)
!1094 = !DILocation(line: 275, column: 12, scope: !1095)
!1095 = distinct !DILexicalBlock(scope: !1089, file: !22, line: 274, column: 12)
!1096 = !DILocation(line: 275, column: 19, scope: !1095, atomGroup: 28, atomRank: 1)
!1097 = !DILocation(line: 276, column: 12, scope: !1095)
!1098 = !DILocation(line: 276, column: 21, scope: !1095, atomGroup: 29, atomRank: 1)
!1099 = !DILocation(line: 278, column: 5, scope: !979, atomGroup: 197, atomRank: 1)
!1100 = !DILocation(line: 279, column: 41, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !1085, file: !22, line: 278, column: 37)
!1102 = !DILocation(line: 279, column: 36, scope: !1101)
!1103 = !DILocation(line: 279, column: 58, scope: !1101)
!1104 = !DILocation(line: 279, column: 66, scope: !1101)
!1105 = !DILocation(line: 0, scope: !519, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 279, column: 9, scope: !1101)
!1107 = !DILocation(line: 90, column: 6, scope: !519, inlinedAt: !1106)
!1108 = !DILocation(line: 90, column: 31, scope: !519, inlinedAt: !1106)
!1109 = !DILocation(line: 90, column: 31, scope: !519, inlinedAt: !1106, atomGroup: 1, atomRank: 1)
!1110 = !DILocation(line: 91, column: 5, scope: !519, inlinedAt: !1106)
!1111 = !DILocation(line: 91, column: 31, scope: !519, inlinedAt: !1106, atomGroup: 2, atomRank: 1)
!1112 = !DILocation(line: 92, column: 20, scope: !519, inlinedAt: !1106, atomGroup: 3, atomRank: 1)
!1113 = !DILocation(line: 278, column: 33, scope: !1085, atomGroup: 33, atomRank: 2)
!1114 = !DILocation(line: 278, column: 5, scope: !979, atomGroup: 32, atomRank: 1)
!1115 = distinct !{!1115, !1116, !1117}
!1116 = !DILocation(line: 278, column: 5, scope: !979)
!1117 = !DILocation(line: 280, column: 5, scope: !979)
!1118 = !DILocation(line: 281, column: 1, scope: !979, atomGroup: 35, atomRank: 1)
!1119 = !DISubprogram(name: "Port_Rand", scope: !22, file: !22, line: 20, type: !1120, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1120 = !DISubroutineType(types: !1121)
!1121 = !{!74}
!1122 = !DISubprogram(name: "Vec3_Copy", scope: !22, file: !22, line: 30, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1123 = distinct !DISubprogram(name: "EftRibbon_PlaceStrip", scope: !22, file: !22, line: 294, type: !1124, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1126, keyInstructions: true)
!1124 = !DISubroutineType(types: !1125)
!1125 = !{null, !543, !312, !717}
!1126 = !{!1127, !1128, !1129, !1130, !1131, !1132, !1134, !1135, !1136}
!1127 = !DILocalVariable(name: "prm", arg: 1, scope: !1123, file: !22, line: 294, type: !543)
!1128 = !DILocalVariable(name: "w", arg: 2, scope: !1123, file: !22, line: 294, type: !312)
!1129 = !DILocalVariable(name: "start", arg: 3, scope: !1123, file: !22, line: 294, type: !717)
!1130 = !DILocalVariable(name: "pos", scope: !1123, file: !22, line: 295, type: !294)
!1131 = !DILocalVariable(name: "step", scope: !1123, file: !22, line: 296, type: !294)
!1132 = !DILocalVariable(name: "r", scope: !1123, file: !22, line: 297, type: !1133)
!1133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 32)
!1134 = !DILocalVariable(name: "n", scope: !1123, file: !22, line: 298, type: !317)
!1135 = !DILocalVariable(name: "next", scope: !1123, file: !22, line: 299, type: !317)
!1136 = !DILocalVariable(name: "i", scope: !1123, file: !22, line: 300, type: !74)
!1137 = distinct !DIAssignID()
!1138 = !DILocation(line: 0, scope: !1123)
!1139 = distinct !DIAssignID()
!1140 = !DILocation(line: 295, column: 5, scope: !1123)
!1141 = !DILocation(line: 296, column: 5, scope: !1123)
!1142 = !DILocation(line: 302, column: 5, scope: !1123)
!1143 = !DILocation(line: 303, column: 25, scope: !1123)
!1144 = !DILocation(line: 303, column: 5, scope: !1123)
!1145 = !DILocation(line: 304, column: 31, scope: !1123)
!1146 = !DILocation(line: 304, column: 28, scope: !1123)
!1147 = !DILocation(line: 304, column: 5, scope: !1123)
!1148 = !DILocation(line: 305, column: 9, scope: !1123, atomGroup: 2, atomRank: 2)
!1149 = !DILocation(line: 306, column: 10, scope: !1123)
!1150 = !DILocation(line: 306, column: 12, scope: !1123, atomGroup: 3, atomRank: 1)
!1151 = distinct !DIAssignID()
!1152 = !DILocation(line: 307, column: 12, scope: !1123, atomGroup: 4, atomRank: 2)
!1153 = !DILocation(line: 308, column: 11, scope: !1154, atomGroup: 5, atomRank: 2)
!1154 = distinct !DILexicalBlock(scope: !1123, file: !22, line: 308, column: 9)
!1155 = !DILocation(line: 308, column: 11, scope: !1154, atomGroup: 5, atomRank: 1)
!1156 = !DILocation(line: 310, column: 27, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !22, line: 309, column: 12)
!1158 = distinct !DILexicalBlock(scope: !1154, file: !22, line: 308, column: 17)
!1159 = !DILocation(line: 310, column: 23, scope: !1157)
!1160 = !DILocation(line: 310, column: 13, scope: !1157)
!1161 = !DILocation(line: 312, column: 20, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1163, file: !22, line: 311, column: 25)
!1163 = distinct !DILexicalBlock(scope: !1157, file: !22, line: 311, column: 17)
!1164 = !DILocation(line: 312, column: 24, scope: !1162, atomGroup: 202, atomRank: 1)
!1165 = !DILocation(line: 318, column: 27, scope: !1157)
!1166 = !DILocation(line: 318, column: 23, scope: !1157)
!1167 = !DILocation(line: 318, column: 13, scope: !1157)
!1168 = !DILocation(line: 319, column: 20, scope: !1169)
!1169 = distinct !DILexicalBlock(scope: !1157, file: !22, line: 319, column: 17)
!1170 = !DILocation(line: 319, column: 26, scope: !1169)
!1171 = !DILocation(line: 319, column: 26, scope: !1169, atomGroup: 203, atomRank: 2)
!1172 = !DILocation(line: 319, column: 26, scope: !1169, atomGroup: 203, atomRank: 1)
!1173 = !DILocation(line: 320, column: 31, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1169, file: !22, line: 319, column: 34)
!1175 = !DILocation(line: 320, column: 27, scope: !1174)
!1176 = !DILocation(line: 320, column: 17, scope: !1174)
!1177 = !DILocation(line: 322, column: 31, scope: !1178)
!1178 = distinct !DILexicalBlock(scope: !1179, file: !22, line: 321, column: 45)
!1179 = distinct !DILexicalBlock(scope: !1174, file: !22, line: 321, column: 21)
!1180 = !DILocation(line: 322, column: 33, scope: !1178, atomGroup: 206, atomRank: 1)
!1181 = !DILocation(line: 323, column: 17, scope: !1178)
!1182 = !DILocation(line: 326, column: 24, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1157, file: !22, line: 326, column: 17)
!1184 = !DILocation(line: 326, column: 19, scope: !1183, atomGroup: 207, atomRank: 2)
!1185 = !DILocation(line: 326, column: 19, scope: !1183, atomGroup: 207, atomRank: 1)
!1186 = !DILocation(line: 329, column: 17, scope: !1187)
!1187 = distinct !DILexicalBlock(scope: !1183, file: !22, line: 328, column: 20)
!1188 = !DILocation(line: 327, column: 17, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1183, file: !22, line: 326, column: 38)
!1190 = !DILocation(line: 328, column: 13, scope: !1189)
!1191 = !DILocation(line: 331, column: 23, scope: !1157)
!1192 = !DILocation(line: 331, column: 23, scope: !1157, atomGroup: 208, atomRank: 2)
!1193 = !DILocation(line: 334, column: 23, scope: !1158, atomGroup: 210, atomRank: 1)
!1194 = !DILocation(line: 334, column: 9, scope: !1157, atomGroup: 211, atomRank: 1)
!1195 = !DILocation(line: 313, column: 31, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1163, file: !22, line: 313, column: 24)
!1197 = !DILocation(line: 313, column: 40, scope: !1196)
!1198 = !DILocation(line: 313, column: 26, scope: !1196, atomGroup: 8, atomRank: 2)
!1199 = !DILocation(line: 0, scope: !1196)
!1200 = !DILocation(line: 319, column: 26, scope: !1169, atomGroup: 11, atomRank: 2)
!1201 = !DILocation(line: 319, column: 26, scope: !1169, atomGroup: 11, atomRank: 1)
!1202 = !DILocation(line: 321, column: 34, scope: !1179)
!1203 = !DILocation(line: 321, column: 39, scope: !1179, atomGroup: 13, atomRank: 2)
!1204 = !DILocation(line: 321, column: 28, scope: !1179, atomGroup: 13, atomRank: 1)
!1205 = !DILocation(line: 322, column: 33, scope: !1178, atomGroup: 14, atomRank: 1)
!1206 = !DILocation(line: 326, column: 33, scope: !1183)
!1207 = !DILocation(line: 326, column: 19, scope: !1183, atomGroup: 16, atomRank: 2)
!1208 = !DILocation(line: 326, column: 19, scope: !1183, atomGroup: 16, atomRank: 1)
!1209 = !DILocation(line: 331, column: 23, scope: !1157, atomGroup: 17, atomRank: 2)
!1210 = !DILocation(line: 332, column: 14, scope: !1157, atomGroup: 18, atomRank: 2)
!1211 = !DILocation(line: 334, column: 23, scope: !1158, atomGroup: 20, atomRank: 1)
!1212 = !DILocation(line: 334, column: 9, scope: !1157, atomGroup: 21, atomRank: 1)
!1213 = distinct !{!1213, !1214, !1215, !1216}
!1214 = !DILocation(line: 309, column: 9, scope: !1158)
!1215 = !DILocation(line: 334, column: 27, scope: !1158)
!1216 = !{!"llvm.loop.peeled.count", i32 1}
!1217 = !DILocation(line: 336, column: 1, scope: !1123)
!1218 = !DILocation(line: 336, column: 1, scope: !1123, atomGroup: 22, atomRank: 1)
!1219 = !DISubprogram(name: "Vec3_Sub", scope: !22, file: !22, line: 25, type: !906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1220 = !DISubprogram(name: "Vec3_Div", scope: !22, file: !22, line: 29, type: !1221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1221 = !DISubroutineType(types: !1222)
!1222 = !{null, !717, !717, !46}
!1223 = !DISubprogram(name: "Vec3_Add", scope: !22, file: !22, line: 24, type: !906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1224 = distinct !DISubprogram(name: "EftRibbon_PlaceTrail1", scope: !22, file: !22, line: 339, type: !541, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1225, keyInstructions: true)
!1225 = !{!1226, !1227, !1228, !1229, !1230, !1231, !1232}
!1226 = !DILocalVariable(name: "prm", arg: 1, scope: !1224, file: !22, line: 339, type: !543)
!1227 = !DILocalVariable(name: "w", arg: 2, scope: !1224, file: !22, line: 339, type: !312)
!1228 = !DILocalVariable(name: "arg", arg: 3, scope: !1224, file: !22, line: 339, type: !544)
!1229 = !DILocalVariable(name: "cur", scope: !1224, file: !22, line: 340, type: !294)
!1230 = !DILocalVariable(name: "old", scope: !1224, file: !22, line: 341, type: !294)
!1231 = !DILocalVariable(name: "n", scope: !1224, file: !22, line: 342, type: !317)
!1232 = !DILocalVariable(name: "next", scope: !1224, file: !22, line: 343, type: !317)
!1233 = distinct !DIAssignID()
!1234 = !DILocation(line: 0, scope: !1224)
!1235 = distinct !DIAssignID()
!1236 = !DILocation(line: 340, column: 5, scope: !1224)
!1237 = !DILocation(line: 341, column: 5, scope: !1224)
!1238 = !DILocation(line: 345, column: 25, scope: !1224)
!1239 = !DILocation(line: 345, column: 5, scope: !1224)
!1240 = !DILocation(line: 346, column: 12, scope: !1224, atomGroup: 1, atomRank: 2)
!1241 = !DILocation(line: 347, column: 11, scope: !1242, atomGroup: 2, atomRank: 2)
!1242 = distinct !DILexicalBlock(scope: !1224, file: !22, line: 347, column: 9)
!1243 = !DILocation(line: 347, column: 11, scope: !1242, atomGroup: 2, atomRank: 1)
!1244 = !DILocation(line: 349, column: 33, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1246, file: !22, line: 348, column: 12)
!1246 = distinct !DILexicalBlock(scope: !1242, file: !22, line: 347, column: 17)
!1247 = !DILocation(line: 349, column: 29, scope: !1245)
!1248 = !DILocation(line: 349, column: 13, scope: !1245)
!1249 = !DILocation(line: 350, column: 13, scope: !1245)
!1250 = !DILocation(line: 351, column: 13, scope: !1245)
!1251 = !DILocation(line: 352, column: 16, scope: !1245)
!1252 = !DILocation(line: 352, column: 20, scope: !1245, atomGroup: 3, atomRank: 1)
!1253 = !DILocation(line: 353, column: 23, scope: !1245)
!1254 = !DILocation(line: 353, column: 23, scope: !1245, atomGroup: 4, atomRank: 2)
!1255 = !DILocation(line: 355, column: 23, scope: !1246, atomGroup: 6, atomRank: 1)
!1256 = !DILocation(line: 355, column: 9, scope: !1245, atomGroup: 7, atomRank: 1)
!1257 = distinct !{!1257, !1258, !1259}
!1258 = !DILocation(line: 348, column: 9, scope: !1246)
!1259 = !DILocation(line: 355, column: 27, scope: !1246)
!1260 = !DILocation(line: 357, column: 1, scope: !1224)
!1261 = !DILocation(line: 357, column: 1, scope: !1224, atomGroup: 8, atomRank: 1)
!1262 = distinct !DISubprogram(name: "EftRibbon_PlaceTrail2", scope: !22, file: !22, line: 368, type: !541, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1263, keyInstructions: true)
!1263 = !{!1264, !1265, !1266, !1267, !1268, !1269, !1270, !1271, !1272}
!1264 = !DILocalVariable(name: "prm", arg: 1, scope: !1262, file: !22, line: 368, type: !543)
!1265 = !DILocalVariable(name: "w", arg: 2, scope: !1262, file: !22, line: 368, type: !312)
!1266 = !DILocalVariable(name: "arg", arg: 3, scope: !1262, file: !22, line: 368, type: !544)
!1267 = !DILocalVariable(name: "cur", scope: !1262, file: !22, line: 369, type: !294)
!1268 = !DILocalVariable(name: "old", scope: !1262, file: !22, line: 370, type: !294)
!1269 = !DILocalVariable(name: "r", scope: !1262, file: !22, line: 371, type: !1133)
!1270 = !DILocalVariable(name: "n", scope: !1262, file: !22, line: 372, type: !317)
!1271 = !DILocalVariable(name: "next", scope: !1262, file: !22, line: 373, type: !317)
!1272 = !DILocalVariable(name: "i", scope: !1262, file: !22, line: 374, type: !74)
!1273 = distinct !DIAssignID()
!1274 = !DILocation(line: 0, scope: !1262)
!1275 = distinct !DIAssignID()
!1276 = !DILocation(line: 369, column: 5, scope: !1262)
!1277 = !DILocation(line: 370, column: 5, scope: !1262)
!1278 = !DILocation(line: 376, column: 25, scope: !1262)
!1279 = !DILocation(line: 376, column: 5, scope: !1262)
!1280 = !DILocation(line: 377, column: 9, scope: !1262, atomGroup: 2, atomRank: 2)
!1281 = !DILocation(line: 378, column: 12, scope: !1262, atomGroup: 3, atomRank: 2)
!1282 = !DILocation(line: 379, column: 11, scope: !1283, atomGroup: 4, atomRank: 2)
!1283 = distinct !DILexicalBlock(scope: !1262, file: !22, line: 379, column: 9)
!1284 = !DILocation(line: 379, column: 11, scope: !1283, atomGroup: 4, atomRank: 1)
!1285 = !DILocation(line: 381, column: 33, scope: !1286)
!1286 = distinct !DILexicalBlock(scope: !1287, file: !22, line: 380, column: 12)
!1287 = distinct !DILexicalBlock(scope: !1283, file: !22, line: 379, column: 17)
!1288 = !DILocation(line: 381, column: 29, scope: !1286)
!1289 = !DILocation(line: 381, column: 13, scope: !1286)
!1290 = !DILocation(line: 382, column: 13, scope: !1286)
!1291 = !DILocation(line: 384, column: 20, scope: !1292)
!1292 = distinct !DILexicalBlock(scope: !1293, file: !22, line: 383, column: 25)
!1293 = distinct !DILexicalBlock(scope: !1286, file: !22, line: 383, column: 17)
!1294 = !DILocation(line: 384, column: 24, scope: !1292, atomGroup: 216, atomRank: 1)
!1295 = !DILocation(line: 393, column: 27, scope: !1286)
!1296 = !DILocation(line: 393, column: 23, scope: !1286)
!1297 = !DILocation(line: 393, column: 13, scope: !1286)
!1298 = !DILocation(line: 395, column: 13, scope: !1286)
!1299 = !DILocation(line: 396, column: 23, scope: !1286)
!1300 = !DILocation(line: 396, column: 23, scope: !1286, atomGroup: 218, atomRank: 2)
!1301 = !DILocation(line: 398, column: 23, scope: !1287, atomGroup: 219, atomRank: 1)
!1302 = !DILocation(line: 398, column: 9, scope: !1286, atomGroup: 220, atomRank: 1)
!1303 = !DILocation(line: 387, column: 28, scope: !1304)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !22, line: 387, column: 21)
!1305 = distinct !DILexicalBlock(scope: !1293, file: !22, line: 385, column: 20)
!1306 = !DILocation(line: 387, column: 37, scope: !1304)
!1307 = !DILocation(line: 387, column: 23, scope: !1304, atomGroup: 8, atomRank: 2)
!1308 = !DILocation(line: 0, scope: !1304)
!1309 = !DILocation(line: 394, column: 14, scope: !1286, atomGroup: 11, atomRank: 2)
!1310 = !DILocation(line: 396, column: 23, scope: !1286, atomGroup: 12, atomRank: 2)
!1311 = !DILocation(line: 398, column: 23, scope: !1287, atomGroup: 14, atomRank: 1)
!1312 = !DILocation(line: 398, column: 9, scope: !1286, atomGroup: 15, atomRank: 1)
!1313 = distinct !{!1313, !1314, !1315, !1216}
!1314 = !DILocation(line: 380, column: 9, scope: !1287)
!1315 = !DILocation(line: 398, column: 27, scope: !1287)
!1316 = !DILocation(line: 400, column: 1, scope: !1262)
!1317 = !DILocation(line: 400, column: 1, scope: !1262, atomGroup: 16, atomRank: 1)
!1318 = distinct !DISubprogram(name: "EftRibbon_DrawStrip", scope: !22, file: !22, line: 426, type: !1319, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1321, keyInstructions: true)
!1319 = !DISubroutineType(types: !1320)
!1320 = !{null, !312, !544, !543}
!1321 = !{!1322, !1323, !1324, !1325, !1327, !1328, !1329, !1331, !1332, !1333, !1334, !1335, !1336, !1337, !1338, !1339, !1340, !1348, !1349, !1350, !1351}
!1322 = !DILocalVariable(name: "w", arg: 1, scope: !1318, file: !22, line: 426, type: !312)
!1323 = !DILocalVariable(name: "arg", arg: 2, scope: !1318, file: !22, line: 426, type: !544)
!1324 = !DILocalVariable(name: "prm", arg: 3, scope: !1318, file: !22, line: 426, type: !543)
!1325 = !DILocalVariable(name: "uvA", scope: !1318, file: !22, line: 427, type: !1326)
!1326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !294, size: 512, align: 128, elements: !267)
!1327 = !DILocalVariable(name: "uvB", scope: !1318, file: !22, line: 430, type: !1326)
!1328 = !DILocalVariable(name: "quad", scope: !1318, file: !22, line: 433, type: !1326)
!1329 = !DILocalVariable(name: "prev", scope: !1318, file: !22, line: 434, type: !1330)
!1330 = !DICompositeType(tag: DW_TAG_array_type, baseType: !294, size: 256, align: 128, elements: !123)
!1331 = !DILocalVariable(name: "quad2", scope: !1318, file: !22, line: 435, type: !1326)
!1332 = !DILocalVariable(name: "prev2", scope: !1318, file: !22, line: 436, type: !1330)
!1333 = !DILocalVariable(name: "cam", scope: !1318, file: !22, line: 437, type: !294)
!1334 = !DILocalVariable(name: "side", scope: !1318, file: !22, line: 438, type: !294)
!1335 = !DILocalVariable(name: "toCam", scope: !1318, file: !22, line: 439, type: !294)
!1336 = !DILocalVariable(name: "uv", scope: !1318, file: !22, line: 440, type: !1326)
!1337 = !DILocalVariable(name: "uv2", scope: !1318, file: !22, line: 441, type: !1326)
!1338 = !DILocalVariable(name: "col", scope: !1318, file: !22, line: 442, type: !1326)
!1339 = !DILocalVariable(name: "half", scope: !1318, file: !22, line: 443, type: !294)
!1340 = !DILocalVariable(name: "verts", scope: !1318, file: !22, line: 444, type: !1341)
!1341 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1342, size: 1152, elements: !86)
!1342 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftRbnVert", file: !22, line: 407, baseType: !1343)
!1343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftRbnVert", file: !22, line: 403, size: 384, elements: !1344)
!1344 = !{!1345, !1346, !1347}
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1343, file: !22, line: 404, baseType: !294, size: 128, align: 128)
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1343, file: !22, line: 405, baseType: !294, size: 128, align: 128, offset: 128)
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !1343, file: !22, line: 406, baseType: !294, size: 128, align: 128, offset: 256)
!1348 = !DILocalVariable(name: "first", scope: !1318, file: !22, line: 445, type: !74)
!1349 = !DILocalVariable(name: "n", scope: !1318, file: !22, line: 446, type: !317)
!1350 = !DILocalVariable(name: "next", scope: !1318, file: !22, line: 447, type: !317)
!1351 = !DILocalVariable(name: "i", scope: !1318, file: !22, line: 448, type: !74)
!1352 = distinct !DIAssignID()
!1353 = !DILocation(line: 0, scope: !1318)
!1354 = distinct !DIAssignID()
!1355 = distinct !DIAssignID()
!1356 = distinct !DIAssignID()
!1357 = distinct !DIAssignID()
!1358 = distinct !DIAssignID()
!1359 = distinct !DIAssignID()
!1360 = distinct !DIAssignID()
!1361 = distinct !DIAssignID()
!1362 = distinct !DIAssignID()
!1363 = distinct !DIAssignID()
!1364 = distinct !DIAssignID()
!1365 = distinct !DIAssignID()
!1366 = distinct !DIAssignID()
!1367 = !DILocation(line: 427, column: 5, scope: !1318)
!1368 = !DILocation(line: 427, column: 15, scope: !1318, atomGroup: 1, atomRank: 1)
!1369 = distinct !DIAssignID()
!1370 = !DILocation(line: 430, column: 5, scope: !1318)
!1371 = !DILocation(line: 430, column: 15, scope: !1318, atomGroup: 2, atomRank: 1)
!1372 = distinct !DIAssignID()
!1373 = !DILocation(line: 433, column: 5, scope: !1318)
!1374 = !DILocation(line: 434, column: 5, scope: !1318)
!1375 = !DILocation(line: 435, column: 5, scope: !1318)
!1376 = !DILocation(line: 436, column: 5, scope: !1318)
!1377 = !DILocation(line: 437, column: 5, scope: !1318)
!1378 = !DILocation(line: 438, column: 5, scope: !1318)
!1379 = !DILocation(line: 439, column: 5, scope: !1318)
!1380 = !DILocation(line: 440, column: 5, scope: !1318)
!1381 = !DILocation(line: 441, column: 5, scope: !1318)
!1382 = !DILocation(line: 442, column: 5, scope: !1318)
!1383 = !DILocation(line: 443, column: 5, scope: !1318)
!1384 = !DILocation(line: 443, column: 15, scope: !1318, atomGroup: 3, atomRank: 1)
!1385 = distinct !DIAssignID()
!1386 = !DILocation(line: 444, column: 5, scope: !1318)
!1387 = !DILocation(line: 450, column: 22, scope: !1318)
!1388 = !DILocation(line: 450, column: 35, scope: !1318)
!1389 = !DILocation(line: 450, column: 21, scope: !1318)
!1390 = !DILocation(line: 450, column: 5, scope: !1318)
!1391 = !DILocation(line: 451, column: 14, scope: !1392)
!1392 = distinct !DILexicalBlock(scope: !1318, file: !22, line: 451, column: 9)
!1393 = !DILocation(line: 451, column: 20, scope: !1392)
!1394 = !DILocation(line: 451, column: 20, scope: !1392, atomGroup: 5, atomRank: 2)
!1395 = !DILocation(line: 0, scope: !1392)
!1396 = !DILocation(line: 451, column: 9, scope: !1392, atomGroup: 5, atomRank: 1)
!1397 = !DILocation(line: 463, column: 13, scope: !1398)
!1398 = distinct !DILexicalBlock(scope: !1399, file: !22, line: 462, column: 33)
!1399 = distinct !DILexicalBlock(scope: !1400, file: !22, line: 462, column: 9)
!1400 = distinct !DILexicalBlock(scope: !1392, file: !22, line: 461, column: 12)
!1401 = !DILocation(line: 463, column: 32, scope: !1398)
!1402 = !DILocation(line: 465, column: 16, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1400, file: !22, line: 465, column: 13)
!1404 = !DILocation(line: 465, column: 22, scope: !1403)
!1405 = !DILocation(line: 465, column: 22, scope: !1403, atomGroup: 23, atomRank: 2)
!1406 = !DILocation(line: 465, column: 22, scope: !1403, atomGroup: 23, atomRank: 1)
!1407 = !DILocation(line: 453, column: 13, scope: !1408)
!1408 = distinct !DILexicalBlock(scope: !1409, file: !22, line: 452, column: 33)
!1409 = distinct !DILexicalBlock(scope: !1410, file: !22, line: 452, column: 9)
!1410 = distinct !DILexicalBlock(scope: !1392, file: !22, line: 451, column: 29)
!1411 = !DILocation(line: 453, column: 32, scope: !1408)
!1412 = !DILocation(line: 455, column: 16, scope: !1413)
!1413 = distinct !DILexicalBlock(scope: !1410, file: !22, line: 455, column: 13)
!1414 = !DILocation(line: 455, column: 22, scope: !1413)
!1415 = !DILocation(line: 455, column: 22, scope: !1413, atomGroup: 11, atomRank: 2)
!1416 = !DILocation(line: 455, column: 22, scope: !1413, atomGroup: 11, atomRank: 1)
!1417 = !DILocation(line: 472, column: 17, scope: !1318, atomGroup: 30, atomRank: 2)
!1418 = !DILocation(line: 472, column: 25, scope: !1419, atomGroup: 233, atomRank: 1)
!1419 = distinct !DILexicalBlock(scope: !1318, file: !22, line: 472, column: 5)
!1420 = !DILocation(line: 472, column: 5, scope: !1318, atomGroup: 234, atomRank: 1)
!1421 = !DILocation(line: 473, column: 19, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1419, file: !22, line: 472, column: 44)
!1423 = !DILocation(line: 473, column: 19, scope: !1422, atomGroup: 33, atomRank: 2)
!1424 = !DILocation(line: 474, column: 18, scope: !1425, atomGroup: 34, atomRank: 2)
!1425 = distinct !DILexicalBlock(scope: !1422, file: !22, line: 474, column: 13)
!1426 = !DILocation(line: 474, column: 18, scope: !1425, atomGroup: 34, atomRank: 1)
!1427 = !DILocation(line: 475, column: 36, scope: !1428)
!1428 = distinct !DILexicalBlock(scope: !1425, file: !22, line: 474, column: 24)
!1429 = !DILocation(line: 475, column: 29, scope: !1428)
!1430 = !DILocation(line: 475, column: 45, scope: !1428)
!1431 = !DILocation(line: 475, column: 41, scope: !1428)
!1432 = !DILocation(line: 475, column: 13, scope: !1428)
!1433 = !DILocation(line: 476, column: 13, scope: !1428)
!1434 = !DILocation(line: 477, column: 13, scope: !1428)
!1435 = !DILocation(line: 478, column: 13, scope: !1428)
!1436 = !DILocation(line: 479, column: 41, scope: !1428)
!1437 = !DILocation(line: 479, column: 13, scope: !1428)
!1438 = !DILocation(line: 480, column: 17, scope: !1439, atomGroup: 35, atomRank: 1)
!1439 = distinct !DILexicalBlock(scope: !1428, file: !22, line: 480, column: 17)
!1440 = !DILocation(line: 481, column: 17, scope: !1441)
!1441 = distinct !DILexicalBlock(scope: !1439, file: !22, line: 480, column: 24)
!1442 = !DILocation(line: 482, column: 17, scope: !1441)
!1443 = !DILocation(line: 483, column: 27, scope: !1441, atomGroup: 36, atomRank: 1)
!1444 = distinct !DIAssignID()
!1445 = !DILocation(line: 484, column: 27, scope: !1441, atomGroup: 37, atomRank: 1)
!1446 = distinct !DIAssignID()
!1447 = !DILocation(line: 485, column: 13, scope: !1441)
!1448 = !DILocation(line: 486, column: 17, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1439, file: !22, line: 485, column: 20)
!1450 = !DILocation(line: 487, column: 17, scope: !1449)
!1451 = !DILocation(line: 489, column: 13, scope: !1428)
!1452 = !DILocation(line: 490, column: 13, scope: !1428)
!1453 = !DILocation(line: 491, column: 23, scope: !1428, atomGroup: 38, atomRank: 1)
!1454 = distinct !DIAssignID()
!1455 = !DILocation(line: 492, column: 23, scope: !1428, atomGroup: 39, atomRank: 1)
!1456 = distinct !DIAssignID()
!1457 = !DILocation(line: 493, column: 13, scope: !1428)
!1458 = !DILocation(line: 494, column: 13, scope: !1428)
!1459 = !DILocation(line: 495, column: 20, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1428, file: !22, line: 495, column: 17)
!1461 = !DILocation(line: 495, column: 26, scope: !1460)
!1462 = !DILocation(line: 495, column: 26, scope: !1460, atomGroup: 40, atomRank: 2)
!1463 = !DILocation(line: 495, column: 26, scope: !1460, atomGroup: 40, atomRank: 1)
!1464 = !DILocation(line: 496, column: 21, scope: !1465, atomGroup: 41, atomRank: 1)
!1465 = distinct !DILexicalBlock(scope: !1466, file: !22, line: 496, column: 21)
!1466 = distinct !DILexicalBlock(scope: !1460, file: !22, line: 495, column: 34)
!1467 = !DILocation(line: 497, column: 49, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1465, file: !22, line: 496, column: 28)
!1469 = !DILocation(line: 497, column: 21, scope: !1468)
!1470 = !DILocation(line: 498, column: 21, scope: !1468)
!1471 = !DILocation(line: 499, column: 21, scope: !1468)
!1472 = !DILocation(line: 500, column: 32, scope: !1468, atomGroup: 42, atomRank: 1)
!1473 = distinct !DIAssignID()
!1474 = !DILocation(line: 501, column: 32, scope: !1468, atomGroup: 43, atomRank: 1)
!1475 = distinct !DIAssignID()
!1476 = !DILocation(line: 502, column: 17, scope: !1468)
!1477 = !DILocation(line: 503, column: 21, scope: !1478)
!1478 = distinct !DILexicalBlock(scope: !1465, file: !22, line: 502, column: 24)
!1479 = !DILocation(line: 504, column: 21, scope: !1478)
!1480 = !DILocation(line: 506, column: 45, scope: !1466)
!1481 = !DILocation(line: 506, column: 17, scope: !1466)
!1482 = !DILocation(line: 507, column: 17, scope: !1466)
!1483 = !DILocation(line: 508, column: 17, scope: !1466)
!1484 = !DILocation(line: 509, column: 28, scope: !1466, atomGroup: 44, atomRank: 1)
!1485 = distinct !DIAssignID()
!1486 = !DILocation(line: 510, column: 28, scope: !1466, atomGroup: 45, atomRank: 1)
!1487 = distinct !DIAssignID()
!1488 = !DILocation(line: 511, column: 17, scope: !1466)
!1489 = !DILocation(line: 512, column: 17, scope: !1466)
!1490 = !DILocation(line: 513, column: 13, scope: !1466)
!1491 = !DILocation(line: 514, column: 36, scope: !1428)
!1492 = !DILocation(line: 514, column: 32, scope: !1428)
!1493 = !DILocation(line: 514, column: 13, scope: !1428)
!1494 = !DILocation(line: 515, column: 13, scope: !1428)
!1495 = !DILocation(line: 517, column: 39, scope: !1428)
!1496 = !DILocation(line: 517, column: 32, scope: !1428)
!1497 = !DILocation(line: 517, column: 13, scope: !1428)
!1498 = !DILocation(line: 518, column: 13, scope: !1428)
!1499 = !DILocation(line: 520, column: 17, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1501, file: !22, line: 519, column: 37)
!1501 = distinct !DILexicalBlock(scope: !1428, file: !22, line: 519, column: 13)
!1502 = !DILocation(line: 521, column: 17, scope: !1500)
!1503 = !DILocation(line: 522, column: 17, scope: !1500)
!1504 = !DILocation(line: 523, column: 52, scope: !1500)
!1505 = !DILocation(line: 523, column: 47, scope: !1500)
!1506 = !DILocation(line: 523, column: 82, scope: !1500)
!1507 = !DILocation(line: 523, column: 71, scope: !1500)
!1508 = !DILocation(line: 523, column: 17, scope: !1500)
!1509 = !DILocation(line: 525, column: 20, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1428, file: !22, line: 525, column: 17)
!1511 = !DILocation(line: 525, column: 26, scope: !1510)
!1512 = !DILocation(line: 525, column: 26, scope: !1510, atomGroup: 52, atomRank: 2)
!1513 = !DILocation(line: 525, column: 26, scope: !1510, atomGroup: 52, atomRank: 1)
!1514 = !DILocation(line: 526, column: 40, scope: !1515)
!1515 = distinct !DILexicalBlock(scope: !1510, file: !22, line: 525, column: 34)
!1516 = !DILocation(line: 526, column: 36, scope: !1515)
!1517 = !DILocation(line: 526, column: 17, scope: !1515)
!1518 = !DILocation(line: 527, column: 17, scope: !1515)
!1519 = !DILocation(line: 528, column: 43, scope: !1515)
!1520 = !DILocation(line: 528, column: 36, scope: !1515)
!1521 = !DILocation(line: 528, column: 17, scope: !1515)
!1522 = !DILocation(line: 529, column: 17, scope: !1515)
!1523 = !DILocation(line: 531, column: 21, scope: !1524)
!1524 = distinct !DILexicalBlock(scope: !1525, file: !22, line: 530, column: 41)
!1525 = distinct !DILexicalBlock(scope: !1515, file: !22, line: 530, column: 17)
!1526 = !DILocation(line: 532, column: 21, scope: !1524)
!1527 = !DILocation(line: 533, column: 21, scope: !1524)
!1528 = !DILocation(line: 534, column: 56, scope: !1524)
!1529 = !DILocation(line: 534, column: 51, scope: !1524)
!1530 = !DILocation(line: 534, column: 75, scope: !1524)
!1531 = !DILocation(line: 534, column: 21, scope: !1524)
!1532 = !DILocation(line: 472, column: 38, scope: !1419, atomGroup: 58, atomRank: 2)
!1533 = !DILocation(line: 472, column: 25, scope: !1419, atomGroup: 31, atomRank: 1)
!1534 = !DILocation(line: 472, column: 5, scope: !1318, atomGroup: 32, atomRank: 1)
!1535 = distinct !{!1535, !1536, !1537}
!1536 = !DILocation(line: 472, column: 5, scope: !1318)
!1537 = !DILocation(line: 538, column: 5, scope: !1318)
!1538 = !DILocation(line: 539, column: 1, scope: !1318)
!1539 = !DILocation(line: 539, column: 1, scope: !1318, atomGroup: 60, atomRank: 1)
!1540 = !DISubprogram(name: "Vec3_Cross", scope: !22, file: !22, line: 27, type: !906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1541 = !DISubprogram(name: "Vec3_Normalize", scope: !22, file: !22, line: 28, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1542 = !DISubprogram(name: "Vec3_Scale", scope: !22, file: !22, line: 26, type: !1221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1543 = !DISubprogram(name: "ClipVtx_Set", scope: !22, file: !22, line: 415, type: !1544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1544 = !DISubroutineType(types: !1545)
!1545 = !{null, !1546, !717, !717, !717}
!1546 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1342, size: 64)
!1547 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !22, file: !22, line: 416, type: !1548, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1548 = !DISubroutineType(types: !1549)
!1549 = !{null, !1546, !74, !74, !74, !74, !74, !3, !46}
!1550 = distinct !DISubprogram(name: "EftRibbon_DrawKind1", scope: !22, file: !22, line: 670, type: !207, scopeLine: 670, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1551, keyInstructions: true)
!1551 = !{!1552, !1553, !1554, !1555, !1557, !1558, !1559, !1561, !1562, !1563, !1564, !1565, !1566, !1567, !1568, !1569, !1570, !1579, !1583, !1585, !1586, !1587, !1588, !1589, !1590, !1591, !1592}
!1552 = !DILocalVariable(name: "w", arg: 1, scope: !1550, file: !22, line: 670, type: !134)
!1553 = !DILocalVariable(name: "arg", arg: 2, scope: !1550, file: !22, line: 670, type: !100)
!1554 = !DILocalVariable(name: "prm", arg: 3, scope: !1550, file: !22, line: 670, type: !205)
!1555 = !DILocalVariable(name: "uvA", scope: !1550, file: !22, line: 671, type: !1556)
!1556 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 512, align: 128, elements: !267)
!1557 = !DILocalVariable(name: "uvB", scope: !1550, file: !22, line: 672, type: !1556)
!1558 = !DILocalVariable(name: "pos", scope: !1550, file: !22, line: 673, type: !1556)
!1559 = !DILocalVariable(name: "prev", scope: !1550, file: !22, line: 674, type: !1560)
!1560 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 256, align: 128, elements: !123)
!1561 = !DILocalVariable(name: "cam", scope: !1550, file: !22, line: 675, type: !62)
!1562 = !DILocalVariable(name: "side", scope: !1550, file: !22, line: 676, type: !62)
!1563 = !DILocalVariable(name: "prevSide", scope: !1550, file: !22, line: 677, type: !62)
!1564 = !DILocalVariable(name: "toCam", scope: !1550, file: !22, line: 678, type: !62)
!1565 = !DILocalVariable(name: "uv", scope: !1550, file: !22, line: 679, type: !1556)
!1566 = !DILocalVariable(name: "col", scope: !1550, file: !22, line: 680, type: !62)
!1567 = !DILocalVariable(name: "unk170", scope: !1550, file: !22, line: 681, type: !62)
!1568 = !DILocalVariable(name: "half", scope: !1550, file: !22, line: 682, type: !62)
!1569 = !DILocalVariable(name: "unk190", scope: !1550, file: !22, line: 683, type: !62)
!1570 = !DILocalVariable(name: "scr", scope: !1550, file: !22, line: 684, type: !1571)
!1571 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1572, size: 512, align: 128, elements: !267)
!1572 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcScr", file: !58, line: 55, baseType: !1573)
!1573 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcScr", file: !58, line: 53, size: 128, align: 128, elements: !1574)
!1574 = !{!1575, !1576, !1577, !1578}
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1573, file: !58, line: 54, baseType: !74, size: 32)
!1576 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1573, file: !58, line: 54, baseType: !74, size: 32, offset: 32)
!1577 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1573, file: !58, line: 54, baseType: !74, size: 32, offset: 64)
!1578 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1573, file: !58, line: 54, baseType: !74, size: 32, offset: 96)
!1579 = !DILocalVariable(name: "verts", scope: !1550, file: !22, line: 685, type: !1580)
!1580 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 3456, elements: !1581)
!1581 = !{!1582}
!1582 = !DISubrange(count: 9)
!1583 = !DILocalVariable(name: "link", scope: !1550, file: !22, line: 686, type: !1584)
!1584 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!1585 = !DILocalVariable(name: "node", scope: !1550, file: !22, line: 687, type: !139)
!1586 = !DILocalVariable(name: "first", scope: !1550, file: !22, line: 688, type: !74)
!1587 = !DILocalVariable(name: "idx", scope: !1550, file: !22, line: 689, type: !74)
!1588 = !DILocalVariable(name: "i", scope: !1550, file: !22, line: 690, type: !74)
!1589 = !DILocalVariable(name: "u", scope: !1550, file: !22, line: 691, type: !46)
!1590 = !DILocalVariable(name: "u2", scope: !1550, file: !22, line: 692, type: !46)
!1591 = !DILocalVariable(name: "du", scope: !1550, file: !22, line: 693, type: !46)
!1592 = !DILocalVariable(name: "np", scope: !1593, file: !22, line: 712, type: !19)
!1593 = distinct !DILexicalBlock(scope: !1594, file: !22, line: 711, column: 30)
!1594 = distinct !DILexicalBlock(scope: !1595, file: !22, line: 711, column: 13)
!1595 = distinct !DILexicalBlock(scope: !1550, file: !22, line: 709, column: 24)
!1596 = distinct !DIAssignID()
!1597 = !DILocation(line: 0, scope: !1550)
!1598 = distinct !DIAssignID()
!1599 = distinct !DIAssignID()
!1600 = distinct !DIAssignID()
!1601 = distinct !DIAssignID()
!1602 = distinct !DIAssignID()
!1603 = distinct !DIAssignID()
!1604 = distinct !DIAssignID()
!1605 = distinct !DIAssignID()
!1606 = distinct !DIAssignID()
!1607 = distinct !DIAssignID()
!1608 = distinct !DIAssignID()
!1609 = distinct !DIAssignID()
!1610 = !DILocation(line: 671, column: 5, scope: !1550)
!1611 = !DILocation(line: 671, column: 14, scope: !1550, atomGroup: 1, atomRank: 1)
!1612 = distinct !DIAssignID()
!1613 = !DILocation(line: 672, column: 5, scope: !1550)
!1614 = !DILocation(line: 672, column: 14, scope: !1550, atomGroup: 2, atomRank: 1)
!1615 = distinct !DIAssignID()
!1616 = !DILocation(line: 673, column: 5, scope: !1550)
!1617 = !DILocation(line: 674, column: 5, scope: !1550)
!1618 = !DILocation(line: 675, column: 5, scope: !1550)
!1619 = !DILocation(line: 676, column: 5, scope: !1550)
!1620 = !DILocation(line: 677, column: 5, scope: !1550)
!1621 = !DILocation(line: 678, column: 5, scope: !1550)
!1622 = !DILocation(line: 679, column: 5, scope: !1550)
!1623 = !DILocation(line: 680, column: 5, scope: !1550)
!1624 = !DILocation(line: 682, column: 5, scope: !1550)
!1625 = !DILocation(line: 684, column: 5, scope: !1550)
!1626 = !DILocation(line: 685, column: 5, scope: !1550)
!1627 = !DILocation(line: 695, column: 212, scope: !1550)
!1628 = !DILocation(line: 695, column: 226, scope: !1550)
!1629 = !DILocation(line: 695, column: 181, scope: !1550)
!1630 = !DILocation(line: 695, column: 5, scope: !1550)
!1631 = !DILocation(line: 696, column: 35, scope: !1550)
!1632 = !DILocation(line: 696, column: 27, scope: !1550)
!1633 = !DILocation(line: 696, column: 25, scope: !1550, atomGroup: 6, atomRank: 2)
!1634 = !DILocation(line: 698, column: 14, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1550, file: !22, line: 698, column: 9)
!1636 = !DILocation(line: 698, column: 20, scope: !1635)
!1637 = !DILocation(line: 698, column: 20, scope: !1635, atomGroup: 8, atomRank: 2)
!1638 = !DILocation(line: 0, scope: !1635)
!1639 = !DILocation(line: 707, column: 185, scope: !1550)
!1640 = !DILocation(line: 707, column: 5, scope: !1550)
!1641 = !DILocation(line: 708, column: 12, scope: !1550, atomGroup: 19, atomRank: 2)
!1642 = !DILocation(line: 709, column: 12, scope: !1550)
!1643 = !DILocation(line: 709, column: 18, scope: !1550, atomGroup: 289, atomRank: 1)
!1644 = !DILocation(line: 709, column: 5, scope: !1550, atomGroup: 290, atomRank: 1)
!1645 = !DILocation(line: 697, column: 13, scope: !1550, atomGroup: 7, atomRank: 2)
!1646 = !DILocation(line: 711, column: 19, scope: !1594)
!1647 = !DILocation(line: 711, column: 24, scope: !1594, atomGroup: 23, atomRank: 2)
!1648 = !DILocation(line: 711, column: 24, scope: !1594, atomGroup: 23, atomRank: 1)
!1649 = !DILocation(line: 712, column: 53, scope: !1593, atomGroup: 24, atomRank: 2)
!1650 = !DILocation(line: 0, scope: !1593)
!1651 = !DILocation(line: 714, column: 202, scope: !1593)
!1652 = !DILocation(line: 714, column: 213, scope: !1593)
!1653 = !DILocation(line: 714, column: 206, scope: !1593)
!1654 = !DILocation(line: 714, column: 13, scope: !1593)
!1655 = !DILocation(line: 715, column: 13, scope: !1593)
!1656 = !DILocation(line: 716, column: 13, scope: !1593)
!1657 = !DILocation(line: 717, column: 13, scope: !1593)
!1658 = !DILocation(line: 718, column: 97, scope: !1593)
!1659 = !DILocation(line: 718, column: 13, scope: !1593)
!1660 = !DILocation(line: 719, column: 17, scope: !1661, atomGroup: 25, atomRank: 2)
!1661 = distinct !DILexicalBlock(scope: !1593, file: !22, line: 719, column: 17)
!1662 = !DILocation(line: 719, column: 17, scope: !1661, atomGroup: 25, atomRank: 1)
!1663 = !DILocation(line: 720, column: 17, scope: !1664)
!1664 = distinct !DILexicalBlock(scope: !1661, file: !22, line: 719, column: 24)
!1665 = !DILocation(line: 722, column: 26, scope: !1664, atomGroup: 27, atomRank: 1)
!1666 = distinct !DIAssignID()
!1667 = !DILocation(line: 723, column: 17, scope: !1664)
!1668 = !DILocation(line: 724, column: 26, scope: !1664, atomGroup: 28, atomRank: 1)
!1669 = distinct !DIAssignID()
!1670 = !DILocation(line: 725, column: 13, scope: !1664)
!1671 = !DILocation(line: 726, column: 21, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1673, file: !22, line: 726, column: 21)
!1673 = distinct !DILexicalBlock(scope: !1661, file: !22, line: 725, column: 20)
!1674 = !DILocation(line: 726, column: 104, scope: !1672, atomGroup: 29, atomRank: 2)
!1675 = !DILocation(line: 726, column: 104, scope: !1672, atomGroup: 29, atomRank: 1)
!1676 = !DILocation(line: 727, column: 21, scope: !1677)
!1677 = distinct !DILexicalBlock(scope: !1672, file: !22, line: 726, column: 114)
!1678 = !DILocation(line: 728, column: 21, scope: !1677)
!1679 = !DILocation(line: 729, column: 17, scope: !1677)
!1680 = !DILocation(line: 730, column: 21, scope: !1681)
!1681 = distinct !DILexicalBlock(scope: !1673, file: !22, line: 730, column: 21)
!1682 = !DILocation(line: 730, column: 104, scope: !1681, atomGroup: 30, atomRank: 2)
!1683 = !DILocation(line: 730, column: 104, scope: !1681, atomGroup: 30, atomRank: 1)
!1684 = !DILocation(line: 731, column: 21, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1681, file: !22, line: 730, column: 121)
!1686 = !DILocation(line: 732, column: 17, scope: !1685)
!1687 = !DILocation(line: 733, column: 17, scope: !1673)
!1688 = !DILocation(line: 734, column: 17, scope: !1673)
!1689 = !DILocation(line: 736, column: 13, scope: !1593)
!1690 = !DILocation(line: 737, column: 22, scope: !1593, atomGroup: 31, atomRank: 1)
!1691 = distinct !DIAssignID()
!1692 = !DILocation(line: 738, column: 13, scope: !1593)
!1693 = !DILocation(line: 739, column: 22, scope: !1593, atomGroup: 32, atomRank: 1)
!1694 = distinct !DIAssignID()
!1695 = !DILocation(line: 740, column: 13, scope: !1593)
!1696 = !DILocation(line: 741, column: 13, scope: !1593)
!1697 = !DILocation(line: 742, column: 13, scope: !1593)
!1698 = !DILocation(line: 743, column: 13, scope: !1593)
!1699 = !DILocation(line: 744, column: 21, scope: !1593, atomGroup: 33, atomRank: 1)
!1700 = distinct !DIAssignID()
!1701 = !DILocation(line: 745, column: 21, scope: !1593, atomGroup: 34, atomRank: 1)
!1702 = distinct !DIAssignID()
!1703 = !DILocation(line: 746, column: 21, scope: !1593, atomGroup: 35, atomRank: 1)
!1704 = distinct !DIAssignID()
!1705 = !DILocation(line: 747, column: 21, scope: !1593, atomGroup: 36, atomRank: 1)
!1706 = distinct !DIAssignID()
!1707 = !DILocation(line: 749, column: 17, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1709, file: !22, line: 748, column: 37)
!1709 = distinct !DILexicalBlock(scope: !1593, file: !22, line: 748, column: 13)
!1710 = !DILocation(line: 750, column: 17, scope: !1708)
!1711 = !DILocation(line: 751, column: 17, scope: !1708)
!1712 = !DILocation(line: 752, column: 333, scope: !1708)
!1713 = !DILocation(line: 752, column: 328, scope: !1708)
!1714 = !DILocation(line: 752, column: 365, scope: !1708)
!1715 = !DILocation(line: 752, column: 352, scope: !1708)
!1716 = !DILocation(line: 752, column: 17, scope: !1708)
!1717 = !DILocation(line: 755, column: 16, scope: !1595, atomGroup: 42, atomRank: 2)
!1718 = !DILocation(line: 756, column: 12, scope: !1595, atomGroup: 43, atomRank: 2)
!1719 = !DILocation(line: 757, column: 24, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1595, file: !22, line: 757, column: 13)
!1721 = !DILocation(line: 757, column: 33, scope: !1720)
!1722 = !DILocation(line: 757, column: 19, scope: !1720, atomGroup: 44, atomRank: 2)
!1723 = !DILocation(line: 757, column: 13, scope: !1720, atomGroup: 44, atomRank: 1)
!1724 = !DILocation(line: 760, column: 12, scope: !1595, atomGroup: 46, atomRank: 2)
!1725 = !DILocation(line: 709, column: 18, scope: !1550, atomGroup: 20, atomRank: 1)
!1726 = !DILocation(line: 709, column: 5, scope: !1550, atomGroup: 21, atomRank: 1)
!1727 = distinct !{!1727, !1728, !1729}
!1728 = !DILocation(line: 709, column: 5, scope: !1550)
!1729 = !DILocation(line: 762, column: 5, scope: !1550)
!1730 = !DILocation(line: 763, column: 1, scope: !1550)
!1731 = !DILocation(line: 763, column: 1, scope: !1550, atomGroup: 48, atomRank: 1)
!1732 = !DISubprogram(name: "Vec4_Scale", scope: !22, file: !22, line: 587, type: !51, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1733 = !DISubprogram(name: "Vec3_Dot", scope: !22, file: !22, line: 584, type: !1734, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1734 = !DISubroutineType(types: !1735)
!1735 = !{!46, !9, !9}
!1736 = !DISubprogram(name: "Vec3_Dist", scope: !22, file: !22, line: 591, type: !1734, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1737 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !22, file: !22, line: 592, type: !1738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1738 = !DISubroutineType(types: !1739)
!1739 = !{!74, !1740, !9, !74}
!1740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1572, size: 64)
!1741 = distinct !DISubprogram(name: "EftRibbon_DrawKind2", scope: !22, file: !22, line: 773, type: !207, scopeLine: 773, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1742, keyInstructions: true)
!1742 = !{!1743, !1744, !1745, !1746, !1747, !1748, !1749, !1750, !1751, !1752, !1753, !1754, !1755, !1756, !1757, !1758, !1759, !1760, !1761, !1762, !1763, !1764, !1765, !1766, !1767, !1768, !1769, !1770}
!1743 = !DILocalVariable(name: "w", arg: 1, scope: !1741, file: !22, line: 773, type: !134)
!1744 = !DILocalVariable(name: "arg", arg: 2, scope: !1741, file: !22, line: 773, type: !100)
!1745 = !DILocalVariable(name: "prm", arg: 3, scope: !1741, file: !22, line: 773, type: !205)
!1746 = !DILocalVariable(name: "uvA", scope: !1741, file: !22, line: 774, type: !1556)
!1747 = !DILocalVariable(name: "uvB", scope: !1741, file: !22, line: 775, type: !1556)
!1748 = !DILocalVariable(name: "pos", scope: !1741, file: !22, line: 776, type: !1556)
!1749 = !DILocalVariable(name: "prevA", scope: !1741, file: !22, line: 777, type: !62)
!1750 = !DILocalVariable(name: "prevB", scope: !1741, file: !22, line: 778, type: !62)
!1751 = !DILocalVariable(name: "cam", scope: !1741, file: !22, line: 779, type: !62)
!1752 = !DILocalVariable(name: "side", scope: !1741, file: !22, line: 780, type: !62)
!1753 = !DILocalVariable(name: "prevSide", scope: !1741, file: !22, line: 781, type: !62)
!1754 = !DILocalVariable(name: "toCam", scope: !1741, file: !22, line: 782, type: !62)
!1755 = !DILocalVariable(name: "uv", scope: !1741, file: !22, line: 783, type: !1556)
!1756 = !DILocalVariable(name: "col", scope: !1741, file: !22, line: 784, type: !1556)
!1757 = !DILocalVariable(name: "sprCol", scope: !1741, file: !22, line: 785, type: !62)
!1758 = !DILocalVariable(name: "mid", scope: !1741, file: !22, line: 786, type: !62)
!1759 = !DILocalVariable(name: "half", scope: !1741, file: !22, line: 787, type: !62)
!1760 = !DILocalVariable(name: "verts", scope: !1741, file: !22, line: 788, type: !1580)
!1761 = !DILocalVariable(name: "link", scope: !1741, file: !22, line: 789, type: !1584)
!1762 = !DILocalVariable(name: "node", scope: !1741, file: !22, line: 790, type: !139)
!1763 = !DILocalVariable(name: "next", scope: !1741, file: !22, line: 791, type: !139)
!1764 = !DILocalVariable(name: "first", scope: !1741, file: !22, line: 792, type: !74)
!1765 = !DILocalVariable(name: "sprite", scope: !1741, file: !22, line: 793, type: !74)
!1766 = !DILocalVariable(name: "idx", scope: !1741, file: !22, line: 794, type: !74)
!1767 = !DILocalVariable(name: "i", scope: !1741, file: !22, line: 795, type: !74)
!1768 = !DILocalVariable(name: "size", scope: !1741, file: !22, line: 796, type: !46)
!1769 = !DILocalVariable(name: "size2", scope: !1741, file: !22, line: 797, type: !46)
!1770 = !DILocalVariable(name: "a", scope: !1741, file: !22, line: 798, type: !46)
!1771 = distinct !DIAssignID()
!1772 = !DILocation(line: 0, scope: !1741)
!1773 = distinct !DIAssignID()
!1774 = distinct !DIAssignID()
!1775 = distinct !DIAssignID()
!1776 = distinct !DIAssignID()
!1777 = distinct !DIAssignID()
!1778 = distinct !DIAssignID()
!1779 = distinct !DIAssignID()
!1780 = distinct !DIAssignID()
!1781 = distinct !DIAssignID()
!1782 = distinct !DIAssignID()
!1783 = distinct !DIAssignID()
!1784 = distinct !DIAssignID()
!1785 = distinct !DIAssignID()
!1786 = distinct !DIAssignID()
!1787 = !DILocation(line: 774, column: 5, scope: !1741)
!1788 = !DILocation(line: 774, column: 14, scope: !1741, atomGroup: 1, atomRank: 1)
!1789 = distinct !DIAssignID()
!1790 = !DILocation(line: 775, column: 5, scope: !1741)
!1791 = !DILocation(line: 775, column: 14, scope: !1741, atomGroup: 2, atomRank: 1)
!1792 = distinct !DIAssignID()
!1793 = !DILocation(line: 776, column: 5, scope: !1741)
!1794 = !DILocation(line: 777, column: 5, scope: !1741)
!1795 = !DILocation(line: 778, column: 5, scope: !1741)
!1796 = !DILocation(line: 779, column: 5, scope: !1741)
!1797 = !DILocation(line: 780, column: 5, scope: !1741)
!1798 = !DILocation(line: 781, column: 5, scope: !1741)
!1799 = !DILocation(line: 782, column: 5, scope: !1741)
!1800 = !DILocation(line: 783, column: 5, scope: !1741)
!1801 = !DILocation(line: 784, column: 5, scope: !1741)
!1802 = !DILocation(line: 785, column: 5, scope: !1741)
!1803 = !DILocation(line: 786, column: 5, scope: !1741)
!1804 = !DILocation(line: 787, column: 5, scope: !1741)
!1805 = !DILocation(line: 787, column: 14, scope: !1741, atomGroup: 3, atomRank: 1)
!1806 = distinct !DIAssignID()
!1807 = !DILocation(line: 788, column: 5, scope: !1741)
!1808 = !DILocation(line: 800, column: 212, scope: !1741)
!1809 = !DILocation(line: 800, column: 226, scope: !1741)
!1810 = !DILocation(line: 800, column: 181, scope: !1741)
!1811 = !DILocation(line: 800, column: 5, scope: !1741)
!1812 = !DILocation(line: 801, column: 14, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1741, file: !22, line: 801, column: 9)
!1814 = !DILocation(line: 801, column: 20, scope: !1813)
!1815 = !DILocation(line: 801, column: 20, scope: !1813, atomGroup: 6, atomRank: 2)
!1816 = !DILocation(line: 0, scope: !1813)
!1817 = !DILocation(line: 810, column: 15, scope: !1741)
!1818 = !DILocation(line: 810, column: 21, scope: !1741, atomGroup: 17, atomRank: 2)
!1819 = !DILocation(line: 811, column: 12, scope: !1741, atomGroup: 18, atomRank: 2)
!1820 = !DILocation(line: 812, column: 12, scope: !1741)
!1821 = !DILocation(line: 812, column: 18, scope: !1741, atomGroup: 317, atomRank: 1)
!1822 = !DILocation(line: 812, column: 5, scope: !1741, atomGroup: 318, atomRank: 1)
!1823 = !DILocation(line: 814, column: 22, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1741, file: !22, line: 812, column: 24)
!1825 = !DILocation(line: 814, column: 22, scope: !1824, atomGroup: 22, atomRank: 2)
!1826 = !DILocation(line: 815, column: 18, scope: !1827, atomGroup: 23, atomRank: 2)
!1827 = distinct !DILexicalBlock(scope: !1824, file: !22, line: 815, column: 13)
!1828 = !DILocation(line: 815, column: 18, scope: !1827, atomGroup: 23, atomRank: 1)
!1829 = !DILocation(line: 817, column: 209, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1827, file: !22, line: 815, column: 24)
!1831 = !DILocation(line: 817, column: 202, scope: !1830)
!1832 = !DILocation(line: 817, column: 221, scope: !1830)
!1833 = !DILocation(line: 817, column: 214, scope: !1830)
!1834 = !DILocation(line: 817, column: 13, scope: !1830)
!1835 = !DILocation(line: 818, column: 13, scope: !1830)
!1836 = !DILocation(line: 819, column: 13, scope: !1830)
!1837 = !DILocation(line: 820, column: 13, scope: !1830)
!1838 = !DILocation(line: 821, column: 244, scope: !1830)
!1839 = !DILocation(line: 821, column: 13, scope: !1830)
!1840 = !DILocation(line: 822, column: 17, scope: !1841, atomGroup: 25, atomRank: 1)
!1841 = distinct !DILexicalBlock(scope: !1830, file: !22, line: 822, column: 17)
!1842 = !DILocation(line: 823, column: 17, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1841, file: !22, line: 822, column: 24)
!1844 = !DILocation(line: 824, column: 26, scope: !1843, atomGroup: 26, atomRank: 1)
!1845 = distinct !DIAssignID()
!1846 = !DILocation(line: 825, column: 17, scope: !1843)
!1847 = !DILocation(line: 826, column: 26, scope: !1843, atomGroup: 27, atomRank: 1)
!1848 = distinct !DIAssignID()
!1849 = distinct !DIAssignID()
!1850 = distinct !DIAssignID()
!1851 = !DILocation(line: 861, column: 17, scope: !1852, atomGroup: 43, atomRank: 1)
!1852 = distinct !DILexicalBlock(scope: !1830, file: !22, line: 861, column: 17)
!1853 = !DILocation(line: 828, column: 21, scope: !1854)
!1854 = distinct !DILexicalBlock(scope: !1855, file: !22, line: 828, column: 21)
!1855 = distinct !DILexicalBlock(scope: !1841, file: !22, line: 827, column: 20)
!1856 = !DILocation(line: 828, column: 104, scope: !1854, atomGroup: 28, atomRank: 2)
!1857 = !DILocation(line: 828, column: 104, scope: !1854, atomGroup: 28, atomRank: 1)
!1858 = !DILocation(line: 829, column: 21, scope: !1859)
!1859 = distinct !DILexicalBlock(scope: !1854, file: !22, line: 828, column: 114)
!1860 = !DILocation(line: 830, column: 21, scope: !1859)
!1861 = !DILocation(line: 831, column: 17, scope: !1859)
!1862 = !DILocation(line: 832, column: 21, scope: !1863)
!1863 = distinct !DILexicalBlock(scope: !1855, file: !22, line: 832, column: 21)
!1864 = !DILocation(line: 832, column: 104, scope: !1863, atomGroup: 29, atomRank: 2)
!1865 = !DILocation(line: 832, column: 120, scope: !1863, atomGroup: 29, atomRank: 1)
!1866 = !DILocation(line: 832, column: 123, scope: !1863)
!1867 = !DILocation(line: 832, column: 157, scope: !1863, atomGroup: 30, atomRank: 2)
!1868 = !DILocation(line: 832, column: 120, scope: !1863, atomGroup: 30, atomRank: 1)
!1869 = !DILocation(line: 834, column: 40, scope: !1870)
!1870 = distinct !DILexicalBlock(scope: !1863, file: !22, line: 832, column: 174)
!1871 = !DILocation(line: 834, column: 54, scope: !1870)
!1872 = !DILocation(line: 834, column: 42, scope: !1870)
!1873 = !DILocation(line: 834, column: 57, scope: !1870, atomGroup: 32, atomRank: 2)
!1874 = !DILocation(line: 834, column: 27, scope: !1870, atomGroup: 32, atomRank: 1)
!1875 = distinct !DIAssignID()
!1876 = !DILocation(line: 835, column: 40, scope: !1870)
!1877 = !DILocation(line: 835, column: 54, scope: !1870)
!1878 = !DILocation(line: 835, column: 42, scope: !1870)
!1879 = !DILocation(line: 835, column: 57, scope: !1870, atomGroup: 33, atomRank: 2)
!1880 = !DILocation(line: 835, column: 27, scope: !1870, atomGroup: 33, atomRank: 1)
!1881 = distinct !DIAssignID()
!1882 = !DILocation(line: 836, column: 40, scope: !1870)
!1883 = !DILocation(line: 836, column: 54, scope: !1870)
!1884 = !DILocation(line: 836, column: 42, scope: !1870)
!1885 = !DILocation(line: 836, column: 57, scope: !1870, atomGroup: 34, atomRank: 2)
!1886 = !DILocation(line: 836, column: 27, scope: !1870, atomGroup: 34, atomRank: 1)
!1887 = distinct !DIAssignID()
!1888 = !DILocation(line: 837, column: 27, scope: !1870, atomGroup: 35, atomRank: 1)
!1889 = distinct !DIAssignID()
!1890 = !DILocation(line: 838, column: 34, scope: !1870)
!1891 = !DILocation(line: 838, column: 29, scope: !1870, atomGroup: 36, atomRank: 3)
!1892 = !DILocation(line: 838, column: 25, scope: !1870, atomGroup: 36, atomRank: 2)
!1893 = !DILocation(line: 839, column: 207, scope: !1870)
!1894 = !DILocation(line: 839, column: 200, scope: !1870)
!1895 = !DILocation(line: 839, column: 21, scope: !1870)
!1896 = !DILocation(line: 840, column: 39, scope: !1870, atomGroup: 37, atomRank: 2)
!1897 = !DILocation(line: 841, column: 34, scope: !1870, atomGroup: 38, atomRank: 2)
!1898 = !DILocation(line: 842, column: 30, scope: !1870)
!1899 = !DILocation(line: 842, column: 30, scope: !1870, atomGroup: 39, atomRank: 2)
!1900 = !DILocation(line: 842, column: 30, scope: !1870, atomGroup: 39, atomRank: 1)
!1901 = distinct !DIAssignID()
!1902 = !DILocation(line: 843, column: 161, scope: !1870)
!1903 = !DILocation(line: 843, column: 156, scope: !1870)
!1904 = !DILocation(line: 844, column: 39, scope: !1870)
!1905 = !DILocation(line: 843, column: 21, scope: !1870)
!1906 = !DILocation(line: 845, column: 183, scope: !1870)
!1907 = !DILocation(line: 845, column: 178, scope: !1870)
!1908 = !DILocation(line: 846, column: 39, scope: !1870)
!1909 = !DILocation(line: 845, column: 21, scope: !1870)
!1910 = !DILocation(line: 847, column: 161, scope: !1870)
!1911 = !DILocation(line: 847, column: 156, scope: !1870)
!1912 = !DILocation(line: 848, column: 39, scope: !1870)
!1913 = !DILocation(line: 847, column: 21, scope: !1870)
!1914 = !DILocation(line: 850, column: 17, scope: !1855)
!1915 = !DILocation(line: 851, column: 17, scope: !1855)
!1916 = !DILocation(line: 853, column: 13, scope: !1830)
!1917 = !DILocation(line: 855, column: 22, scope: !1830, atomGroup: 343, atomRank: 1)
!1918 = !DILocation(line: 856, column: 13, scope: !1830)
!1919 = !DILocation(line: 857, column: 22, scope: !1830, atomGroup: 344, atomRank: 1)
!1920 = !DILocation(line: 858, column: 13, scope: !1830)
!1921 = !DILocation(line: 859, column: 13, scope: !1830)
!1922 = !DILocation(line: 860, column: 13, scope: !1830)
!1923 = !DILocation(line: 855, column: 22, scope: !1830, atomGroup: 41, atomRank: 1)
!1924 = !DILocation(line: 857, column: 22, scope: !1830, atomGroup: 42, atomRank: 1)
!1925 = !DILocation(line: 862, column: 203, scope: !1926)
!1926 = distinct !DILexicalBlock(scope: !1852, file: !22, line: 861, column: 26)
!1927 = !DILocation(line: 862, column: 196, scope: !1926)
!1928 = !DILocation(line: 862, column: 17, scope: !1926)
!1929 = !DILocation(line: 863, column: 17, scope: !1926)
!1930 = !DILocation(line: 864, column: 203, scope: !1926)
!1931 = !DILocation(line: 864, column: 196, scope: !1926)
!1932 = !DILocation(line: 864, column: 17, scope: !1926)
!1933 = !DILocation(line: 865, column: 17, scope: !1926)
!1934 = !DILocation(line: 867, column: 21, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1936, file: !22, line: 866, column: 41)
!1936 = distinct !DILexicalBlock(scope: !1926, file: !22, line: 866, column: 17)
!1937 = !DILocation(line: 868, column: 21, scope: !1935)
!1938 = !DILocation(line: 869, column: 21, scope: !1935)
!1939 = !DILocation(line: 870, column: 337, scope: !1935)
!1940 = !DILocation(line: 870, column: 332, scope: !1935)
!1941 = !DILocation(line: 870, column: 369, scope: !1935)
!1942 = !DILocation(line: 870, column: 356, scope: !1935)
!1943 = !DILocation(line: 870, column: 21, scope: !1935)
!1944 = !DILocation(line: 874, column: 12, scope: !1824, atomGroup: 49, atomRank: 2)
!1945 = !DILocation(line: 812, column: 18, scope: !1741, atomGroup: 19, atomRank: 1)
!1946 = !DILocation(line: 812, column: 5, scope: !1741, atomGroup: 20, atomRank: 1)
!1947 = distinct !{!1947, !1948, !1949}
!1948 = !DILocation(line: 812, column: 5, scope: !1741)
!1949 = !DILocation(line: 876, column: 5, scope: !1741)
!1950 = !DILocation(line: 877, column: 1, scope: !1741)
!1951 = !DILocation(line: 877, column: 1, scope: !1741, atomGroup: 51, atomRank: 1)
!1952 = !DISubprogram(name: "EftGfx_DrawSprite", scope: !22, file: !22, line: 598, type: !1953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1953 = !DISubroutineType(types: !1954)
!1954 = !{null, !9, !9, !46, !46, !46, !46, !46, !46, !46, !74, !74, !3}
!1955 = distinct !DISubprogram(name: "EftRibbon_Init", scope: !22, file: !22, line: 880, type: !1956, scopeLine: 880, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1971, keyInstructions: true)
!1956 = !DISubroutineType(types: !1957)
!1957 = !{null, !1958, !100}
!1958 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1959, size: 64)
!1959 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcTask", file: !58, line: 37, baseType: !1960)
!1960 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcTask", file: !58, line: 31, size: 480, elements: !1961)
!1961 = !{!1962, !1963, !1967, !1969, !1970}
!1962 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1960, file: !58, line: 32, baseType: !36, size: 8)
!1963 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !1960, file: !58, line: 33, baseType: !1964, size: 312, offset: 8)
!1964 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 312, elements: !1965)
!1965 = !{!1966}
!1966 = !DISubrange(count: 39)
!1967 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !1960, file: !58, line: 34, baseType: !1968, size: 32, offset: 320)
!1968 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 32)
!1969 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !1960, file: !58, line: 35, baseType: !97, size: 96, offset: 352)
!1970 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !1960, file: !58, line: 36, baseType: !215, size: 32, offset: 448)
!1971 = !{!1972, !1973, !1974, !1975, !1976}
!1972 = !DILocalVariable(name: "task", arg: 1, scope: !1955, file: !22, line: 880, type: !1958)
!1973 = !DILocalVariable(name: "arg", arg: 2, scope: !1955, file: !22, line: 880, type: !100)
!1974 = !DILocalVariable(name: "w", scope: !1955, file: !22, line: 881, type: !220)
!1975 = !DILocalVariable(name: "prm", scope: !1955, file: !22, line: 882, type: !114)
!1976 = !DILocalVariable(name: "cur", scope: !1955, file: !22, line: 883, type: !1977)
!1977 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 32)
!1978 = !DILocation(line: 0, scope: !1955)
!1979 = !DILocation(line: 881, column: 42, scope: !1955)
!1980 = !DILocation(line: 881, column: 42, scope: !1955, atomGroup: 1, atomRank: 2)
!1981 = !DILocation(line: 882, column: 46, scope: !1955)
!1982 = !DILocation(line: 882, column: 46, scope: !1955, atomGroup: 2, atomRank: 2)
!1983 = !DILocation(line: 885, column: 12, scope: !1955)
!1984 = !DILocation(line: 885, column: 5, scope: !1955)
!1985 = !DILocation(line: 887, column: 8, scope: !1955)
!1986 = !DILocation(line: 887, column: 14, scope: !1955, atomGroup: 4, atomRank: 1)
!1987 = !DILocation(line: 888, column: 8, scope: !1955)
!1988 = !DILocation(line: 888, column: 14, scope: !1955)
!1989 = !DILocation(line: 888, column: 14, scope: !1955, atomGroup: 5, atomRank: 2)
!1990 = !DILocation(line: 888, column: 14, scope: !1955, atomGroup: 5, atomRank: 1)
!1991 = !DILocation(line: 889, column: 20, scope: !1955)
!1992 = !DILocation(line: 889, column: 20, scope: !1955, atomGroup: 6, atomRank: 3)
!1993 = !DILocation(line: 889, column: 15, scope: !1955, atomGroup: 6, atomRank: 2)
!1994 = !DILocation(line: 889, column: 8, scope: !1955)
!1995 = !DILocation(line: 889, column: 13, scope: !1955, atomGroup: 6, atomRank: 1)
!1996 = !DILocation(line: 890, column: 21, scope: !1955)
!1997 = !DILocation(line: 890, column: 21, scope: !1955, atomGroup: 7, atomRank: 2)
!1998 = !DILocation(line: 890, column: 8, scope: !1955)
!1999 = !DILocation(line: 890, column: 14, scope: !1955, atomGroup: 7, atomRank: 1)
!2000 = !DILocation(line: 891, column: 14, scope: !2001)
!2001 = distinct !DILexicalBlock(scope: !1955, file: !22, line: 891, column: 9)
!2002 = !DILocation(line: 891, column: 19, scope: !2001, atomGroup: 8, atomRank: 2)
!2003 = !DILocation(line: 891, column: 19, scope: !2001, atomGroup: 8, atomRank: 1)
!2004 = !DILocation(line: 892, column: 18, scope: !2005, atomGroup: 9, atomRank: 2)
!2005 = distinct !DILexicalBlock(scope: !2001, file: !22, line: 891, column: 30)
!2006 = !DILocation(line: 892, column: 18, scope: !2005, atomGroup: 9, atomRank: 1)
!2007 = !DILocation(line: 893, column: 5, scope: !2005)
!2008 = !DILocation(line: 894, column: 29, scope: !2009, atomGroup: 10, atomRank: 2)
!2009 = distinct !DILexicalBlock(scope: !2001, file: !22, line: 893, column: 12)
!2010 = !DILocation(line: 894, column: 12, scope: !2009)
!2011 = !DILocation(line: 894, column: 17, scope: !2009, atomGroup: 10, atomRank: 1)
!2012 = !DILocation(line: 896, column: 14, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !1955, file: !22, line: 896, column: 9)
!2014 = !DILocation(line: 896, column: 20, scope: !2013)
!2015 = !DILocation(line: 896, column: 20, scope: !2013, atomGroup: 11, atomRank: 2)
!2016 = !DILocation(line: 896, column: 20, scope: !2013, atomGroup: 11, atomRank: 1)
!2017 = !DILocation(line: 897, column: 28, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !2013, file: !22, line: 896, column: 25)
!2019 = !DILocation(line: 897, column: 37, scope: !2018, atomGroup: 12, atomRank: 2)
!2020 = !DILocation(line: 897, column: 12, scope: !2018)
!2021 = !DILocation(line: 897, column: 21, scope: !2018, atomGroup: 12, atomRank: 1)
!2022 = !DILocation(line: 898, column: 40, scope: !2018)
!2023 = !DILocation(line: 898, column: 33, scope: !2018, atomGroup: 13, atomRank: 2)
!2024 = !DILocation(line: 898, column: 12, scope: !2018)
!2025 = !DILocation(line: 898, column: 19, scope: !2018, atomGroup: 13, atomRank: 1)
!2026 = !DILocation(line: 900, column: 5, scope: !2018)
!2027 = !DILocation(line: 886, column: 15, scope: !1955, atomGroup: 3, atomRank: 2)
!2028 = !DILocation(line: 0, scope: !2013)
!2029 = !DILocation(line: 903, column: 5, scope: !1955)
!2030 = !DILocation(line: 904, column: 1, scope: !1955, atomGroup: 14, atomRank: 1)
!2031 = distinct !DISubprogram(name: "EftRibbon_Term", scope: !22, file: !22, line: 907, type: !2032, scopeLine: 907, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2034, keyInstructions: true)
!2032 = !DISubroutineType(types: !2033)
!2033 = !{null, !1958}
!2034 = !{!2035, !2036}
!2035 = !DILocalVariable(name: "task", arg: 1, scope: !2031, file: !22, line: 907, type: !1958)
!2036 = !DILocalVariable(name: "w", scope: !2031, file: !22, line: 908, type: !220)
!2037 = !DILocation(line: 0, scope: !2031)
!2038 = !DILocation(line: 908, column: 42, scope: !2031)
!2039 = !DILocation(line: 908, column: 42, scope: !2031, atomGroup: 1, atomRank: 2)
!2040 = !DILocation(line: 910, column: 8, scope: !2031)
!2041 = !DILocation(line: 910, column: 14, scope: !2031, atomGroup: 2, atomRank: 1)
!2042 = !DILocation(line: 911, column: 151, scope: !2031)
!2043 = !DILocation(line: 0, scope: !492, inlinedAt: !2044)
!2044 = distinct !DILocation(line: 911, column: 5, scope: !2031)
!2045 = !DILocation(line: 76, column: 12, scope: !501, inlinedAt: !2044)
!2046 = !DILocation(line: 76, column: 17, scope: !501, inlinedAt: !2044, atomGroup: 1, atomRank: 2)
!2047 = !DILocation(line: 76, column: 17, scope: !501, inlinedAt: !2044, atomGroup: 1, atomRank: 1)
!2048 = !DILocation(line: 0, scope: !505, inlinedAt: !2044)
!2049 = !DILocation(line: 79, column: 23, scope: !507, inlinedAt: !2044)
!2050 = !DILocation(line: 79, column: 23, scope: !507, inlinedAt: !2044, atomGroup: 3, atomRank: 2)
!2051 = !DILocation(line: 80, column: 22, scope: !507, inlinedAt: !2044, atomGroup: 4, atomRank: 1)
!2052 = !DILocation(line: 82, column: 23, scope: !505, inlinedAt: !2044, atomGroup: 6, atomRank: 1)
!2053 = !DILocation(line: 82, column: 9, scope: !507, inlinedAt: !2044, atomGroup: 7, atomRank: 1)
!2054 = distinct !{!2054, !2055, !2056}
!2055 = !DILocation(line: 78, column: 9, scope: !505, inlinedAt: !2044)
!2056 = !DILocation(line: 82, column: 27, scope: !505, inlinedAt: !2044)
!2057 = !DILocation(line: 84, column: 13, scope: !492, inlinedAt: !2044, atomGroup: 8, atomRank: 1)
!2058 = !DILocation(line: 85, column: 8, scope: !492, inlinedAt: !2044)
!2059 = !DILocation(line: 85, column: 13, scope: !492, inlinedAt: !2044, atomGroup: 9, atomRank: 1)
!2060 = !DILocation(line: 912, column: 1, scope: !2031, atomGroup: 3, atomRank: 1)
!2061 = distinct !DISubprogram(name: "EftRibbon_Update", scope: !22, file: !22, line: 919, type: !2032, scopeLine: 919, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2062, keyInstructions: true)
!2062 = !{!2063, !2064, !2065, !2067, !2068, !2069, !2070, !2071, !2072}
!2063 = !DILocalVariable(name: "task", arg: 1, scope: !2061, file: !22, line: 919, type: !1958)
!2064 = !DILocalVariable(name: "w", scope: !2061, file: !22, line: 920, type: !220)
!2065 = !DILocalVariable(name: "arg", scope: !2061, file: !22, line: 921, type: !2066)
!2066 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!2067 = !DILocalVariable(name: "prm", scope: !2061, file: !22, line: 922, type: !114)
!2068 = !DILocalVariable(name: "cur", scope: !2061, file: !22, line: 923, type: !1977)
!2069 = !DILocalVariable(name: "d", scope: !2061, file: !22, line: 924, type: !10)
!2070 = !DILocalVariable(name: "n", scope: !2061, file: !22, line: 925, type: !74)
!2071 = !DILocalVariable(name: "t", scope: !2061, file: !22, line: 926, type: !46)
!2072 = !DILocalVariable(name: "k", scope: !2061, file: !22, line: 927, type: !46)
!2073 = distinct !DIAssignID()
!2074 = !DILocation(line: 0, scope: !1224, inlinedAt: !2075)
!2075 = distinct !DILocation(line: 1049, column: 17, scope: !2076)
!2076 = distinct !DILexicalBlock(scope: !2077, file: !22, line: 1048, column: 40)
!2077 = distinct !DILexicalBlock(scope: !2078, file: !22, line: 1048, column: 24)
!2078 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1046, column: 17)
!2079 = distinct !DILexicalBlock(scope: !2080, file: !22, line: 930, column: 33)
!2080 = distinct !DILexicalBlock(scope: !2081, file: !22, line: 930, column: 13)
!2081 = distinct !DILexicalBlock(scope: !2082, file: !22, line: 929, column: 57)
!2082 = distinct !DILexicalBlock(scope: !2061, file: !22, line: 929, column: 9)
!2083 = distinct !DIAssignID()
!2084 = distinct !DIAssignID()
!2085 = !DILocation(line: 0, scope: !2061)
!2086 = !DILocation(line: 920, column: 42, scope: !2061)
!2087 = !DILocation(line: 920, column: 42, scope: !2061, atomGroup: 1, atomRank: 2)
!2088 = !DILocation(line: 921, column: 45, scope: !2061, atomGroup: 2, atomRank: 2)
!2089 = !DILocation(line: 922, column: 46, scope: !2061)
!2090 = !DILocation(line: 922, column: 46, scope: !2061, atomGroup: 3, atomRank: 2)
!2091 = !DILocation(line: 924, column: 5, scope: !2061)
!2092 = !DILocation(line: 929, column: 40, scope: !2082)
!2093 = !DILocation(line: 929, column: 50, scope: !2082)
!2094 = !DILocation(line: 929, column: 10, scope: !2082)
!2095 = !DILocation(line: 929, column: 10, scope: !2082, atomGroup: 4, atomRank: 2)
!2096 = !DILocation(line: 929, column: 9, scope: !2082, atomGroup: 4, atomRank: 1)
!2097 = !DILocation(line: 1081, column: 12, scope: !2098)
!2098 = distinct !DILexicalBlock(scope: !2061, file: !22, line: 1081, column: 9)
!2099 = !DILocation(line: 930, column: 16, scope: !2080)
!2100 = !DILocation(line: 930, column: 22, scope: !2080, atomGroup: 5, atomRank: 2)
!2101 = !DILocation(line: 930, column: 22, scope: !2080, atomGroup: 5, atomRank: 1)
!2102 = !DILocation(line: 931, column: 23, scope: !2079, atomGroup: 6, atomRank: 2)
!2103 = !DILocation(line: 932, column: 29, scope: !2079)
!2104 = !DILocation(line: 932, column: 29, scope: !2079, atomGroup: 7, atomRank: 2)
!2105 = !DILocation(line: 932, column: 16, scope: !2079)
!2106 = !DILocation(line: 932, column: 22, scope: !2079, atomGroup: 7, atomRank: 1)
!2107 = !DILocation(line: 933, column: 29, scope: !2079)
!2108 = !DILocation(line: 933, column: 29, scope: !2079, atomGroup: 8, atomRank: 2)
!2109 = !DILocation(line: 933, column: 16, scope: !2079)
!2110 = !DILocation(line: 933, column: 22, scope: !2079, atomGroup: 8, atomRank: 1)
!2111 = !DILocation(line: 934, column: 30, scope: !2079)
!2112 = !DILocation(line: 934, column: 30, scope: !2079, atomGroup: 9, atomRank: 2)
!2113 = !DILocation(line: 934, column: 16, scope: !2079)
!2114 = !DILocation(line: 934, column: 23, scope: !2079, atomGroup: 9, atomRank: 1)
!2115 = !DILocation(line: 935, column: 23, scope: !2116)
!2116 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 935, column: 17)
!2117 = !DILocation(line: 935, column: 29, scope: !2116)
!2118 = !DILocation(line: 935, column: 29, scope: !2116, atomGroup: 10, atomRank: 2)
!2119 = !DILocation(line: 935, column: 34, scope: !2116, atomGroup: 10, atomRank: 1)
!2120 = !DILocation(line: 935, column: 42, scope: !2116)
!2121 = !DILocation(line: 935, column: 52, scope: !2116, atomGroup: 11, atomRank: 2)
!2122 = !DILocation(line: 935, column: 34, scope: !2116, atomGroup: 11, atomRank: 1)
!2123 = !DILocation(line: 936, column: 24, scope: !2124)
!2124 = distinct !DILexicalBlock(scope: !2116, file: !22, line: 935, column: 62)
!2125 = !DILocation(line: 936, column: 35, scope: !2124, atomGroup: 12, atomRank: 2)
!2126 = !DILocation(line: 937, column: 26, scope: !2124)
!2127 = !DILocation(line: 937, column: 43, scope: !2124)
!2128 = !DILocation(line: 937, column: 52, scope: !2124)
!2129 = !DILocation(line: 937, column: 36, scope: !2124, atomGroup: 13, atomRank: 2)
!2130 = !DILocation(line: 939, column: 26, scope: !2124, atomGroup: 14, atomRank: 2)
!2131 = !DILocation(line: 940, column: 26, scope: !2124, atomGroup: 15, atomRank: 2)
!2132 = !DILocation(line: 941, column: 26, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2124, file: !22, line: 941, column: 21)
!2134 = !DILocation(line: 941, column: 32, scope: !2133)
!2135 = !DILocation(line: 941, column: 32, scope: !2133, atomGroup: 16, atomRank: 2)
!2136 = !DILocation(line: 941, column: 21, scope: !2133, atomGroup: 16, atomRank: 1)
!2137 = !DILocation(line: 942, column: 35, scope: !2138, atomGroup: 17, atomRank: 2)
!2138 = distinct !DILexicalBlock(scope: !2133, file: !22, line: 941, column: 43)
!2139 = !DILocation(line: 942, column: 35, scope: !2138, atomGroup: 17, atomRank: 1)
!2140 = !DILocation(line: 943, column: 40, scope: !2141, atomGroup: 18, atomRank: 2)
!2141 = distinct !DILexicalBlock(scope: !2138, file: !22, line: 943, column: 25)
!2142 = !DILocation(line: 943, column: 40, scope: !2141, atomGroup: 18, atomRank: 1)
!2143 = !DILocation(line: 944, column: 39, scope: !2144, atomGroup: 19, atomRank: 1)
!2144 = distinct !DILexicalBlock(scope: !2141, file: !22, line: 943, column: 58)
!2145 = !DILocation(line: 945, column: 34, scope: !2144, atomGroup: 20, atomRank: 2)
!2146 = !DILocation(line: 946, column: 21, scope: !2144)
!2147 = !DILocation(line: 948, column: 35, scope: !2148, atomGroup: 21, atomRank: 2)
!2148 = distinct !DILexicalBlock(scope: !2133, file: !22, line: 947, column: 24)
!2149 = !DILocation(line: 948, column: 35, scope: !2148, atomGroup: 21, atomRank: 1)
!2150 = !DILocation(line: 949, column: 39, scope: !2151, atomGroup: 22, atomRank: 2)
!2151 = distinct !DILexicalBlock(scope: !2148, file: !22, line: 949, column: 25)
!2152 = !DILocation(line: 949, column: 39, scope: !2151, atomGroup: 22, atomRank: 1)
!2153 = !DILocation(line: 950, column: 39, scope: !2154, atomGroup: 23, atomRank: 1)
!2154 = distinct !DILexicalBlock(scope: !2151, file: !22, line: 949, column: 50)
!2155 = !DILocation(line: 951, column: 34, scope: !2154, atomGroup: 24, atomRank: 2)
!2156 = !DILocation(line: 952, column: 21, scope: !2154)
!2157 = !DILocation(line: 0, scope: !2133)
!2158 = !DILocation(line: 955, column: 30, scope: !2079)
!2159 = !DILocation(line: 956, column: 22, scope: !2079)
!2160 = !DILocation(line: 955, column: 22, scope: !2079)
!2161 = !DILocation(line: 955, column: 22, scope: !2079, atomGroup: 25, atomRank: 2)
!2162 = !DILocation(line: 955, column: 22, scope: !2079, atomGroup: 25, atomRank: 1)
!2163 = !DILocation(line: 956, column: 22, scope: !2079, atomGroup: 26, atomRank: 2)
!2164 = !DILocation(line: 956, column: 22, scope: !2079, atomGroup: 26, atomRank: 1)
!2165 = !DILocation(line: 957, column: 22, scope: !2166)
!2166 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 957, column: 17)
!2167 = !DILocation(line: 957, column: 28, scope: !2166)
!2168 = !DILocation(line: 957, column: 28, scope: !2166, atomGroup: 27, atomRank: 2)
!2169 = !DILocation(line: 957, column: 17, scope: !2166, atomGroup: 27, atomRank: 1)
!2170 = !DILocation(line: 958, column: 24, scope: !2171)
!2171 = distinct !DILexicalBlock(scope: !2166, file: !22, line: 957, column: 39)
!2172 = !DILocation(line: 958, column: 41, scope: !2171)
!2173 = !DILocation(line: 960, column: 32, scope: !2171, atomGroup: 29, atomRank: 2)
!2174 = !DILocation(line: 960, column: 32, scope: !2171, atomGroup: 29, atomRank: 1)
!2175 = !DILocation(line: 961, column: 35, scope: !2176, atomGroup: 30, atomRank: 2)
!2176 = distinct !DILexicalBlock(scope: !2171, file: !22, line: 961, column: 21)
!2177 = !DILocation(line: 961, column: 35, scope: !2176, atomGroup: 30, atomRank: 1)
!2178 = !DILocation(line: 962, column: 30, scope: !2179, atomGroup: 31, atomRank: 2)
!2179 = distinct !DILexicalBlock(scope: !2176, file: !22, line: 961, column: 54)
!2180 = !DILocation(line: 962, column: 30, scope: !2179, atomGroup: 31, atomRank: 1)
!2181 = !DILocation(line: 963, column: 17, scope: !2179)
!2182 = !DILocation(line: 958, column: 36, scope: !2171, atomGroup: 28, atomRank: 2)
!2183 = !DILocation(line: 964, column: 30, scope: !2184, atomGroup: 32, atomRank: 2)
!2184 = distinct !DILexicalBlock(scope: !2176, file: !22, line: 963, column: 24)
!2185 = !DILocation(line: 964, column: 30, scope: !2184, atomGroup: 32, atomRank: 1)
!2186 = !DILocation(line: 965, column: 30, scope: !2184, atomGroup: 33, atomRank: 2)
!2187 = !DILocation(line: 965, column: 30, scope: !2184, atomGroup: 33, atomRank: 1)
!2188 = !DILocation(line: 968, column: 20, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 968, column: 17)
!2190 = !DILocation(line: 968, column: 26, scope: !2189)
!2191 = !DILocation(line: 968, column: 26, scope: !2189, atomGroup: 34, atomRank: 2)
!2192 = !DILocation(line: 968, column: 26, scope: !2189, atomGroup: 34, atomRank: 1)
!2193 = !DILocation(line: 969, column: 24, scope: !2194)
!2194 = distinct !DILexicalBlock(scope: !2195, file: !22, line: 969, column: 21)
!2195 = distinct !DILexicalBlock(scope: !2189, file: !22, line: 968, column: 36)
!2196 = !DILocation(line: 969, column: 34, scope: !2194, atomGroup: 35, atomRank: 2)
!2197 = !DILocation(line: 969, column: 34, scope: !2194, atomGroup: 35, atomRank: 1)
!2198 = !DILocation(line: 970, column: 36, scope: !2199)
!2199 = distinct !DILexicalBlock(scope: !2200, file: !22, line: 970, column: 25)
!2200 = distinct !DILexicalBlock(scope: !2194, file: !22, line: 969, column: 45)
!2201 = !DILocation(line: 970, column: 36, scope: !2199, atomGroup: 36, atomRank: 2)
!2202 = !DILocation(line: 970, column: 25, scope: !2199, atomGroup: 36, atomRank: 1)
!2203 = !DILocation(line: 971, column: 32, scope: !2204)
!2204 = distinct !DILexicalBlock(scope: !2199, file: !22, line: 970, column: 47)
!2205 = !DILocation(line: 971, column: 50, scope: !2204)
!2206 = !DILocation(line: 971, column: 45, scope: !2204, atomGroup: 37, atomRank: 2)
!2207 = !DILocation(line: 973, column: 41, scope: !2204, atomGroup: 38, atomRank: 2)
!2208 = !DILocation(line: 973, column: 41, scope: !2204, atomGroup: 38, atomRank: 1)
!2209 = !DILocation(line: 974, column: 34, scope: !2204, atomGroup: 39, atomRank: 2)
!2210 = !DILocation(line: 974, column: 34, scope: !2204, atomGroup: 39, atomRank: 1)
!2211 = !DILocation(line: 975, column: 34, scope: !2204, atomGroup: 40, atomRank: 2)
!2212 = !DILocation(line: 975, column: 34, scope: !2204, atomGroup: 40, atomRank: 1)
!2213 = !DILocation(line: 976, column: 45, scope: !2214, atomGroup: 41, atomRank: 2)
!2214 = distinct !DILexicalBlock(scope: !2204, file: !22, line: 976, column: 29)
!2215 = !DILocation(line: 976, column: 45, scope: !2214, atomGroup: 41, atomRank: 1)
!2216 = !DILocation(line: 977, column: 38, scope: !2217, atomGroup: 42, atomRank: 2)
!2217 = distinct !DILexicalBlock(scope: !2214, file: !22, line: 976, column: 56)
!2218 = !DILocation(line: 977, column: 38, scope: !2217, atomGroup: 42, atomRank: 1)
!2219 = !DILocation(line: 980, column: 25, scope: !2217)
!2220 = !DILocation(line: 0, scope: !2199)
!2221 = !DILocation(line: 987, column: 159, scope: !2079)
!2222 = !DILocation(line: 987, column: 155, scope: !2079)
!2223 = !DILocation(line: 987, column: 167, scope: !2079)
!2224 = !DILocation(line: 987, column: 13, scope: !2079)
!2225 = !DILocation(line: 988, column: 159, scope: !2079)
!2226 = !DILocation(line: 988, column: 155, scope: !2079)
!2227 = !DILocation(line: 988, column: 13, scope: !2079)
!2228 = !DILocation(line: 989, column: 23, scope: !2229)
!2229 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 989, column: 17)
!2230 = !DILocation(line: 989, column: 29, scope: !2229)
!2231 = !DILocation(line: 989, column: 29, scope: !2229, atomGroup: 47, atomRank: 2)
!2232 = !DILocation(line: 989, column: 37, scope: !2229, atomGroup: 47, atomRank: 1)
!2233 = !DILocation(line: 1015, column: 20, scope: !2234)
!2234 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1015, column: 17)
!2235 = !DILocation(line: 989, column: 45, scope: !2229)
!2236 = !DILocation(line: 989, column: 55, scope: !2229, atomGroup: 48, atomRank: 2)
!2237 = !DILocation(line: 989, column: 37, scope: !2229, atomGroup: 48, atomRank: 1)
!2238 = !DILocation(line: 990, column: 24, scope: !2239)
!2239 = distinct !DILexicalBlock(scope: !2229, file: !22, line: 989, column: 65)
!2240 = !DILocation(line: 990, column: 35, scope: !2239, atomGroup: 49, atomRank: 2)
!2241 = !DILocation(line: 991, column: 26, scope: !2239)
!2242 = !DILocation(line: 991, column: 21, scope: !2239)
!2243 = !DILocation(line: 991, column: 42, scope: !2239)
!2244 = !DILocation(line: 991, column: 37, scope: !2239)
!2245 = !DILocation(line: 991, column: 54, scope: !2239)
!2246 = !DILocation(line: 991, column: 35, scope: !2239, atomGroup: 50, atomRank: 2)
!2247 = !DILocation(line: 993, column: 29, scope: !2239)
!2248 = !DILocation(line: 993, column: 29, scope: !2239, atomGroup: 51, atomRank: 2)
!2249 = !DILocation(line: 993, column: 29, scope: !2239, atomGroup: 51, atomRank: 1)
!2250 = !DILocation(line: 994, column: 29, scope: !2239)
!2251 = !DILocation(line: 994, column: 29, scope: !2239, atomGroup: 52, atomRank: 2)
!2252 = !DILocation(line: 994, column: 29, scope: !2239, atomGroup: 52, atomRank: 1)
!2253 = !DILocation(line: 995, column: 21, scope: !2239)
!2254 = !DILocation(line: 995, column: 37, scope: !2239)
!2255 = !DILocation(line: 995, column: 54, scope: !2239)
!2256 = !DILocation(line: 995, column: 35, scope: !2239, atomGroup: 53, atomRank: 2)
!2257 = !DILocation(line: 996, column: 27, scope: !2239)
!2258 = !DILocation(line: 996, column: 29, scope: !2239)
!2259 = !DILocation(line: 996, column: 29, scope: !2239, atomGroup: 54, atomRank: 2)
!2260 = !DILocation(line: 996, column: 29, scope: !2239, atomGroup: 54, atomRank: 1)
!2261 = !DILocation(line: 997, column: 27, scope: !2239)
!2262 = !DILocation(line: 997, column: 29, scope: !2239)
!2263 = !DILocation(line: 997, column: 29, scope: !2239, atomGroup: 55, atomRank: 2)
!2264 = !DILocation(line: 997, column: 29, scope: !2239, atomGroup: 55, atomRank: 1)
!2265 = !DILocation(line: 998, column: 21, scope: !2239)
!2266 = !DILocation(line: 998, column: 37, scope: !2239)
!2267 = !DILocation(line: 998, column: 54, scope: !2239)
!2268 = !DILocation(line: 998, column: 35, scope: !2239, atomGroup: 56, atomRank: 2)
!2269 = !DILocation(line: 999, column: 27, scope: !2239)
!2270 = !DILocation(line: 999, column: 29, scope: !2239)
!2271 = !DILocation(line: 999, column: 29, scope: !2239, atomGroup: 57, atomRank: 2)
!2272 = !DILocation(line: 999, column: 29, scope: !2239, atomGroup: 57, atomRank: 1)
!2273 = !DILocation(line: 1000, column: 27, scope: !2239)
!2274 = !DILocation(line: 1000, column: 29, scope: !2239)
!2275 = !DILocation(line: 1000, column: 29, scope: !2239, atomGroup: 58, atomRank: 2)
!2276 = !DILocation(line: 1000, column: 29, scope: !2239, atomGroup: 58, atomRank: 1)
!2277 = !DILocation(line: 1001, column: 32, scope: !2278)
!2278 = distinct !DILexicalBlock(scope: !2239, file: !22, line: 1001, column: 21)
!2279 = !DILocation(line: 1001, column: 32, scope: !2278, atomGroup: 59, atomRank: 2)
!2280 = !DILocation(line: 1001, column: 21, scope: !2278, atomGroup: 59, atomRank: 1)
!2281 = !DILocation(line: 1002, column: 35, scope: !2282, atomGroup: 60, atomRank: 2)
!2282 = distinct !DILexicalBlock(scope: !2278, file: !22, line: 1001, column: 43)
!2283 = !DILocation(line: 1002, column: 35, scope: !2282, atomGroup: 60, atomRank: 1)
!2284 = !DILocation(line: 1003, column: 40, scope: !2285, atomGroup: 61, atomRank: 2)
!2285 = distinct !DILexicalBlock(scope: !2282, file: !22, line: 1003, column: 25)
!2286 = !DILocation(line: 1003, column: 40, scope: !2285, atomGroup: 61, atomRank: 1)
!2287 = !DILocation(line: 1004, column: 39, scope: !2288, atomGroup: 62, atomRank: 1)
!2288 = distinct !DILexicalBlock(scope: !2285, file: !22, line: 1003, column: 58)
!2289 = !DILocation(line: 1005, column: 34, scope: !2288, atomGroup: 63, atomRank: 2)
!2290 = !DILocation(line: 1005, column: 34, scope: !2288, atomGroup: 63, atomRank: 1)
!2291 = !DILocation(line: 1006, column: 21, scope: !2288)
!2292 = !DILocation(line: 1008, column: 35, scope: !2293, atomGroup: 64, atomRank: 2)
!2293 = distinct !DILexicalBlock(scope: !2278, file: !22, line: 1007, column: 24)
!2294 = !DILocation(line: 1008, column: 35, scope: !2293, atomGroup: 64, atomRank: 1)
!2295 = !DILocation(line: 1009, column: 39, scope: !2296, atomGroup: 65, atomRank: 2)
!2296 = distinct !DILexicalBlock(scope: !2293, file: !22, line: 1009, column: 25)
!2297 = !DILocation(line: 1009, column: 39, scope: !2296, atomGroup: 65, atomRank: 1)
!2298 = !DILocation(line: 1010, column: 39, scope: !2299, atomGroup: 66, atomRank: 1)
!2299 = distinct !DILexicalBlock(scope: !2296, file: !22, line: 1009, column: 50)
!2300 = !DILocation(line: 1011, column: 34, scope: !2299, atomGroup: 67, atomRank: 2)
!2301 = !DILocation(line: 1011, column: 34, scope: !2299, atomGroup: 67, atomRank: 1)
!2302 = !DILocation(line: 1012, column: 21, scope: !2299)
!2303 = !DILocation(line: 1015, column: 26, scope: !2234)
!2304 = !DILocation(line: 1015, column: 26, scope: !2234, atomGroup: 68, atomRank: 2)
!2305 = !DILocation(line: 1015, column: 26, scope: !2234, atomGroup: 68, atomRank: 1)
!2306 = !DILocation(line: 1016, column: 36, scope: !2307)
!2307 = distinct !DILexicalBlock(scope: !2234, file: !22, line: 1015, column: 36)
!2308 = !DILocation(line: 1016, column: 20, scope: !2307)
!2309 = !DILocation(line: 1016, column: 30, scope: !2307)
!2310 = !DILocation(line: 1016, column: 30, scope: !2307, atomGroup: 69, atomRank: 2)
!2311 = !DILocation(line: 1016, column: 30, scope: !2307, atomGroup: 69, atomRank: 1)
!2312 = !DILocation(line: 1017, column: 35, scope: !2313, atomGroup: 70, atomRank: 2)
!2313 = distinct !DILexicalBlock(scope: !2307, file: !22, line: 1017, column: 21)
!2314 = !DILocation(line: 1017, column: 35, scope: !2313, atomGroup: 70, atomRank: 1)
!2315 = !DILocation(line: 1019, column: 41, scope: !2316, atomGroup: 72, atomRank: 2)
!2316 = distinct !DILexicalBlock(scope: !2313, file: !22, line: 1019, column: 28)
!2317 = !DILocation(line: 1019, column: 41, scope: !2316, atomGroup: 72, atomRank: 1)
!2318 = !DILocation(line: 0, scope: !2313)
!2319 = !DILocation(line: 1023, column: 27, scope: !2320)
!2320 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1023, column: 17)
!2321 = !DILocation(line: 1023, column: 29, scope: !2320, atomGroup: 74, atomRank: 2)
!2322 = !DILocation(line: 1023, column: 39, scope: !2320, atomGroup: 74, atomRank: 1)
!2323 = !DILocation(line: 1023, column: 45, scope: !2320)
!2324 = !DILocation(line: 1023, column: 51, scope: !2320, atomGroup: 75, atomRank: 2)
!2325 = !DILocation(line: 1023, column: 39, scope: !2320, atomGroup: 75, atomRank: 1)
!2326 = !DILocation(line: 1024, column: 26, scope: !2327, atomGroup: 76, atomRank: 2)
!2327 = distinct !DILexicalBlock(scope: !2320, file: !22, line: 1023, column: 62)
!2328 = !DILocation(line: 1025, column: 13, scope: !2327)
!2329 = !DILocation(line: 1026, column: 26, scope: !2330, atomGroup: 77, atomRank: 2)
!2330 = distinct !DILexicalBlock(scope: !2320, file: !22, line: 1025, column: 20)
!2331 = !DILocation(line: 0, scope: !2320)
!2332 = !DILocation(line: 1028, column: 22, scope: !2333)
!2333 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1028, column: 17)
!2334 = !DILocation(line: 1028, column: 27, scope: !2333, atomGroup: 78, atomRank: 2)
!2335 = !DILocation(line: 1028, column: 27, scope: !2333, atomGroup: 78, atomRank: 1)
!2336 = !DILocation(line: 1029, column: 179, scope: !2337)
!2337 = distinct !DILexicalBlock(scope: !2333, file: !22, line: 1028, column: 33)
!2338 = !DILocation(line: 1029, column: 175, scope: !2337)
!2339 = !DILocation(line: 1029, column: 184, scope: !2337)
!2340 = !DILocation(line: 1029, column: 17, scope: !2337)
!2341 = !DILocation(line: 1030, column: 43, scope: !2337)
!2342 = !DILocation(line: 1030, column: 32, scope: !2337)
!2343 = !DILocation(line: 1030, column: 61, scope: !2337)
!2344 = !DILocation(line: 1030, column: 77, scope: !2337, atomGroup: 79, atomRank: 3)
!2345 = !DILocation(line: 1030, column: 32, scope: !2337, atomGroup: 79, atomRank: 2)
!2346 = !DILocation(line: 1030, column: 20, scope: !2337)
!2347 = !DILocation(line: 1030, column: 30, scope: !2337, atomGroup: 79, atomRank: 1)
!2348 = !DILocation(line: 1031, column: 13, scope: !2337)
!2349 = !DILocation(line: 1032, column: 20, scope: !2350)
!2350 = distinct !DILexicalBlock(scope: !2333, file: !22, line: 1031, column: 20)
!2351 = !DILocation(line: 1032, column: 29, scope: !2350)
!2352 = !DILocation(line: 1032, column: 29, scope: !2350, atomGroup: 80, atomRank: 2)
!2353 = !DILocation(line: 1032, column: 29, scope: !2350, atomGroup: 80, atomRank: 1)
!2354 = !DILocation(line: 1034, column: 20, scope: !2355)
!2355 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1034, column: 17)
!2356 = !DILocation(line: 1034, column: 35, scope: !2355)
!2357 = !DILocation(line: 1034, column: 30, scope: !2355, atomGroup: 81, atomRank: 2)
!2358 = !DILocation(line: 1034, column: 30, scope: !2355, atomGroup: 81, atomRank: 1)
!2359 = !DILocation(line: 1035, column: 30, scope: !2360, atomGroup: 82, atomRank: 1)
!2360 = distinct !DILexicalBlock(scope: !2355, file: !22, line: 1034, column: 45)
!2361 = !DILocation(line: 1036, column: 13, scope: !2360)
!2362 = !DILocation(line: 1037, column: 34, scope: !2363)
!2363 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1037, column: 17)
!2364 = !DILocation(line: 1037, column: 20, scope: !2363)
!2365 = !DILocation(line: 1037, column: 29, scope: !2363, atomGroup: 83, atomRank: 2)
!2366 = !DILocation(line: 1037, column: 29, scope: !2363, atomGroup: 83, atomRank: 1)
!2367 = !DILocation(line: 1038, column: 39, scope: !2368, atomGroup: 84, atomRank: 2)
!2368 = distinct !DILexicalBlock(scope: !2363, file: !22, line: 1037, column: 45)
!2369 = !DILocation(line: 1039, column: 203, scope: !2370)
!2370 = distinct !DILexicalBlock(scope: !2371, file: !22, line: 1039, column: 25)
!2371 = distinct !DILexicalBlock(scope: !2372, file: !22, line: 1038, column: 67)
!2372 = distinct !DILexicalBlock(scope: !2368, file: !22, line: 1038, column: 17)
!2373 = !DILocation(line: 1039, column: 206, scope: !2370)
!2374 = !DILocation(line: 1038, column: 56, scope: !2372, atomGroup: 345, atomRank: 1)
!2375 = !DILocation(line: 1038, column: 17, scope: !2368, atomGroup: 346, atomRank: 1)
!2376 = !DILocation(line: 1039, column: 25, scope: !2370)
!2377 = !DILocation(line: 1039, column: 25, scope: !2370, atomGroup: 87, atomRank: 2)
!2378 = !DILocation(line: 1039, column: 25, scope: !2370, atomGroup: 87, atomRank: 1)
!2379 = !DILocation(line: 1040, column: 36, scope: !2380)
!2380 = distinct !DILexicalBlock(scope: !2370, file: !22, line: 1039, column: 212)
!2381 = !DILocation(line: 1040, column: 36, scope: !2380, atomGroup: 88, atomRank: 2)
!2382 = !DILocation(line: 1040, column: 36, scope: !2380, atomGroup: 88, atomRank: 1)
!2383 = !DILocation(line: 1038, column: 63, scope: !2372, atomGroup: 90, atomRank: 2)
!2384 = !DILocation(line: 1038, column: 56, scope: !2372, atomGroup: 85, atomRank: 1)
!2385 = !DILocation(line: 1038, column: 17, scope: !2368, atomGroup: 86, atomRank: 1)
!2386 = distinct !{!2386, !2387, !2388}
!2387 = !DILocation(line: 1038, column: 17, scope: !2368)
!2388 = !DILocation(line: 1044, column: 17, scope: !2368)
!2389 = !DILocation(line: 1046, column: 22, scope: !2078)
!2390 = !DILocation(line: 0, scope: !2078)
!2391 = !DILocation(line: 1046, column: 27, scope: !2078, atomGroup: 92, atomRank: 1)
!2392 = !DILocation(line: 1047, column: 249, scope: !2393)
!2393 = distinct !DILexicalBlock(scope: !2078, file: !22, line: 1046, column: 33)
!2394 = !DILocation(line: 1047, column: 17, scope: !2393)
!2395 = !DILocation(line: 1048, column: 13, scope: !2393)
!2396 = !DILocation(line: 340, column: 5, scope: !1224, inlinedAt: !2075)
!2397 = !DILocation(line: 341, column: 5, scope: !1224, inlinedAt: !2075)
!2398 = !DILocation(line: 345, column: 25, scope: !1224, inlinedAt: !2075)
!2399 = !DILocation(line: 345, column: 5, scope: !1224, inlinedAt: !2075)
!2400 = !DILocation(line: 346, column: 12, scope: !1224, inlinedAt: !2075, atomGroup: 1, atomRank: 2)
!2401 = !DILocation(line: 347, column: 11, scope: !1242, inlinedAt: !2075, atomGroup: 2, atomRank: 2)
!2402 = !DILocation(line: 347, column: 11, scope: !1242, inlinedAt: !2075, atomGroup: 2, atomRank: 1)
!2403 = !DILocation(line: 349, column: 33, scope: !1245, inlinedAt: !2075)
!2404 = !DILocation(line: 349, column: 29, scope: !1245, inlinedAt: !2075)
!2405 = !DILocation(line: 349, column: 13, scope: !1245, inlinedAt: !2075)
!2406 = !DILocation(line: 350, column: 13, scope: !1245, inlinedAt: !2075)
!2407 = !DILocation(line: 351, column: 13, scope: !1245, inlinedAt: !2075)
!2408 = !DILocation(line: 352, column: 16, scope: !1245, inlinedAt: !2075)
!2409 = !DILocation(line: 352, column: 20, scope: !1245, inlinedAt: !2075, atomGroup: 3, atomRank: 1)
!2410 = !DILocation(line: 353, column: 23, scope: !1245, inlinedAt: !2075)
!2411 = !DILocation(line: 353, column: 23, scope: !1245, inlinedAt: !2075, atomGroup: 4, atomRank: 2)
!2412 = !DILocation(line: 355, column: 23, scope: !1246, inlinedAt: !2075, atomGroup: 6, atomRank: 1)
!2413 = !DILocation(line: 355, column: 9, scope: !1245, inlinedAt: !2075, atomGroup: 7, atomRank: 1)
!2414 = distinct !{!2414, !2415, !2416}
!2415 = !DILocation(line: 348, column: 9, scope: !1246, inlinedAt: !2075)
!2416 = !DILocation(line: 355, column: 27, scope: !1246, inlinedAt: !2075)
!2417 = !DILocation(line: 357, column: 1, scope: !1224, inlinedAt: !2075)
!2418 = !DILocation(line: 1050, column: 13, scope: !2076)
!2419 = !DILocation(line: 1051, column: 17, scope: !2420)
!2420 = distinct !DILexicalBlock(scope: !2077, file: !22, line: 1050, column: 20)
!2421 = !DILocation(line: 1053, column: 23, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1053, column: 17)
!2423 = !DILocation(line: 1053, column: 29, scope: !2422)
!2424 = !DILocation(line: 1053, column: 29, scope: !2422, atomGroup: 94, atomRank: 2)
!2425 = !DILocation(line: 1053, column: 34, scope: !2422, atomGroup: 94, atomRank: 1)
!2426 = !DILocation(line: 1053, column: 40, scope: !2422)
!2427 = !DILocation(line: 1053, column: 56, scope: !2422)
!2428 = !DILocation(line: 1053, column: 50, scope: !2422, atomGroup: 95, atomRank: 2)
!2429 = !DILocation(line: 1053, column: 34, scope: !2422, atomGroup: 95, atomRank: 1)
!2430 = !DILocation(line: 1054, column: 165, scope: !2431)
!2431 = distinct !DILexicalBlock(scope: !2422, file: !22, line: 1053, column: 66)
!2432 = !DILocation(line: 1054, column: 17, scope: !2431)
!2433 = !DILocation(line: 1055, column: 30, scope: !2431)
!2434 = !DILocation(line: 1055, column: 30, scope: !2431, atomGroup: 96, atomRank: 2)
!2435 = !DILocation(line: 1055, column: 30, scope: !2431, atomGroup: 96, atomRank: 1)
!2436 = !DILocation(line: 1056, column: 24, scope: !2437)
!2437 = distinct !DILexicalBlock(scope: !2431, file: !22, line: 1056, column: 21)
!2438 = !DILocation(line: 1056, column: 33, scope: !2437, atomGroup: 97, atomRank: 2)
!2439 = !DILocation(line: 1056, column: 33, scope: !2437, atomGroup: 97, atomRank: 1)
!2440 = !DILocation(line: 1057, column: 236, scope: !2441)
!2441 = distinct !DILexicalBlock(scope: !2437, file: !22, line: 1056, column: 50)
!2442 = !DILocation(line: 1057, column: 21, scope: !2441)
!2443 = !DILocation(line: 1058, column: 17, scope: !2441)
!2444 = !DILocation(line: 1060, column: 22, scope: !2445)
!2445 = distinct !DILexicalBlock(scope: !2079, file: !22, line: 1060, column: 17)
!2446 = !DILocation(line: 1060, column: 28, scope: !2445)
!2447 = !DILocation(line: 1060, column: 28, scope: !2445, atomGroup: 98, atomRank: 2)
!2448 = !DILocation(line: 1060, column: 17, scope: !2445, atomGroup: 98, atomRank: 1)
!2449 = !DILocation(line: 1061, column: 20, scope: !2450)
!2450 = distinct !DILexicalBlock(scope: !2445, file: !22, line: 1060, column: 39)
!2451 = !DILocation(line: 1061, column: 25, scope: !2450)
!2452 = !DILocation(line: 1061, column: 25, scope: !2450, atomGroup: 99, atomRank: 2)
!2453 = !DILocation(line: 1061, column: 25, scope: !2450, atomGroup: 99, atomRank: 1)
!2454 = !DILocation(line: 1062, column: 29, scope: !2455, atomGroup: 100, atomRank: 2)
!2455 = distinct !DILexicalBlock(scope: !2450, file: !22, line: 1062, column: 21)
!2456 = !DILocation(line: 1062, column: 29, scope: !2455, atomGroup: 100, atomRank: 1)
!2457 = !DILocation(line: 1063, column: 30, scope: !2458, atomGroup: 101, atomRank: 2)
!2458 = distinct !DILexicalBlock(scope: !2455, file: !22, line: 1062, column: 40)
!2459 = !DILocation(line: 1063, column: 30, scope: !2458, atomGroup: 101, atomRank: 1)
!2460 = !DILocation(line: 1064, column: 28, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2458, file: !22, line: 1064, column: 25)
!2462 = !DILocation(line: 1064, column: 37, scope: !2461, atomGroup: 102, atomRank: 2)
!2463 = !DILocation(line: 1064, column: 37, scope: !2461, atomGroup: 102, atomRank: 1)
!2464 = !DILocation(line: 1065, column: 34, scope: !2465, atomGroup: 103, atomRank: 2)
!2465 = distinct !DILexicalBlock(scope: !2461, file: !22, line: 1064, column: 47)
!2466 = !DILocation(line: 1065, column: 34, scope: !2465, atomGroup: 103, atomRank: 1)
!2467 = !DILocation(line: 1066, column: 21, scope: !2465)
!2468 = !DILocation(line: 1070, column: 22, scope: !2469, atomGroup: 104, atomRank: 2)
!2469 = distinct !DILexicalBlock(scope: !2080, file: !22, line: 1069, column: 16)
!2470 = !DILocation(line: 1070, column: 22, scope: !2469, atomGroup: 104, atomRank: 1)
!2471 = !DILocation(line: 1072, column: 16, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2081, file: !22, line: 1072, column: 13)
!2473 = !DILocation(line: 1072, column: 22, scope: !2472)
!2474 = !DILocation(line: 1072, column: 22, scope: !2472, atomGroup: 105, atomRank: 2)
!2475 = !DILocation(line: 1072, column: 22, scope: !2472, atomGroup: 105, atomRank: 1)
!2476 = !DILocation(line: 1073, column: 20, scope: !2477)
!2477 = distinct !DILexicalBlock(scope: !2478, file: !22, line: 1073, column: 17)
!2478 = distinct !DILexicalBlock(scope: !2472, file: !22, line: 1072, column: 32)
!2479 = !DILocation(line: 1073, column: 30, scope: !2477, atomGroup: 106, atomRank: 2)
!2480 = !DILocation(line: 1073, column: 30, scope: !2477, atomGroup: 106, atomRank: 1)
!2481 = !DILocation(line: 1074, column: 30, scope: !2482, atomGroup: 107, atomRank: 2)
!2482 = distinct !DILexicalBlock(scope: !2477, file: !22, line: 1073, column: 40)
!2483 = !DILocation(line: 1074, column: 30, scope: !2482, atomGroup: 107, atomRank: 1)
!2484 = !DILocation(line: 1075, column: 13, scope: !2482)
!2485 = !DILocation(line: 1076, column: 20, scope: !2486)
!2486 = distinct !DILexicalBlock(scope: !2478, file: !22, line: 1076, column: 17)
!2487 = !DILocation(line: 1076, column: 30, scope: !2486, atomGroup: 108, atomRank: 2)
!2488 = !DILocation(line: 1076, column: 40, scope: !2486, atomGroup: 108, atomRank: 1)
!2489 = !DILocation(line: 1076, column: 46, scope: !2486)
!2490 = !DILocation(line: 1076, column: 52, scope: !2486, atomGroup: 109, atomRank: 2)
!2491 = !DILocation(line: 1076, column: 40, scope: !2486, atomGroup: 109, atomRank: 1)
!2492 = !DILocation(line: 1077, column: 26, scope: !2493)
!2493 = distinct !DILexicalBlock(scope: !2486, file: !22, line: 1076, column: 63)
!2494 = !DILocation(line: 1077, column: 26, scope: !2493, atomGroup: 110, atomRank: 2)
!2495 = !DILocation(line: 1077, column: 26, scope: !2493, atomGroup: 110, atomRank: 1)
!2496 = !DILocation(line: 1078, column: 13, scope: !2493)
!2497 = !DILocation(line: 1081, column: 18, scope: !2098)
!2498 = !DILocation(line: 1081, column: 18, scope: !2098, atomGroup: 111, atomRank: 2)
!2499 = !DILocation(line: 1081, column: 18, scope: !2098, atomGroup: 111, atomRank: 1)
!2500 = !DILocation(line: 1082, column: 9, scope: !2501)
!2501 = distinct !DILexicalBlock(scope: !2098, file: !22, line: 1081, column: 28)
!2502 = !DILocation(line: 1083, column: 5, scope: !2501)
!2503 = !DILocation(line: 1084, column: 236, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !2098, file: !22, line: 1083, column: 12)
!2505 = !DILocation(line: 1084, column: 239, scope: !2504)
!2506 = !DILocation(line: 1084, column: 9, scope: !2504)
!2507 = !DILocation(line: 1086, column: 1, scope: !2061)
!2508 = !DILocation(line: 1086, column: 1, scope: !2061, atomGroup: 112, atomRank: 1)
!2509 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !22, file: !22, line: 611, type: !2510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2510 = !DISubroutineType(types: !2511)
!2511 = !{!74, !74, !74}
!2512 = !DISubprogram(name: "Port_sqrtf", scope: !22, file: !22, line: 581, type: !2513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2513 = !DISubroutineType(types: !2514)
!2514 = !{!15, !46}
!2515 = !DISubprogram(name: "BtlTask_SetDead", scope: !22, file: !22, line: 615, type: !2032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2516 = distinct !DISubprogram(name: "EftRibbon_PostUpdate", scope: !22, file: !22, line: 1089, type: !2032, scopeLine: 1089, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2517, keyInstructions: true)
!2517 = !{!2518}
!2518 = !DILocalVariable(name: "task", arg: 1, scope: !2516, file: !22, line: 1089, type: !1958)
!2519 = !DILocation(line: 0, scope: !2516)
!2520 = !DILocation(line: 1090, column: 1, scope: !2516, atomGroup: 1, atomRank: 1)
!2521 = distinct !DISubprogram(name: "EftRibbon_Reset", scope: !22, file: !22, line: 1093, type: !2032, scopeLine: 1093, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2522, keyInstructions: true)
!2522 = !{!2523}
!2523 = !DILocalVariable(name: "task", arg: 1, scope: !2521, file: !22, line: 1093, type: !1958)
!2524 = !DILocation(line: 0, scope: !2521)
!2525 = !DILocation(line: 1094, column: 5, scope: !2521)
!2526 = !DILocation(line: 1095, column: 1, scope: !2521, atomGroup: 1, atomRank: 1)
!2527 = distinct !DISubprogram(name: "EftRibbon_Draw", scope: !22, file: !22, line: 1098, type: !2032, scopeLine: 1098, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2528, keyInstructions: true)
!2528 = !{!2529, !2530, !2531, !2532}
!2529 = !DILocalVariable(name: "task", arg: 1, scope: !2527, file: !22, line: 1098, type: !1958)
!2530 = !DILocalVariable(name: "w", scope: !2527, file: !22, line: 1099, type: !220)
!2531 = !DILocalVariable(name: "arg", scope: !2527, file: !22, line: 1100, type: !2066)
!2532 = !DILocalVariable(name: "prm", scope: !2527, file: !22, line: 1101, type: !114)
!2533 = !DILocation(line: 0, scope: !2527)
!2534 = !DILocation(line: 1099, column: 42, scope: !2527)
!2535 = !DILocation(line: 1099, column: 42, scope: !2527, atomGroup: 1, atomRank: 2)
!2536 = !DILocation(line: 1101, column: 46, scope: !2527)
!2537 = !DILocation(line: 1101, column: 46, scope: !2527, atomGroup: 3, atomRank: 2)
!2538 = !DILocation(line: 1103, column: 38, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2527, file: !22, line: 1103, column: 9)
!2540 = !DILocation(line: 1103, column: 48, scope: !2539)
!2541 = !DILocation(line: 1103, column: 9, scope: !2539)
!2542 = !DILocation(line: 1103, column: 9, scope: !2539, atomGroup: 4, atomRank: 2)
!2543 = !DILocation(line: 1103, column: 9, scope: !2539, atomGroup: 4, atomRank: 1)
!2544 = !DILocation(line: 1106, column: 5, scope: !2527)
!2545 = !DILocation(line: 1107, column: 51, scope: !2527)
!2546 = !DILocation(line: 1107, column: 65, scope: !2527)
!2547 = !DILocation(line: 1107, column: 20, scope: !2527)
!2548 = !DILocation(line: 1107, column: 5, scope: !2527)
!2549 = !DILocation(line: 1108, column: 12, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !2527, file: !22, line: 1108, column: 9)
!2551 = !DILocation(line: 1108, column: 17, scope: !2550, atomGroup: 6, atomRank: 1)
!2552 = !DILocation(line: 1109, column: 231, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2550, file: !22, line: 1108, column: 23)
!2554 = !DILocation(line: 1109, column: 239, scope: !2553)
!2555 = !DILocation(line: 1109, column: 9, scope: !2553)
!2556 = !DILocation(line: 1110, column: 5, scope: !2553)
!2557 = !DILocation(line: 1111, column: 29, scope: !2558)
!2558 = distinct !DILexicalBlock(scope: !2559, file: !22, line: 1110, column: 30)
!2559 = distinct !DILexicalBlock(scope: !2550, file: !22, line: 1110, column: 16)
!2560 = !DILocation(line: 1111, column: 37, scope: !2558)
!2561 = !DILocation(line: 1111, column: 9, scope: !2558)
!2562 = !DILocation(line: 1112, column: 5, scope: !2558)
!2563 = !DILocation(line: 1113, column: 29, scope: !2564)
!2564 = distinct !DILexicalBlock(scope: !2565, file: !22, line: 1112, column: 30)
!2565 = distinct !DILexicalBlock(scope: !2559, file: !22, line: 1112, column: 16)
!2566 = !DILocation(line: 1113, column: 37, scope: !2564)
!2567 = !DILocation(line: 1113, column: 9, scope: !2564)
!2568 = !DILocation(line: 1114, column: 5, scope: !2564)
!2569 = !DILocation(line: 1115, column: 5, scope: !2527)
!2570 = !DILocation(line: 1116, column: 1, scope: !2527)
!2571 = !DILocation(line: 1116, column: 1, scope: !2527, atomGroup: 9, atomRank: 1)
!2572 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !22, file: !22, line: 612, type: !2510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2573 = !DISubprogram(name: "Vu0Cur_Push", scope: !22, file: !22, line: 595, type: !2574, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2574 = !DISubroutineType(types: !2575)
!2575 = !{null}
!2576 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !22, file: !22, line: 596, type: !2577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2577 = !DISubroutineType(types: !2578)
!2578 = !{null, !2579}
!2579 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!2580 = !DISubprogram(name: "Vu0Cur_Pop", scope: !22, file: !22, line: 597, type: !2574, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2581 = distinct !DISubprogram(name: "EftRibbonMgr_Init", scope: !22, file: !22, line: 1119, type: !2032, scopeLine: 1119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2582, keyInstructions: true)
!2582 = !{!2583, !2584, !2586, !2587}
!2583 = !DILocalVariable(name: "task", arg: 1, scope: !2581, file: !22, line: 1119, type: !1958)
!2584 = !DILocalVariable(name: "__r2l1", scope: !2585, file: !22, line: 1120, type: !5)
!2585 = distinct !DILexicalBlock(scope: !2581, file: !22, line: 1120, column: 75)
!2586 = !DILocalVariable(name: "__r2l2", scope: !2585, file: !22, line: 1120, type: !74)
!2587 = !DILocalVariable(name: "__r2l3", scope: !2588, file: !22, line: 1122, type: !74)
!2588 = distinct !DILexicalBlock(scope: !2581, file: !22, line: 1122, column: 82)
!2589 = !DILocation(line: 0, scope: !2581)
!2590 = !DILocation(line: 0, scope: !2585)
!2591 = !DILocation(line: 1120, column: 144, scope: !2585, atomGroup: 3, atomRank: 2)
!2592 = !DILocation(line: 1120, column: 167, scope: !2585, atomGroup: 1, atomRank: 2)
!2593 = !DILocation(line: 1120, column: 74, scope: !2581, atomGroup: 1, atomRank: 2)
!2594 = !DILocation(line: 1120, column: 72, scope: !2581, atomGroup: 1, atomRank: 1)
!2595 = !DILocation(line: 1121, column: 5, scope: !2581)
!2596 = !DILocation(line: 1122, column: 106, scope: !2588, atomGroup: 5, atomRank: 2)
!2597 = !DILocation(line: 0, scope: !2588)
!2598 = !DILocation(line: 1122, column: 129, scope: !2588, atomGroup: 4, atomRank: 2)
!2599 = !DILocation(line: 1122, column: 81, scope: !2581, atomGroup: 4, atomRank: 2)
!2600 = !DILocation(line: 1122, column: 6, scope: !2581)
!2601 = !DILocation(line: 1122, column: 79, scope: !2581, atomGroup: 4, atomRank: 1)
!2602 = !DILocation(line: 1123, column: 13, scope: !2581)
!2603 = !DILocation(line: 1123, column: 80, scope: !2581)
!2604 = !DILocation(line: 1123, column: 12, scope: !2581)
!2605 = !DILocation(line: 1123, column: 5, scope: !2581)
!2606 = !DILocation(line: 1124, column: 23, scope: !2581, atomGroup: 6, atomRank: 3)
!2607 = !DILocation(line: 1124, column: 23, scope: !2581, atomGroup: 6, atomRank: 2)
!2608 = !DILocation(line: 1124, column: 21, scope: !2581, atomGroup: 6, atomRank: 1)
!2609 = !DILocation(line: 1125, column: 1, scope: !2581, atomGroup: 7, atomRank: 1)
!2610 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !22, file: !22, line: 608, type: !1120, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2611 = !DISubprogram(name: "BtlPool_Alloc", scope: !22, file: !22, line: 609, type: !2612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2612 = !DISubroutineType(types: !2613)
!2613 = !{!224, !74, !74}
!2614 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !22, file: !22, line: 613, type: !2615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2615 = !DISubroutineType(types: !2616)
!2616 = !{!224, !1958, !74, !74}
!2617 = distinct !DISubprogram(name: "EftRibbonMgr_Term", scope: !22, file: !22, line: 1128, type: !2032, scopeLine: 1128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2618, keyInstructions: true)
!2618 = !{!2619, !2620, !2622, !2623, !2625}
!2619 = !DILocalVariable(name: "task", arg: 1, scope: !2617, file: !22, line: 1128, type: !1958)
!2620 = !DILocalVariable(name: "__r2l4", scope: !2621, file: !22, line: 1129, type: !215)
!2621 = distinct !DILexicalBlock(scope: !2617, file: !22, line: 1129, column: 6)
!2622 = !DILocalVariable(name: "__r2l5", scope: !2621, file: !22, line: 1129, type: !74)
!2623 = !DILocalVariable(name: "__r2l6", scope: !2624, file: !22, line: 1130, type: !210)
!2624 = distinct !DILexicalBlock(scope: !2617, file: !22, line: 1130, column: 6)
!2625 = !DILocalVariable(name: "__r2l7", scope: !2624, file: !22, line: 1130, type: !74)
!2626 = !DILocation(line: 0, scope: !2617)
!2627 = !DILocation(line: 1129, column: 31, scope: !2621)
!2628 = !DILocation(line: 1129, column: 98, scope: !2621, atomGroup: 1, atomRank: 2)
!2629 = !DILocation(line: 0, scope: !2621)
!2630 = !DILocation(line: 1129, column: 128, scope: !2621, atomGroup: 2, atomRank: 2)
!2631 = !DILocation(line: 1129, column: 172, scope: !2621)
!2632 = !DILocation(line: 1129, column: 151, scope: !2621)
!2633 = !DILocation(line: 1130, column: 31, scope: !2624, atomGroup: 3, atomRank: 2)
!2634 = !DILocation(line: 0, scope: !2624)
!2635 = !DILocation(line: 1130, column: 121, scope: !2624, atomGroup: 4, atomRank: 2)
!2636 = !DILocation(line: 1130, column: 165, scope: !2624)
!2637 = !DILocation(line: 1130, column: 144, scope: !2624)
!2638 = !DILocation(line: 1131, column: 72, scope: !2617, atomGroup: 5, atomRank: 1)
!2639 = !DILocation(line: 1132, column: 1, scope: !2617, atomGroup: 6, atomRank: 1)
!2640 = !DISubprogram(name: "BtlPool_Free", scope: !22, file: !22, line: 610, type: !2641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2641 = !DISubroutineType(types: !2642)
!2642 = !{null, !74, !224}
!2643 = distinct !DISubprogram(name: "EftRibbonMgr_Update", scope: !22, file: !22, line: 1135, type: !2032, scopeLine: 1135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2644, keyInstructions: true)
!2644 = !{!2645}
!2645 = !DILocalVariable(name: "task", arg: 1, scope: !2643, file: !22, line: 1135, type: !1958)
!2646 = !DILocation(line: 0, scope: !2643)
!2647 = !DILocation(line: 1136, column: 1, scope: !2643, atomGroup: 1, atomRank: 1)
!2648 = distinct !DISubprogram(name: "EftRibbonMgr_Reset", scope: !22, file: !22, line: 1139, type: !2032, scopeLine: 1139, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2649, keyInstructions: true)
!2649 = !{!2650}
!2650 = !DILocalVariable(name: "task", arg: 1, scope: !2648, file: !22, line: 1139, type: !1958)
!2651 = !DILocation(line: 0, scope: !2648)
!2652 = !DILocation(line: 1140, column: 1, scope: !2648, atomGroup: 1, atomRank: 1)
!2653 = distinct !DISubprogram(name: "EftRibbon_Create", scope: !22, file: !22, line: 1143, type: !2654, scopeLine: 1143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2656, keyInstructions: true)
!2654 = !DISubroutineType(types: !2655)
!2655 = !{!224, !100}
!2656 = !{!2657, !2658}
!2657 = !DILocalVariable(name: "arg", arg: 1, scope: !2653, file: !22, line: 1143, type: !100)
!2658 = !DILocalVariable(name: "a", scope: !2653, file: !22, line: 1144, type: !101)
!2659 = distinct !DIAssignID()
!2660 = !DILocation(line: 0, scope: !2653)
!2661 = !DILocation(line: 1144, column: 5, scope: !2653)
!2662 = !DILocation(line: 1144, column: 22, scope: !2653, atomGroup: 1, atomRank: 1)
!2663 = distinct !DIAssignID()
!2664 = !DILocation(line: 1146, column: 32, scope: !2653)
!2665 = !DILocation(line: 1146, column: 12, scope: !2653, atomGroup: 3, atomRank: 2)
!2666 = !DILocation(line: 1147, column: 1, scope: !2653)
!2667 = !DILocation(line: 1146, column: 5, scope: !2653, atomGroup: 3, atomRank: 1)
!2668 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !22, file: !22, line: 614, type: !2669, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2669 = !DISubroutineType(types: !2670)
!2670 = !{!224, !224, !2671, !224}
!2671 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 64)
!2672 = distinct !DISubprogram(name: "EftRibbon_Stop", scope: !22, file: !22, line: 1150, type: !2673, scopeLine: 1150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2675, keyInstructions: true)
!2673 = !DISubroutineType(types: !2674)
!2674 = !{!74, !1958}
!2675 = !{!2676, !2677}
!2676 = !DILocalVariable(name: "task", arg: 1, scope: !2672, file: !22, line: 1150, type: !1958)
!2677 = !DILocalVariable(name: "w", scope: !2672, file: !22, line: 1151, type: !220)
!2678 = !DILocation(line: 0, scope: !2672)
!2679 = !DILocation(line: 1153, column: 14, scope: !2680, atomGroup: 1, atomRank: 2)
!2680 = distinct !DILexicalBlock(scope: !2672, file: !22, line: 1153, column: 9)
!2681 = !DILocation(line: 1153, column: 14, scope: !2680, atomGroup: 1, atomRank: 1)
!2682 = !DILocation(line: 1156, column: 15, scope: !2672)
!2683 = !DILocation(line: 1156, column: 15, scope: !2672, atomGroup: 3, atomRank: 2)
!2684 = !DILocation(line: 1157, column: 14, scope: !2685)
!2685 = distinct !DILexicalBlock(scope: !2672, file: !22, line: 1157, column: 9)
!2686 = !DILocation(line: 1157, column: 20, scope: !2685)
!2687 = !DILocation(line: 1157, column: 20, scope: !2685, atomGroup: 4, atomRank: 2)
!2688 = !DILocation(line: 1157, column: 9, scope: !2685, atomGroup: 4, atomRank: 1)
!2689 = !DILocation(line: 1160, column: 14, scope: !2672, atomGroup: 6, atomRank: 2)
!2690 = !DILocation(line: 1160, column: 14, scope: !2672, atomGroup: 6, atomRank: 1)
!2691 = !DILocation(line: 1161, column: 5, scope: !2672, atomGroup: 7, atomRank: 1)
!2692 = !DILocation(line: 1162, column: 1, scope: !2672, atomGroup: 8, atomRank: 1)
!2693 = distinct !DISubprogram(name: "EftRibbon_Kill", scope: !22, file: !22, line: 1165, type: !2673, scopeLine: 1165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2694, keyInstructions: true)
!2694 = !{!2695, !2696}
!2695 = !DILocalVariable(name: "task", arg: 1, scope: !2693, file: !22, line: 1165, type: !1958)
!2696 = !DILocalVariable(name: "w", scope: !2693, file: !22, line: 1166, type: !220)
!2697 = !DILocation(line: 0, scope: !2693)
!2698 = !DILocation(line: 1168, column: 14, scope: !2699, atomGroup: 1, atomRank: 2)
!2699 = distinct !DILexicalBlock(scope: !2693, file: !22, line: 1168, column: 9)
!2700 = !DILocation(line: 1168, column: 14, scope: !2699, atomGroup: 1, atomRank: 1)
!2701 = !DILocation(line: 1171, column: 15, scope: !2693)
!2702 = !DILocation(line: 1171, column: 15, scope: !2693, atomGroup: 3, atomRank: 2)
!2703 = !DILocation(line: 1172, column: 14, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2693, file: !22, line: 1172, column: 9)
!2705 = !DILocation(line: 1172, column: 20, scope: !2704)
!2706 = !DILocation(line: 1172, column: 20, scope: !2704, atomGroup: 4, atomRank: 2)
!2707 = !DILocation(line: 1172, column: 9, scope: !2704, atomGroup: 4, atomRank: 1)
!2708 = !DILocation(line: 1175, column: 14, scope: !2693, atomGroup: 6, atomRank: 2)
!2709 = !DILocation(line: 1175, column: 14, scope: !2693, atomGroup: 6, atomRank: 1)
!2710 = !DILocation(line: 1176, column: 5, scope: !2693, atomGroup: 7, atomRank: 1)
!2711 = !DILocation(line: 1177, column: 1, scope: !2693, atomGroup: 8, atomRank: 1)
!2712 = distinct !DISubprogram(name: "EftRibbon_StopAndKill", scope: !22, file: !22, line: 1180, type: !2673, scopeLine: 1180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2713, keyInstructions: true)
!2713 = !{!2714, !2715}
!2714 = !DILocalVariable(name: "task", arg: 1, scope: !2712, file: !22, line: 1180, type: !1958)
!2715 = !DILocalVariable(name: "w", scope: !2712, file: !22, line: 1181, type: !220)
!2716 = !DILocation(line: 0, scope: !2712)
!2717 = !DILocation(line: 1183, column: 14, scope: !2718, atomGroup: 1, atomRank: 2)
!2718 = distinct !DILexicalBlock(scope: !2712, file: !22, line: 1183, column: 9)
!2719 = !DILocation(line: 1183, column: 14, scope: !2718, atomGroup: 1, atomRank: 1)
!2720 = !DILocation(line: 1186, column: 15, scope: !2712)
!2721 = !DILocation(line: 1186, column: 15, scope: !2712, atomGroup: 3, atomRank: 2)
!2722 = !DILocation(line: 1187, column: 14, scope: !2723)
!2723 = distinct !DILexicalBlock(scope: !2712, file: !22, line: 1187, column: 9)
!2724 = !DILocation(line: 1187, column: 20, scope: !2723)
!2725 = !DILocation(line: 1187, column: 20, scope: !2723, atomGroup: 4, atomRank: 2)
!2726 = !DILocation(line: 1187, column: 9, scope: !2723, atomGroup: 4, atomRank: 1)
!2727 = !DILocation(line: 1190, column: 14, scope: !2712, atomGroup: 6, atomRank: 2)
!2728 = !DILocation(line: 1190, column: 14, scope: !2712, atomGroup: 6, atomRank: 1)
!2729 = !DILocation(line: 1191, column: 5, scope: !2712, atomGroup: 7, atomRank: 1)
!2730 = !DILocation(line: 1192, column: 1, scope: !2712, atomGroup: 8, atomRank: 1)
!2731 = distinct !DISubprogram(name: "EftRibbon_IsAlive", scope: !22, file: !22, line: 1197, type: !2673, scopeLine: 1197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2732, keyInstructions: true)
!2732 = !{!2733}
!2733 = !DILocalVariable(name: "task", arg: 1, scope: !2731, file: !22, line: 1197, type: !1958)
!2734 = !DILocation(line: 0, scope: !2731)
!2735 = !DILocation(line: 1198, column: 14, scope: !2736, atomGroup: 1, atomRank: 2)
!2736 = distinct !DILexicalBlock(scope: !2731, file: !22, line: 1198, column: 9)
!2737 = !DILocation(line: 1198, column: 14, scope: !2736, atomGroup: 1, atomRank: 1)
!2738 = !DILocation(line: 1201, column: 19, scope: !2739)
!2739 = distinct !DILexicalBlock(scope: !2731, file: !22, line: 1201, column: 9)
!2740 = !DILocation(line: 1201, column: 11, scope: !2739)
!2741 = !DILocation(line: 1201, column: 26, scope: !2739, atomGroup: 3, atomRank: 2)
!2742 = !DILocation(line: 1201, column: 9, scope: !2739, atomGroup: 3, atomRank: 1)
!2743 = !DILocation(line: 1204, column: 45, scope: !2744)
!2744 = distinct !DILexicalBlock(scope: !2731, file: !22, line: 1204, column: 9)
!2745 = !DILocation(line: 1204, column: 52, scope: !2744)
!2746 = !DILocation(line: 1204, column: 58, scope: !2744)
!2747 = !DILocation(line: 1208, column: 1, scope: !2731, atomGroup: 8, atomRank: 1)
!2748 = distinct !DISubprogram(name: "EftRibbon_SetPos", scope: !22, file: !22, line: 1211, type: !2749, scopeLine: 1211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2751, keyInstructions: true)
!2749 = !DISubroutineType(types: !2750)
!2750 = !{!74, !1958, !9}
!2751 = !{!2752, !2753, !2754}
!2752 = !DILocalVariable(name: "task", arg: 1, scope: !2748, file: !22, line: 1211, type: !1958)
!2753 = !DILocalVariable(name: "pos", arg: 2, scope: !2748, file: !22, line: 1211, type: !9)
!2754 = !DILocalVariable(name: "w", scope: !2748, file: !22, line: 1212, type: !220)
!2755 = !DILocation(line: 0, scope: !2748)
!2756 = !DILocation(line: 1214, column: 14, scope: !2757, atomGroup: 1, atomRank: 2)
!2757 = distinct !DILexicalBlock(scope: !2748, file: !22, line: 1214, column: 9)
!2758 = !DILocation(line: 1214, column: 14, scope: !2757, atomGroup: 1, atomRank: 1)
!2759 = !DILocation(line: 1217, column: 19, scope: !2760)
!2760 = distinct !DILexicalBlock(scope: !2748, file: !22, line: 1217, column: 9)
!2761 = !DILocation(line: 1217, column: 11, scope: !2760)
!2762 = !DILocation(line: 1217, column: 26, scope: !2760, atomGroup: 3, atomRank: 2)
!2763 = !DILocation(line: 1217, column: 9, scope: !2760, atomGroup: 3, atomRank: 1)
!2764 = !DILocation(line: 1220, column: 15, scope: !2748)
!2765 = !DILocation(line: 1220, column: 15, scope: !2748, atomGroup: 5, atomRank: 2)
!2766 = !DILocation(line: 1221, column: 14, scope: !2767)
!2767 = distinct !DILexicalBlock(scope: !2748, file: !22, line: 1221, column: 9)
!2768 = !DILocation(line: 1221, column: 20, scope: !2767)
!2769 = !DILocation(line: 1221, column: 20, scope: !2767, atomGroup: 6, atomRank: 2)
!2770 = !DILocation(line: 1221, column: 9, scope: !2767, atomGroup: 6, atomRank: 1)
!2771 = !DILocation(line: 1224, column: 175, scope: !2748)
!2772 = !DILocation(line: 1224, column: 147, scope: !2748)
!2773 = !DILocation(line: 1224, column: 5, scope: !2748)
!2774 = !DILocation(line: 1225, column: 5, scope: !2748, atomGroup: 8, atomRank: 1)
!2775 = !DILocation(line: 1226, column: 1, scope: !2748, atomGroup: 9, atomRank: 1)
!2776 = distinct !DISubprogram(name: "EftRibbon_SetEnd", scope: !22, file: !22, line: 1229, type: !2777, scopeLine: 1229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2779, keyInstructions: true)
!2777 = !DISubroutineType(types: !2778)
!2778 = !{!74, !1958, !9, !74}
!2779 = !{!2780, !2781, !2782, !2783, !2784, !2787}
!2780 = !DILocalVariable(name: "task", arg: 1, scope: !2776, file: !22, line: 1229, type: !1958)
!2781 = !DILocalVariable(name: "pos", arg: 2, scope: !2776, file: !22, line: 1229, type: !9)
!2782 = !DILocalVariable(name: "place", arg: 3, scope: !2776, file: !22, line: 1229, type: !74)
!2783 = !DILocalVariable(name: "w", scope: !2776, file: !22, line: 1230, type: !220)
!2784 = !DILocalVariable(name: "arg", scope: !2785, file: !22, line: 1244, type: !2066)
!2785 = distinct !DILexicalBlock(scope: !2786, file: !22, line: 1243, column: 16)
!2786 = distinct !DILexicalBlock(scope: !2776, file: !22, line: 1243, column: 9)
!2787 = !DILocalVariable(name: "prm", scope: !2785, file: !22, line: 1245, type: !114)
!2788 = !DILocation(line: 0, scope: !2776)
!2789 = !DILocation(line: 1232, column: 14, scope: !2790, atomGroup: 1, atomRank: 2)
!2790 = distinct !DILexicalBlock(scope: !2776, file: !22, line: 1232, column: 9)
!2791 = !DILocation(line: 1232, column: 14, scope: !2790, atomGroup: 1, atomRank: 1)
!2792 = !DILocation(line: 1235, column: 19, scope: !2793)
!2793 = distinct !DILexicalBlock(scope: !2776, file: !22, line: 1235, column: 9)
!2794 = !DILocation(line: 1235, column: 11, scope: !2793)
!2795 = !DILocation(line: 1235, column: 26, scope: !2793, atomGroup: 3, atomRank: 2)
!2796 = !DILocation(line: 1235, column: 9, scope: !2793, atomGroup: 3, atomRank: 1)
!2797 = !DILocation(line: 1238, column: 15, scope: !2776)
!2798 = !DILocation(line: 1238, column: 15, scope: !2776, atomGroup: 5, atomRank: 2)
!2799 = !DILocation(line: 1239, column: 14, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2776, file: !22, line: 1239, column: 9)
!2801 = !DILocation(line: 1239, column: 20, scope: !2800)
!2802 = !DILocation(line: 1239, column: 20, scope: !2800, atomGroup: 6, atomRank: 2)
!2803 = !DILocation(line: 1239, column: 9, scope: !2800, atomGroup: 6, atomRank: 1)
!2804 = !DILocation(line: 1242, column: 151, scope: !2776)
!2805 = !DILocation(line: 1242, column: 147, scope: !2776)
!2806 = !DILocation(line: 1242, column: 5, scope: !2776)
!2807 = !DILocation(line: 1243, column: 9, scope: !2786, atomGroup: 8, atomRank: 2)
!2808 = !DILocation(line: 1243, column: 9, scope: !2786, atomGroup: 8, atomRank: 1)
!2809 = !DILocation(line: 0, scope: !2785)
!2810 = !DILocation(line: 1245, column: 50, scope: !2785)
!2811 = !DILocation(line: 1245, column: 50, scope: !2785, atomGroup: 10, atomRank: 2)
!2812 = !DILocation(line: 1247, column: 18, scope: !2813)
!2813 = distinct !DILexicalBlock(scope: !2785, file: !22, line: 1247, column: 13)
!2814 = !DILocation(line: 1247, column: 23, scope: !2813, atomGroup: 11, atomRank: 2)
!2815 = !DILocation(line: 1247, column: 23, scope: !2813, atomGroup: 11, atomRank: 1)
!2816 = !DILocation(line: 1244, column: 49, scope: !2785, atomGroup: 9, atomRank: 2)
!2817 = !DILocation(line: 1248, column: 242, scope: !2818)
!2818 = distinct !DILexicalBlock(scope: !2813, file: !22, line: 1247, column: 29)
!2819 = !DILocation(line: 1248, column: 245, scope: !2818)
!2820 = !DILocation(line: 1248, column: 13, scope: !2818)
!2821 = !DILocation(line: 1249, column: 9, scope: !2818)
!2822 = !DILocation(line: 1252, column: 1, scope: !2776, atomGroup: 13, atomRank: 1)
!2823 = distinct !DISubprogram(name: "EftRibbon_SetSize", scope: !22, file: !22, line: 1255, type: !2824, scopeLine: 1255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2826, keyInstructions: true)
!2824 = !DISubroutineType(types: !2825)
!2825 = !{!74, !1958, !46}
!2826 = !{!2827, !2828, !2829}
!2827 = !DILocalVariable(name: "task", arg: 1, scope: !2823, file: !22, line: 1255, type: !1958)
!2828 = !DILocalVariable(name: "size", arg: 2, scope: !2823, file: !22, line: 1255, type: !46)
!2829 = !DILocalVariable(name: "w", scope: !2823, file: !22, line: 1256, type: !220)
!2830 = !DILocation(line: 0, scope: !2823)
!2831 = !DILocation(line: 1258, column: 14, scope: !2832, atomGroup: 1, atomRank: 2)
!2832 = distinct !DILexicalBlock(scope: !2823, file: !22, line: 1258, column: 9)
!2833 = !DILocation(line: 1258, column: 14, scope: !2832, atomGroup: 1, atomRank: 1)
!2834 = !DILocation(line: 1261, column: 19, scope: !2835)
!2835 = distinct !DILexicalBlock(scope: !2823, file: !22, line: 1261, column: 9)
!2836 = !DILocation(line: 1261, column: 11, scope: !2835)
!2837 = !DILocation(line: 1261, column: 26, scope: !2835, atomGroup: 3, atomRank: 2)
!2838 = !DILocation(line: 1261, column: 9, scope: !2835, atomGroup: 3, atomRank: 1)
!2839 = !DILocation(line: 1264, column: 15, scope: !2823)
!2840 = !DILocation(line: 1264, column: 15, scope: !2823, atomGroup: 5, atomRank: 2)
!2841 = !DILocation(line: 1265, column: 14, scope: !2842)
!2842 = distinct !DILexicalBlock(scope: !2823, file: !22, line: 1265, column: 9)
!2843 = !DILocation(line: 1265, column: 20, scope: !2842)
!2844 = !DILocation(line: 1265, column: 20, scope: !2842, atomGroup: 6, atomRank: 2)
!2845 = !DILocation(line: 1265, column: 9, scope: !2842, atomGroup: 6, atomRank: 1)
!2846 = !DILocation(line: 1268, column: 12, scope: !2823)
!2847 = !DILocation(line: 1268, column: 17, scope: !2823, atomGroup: 8, atomRank: 1)
!2848 = !DILocation(line: 1269, column: 5, scope: !2823, atomGroup: 9, atomRank: 1)
!2849 = !DILocation(line: 1270, column: 1, scope: !2823, atomGroup: 10, atomRank: 1)
!2850 = distinct !DISubprogram(name: "EftRibbon_SetMaxNodes", scope: !22, file: !22, line: 1273, type: !2851, scopeLine: 1273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2853, keyInstructions: true)
!2851 = !DISubroutineType(types: !2852)
!2852 = !{!74, !1958, !74}
!2853 = !{!2854, !2855, !2856}
!2854 = !DILocalVariable(name: "task", arg: 1, scope: !2850, file: !22, line: 1273, type: !1958)
!2855 = !DILocalVariable(name: "count", arg: 2, scope: !2850, file: !22, line: 1273, type: !74)
!2856 = !DILocalVariable(name: "w", scope: !2850, file: !22, line: 1274, type: !220)
!2857 = !DILocation(line: 0, scope: !2850)
!2858 = !DILocation(line: 1276, column: 14, scope: !2859, atomGroup: 1, atomRank: 2)
!2859 = distinct !DILexicalBlock(scope: !2850, file: !22, line: 1276, column: 9)
!2860 = !DILocation(line: 1276, column: 14, scope: !2859, atomGroup: 1, atomRank: 1)
!2861 = !DILocation(line: 1279, column: 19, scope: !2862)
!2862 = distinct !DILexicalBlock(scope: !2850, file: !22, line: 1279, column: 9)
!2863 = !DILocation(line: 1279, column: 11, scope: !2862)
!2864 = !DILocation(line: 1279, column: 26, scope: !2862, atomGroup: 3, atomRank: 2)
!2865 = !DILocation(line: 1279, column: 9, scope: !2862, atomGroup: 3, atomRank: 1)
!2866 = !DILocation(line: 1285, column: 15, scope: !2850)
!2867 = !DILocation(line: 1285, column: 15, scope: !2850, atomGroup: 7, atomRank: 2)
!2868 = !DILocation(line: 1286, column: 14, scope: !2869)
!2869 = distinct !DILexicalBlock(scope: !2850, file: !22, line: 1286, column: 9)
!2870 = !DILocation(line: 1286, column: 20, scope: !2869)
!2871 = !DILocation(line: 1286, column: 20, scope: !2869, atomGroup: 8, atomRank: 2)
!2872 = !DILocation(line: 1286, column: 9, scope: !2869, atomGroup: 8, atomRank: 1)
!2873 = !DILocation(line: 1289, column: 8, scope: !2850)
!2874 = !DILocation(line: 1289, column: 17, scope: !2850, atomGroup: 10, atomRank: 1)
!2875 = !DILocation(line: 1290, column: 5, scope: !2850, atomGroup: 11, atomRank: 1)
!2876 = !DILocation(line: 1291, column: 1, scope: !2850, atomGroup: 12, atomRank: 1)
!2877 = distinct !DISubprogram(name: "EftRibbon_SetDelay", scope: !22, file: !22, line: 1294, type: !2824, scopeLine: 1294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2878, keyInstructions: true)
!2878 = !{!2879, !2880, !2881}
!2879 = !DILocalVariable(name: "task", arg: 1, scope: !2877, file: !22, line: 1294, type: !1958)
!2880 = !DILocalVariable(name: "frames", arg: 2, scope: !2877, file: !22, line: 1294, type: !46)
!2881 = !DILocalVariable(name: "w", scope: !2877, file: !22, line: 1295, type: !220)
!2882 = !DILocation(line: 0, scope: !2877)
!2883 = !DILocation(line: 1297, column: 14, scope: !2884, atomGroup: 1, atomRank: 2)
!2884 = distinct !DILexicalBlock(scope: !2877, file: !22, line: 1297, column: 9)
!2885 = !DILocation(line: 1297, column: 14, scope: !2884, atomGroup: 1, atomRank: 1)
!2886 = !DILocation(line: 1300, column: 19, scope: !2887)
!2887 = distinct !DILexicalBlock(scope: !2877, file: !22, line: 1300, column: 9)
!2888 = !DILocation(line: 1300, column: 11, scope: !2887)
!2889 = !DILocation(line: 1300, column: 26, scope: !2887, atomGroup: 3, atomRank: 2)
!2890 = !DILocation(line: 1300, column: 9, scope: !2887, atomGroup: 3, atomRank: 1)
!2891 = !DILocation(line: 1303, column: 15, scope: !2877)
!2892 = !DILocation(line: 1303, column: 15, scope: !2877, atomGroup: 5, atomRank: 2)
!2893 = !DILocation(line: 1304, column: 14, scope: !2894)
!2894 = distinct !DILexicalBlock(scope: !2877, file: !22, line: 1304, column: 9)
!2895 = !DILocation(line: 1304, column: 20, scope: !2894)
!2896 = !DILocation(line: 1304, column: 20, scope: !2894, atomGroup: 6, atomRank: 2)
!2897 = !DILocation(line: 1304, column: 9, scope: !2894, atomGroup: 6, atomRank: 1)
!2898 = !DILocation(line: 1307, column: 8, scope: !2877)
!2899 = !DILocation(line: 1307, column: 14, scope: !2877, atomGroup: 8, atomRank: 1)
!2900 = !DILocation(line: 1308, column: 5, scope: !2877, atomGroup: 9, atomRank: 1)
!2901 = !DILocation(line: 1309, column: 1, scope: !2877, atomGroup: 10, atomRank: 1)
!2902 = distinct !DISubprogram(name: "EftRibbon_SetFadeDelay", scope: !22, file: !22, line: 1312, type: !2824, scopeLine: 1312, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2903, keyInstructions: true)
!2903 = !{!2904, !2905, !2906}
!2904 = !DILocalVariable(name: "task", arg: 1, scope: !2902, file: !22, line: 1312, type: !1958)
!2905 = !DILocalVariable(name: "frames", arg: 2, scope: !2902, file: !22, line: 1312, type: !46)
!2906 = !DILocalVariable(name: "w", scope: !2902, file: !22, line: 1313, type: !220)
!2907 = !DILocation(line: 0, scope: !2902)
!2908 = !DILocation(line: 1315, column: 14, scope: !2909, atomGroup: 1, atomRank: 2)
!2909 = distinct !DILexicalBlock(scope: !2902, file: !22, line: 1315, column: 9)
!2910 = !DILocation(line: 1315, column: 14, scope: !2909, atomGroup: 1, atomRank: 1)
!2911 = !DILocation(line: 1318, column: 19, scope: !2912)
!2912 = distinct !DILexicalBlock(scope: !2902, file: !22, line: 1318, column: 9)
!2913 = !DILocation(line: 1318, column: 11, scope: !2912)
!2914 = !DILocation(line: 1318, column: 26, scope: !2912, atomGroup: 3, atomRank: 2)
!2915 = !DILocation(line: 1318, column: 9, scope: !2912, atomGroup: 3, atomRank: 1)
!2916 = !DILocation(line: 1321, column: 15, scope: !2902)
!2917 = !DILocation(line: 1321, column: 15, scope: !2902, atomGroup: 5, atomRank: 2)
!2918 = !DILocation(line: 1322, column: 14, scope: !2919)
!2919 = distinct !DILexicalBlock(scope: !2902, file: !22, line: 1322, column: 9)
!2920 = !DILocation(line: 1322, column: 20, scope: !2919)
!2921 = !DILocation(line: 1322, column: 20, scope: !2919, atomGroup: 6, atomRank: 2)
!2922 = !DILocation(line: 1322, column: 9, scope: !2919, atomGroup: 6, atomRank: 1)
!2923 = !DILocation(line: 1325, column: 8, scope: !2902)
!2924 = !DILocation(line: 1325, column: 18, scope: !2902, atomGroup: 8, atomRank: 1)
!2925 = !DILocation(line: 1326, column: 5, scope: !2902, atomGroup: 9, atomRank: 1)
!2926 = !DILocation(line: 1327, column: 1, scope: !2902, atomGroup: 10, atomRank: 1)
!2927 = distinct !DISubprogram(name: "EftRibbon_SetFadeTime", scope: !22, file: !22, line: 1330, type: !2824, scopeLine: 1330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2928, keyInstructions: true)
!2928 = !{!2929, !2930, !2931}
!2929 = !DILocalVariable(name: "task", arg: 1, scope: !2927, file: !22, line: 1330, type: !1958)
!2930 = !DILocalVariable(name: "frames", arg: 2, scope: !2927, file: !22, line: 1330, type: !46)
!2931 = !DILocalVariable(name: "w", scope: !2927, file: !22, line: 1331, type: !220)
!2932 = !DILocation(line: 0, scope: !2927)
!2933 = !DILocation(line: 1333, column: 14, scope: !2934, atomGroup: 1, atomRank: 2)
!2934 = distinct !DILexicalBlock(scope: !2927, file: !22, line: 1333, column: 9)
!2935 = !DILocation(line: 1333, column: 14, scope: !2934, atomGroup: 1, atomRank: 1)
!2936 = !DILocation(line: 1336, column: 19, scope: !2937)
!2937 = distinct !DILexicalBlock(scope: !2927, file: !22, line: 1336, column: 9)
!2938 = !DILocation(line: 1336, column: 11, scope: !2937)
!2939 = !DILocation(line: 1336, column: 26, scope: !2937, atomGroup: 3, atomRank: 2)
!2940 = !DILocation(line: 1336, column: 9, scope: !2937, atomGroup: 3, atomRank: 1)
!2941 = !DILocation(line: 1339, column: 15, scope: !2927)
!2942 = !DILocation(line: 1339, column: 15, scope: !2927, atomGroup: 5, atomRank: 2)
!2943 = !DILocation(line: 1340, column: 14, scope: !2944)
!2944 = distinct !DILexicalBlock(scope: !2927, file: !22, line: 1340, column: 9)
!2945 = !DILocation(line: 1340, column: 20, scope: !2944)
!2946 = !DILocation(line: 1340, column: 20, scope: !2944, atomGroup: 6, atomRank: 2)
!2947 = !DILocation(line: 1340, column: 9, scope: !2944, atomGroup: 6, atomRank: 1)
!2948 = !DILocation(line: 1343, column: 8, scope: !2927)
!2949 = !DILocation(line: 1343, column: 17, scope: !2927, atomGroup: 8, atomRank: 1)
!2950 = !DILocation(line: 1344, column: 16, scope: !2951, atomGroup: 9, atomRank: 2)
!2951 = distinct !DILexicalBlock(scope: !2927, file: !22, line: 1344, column: 9)
!2952 = !DILocation(line: 1344, column: 16, scope: !2951, atomGroup: 9, atomRank: 1)
!2953 = !DILocation(line: 1345, column: 12, scope: !2954)
!2954 = distinct !DILexicalBlock(scope: !2951, file: !22, line: 1344, column: 26)
!2955 = !DILocation(line: 1345, column: 24, scope: !2954, atomGroup: 10, atomRank: 1)
!2956 = !DILocation(line: 1349, column: 16, scope: !2957)
!2957 = distinct !DILexicalBlock(scope: !2958, file: !22, line: 1348, column: 16)
!2958 = distinct !DILexicalBlock(scope: !2954, file: !22, line: 1346, column: 13)
!2959 = !DILocation(line: 1349, column: 29, scope: !2957, atomGroup: 13, atomRank: 1)
!2960 = !DILocation(line: 1353, column: 1, scope: !2927, atomGroup: 15, atomRank: 1)
!2961 = distinct !DISubprogram(name: "EftRibbon_SetTexFrame", scope: !22, file: !22, line: 1356, type: !2962, scopeLine: 1356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2964, keyInstructions: true)
!2962 = !DISubroutineType(types: !2963)
!2963 = !{!74, !1958, !74, !224, !74, !74}
!2964 = !{!2965, !2966, !2967, !2968, !2969, !2970}
!2965 = !DILocalVariable(name: "task", arg: 1, scope: !2961, file: !22, line: 1356, type: !1958)
!2966 = !DILocalVariable(name: "slot", arg: 2, scope: !2961, file: !22, line: 1356, type: !74)
!2967 = !DILocalVariable(name: "uv", arg: 3, scope: !2961, file: !22, line: 1356, type: !224)
!2968 = !DILocalVariable(name: "a", arg: 4, scope: !2961, file: !22, line: 1356, type: !74)
!2969 = !DILocalVariable(name: "b", arg: 5, scope: !2961, file: !22, line: 1356, type: !74)
!2970 = !DILocalVariable(name: "w", scope: !2961, file: !22, line: 1357, type: !220)
!2971 = !DILocation(line: 0, scope: !2961)
!2972 = !DILocation(line: 1359, column: 14, scope: !2973, atomGroup: 1, atomRank: 2)
!2973 = distinct !DILexicalBlock(scope: !2961, file: !22, line: 1359, column: 9)
!2974 = !DILocation(line: 1359, column: 14, scope: !2973, atomGroup: 1, atomRank: 1)
!2975 = !DILocation(line: 1362, column: 19, scope: !2976)
!2976 = distinct !DILexicalBlock(scope: !2961, file: !22, line: 1362, column: 9)
!2977 = !DILocation(line: 1362, column: 11, scope: !2976)
!2978 = !DILocation(line: 1362, column: 26, scope: !2976, atomGroup: 3, atomRank: 2)
!2979 = !DILocation(line: 1362, column: 9, scope: !2976, atomGroup: 3, atomRank: 1)
!2980 = !DILocation(line: 1365, column: 15, scope: !2961)
!2981 = !DILocation(line: 1365, column: 15, scope: !2961, atomGroup: 5, atomRank: 2)
!2982 = !DILocation(line: 1366, column: 14, scope: !2983)
!2983 = distinct !DILexicalBlock(scope: !2961, file: !22, line: 1366, column: 9)
!2984 = !DILocation(line: 1366, column: 20, scope: !2983)
!2985 = !DILocation(line: 1366, column: 20, scope: !2983, atomGroup: 6, atomRank: 2)
!2986 = !DILocation(line: 1366, column: 9, scope: !2983, atomGroup: 6, atomRank: 1)
!2987 = !DILocation(line: 1369, column: 221, scope: !2961)
!2988 = !DILocation(line: 0, scope: !519, inlinedAt: !2989)
!2989 = distinct !DILocation(line: 1369, column: 5, scope: !2961)
!2990 = !DILocation(line: 90, column: 11, scope: !519, inlinedAt: !2989)
!2991 = !DILocation(line: 90, column: 6, scope: !519, inlinedAt: !2989)
!2992 = !DILocation(line: 90, column: 31, scope: !519, inlinedAt: !2989)
!2993 = !DILocation(line: 90, column: 31, scope: !519, inlinedAt: !2989, atomGroup: 1, atomRank: 1)
!2994 = !DILocation(line: 91, column: 5, scope: !519, inlinedAt: !2989)
!2995 = !DILocation(line: 91, column: 31, scope: !519, inlinedAt: !2989)
!2996 = !DILocation(line: 91, column: 31, scope: !519, inlinedAt: !2989, atomGroup: 2, atomRank: 1)
!2997 = !DILocation(line: 92, column: 12, scope: !519, inlinedAt: !2989)
!2998 = !DILocation(line: 92, column: 20, scope: !519, inlinedAt: !2989, atomGroup: 3, atomRank: 1)
!2999 = !DILocation(line: 1370, column: 5, scope: !2961, atomGroup: 8, atomRank: 1)
!3000 = !DILocation(line: 1371, column: 1, scope: !2961, atomGroup: 9, atomRank: 1)
!3001 = distinct !DISubprogram(name: "EftRibbon_SetUnkD8", scope: !22, file: !22, line: 1374, type: !2851, scopeLine: 1374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3002, keyInstructions: true)
!3002 = !{!3003, !3004, !3005}
!3003 = !DILocalVariable(name: "task", arg: 1, scope: !3001, file: !22, line: 1374, type: !1958)
!3004 = !DILocalVariable(name: "value", arg: 2, scope: !3001, file: !22, line: 1374, type: !74)
!3005 = !DILocalVariable(name: "w", scope: !3001, file: !22, line: 1375, type: !220)
!3006 = !DILocation(line: 0, scope: !3001)
!3007 = !DILocation(line: 1377, column: 14, scope: !3008, atomGroup: 1, atomRank: 2)
!3008 = distinct !DILexicalBlock(scope: !3001, file: !22, line: 1377, column: 9)
!3009 = !DILocation(line: 1377, column: 14, scope: !3008, atomGroup: 1, atomRank: 1)
!3010 = !DILocation(line: 1380, column: 19, scope: !3011)
!3011 = distinct !DILexicalBlock(scope: !3001, file: !22, line: 1380, column: 9)
!3012 = !DILocation(line: 1380, column: 11, scope: !3011)
!3013 = !DILocation(line: 1380, column: 26, scope: !3011, atomGroup: 3, atomRank: 2)
!3014 = !DILocation(line: 1380, column: 9, scope: !3011, atomGroup: 3, atomRank: 1)
!3015 = !DILocation(line: 1383, column: 15, scope: !3001)
!3016 = !DILocation(line: 1383, column: 15, scope: !3001, atomGroup: 5, atomRank: 2)
!3017 = !DILocation(line: 1384, column: 14, scope: !3018)
!3018 = distinct !DILexicalBlock(scope: !3001, file: !22, line: 1384, column: 9)
!3019 = !DILocation(line: 1384, column: 20, scope: !3018)
!3020 = !DILocation(line: 1384, column: 20, scope: !3018, atomGroup: 6, atomRank: 2)
!3021 = !DILocation(line: 1384, column: 9, scope: !3018, atomGroup: 6, atomRank: 1)
!3022 = !DILocation(line: 1387, column: 8, scope: !3001)
!3023 = !DILocation(line: 1387, column: 14, scope: !3001, atomGroup: 8, atomRank: 1)
!3024 = !DILocation(line: 1388, column: 5, scope: !3001, atomGroup: 9, atomRank: 1)
!3025 = !DILocation(line: 1389, column: 1, scope: !3001, atomGroup: 10, atomRank: 1)
!3026 = distinct !DISubprogram(name: "EftRibbon_SetType", scope: !22, file: !22, line: 1392, type: !2851, scopeLine: 1392, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3027, keyInstructions: true)
!3027 = !{!3028, !3029, !3030}
!3028 = !DILocalVariable(name: "task", arg: 1, scope: !3026, file: !22, line: 1392, type: !1958)
!3029 = !DILocalVariable(name: "type", arg: 2, scope: !3026, file: !22, line: 1392, type: !74)
!3030 = !DILocalVariable(name: "w", scope: !3026, file: !22, line: 1393, type: !220)
!3031 = !DILocation(line: 0, scope: !3026)
!3032 = !DILocation(line: 1395, column: 14, scope: !3033, atomGroup: 1, atomRank: 2)
!3033 = distinct !DILexicalBlock(scope: !3026, file: !22, line: 1395, column: 9)
!3034 = !DILocation(line: 1395, column: 14, scope: !3033, atomGroup: 1, atomRank: 1)
!3035 = !DILocation(line: 1398, column: 19, scope: !3036)
!3036 = distinct !DILexicalBlock(scope: !3026, file: !22, line: 1398, column: 9)
!3037 = !DILocation(line: 1398, column: 11, scope: !3036)
!3038 = !DILocation(line: 1398, column: 26, scope: !3036, atomGroup: 3, atomRank: 2)
!3039 = !DILocation(line: 1398, column: 9, scope: !3036, atomGroup: 3, atomRank: 1)
!3040 = !DILocation(line: 1401, column: 15, scope: !3026)
!3041 = !DILocation(line: 1401, column: 15, scope: !3026, atomGroup: 5, atomRank: 2)
!3042 = !DILocation(line: 1402, column: 14, scope: !3043)
!3043 = distinct !DILexicalBlock(scope: !3026, file: !22, line: 1402, column: 9)
!3044 = !DILocation(line: 1402, column: 20, scope: !3043)
!3045 = !DILocation(line: 1402, column: 20, scope: !3043, atomGroup: 6, atomRank: 2)
!3046 = !DILocation(line: 1402, column: 9, scope: !3043, atomGroup: 6, atomRank: 1)
!3047 = !DILocation(line: 1405, column: 12, scope: !3026)
!3048 = !DILocation(line: 1405, column: 17, scope: !3026, atomGroup: 8, atomRank: 1)
!3049 = !DILocation(line: 1406, column: 5, scope: !3026, atomGroup: 9, atomRank: 1)
!3050 = !DILocation(line: 1407, column: 1, scope: !3026, atomGroup: 10, atomRank: 1)
!3051 = distinct !DISubprogram(name: "EftZapMgr_Init", scope: !22, file: !22, line: 1412, type: !2032, scopeLine: 1412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3052, keyInstructions: true)
!3052 = !{!3053, !3054, !3056}
!3053 = !DILocalVariable(name: "task", arg: 1, scope: !3051, file: !22, line: 1412, type: !1958)
!3054 = !DILocalVariable(name: "__r2l8", scope: !3055, file: !22, line: 1413, type: !5)
!3055 = distinct !DILexicalBlock(scope: !3051, file: !22, line: 1413, column: 19)
!3056 = !DILocalVariable(name: "__r2l9", scope: !3055, file: !22, line: 1413, type: !74)
!3057 = !DILocation(line: 0, scope: !3051)
!3058 = !DILocation(line: 0, scope: !3055)
!3059 = !DILocation(line: 1413, column: 86, scope: !3055, atomGroup: 3, atomRank: 2)
!3060 = !DILocation(line: 1413, column: 109, scope: !3055, atomGroup: 1, atomRank: 2)
!3061 = !DILocation(line: 1413, column: 18, scope: !3051, atomGroup: 1, atomRank: 2)
!3062 = !DILocation(line: 1413, column: 16, scope: !3051, atomGroup: 1, atomRank: 1)
!3063 = !DILocation(line: 1414, column: 5, scope: !3051)
!3064 = !DILocation(line: 1415, column: 25, scope: !3051, atomGroup: 4, atomRank: 3)
!3065 = !DILocation(line: 1415, column: 25, scope: !3051, atomGroup: 4, atomRank: 2)
!3066 = !DILocation(line: 1415, column: 5, scope: !3051)
!3067 = !DILocation(line: 1415, column: 23, scope: !3051, atomGroup: 4, atomRank: 1)
!3068 = !DILocation(line: 1416, column: 24, scope: !3051)
!3069 = !DILocation(line: 1416, column: 36, scope: !3051)
!3070 = !DILocation(line: 1416, column: 23, scope: !3051)
!3071 = !DILocation(line: 1416, column: 5, scope: !3051)
!3072 = !DILocation(line: 1417, column: 1, scope: !3051, atomGroup: 5, atomRank: 1)
!3073 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !22, file: !22, line: 616, type: !2577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3074 = distinct !DISubprogram(name: "EftZapMgr_Update", scope: !22, file: !22, line: 1420, type: !2032, scopeLine: 1420, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3075, keyInstructions: true)
!3075 = !{!3076}
!3076 = !DILocalVariable(name: "task", arg: 1, scope: !3074, file: !22, line: 1420, type: !1958)
!3077 = !DILocation(line: 0, scope: !3074)
!3078 = !DILocation(line: 1421, column: 1, scope: !3074, atomGroup: 1, atomRank: 1)
!3079 = distinct !DISubprogram(name: "EftZapMgr_Draw", scope: !22, file: !22, line: 1424, type: !2032, scopeLine: 1424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3080, keyInstructions: true)
!3080 = !{!3081}
!3081 = !DILocalVariable(name: "task", arg: 1, scope: !3079, file: !22, line: 1424, type: !1958)
!3082 = !DILocation(line: 0, scope: !3079)
!3083 = !DILocation(line: 1425, column: 1, scope: !3079, atomGroup: 1, atomRank: 1)
!3084 = distinct !DISubprogram(name: "EftZapMgr_Reset", scope: !22, file: !22, line: 1428, type: !2032, scopeLine: 1428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3085, keyInstructions: true)
!3085 = !{!3086}
!3086 = !DILocalVariable(name: "task", arg: 1, scope: !3084, file: !22, line: 1428, type: !1958)
!3087 = !DILocation(line: 0, scope: !3084)
!3088 = !DILocation(line: 1429, column: 1, scope: !3084, atomGroup: 1, atomRank: 1)
!3089 = distinct !DISubprogram(name: "EftZapMgr_Term", scope: !22, file: !22, line: 1432, type: !2032, scopeLine: 1432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3090, keyInstructions: true)
!3090 = !{!3091, !3092, !3166}
!3091 = !DILocalVariable(name: "task", arg: 1, scope: !3089, file: !22, line: 1432, type: !1958)
!3092 = !DILocalVariable(name: "__r2l10", scope: !3093, file: !22, line: 1433, type: !3094)
!3093 = distinct !DILexicalBlock(scope: !3089, file: !22, line: 1433, column: 6)
!3094 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3095, size: 32)
!3095 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapPool", file: !58, line: 417, baseType: !3096)
!3096 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapPool", file: !58, line: 409, size: 62848, elements: !3097)
!3097 = !{!3098, !3099, !3100, !3156, !3160, !3161, !3162}
!3098 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !3096, file: !58, line: 410, baseType: !215, size: 32)
!3099 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !3096, file: !58, line: 411, baseType: !393, size: 96, offset: 32)
!3100 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !3096, file: !58, line: 412, baseType: !3101, size: 48640, offset: 128)
!3101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3102, size: 48640, elements: !3154)
!3102 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapStrand", file: !58, line: 345, baseType: !3103)
!3103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapStrand", file: !58, line: 305, size: 2432, elements: !3104)
!3104 = !{!3105, !3106, !3107, !3108, !3109, !3110, !3111, !3112, !3113, !3114, !3115, !3116, !3118, !3119, !3120, !3121, !3122, !3123, !3124, !3125, !3126, !3127, !3128, !3129, !3130, !3131, !3132, !3133, !3134, !3135, !3136, !3137, !3138, !3149, !3150, !3152, !3153}
!3105 = !DIDerivedType(tag: DW_TAG_member, name: "color0", scope: !3103, file: !58, line: 306, baseType: !62, size: 128, align: 128)
!3106 = !DIDerivedType(tag: DW_TAG_member, name: "colorStep", scope: !3103, file: !58, line: 307, baseType: !62, size: 128, align: 128, offset: 128)
!3107 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !3103, file: !58, line: 308, baseType: !62, size: 128, align: 128, offset: 256)
!3108 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !3103, file: !58, line: 309, baseType: !62, size: 128, align: 128, offset: 384)
!3109 = !DIDerivedType(tag: DW_TAG_member, name: "axisN", scope: !3103, file: !58, line: 310, baseType: !62, size: 128, align: 128, offset: 512)
!3110 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !3103, file: !58, line: 311, baseType: !26, size: 512, offset: 640)
!3111 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !3103, file: !58, line: 312, baseType: !46, size: 32, offset: 1152)
!3112 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !3103, file: !58, line: 313, baseType: !46, size: 32, offset: 1184)
!3113 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !3103, file: !58, line: 314, baseType: !46, size: 32, offset: 1216)
!3114 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !3103, file: !58, line: 315, baseType: !46, size: 32, offset: 1248)
!3115 = !DIDerivedType(tag: DW_TAG_member, name: "rise", scope: !3103, file: !58, line: 316, baseType: !46, size: 32, offset: 1280)
!3116 = !DIDerivedType(tag: DW_TAG_member, name: "widthStep", scope: !3103, file: !58, line: 317, baseType: !3117, size: 64, offset: 1312)
!3117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 64, elements: !123)
!3118 = !DIDerivedType(tag: DW_TAG_member, name: "spinStep", scope: !3103, file: !58, line: 318, baseType: !3117, size: 64, offset: 1376)
!3119 = !DIDerivedType(tag: DW_TAG_member, name: "radiusStep", scope: !3103, file: !58, line: 319, baseType: !3117, size: 64, offset: 1440)
!3120 = !DIDerivedType(tag: DW_TAG_member, name: "riseStep", scope: !3103, file: !58, line: 320, baseType: !3117, size: 64, offset: 1504)
!3121 = !DIDerivedType(tag: DW_TAG_member, name: "tint", scope: !3103, file: !58, line: 321, baseType: !85, size: 96, offset: 1568)
!3122 = !DIDerivedType(tag: DW_TAG_member, name: "tintStep", scope: !3103, file: !58, line: 322, baseType: !85, size: 96, offset: 1664)
!3123 = !DIDerivedType(tag: DW_TAG_member, name: "tintFrame", scope: !3103, file: !58, line: 323, baseType: !46, size: 32, offset: 1760)
!3124 = !DIDerivedType(tag: DW_TAG_member, name: "tintTime", scope: !3103, file: !58, line: 324, baseType: !46, size: 32, offset: 1792)
!3125 = !DIDerivedType(tag: DW_TAG_member, name: "colorFrame", scope: !3103, file: !58, line: 325, baseType: !46, size: 32, offset: 1824)
!3126 = !DIDerivedType(tag: DW_TAG_member, name: "colorTime", scope: !3103, file: !58, line: 326, baseType: !46, size: 32, offset: 1856)
!3127 = !DIDerivedType(tag: DW_TAG_member, name: "colorStart", scope: !3103, file: !58, line: 327, baseType: !46, size: 32, offset: 1888)
!3128 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !3103, file: !58, line: 328, baseType: !46, size: 32, offset: 1920)
!3129 = !DIDerivedType(tag: DW_TAG_member, name: "tilt", scope: !3103, file: !58, line: 329, baseType: !46, size: 32, offset: 1952)
!3130 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInTime", scope: !3103, file: !58, line: 330, baseType: !46, size: 32, offset: 1984)
!3131 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutTime", scope: !3103, file: !58, line: 331, baseType: !46, size: 32, offset: 2016)
!3132 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLeft", scope: !3103, file: !58, line: 332, baseType: !46, size: 32, offset: 2048)
!3133 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !3103, file: !58, line: 333, baseType: !46, size: 32, offset: 2080)
!3134 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3103, file: !58, line: 334, baseType: !46, size: 32, offset: 2112)
!3135 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !3103, file: !58, line: 335, baseType: !46, size: 32, offset: 2144)
!3136 = !DIDerivedType(tag: DW_TAG_member, name: "numPts", scope: !3103, file: !58, line: 336, baseType: !74, size: 32, offset: 2176)
!3137 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3103, file: !58, line: 337, baseType: !74, size: 32, offset: 2208)
!3138 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !3103, file: !58, line: 340, baseType: !3139, size: 32, offset: 2240)
!3139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3140, size: 32)
!3140 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapPt", file: !58, line: 302, baseType: !3141)
!3141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapPt", file: !58, line: 296, size: 384, elements: !3142)
!3142 = !{!3143, !3144, !3145, !3146, !3148}
!3143 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3141, file: !58, line: 297, baseType: !62, size: 128, align: 128)
!3144 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !3141, file: !58, line: 298, baseType: !152, size: 128, offset: 128)
!3145 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3141, file: !58, line: 299, baseType: !74, size: 32, offset: 256)
!3146 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3141, file: !58, line: 300, baseType: !3147, size: 32, offset: 288)
!3147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3141, size: 32)
!3148 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !3141, file: !58, line: 301, baseType: !3147, size: 32, offset: 320)
!3149 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !3103, file: !58, line: 341, baseType: !3139, size: 32, offset: 2272)
!3150 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3103, file: !58, line: 342, baseType: !3151, size: 32, offset: 2304)
!3151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3103, size: 32)
!3152 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !3103, file: !58, line: 343, baseType: !3151, size: 32, offset: 2336)
!3153 = !DIDerivedType(tag: DW_TAG_member, name: "unk128", scope: !3103, file: !58, line: 344, baseType: !159, size: 64, offset: 2368)
!3154 = !{!3155}
!3155 = !DISubrange(count: 20)
!3156 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !3096, file: !58, line: 413, baseType: !3157, size: 13440, offset: 48768)
!3157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 13440, elements: !3158)
!3158 = !{!3159}
!3159 = !DISubrange(count: 1680)
!3160 = !DIDerivedType(tag: DW_TAG_member, name: "identity", scope: !3096, file: !58, line: 414, baseType: !26, size: 512, offset: 62208)
!3161 = !DIDerivedType(tag: DW_TAG_member, name: "nextLine", scope: !3096, file: !58, line: 415, baseType: !36, size: 8, offset: 62720)
!3162 = !DIDerivedType(tag: DW_TAG_member, name: "unk1EA1", scope: !3096, file: !58, line: 416, baseType: !3163, size: 120, offset: 62728)
!3163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 120, elements: !3164)
!3164 = !{!3165}
!3165 = !DISubrange(count: 15)
!3166 = !DILocalVariable(name: "__r2l11", scope: !3093, file: !22, line: 1433, type: !74)
!3167 = !DILocation(line: 0, scope: !3089)
!3168 = !DILocation(line: 1433, column: 31, scope: !3093, atomGroup: 1, atomRank: 2)
!3169 = !DILocation(line: 0, scope: !3093)
!3170 = !DILocation(line: 1433, column: 67, scope: !3093, atomGroup: 2, atomRank: 2)
!3171 = !DILocation(line: 1433, column: 112, scope: !3093)
!3172 = !DILocation(line: 1433, column: 90, scope: !3093)
!3173 = !DILocation(line: 1434, column: 16, scope: !3089, atomGroup: 3, atomRank: 1)
!3174 = !DILocation(line: 1435, column: 1, scope: !3089, atomGroup: 4, atomRank: 1)
!3175 = distinct !DISubprogram(name: "EftZap_Init", scope: !22, file: !22, line: 1445, type: !3176, scopeLine: 1445, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3256, keyInstructions: true)
!3176 = !DISubroutineType(types: !3177)
!3177 = !{null, !1958, !3178}
!3178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3179, size: 64)
!3179 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapInit", file: !58, line: 293, baseType: !3180)
!3180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapInit", file: !58, line: 280, size: 640, elements: !3181)
!3181 = !{!3182, !3224, !3240, !3247, !3248, !3249, !3250, !3251, !3252, !3253, !3254, !3255}
!3182 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !3180, file: !58, line: 281, baseType: !3183, size: 32)
!3183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3184, size: 32)
!3184 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapDef", file: !58, line: 263, baseType: !3185)
!3185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapDef", file: !58, line: 222, size: 1472, elements: !3186)
!3186 = !{!3187, !3188, !3189, !3190, !3191, !3192, !3193, !3194, !3195, !3196, !3197, !3198, !3199, !3200, !3201, !3202, !3203, !3204, !3205, !3206, !3207, !3208, !3209, !3210, !3211, !3212, !3213, !3214, !3215, !3216, !3217, !3218, !3219, !3220, !3221, !3222, !3223}
!3187 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMin", scope: !3185, file: !58, line: 223, baseType: !46, size: 32)
!3188 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !3185, file: !58, line: 224, baseType: !46, size: 32, offset: 32)
!3189 = !DIDerivedType(tag: DW_TAG_member, name: "delayMin", scope: !3185, file: !58, line: 225, baseType: !46, size: 32, offset: 64)
!3190 = !DIDerivedType(tag: DW_TAG_member, name: "delayRange", scope: !3185, file: !58, line: 226, baseType: !46, size: 32, offset: 96)
!3191 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !3185, file: !58, line: 227, baseType: !46, size: 32, offset: 128)
!3192 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !3185, file: !58, line: 228, baseType: !46, size: 32, offset: 160)
!3193 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !3185, file: !58, line: 229, baseType: !46, size: 32, offset: 192)
!3194 = !DIDerivedType(tag: DW_TAG_member, name: "widthKey", scope: !3185, file: !58, line: 230, baseType: !85, size: 96, offset: 224)
!3195 = !DIDerivedType(tag: DW_TAG_member, name: "widthKeyRange", scope: !3185, file: !58, line: 231, baseType: !85, size: 96, offset: 320)
!3196 = !DIDerivedType(tag: DW_TAG_member, name: "radiusKey", scope: !3185, file: !58, line: 232, baseType: !85, size: 96, offset: 416)
!3197 = !DIDerivedType(tag: DW_TAG_member, name: "radiusKeyRange", scope: !3185, file: !58, line: 233, baseType: !85, size: 96, offset: 512)
!3198 = !DIDerivedType(tag: DW_TAG_member, name: "riseKey", scope: !3185, file: !58, line: 234, baseType: !85, size: 96, offset: 608)
!3199 = !DIDerivedType(tag: DW_TAG_member, name: "riseKeyRange", scope: !3185, file: !58, line: 235, baseType: !85, size: 96, offset: 704)
!3200 = !DIDerivedType(tag: DW_TAG_member, name: "spinKey", scope: !3185, file: !58, line: 236, baseType: !85, size: 96, offset: 800)
!3201 = !DIDerivedType(tag: DW_TAG_member, name: "spinKeyRange", scope: !3185, file: !58, line: 237, baseType: !85, size: 96, offset: 896)
!3202 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !3185, file: !58, line: 238, baseType: !46, size: 32, offset: 992)
!3203 = !DIDerivedType(tag: DW_TAG_member, name: "angleRange", scope: !3185, file: !58, line: 239, baseType: !46, size: 32, offset: 1024)
!3204 = !DIDerivedType(tag: DW_TAG_member, name: "dirOfs", scope: !3185, file: !58, line: 240, baseType: !3117, size: 64, offset: 1056)
!3205 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !3185, file: !58, line: 241, baseType: !46, size: 32, offset: 1120)
!3206 = !DIDerivedType(tag: DW_TAG_member, name: "tiltMin", scope: !3185, file: !58, line: 242, baseType: !46, size: 32, offset: 1152)
!3207 = !DIDerivedType(tag: DW_TAG_member, name: "tiltMax", scope: !3185, file: !58, line: 243, baseType: !46, size: 32, offset: 1184)
!3208 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !3185, file: !58, line: 244, baseType: !46, size: 32, offset: 1216)
!3209 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !3185, file: !58, line: 245, baseType: !46, size: 32, offset: 1248)
!3210 = !DIDerivedType(tag: DW_TAG_member, name: "ptsMin", scope: !3185, file: !58, line: 246, baseType: !74, size: 32, offset: 1280)
!3211 = !DIDerivedType(tag: DW_TAG_member, name: "ptsRange", scope: !3185, file: !58, line: 247, baseType: !74, size: 32, offset: 1312)
!3212 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !3185, file: !58, line: 248, baseType: !36, size: 8, offset: 1344)
!3213 = !DIDerivedType(tag: DW_TAG_member, name: "facing", scope: !3185, file: !58, line: 249, baseType: !36, size: 8, offset: 1352)
!3214 = !DIDerivedType(tag: DW_TAG_member, name: "modeColor", scope: !3185, file: !58, line: 251, baseType: !36, size: 8, offset: 1360)
!3215 = !DIDerivedType(tag: DW_TAG_member, name: "modeRise", scope: !3185, file: !58, line: 252, baseType: !36, size: 8, offset: 1368)
!3216 = !DIDerivedType(tag: DW_TAG_member, name: "modeWidth", scope: !3185, file: !58, line: 253, baseType: !36, size: 8, offset: 1376)
!3217 = !DIDerivedType(tag: DW_TAG_member, name: "modeRadius", scope: !3185, file: !58, line: 254, baseType: !36, size: 8, offset: 1384)
!3218 = !DIDerivedType(tag: DW_TAG_member, name: "modeSpin", scope: !3185, file: !58, line: 255, baseType: !36, size: 8, offset: 1392)
!3219 = !DIDerivedType(tag: DW_TAG_member, name: "modeReverse", scope: !3185, file: !58, line: 256, baseType: !36, size: 8, offset: 1400)
!3220 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !3185, file: !58, line: 257, baseType: !36, size: 8, offset: 1408)
!3221 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3185, file: !58, line: 258, baseType: !36, size: 8, offset: 1416)
!3222 = !DIDerivedType(tag: DW_TAG_member, name: "unkB2", scope: !3185, file: !58, line: 259, baseType: !122, size: 16, offset: 1424)
!3223 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3185, file: !58, line: 260, baseType: !74, size: 32, offset: 1440)
!3224 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !3180, file: !58, line: 282, baseType: !3225, size: 32, offset: 32)
!3225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3226, size: 32)
!3226 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapKeyTbl", file: !58, line: 277, baseType: !3227)
!3227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapKeyTbl", file: !58, line: 266, size: 2432, elements: !3228)
!3228 = !{!3229, !3231, !3232, !3233, !3234, !3235, !3236, !3237, !3238, !3239}
!3229 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !3227, file: !58, line: 267, baseType: !3230, size: 384, align: 128)
!3230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 384, align: 128, elements: !86)
!3231 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !3227, file: !58, line: 268, baseType: !3230, size: 384, align: 128, offset: 384)
!3232 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !3227, file: !58, line: 269, baseType: !3230, size: 384, align: 128, offset: 768)
!3233 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !3227, file: !58, line: 270, baseType: !3230, size: 384, align: 128, offset: 1152)
!3234 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !3227, file: !58, line: 271, baseType: !373, size: 192, offset: 1536)
!3235 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !3227, file: !58, line: 272, baseType: !373, size: 192, offset: 1728)
!3236 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !3227, file: !58, line: 273, baseType: !373, size: 192, offset: 1920)
!3237 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !3227, file: !58, line: 274, baseType: !85, size: 96, offset: 2112)
!3238 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !3227, file: !58, line: 275, baseType: !85, size: 96, offset: 2208)
!3239 = !DIDerivedType(tag: DW_TAG_member, name: "j", scope: !3227, file: !58, line: 276, baseType: !85, size: 96, offset: 2304)
!3240 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3180, file: !58, line: 283, baseType: !3241, size: 32, offset: 64)
!3241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3242, size: 32)
!3242 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcTex", file: !58, line: 50, baseType: !3243)
!3243 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcTex", file: !58, line: 47, size: 128, elements: !3244)
!3244 = !{!3245, !3246}
!3245 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !3243, file: !58, line: 48, baseType: !3, size: 64)
!3246 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !3243, file: !58, line: 49, baseType: !3, size: 64, offset: 64)
!3247 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !3180, file: !58, line: 284, baseType: !74, size: 32, offset: 96)
!3248 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3180, file: !58, line: 285, baseType: !62, size: 128, align: 128, offset: 128)
!3249 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3180, file: !58, line: 286, baseType: !62, size: 128, align: 128, offset: 256)
!3250 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3180, file: !58, line: 287, baseType: !46, size: 32, offset: 384)
!3251 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3180, file: !58, line: 288, baseType: !46, size: 32, offset: 416)
!3252 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !3180, file: !58, line: 289, baseType: !74, size: 32, offset: 448)
!3253 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3180, file: !58, line: 290, baseType: !74, size: 32, offset: 480)
!3254 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !3180, file: !58, line: 291, baseType: !36, size: 8, offset: 512)
!3255 = !DIDerivedType(tag: DW_TAG_member, name: "pad41", scope: !3180, file: !58, line: 292, baseType: !3163, size: 120, offset: 520)
!3256 = !{!3257, !3258, !3259}
!3257 = !DILocalVariable(name: "task", arg: 1, scope: !3175, file: !22, line: 1445, type: !1958)
!3258 = !DILocalVariable(name: "arg", arg: 2, scope: !3175, file: !22, line: 1445, type: !3178)
!3259 = !DILocalVariable(name: "w", scope: !3175, file: !22, line: 1446, type: !3260)
!3260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3261, size: 32)
!3261 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapWork", file: !58, line: 392, baseType: !3262)
!3262 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapWork", file: !58, line: 359, size: 3200, elements: !3263)
!3263 = !{!3264, !3268, !3269, !3270, !3271, !3272, !3273, !3274, !3275, !3276, !3277, !3278, !3284, !3285, !3286, !3292, !3293, !3294, !3295, !3296, !3297, !3298, !3299, !3300, !3301, !3302, !3303, !3305, !3306, !3308, !3309}
!3264 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3262, file: !58, line: 360, baseType: !3265, size: 384)
!3265 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 384, elements: !3266)
!3266 = !{!3267}
!3267 = !DISubrange(count: 48)
!3268 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !3262, file: !58, line: 361, baseType: !3179, size: 640, offset: 384)
!3269 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !3262, file: !58, line: 362, baseType: !62, size: 128, align: 128, offset: 1024)
!3270 = !DIDerivedType(tag: DW_TAG_member, name: "curA", scope: !3262, file: !58, line: 363, baseType: !62, size: 128, align: 128, offset: 1152)
!3271 = !DIDerivedType(tag: DW_TAG_member, name: "dA", scope: !3262, file: !58, line: 365, baseType: !62, size: 128, align: 128, offset: 1280)
!3272 = !DIDerivedType(tag: DW_TAG_member, name: "curB", scope: !3262, file: !58, line: 366, baseType: !62, size: 128, align: 128, offset: 1408)
!3273 = !DIDerivedType(tag: DW_TAG_member, name: "dB", scope: !3262, file: !58, line: 367, baseType: !62, size: 128, align: 128, offset: 1536)
!3274 = !DIDerivedType(tag: DW_TAG_member, name: "curC", scope: !3262, file: !58, line: 368, baseType: !62, size: 128, align: 128, offset: 1664)
!3275 = !DIDerivedType(tag: DW_TAG_member, name: "dC", scope: !3262, file: !58, line: 369, baseType: !62, size: 128, align: 128, offset: 1792)
!3276 = !DIDerivedType(tag: DW_TAG_member, name: "curD", scope: !3262, file: !58, line: 370, baseType: !62, size: 128, align: 128, offset: 1920)
!3277 = !DIDerivedType(tag: DW_TAG_member, name: "dD", scope: !3262, file: !58, line: 371, baseType: !62, size: 128, align: 128, offset: 2048)
!3278 = !DIDerivedType(tag: DW_TAG_member, name: "tintR", scope: !3262, file: !58, line: 372, baseType: !3279, size: 128, offset: 2176)
!3279 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapAnim2", file: !58, line: 351, baseType: !3280)
!3280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapAnim2", file: !58, line: 348, size: 128, elements: !3281)
!3281 = !{!3282, !3283}
!3282 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !3280, file: !58, line: 349, baseType: !3117, size: 64)
!3283 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !3280, file: !58, line: 350, baseType: !3117, size: 64, offset: 64)
!3284 = !DIDerivedType(tag: DW_TAG_member, name: "tintG", scope: !3262, file: !58, line: 373, baseType: !3279, size: 128, offset: 2304)
!3285 = !DIDerivedType(tag: DW_TAG_member, name: "tintB", scope: !3262, file: !58, line: 374, baseType: !3279, size: 128, offset: 2432)
!3286 = !DIDerivedType(tag: DW_TAG_member, name: "tintTime", scope: !3262, file: !58, line: 375, baseType: !3287, size: 64, offset: 2560)
!3287 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZapAnim1", file: !58, line: 356, baseType: !3288)
!3288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZapAnim1", file: !58, line: 353, size: 64, elements: !3289)
!3289 = !{!3290, !3291}
!3290 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !3288, file: !58, line: 354, baseType: !46, size: 32)
!3291 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !3288, file: !58, line: 355, baseType: !46, size: 32, offset: 32)
!3292 = !DIDerivedType(tag: DW_TAG_member, name: "colorStart", scope: !3262, file: !58, line: 376, baseType: !3287, size: 64, offset: 2624)
!3293 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !3262, file: !58, line: 377, baseType: !3287, size: 64, offset: 2688)
!3294 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !3262, file: !58, line: 378, baseType: !46, size: 32, offset: 2752)
!3295 = !DIDerivedType(tag: DW_TAG_member, name: "keySplit", scope: !3262, file: !58, line: 379, baseType: !46, size: 32, offset: 2784)
!3296 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !3262, file: !58, line: 380, baseType: !46, size: 32, offset: 2816)
!3297 = !DIDerivedType(tag: DW_TAG_member, name: "holdTime", scope: !3262, file: !58, line: 381, baseType: !46, size: 32, offset: 2848)
!3298 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFrame", scope: !3262, file: !58, line: 382, baseType: !46, size: 32, offset: 2880)
!3299 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !3262, file: !58, line: 383, baseType: !46, size: 32, offset: 2912)
!3300 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !3262, file: !58, line: 384, baseType: !46, size: 32, offset: 2944)
!3301 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3262, file: !58, line: 385, baseType: !46, size: 32, offset: 2976)
!3302 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !3262, file: !58, line: 386, baseType: !36, size: 8, offset: 3008)
!3303 = !DIDerivedType(tag: DW_TAG_member, name: "unk179", scope: !3262, file: !58, line: 387, baseType: !3304, size: 24, offset: 3016)
!3304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 24, elements: !86)
!3305 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3262, file: !58, line: 388, baseType: !74, size: 32, offset: 3040)
!3306 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !3262, file: !58, line: 389, baseType: !3307, size: 32, offset: 3072)
!3307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3102, size: 32)
!3308 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !3262, file: !58, line: 390, baseType: !3307, size: 32, offset: 3104)
!3309 = !DIDerivedType(tag: DW_TAG_member, name: "unk188", scope: !3262, file: !58, line: 391, baseType: !159, size: 64, offset: 3136)
!3310 = !DILocation(line: 0, scope: !3175)
!3311 = !DILocation(line: 1446, column: 43, scope: !3175)
!3312 = !DILocation(line: 1446, column: 43, scope: !3175, atomGroup: 1, atomRank: 2)
!3313 = !DILocation(line: 1448, column: 12, scope: !3175)
!3314 = !DILocation(line: 1448, column: 5, scope: !3175)
!3315 = !DILocation(line: 1449, column: 8, scope: !3175)
!3316 = !DILocation(line: 1449, column: 14, scope: !3175, atomGroup: 2, atomRank: 1)
!3317 = !DILocation(line: 1450, column: 16, scope: !3318)
!3318 = distinct !DILexicalBlock(scope: !3175, file: !22, line: 1450, column: 9)
!3319 = !DILocation(line: 1450, column: 21, scope: !3318)
!3320 = !DILocation(line: 1450, column: 27, scope: !3318)
!3321 = !DILocation(line: 1450, column: 27, scope: !3318, atomGroup: 3, atomRank: 2)
!3322 = !DILocation(line: 1450, column: 27, scope: !3318, atomGroup: 3, atomRank: 1)
!3323 = !DILocation(line: 1451, column: 9, scope: !3324)
!3324 = distinct !DILexicalBlock(scope: !3318, file: !22, line: 1450, column: 35)
!3325 = !DILocation(line: 1452, column: 12, scope: !3324)
!3326 = !DILocation(line: 1452, column: 18, scope: !3324)
!3327 = !DILocation(line: 1452, column: 18, scope: !3324, atomGroup: 4, atomRank: 2)
!3328 = !DILocation(line: 1452, column: 18, scope: !3324, atomGroup: 4, atomRank: 1)
!3329 = !DILocation(line: 1453, column: 5, scope: !3324)
!3330 = !DILocation(line: 1454, column: 9, scope: !3331)
!3331 = distinct !DILexicalBlock(scope: !3318, file: !22, line: 1453, column: 12)
!3332 = !DILocation(line: 1456, column: 16, scope: !3333)
!3333 = distinct !DILexicalBlock(scope: !3175, file: !22, line: 1456, column: 9)
!3334 = !DILocation(line: 1456, column: 21, scope: !3333, atomGroup: 5, atomRank: 2)
!3335 = !DILocation(line: 1456, column: 21, scope: !3333, atomGroup: 5, atomRank: 1)
!3336 = !DILocation(line: 1457, column: 31, scope: !3337, atomGroup: 6, atomRank: 2)
!3337 = distinct !DILexicalBlock(scope: !3333, file: !22, line: 1456, column: 31)
!3338 = !DILocation(line: 1457, column: 12, scope: !3337)
!3339 = !DILocation(line: 1457, column: 17, scope: !3337, atomGroup: 6, atomRank: 1)
!3340 = !DILocation(line: 1461, column: 14, scope: !3175)
!3341 = !DILocation(line: 1458, column: 5, scope: !3337)
!3342 = !DILocation(line: 1459, column: 12, scope: !3343)
!3343 = distinct !DILexicalBlock(scope: !3333, file: !22, line: 1458, column: 12)
!3344 = !DILocation(line: 1459, column: 18, scope: !3343)
!3345 = !DILocation(line: 1459, column: 18, scope: !3343, atomGroup: 7, atomRank: 2)
!3346 = !DILocation(line: 1461, column: 8, scope: !3175)
!3347 = !DILocation(line: 1461, column: 14, scope: !3175, atomGroup: 8, atomRank: 2)
!3348 = !DILocation(line: 1461, column: 14, scope: !3175, atomGroup: 8, atomRank: 1)
!3349 = !DILocation(line: 1462, column: 33, scope: !3175)
!3350 = !DILocation(line: 1462, column: 26, scope: !3175)
!3351 = !DILocation(line: 1462, column: 45, scope: !3175)
!3352 = !DILocation(line: 1462, column: 5, scope: !3175)
!3353 = !DILocation(line: 1463, column: 1, scope: !3175, atomGroup: 9, atomRank: 1)
!3354 = distinct !DISubprogram(name: "EftZap_InitKeys", scope: !22, file: !22, line: 1751, type: !2032, scopeLine: 1751, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3355, keyInstructions: true)
!3355 = !{!3356, !3357, !3358, !3359, !3360}
!3356 = !DILocalVariable(name: "task", arg: 1, scope: !3354, file: !22, line: 1751, type: !1958)
!3357 = !DILocalVariable(name: "w", scope: !3354, file: !22, line: 1752, type: !3260)
!3358 = !DILocalVariable(name: "k", scope: !3354, file: !22, line: 1753, type: !3225)
!3359 = !DILocalVariable(name: "def", scope: !3354, file: !22, line: 1754, type: !3183)
!3360 = !DILocalVariable(name: "n", scope: !3354, file: !22, line: 1755, type: !74)
!3361 = !DILocation(line: 0, scope: !3354)
!3362 = !DILocation(line: 1752, column: 43, scope: !3354)
!3363 = !DILocation(line: 1752, column: 43, scope: !3354, atomGroup: 1, atomRank: 2)
!3364 = !DILocation(line: 1753, column: 46, scope: !3354)
!3365 = !DILocation(line: 1753, column: 46, scope: !3354, atomGroup: 2, atomRank: 2)
!3366 = !DILocation(line: 1757, column: 12, scope: !3367)
!3367 = distinct !DILexicalBlock(scope: !3354, file: !22, line: 1757, column: 9)
!3368 = !DILocation(line: 1757, column: 18, scope: !3367, atomGroup: 5, atomRank: 2)
!3369 = !DILocation(line: 1757, column: 18, scope: !3367, atomGroup: 5, atomRank: 1)
!3370 = !DILocation(line: 1762, column: 12, scope: !3371)
!3371 = distinct !DILexicalBlock(scope: !3354, file: !22, line: 1762, column: 9)
!3372 = !DILocation(line: 1753, column: 42, scope: !3354)
!3373 = !DILocation(line: 1754, column: 45, scope: !3354, atomGroup: 3, atomRank: 2)
!3374 = !DILocation(line: 1759, column: 27, scope: !3375)
!3375 = distinct !DILexicalBlock(scope: !3367, file: !22, line: 1757, column: 29)
!3376 = !DILocation(line: 1759, column: 35, scope: !3375, atomGroup: 7, atomRank: 2)
!3377 = !DILocation(line: 1759, column: 12, scope: !3375)
!3378 = !DILocation(line: 1759, column: 20, scope: !3375, atomGroup: 7, atomRank: 1)
!3379 = !DILocation(line: 1760, column: 41, scope: !3375)
!3380 = !DILocation(line: 1760, column: 34, scope: !3375, atomGroup: 8, atomRank: 2)
!3381 = !DILocation(line: 1760, column: 12, scope: !3375)
!3382 = !DILocation(line: 1760, column: 21, scope: !3375, atomGroup: 8, atomRank: 1)
!3383 = !DILocation(line: 1761, column: 5, scope: !3375)
!3384 = !DILocation(line: 1762, column: 21, scope: !3371, atomGroup: 9, atomRank: 2)
!3385 = !DILocation(line: 1762, column: 21, scope: !3371, atomGroup: 9, atomRank: 1)
!3386 = !DILocation(line: 1763, column: 18, scope: !3387)
!3387 = distinct !DILexicalBlock(scope: !3388, file: !22, line: 1763, column: 13)
!3388 = distinct !DILexicalBlock(scope: !3371, file: !22, line: 1762, column: 34)
!3389 = !DILocation(line: 1763, column: 24, scope: !3387)
!3390 = !DILocation(line: 1763, column: 24, scope: !3387, atomGroup: 10, atomRank: 2)
!3391 = !DILocation(line: 1763, column: 13, scope: !3387, atomGroup: 10, atomRank: 1)
!3392 = !DILocation(line: 1764, column: 22, scope: !3393, atomGroup: 11, atomRank: 2)
!3393 = distinct !DILexicalBlock(scope: !3387, file: !22, line: 1763, column: 36)
!3394 = !DILocation(line: 1764, column: 22, scope: !3393, atomGroup: 11, atomRank: 1)
!3395 = !DILocation(line: 1768, column: 11, scope: !3396, atomGroup: 347, atomRank: 1)
!3396 = distinct !DILexicalBlock(scope: !3354, file: !22, line: 1768, column: 9)
!3397 = !DILocation(line: 1768, column: 11, scope: !3396, atomGroup: 13, atomRank: 1)
!3398 = !DILocation(line: 1769, column: 193, scope: !3399)
!3399 = distinct !DILexicalBlock(scope: !3396, file: !22, line: 1768, column: 17)
!3400 = !DILocation(line: 1769, column: 163, scope: !3399)
!3401 = !DILocation(line: 1769, column: 226, scope: !3399)
!3402 = !DILocation(line: 1769, column: 199, scope: !3399)
!3403 = !DILocation(line: 1769, column: 271, scope: !3399)
!3404 = !DILocation(line: 1769, column: 264, scope: !3399)
!3405 = !DILocation(line: 1769, column: 237, scope: !3399)
!3406 = !DILocation(line: 1769, column: 9, scope: !3399)
!3407 = !DILocation(line: 1770, column: 193, scope: !3399)
!3408 = !DILocation(line: 1770, column: 163, scope: !3399)
!3409 = !DILocation(line: 1770, column: 229, scope: !3399)
!3410 = !DILocation(line: 1770, column: 226, scope: !3399)
!3411 = !DILocation(line: 1770, column: 199, scope: !3399)
!3412 = !DILocation(line: 1770, column: 264, scope: !3399)
!3413 = !DILocation(line: 1770, column: 237, scope: !3399)
!3414 = !DILocation(line: 1770, column: 9, scope: !3399)
!3415 = !DILocation(line: 1771, column: 193, scope: !3399)
!3416 = !DILocation(line: 1771, column: 163, scope: !3399)
!3417 = !DILocation(line: 1771, column: 229, scope: !3399)
!3418 = !DILocation(line: 1771, column: 226, scope: !3399)
!3419 = !DILocation(line: 1771, column: 199, scope: !3399)
!3420 = !DILocation(line: 1771, column: 264, scope: !3399)
!3421 = !DILocation(line: 1771, column: 237, scope: !3399)
!3422 = !DILocation(line: 1771, column: 9, scope: !3399)
!3423 = !DILocation(line: 1772, column: 193, scope: !3399)
!3424 = !DILocation(line: 1772, column: 163, scope: !3399)
!3425 = !DILocation(line: 1772, column: 229, scope: !3399)
!3426 = !DILocation(line: 1772, column: 226, scope: !3399)
!3427 = !DILocation(line: 1772, column: 199, scope: !3399)
!3428 = !DILocation(line: 1772, column: 264, scope: !3399)
!3429 = !DILocation(line: 1772, column: 237, scope: !3399)
!3430 = !DILocation(line: 1772, column: 9, scope: !3399)
!3431 = !DILocation(line: 1773, column: 32, scope: !3399)
!3432 = !DILocation(line: 1773, column: 29, scope: !3399)
!3433 = !DILocation(line: 1773, column: 42, scope: !3399)
!3434 = !DILocation(line: 1773, column: 40, scope: !3399, atomGroup: 14, atomRank: 2)
!3435 = !DILocation(line: 1773, column: 18, scope: !3399)
!3436 = !DILocation(line: 1773, column: 27, scope: !3399, atomGroup: 14, atomRank: 1)
!3437 = !DILocation(line: 1774, column: 29, scope: !3399)
!3438 = !DILocation(line: 1774, column: 42, scope: !3399)
!3439 = !DILocation(line: 1774, column: 40, scope: !3399, atomGroup: 15, atomRank: 2)
!3440 = !DILocation(line: 1774, column: 9, scope: !3399)
!3441 = !DILocation(line: 1774, column: 27, scope: !3399, atomGroup: 15, atomRank: 1)
!3442 = !DILocation(line: 1775, column: 32, scope: !3399)
!3443 = !DILocation(line: 1775, column: 29, scope: !3399)
!3444 = !DILocation(line: 1775, column: 42, scope: !3399)
!3445 = !DILocation(line: 1775, column: 40, scope: !3399, atomGroup: 16, atomRank: 2)
!3446 = !DILocation(line: 1775, column: 18, scope: !3399)
!3447 = !DILocation(line: 1775, column: 27, scope: !3399, atomGroup: 16, atomRank: 1)
!3448 = !DILocation(line: 1776, column: 29, scope: !3399)
!3449 = !DILocation(line: 1776, column: 42, scope: !3399)
!3450 = !DILocation(line: 1776, column: 40, scope: !3399, atomGroup: 17, atomRank: 2)
!3451 = !DILocation(line: 1776, column: 9, scope: !3399)
!3452 = !DILocation(line: 1776, column: 27, scope: !3399, atomGroup: 17, atomRank: 1)
!3453 = !DILocation(line: 1777, column: 32, scope: !3399)
!3454 = !DILocation(line: 1777, column: 29, scope: !3399)
!3455 = !DILocation(line: 1777, column: 42, scope: !3399)
!3456 = !DILocation(line: 1777, column: 40, scope: !3399, atomGroup: 18, atomRank: 2)
!3457 = !DILocation(line: 1777, column: 18, scope: !3399)
!3458 = !DILocation(line: 1777, column: 27, scope: !3399, atomGroup: 18, atomRank: 1)
!3459 = !DILocation(line: 1778, column: 29, scope: !3399)
!3460 = !DILocation(line: 1778, column: 42, scope: !3399)
!3461 = !DILocation(line: 1778, column: 40, scope: !3399, atomGroup: 19, atomRank: 2)
!3462 = !DILocation(line: 1778, column: 9, scope: !3399)
!3463 = !DILocation(line: 1778, column: 27, scope: !3399, atomGroup: 19, atomRank: 1)
!3464 = !DILocation(line: 1779, column: 32, scope: !3399)
!3465 = !DILocation(line: 1779, column: 29, scope: !3399)
!3466 = !DILocation(line: 1779, column: 39, scope: !3399)
!3467 = !DILocation(line: 1779, column: 37, scope: !3399, atomGroup: 20, atomRank: 2)
!3468 = !DILocation(line: 1779, column: 21, scope: !3399)
!3469 = !DILocation(line: 1779, column: 27, scope: !3399, atomGroup: 20, atomRank: 1)
!3470 = !DILocation(line: 1780, column: 34, scope: !3399)
!3471 = !DILocation(line: 1780, column: 31, scope: !3399)
!3472 = !DILocation(line: 1780, column: 41, scope: !3399)
!3473 = !DILocation(line: 1780, column: 39, scope: !3399, atomGroup: 21, atomRank: 2)
!3474 = !DILocation(line: 1780, column: 23, scope: !3399)
!3475 = !DILocation(line: 1780, column: 29, scope: !3399, atomGroup: 21, atomRank: 1)
!3476 = !DILocation(line: 1781, column: 32, scope: !3399)
!3477 = !DILocation(line: 1781, column: 29, scope: !3399)
!3478 = !DILocation(line: 1781, column: 39, scope: !3399)
!3479 = !DILocation(line: 1781, column: 37, scope: !3399, atomGroup: 22, atomRank: 2)
!3480 = !DILocation(line: 1781, column: 21, scope: !3399)
!3481 = !DILocation(line: 1781, column: 27, scope: !3399, atomGroup: 22, atomRank: 1)
!3482 = !DILocation(line: 1782, column: 5, scope: !3399)
!3483 = !DILocation(line: 1783, column: 1, scope: !3354, atomGroup: 23, atomRank: 1)
!3484 = !DISubprogram(name: "EftZap_LoadKey", scope: !22, file: !22, line: 633, type: !3485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3485 = !DISubroutineType(types: !3486)
!3486 = !{null, !3487, !74}
!3487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3261, size: 64)
!3488 = !DISubprogram(name: "EftZap_SetTexPair", scope: !22, file: !22, line: 635, type: !3489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3489 = !DISubroutineType(types: !3490)
!3490 = !{null, !3487, !3491, !74, !74}
!3491 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3242, size: 64)
!3492 = distinct !DISubprogram(name: "EftZap_Update", scope: !22, file: !22, line: 1466, type: !2032, scopeLine: 1466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3493, keyInstructions: true)
!3493 = !{!3494, !3495, !3496, !3497, !3499, !3500, !3501, !3506}
!3494 = !DILocalVariable(name: "task", arg: 1, scope: !3492, file: !22, line: 1466, type: !1958)
!3495 = !DILocalVariable(name: "one", scope: !3492, file: !22, line: 1467, type: !46)
!3496 = !DILocalVariable(name: "w", scope: !3492, file: !22, line: 1468, type: !3260)
!3497 = !DILocalVariable(name: "arg", scope: !3492, file: !22, line: 1469, type: !3498)
!3498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3179, size: 32)
!3499 = !DILocalVariable(name: "def", scope: !3492, file: !22, line: 1470, type: !3183)
!3500 = !DILocalVariable(name: "i", scope: !3492, file: !22, line: 1471, type: !74)
!3501 = !DILocalVariable(name: "t", scope: !3502, file: !22, line: 1478, type: !46)
!3502 = distinct !DILexicalBlock(scope: !3503, file: !22, line: 1477, column: 60)
!3503 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1477, column: 13)
!3504 = distinct !DILexicalBlock(scope: !3505, file: !22, line: 1473, column: 61)
!3505 = distinct !DILexicalBlock(scope: !3492, file: !22, line: 1473, column: 9)
!3506 = !DILocalVariable(name: "ofs", scope: !3507, file: !22, line: 1493, type: !62)
!3507 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1492, column: 9)
!3508 = distinct !DIAssignID()
!3509 = !DILocation(line: 0, scope: !3507)
!3510 = !DILocation(line: 0, scope: !3492)
!3511 = !DILocation(line: 1468, column: 43, scope: !3492)
!3512 = !DILocation(line: 1468, column: 43, scope: !3492, atomGroup: 2, atomRank: 2)
!3513 = !DILocation(line: 1469, column: 43, scope: !3492, atomGroup: 3, atomRank: 2)
!3514 = !DILocation(line: 1470, column: 43, scope: !3492, atomGroup: 4, atomRank: 2)
!3515 = !DILocation(line: 1473, column: 40, scope: !3505)
!3516 = !DILocation(line: 1473, column: 54, scope: !3505)
!3517 = !DILocation(line: 1473, column: 47, scope: !3505)
!3518 = !DILocation(line: 1473, column: 10, scope: !3505)
!3519 = !DILocation(line: 1473, column: 10, scope: !3505, atomGroup: 5, atomRank: 2)
!3520 = !DILocation(line: 1473, column: 9, scope: !3505, atomGroup: 5, atomRank: 1)
!3521 = !DILocation(line: 1474, column: 16, scope: !3522)
!3522 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1474, column: 13)
!3523 = !DILocation(line: 1474, column: 23, scope: !3522, atomGroup: 6, atomRank: 2)
!3524 = !DILocation(line: 1474, column: 23, scope: !3522, atomGroup: 6, atomRank: 1)
!3525 = !DILocation(line: 1475, column: 23, scope: !3526, atomGroup: 7, atomRank: 2)
!3526 = distinct !DILexicalBlock(scope: !3522, file: !22, line: 1474, column: 33)
!3527 = !DILocation(line: 1475, column: 23, scope: !3526, atomGroup: 7, atomRank: 1)
!3528 = !DILocation(line: 1476, column: 9, scope: !3526)
!3529 = !DILocation(line: 1477, column: 17, scope: !3503)
!3530 = !DILocation(line: 1477, column: 34, scope: !3503, atomGroup: 8, atomRank: 1)
!3531 = !DILocation(line: 1478, column: 24, scope: !3502)
!3532 = !DILocation(line: 0, scope: !3502)
!3533 = !DILocation(line: 1486, column: 26, scope: !3502, atomGroup: 15, atomRank: 2)
!3534 = !DILocation(line: 1486, column: 26, scope: !3502, atomGroup: 15, atomRank: 1)
!3535 = !DILocation(line: 1487, column: 30, scope: !3536, atomGroup: 16, atomRank: 2)
!3536 = distinct !DILexicalBlock(scope: !3502, file: !22, line: 1487, column: 17)
!3537 = !DILocation(line: 1487, column: 30, scope: !3536, atomGroup: 16, atomRank: 1)
!3538 = !DILocation(line: 1488, column: 26, scope: !3539, atomGroup: 17, atomRank: 2)
!3539 = distinct !DILexicalBlock(scope: !3536, file: !22, line: 1487, column: 40)
!3540 = !DILocation(line: 1489, column: 26, scope: !3539, atomGroup: 18, atomRank: 2)
!3541 = !DILocation(line: 1489, column: 26, scope: !3539, atomGroup: 18, atomRank: 1)
!3542 = !DILocation(line: 1490, column: 13, scope: !3539)
!3543 = !DILocation(line: 1493, column: 13, scope: !3507)
!3544 = !DILocation(line: 1493, column: 22, scope: !3507, atomGroup: 19, atomRank: 1)
!3545 = distinct !DIAssignID()
!3546 = !DILocation(line: 1495, column: 17, scope: !3507)
!3547 = !DILocation(line: 1495, column: 19, scope: !3507, atomGroup: 20, atomRank: 1)
!3548 = distinct !DIAssignID()
!3549 = !DILocation(line: 1496, column: 237, scope: !3507)
!3550 = !DILocation(line: 1496, column: 205, scope: !3507)
!3551 = !DILocation(line: 1496, column: 249, scope: !3507)
!3552 = !DILocation(line: 1496, column: 13, scope: !3507)
!3553 = !DILocation(line: 1497, column: 197, scope: !3507)
!3554 = !DILocation(line: 1497, column: 167, scope: !3507)
!3555 = !DILocation(line: 1497, column: 239, scope: !3507)
!3556 = !DILocation(line: 1497, column: 207, scope: !3507)
!3557 = !DILocation(line: 1497, column: 13, scope: !3507)
!3558 = !DILocation(line: 1498, column: 9, scope: !3504)
!3559 = !DILocation(line: 1499, column: 16, scope: !3560)
!3560 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1499, column: 13)
!3561 = !DILocation(line: 1499, column: 22, scope: !3560)
!3562 = !DILocation(line: 1499, column: 22, scope: !3560, atomGroup: 21, atomRank: 2)
!3563 = !DILocation(line: 1499, column: 22, scope: !3560, atomGroup: 21, atomRank: 1)
!3564 = !DILocation(line: 1500, column: 13, scope: !3565)
!3565 = distinct !DILexicalBlock(scope: !3560, file: !22, line: 1499, column: 33)
!3566 = !DILocation(line: 1502, column: 18, scope: !3567)
!3567 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1502, column: 13)
!3568 = !DILocation(line: 1501, column: 9, scope: !3565)
!3569 = !DILocation(line: 1502, column: 24, scope: !3567)
!3570 = !DILocation(line: 1502, column: 24, scope: !3567, atomGroup: 22, atomRank: 2)
!3571 = !DILocation(line: 1502, column: 13, scope: !3567, atomGroup: 22, atomRank: 1)
!3572 = !DILocation(line: 1503, column: 25, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3574, file: !22, line: 1503, column: 17)
!3574 = distinct !DILexicalBlock(scope: !3567, file: !22, line: 1502, column: 36)
!3575 = !DILocation(line: 1503, column: 17, scope: !3573)
!3576 = !DILocation(line: 1503, column: 38, scope: !3573)
!3577 = !DILocation(line: 1503, column: 43, scope: !3573)
!3578 = !DILocation(line: 1503, column: 33, scope: !3573)
!3579 = !DILocation(line: 1503, column: 31, scope: !3573)
!3580 = !DILocation(line: 1503, column: 52, scope: !3573, atomGroup: 23, atomRank: 2)
!3581 = !DILocation(line: 1503, column: 52, scope: !3573, atomGroup: 23, atomRank: 1)
!3582 = !DILocation(line: 1504, column: 43, scope: !3583)
!3583 = distinct !DILexicalBlock(scope: !3584, file: !22, line: 1504, column: 17)
!3584 = distinct !DILexicalBlock(scope: !3573, file: !22, line: 1503, column: 58)
!3585 = !DILocation(line: 1504, column: 31, scope: !3583, atomGroup: 361, atomRank: 1)
!3586 = !DILocation(line: 1504, column: 17, scope: !3584, atomGroup: 362, atomRank: 1)
!3587 = !DILocalVariable(name: "w", arg: 1, scope: !3588, file: !22, line: 1831, type: !3487)
!3588 = distinct !DISubprogram(name: "EftZap_SpawnLine", scope: !22, file: !22, line: 1831, type: !3589, scopeLine: 1831, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3591, keyInstructions: true)
!3589 = !DISubroutineType(types: !3590)
!3590 = !{null, !3487}
!3591 = !{!3587, !3592, !3593}
!3592 = !DILocalVariable(name: "line", scope: !3588, file: !22, line: 1832, type: !3307)
!3593 = !DILocalVariable(name: "i", scope: !3588, file: !22, line: 1833, type: !36)
!3594 = !DILocation(line: 0, scope: !3588, inlinedAt: !3595)
!3595 = distinct !DILocation(line: 1505, column: 21, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3583, file: !22, line: 1504, column: 55)
!3597 = !DILocation(line: 1835, column: 9, scope: !3598, inlinedAt: !3595)
!3598 = distinct !DILexicalBlock(scope: !3588, file: !22, line: 1835, column: 9)
!3599 = !DILocation(line: 1835, column: 21, scope: !3598, inlinedAt: !3595)
!3600 = !DILocation(line: 1835, column: 30, scope: !3598, inlinedAt: !3595, atomGroup: 1, atomRank: 2)
!3601 = !DILocation(line: 1835, column: 30, scope: !3598, inlinedAt: !3595, atomGroup: 1, atomRank: 1)
!3602 = !DILocation(line: 1836, column: 30, scope: !3603, inlinedAt: !3595, atomGroup: 2, atomRank: 1)
!3603 = distinct !DILexicalBlock(scope: !3598, file: !22, line: 1835, column: 37)
!3604 = !DILocation(line: 1838, column: 9, scope: !3588, inlinedAt: !3595)
!3605 = !DILocation(line: 1838, column: 21, scope: !3588, inlinedAt: !3595, atomGroup: 3, atomRank: 2)
!3606 = !DILocation(line: 1837, column: 5, scope: !3603, inlinedAt: !3595)
!3607 = !DILocation(line: 1839, column: 5, scope: !3588, inlinedAt: !3595)
!3608 = !DILocation(line: 1840, column: 17, scope: !3609, inlinedAt: !3595, atomGroup: 4, atomRank: 2)
!3609 = distinct !DILexicalBlock(scope: !3588, file: !22, line: 1839, column: 8)
!3610 = !DILocation(line: 1841, column: 10, scope: !3609, inlinedAt: !3595, atomGroup: 5, atomRank: 2)
!3611 = !DILocation(line: 1842, column: 15, scope: !3612, inlinedAt: !3595, atomGroup: 6, atomRank: 2)
!3612 = distinct !DILexicalBlock(scope: !3609, file: !22, line: 1842, column: 13)
!3613 = !DILocation(line: 1842, column: 15, scope: !3612, inlinedAt: !3595, atomGroup: 6, atomRank: 1)
!3614 = !DILocation(line: 1845, column: 19, scope: !3615, inlinedAt: !3595)
!3615 = distinct !DILexicalBlock(scope: !3609, file: !22, line: 1845, column: 13)
!3616 = !DILocation(line: 1845, column: 25, scope: !3615, inlinedAt: !3595, atomGroup: 8, atomRank: 2)
!3617 = !DILocation(line: 1845, column: 25, scope: !3615, inlinedAt: !3595, atomGroup: 8, atomRank: 1)
!3618 = !DILocation(line: 1846, column: 33, scope: !3619, inlinedAt: !3595)
!3619 = distinct !DILexicalBlock(scope: !3620, file: !22, line: 1846, column: 17)
!3620 = distinct !DILexicalBlock(scope: !3615, file: !22, line: 1845, column: 31)
!3621 = !DILocation(line: 1846, column: 17, scope: !3619, inlinedAt: !3595)
!3622 = !DILocation(line: 1846, column: 17, scope: !3619, inlinedAt: !3595, atomGroup: 9, atomRank: 2)
!3623 = !DILocation(line: 1846, column: 17, scope: !3619, inlinedAt: !3595, atomGroup: 9, atomRank: 1)
!3624 = !DILocation(line: 1847, column: 29, scope: !3625, inlinedAt: !3595)
!3625 = distinct !DILexicalBlock(scope: !3619, file: !22, line: 1846, column: 43)
!3626 = !DILocation(line: 1847, column: 29, scope: !3625, inlinedAt: !3595, atomGroup: 10, atomRank: 2)
!3627 = !DILocation(line: 1847, column: 29, scope: !3625, inlinedAt: !3595, atomGroup: 10, atomRank: 1)
!3628 = !DILocation(line: 1848, column: 24, scope: !3629, inlinedAt: !3595)
!3629 = distinct !DILexicalBlock(scope: !3625, file: !22, line: 1848, column: 21)
!3630 = !DILocation(line: 1848, column: 29, scope: !3629, inlinedAt: !3595, atomGroup: 11, atomRank: 2)
!3631 = !DILocation(line: 1848, column: 29, scope: !3629, inlinedAt: !3595, atomGroup: 11, atomRank: 1)
!3632 = !DILocation(line: 1849, column: 29, scope: !3633, inlinedAt: !3595, atomGroup: 12, atomRank: 1)
!3633 = distinct !DILexicalBlock(scope: !3629, file: !22, line: 1848, column: 35)
!3634 = !DILocation(line: 1851, column: 17, scope: !3633, inlinedAt: !3595)
!3635 = !DILocation(line: 1852, column: 37, scope: !3636, inlinedAt: !3595, atomGroup: 14, atomRank: 2)
!3636 = distinct !DILexicalBlock(scope: !3629, file: !22, line: 1851, column: 24)
!3637 = !DILocation(line: 1852, column: 27, scope: !3636, inlinedAt: !3595)
!3638 = !DILocation(line: 1852, column: 32, scope: !3636, inlinedAt: !3595, atomGroup: 14, atomRank: 1)
!3639 = !DILocation(line: 1853, column: 30, scope: !3636, inlinedAt: !3595)
!3640 = !DILocation(line: 1853, column: 35, scope: !3636, inlinedAt: !3595, atomGroup: 15, atomRank: 1)
!3641 = !DILocation(line: 0, scope: !3629, inlinedAt: !3595)
!3642 = !DILocation(line: 1856, column: 17, scope: !3625, inlinedAt: !3595)
!3643 = !DILocation(line: 1856, column: 29, scope: !3625, inlinedAt: !3595)
!3644 = !DILocation(line: 1856, column: 38, scope: !3625, inlinedAt: !3595, atomGroup: 17, atomRank: 1)
!3645 = !DILocation(line: 1857, column: 13, scope: !3625, inlinedAt: !3595)
!3646 = !DILocation(line: 1860, column: 16, scope: !3588, inlinedAt: !3595, atomGroup: 19, atomRank: 1)
!3647 = !DILocation(line: 1860, column: 5, scope: !3609, inlinedAt: !3595, atomGroup: 20, atomRank: 1)
!3648 = distinct !{!3648, !3607, !3649}
!3649 = !DILocation(line: 1860, column: 39, scope: !3588, inlinedAt: !3595)
!3650 = !DILocation(line: 1504, column: 51, scope: !3583, atomGroup: 27, atomRank: 2)
!3651 = !DILocation(line: 1504, column: 38, scope: !3583)
!3652 = !DILocation(line: 1504, column: 33, scope: !3583)
!3653 = !DILocation(line: 1504, column: 31, scope: !3583, atomGroup: 25, atomRank: 1)
!3654 = !DILocation(line: 1504, column: 17, scope: !3584, atomGroup: 26, atomRank: 1)
!3655 = distinct !{!3655, !3656, !3657}
!3656 = !DILocation(line: 1504, column: 17, scope: !3584)
!3657 = !DILocation(line: 1506, column: 17, scope: !3584)
!3658 = !DILocation(line: 1509, column: 28, scope: !3504)
!3659 = !DILocation(line: 1509, column: 9, scope: !3504)
!3660 = !DILocation(line: 1510, column: 18, scope: !3661)
!3661 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1510, column: 13)
!3662 = !DILocation(line: 1510, column: 24, scope: !3661)
!3663 = !DILocation(line: 1510, column: 24, scope: !3661, atomGroup: 29, atomRank: 2)
!3664 = !DILocation(line: 1510, column: 13, scope: !3661, atomGroup: 29, atomRank: 1)
!3665 = !DILocation(line: 1511, column: 16, scope: !3666)
!3666 = distinct !DILexicalBlock(scope: !3661, file: !22, line: 1510, column: 36)
!3667 = !DILocation(line: 1511, column: 21, scope: !3666)
!3668 = !DILocation(line: 1511, column: 21, scope: !3666, atomGroup: 30, atomRank: 2)
!3669 = !DILocation(line: 1511, column: 21, scope: !3666, atomGroup: 30, atomRank: 1)
!3670 = !DILocation(line: 1512, column: 25, scope: !3671, atomGroup: 31, atomRank: 2)
!3671 = distinct !DILexicalBlock(scope: !3666, file: !22, line: 1512, column: 17)
!3672 = !DILocation(line: 1512, column: 25, scope: !3671, atomGroup: 31, atomRank: 1)
!3673 = !DILocation(line: 1513, column: 24, scope: !3674)
!3674 = distinct !DILexicalBlock(scope: !3675, file: !22, line: 1513, column: 21)
!3675 = distinct !DILexicalBlock(scope: !3671, file: !22, line: 1512, column: 35)
!3676 = !DILocation(line: 1513, column: 34, scope: !3674, atomGroup: 32, atomRank: 2)
!3677 = !DILocation(line: 1513, column: 34, scope: !3674, atomGroup: 32, atomRank: 1)
!3678 = !DILocation(line: 1514, column: 30, scope: !3679, atomGroup: 33, atomRank: 2)
!3679 = distinct !DILexicalBlock(scope: !3674, file: !22, line: 1513, column: 44)
!3680 = !DILocation(line: 1515, column: 17, scope: !3679)
!3681 = !DILocation(line: 1516, column: 30, scope: !3682)
!3682 = distinct !DILexicalBlock(scope: !3683, file: !22, line: 1516, column: 25)
!3683 = distinct !DILexicalBlock(scope: !3674, file: !22, line: 1515, column: 24)
!3684 = !DILocation(line: 1516, column: 36, scope: !3682, atomGroup: 34, atomRank: 1)
!3685 = !DILocation(line: 1519, column: 30, scope: !3683, atomGroup: 36, atomRank: 2)
!3686 = !DILocation(line: 0, scope: !3674)
!3687 = !DILocation(line: 1523, column: 22, scope: !3688)
!3688 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1523, column: 13)
!3689 = !DILocation(line: 1523, column: 16, scope: !3688)
!3690 = !DILocation(line: 1523, column: 22, scope: !3688, atomGroup: 37, atomRank: 2)
!3691 = !DILocation(line: 1523, column: 22, scope: !3688, atomGroup: 37, atomRank: 1)
!3692 = !DILocation(line: 1524, column: 16, scope: !3693)
!3693 = distinct !DILexicalBlock(scope: !3688, file: !22, line: 1523, column: 33)
!3694 = !DILocation(line: 1524, column: 25, scope: !3693)
!3695 = !DILocation(line: 1524, column: 25, scope: !3693, atomGroup: 38, atomRank: 2)
!3696 = !DILocation(line: 1524, column: 25, scope: !3693, atomGroup: 38, atomRank: 1)
!3697 = !DILocation(line: 1525, column: 29, scope: !3698, atomGroup: 39, atomRank: 2)
!3698 = distinct !DILexicalBlock(scope: !3693, file: !22, line: 1525, column: 17)
!3699 = !DILocation(line: 1525, column: 29, scope: !3698, atomGroup: 39, atomRank: 1)
!3700 = !DILocation(line: 1526, column: 26, scope: !3701, atomGroup: 40, atomRank: 2)
!3701 = distinct !DILexicalBlock(scope: !3698, file: !22, line: 1525, column: 39)
!3702 = !DILocation(line: 1526, column: 26, scope: !3701, atomGroup: 40, atomRank: 1)
!3703 = !DILocation(line: 1527, column: 32, scope: !3704)
!3704 = distinct !DILexicalBlock(scope: !3701, file: !22, line: 1527, column: 21)
!3705 = !DILocation(line: 1527, column: 32, scope: !3704, atomGroup: 41, atomRank: 2)
!3706 = !DILocation(line: 1527, column: 21, scope: !3704, atomGroup: 41, atomRank: 1)
!3707 = !DILocation(line: 1528, column: 30, scope: !3708, atomGroup: 42, atomRank: 2)
!3708 = distinct !DILexicalBlock(scope: !3704, file: !22, line: 1527, column: 44)
!3709 = !DILocation(line: 1528, column: 30, scope: !3708, atomGroup: 42, atomRank: 1)
!3710 = !DILocation(line: 1529, column: 17, scope: !3708)
!3711 = !DILocation(line: 1532, column: 16, scope: !3712)
!3712 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1532, column: 13)
!3713 = !DILocation(line: 1532, column: 21, scope: !3712, atomGroup: 43, atomRank: 2)
!3714 = !DILocation(line: 1532, column: 21, scope: !3712, atomGroup: 43, atomRank: 1)
!3715 = !DILocation(line: 1534, column: 26, scope: !3716, atomGroup: 45, atomRank: 2)
!3716 = distinct !DILexicalBlock(scope: !3717, file: !22, line: 1533, column: 37)
!3717 = distinct !DILexicalBlock(scope: !3718, file: !22, line: 1533, column: 17)
!3718 = distinct !DILexicalBlock(scope: !3712, file: !22, line: 1532, column: 27)
!3719 = !DILocation(line: 1535, column: 26, scope: !3716, atomGroup: 46, atomRank: 2)
!3720 = !DILocation(line: 1535, column: 26, scope: !3716, atomGroup: 46, atomRank: 1)
!3721 = !DILocation(line: 1536, column: 13, scope: !3716)
!3722 = !DILocation(line: 1538, column: 17, scope: !3723)
!3723 = distinct !DILexicalBlock(scope: !3504, file: !22, line: 1538, column: 13)
!3724 = !DILocation(line: 1538, column: 34, scope: !3723, atomGroup: 47, atomRank: 1)
!3725 = !DILocation(line: 1539, column: 13, scope: !3726)
!3726 = distinct !DILexicalBlock(scope: !3723, file: !22, line: 1538, column: 59)
!3727 = !DILocation(line: 1540, column: 9, scope: !3726)
!3728 = !DILocation(line: 1541, column: 12, scope: !3504)
!3729 = !DILocation(line: 1541, column: 18, scope: !3504)
!3730 = !DILocation(line: 1541, column: 18, scope: !3504, atomGroup: 49, atomRank: 2)
!3731 = !DILocation(line: 1541, column: 18, scope: !3504, atomGroup: 49, atomRank: 1)
!3732 = !DILocation(line: 1542, column: 5, scope: !3504)
!3733 = !DILocation(line: 1543, column: 12, scope: !3734)
!3734 = distinct !DILexicalBlock(scope: !3492, file: !22, line: 1543, column: 9)
!3735 = !DILocation(line: 1543, column: 18, scope: !3734)
!3736 = !DILocation(line: 1543, column: 18, scope: !3734, atomGroup: 50, atomRank: 2)
!3737 = !DILocation(line: 1543, column: 18, scope: !3734, atomGroup: 50, atomRank: 1)
!3738 = !DILocation(line: 1544, column: 9, scope: !3739)
!3739 = distinct !DILexicalBlock(scope: !3734, file: !22, line: 1543, column: 29)
!3740 = !DILocation(line: 1545, column: 16, scope: !3741)
!3741 = distinct !DILexicalBlock(scope: !3739, file: !22, line: 1545, column: 13)
!3742 = !DILocation(line: 1545, column: 28, scope: !3741)
!3743 = !DILocation(line: 1545, column: 22, scope: !3741, atomGroup: 51, atomRank: 2)
!3744 = !DILocation(line: 1545, column: 22, scope: !3741, atomGroup: 51, atomRank: 1)
!3745 = !DILocation(line: 1550, column: 14, scope: !3746)
!3746 = distinct !DILexicalBlock(scope: !3492, file: !22, line: 1550, column: 9)
!3747 = !DILocation(line: 1546, column: 28, scope: !3748)
!3748 = distinct !DILexicalBlock(scope: !3741, file: !22, line: 1545, column: 37)
!3749 = !DILocation(line: 1546, column: 13, scope: !3748)
!3750 = !DILocation(line: 1547, column: 22, scope: !3748)
!3751 = !DILocation(line: 1547, column: 22, scope: !3748, atomGroup: 52, atomRank: 2)
!3752 = !DILocation(line: 1547, column: 22, scope: !3748, atomGroup: 52, atomRank: 1)
!3753 = !DILocation(line: 1548, column: 9, scope: !3748)
!3754 = !DILocation(line: 1550, column: 9, scope: !3746, atomGroup: 53, atomRank: 1)
!3755 = !DILocation(line: 1552, column: 28, scope: !3756)
!3756 = distinct !DILexicalBlock(scope: !3757, file: !22, line: 1551, column: 36)
!3757 = distinct !DILexicalBlock(scope: !3758, file: !22, line: 1551, column: 13)
!3758 = distinct !DILexicalBlock(scope: !3746, file: !22, line: 1550, column: 32)
!3759 = !DILocation(line: 1552, column: 13, scope: !3756)
!3760 = !DILocation(line: 1553, column: 9, scope: !3756)
!3761 = !DILocation(line: 1555, column: 1, scope: !3492, atomGroup: 55, atomRank: 1)
!3762 = distinct !DISubprogram(name: "EftZap_StepKeys", scope: !22, file: !22, line: 1786, type: !2032, scopeLine: 1786, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3763, keyInstructions: true)
!3763 = !{!3764, !3765, !3766, !3767, !3768, !3769}
!3764 = !DILocalVariable(name: "task", arg: 1, scope: !3762, file: !22, line: 1786, type: !1958)
!3765 = !DILocalVariable(name: "w", scope: !3762, file: !22, line: 1787, type: !3260)
!3766 = !DILocalVariable(name: "k", scope: !3762, file: !22, line: 1788, type: !3225)
!3767 = !DILocalVariable(name: "n", scope: !3762, file: !22, line: 1789, type: !74)
!3768 = !DILocalVariable(name: "t", scope: !3762, file: !22, line: 1790, type: !46)
!3769 = !DILocalVariable(name: "v", scope: !3762, file: !22, line: 1791, type: !62)
!3770 = distinct !DIAssignID()
!3771 = !DILocation(line: 0, scope: !3762)
!3772 = !DILocation(line: 1787, column: 43, scope: !3762)
!3773 = !DILocation(line: 1787, column: 43, scope: !3762, atomGroup: 1, atomRank: 2)
!3774 = !DILocation(line: 1788, column: 46, scope: !3762)
!3775 = !DILocation(line: 1788, column: 46, scope: !3762, atomGroup: 2, atomRank: 2)
!3776 = !DILocation(line: 1791, column: 5, scope: !3762)
!3777 = !DILocation(line: 1791, column: 14, scope: !3762, atomGroup: 5, atomRank: 1)
!3778 = distinct !DIAssignID()
!3779 = !DILocation(line: 1793, column: 14, scope: !3780)
!3780 = distinct !DILexicalBlock(scope: !3762, file: !22, line: 1793, column: 9)
!3781 = !DILocation(line: 1793, column: 20, scope: !3780)
!3782 = !DILocation(line: 1793, column: 20, scope: !3780, atomGroup: 6, atomRank: 2)
!3783 = !DILocation(line: 1793, column: 9, scope: !3780, atomGroup: 6, atomRank: 1)
!3784 = !DILocation(line: 1794, column: 16, scope: !3785)
!3785 = distinct !DILexicalBlock(scope: !3786, file: !22, line: 1794, column: 13)
!3786 = distinct !DILexicalBlock(scope: !3780, file: !22, line: 1793, column: 32)
!3787 = !DILocation(line: 1794, column: 25, scope: !3785, atomGroup: 7, atomRank: 2)
!3788 = !DILocation(line: 1794, column: 25, scope: !3785, atomGroup: 7, atomRank: 1)
!3789 = !DILocation(line: 1795, column: 20, scope: !3790)
!3790 = distinct !DILexicalBlock(scope: !3785, file: !22, line: 1794, column: 35)
!3791 = !DILocation(line: 1795, column: 26, scope: !3790, atomGroup: 8, atomRank: 2)
!3792 = !DILocation(line: 1796, column: 9, scope: !3790)
!3793 = !DILocation(line: 1799, column: 17, scope: !3794)
!3794 = distinct !DILexicalBlock(scope: !3780, file: !22, line: 1797, column: 12)
!3795 = !DILocation(line: 1799, column: 28, scope: !3794)
!3796 = !DILocation(line: 1799, column: 23, scope: !3794)
!3797 = !DILocation(line: 1799, column: 44, scope: !3794)
!3798 = !DILocation(line: 1799, column: 52, scope: !3794)
!3799 = !DILocation(line: 1799, column: 38, scope: !3794, atomGroup: 10, atomRank: 2)
!3800 = !DILocation(line: 1801, column: 78, scope: !3762)
!3801 = !DILocation(line: 1801, column: 48, scope: !3762)
!3802 = !DILocation(line: 1801, column: 5, scope: !3762)
!3803 = !DILocation(line: 1802, column: 44, scope: !3762)
!3804 = !DILocation(line: 1802, column: 14, scope: !3762)
!3805 = !DILocation(line: 1802, column: 79, scope: !3762)
!3806 = !DILocation(line: 1802, column: 52, scope: !3762)
!3807 = !DILocation(line: 1802, column: 5, scope: !3762)
!3808 = !DILocation(line: 1803, column: 78, scope: !3762)
!3809 = !DILocation(line: 1803, column: 48, scope: !3762)
!3810 = !DILocation(line: 1803, column: 5, scope: !3762)
!3811 = !DILocation(line: 1804, column: 44, scope: !3762)
!3812 = !DILocation(line: 1804, column: 14, scope: !3762)
!3813 = !DILocation(line: 1804, column: 82, scope: !3762)
!3814 = !DILocation(line: 1804, column: 79, scope: !3762)
!3815 = !DILocation(line: 1804, column: 52, scope: !3762)
!3816 = !DILocation(line: 1804, column: 5, scope: !3762)
!3817 = !DILocation(line: 1805, column: 78, scope: !3762)
!3818 = !DILocation(line: 1805, column: 48, scope: !3762)
!3819 = !DILocation(line: 1805, column: 5, scope: !3762)
!3820 = !DILocation(line: 1806, column: 44, scope: !3762)
!3821 = !DILocation(line: 1806, column: 14, scope: !3762)
!3822 = !DILocation(line: 1806, column: 82, scope: !3762)
!3823 = !DILocation(line: 1806, column: 79, scope: !3762)
!3824 = !DILocation(line: 1806, column: 52, scope: !3762)
!3825 = !DILocation(line: 1806, column: 5, scope: !3762)
!3826 = !DILocation(line: 1807, column: 78, scope: !3762)
!3827 = !DILocation(line: 1807, column: 48, scope: !3762)
!3828 = !DILocation(line: 1807, column: 5, scope: !3762)
!3829 = !DILocation(line: 1808, column: 44, scope: !3762)
!3830 = !DILocation(line: 1808, column: 14, scope: !3762)
!3831 = !DILocation(line: 1808, column: 82, scope: !3762)
!3832 = !DILocation(line: 1808, column: 79, scope: !3762)
!3833 = !DILocation(line: 1808, column: 52, scope: !3762)
!3834 = !DILocation(line: 1808, column: 5, scope: !3762)
!3835 = !DILocation(line: 1809, column: 26, scope: !3762)
!3836 = !DILocation(line: 1809, column: 23, scope: !3762)
!3837 = !DILocation(line: 1809, column: 39, scope: !3762)
!3838 = !DILocation(line: 1809, column: 45, scope: !3762)
!3839 = !DILocation(line: 1809, column: 36, scope: !3762)
!3840 = !DILocation(line: 1809, column: 54, scope: !3762)
!3841 = !DILocation(line: 1809, column: 34, scope: !3762, atomGroup: 11, atomRank: 2)
!3842 = !DILocation(line: 1809, column: 21, scope: !3762, atomGroup: 11, atomRank: 1)
!3843 = !DILocation(line: 1810, column: 23, scope: !3762)
!3844 = !DILocation(line: 1810, column: 36, scope: !3762)
!3845 = !DILocation(line: 1810, column: 54, scope: !3762)
!3846 = !DILocation(line: 1810, column: 34, scope: !3762, atomGroup: 12, atomRank: 2)
!3847 = !DILocation(line: 1810, column: 5, scope: !3762)
!3848 = !DILocation(line: 1810, column: 21, scope: !3762, atomGroup: 12, atomRank: 1)
!3849 = !DILocation(line: 1811, column: 26, scope: !3762)
!3850 = !DILocation(line: 1811, column: 23, scope: !3762)
!3851 = !DILocation(line: 1811, column: 39, scope: !3762)
!3852 = !DILocation(line: 1811, column: 45, scope: !3762)
!3853 = !DILocation(line: 1811, column: 36, scope: !3762)
!3854 = !DILocation(line: 1811, column: 54, scope: !3762)
!3855 = !DILocation(line: 1811, column: 34, scope: !3762, atomGroup: 13, atomRank: 2)
!3856 = !DILocation(line: 1811, column: 21, scope: !3762, atomGroup: 13, atomRank: 1)
!3857 = !DILocation(line: 1812, column: 23, scope: !3762)
!3858 = !DILocation(line: 1812, column: 36, scope: !3762)
!3859 = !DILocation(line: 1812, column: 54, scope: !3762)
!3860 = !DILocation(line: 1812, column: 34, scope: !3762, atomGroup: 14, atomRank: 2)
!3861 = !DILocation(line: 1812, column: 5, scope: !3762)
!3862 = !DILocation(line: 1812, column: 21, scope: !3762, atomGroup: 14, atomRank: 1)
!3863 = !DILocation(line: 1813, column: 26, scope: !3762)
!3864 = !DILocation(line: 1813, column: 23, scope: !3762)
!3865 = !DILocation(line: 1813, column: 39, scope: !3762)
!3866 = !DILocation(line: 1813, column: 45, scope: !3762)
!3867 = !DILocation(line: 1813, column: 36, scope: !3762)
!3868 = !DILocation(line: 1813, column: 54, scope: !3762)
!3869 = !DILocation(line: 1813, column: 34, scope: !3762, atomGroup: 15, atomRank: 2)
!3870 = !DILocation(line: 1813, column: 21, scope: !3762, atomGroup: 15, atomRank: 1)
!3871 = !DILocation(line: 1814, column: 23, scope: !3762)
!3872 = !DILocation(line: 1814, column: 36, scope: !3762)
!3873 = !DILocation(line: 1814, column: 54, scope: !3762)
!3874 = !DILocation(line: 1814, column: 34, scope: !3762, atomGroup: 16, atomRank: 2)
!3875 = !DILocation(line: 1814, column: 5, scope: !3762)
!3876 = !DILocation(line: 1814, column: 21, scope: !3762, atomGroup: 16, atomRank: 1)
!3877 = !DILocation(line: 1815, column: 26, scope: !3762)
!3878 = !DILocation(line: 1815, column: 23, scope: !3762)
!3879 = !DILocation(line: 1815, column: 36, scope: !3762)
!3880 = !DILocation(line: 1815, column: 45, scope: !3762)
!3881 = !DILocation(line: 1815, column: 51, scope: !3762)
!3882 = !DILocation(line: 1815, column: 31, scope: !3762, atomGroup: 17, atomRank: 2)
!3883 = !DILocation(line: 1815, column: 21, scope: !3762, atomGroup: 17, atomRank: 1)
!3884 = !DILocation(line: 1816, column: 28, scope: !3762)
!3885 = !DILocation(line: 1816, column: 25, scope: !3762)
!3886 = !DILocation(line: 1816, column: 38, scope: !3762)
!3887 = !DILocation(line: 1816, column: 49, scope: !3762)
!3888 = !DILocation(line: 1816, column: 55, scope: !3762)
!3889 = !DILocation(line: 1816, column: 33, scope: !3762, atomGroup: 18, atomRank: 2)
!3890 = !DILocation(line: 1816, column: 23, scope: !3762, atomGroup: 18, atomRank: 1)
!3891 = !DILocation(line: 1817, column: 26, scope: !3762)
!3892 = !DILocation(line: 1817, column: 23, scope: !3762)
!3893 = !DILocation(line: 1817, column: 36, scope: !3762)
!3894 = !DILocation(line: 1817, column: 45, scope: !3762)
!3895 = !DILocation(line: 1817, column: 51, scope: !3762)
!3896 = !DILocation(line: 1817, column: 31, scope: !3762, atomGroup: 19, atomRank: 2)
!3897 = !DILocation(line: 1817, column: 21, scope: !3762, atomGroup: 19, atomRank: 1)
!3898 = !DILocation(line: 1818, column: 1, scope: !3762)
!3899 = !DILocation(line: 1818, column: 1, scope: !3762, atomGroup: 20, atomRank: 1)
!3900 = !DILocation(line: 0, scope: !3588)
!3901 = !DILocation(line: 1835, column: 9, scope: !3598)
!3902 = !DILocation(line: 1835, column: 21, scope: !3598)
!3903 = !DILocation(line: 1835, column: 30, scope: !3598, atomGroup: 1, atomRank: 2)
!3904 = !DILocation(line: 1835, column: 30, scope: !3598, atomGroup: 1, atomRank: 1)
!3905 = !DILocation(line: 1836, column: 30, scope: !3603, atomGroup: 2, atomRank: 1)
!3906 = !DILocation(line: 1838, column: 9, scope: !3588)
!3907 = !DILocation(line: 1838, column: 21, scope: !3588, atomGroup: 3, atomRank: 2)
!3908 = !DILocation(line: 1837, column: 5, scope: !3603)
!3909 = !DILocation(line: 1839, column: 5, scope: !3588)
!3910 = !DILocation(line: 1840, column: 17, scope: !3609, atomGroup: 4, atomRank: 2)
!3911 = !DILocation(line: 1841, column: 10, scope: !3609, atomGroup: 5, atomRank: 2)
!3912 = !DILocation(line: 1842, column: 15, scope: !3612, atomGroup: 6, atomRank: 2)
!3913 = !DILocation(line: 1842, column: 15, scope: !3612, atomGroup: 6, atomRank: 1)
!3914 = !DILocation(line: 1845, column: 19, scope: !3615)
!3915 = !DILocation(line: 1845, column: 25, scope: !3615, atomGroup: 8, atomRank: 2)
!3916 = !DILocation(line: 1845, column: 25, scope: !3615, atomGroup: 8, atomRank: 1)
!3917 = !DILocation(line: 1846, column: 33, scope: !3619)
!3918 = !DILocation(line: 1846, column: 17, scope: !3619)
!3919 = !DILocation(line: 1846, column: 17, scope: !3619, atomGroup: 9, atomRank: 2)
!3920 = !DILocation(line: 1846, column: 17, scope: !3619, atomGroup: 9, atomRank: 1)
!3921 = !DILocation(line: 1847, column: 29, scope: !3625)
!3922 = !DILocation(line: 1847, column: 29, scope: !3625, atomGroup: 10, atomRank: 2)
!3923 = !DILocation(line: 1847, column: 29, scope: !3625, atomGroup: 10, atomRank: 1)
!3924 = !DILocation(line: 1848, column: 24, scope: !3629)
!3925 = !DILocation(line: 1848, column: 29, scope: !3629, atomGroup: 11, atomRank: 2)
!3926 = !DILocation(line: 1848, column: 29, scope: !3629, atomGroup: 11, atomRank: 1)
!3927 = !DILocation(line: 1849, column: 29, scope: !3633, atomGroup: 12, atomRank: 1)
!3928 = !DILocation(line: 1850, column: 24, scope: !3633)
!3929 = !DILocation(line: 1850, column: 29, scope: !3633, atomGroup: 13, atomRank: 1)
!3930 = !DILocation(line: 1851, column: 17, scope: !3633)
!3931 = !DILocation(line: 1852, column: 37, scope: !3636)
!3932 = !DILocation(line: 1852, column: 37, scope: !3636, atomGroup: 14, atomRank: 2)
!3933 = !DILocation(line: 1852, column: 27, scope: !3636)
!3934 = !DILocation(line: 1852, column: 32, scope: !3636, atomGroup: 14, atomRank: 1)
!3935 = !DILocation(line: 1853, column: 30, scope: !3636)
!3936 = !DILocation(line: 1853, column: 35, scope: !3636, atomGroup: 15, atomRank: 1)
!3937 = !DILocation(line: 1854, column: 29, scope: !3636, atomGroup: 16, atomRank: 1)
!3938 = !DILocation(line: 1856, column: 17, scope: !3625)
!3939 = !DILocation(line: 1856, column: 29, scope: !3625)
!3940 = !DILocation(line: 1856, column: 38, scope: !3625, atomGroup: 17, atomRank: 1)
!3941 = !DILocation(line: 1857, column: 13, scope: !3625)
!3942 = !DILocation(line: 1860, column: 16, scope: !3588, atomGroup: 19, atomRank: 1)
!3943 = !DILocation(line: 1860, column: 5, scope: !3609, atomGroup: 20, atomRank: 1)
!3944 = distinct !{!3944, !3909, !3945}
!3945 = !DILocation(line: 1860, column: 39, scope: !3588)
!3946 = !DILocation(line: 1861, column: 1, scope: !3588, atomGroup: 21, atomRank: 1)
!3947 = distinct !DISubprogram(name: "EftZap_UpdateLines", scope: !22, file: !22, line: 2023, type: !3589, scopeLine: 2023, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3948, keyInstructions: true)
!3948 = !{!3949, !3950, !3951, !3952, !3953, !3954, !3955, !3956, !3957, !3958, !3959, !3960, !3961, !3962, !3963, !3964, !3965, !3970, !3977, !3980, !3982, !3985, !3988}
!3949 = !DILocalVariable(name: "w", arg: 1, scope: !3947, file: !22, line: 2023, type: !3487)
!3950 = !DILocalVariable(name: "arg", scope: !3947, file: !22, line: 2024, type: !3498)
!3951 = !DILocalVariable(name: "def", scope: !3947, file: !22, line: 2025, type: !3183)
!3952 = !DILocalVariable(name: "t", scope: !3947, file: !22, line: 2026, type: !46)
!3953 = !DILocalVariable(name: "tmp", scope: !3947, file: !22, line: 2027, type: !62)
!3954 = !DILocalVariable(name: "head", scope: !3947, file: !22, line: 2028, type: !62)
!3955 = !DILocalVariable(name: "wk", scope: !3947, file: !22, line: 2029, type: !85)
!3956 = !DILocalVariable(name: "pitch", scope: !3947, file: !22, line: 2030, type: !46)
!3957 = !DILocalVariable(name: "fade", scope: !3947, file: !22, line: 2031, type: !46)
!3958 = !DILocalVariable(name: "yaw", scope: !3947, file: !22, line: 2032, type: !46)
!3959 = !DILocalVariable(name: "line", scope: !3947, file: !22, line: 2033, type: !3307)
!3960 = !DILocalVariable(name: "pt", scope: !3947, file: !22, line: 2034, type: !3139)
!3961 = !DILocalVariable(name: "a", scope: !3947, file: !22, line: 2035, type: !46)
!3962 = !DILocalVariable(name: "b", scope: !3947, file: !22, line: 2036, type: !46)
!3963 = !DILocalVariable(name: "c", scope: !3947, file: !22, line: 2037, type: !46)
!3964 = !DILocalVariable(name: "k", scope: !3947, file: !22, line: 2038, type: !46)
!3965 = !DILocalVariable(name: "d", scope: !3966, file: !22, line: 2084, type: !46)
!3966 = distinct !DILexicalBlock(scope: !3967, file: !22, line: 2083, column: 35)
!3967 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2083, column: 13)
!3968 = distinct !DILexicalBlock(scope: !3969, file: !22, line: 2050, column: 56)
!3969 = distinct !DILexicalBlock(scope: !3947, file: !22, line: 2050, column: 5)
!3970 = !DILocalVariable(name: "prev_", scope: !3971, file: !22, line: 2190, type: !3139)
!3971 = distinct !DILexicalBlock(scope: !3972, file: !22, line: 2190, column: 40)
!3972 = distinct !DILexicalBlock(scope: !3973, file: !22, line: 2190, column: 21)
!3973 = distinct !DILexicalBlock(scope: !3974, file: !22, line: 2188, column: 59)
!3974 = distinct !DILexicalBlock(scope: !3975, file: !22, line: 2188, column: 13)
!3975 = distinct !DILexicalBlock(scope: !3976, file: !22, line: 2187, column: 59)
!3976 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2187, column: 13)
!3977 = !DILocalVariable(name: "next_", scope: !3978, file: !22, line: 2190, type: !3139)
!3978 = distinct !DILexicalBlock(scope: !3979, file: !22, line: 2190, column: 104)
!3979 = distinct !DILexicalBlock(scope: !3971, file: !22, line: 2190, column: 92)
!3980 = !DILocalVariable(name: "next_", scope: !3981, file: !22, line: 2190, type: !3139)
!3981 = distinct !DILexicalBlock(scope: !3979, file: !22, line: 2190, column: 263)
!3982 = !DILocalVariable(name: "prev_", scope: !3983, file: !22, line: 2193, type: !3307)
!3983 = distinct !DILexicalBlock(scope: !3984, file: !22, line: 2193, column: 33)
!3984 = distinct !DILexicalBlock(scope: !3975, file: !22, line: 2193, column: 17)
!3985 = !DILocalVariable(name: "next_", scope: !3986, file: !22, line: 2193, type: !3307)
!3986 = distinct !DILexicalBlock(scope: !3987, file: !22, line: 2193, column: 103)
!3987 = distinct !DILexicalBlock(scope: !3983, file: !22, line: 2193, column: 91)
!3988 = !DILocalVariable(name: "next_", scope: !3989, file: !22, line: 2193, type: !3307)
!3989 = distinct !DILexicalBlock(scope: !3987, file: !22, line: 2193, column: 259)
!3990 = distinct !DIAssignID()
!3991 = !DILocation(line: 0, scope: !3947)
!3992 = distinct !DIAssignID()
!3993 = !DILocation(line: 2024, column: 43, scope: !3947, atomGroup: 1, atomRank: 3)
!3994 = !DILocation(line: 2024, column: 39, scope: !3947, atomGroup: 1, atomRank: 2)
!3995 = !DILocation(line: 2025, column: 43, scope: !3947, atomGroup: 2, atomRank: 2)
!3996 = !DILocation(line: 2027, column: 5, scope: !3947)
!3997 = !DILocation(line: 2027, column: 14, scope: !3947, atomGroup: 4, atomRank: 1)
!3998 = distinct !DIAssignID()
!3999 = !DILocation(line: 2028, column: 5, scope: !3947)
!4000 = !DILocation(line: 2028, column: 14, scope: !3947, atomGroup: 5, atomRank: 1)
!4001 = distinct !DIAssignID()
!4002 = !DILocation(line: 2040, column: 18, scope: !3947)
!4003 = !DILocation(line: 2040, column: 18, scope: !3947, atomGroup: 10, atomRank: 3)
!4004 = !DILocation(line: 2040, column: 5, scope: !3947, atomGroup: 10, atomRank: 1)
!4005 = !DILocation(line: 2042, column: 52, scope: !4006)
!4006 = distinct !DILexicalBlock(scope: !3947, file: !22, line: 2040, column: 26)
!4007 = !DILocation(line: 2042, column: 56, scope: !4006)
!4008 = !DILocation(line: 2042, column: 46, scope: !4006)
!4009 = !DILocation(line: 2042, column: 35, scope: !4006)
!4010 = !DILocation(line: 2042, column: 17, scope: !4006, atomGroup: 11, atomRank: 2)
!4011 = !DILocation(line: 2043, column: 54, scope: !4006)
!4012 = !DILocation(line: 2043, column: 66, scope: !4006)
!4013 = !DILocation(line: 2043, column: 33, scope: !4006)
!4014 = !DILocation(line: 2044, column: 9, scope: !4006, atomGroup: 13, atomRank: 1)
!4015 = !DILocation(line: 2046, column: 52, scope: !4006)
!4016 = !DILocation(line: 2046, column: 56, scope: !4006)
!4017 = !DILocation(line: 2046, column: 46, scope: !4006)
!4018 = !DILocation(line: 2046, column: 35, scope: !4006)
!4019 = !DILocation(line: 2046, column: 66, scope: !4006)
!4020 = !DILocation(line: 2046, column: 61, scope: !4006)
!4021 = !DILocation(line: 2046, column: 76, scope: !4006)
!4022 = !DILocation(line: 2046, column: 59, scope: !4006)
!4023 = !DILocation(line: 2046, column: 17, scope: !4006, atomGroup: 14, atomRank: 2)
!4024 = !DILocation(line: 2047, column: 54, scope: !4006)
!4025 = !DILocation(line: 2047, column: 66, scope: !4006)
!4026 = !DILocation(line: 2047, column: 33, scope: !4006)
!4027 = !DILocation(line: 2047, column: 71, scope: !4006)
!4028 = !DILocation(line: 2047, column: 86, scope: !4006)
!4029 = !DILocation(line: 2047, column: 69, scope: !4006)
!4030 = !DILocation(line: 2048, column: 9, scope: !4006, atomGroup: 16, atomRank: 1)
!4031 = !DILocation(line: 0, scope: !4006)
!4032 = !DILocation(line: 2050, column: 20, scope: !3947)
!4033 = !DILocation(line: 2050, column: 20, scope: !3947, atomGroup: 17, atomRank: 2)
!4034 = !DILocation(line: 2050, column: 31, scope: !3969, atomGroup: 359, atomRank: 1)
!4035 = !DILocation(line: 2050, column: 5, scope: !3947, atomGroup: 360, atomRank: 1)
!4036 = !DILocation(line: 2051, column: 19, scope: !4037)
!4037 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2051, column: 13)
!4038 = !DILocation(line: 2051, column: 25, scope: !4037, atomGroup: 20, atomRank: 2)
!4039 = !DILocation(line: 2051, column: 25, scope: !4037, atomGroup: 20, atomRank: 1)
!4040 = !DILocation(line: 2052, column: 25, scope: !4041, atomGroup: 21, atomRank: 2)
!4041 = distinct !DILexicalBlock(scope: !4037, file: !22, line: 2051, column: 35)
!4042 = !DILocation(line: 2052, column: 25, scope: !4041, atomGroup: 21, atomRank: 1)
!4043 = !DILocation(line: 2053, column: 13, scope: !4041, atomGroup: 22, atomRank: 1)
!4044 = !DILocation(line: 2055, column: 21, scope: !3968)
!4045 = !DILocation(line: 2055, column: 33, scope: !3968)
!4046 = !DILocation(line: 2055, column: 25, scope: !3968)
!4047 = !DILocation(line: 2055, column: 39, scope: !3968, atomGroup: 24, atomRank: 2)
!4048 = !DILocation(line: 2055, column: 14, scope: !3968, atomGroup: 24, atomRank: 1)
!4049 = !DILocation(line: 2055, column: 74, scope: !3968, atomGroup: 25, atomRank: 2)
!4050 = !DILocation(line: 2055, column: 60, scope: !3968, atomGroup: 25, atomRank: 1)
!4051 = !DILocation(line: 2055, column: 60, scope: !3968)
!4052 = !DILocation(line: 2055, column: 14, scope: !3968, atomGroup: 23, atomRank: 2)
!4053 = !DILocation(line: 2056, column: 22, scope: !4054)
!4054 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2056, column: 13)
!4055 = !DILocation(line: 2056, column: 27, scope: !4054)
!4056 = !DILocation(line: 2056, column: 15, scope: !4054, atomGroup: 26, atomRank: 2)
!4057 = !DILocation(line: 0, scope: !4054)
!4058 = !DILocation(line: 2056, column: 15, scope: !4054, atomGroup: 26, atomRank: 1)
!4059 = !DILocation(line: 2057, column: 29, scope: !4060, atomGroup: 27, atomRank: 1)
!4060 = distinct !DILexicalBlock(scope: !4061, file: !22, line: 2057, column: 17)
!4061 = distinct !DILexicalBlock(scope: !4054, file: !22, line: 2056, column: 34)
!4062 = !DILocation(line: 2058, column: 37, scope: !4063)
!4063 = distinct !DILexicalBlock(scope: !4060, file: !22, line: 2057, column: 39)
!4064 = !DILocation(line: 2058, column: 31, scope: !4063)
!4065 = !DILocation(line: 2058, column: 23, scope: !4063)
!4066 = !DILocation(line: 2058, column: 28, scope: !4063)
!4067 = !DILocation(line: 2058, column: 28, scope: !4063, atomGroup: 28, atomRank: 2)
!4068 = !DILocation(line: 2058, column: 28, scope: !4063, atomGroup: 28, atomRank: 1)
!4069 = !DILocation(line: 2059, column: 13, scope: !4063)
!4070 = !DILocation(line: 2060, column: 29, scope: !4071)
!4071 = distinct !DILexicalBlock(scope: !4061, file: !22, line: 2060, column: 17)
!4072 = !DILocation(line: 2060, column: 29, scope: !4071, atomGroup: 29, atomRank: 2)
!4073 = !DILocation(line: 2060, column: 29, scope: !4071, atomGroup: 29, atomRank: 1)
!4074 = !DILocation(line: 2061, column: 39, scope: !4075)
!4075 = distinct !DILexicalBlock(scope: !4071, file: !22, line: 2060, column: 38)
!4076 = !DILocation(line: 2061, column: 33, scope: !4075)
!4077 = !DILocation(line: 2061, column: 23, scope: !4075)
!4078 = !DILocation(line: 2061, column: 30, scope: !4075)
!4079 = !DILocation(line: 2061, column: 30, scope: !4075, atomGroup: 30, atomRank: 2)
!4080 = !DILocation(line: 2061, column: 30, scope: !4075, atomGroup: 30, atomRank: 1)
!4081 = !DILocation(line: 2062, column: 13, scope: !4075)
!4082 = !DILocation(line: 2063, column: 29, scope: !4083)
!4083 = distinct !DILexicalBlock(scope: !4061, file: !22, line: 2063, column: 17)
!4084 = !DILocation(line: 2063, column: 29, scope: !4083, atomGroup: 31, atomRank: 2)
!4085 = !DILocation(line: 2063, column: 29, scope: !4083, atomGroup: 31, atomRank: 1)
!4086 = !DILocation(line: 2064, column: 37, scope: !4087)
!4087 = distinct !DILexicalBlock(scope: !4083, file: !22, line: 2063, column: 38)
!4088 = !DILocation(line: 2064, column: 31, scope: !4087)
!4089 = !DILocation(line: 2064, column: 23, scope: !4087)
!4090 = !DILocation(line: 2064, column: 28, scope: !4087)
!4091 = !DILocation(line: 2064, column: 28, scope: !4087, atomGroup: 32, atomRank: 2)
!4092 = !DILocation(line: 2064, column: 28, scope: !4087, atomGroup: 32, atomRank: 1)
!4093 = !DILocation(line: 2065, column: 13, scope: !4087)
!4094 = !DILocation(line: 2066, column: 29, scope: !4095)
!4095 = distinct !DILexicalBlock(scope: !4061, file: !22, line: 2066, column: 17)
!4096 = !DILocation(line: 2066, column: 29, scope: !4095, atomGroup: 33, atomRank: 2)
!4097 = !DILocation(line: 2066, column: 29, scope: !4095, atomGroup: 33, atomRank: 1)
!4098 = !DILocation(line: 2070, column: 29, scope: !4099, atomGroup: 35, atomRank: 1)
!4099 = distinct !DILexicalBlock(scope: !4100, file: !22, line: 2070, column: 17)
!4100 = distinct !DILexicalBlock(scope: !4054, file: !22, line: 2069, column: 16)
!4101 = !DILocation(line: 2071, column: 31, scope: !4102)
!4102 = distinct !DILexicalBlock(scope: !4099, file: !22, line: 2070, column: 39)
!4103 = !DILocation(line: 2071, column: 23, scope: !4102)
!4104 = !DILocation(line: 2071, column: 28, scope: !4102)
!4105 = !DILocation(line: 2071, column: 28, scope: !4102, atomGroup: 36, atomRank: 2)
!4106 = !DILocation(line: 2071, column: 28, scope: !4102, atomGroup: 36, atomRank: 1)
!4107 = !DILocation(line: 2072, column: 13, scope: !4102)
!4108 = !DILocation(line: 2073, column: 29, scope: !4109)
!4109 = distinct !DILexicalBlock(scope: !4100, file: !22, line: 2073, column: 17)
!4110 = !DILocation(line: 2073, column: 29, scope: !4109, atomGroup: 37, atomRank: 2)
!4111 = !DILocation(line: 2073, column: 29, scope: !4109, atomGroup: 37, atomRank: 1)
!4112 = !DILocation(line: 2074, column: 33, scope: !4113)
!4113 = distinct !DILexicalBlock(scope: !4109, file: !22, line: 2073, column: 38)
!4114 = !DILocation(line: 2074, column: 23, scope: !4113)
!4115 = !DILocation(line: 2074, column: 30, scope: !4113)
!4116 = !DILocation(line: 2074, column: 30, scope: !4113, atomGroup: 38, atomRank: 2)
!4117 = !DILocation(line: 2074, column: 30, scope: !4113, atomGroup: 38, atomRank: 1)
!4118 = !DILocation(line: 2075, column: 13, scope: !4113)
!4119 = !DILocation(line: 2076, column: 29, scope: !4120)
!4120 = distinct !DILexicalBlock(scope: !4100, file: !22, line: 2076, column: 17)
!4121 = !DILocation(line: 2076, column: 29, scope: !4120, atomGroup: 39, atomRank: 2)
!4122 = !DILocation(line: 2076, column: 29, scope: !4120, atomGroup: 39, atomRank: 1)
!4123 = !DILocation(line: 2077, column: 31, scope: !4124)
!4124 = distinct !DILexicalBlock(scope: !4120, file: !22, line: 2076, column: 38)
!4125 = !DILocation(line: 2077, column: 23, scope: !4124)
!4126 = !DILocation(line: 2077, column: 28, scope: !4124)
!4127 = !DILocation(line: 2077, column: 28, scope: !4124, atomGroup: 40, atomRank: 2)
!4128 = !DILocation(line: 2077, column: 28, scope: !4124, atomGroup: 40, atomRank: 1)
!4129 = !DILocation(line: 2078, column: 13, scope: !4124)
!4130 = !DILocation(line: 2079, column: 29, scope: !4131)
!4131 = distinct !DILexicalBlock(scope: !4100, file: !22, line: 2079, column: 17)
!4132 = !DILocation(line: 2079, column: 29, scope: !4131, atomGroup: 41, atomRank: 2)
!4133 = !DILocation(line: 2079, column: 29, scope: !4131, atomGroup: 41, atomRank: 1)
!4134 = !DILocation(line: 2083, column: 19, scope: !3967)
!4135 = !DILocation(line: 2083, column: 25, scope: !3967)
!4136 = !DILocation(line: 2083, column: 25, scope: !3967, atomGroup: 43, atomRank: 2)
!4137 = !DILocation(line: 0, scope: !3967)
!4138 = !DILocation(line: 2083, column: 25, scope: !3967, atomGroup: 43, atomRank: 1)
!4139 = !DILocation(line: 2090, column: 47, scope: !3968)
!4140 = !DILocation(line: 2090, column: 23, scope: !3968, atomGroup: 47, atomRank: 2)
!4141 = !DILocation(line: 2090, column: 21, scope: !3968, atomGroup: 47, atomRank: 1)
!4142 = !DILocation(line: 2091, column: 22, scope: !3968, atomGroup: 48, atomRank: 3)
!4143 = !DILocation(line: 2091, column: 9, scope: !3968, atomGroup: 48, atomRank: 1)
!4144 = !DILocation(line: 2093, column: 28, scope: !4145)
!4145 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2091, column: 30)
!4146 = !DILocation(line: 2093, column: 59, scope: !4145)
!4147 = !DILocation(line: 2093, column: 51, scope: !4145)
!4148 = !DILocation(line: 2093, column: 73, scope: !4145)
!4149 = !DILocation(line: 2093, column: 66, scope: !4145, atomGroup: 49, atomRank: 2)
!4150 = !DILocation(line: 2093, column: 19, scope: !4145)
!4151 = !DILocation(line: 2093, column: 26, scope: !4145, atomGroup: 49, atomRank: 1)
!4152 = !DILocation(line: 2094, column: 44, scope: !4145)
!4153 = !DILocation(line: 2094, column: 28, scope: !4145)
!4154 = !DILocation(line: 2094, column: 59, scope: !4145)
!4155 = !DILocation(line: 2094, column: 51, scope: !4145)
!4156 = !DILocation(line: 2094, column: 73, scope: !4145)
!4157 = !DILocation(line: 2094, column: 66, scope: !4145, atomGroup: 50, atomRank: 2)
!4158 = !DILocation(line: 2094, column: 24, scope: !4145)
!4159 = !DILocation(line: 2094, column: 26, scope: !4145, atomGroup: 50, atomRank: 1)
!4160 = !DILocation(line: 2095, column: 35, scope: !4145)
!4161 = !DILocation(line: 2095, column: 24, scope: !4145)
!4162 = !DILocation(line: 2095, column: 26, scope: !4145)
!4163 = !DILocation(line: 2095, column: 26, scope: !4145, atomGroup: 51, atomRank: 2)
!4164 = !DILocation(line: 2095, column: 26, scope: !4145, atomGroup: 51, atomRank: 1)
!4165 = !DILocation(line: 2097, column: 13, scope: !4145, atomGroup: 53, atomRank: 1)
!4166 = !DILocation(line: 2099, column: 28, scope: !4145)
!4167 = !DILocation(line: 2099, column: 60, scope: !4145)
!4168 = !DILocation(line: 2099, column: 85, scope: !4145)
!4169 = !DILocation(line: 2099, column: 69, scope: !4145)
!4170 = !DILocation(line: 2099, column: 67, scope: !4145)
!4171 = !DILocation(line: 2099, column: 51, scope: !4145)
!4172 = !DILocation(line: 2099, column: 99, scope: !4145)
!4173 = !DILocation(line: 2099, column: 92, scope: !4145, atomGroup: 54, atomRank: 2)
!4174 = !DILocation(line: 2099, column: 19, scope: !4145)
!4175 = !DILocation(line: 2099, column: 26, scope: !4145, atomGroup: 54, atomRank: 1)
!4176 = !DILocation(line: 2100, column: 44, scope: !4145)
!4177 = !DILocation(line: 2100, column: 28, scope: !4145)
!4178 = !DILocation(line: 2100, column: 60, scope: !4145)
!4179 = !DILocation(line: 2100, column: 85, scope: !4145)
!4180 = !DILocation(line: 2100, column: 69, scope: !4145)
!4181 = !DILocation(line: 2100, column: 67, scope: !4145)
!4182 = !DILocation(line: 2100, column: 51, scope: !4145)
!4183 = !DILocation(line: 2100, column: 99, scope: !4145)
!4184 = !DILocation(line: 2100, column: 92, scope: !4145, atomGroup: 55, atomRank: 2)
!4185 = !DILocation(line: 2100, column: 24, scope: !4145)
!4186 = !DILocation(line: 2100, column: 26, scope: !4145, atomGroup: 55, atomRank: 1)
!4187 = !DILocation(line: 2101, column: 44, scope: !4145)
!4188 = !DILocation(line: 2101, column: 28, scope: !4145)
!4189 = !DILocation(line: 2101, column: 58, scope: !4145)
!4190 = !DILocation(line: 2101, column: 50, scope: !4145)
!4191 = !DILocation(line: 2101, column: 72, scope: !4145)
!4192 = !DILocation(line: 2101, column: 65, scope: !4145, atomGroup: 56, atomRank: 2)
!4193 = !DILocation(line: 2101, column: 24, scope: !4145)
!4194 = !DILocation(line: 2101, column: 26, scope: !4145, atomGroup: 56, atomRank: 1)
!4195 = !DILocation(line: 2103, column: 13, scope: !4145, atomGroup: 58, atomRank: 1)
!4196 = !DILocation(line: 0, scope: !4145)
!4197 = !DILocation(line: 2105, column: 219, scope: !3968)
!4198 = !DILocation(line: 2105, column: 186, scope: !3968)
!4199 = !DILocation(line: 2105, column: 9, scope: !3968)
!4200 = !DILocation(line: 2106, column: 28, scope: !3968)
!4201 = !DILocation(line: 2106, column: 21, scope: !3968)
!4202 = !DILocation(line: 2106, column: 34, scope: !3968)
!4203 = !DILocation(line: 2106, column: 46, scope: !3968)
!4204 = !DILocation(line: 2106, column: 33, scope: !3968)
!4205 = !DILocation(line: 2106, column: 9, scope: !3968)
!4206 = !DILocation(line: 2107, column: 9, scope: !3968)
!4207 = !DILocation(line: 2108, column: 9, scope: !3968)
!4208 = !DILocation(line: 2110, column: 18, scope: !4209)
!4209 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2110, column: 13)
!4210 = !DILocation(line: 2110, column: 24, scope: !4209)
!4211 = !DILocation(line: 2110, column: 24, scope: !4209, atomGroup: 60, atomRank: 2)
!4212 = !DILocation(line: 2110, column: 24, scope: !4209, atomGroup: 60, atomRank: 1)
!4213 = !DILocation(line: 2111, column: 25, scope: !4214)
!4214 = distinct !DILexicalBlock(scope: !4209, file: !22, line: 2110, column: 32)
!4215 = !DILocation(line: 2111, column: 43, scope: !4214)
!4216 = !DILocation(line: 2111, column: 35, scope: !4214)
!4217 = !DILocation(line: 2111, column: 53, scope: !4214, atomGroup: 62, atomRank: 2)
!4218 = !DILocation(line: 2111, column: 18, scope: !4214, atomGroup: 62, atomRank: 1)
!4219 = !DILocation(line: 2111, column: 88, scope: !4214, atomGroup: 63, atomRank: 2)
!4220 = !DILocation(line: 2111, column: 74, scope: !4214, atomGroup: 63, atomRank: 1)
!4221 = !DILocation(line: 2111, column: 74, scope: !4214)
!4222 = !DILocation(line: 2111, column: 18, scope: !4214, atomGroup: 61, atomRank: 2)
!4223 = !DILocation(line: 2112, column: 27, scope: !4214)
!4224 = !DILocation(line: 2112, column: 21, scope: !4214)
!4225 = !DILocation(line: 2112, column: 43, scope: !4214)
!4226 = !DILocation(line: 2112, column: 37, scope: !4214)
!4227 = !DILocation(line: 2112, column: 55, scope: !4214)
!4228 = !DILocation(line: 2112, column: 35, scope: !4214, atomGroup: 64, atomRank: 2)
!4229 = !DILocation(line: 2113, column: 21, scope: !4214)
!4230 = !DILocation(line: 2113, column: 37, scope: !4214)
!4231 = !DILocation(line: 2113, column: 55, scope: !4214)
!4232 = !DILocation(line: 2113, column: 35, scope: !4214, atomGroup: 65, atomRank: 2)
!4233 = !DILocation(line: 2114, column: 21, scope: !4214)
!4234 = !DILocation(line: 2114, column: 37, scope: !4214)
!4235 = !DILocation(line: 2114, column: 55, scope: !4214)
!4236 = !DILocation(line: 2114, column: 35, scope: !4214, atomGroup: 66, atomRank: 2)
!4237 = !DILocation(line: 2115, column: 25, scope: !4238)
!4238 = distinct !DILexicalBlock(scope: !4214, file: !22, line: 2115, column: 17)
!4239 = !DILocation(line: 2115, column: 31, scope: !4238)
!4240 = !DILocation(line: 2115, column: 31, scope: !4238, atomGroup: 67, atomRank: 2)
!4241 = !DILocation(line: 2115, column: 17, scope: !4238, atomGroup: 67, atomRank: 1)
!4242 = !DILocation(line: 0, scope: !4238)
!4243 = !DILocation(line: 2120, column: 33, scope: !4244, atomGroup: 70, atomRank: 2)
!4244 = distinct !DILexicalBlock(scope: !4214, file: !22, line: 2120, column: 17)
!4245 = !DILocation(line: 2120, column: 42, scope: !4244, atomGroup: 70, atomRank: 1)
!4246 = !DILocation(line: 2121, column: 29, scope: !4247, atomGroup: 352, atomRank: 2)
!4247 = distinct !DILexicalBlock(scope: !4244, file: !22, line: 2120, column: 80)
!4248 = !DILocation(line: 2121, column: 29, scope: !4247, atomGroup: 352, atomRank: 1)
!4249 = !DILocation(line: 2123, column: 21, scope: !4247, atomGroup: 74, atomRank: 1)
!4250 = !DILocation(line: 2120, column: 61, scope: !4244, atomGroup: 71, atomRank: 2)
!4251 = !DILocation(line: 2120, column: 42, scope: !4244, atomGroup: 71, atomRank: 1)
!4252 = !DILocation(line: 2121, column: 29, scope: !4247, atomGroup: 72, atomRank: 2)
!4253 = !DILocation(line: 2121, column: 29, scope: !4247, atomGroup: 72, atomRank: 1)
!4254 = !DILocation(line: 2123, column: 73, scope: !4247, atomGroup: 75, atomRank: 2)
!4255 = !DILocation(line: 2123, column: 58, scope: !4247)
!4256 = !DILocation(line: 2123, column: 21, scope: !4247, atomGroup: 73, atomRank: 2)
!4257 = !DILocation(line: 2122, column: 33, scope: !4247, atomGroup: 73, atomRank: 1)
!4258 = !DILocation(line: 2124, column: 13, scope: !4247)
!4259 = !DILocation(line: 0, scope: !4209)
!4260 = !DILocation(line: 2132, column: 22, scope: !4261)
!4261 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2132, column: 13)
!4262 = !DILocation(line: 2132, column: 27, scope: !4261)
!4263 = !DILocation(line: 2132, column: 15, scope: !4261, atomGroup: 81, atomRank: 2)
!4264 = !DILocation(line: 2132, column: 15, scope: !4261, atomGroup: 81, atomRank: 1)
!4265 = !DILocation(line: 2133, column: 23, scope: !4266)
!4266 = distinct !DILexicalBlock(scope: !4267, file: !22, line: 2133, column: 17)
!4267 = distinct !DILexicalBlock(scope: !4261, file: !22, line: 2132, column: 35)
!4268 = !DILocation(line: 2133, column: 34, scope: !4266, atomGroup: 82, atomRank: 2)
!4269 = !DILocation(line: 2133, column: 34, scope: !4266, atomGroup: 82, atomRank: 1)
!4270 = !DILocation(line: 2134, column: 27, scope: !4271)
!4271 = distinct !DILexicalBlock(scope: !4266, file: !22, line: 2133, column: 44)
!4272 = !DILocation(line: 2134, column: 31, scope: !4271, atomGroup: 83, atomRank: 2)
!4273 = !DILocation(line: 2135, column: 13, scope: !4271)
!4274 = !DILocation(line: 0, scope: !4261)
!4275 = !DILocation(line: 2141, column: 23, scope: !4276)
!4276 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2141, column: 13)
!4277 = !DILocation(line: 2141, column: 31, scope: !4276, atomGroup: 86, atomRank: 2)
!4278 = !DILocation(line: 2141, column: 31, scope: !4276, atomGroup: 86, atomRank: 1)
!4279 = !DILocation(line: 2142, column: 23, scope: !4280)
!4280 = distinct !DILexicalBlock(scope: !4281, file: !22, line: 2142, column: 17)
!4281 = distinct !DILexicalBlock(scope: !4276, file: !22, line: 2141, column: 37)
!4282 = !DILocation(line: 2142, column: 35, scope: !4280, atomGroup: 87, atomRank: 2)
!4283 = !DILocation(line: 2142, column: 35, scope: !4280, atomGroup: 87, atomRank: 1)
!4284 = !DILocation(line: 2143, column: 44, scope: !4285)
!4285 = distinct !DILexicalBlock(scope: !4280, file: !22, line: 2142, column: 45)
!4286 = !DILocation(line: 2143, column: 57, scope: !4285)
!4287 = !DILocation(line: 2143, column: 62, scope: !4285)
!4288 = !DILocation(line: 2143, column: 48, scope: !4285)
!4289 = !DILocation(line: 2143, column: 84, scope: !4285)
!4290 = !DILocation(line: 2143, column: 35, scope: !4285, atomGroup: 88, atomRank: 2)
!4291 = !DILocation(line: 2144, column: 13, scope: !4285)
!4292 = !DILocation(line: 0, scope: !3968)
!4293 = !DILocation(line: 2148, column: 16, scope: !4294)
!4294 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2148, column: 13)
!4295 = !DILocation(line: 2148, column: 22, scope: !4294)
!4296 = !DILocation(line: 2148, column: 22, scope: !4294, atomGroup: 90, atomRank: 2)
!4297 = !DILocation(line: 2148, column: 22, scope: !4294, atomGroup: 90, atomRank: 1)
!4298 = !DILocation(line: 2149, column: 25, scope: !4299)
!4299 = distinct !DILexicalBlock(scope: !4294, file: !22, line: 2148, column: 33)
!4300 = !DILocation(line: 2149, column: 42, scope: !4299)
!4301 = !DILocation(line: 2149, column: 34, scope: !4299)
!4302 = !DILocation(line: 2149, column: 55, scope: !4299, atomGroup: 92, atomRank: 2)
!4303 = !DILocation(line: 2149, column: 18, scope: !4299, atomGroup: 92, atomRank: 1)
!4304 = !DILocation(line: 2149, column: 90, scope: !4299, atomGroup: 93, atomRank: 2)
!4305 = !DILocation(line: 2149, column: 76, scope: !4299, atomGroup: 93, atomRank: 1)
!4306 = !DILocation(line: 2149, column: 76, scope: !4299)
!4307 = !DILocation(line: 2149, column: 18, scope: !4299, atomGroup: 91, atomRank: 2)
!4308 = !DILocation(line: 2150, column: 28, scope: !4299, atomGroup: 94, atomRank: 2)
!4309 = !DILocation(line: 2150, column: 28, scope: !4299, atomGroup: 94, atomRank: 1)
!4310 = !DILocation(line: 2151, column: 32, scope: !4311, atomGroup: 95, atomRank: 2)
!4311 = distinct !DILexicalBlock(scope: !4299, file: !22, line: 2151, column: 17)
!4312 = !DILocation(line: 2151, column: 32, scope: !4311, atomGroup: 95, atomRank: 1)
!4313 = !DILocation(line: 2152, column: 29, scope: !4314)
!4314 = distinct !DILexicalBlock(scope: !4311, file: !22, line: 2151, column: 43)
!4315 = !DILocation(line: 2152, column: 29, scope: !4314, atomGroup: 96, atomRank: 2)
!4316 = !DILocation(line: 2152, column: 29, scope: !4314, atomGroup: 96, atomRank: 1)
!4317 = !DILocation(line: 2153, column: 13, scope: !4314)
!4318 = !DILocation(line: 2155, column: 19, scope: !4319)
!4319 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2155, column: 13)
!4320 = !DILocation(line: 2155, column: 29, scope: !4319, atomGroup: 97, atomRank: 2)
!4321 = !DILocation(line: 2155, column: 29, scope: !4319, atomGroup: 97, atomRank: 1)
!4322 = !DILocation(line: 2156, column: 25, scope: !4323)
!4323 = distinct !DILexicalBlock(scope: !4319, file: !22, line: 2155, column: 39)
!4324 = !DILocation(line: 2156, column: 36, scope: !4323)
!4325 = !DILocation(line: 2156, column: 55, scope: !4323, atomGroup: 99, atomRank: 2)
!4326 = !DILocation(line: 2156, column: 18, scope: !4323, atomGroup: 99, atomRank: 1)
!4327 = !DILocation(line: 2156, column: 90, scope: !4323, atomGroup: 100, atomRank: 2)
!4328 = !DILocation(line: 2156, column: 76, scope: !4323, atomGroup: 100, atomRank: 1)
!4329 = !DILocation(line: 2156, column: 76, scope: !4323)
!4330 = !DILocation(line: 0, scope: !4319)
!4331 = !DILocation(line: 2160, column: 19, scope: !4332)
!4332 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2160, column: 13)
!4333 = !DILocation(line: 2160, column: 25, scope: !4332)
!4334 = !DILocation(line: 2160, column: 25, scope: !4332, atomGroup: 102, atomRank: 2)
!4335 = !DILocation(line: 0, scope: !4332)
!4336 = !DILocation(line: 2160, column: 25, scope: !4332, atomGroup: 102, atomRank: 1)
!4337 = !DILocation(line: 2161, column: 53, scope: !4338)
!4338 = distinct !DILexicalBlock(scope: !4332, file: !22, line: 2160, column: 34)
!4339 = !DILocation(line: 2161, column: 63, scope: !4338)
!4340 = !DILocation(line: 2161, column: 65, scope: !4338)
!4341 = !DILocation(line: 2161, column: 45, scope: !4338)
!4342 = !DILocation(line: 2162, column: 43, scope: !4338)
!4343 = !DILocation(line: 2162, column: 63, scope: !4338)
!4344 = !DILocation(line: 2162, column: 65, scope: !4338)
!4345 = !DILocation(line: 2162, column: 45, scope: !4338)
!4346 = !DILocation(line: 2163, column: 43, scope: !4338)
!4347 = !DILocation(line: 2163, column: 63, scope: !4338)
!4348 = !DILocation(line: 2163, column: 65, scope: !4338)
!4349 = !DILocation(line: 2163, column: 45, scope: !4338)
!4350 = !DILocation(line: 2164, column: 9, scope: !4338)
!4351 = !DILocation(line: 2165, column: 44, scope: !4352)
!4352 = distinct !DILexicalBlock(scope: !4332, file: !22, line: 2164, column: 16)
!4353 = !DILocation(line: 2166, column: 42, scope: !4352)
!4354 = !DILocation(line: 2166, column: 44, scope: !4352)
!4355 = !DILocation(line: 2167, column: 42, scope: !4352)
!4356 = !DILocation(line: 2167, column: 44, scope: !4352)
!4357 = !DILocation(line: 2169, column: 19, scope: !4358)
!4358 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2169, column: 13)
!4359 = !DILocation(line: 2169, column: 30, scope: !4358, atomGroup: 109, atomRank: 2)
!4360 = !DILocation(line: 2169, column: 35, scope: !4358, atomGroup: 109, atomRank: 1)
!4361 = !DILocation(line: 2169, column: 48, scope: !4358)
!4362 = !DILocation(line: 2169, column: 40, scope: !4358, atomGroup: 110, atomRank: 2)
!4363 = !DILocation(line: 2169, column: 35, scope: !4358, atomGroup: 110, atomRank: 1)
!4364 = !DILocation(line: 2170, column: 19, scope: !4365)
!4365 = distinct !DILexicalBlock(scope: !4358, file: !22, line: 2169, column: 58)
!4366 = !DILocation(line: 2170, column: 30, scope: !4365)
!4367 = !DILocation(line: 2170, column: 30, scope: !4365, atomGroup: 111, atomRank: 2)
!4368 = !DILocation(line: 2170, column: 30, scope: !4365, atomGroup: 111, atomRank: 1)
!4369 = !DILocation(line: 2171, column: 9, scope: !4365)
!4370 = !DILocation(line: 2172, column: 38, scope: !3968)
!4371 = !DILocation(line: 2172, column: 40, scope: !3968)
!4372 = !DILocation(line: 2172, column: 44, scope: !3968)
!4373 = !DILocation(line: 2172, column: 21, scope: !3968)
!4374 = !DILocation(line: 2172, column: 23, scope: !3968, atomGroup: 112, atomRank: 1)
!4375 = !DILocation(line: 2173, column: 27, scope: !4376, atomGroup: 113, atomRank: 2)
!4376 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2173, column: 13)
!4377 = !DILocation(line: 2173, column: 37, scope: !4376, atomGroup: 113, atomRank: 1)
!4378 = !DILocation(line: 2173, column: 44, scope: !4376)
!4379 = !DILocation(line: 2173, column: 37, scope: !4376, atomGroup: 114, atomRank: 1)
!4380 = !DILocation(line: 2176, column: 27, scope: !4381, atomGroup: 116, atomRank: 2)
!4381 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2176, column: 13)
!4382 = !DILocation(line: 2176, column: 36, scope: !4381, atomGroup: 116, atomRank: 1)
!4383 = !DILocation(line: 2176, column: 45, scope: !4381)
!4384 = !DILocation(line: 2176, column: 51, scope: !4381, atomGroup: 117, atomRank: 2)
!4385 = !DILocation(line: 2176, column: 36, scope: !4381, atomGroup: 117, atomRank: 1)
!4386 = !DILocation(line: 2177, column: 25, scope: !4387, atomGroup: 118, atomRank: 2)
!4387 = distinct !DILexicalBlock(scope: !4381, file: !22, line: 2176, column: 61)
!4388 = !DILocation(line: 2178, column: 9, scope: !4387)
!4389 = !DILocation(line: 2179, column: 25, scope: !4390, atomGroup: 119, atomRank: 2)
!4390 = distinct !DILexicalBlock(scope: !4381, file: !22, line: 2178, column: 16)
!4391 = !DILocation(line: 0, scope: !4381)
!4392 = !DILocation(line: 2181, column: 25, scope: !3968)
!4393 = !DILocation(line: 2181, scope: !3968, atomGroup: 353, atomRank: 2)
!4394 = !DILocation(line: 2181, column: 34, scope: !4395, atomGroup: 354, atomRank: 1)
!4395 = distinct !DILexicalBlock(scope: !3968, file: !22, line: 2181, column: 9)
!4396 = !DILocation(line: 2181, column: 9, scope: !3968, atomGroup: 355, atomRank: 1)
!4397 = !DILocation(line: 2182, column: 189, scope: !4398)
!4398 = distinct !DILexicalBlock(scope: !4395, file: !22, line: 2181, column: 55)
!4399 = !DILocation(line: 2182, column: 13, scope: !4398)
!4400 = !DILocation(line: 2183, column: 13, scope: !4398)
!4401 = !DILocation(line: 2184, column: 13, scope: !4398)
!4402 = !DILocation(line: 2181, column: 49, scope: !4395)
!4403 = !DILocation(line: 2181, scope: !3968, atomGroup: 120, atomRank: 2)
!4404 = !DILocation(line: 2181, column: 34, scope: !4395, atomGroup: 121, atomRank: 1)
!4405 = !DILocation(line: 2181, column: 9, scope: !3968, atomGroup: 122, atomRank: 1)
!4406 = distinct !{!4406, !4407, !4408}
!4407 = !DILocation(line: 2181, column: 9, scope: !3968)
!4408 = !DILocation(line: 2185, column: 9, scope: !3968)
!4409 = !DILocation(line: 2186, column: 19, scope: !3968)
!4410 = !DILocation(line: 2186, column: 19, scope: !3968, atomGroup: 125, atomRank: 2)
!4411 = !DILocation(line: 2186, column: 19, scope: !3968, atomGroup: 125, atomRank: 1)
!4412 = !DILocation(line: 2187, column: 19, scope: !3976)
!4413 = !DILocation(line: 2187, column: 24, scope: !3976, atomGroup: 126, atomRank: 2)
!4414 = !DILocation(line: 2187, column: 37, scope: !3976, atomGroup: 126, atomRank: 1)
!4415 = !DILocation(line: 2187, column: 47, scope: !3976)
!4416 = !DILocation(line: 2187, column: 53, scope: !3976)
!4417 = !DILocation(line: 2187, column: 53, scope: !3976, atomGroup: 127, atomRank: 2)
!4418 = !DILocation(line: 2187, column: 37, scope: !3976, atomGroup: 127, atomRank: 1)
!4419 = !DILocation(line: 2188, scope: !3975, atomGroup: 356, atomRank: 2)
!4420 = !DILocation(line: 2188, column: 38, scope: !3974, atomGroup: 357, atomRank: 1)
!4421 = !DILocation(line: 2188, column: 13, scope: !3975, atomGroup: 358, atomRank: 1)
!4422 = !DILocation(line: 2189, column: 21, scope: !3973)
!4423 = !DILocation(line: 2189, column: 27, scope: !3973, atomGroup: 131, atomRank: 1)
!4424 = !DILocation(line: 2190, column: 29, scope: !3972)
!4425 = !DILocation(line: 2190, column: 34, scope: !3972, atomGroup: 132, atomRank: 2)
!4426 = !DILocation(line: 2190, column: 34, scope: !3972, atomGroup: 132, atomRank: 1)
!4427 = !DILocation(line: 2190, column: 82, scope: !3971)
!4428 = !DILocation(line: 2190, column: 82, scope: !3971, atomGroup: 133, atomRank: 2)
!4429 = !DILocation(line: 0, scope: !3971)
!4430 = !DILocation(line: 2190, column: 98, scope: !3979, atomGroup: 134, atomRank: 2)
!4431 = !DILocation(line: 2190, scope: !3979)
!4432 = !DILocation(line: 2190, scope: !3979, atomGroup: 135, atomRank: 2)
!4433 = !DILocation(line: 2190, scope: !3979, atomGroup: 136, atomRank: 2)
!4434 = !DILocation(line: 2190, column: 98, scope: !3979, atomGroup: 134, atomRank: 1)
!4435 = !DILocation(line: 0, scope: !3978)
!4436 = !DILocation(line: 2190, column: 162, scope: !4437, atomGroup: 136, atomRank: 1)
!4437 = distinct !DILexicalBlock(scope: !3978, file: !22, line: 2190, column: 156)
!4438 = !DILocation(line: 2190, column: 183, scope: !4439, atomGroup: 137, atomRank: 1)
!4439 = distinct !DILexicalBlock(scope: !4437, file: !22, line: 2190, column: 168)
!4440 = !DILocation(line: 2190, column: 201, scope: !4439, atomGroup: 138, atomRank: 1)
!4441 = !DILocation(line: 2190, column: 206, scope: !4439)
!4442 = !DILocation(line: 2190, column: 228, scope: !4443, atomGroup: 139, atomRank: 1)
!4443 = distinct !DILexicalBlock(scope: !4437, file: !22, line: 2190, column: 213)
!4444 = !DILocation(line: 2190, column: 244, scope: !4443)
!4445 = !DILocation(line: 2190, column: 249, scope: !4443, atomGroup: 140, atomRank: 1)
!4446 = !DILocation(line: 0, scope: !3981)
!4447 = !DILocation(line: 2190, column: 321, scope: !4448, atomGroup: 142, atomRank: 1)
!4448 = distinct !DILexicalBlock(scope: !3981, file: !22, line: 2190, column: 315)
!4449 = !DILocation(line: 2190, column: 342, scope: !4450, atomGroup: 143, atomRank: 1)
!4450 = distinct !DILexicalBlock(scope: !4448, file: !22, line: 2190, column: 327)
!4451 = !DILocation(line: 2190, column: 358, scope: !4450)
!4452 = !DILocation(line: 2190, column: 363, scope: !4450, atomGroup: 144, atomRank: 1)
!4453 = !DILocation(line: 2190, column: 368, scope: !4450)
!4454 = !DILocation(line: 2190, column: 384, scope: !4455)
!4455 = distinct !DILexicalBlock(scope: !4448, file: !22, line: 2190, column: 375)
!4456 = !DILocation(line: 2190, column: 389, scope: !4455, atomGroup: 145, atomRank: 1)
!4457 = !DILocation(line: 2190, column: 423, scope: !4455, atomGroup: 146, atomRank: 2)
!4458 = !DILocation(line: 2190, column: 404, scope: !4455)
!4459 = !DILocation(line: 2190, column: 410, scope: !4455)
!4460 = !DILocation(line: 2190, column: 415, scope: !4455, atomGroup: 146, atomRank: 1)
!4461 = !DILocation(line: 2188, column: 53, scope: !3974)
!4462 = !DILocation(line: 2188, scope: !3975, atomGroup: 128, atomRank: 2)
!4463 = !DILocation(line: 2188, column: 38, scope: !3974, atomGroup: 129, atomRank: 1)
!4464 = !DILocation(line: 2188, column: 13, scope: !3975, atomGroup: 130, atomRank: 1)
!4465 = distinct !{!4465, !4466, !4467}
!4466 = !DILocation(line: 2188, column: 13, scope: !3975)
!4467 = !DILocation(line: 2191, column: 13, scope: !3975)
!4468 = !DILocation(line: 2192, column: 25, scope: !3975, atomGroup: 149, atomRank: 1)
!4469 = !DILocation(line: 2193, column: 22, scope: !3984)
!4470 = !DILocation(line: 2193, column: 27, scope: !3984, atomGroup: 150, atomRank: 2)
!4471 = !DILocation(line: 2193, column: 27, scope: !3984, atomGroup: 150, atomRank: 1)
!4472 = !DILocation(line: 2193, column: 81, scope: !3983)
!4473 = !DILocation(line: 2193, column: 81, scope: !3983, atomGroup: 151, atomRank: 2)
!4474 = !DILocation(line: 0, scope: !3983)
!4475 = !DILocation(line: 2193, column: 97, scope: !3987, atomGroup: 152, atomRank: 2)
!4476 = !DILocation(line: 2193, scope: !3987)
!4477 = !DILocation(line: 2193, scope: !3987, atomGroup: 153, atomRank: 2)
!4478 = !DILocation(line: 2193, scope: !3987, atomGroup: 154, atomRank: 2)
!4479 = !DILocation(line: 2193, column: 97, scope: !3987, atomGroup: 152, atomRank: 1)
!4480 = !DILocation(line: 0, scope: !3986)
!4481 = !DILocation(line: 2193, column: 167, scope: !4482, atomGroup: 154, atomRank: 1)
!4482 = distinct !DILexicalBlock(scope: !3986, file: !22, line: 2193, column: 161)
!4483 = !DILocation(line: 2193, column: 185, scope: !4484, atomGroup: 155, atomRank: 1)
!4484 = distinct !DILexicalBlock(scope: !4482, file: !22, line: 2193, column: 173)
!4485 = !DILocation(line: 2193, column: 200, scope: !4484, atomGroup: 156, atomRank: 1)
!4486 = !DILocation(line: 2193, column: 205, scope: !4484)
!4487 = !DILocation(line: 2193, column: 224, scope: !4488, atomGroup: 157, atomRank: 1)
!4488 = distinct !DILexicalBlock(scope: !4482, file: !22, line: 2193, column: 212)
!4489 = !DILocation(line: 2193, column: 240, scope: !4488)
!4490 = !DILocation(line: 2193, column: 245, scope: !4488, atomGroup: 158, atomRank: 1)
!4491 = !DILocation(line: 0, scope: !3989)
!4492 = !DILocation(line: 2193, column: 323, scope: !4493, atomGroup: 160, atomRank: 1)
!4493 = distinct !DILexicalBlock(scope: !3989, file: !22, line: 2193, column: 317)
!4494 = !DILocation(line: 2193, column: 341, scope: !4495, atomGroup: 161, atomRank: 1)
!4495 = distinct !DILexicalBlock(scope: !4493, file: !22, line: 2193, column: 329)
!4496 = !DILocation(line: 2193, column: 357, scope: !4495)
!4497 = !DILocation(line: 2193, column: 362, scope: !4495, atomGroup: 162, atomRank: 1)
!4498 = !DILocation(line: 2193, column: 367, scope: !4495)
!4499 = !DILocation(line: 2193, column: 383, scope: !4500)
!4500 = distinct !DILexicalBlock(scope: !4493, file: !22, line: 2193, column: 374)
!4501 = !DILocation(line: 2193, column: 388, scope: !4500, atomGroup: 163, atomRank: 1)
!4502 = !DILocation(line: 2193, column: 426, scope: !4500, atomGroup: 164, atomRank: 2)
!4503 = !DILocation(line: 2193, column: 405, scope: !4500)
!4504 = !DILocation(line: 2193, column: 411, scope: !4500)
!4505 = !DILocation(line: 2193, column: 416, scope: !4500, atomGroup: 164, atomRank: 1)
!4506 = !DILocation(line: 2050, column: 50, scope: !3969)
!4507 = !DILocation(line: 2050, column: 50, scope: !3969, atomGroup: 165, atomRank: 2)
!4508 = !DILocation(line: 2050, column: 31, scope: !3969, atomGroup: 18, atomRank: 1)
!4509 = !DILocation(line: 2050, column: 5, scope: !3947, atomGroup: 19, atomRank: 1)
!4510 = distinct !{!4510, !4511, !4512}
!4511 = !DILocation(line: 2050, column: 5, scope: !3947)
!4512 = !DILocation(line: 2195, column: 5, scope: !3947)
!4513 = !DILocation(line: 2196, column: 1, scope: !3947)
!4514 = !DILocation(line: 2196, column: 1, scope: !3947, atomGroup: 167, atomRank: 1)
!4515 = !DISubprogram(name: "EftZap_LoadTex", scope: !22, file: !22, line: 636, type: !3589, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4516 = distinct !DISubprogram(name: "EftZap_PostUpdate", scope: !22, file: !22, line: 1558, type: !2032, scopeLine: 1558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4517, keyInstructions: true)
!4517 = !{!4518}
!4518 = !DILocalVariable(name: "task", arg: 1, scope: !4516, file: !22, line: 1558, type: !1958)
!4519 = !DILocation(line: 0, scope: !4516)
!4520 = !DILocation(line: 1559, column: 1, scope: !4516, atomGroup: 1, atomRank: 1)
!4521 = distinct !DISubprogram(name: "EftZap_Draw", scope: !22, file: !22, line: 1576, type: !2032, scopeLine: 1576, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4522, keyInstructions: true)
!4522 = !{!4523, !4524, !4525, !4526, !4528, !4529, !4530, !4531, !4532, !4533, !4534, !4535, !4536, !4537, !4538, !4539, !4540, !4541, !4542, !4543, !4544, !4545, !4546, !4547, !4548, !4549}
!4523 = !DILocalVariable(name: "task", arg: 1, scope: !4521, file: !22, line: 1576, type: !1958)
!4524 = !DILocalVariable(name: "w", scope: !4521, file: !22, line: 1577, type: !3260)
!4525 = !DILocalVariable(name: "def", scope: !4521, file: !22, line: 1578, type: !3183)
!4526 = !DILocalVariable(name: "set", scope: !4527, file: !22, line: 1583, type: !53)
!4527 = distinct !DILexicalBlock(scope: !4521, file: !22, line: 1582, column: 5)
!4528 = !DILocalVariable(name: "scr", scope: !4527, file: !22, line: 1584, type: !1571)
!4529 = !DILocalVariable(name: "seg", scope: !4527, file: !22, line: 1585, type: !62)
!4530 = !DILocalVariable(name: "view", scope: !4527, file: !22, line: 1586, type: !62)
!4531 = !DILocalVariable(name: "side", scope: !4527, file: !22, line: 1587, type: !62)
!4532 = !DILocalVariable(name: "prevSide", scope: !4527, file: !22, line: 1588, type: !62)
!4533 = !DILocalVariable(name: "pos", scope: !4527, file: !22, line: 1589, type: !1556)
!4534 = !DILocalVariable(name: "prevA", scope: !4527, file: !22, line: 1590, type: !62)
!4535 = !DILocalVariable(name: "prevB", scope: !4527, file: !22, line: 1591, type: !62)
!4536 = !DILocalVariable(name: "p0", scope: !4527, file: !22, line: 1592, type: !62)
!4537 = !DILocalVariable(name: "p1", scope: !4527, file: !22, line: 1593, type: !62)
!4538 = !DILocalVariable(name: "cam", scope: !4527, file: !22, line: 1594, type: !62)
!4539 = !DILocalVariable(name: "half", scope: !4527, file: !22, line: 1595, type: !62)
!4540 = !DILocalVariable(name: "uv", scope: !4527, file: !22, line: 1596, type: !1556)
!4541 = !DILocalVariable(name: "verts", scope: !4527, file: !22, line: 1597, type: !1580)
!4542 = !DILocalVariable(name: "u", scope: !4527, file: !22, line: 1598, type: !3117)
!4543 = !DILocalVariable(name: "line", scope: !4527, file: !22, line: 1599, type: !3307)
!4544 = !DILocalVariable(name: "pt", scope: !4527, file: !22, line: 1600, type: !3139)
!4545 = !DILocalVariable(name: "idx", scope: !4527, file: !22, line: 1601, type: !74)
!4546 = !DILocalVariable(name: "first", scope: !4527, file: !22, line: 1602, type: !74)
!4547 = !DILocalVariable(name: "i", scope: !4527, file: !22, line: 1603, type: !74)
!4548 = !DILocalVariable(name: "width", scope: !4527, file: !22, line: 1604, type: !46)
!4549 = !DILocalVariable(name: "du", scope: !4527, file: !22, line: 1605, type: !46)
!4550 = distinct !DIAssignID()
!4551 = !DILocation(line: 0, scope: !4527)
!4552 = distinct !DIAssignID()
!4553 = distinct !DIAssignID()
!4554 = distinct !DIAssignID()
!4555 = distinct !DIAssignID()
!4556 = distinct !DIAssignID()
!4557 = distinct !DIAssignID()
!4558 = distinct !DIAssignID()
!4559 = distinct !DIAssignID()
!4560 = distinct !DIAssignID()
!4561 = distinct !DIAssignID()
!4562 = distinct !DIAssignID()
!4563 = distinct !DIAssignID()
!4564 = distinct !DIAssignID()
!4565 = !DILocation(line: 0, scope: !4521)
!4566 = !DILocation(line: 1577, column: 43, scope: !4521)
!4567 = !DILocation(line: 1577, column: 43, scope: !4521, atomGroup: 1, atomRank: 2)
!4568 = !DILocation(line: 1578, column: 41, scope: !4521)
!4569 = !DILocation(line: 1578, column: 45, scope: !4521, atomGroup: 2, atomRank: 2)
!4570 = !DILocation(line: 1580, column: 5, scope: !4521)
!4571 = !DILocation(line: 1581, column: 51, scope: !4521)
!4572 = !DILocation(line: 1581, column: 65, scope: !4521)
!4573 = !DILocation(line: 1581, column: 20, scope: !4521)
!4574 = !DILocation(line: 1581, column: 5, scope: !4521)
!4575 = !DILocation(line: 1584, column: 5, scope: !4527)
!4576 = !DILocation(line: 1585, column: 5, scope: !4527)
!4577 = !DILocation(line: 1586, column: 5, scope: !4527)
!4578 = !DILocation(line: 1587, column: 5, scope: !4527)
!4579 = !DILocation(line: 1588, column: 5, scope: !4527)
!4580 = !DILocation(line: 1589, column: 5, scope: !4527)
!4581 = !DILocation(line: 1590, column: 5, scope: !4527)
!4582 = !DILocation(line: 1591, column: 5, scope: !4527)
!4583 = !DILocation(line: 1592, column: 5, scope: !4527)
!4584 = !DILocation(line: 1593, column: 5, scope: !4527)
!4585 = !DILocation(line: 1593, column: 14, scope: !4527, atomGroup: 4, atomRank: 1)
!4586 = distinct !DIAssignID()
!4587 = !DILocation(line: 1594, column: 5, scope: !4527)
!4588 = !DILocation(line: 1594, column: 14, scope: !4527, atomGroup: 5, atomRank: 1)
!4589 = distinct !DIAssignID()
!4590 = !DILocation(line: 1595, column: 5, scope: !4527)
!4591 = !DILocation(line: 1595, column: 14, scope: !4527, atomGroup: 6, atomRank: 1)
!4592 = distinct !DIAssignID()
!4593 = !DILocation(line: 1596, column: 5, scope: !4527)
!4594 = !DILocation(line: 1596, column: 14, scope: !4527, atomGroup: 7, atomRank: 1)
!4595 = distinct !DIAssignID()
!4596 = !DILocation(line: 1597, column: 5, scope: !4527)
!4597 = !DILocation(line: 1597, column: 15, scope: !4527, atomGroup: 8, atomRank: 1)
!4598 = distinct !DIAssignID()
!4599 = !DILocation(line: 1607, column: 212, scope: !4527)
!4600 = !DILocation(line: 1607, column: 226, scope: !4527)
!4601 = !DILocation(line: 1607, column: 181, scope: !4527)
!4602 = !DILocation(line: 1607, column: 5, scope: !4527)
!4603 = !DILocation(line: 1608, column: 20, scope: !4527)
!4604 = !DILocation(line: 1608, scope: !4527, atomGroup: 369, atomRank: 2)
!4605 = !DILocation(line: 1608, column: 31, scope: !4606, atomGroup: 370, atomRank: 1)
!4606 = distinct !DILexicalBlock(scope: !4527, file: !22, line: 1608, column: 5)
!4607 = !DILocation(line: 1608, column: 5, scope: !4527, atomGroup: 371, atomRank: 1)
!4608 = !DILocation(line: 1609, column: 19, scope: !4609)
!4609 = distinct !DILexicalBlock(scope: !4610, file: !22, line: 1609, column: 13)
!4610 = distinct !DILexicalBlock(scope: !4606, file: !22, line: 1608, column: 56)
!4611 = !DILocation(line: 1609, column: 25, scope: !4609)
!4612 = !DILocation(line: 1609, column: 25, scope: !4609, atomGroup: 13, atomRank: 2)
!4613 = !DILocation(line: 1609, column: 25, scope: !4609, atomGroup: 13, atomRank: 1)
!4614 = !DILocation(line: 1610, column: 27, scope: !4615)
!4615 = distinct !DILexicalBlock(scope: !4609, file: !22, line: 1609, column: 33)
!4616 = !DILocation(line: 1610, column: 33, scope: !4615)
!4617 = !DILocation(line: 1610, column: 58, scope: !4615)
!4618 = !DILocation(line: 1610, column: 49, scope: !4615, atomGroup: 14, atomRank: 2)
!4619 = !DILocation(line: 1611, column: 24, scope: !4615)
!4620 = !DILocation(line: 1611, column: 24, scope: !4615, atomGroup: 15, atomRank: 2)
!4621 = !DILocation(line: 1612, column: 22, scope: !4622)
!4622 = distinct !DILexicalBlock(scope: !4615, file: !22, line: 1612, column: 17)
!4623 = !DILocation(line: 1612, column: 28, scope: !4622)
!4624 = !DILocation(line: 1612, column: 28, scope: !4622, atomGroup: 16, atomRank: 2)
!4625 = !DILocation(line: 1612, column: 28, scope: !4622, atomGroup: 16, atomRank: 1)
!4626 = !DILocation(line: 1613, column: 27, scope: !4627, atomGroup: 363, atomRank: 1)
!4627 = distinct !DILexicalBlock(scope: !4628, file: !22, line: 1613, column: 17)
!4628 = distinct !DILexicalBlock(scope: !4622, file: !22, line: 1612, column: 36)
!4629 = !DILocation(line: 1613, column: 17, scope: !4628, atomGroup: 364, atomRank: 1)
!4630 = !DILocation(line: 1614, column: 78, scope: !4631)
!4631 = distinct !DILexicalBlock(scope: !4627, file: !22, line: 1613, column: 48)
!4632 = !DILocation(line: 1614, column: 21, scope: !4631)
!4633 = !DILocation(line: 1615, column: 30, scope: !4634)
!4634 = distinct !DILexicalBlock(scope: !4631, file: !22, line: 1615, column: 25)
!4635 = !DILocation(line: 1615, column: 36, scope: !4634)
!4636 = !DILocation(line: 1615, column: 36, scope: !4634, atomGroup: 19, atomRank: 2)
!4637 = !DILocation(line: 0, scope: !4634)
!4638 = !DILocation(line: 1615, column: 36, scope: !4634, atomGroup: 19, atomRank: 1)
!4639 = !DILocation(line: 1616, column: 25, scope: !4640)
!4640 = distinct !DILexicalBlock(scope: !4634, file: !22, line: 1615, column: 44)
!4641 = !DILocation(line: 1618, column: 21, scope: !4640)
!4642 = !DILocation(line: 1619, column: 25, scope: !4643)
!4643 = distinct !DILexicalBlock(scope: !4634, file: !22, line: 1618, column: 28)
!4644 = !DILocation(line: 1613, column: 42, scope: !4627)
!4645 = !DILocation(line: 1613, column: 42, scope: !4627, atomGroup: 20, atomRank: 2)
!4646 = !DILocation(line: 1613, column: 27, scope: !4627, atomGroup: 17, atomRank: 1)
!4647 = !DILocation(line: 1613, column: 17, scope: !4628, atomGroup: 18, atomRank: 1)
!4648 = distinct !{!4648, !4649, !4650}
!4649 = !DILocation(line: 1613, column: 17, scope: !4628)
!4650 = !DILocation(line: 1622, column: 17, scope: !4628)
!4651 = !DILocation(line: 1629, column: 50, scope: !4652)
!4652 = distinct !DILexicalBlock(scope: !4622, file: !22, line: 1623, column: 20)
!4653 = !DILocation(line: 1629, column: 39, scope: !4652)
!4654 = !DILocation(line: 1629, column: 37, scope: !4652, atomGroup: 27, atomRank: 2)
!4655 = !DILocation(line: 1631, column: 27, scope: !4656, atomGroup: 367, atomRank: 1)
!4656 = distinct !DILexicalBlock(scope: !4652, file: !22, line: 1631, column: 17)
!4657 = !DILocation(line: 1631, column: 17, scope: !4652, atomGroup: 368, atomRank: 1)
!4658 = !DILocation(line: 1630, column: 27, scope: !4652, atomGroup: 28, atomRank: 2)
!4659 = !DILocation(line: 1632, column: 29, scope: !4660)
!4660 = distinct !DILexicalBlock(scope: !4661, file: !22, line: 1632, column: 25)
!4661 = distinct !DILexicalBlock(scope: !4656, file: !22, line: 1631, column: 48)
!4662 = !DILocation(line: 1632, column: 34, scope: !4660, atomGroup: 31, atomRank: 2)
!4663 = !DILocation(line: 1632, column: 34, scope: !4660, atomGroup: 31, atomRank: 1)
!4664 = !DILocation(line: 1633, column: 82, scope: !4665)
!4665 = distinct !DILexicalBlock(scope: !4660, file: !22, line: 1632, column: 40)
!4666 = !DILocation(line: 1633, column: 25, scope: !4665)
!4667 = !DILocation(line: 1634, column: 113, scope: !4665)
!4668 = !DILocation(line: 1634, column: 82, scope: !4665)
!4669 = !DILocation(line: 1634, column: 25, scope: !4665)
!4670 = !DILocation(line: 1635, column: 25, scope: !4665)
!4671 = !DILocation(line: 1636, column: 38, scope: !4665, atomGroup: 32, atomRank: 3)
!4672 = !DILocation(line: 1636, column: 25, scope: !4665, atomGroup: 32, atomRank: 1)
!4673 = !DILocation(line: 1638, column: 29, scope: !4674)
!4674 = distinct !DILexicalBlock(scope: !4665, file: !22, line: 1636, column: 46)
!4675 = !DILocation(line: 1639, column: 29, scope: !4674, atomGroup: 33, atomRank: 1)
!4676 = !DILocation(line: 1641, column: 29, scope: !4674)
!4677 = !DILocation(line: 1642, column: 29, scope: !4674, atomGroup: 34, atomRank: 1)
!4678 = !DILocation(line: 1644, column: 25, scope: !4665)
!4679 = !DILocation(line: 1645, column: 25, scope: !4665)
!4680 = !DILocation(line: 1646, column: 25, scope: !4665)
!4681 = !DILocation(line: 1647, column: 29, scope: !4682, atomGroup: 35, atomRank: 2)
!4682 = distinct !DILexicalBlock(scope: !4665, file: !22, line: 1647, column: 29)
!4683 = !DILocation(line: 1647, column: 29, scope: !4682, atomGroup: 35, atomRank: 1)
!4684 = !DILocation(line: 1648, column: 29, scope: !4685)
!4685 = distinct !DILexicalBlock(scope: !4682, file: !22, line: 1647, column: 36)
!4686 = !DILocation(line: 1649, column: 29, scope: !4685)
!4687 = !DILocation(line: 1651, column: 38, scope: !4685, atomGroup: 37, atomRank: 1)
!4688 = distinct !DIAssignID()
!4689 = !DILocation(line: 1652, column: 38, scope: !4685, atomGroup: 38, atomRank: 1)
!4690 = distinct !DIAssignID()
!4691 = !DILocation(line: 1653, column: 25, scope: !4685)
!4692 = !DILocation(line: 1654, column: 33, scope: !4693)
!4693 = distinct !DILexicalBlock(scope: !4694, file: !22, line: 1654, column: 33)
!4694 = distinct !DILexicalBlock(scope: !4682, file: !22, line: 1653, column: 32)
!4695 = !DILocation(line: 1654, column: 116, scope: !4693, atomGroup: 39, atomRank: 2)
!4696 = !DILocation(line: 1654, column: 116, scope: !4693, atomGroup: 39, atomRank: 1)
!4697 = !DILocation(line: 1655, column: 33, scope: !4698)
!4698 = distinct !DILexicalBlock(scope: !4693, file: !22, line: 1654, column: 126)
!4699 = !DILocation(line: 1656, column: 33, scope: !4698)
!4700 = !DILocation(line: 1657, column: 29, scope: !4698)
!4701 = !DILocation(line: 1658, column: 29, scope: !4694)
!4702 = !DILocation(line: 1659, column: 29, scope: !4694)
!4703 = !DILocation(line: 1661, column: 25, scope: !4665)
!4704 = !DILocation(line: 1662, column: 25, scope: !4665)
!4705 = !DILocation(line: 1663, column: 34, scope: !4665, atomGroup: 40, atomRank: 1)
!4706 = distinct !DIAssignID()
!4707 = !DILocation(line: 1664, column: 34, scope: !4665, atomGroup: 41, atomRank: 1)
!4708 = distinct !DIAssignID()
!4709 = !DILocation(line: 1665, column: 25, scope: !4665)
!4710 = !DILocation(line: 1666, column: 25, scope: !4665)
!4711 = !DILocation(line: 1667, column: 25, scope: !4665)
!4712 = !DILocation(line: 1668, column: 33, scope: !4665, atomGroup: 42, atomRank: 1)
!4713 = distinct !DIAssignID()
!4714 = !DILocation(line: 1669, column: 33, scope: !4665, atomGroup: 43, atomRank: 1)
!4715 = distinct !DIAssignID()
!4716 = !DILocation(line: 1670, column: 33, scope: !4665, atomGroup: 44, atomRank: 1)
!4717 = distinct !DIAssignID()
!4718 = !DILocation(line: 1671, column: 33, scope: !4665, atomGroup: 45, atomRank: 1)
!4719 = distinct !DIAssignID()
!4720 = !DILocation(line: 1672, column: 34, scope: !4721)
!4721 = distinct !DILexicalBlock(scope: !4665, file: !22, line: 1672, column: 29)
!4722 = !DILocation(line: 1672, column: 40, scope: !4721)
!4723 = !DILocation(line: 1672, column: 40, scope: !4721, atomGroup: 46, atomRank: 2)
!4724 = !DILocation(line: 1672, column: 40, scope: !4721, atomGroup: 46, atomRank: 1)
!4725 = !DILocation(line: 1673, column: 29, scope: !4726)
!4726 = distinct !DILexicalBlock(scope: !4721, file: !22, line: 1672, column: 48)
!4727 = !DILocation(line: 1675, column: 33, scope: !4728)
!4728 = distinct !DILexicalBlock(scope: !4729, file: !22, line: 1674, column: 53)
!4729 = distinct !DILexicalBlock(scope: !4726, file: !22, line: 1674, column: 29)
!4730 = !DILocation(line: 1676, column: 33, scope: !4728)
!4731 = !DILocation(line: 1677, column: 33, scope: !4728)
!4732 = !DILocation(line: 1678, column: 349, scope: !4728)
!4733 = !DILocation(line: 1678, column: 344, scope: !4728)
!4734 = !DILocation(line: 1678, column: 366, scope: !4728)
!4735 = !DILocation(line: 1678, column: 372, scope: !4728)
!4736 = !DILocation(line: 1678, column: 379, scope: !4728)
!4737 = !DILocation(line: 1679, column: 112, scope: !4728)
!4738 = !DILocation(line: 1679, column: 124, scope: !4728)
!4739 = !DILocation(line: 1679, column: 120, scope: !4728)
!4740 = !DILocation(line: 1679, column: 132, scope: !4728)
!4741 = !DILocation(line: 1679, column: 57, scope: !4728)
!4742 = !DILocation(line: 1678, column: 33, scope: !4728)
!4743 = !DILocation(line: 1686, column: 26, scope: !4661, atomGroup: 52, atomRank: 2)
!4744 = !DILocation(line: 1682, column: 78, scope: !4745)
!4745 = distinct !DILexicalBlock(scope: !4721, file: !22, line: 1681, column: 32)
!4746 = !DILocation(line: 1682, column: 96, scope: !4745)
!4747 = !DILocation(line: 1682, column: 114, scope: !4745)
!4748 = !DILocation(line: 1683, column: 60, scope: !4745)
!4749 = !DILocation(line: 1683, column: 68, scope: !4745)
!4750 = !DILocation(line: 1683, column: 63, scope: !4745)
!4751 = !DILocation(line: 1683, column: 78, scope: !4745)
!4752 = !DILocation(line: 1683, column: 75, scope: !4745)
!4753 = !DILocation(line: 1683, column: 90, scope: !4745)
!4754 = !DILocation(line: 1683, column: 96, scope: !4745)
!4755 = !DILocation(line: 1683, column: 103, scope: !4745)
!4756 = !DILocation(line: 1683, column: 115, scope: !4745)
!4757 = !DILocation(line: 1683, column: 108, scope: !4745)
!4758 = !DILocation(line: 1682, column: 29, scope: !4745)
!4759 = !DILocation(line: 0, scope: !4652)
!4760 = !DILocation(line: 1687, column: 26, scope: !4661, atomGroup: 53, atomRank: 2)
!4761 = !DILocation(line: 1688, column: 39, scope: !4762)
!4762 = distinct !DILexicalBlock(scope: !4661, file: !22, line: 1688, column: 25)
!4763 = !DILocation(line: 1688, column: 46, scope: !4762)
!4764 = !DILocation(line: 1688, column: 31, scope: !4762, atomGroup: 54, atomRank: 2)
!4765 = !DILocation(line: 1688, column: 25, scope: !4762, atomGroup: 54, atomRank: 1)
!4766 = !DILocation(line: 1691, column: 24, scope: !4661, atomGroup: 56, atomRank: 2)
!4767 = !DILocation(line: 1631, column: 42, scope: !4656, atomGroup: 57, atomRank: 2)
!4768 = !DILocation(line: 1631, column: 27, scope: !4656, atomGroup: 29, atomRank: 1)
!4769 = !DILocation(line: 1631, column: 17, scope: !4652, atomGroup: 30, atomRank: 1)
!4770 = distinct !{!4770, !4771, !4772}
!4771 = !DILocation(line: 1631, column: 17, scope: !4652)
!4772 = !DILocation(line: 1692, column: 17, scope: !4652)
!4773 = !DILocation(line: 1608, column: 50, scope: !4606)
!4774 = !DILocation(line: 1608, scope: !4527, atomGroup: 10, atomRank: 2)
!4775 = !DILocation(line: 1608, column: 31, scope: !4606, atomGroup: 11, atomRank: 1)
!4776 = !DILocation(line: 1608, column: 5, scope: !4527, atomGroup: 12, atomRank: 1)
!4777 = distinct !{!4777, !4778, !4779}
!4778 = !DILocation(line: 1608, column: 5, scope: !4527)
!4779 = !DILocation(line: 1695, column: 5, scope: !4527)
!4780 = !DILocation(line: 1696, column: 5, scope: !4521)
!4781 = !DILocation(line: 1697, column: 5, scope: !4521)
!4782 = !DILocation(line: 1698, column: 1, scope: !4521, atomGroup: 61, atomRank: 1)
!4783 = !DISubprogram(name: "Mtx_MulVec4", scope: !22, file: !22, line: 602, type: !4784, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4784 = !DISubroutineType(types: !4785)
!4785 = !{null, !9, !2579, !9}
!4786 = !DISubprogram(name: "EftPrim_DrawQuadDepth", scope: !22, file: !22, line: 600, type: !4787, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4787 = !DISubroutineType(types: !4788)
!4788 = !{null, !9, !9, !74, !74, !3, !46, !46, !46, !46, !46, !46, !46}
!4789 = distinct !DISubprogram(name: "EftZap_DrawQuad", scope: !22, file: !22, line: 2211, type: !4790, scopeLine: 2212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4793, keyInstructions: true)
!4790 = !DISubroutineType(types: !4791)
!4791 = !{null, !4792, !62, !46, !46, !46, !46, !46, !46, !46, !46, !74, !74, !74, !3491}
!4792 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!4793 = !{!4794, !4795, !4796, !4797, !4798, !4799, !4800, !4801, !4802, !4803, !4804, !4805, !4806, !4807, !4808, !4809, !4810, !4811, !4812, !4813, !4820, !4821, !4822, !4823, !4824}
!4794 = !DILocalVariable(name: "pos", arg: 1, scope: !4789, file: !22, line: 2211, type: !4792)
!4795 = !DILocalVariable(name: "color", arg: 2, scope: !4789, file: !22, line: 2211, type: !62)
!4796 = !DILocalVariable(name: "u0", arg: 3, scope: !4789, file: !22, line: 2211, type: !46)
!4797 = !DILocalVariable(name: "v0", arg: 4, scope: !4789, file: !22, line: 2211, type: !46)
!4798 = !DILocalVariable(name: "u1", arg: 5, scope: !4789, file: !22, line: 2211, type: !46)
!4799 = !DILocalVariable(name: "v1", arg: 6, scope: !4789, file: !22, line: 2211, type: !46)
!4800 = !DILocalVariable(name: "u2", arg: 7, scope: !4789, file: !22, line: 2211, type: !46)
!4801 = !DILocalVariable(name: "v2", arg: 8, scope: !4789, file: !22, line: 2211, type: !46)
!4802 = !DILocalVariable(name: "u3", arg: 9, scope: !4789, file: !22, line: 2211, type: !46)
!4803 = !DILocalVariable(name: "v3", arg: 10, scope: !4789, file: !22, line: 2211, type: !46)
!4804 = !DILocalVariable(name: "layer", arg: 11, scope: !4789, file: !22, line: 2212, type: !74)
!4805 = !DILocalVariable(name: "texIdx", arg: 12, scope: !4789, file: !22, line: 2212, type: !74)
!4806 = !DILocalVariable(name: "front", arg: 13, scope: !4789, file: !22, line: 2212, type: !74)
!4807 = !DILocalVariable(name: "tex", arg: 14, scope: !4789, file: !22, line: 2212, type: !3491)
!4808 = !DILocalVariable(name: "uv", scope: !4789, file: !22, line: 2213, type: !1556)
!4809 = !DILocalVariable(name: "stq", scope: !4789, file: !22, line: 2214, type: !1556)
!4810 = !DILocalVariable(name: "scr", scope: !4789, file: !22, line: 2215, type: !1571)
!4811 = !DILocalVariable(name: "icol", scope: !4789, file: !22, line: 2216, type: !1572)
!4812 = !DILocalVariable(name: "p", scope: !4789, file: !22, line: 2217, type: !226)
!4813 = !DILocalVariable(name: "e", scope: !4789, file: !22, line: 2218, type: !4814)
!4814 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4815, size: 32)
!4815 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAcOtEntry", file: !58, line: 99, baseType: !4816)
!4816 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAcOtEntry", file: !58, line: 96, size: 64, elements: !4817)
!4817 = !{!4818, !4819}
!4818 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !4816, file: !58, line: 97, baseType: !268, size: 32)
!4819 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !4816, file: !58, line: 98, baseType: !268, size: 32, offset: 32)
!4820 = !DILocalVariable(name: "abe", scope: !4789, file: !22, line: 2219, type: !74)
!4821 = !DILocalVariable(name: "ctx", scope: !4789, file: !22, line: 2220, type: !74)
!4822 = !DILocalVariable(name: "l", scope: !4789, file: !22, line: 2221, type: !74)
!4823 = !DILocalVariable(name: "z", scope: !4789, file: !22, line: 2222, type: !74)
!4824 = !DILocalVariable(name: "t", scope: !4789, file: !22, line: 2223, type: !225)
!4825 = distinct !DIAssignID()
!4826 = !DILocation(line: 0, scope: !4789)
!4827 = distinct !DIAssignID()
!4828 = distinct !DIAssignID()
!4829 = distinct !DIAssignID()
!4830 = !DILocation(line: 2213, column: 5, scope: !4789)
!4831 = !DILocation(line: 2214, column: 5, scope: !4789)
!4832 = !DILocation(line: 2215, column: 5, scope: !4789)
!4833 = !DILocation(line: 2216, column: 5, scope: !4789)
!4834 = !DILocation(line: 2225, column: 5, scope: !4789)
!4835 = !DILocation(line: 2226, column: 41, scope: !4789)
!4836 = !DILocation(line: 2226, column: 5, scope: !4789)
!4837 = !DILocation(line: 2227, column: 41, scope: !4789)
!4838 = !DILocation(line: 2227, column: 5, scope: !4789)
!4839 = !DILocation(line: 2228, column: 41, scope: !4789)
!4840 = !DILocation(line: 2228, column: 5, scope: !4789)
!4841 = !DILocation(line: 2229, column: 10, scope: !4842)
!4842 = distinct !DILexicalBlock(scope: !4789, file: !22, line: 2229, column: 9)
!4843 = !DILocation(line: 2229, column: 10, scope: !4842, atomGroup: 2, atomRank: 2)
!4844 = !DILocation(line: 2229, column: 9, scope: !4842, atomGroup: 2, atomRank: 1)
!4845 = !DILocation(line: 2232, column: 41, scope: !4789, atomGroup: 4, atomRank: 2)
!4846 = !DILocation(line: 2233, column: 39, scope: !4789, atomGroup: 5, atomRank: 2)
!4847 = !DILocation(line: 2233, column: 12, scope: !4789, atomGroup: 5, atomRank: 1)
!4848 = !DILocation(line: 2234, column: 11, scope: !4849, atomGroup: 6, atomRank: 2)
!4849 = distinct !DILexicalBlock(scope: !4789, file: !22, line: 2234, column: 9)
!4850 = !DILocation(line: 2234, column: 11, scope: !4849, atomGroup: 6, atomRank: 1)
!4851 = !DILocation(line: 2237, column: 17, scope: !4789, atomGroup: 8, atomRank: 3)
!4852 = !DILocation(line: 2238, column: 49, scope: !4789, atomGroup: 9, atomRank: 2)
!4853 = !DILocation(line: 2238, column: 8, scope: !4789)
!4854 = !DILocation(line: 2238, column: 13, scope: !4789, atomGroup: 9, atomRank: 1)
!4855 = !DILocation(line: 2239, column: 15, scope: !4789, atomGroup: 10, atomRank: 1)
!4856 = !DILocation(line: 2240, column: 8, scope: !4789)
!4857 = !DILocation(line: 2240, column: 13, scope: !4789, atomGroup: 11, atomRank: 1)
!4858 = !DILocation(line: 2241, column: 8, scope: !4789)
!4859 = !DILocation(line: 2241, column: 13, scope: !4789, atomGroup: 12, atomRank: 1)
!4860 = !DILocation(line: 2242, column: 8, scope: !4789)
!4861 = !DILocation(line: 2242, column: 15, scope: !4789, atomGroup: 13, atomRank: 1)
!4862 = !DILocation(line: 2243, column: 32, scope: !4789, atomGroup: 14, atomRank: 2)
!4863 = !DILocation(line: 2243, column: 8, scope: !4789)
!4864 = !DILocation(line: 2243, column: 13, scope: !4789, atomGroup: 14, atomRank: 1)
!4865 = !DILocation(line: 2244, column: 8, scope: !4789)
!4866 = !DILocation(line: 2244, column: 13, scope: !4789, atomGroup: 15, atomRank: 1)
!4867 = !DILocation(line: 2245, column: 17, scope: !4789)
!4868 = !DILocation(line: 2245, column: 21, scope: !4789)
!4869 = !DILocation(line: 2245, column: 28, scope: !4789)
!4870 = !DILocation(line: 2245, column: 19, scope: !4789)
!4871 = !DILocation(line: 2245, column: 32, scope: !4789)
!4872 = !DILocation(line: 2245, column: 39, scope: !4789)
!4873 = !DILocation(line: 2245, column: 30, scope: !4789)
!4874 = !DILocation(line: 2245, column: 43, scope: !4789)
!4875 = !DILocation(line: 2245, column: 50, scope: !4789)
!4876 = !DILocation(line: 2245, column: 41, scope: !4789)
!4877 = !DILocation(line: 2245, column: 53, scope: !4789, atomGroup: 16, atomRank: 2)
!4878 = !DILocation(line: 2246, column: 9, scope: !4879, atomGroup: 17, atomRank: 2)
!4879 = distinct !DILexicalBlock(scope: !4789, file: !22, line: 2246, column: 9)
!4880 = !DILocation(line: 2246, column: 9, scope: !4879, atomGroup: 17, atomRank: 1)
!4881 = !DILocation(line: 2247, column: 18, scope: !4882, atomGroup: 18, atomRank: 1)
!4882 = distinct !DILexicalBlock(scope: !4879, file: !22, line: 2246, column: 16)
!4883 = distinct !DIAssignID()
!4884 = !DILocation(line: 2248, column: 18, scope: !4882, atomGroup: 19, atomRank: 1)
!4885 = distinct !DIAssignID()
!4886 = !DILocation(line: 2249, column: 18, scope: !4882, atomGroup: 20, atomRank: 1)
!4887 = distinct !DIAssignID()
!4888 = !DILocation(line: 2250, column: 18, scope: !4882, atomGroup: 21, atomRank: 1)
!4889 = distinct !DIAssignID()
!4890 = !DILocation(line: 2251, column: 5, scope: !4882)
!4891 = !DILocation(line: 2252, column: 5, scope: !4789)
!4892 = !DILocation(line: 2253, column: 33, scope: !4789)
!4893 = !DILocation(line: 2253, column: 69, scope: !4789)
!4894 = !DILocation(line: 2253, column: 59, scope: !4789, atomGroup: 22, atomRank: 2)
!4895 = !DILocation(line: 2255, column: 11, scope: !4896, atomGroup: 24, atomRank: 1)
!4896 = distinct !DILexicalBlock(scope: !4789, file: !22, line: 2255, column: 9)
!4897 = !DILocation(line: 2258, column: 28, scope: !4789, atomGroup: 26, atomRank: 3)
!4898 = !DILocation(line: 2258, column: 23, scope: !4789, atomGroup: 26, atomRank: 2)
!4899 = !DILocation(line: 2258, column: 8, scope: !4789)
!4900 = !DILocation(line: 2258, column: 21, scope: !4789, atomGroup: 26, atomRank: 1)
!4901 = !DILocation(line: 2259, column: 28, scope: !4789)
!4902 = !DILocation(line: 2259, column: 28, scope: !4789, atomGroup: 27, atomRank: 3)
!4903 = !DILocation(line: 2259, column: 23, scope: !4789, atomGroup: 27, atomRank: 2)
!4904 = !DILocation(line: 2259, column: 19, scope: !4789)
!4905 = !DILocation(line: 2259, column: 21, scope: !4789, atomGroup: 27, atomRank: 1)
!4906 = !DILocation(line: 2260, column: 28, scope: !4789)
!4907 = !DILocation(line: 2260, column: 28, scope: !4789, atomGroup: 28, atomRank: 3)
!4908 = !DILocation(line: 2260, column: 23, scope: !4789, atomGroup: 28, atomRank: 2)
!4909 = !DILocation(line: 2260, column: 19, scope: !4789)
!4910 = !DILocation(line: 2260, column: 21, scope: !4789, atomGroup: 28, atomRank: 1)
!4911 = !DILocation(line: 2261, column: 28, scope: !4789)
!4912 = !DILocation(line: 2261, column: 28, scope: !4789, atomGroup: 29, atomRank: 3)
!4913 = !DILocation(line: 2261, column: 23, scope: !4789, atomGroup: 29, atomRank: 2)
!4914 = !DILocation(line: 2261, column: 19, scope: !4789)
!4915 = !DILocation(line: 2261, column: 21, scope: !4789, atomGroup: 29, atomRank: 1)
!4916 = !DILocation(line: 2262, column: 30, scope: !4789)
!4917 = !DILocation(line: 2262, column: 30, scope: !4789, atomGroup: 30, atomRank: 2)
!4918 = !DILocation(line: 2262, column: 19, scope: !4789)
!4919 = !DILocation(line: 2262, column: 21, scope: !4789, atomGroup: 30, atomRank: 1)
!4920 = !DILocation(line: 2263, column: 5, scope: !4789)
!4921 = !DILocation(line: 2263, column: 21, scope: !4789, atomGroup: 31, atomRank: 1)
!4922 = !DILocation(line: 2264, column: 19, scope: !4789)
!4923 = !DILocation(line: 2264, column: 21, scope: !4789, atomGroup: 32, atomRank: 1)
!4924 = !DILocation(line: 2265, column: 19, scope: !4789)
!4925 = !DILocation(line: 2265, column: 21, scope: !4789, atomGroup: 33, atomRank: 1)
!4926 = !DILocation(line: 2266, column: 19, scope: !4789)
!4927 = !DILocation(line: 2266, column: 21, scope: !4789, atomGroup: 34, atomRank: 1)
!4928 = !DILocation(line: 2267, column: 23, scope: !4789)
!4929 = !DILocation(line: 2267, column: 30, scope: !4789)
!4930 = !DILocation(line: 2267, column: 30, scope: !4789, atomGroup: 35, atomRank: 2)
!4931 = !DILocation(line: 2267, column: 19, scope: !4789)
!4932 = !DILocation(line: 2267, column: 21, scope: !4789, atomGroup: 35, atomRank: 1)
!4933 = !DILocation(line: 2268, column: 5, scope: !4789)
!4934 = !DILocation(line: 2268, column: 21, scope: !4789, atomGroup: 36, atomRank: 1)
!4935 = !DILocation(line: 2269, column: 19, scope: !4789)
!4936 = !DILocation(line: 2269, column: 21, scope: !4789, atomGroup: 37, atomRank: 1)
!4937 = !DILocation(line: 2270, column: 19, scope: !4789)
!4938 = !DILocation(line: 2270, column: 21, scope: !4789, atomGroup: 38, atomRank: 1)
!4939 = !DILocation(line: 2271, column: 19, scope: !4789)
!4940 = !DILocation(line: 2271, column: 21, scope: !4789, atomGroup: 39, atomRank: 1)
!4941 = !DILocation(line: 2272, column: 23, scope: !4789)
!4942 = !DILocation(line: 2272, column: 30, scope: !4789)
!4943 = !DILocation(line: 2272, column: 30, scope: !4789, atomGroup: 40, atomRank: 2)
!4944 = !DILocation(line: 2272, column: 19, scope: !4789)
!4945 = !DILocation(line: 2272, column: 21, scope: !4789, atomGroup: 40, atomRank: 1)
!4946 = !DILocation(line: 2273, column: 5, scope: !4789)
!4947 = !DILocation(line: 2273, column: 21, scope: !4789, atomGroup: 41, atomRank: 1)
!4948 = !DILocation(line: 2274, column: 19, scope: !4789)
!4949 = !DILocation(line: 2274, column: 21, scope: !4789, atomGroup: 42, atomRank: 1)
!4950 = !DILocation(line: 2275, column: 19, scope: !4789)
!4951 = !DILocation(line: 2275, column: 21, scope: !4789, atomGroup: 43, atomRank: 1)
!4952 = !DILocation(line: 2276, column: 19, scope: !4789)
!4953 = !DILocation(line: 2276, column: 21, scope: !4789, atomGroup: 44, atomRank: 1)
!4954 = !DILocation(line: 2277, column: 23, scope: !4789)
!4955 = !DILocation(line: 2277, column: 30, scope: !4789)
!4956 = !DILocation(line: 2277, column: 30, scope: !4789, atomGroup: 45, atomRank: 2)
!4957 = !DILocation(line: 2277, column: 19, scope: !4789)
!4958 = !DILocation(line: 2277, column: 21, scope: !4789, atomGroup: 45, atomRank: 1)
!4959 = !DILocation(line: 2278, column: 27, scope: !4789, atomGroup: 46, atomRank: 2)
!4960 = !DILocation(line: 2278, column: 13, scope: !4789)
!4961 = !DILocation(line: 2278, column: 18, scope: !4789, atomGroup: 46, atomRank: 1)
!4962 = !DILocation(line: 2279, column: 27, scope: !4789)
!4963 = !DILocation(line: 2279, column: 27, scope: !4789, atomGroup: 47, atomRank: 2)
!4964 = !DILocation(line: 2279, column: 16, scope: !4789)
!4965 = !DILocation(line: 2279, column: 18, scope: !4789, atomGroup: 47, atomRank: 1)
!4966 = !DILocation(line: 2280, column: 27, scope: !4789, atomGroup: 48, atomRank: 2)
!4967 = !DILocation(line: 2280, column: 13, scope: !4789)
!4968 = !DILocation(line: 2280, column: 18, scope: !4789, atomGroup: 48, atomRank: 1)
!4969 = !DILocation(line: 2281, column: 27, scope: !4789)
!4970 = !DILocation(line: 2281, column: 27, scope: !4789, atomGroup: 49, atomRank: 2)
!4971 = !DILocation(line: 2281, column: 16, scope: !4789)
!4972 = !DILocation(line: 2281, column: 18, scope: !4789, atomGroup: 49, atomRank: 1)
!4973 = !DILocation(line: 2282, column: 27, scope: !4789, atomGroup: 50, atomRank: 2)
!4974 = !DILocation(line: 2282, column: 13, scope: !4789)
!4975 = !DILocation(line: 2282, column: 18, scope: !4789, atomGroup: 50, atomRank: 1)
!4976 = !DILocation(line: 2283, column: 27, scope: !4789)
!4977 = !DILocation(line: 2283, column: 27, scope: !4789, atomGroup: 51, atomRank: 2)
!4978 = !DILocation(line: 2283, column: 16, scope: !4789)
!4979 = !DILocation(line: 2283, column: 18, scope: !4789, atomGroup: 51, atomRank: 1)
!4980 = !DILocation(line: 2284, column: 27, scope: !4789, atomGroup: 52, atomRank: 2)
!4981 = !DILocation(line: 2284, column: 13, scope: !4789)
!4982 = !DILocation(line: 2284, column: 18, scope: !4789, atomGroup: 52, atomRank: 1)
!4983 = !DILocation(line: 2285, column: 27, scope: !4789)
!4984 = !DILocation(line: 2285, column: 27, scope: !4789, atomGroup: 53, atomRank: 2)
!4985 = !DILocation(line: 2285, column: 16, scope: !4789)
!4986 = !DILocation(line: 2285, column: 18, scope: !4789, atomGroup: 53, atomRank: 1)
!4987 = !DILocation(line: 2286, column: 28, scope: !4789)
!4988 = !DILocation(line: 2286, column: 13, scope: !4789)
!4989 = !DILocation(line: 2286, column: 19, scope: !4789)
!4990 = !DILocation(line: 2286, column: 19, scope: !4789, atomGroup: 54, atomRank: 2)
!4991 = !DILocation(line: 2286, column: 19, scope: !4789, atomGroup: 54, atomRank: 1)
!4992 = !DILocation(line: 2287, column: 28, scope: !4789)
!4993 = !DILocation(line: 2287, column: 19, scope: !4789)
!4994 = !DILocation(line: 2287, column: 19, scope: !4789, atomGroup: 55, atomRank: 2)
!4995 = !DILocation(line: 2287, column: 19, scope: !4789, atomGroup: 55, atomRank: 1)
!4996 = !DILocation(line: 2288, column: 28, scope: !4789)
!4997 = !DILocation(line: 2288, column: 19, scope: !4789)
!4998 = !DILocation(line: 2288, column: 19, scope: !4789, atomGroup: 56, atomRank: 2)
!4999 = !DILocation(line: 2289, column: 19, scope: !4789, atomGroup: 57, atomRank: 2)
!5000 = !DILocation(line: 2289, column: 19, scope: !4789, atomGroup: 57, atomRank: 1)
!5001 = !DILocation(line: 2290, column: 28, scope: !4789)
!5002 = !DILocation(line: 2290, column: 13, scope: !4789)
!5003 = !DILocation(line: 2290, column: 19, scope: !4789)
!5004 = !DILocation(line: 2290, column: 19, scope: !4789, atomGroup: 58, atomRank: 2)
!5005 = !DILocation(line: 2290, column: 19, scope: !4789, atomGroup: 58, atomRank: 1)
!5006 = !DILocation(line: 2291, column: 28, scope: !4789)
!5007 = !DILocation(line: 2291, column: 19, scope: !4789)
!5008 = !DILocation(line: 2291, column: 19, scope: !4789, atomGroup: 59, atomRank: 2)
!5009 = !DILocation(line: 2291, column: 19, scope: !4789, atomGroup: 59, atomRank: 1)
!5010 = !DILocation(line: 2292, column: 28, scope: !4789)
!5011 = !DILocation(line: 2292, column: 19, scope: !4789)
!5012 = !DILocation(line: 2292, column: 19, scope: !4789, atomGroup: 60, atomRank: 2)
!5013 = !DILocation(line: 2293, column: 19, scope: !4789, atomGroup: 61, atomRank: 2)
!5014 = !DILocation(line: 2293, column: 19, scope: !4789, atomGroup: 61, atomRank: 1)
!5015 = !DILocation(line: 2294, column: 28, scope: !4789)
!5016 = !DILocation(line: 2294, column: 13, scope: !4789)
!5017 = !DILocation(line: 2294, column: 19, scope: !4789)
!5018 = !DILocation(line: 2294, column: 19, scope: !4789, atomGroup: 62, atomRank: 2)
!5019 = !DILocation(line: 2294, column: 19, scope: !4789, atomGroup: 62, atomRank: 1)
!5020 = !DILocation(line: 2295, column: 28, scope: !4789)
!5021 = !DILocation(line: 2295, column: 19, scope: !4789)
!5022 = !DILocation(line: 2295, column: 19, scope: !4789, atomGroup: 63, atomRank: 2)
!5023 = !DILocation(line: 2295, column: 19, scope: !4789, atomGroup: 63, atomRank: 1)
!5024 = !DILocation(line: 2296, column: 28, scope: !4789)
!5025 = !DILocation(line: 2296, column: 19, scope: !4789)
!5026 = !DILocation(line: 2296, column: 19, scope: !4789, atomGroup: 64, atomRank: 2)
!5027 = !DILocation(line: 2297, column: 19, scope: !4789, atomGroup: 65, atomRank: 2)
!5028 = !DILocation(line: 2297, column: 19, scope: !4789, atomGroup: 65, atomRank: 1)
!5029 = !DILocation(line: 2298, column: 28, scope: !4789)
!5030 = !DILocation(line: 2298, column: 13, scope: !4789)
!5031 = !DILocation(line: 2298, column: 19, scope: !4789)
!5032 = !DILocation(line: 2298, column: 19, scope: !4789, atomGroup: 66, atomRank: 2)
!5033 = !DILocation(line: 2298, column: 19, scope: !4789, atomGroup: 66, atomRank: 1)
!5034 = !DILocation(line: 2299, column: 28, scope: !4789)
!5035 = !DILocation(line: 2299, column: 19, scope: !4789)
!5036 = !DILocation(line: 2299, column: 19, scope: !4789, atomGroup: 67, atomRank: 2)
!5037 = !DILocation(line: 2299, column: 19, scope: !4789, atomGroup: 67, atomRank: 1)
!5038 = !DILocation(line: 2300, column: 28, scope: !4789)
!5039 = !DILocation(line: 2300, column: 19, scope: !4789)
!5040 = !DILocation(line: 2300, column: 19, scope: !4789, atomGroup: 68, atomRank: 2)
!5041 = !DILocation(line: 2301, column: 19, scope: !4789, atomGroup: 69, atomRank: 2)
!5042 = !DILocation(line: 2301, column: 19, scope: !4789, atomGroup: 69, atomRank: 1)
!5043 = !DILocation(line: 2302, column: 15, scope: !4789, atomGroup: 70, atomRank: 2)
!5044 = !DILocation(line: 2302, column: 8, scope: !4789)
!5045 = !DILocation(line: 2302, column: 13, scope: !4789, atomGroup: 70, atomRank: 1)
!5046 = !DILocation(line: 2303, column: 11, scope: !5047, atomGroup: 71, atomRank: 2)
!5047 = distinct !DILexicalBlock(scope: !4789, file: !22, line: 2303, column: 9)
!5048 = !DILocation(line: 2303, column: 11, scope: !5047, atomGroup: 71, atomRank: 1)
!5049 = !DILocation(line: 2304, column: 14, scope: !5050)
!5050 = distinct !DILexicalBlock(scope: !5047, file: !22, line: 2303, column: 16)
!5051 = !DILocation(line: 2305, column: 5, scope: !5050)
!5052 = !DILocation(line: 2305, column: 18, scope: !5053, atomGroup: 73, atomRank: 2)
!5053 = distinct !DILexicalBlock(scope: !5047, file: !22, line: 2305, column: 16)
!5054 = !DILocation(line: 0, scope: !5053)
!5055 = !DILocation(line: 2305, column: 18, scope: !5053, atomGroup: 73, atomRank: 1)
!5056 = !DILocation(line: 2306, column: 14, scope: !5057)
!5057 = distinct !DILexicalBlock(scope: !5053, file: !22, line: 2305, column: 29)
!5058 = !DILocation(line: 2307, column: 5, scope: !5057)
!5059 = !DILocation(line: 2308, column: 14, scope: !5060)
!5060 = distinct !DILexicalBlock(scope: !5053, file: !22, line: 2307, column: 12)
!5061 = !DILocation(line: 0, scope: !5047)
!5062 = !DILocation(line: 2310, column: 8, scope: !4789)
!5063 = !DILocation(line: 2310, column: 14, scope: !4789)
!5064 = !DILocation(line: 2310, column: 19, scope: !4789, atomGroup: 76, atomRank: 1)
!5065 = !DILocation(line: 2311, column: 13, scope: !4789, atomGroup: 77, atomRank: 1)
!5066 = !DILocation(line: 2312, column: 1, scope: !4789)
!5067 = !DILocation(line: 2312, column: 1, scope: !4789, atomGroup: 78, atomRank: 1)
!5068 = distinct !DISubprogram(name: "EftZap_Reset", scope: !22, file: !22, line: 1701, type: !2032, scopeLine: 1701, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5069, keyInstructions: true)
!5069 = !{!5070}
!5070 = !DILocalVariable(name: "task", arg: 1, scope: !5068, file: !22, line: 1701, type: !1958)
!5071 = !DILocation(line: 0, scope: !5068)
!5072 = !DILocation(line: 1702, column: 5, scope: !5068)
!5073 = !DILocation(line: 1703, column: 1, scope: !5068, atomGroup: 1, atomRank: 1)
!5074 = distinct !DISubprogram(name: "EftZap_Term", scope: !22, file: !22, line: 1734, type: !2032, scopeLine: 1734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5075, keyInstructions: true)
!5075 = !{!5076, !5077, !5078, !5079, !5080, !5087, !5090, !5092, !5095, !5098}
!5076 = !DILocalVariable(name: "task", arg: 1, scope: !5074, file: !22, line: 1734, type: !1958)
!5077 = !DILocalVariable(name: "w", scope: !5074, file: !22, line: 1735, type: !3260)
!5078 = !DILocalVariable(name: "line", scope: !5074, file: !22, line: 1736, type: !3307)
!5079 = !DILocalVariable(name: "pt", scope: !5074, file: !22, line: 1737, type: !3139)
!5080 = !DILocalVariable(name: "prev_", scope: !5081, file: !22, line: 1742, type: !3139)
!5081 = distinct !DILexicalBlock(scope: !5082, file: !22, line: 1742, column: 36)
!5082 = distinct !DILexicalBlock(scope: !5083, file: !22, line: 1742, column: 17)
!5083 = distinct !DILexicalBlock(scope: !5084, file: !22, line: 1740, column: 55)
!5084 = distinct !DILexicalBlock(scope: !5085, file: !22, line: 1740, column: 9)
!5085 = distinct !DILexicalBlock(scope: !5086, file: !22, line: 1739, column: 56)
!5086 = distinct !DILexicalBlock(scope: !5074, file: !22, line: 1739, column: 5)
!5087 = !DILocalVariable(name: "next_", scope: !5088, file: !22, line: 1742, type: !3139)
!5088 = distinct !DILexicalBlock(scope: !5089, file: !22, line: 1742, column: 100)
!5089 = distinct !DILexicalBlock(scope: !5081, file: !22, line: 1742, column: 88)
!5090 = !DILocalVariable(name: "next_", scope: !5091, file: !22, line: 1742, type: !3139)
!5091 = distinct !DILexicalBlock(scope: !5089, file: !22, line: 1742, column: 259)
!5092 = !DILocalVariable(name: "prev_", scope: !5093, file: !22, line: 1745, type: !3307)
!5093 = distinct !DILexicalBlock(scope: !5094, file: !22, line: 1745, column: 29)
!5094 = distinct !DILexicalBlock(scope: !5085, file: !22, line: 1745, column: 13)
!5095 = !DILocalVariable(name: "next_", scope: !5096, file: !22, line: 1745, type: !3307)
!5096 = distinct !DILexicalBlock(scope: !5097, file: !22, line: 1745, column: 99)
!5097 = distinct !DILexicalBlock(scope: !5093, file: !22, line: 1745, column: 87)
!5098 = !DILocalVariable(name: "next_", scope: !5099, file: !22, line: 1745, type: !3307)
!5099 = distinct !DILexicalBlock(scope: !5097, file: !22, line: 1745, column: 255)
!5100 = !DILocation(line: 0, scope: !5074)
!5101 = !DILocation(line: 1735, column: 43, scope: !5074)
!5102 = !DILocation(line: 1735, column: 43, scope: !5074, atomGroup: 1, atomRank: 2)
!5103 = !DILocation(line: 1739, column: 20, scope: !5074)
!5104 = !DILocation(line: 1739, scope: !5074, atomGroup: 377, atomRank: 2)
!5105 = !DILocation(line: 1739, column: 31, scope: !5086, atomGroup: 378, atomRank: 1)
!5106 = !DILocation(line: 1739, column: 5, scope: !5074, atomGroup: 379, atomRank: 1)
!5107 = !DILocation(line: 1740, column: 25, scope: !5085)
!5108 = !DILocation(line: 1740, scope: !5085, atomGroup: 374, atomRank: 2)
!5109 = !DILocation(line: 1740, column: 34, scope: !5084, atomGroup: 375, atomRank: 1)
!5110 = !DILocation(line: 1740, column: 9, scope: !5085, atomGroup: 376, atomRank: 1)
!5111 = !DILocation(line: 1741, column: 17, scope: !5083)
!5112 = !DILocation(line: 1741, column: 23, scope: !5083, atomGroup: 8, atomRank: 1)
!5113 = !DILocation(line: 1742, column: 25, scope: !5082)
!5114 = !DILocation(line: 1742, column: 30, scope: !5082, atomGroup: 9, atomRank: 2)
!5115 = !DILocation(line: 1742, column: 30, scope: !5082, atomGroup: 9, atomRank: 1)
!5116 = !DILocation(line: 1742, column: 78, scope: !5081)
!5117 = !DILocation(line: 1742, column: 78, scope: !5081, atomGroup: 10, atomRank: 2)
!5118 = !DILocation(line: 0, scope: !5081)
!5119 = !DILocation(line: 1742, column: 94, scope: !5089, atomGroup: 11, atomRank: 2)
!5120 = !DILocation(line: 1742, scope: !5089)
!5121 = !DILocation(line: 1742, scope: !5089, atomGroup: 12, atomRank: 2)
!5122 = !DILocation(line: 1742, scope: !5089, atomGroup: 13, atomRank: 2)
!5123 = !DILocation(line: 1742, column: 94, scope: !5089, atomGroup: 11, atomRank: 1)
!5124 = !DILocation(line: 0, scope: !5088)
!5125 = !DILocation(line: 1742, column: 158, scope: !5126, atomGroup: 13, atomRank: 1)
!5126 = distinct !DILexicalBlock(scope: !5088, file: !22, line: 1742, column: 152)
!5127 = !DILocation(line: 1742, column: 179, scope: !5128, atomGroup: 14, atomRank: 1)
!5128 = distinct !DILexicalBlock(scope: !5126, file: !22, line: 1742, column: 164)
!5129 = !DILocation(line: 1742, column: 197, scope: !5128, atomGroup: 15, atomRank: 1)
!5130 = !DILocation(line: 1742, column: 202, scope: !5128)
!5131 = !DILocation(line: 1742, column: 224, scope: !5132, atomGroup: 16, atomRank: 1)
!5132 = distinct !DILexicalBlock(scope: !5126, file: !22, line: 1742, column: 209)
!5133 = !DILocation(line: 1742, column: 240, scope: !5132)
!5134 = !DILocation(line: 1742, column: 245, scope: !5132, atomGroup: 17, atomRank: 1)
!5135 = !DILocation(line: 0, scope: !5091)
!5136 = !DILocation(line: 1742, column: 317, scope: !5137, atomGroup: 19, atomRank: 1)
!5137 = distinct !DILexicalBlock(scope: !5091, file: !22, line: 1742, column: 311)
!5138 = !DILocation(line: 1742, column: 338, scope: !5139, atomGroup: 20, atomRank: 1)
!5139 = distinct !DILexicalBlock(scope: !5137, file: !22, line: 1742, column: 323)
!5140 = !DILocation(line: 1742, column: 354, scope: !5139)
!5141 = !DILocation(line: 1742, column: 359, scope: !5139, atomGroup: 21, atomRank: 1)
!5142 = !DILocation(line: 1742, column: 364, scope: !5139)
!5143 = !DILocation(line: 1742, column: 380, scope: !5144)
!5144 = distinct !DILexicalBlock(scope: !5137, file: !22, line: 1742, column: 371)
!5145 = !DILocation(line: 1742, column: 385, scope: !5144, atomGroup: 22, atomRank: 1)
!5146 = !DILocation(line: 1742, column: 419, scope: !5144, atomGroup: 23, atomRank: 2)
!5147 = !DILocation(line: 1742, column: 400, scope: !5144)
!5148 = !DILocation(line: 1742, column: 406, scope: !5144)
!5149 = !DILocation(line: 1742, column: 411, scope: !5144, atomGroup: 23, atomRank: 1)
!5150 = !DILocation(line: 1740, column: 49, scope: !5084)
!5151 = !DILocation(line: 1740, scope: !5085, atomGroup: 5, atomRank: 2)
!5152 = !DILocation(line: 1740, column: 34, scope: !5084, atomGroup: 6, atomRank: 1)
!5153 = !DILocation(line: 1740, column: 9, scope: !5085, atomGroup: 7, atomRank: 1)
!5154 = distinct !{!5154, !5155, !5156}
!5155 = !DILocation(line: 1740, column: 9, scope: !5085)
!5156 = !DILocation(line: 1743, column: 9, scope: !5085)
!5157 = !DILocation(line: 1744, column: 15, scope: !5085)
!5158 = !DILocation(line: 1744, column: 21, scope: !5085, atomGroup: 26, atomRank: 1)
!5159 = !DILocation(line: 1745, column: 18, scope: !5094)
!5160 = !DILocation(line: 1745, column: 23, scope: !5094, atomGroup: 27, atomRank: 2)
!5161 = !DILocation(line: 1745, column: 23, scope: !5094, atomGroup: 27, atomRank: 1)
!5162 = !DILocation(line: 1745, column: 77, scope: !5093)
!5163 = !DILocation(line: 1745, column: 77, scope: !5093, atomGroup: 28, atomRank: 2)
!5164 = !DILocation(line: 0, scope: !5093)
!5165 = !DILocation(line: 1745, column: 93, scope: !5097, atomGroup: 29, atomRank: 2)
!5166 = !DILocation(line: 1745, scope: !5097)
!5167 = !DILocation(line: 1745, scope: !5097, atomGroup: 30, atomRank: 2)
!5168 = !DILocation(line: 1745, scope: !5097, atomGroup: 31, atomRank: 2)
!5169 = !DILocation(line: 1745, column: 93, scope: !5097, atomGroup: 29, atomRank: 1)
!5170 = !DILocation(line: 0, scope: !5096)
!5171 = !DILocation(line: 1745, column: 163, scope: !5172, atomGroup: 31, atomRank: 1)
!5172 = distinct !DILexicalBlock(scope: !5096, file: !22, line: 1745, column: 157)
!5173 = !DILocation(line: 1745, column: 181, scope: !5174, atomGroup: 32, atomRank: 1)
!5174 = distinct !DILexicalBlock(scope: !5172, file: !22, line: 1745, column: 169)
!5175 = !DILocation(line: 1745, column: 196, scope: !5174, atomGroup: 33, atomRank: 1)
!5176 = !DILocation(line: 1745, column: 201, scope: !5174)
!5177 = !DILocation(line: 1745, column: 220, scope: !5178, atomGroup: 34, atomRank: 1)
!5178 = distinct !DILexicalBlock(scope: !5172, file: !22, line: 1745, column: 208)
!5179 = !DILocation(line: 1745, column: 236, scope: !5178)
!5180 = !DILocation(line: 1745, column: 241, scope: !5178, atomGroup: 35, atomRank: 1)
!5181 = !DILocation(line: 0, scope: !5099)
!5182 = !DILocation(line: 1745, column: 319, scope: !5183, atomGroup: 37, atomRank: 1)
!5183 = distinct !DILexicalBlock(scope: !5099, file: !22, line: 1745, column: 313)
!5184 = !DILocation(line: 1745, column: 337, scope: !5185, atomGroup: 38, atomRank: 1)
!5185 = distinct !DILexicalBlock(scope: !5183, file: !22, line: 1745, column: 325)
!5186 = !DILocation(line: 1745, column: 353, scope: !5185)
!5187 = !DILocation(line: 1745, column: 358, scope: !5185, atomGroup: 39, atomRank: 1)
!5188 = !DILocation(line: 1745, column: 363, scope: !5185)
!5189 = !DILocation(line: 1745, column: 379, scope: !5190)
!5190 = distinct !DILexicalBlock(scope: !5183, file: !22, line: 1745, column: 370)
!5191 = !DILocation(line: 1745, column: 384, scope: !5190, atomGroup: 40, atomRank: 1)
!5192 = !DILocation(line: 1745, column: 422, scope: !5190, atomGroup: 41, atomRank: 2)
!5193 = !DILocation(line: 1745, column: 401, scope: !5190)
!5194 = !DILocation(line: 1745, column: 407, scope: !5190)
!5195 = !DILocation(line: 1745, column: 412, scope: !5190, atomGroup: 41, atomRank: 1)
!5196 = !DILocation(line: 1739, column: 50, scope: !5086)
!5197 = !DILocation(line: 1739, scope: !5074, atomGroup: 2, atomRank: 2)
!5198 = !DILocation(line: 1739, column: 31, scope: !5086, atomGroup: 3, atomRank: 1)
!5199 = !DILocation(line: 1739, column: 5, scope: !5074, atomGroup: 4, atomRank: 1)
!5200 = distinct !{!5200, !5201, !5202}
!5201 = !DILocation(line: 1739, column: 5, scope: !5074)
!5202 = !DILocation(line: 1746, column: 5, scope: !5074)
!5203 = !DILocation(line: 1747, column: 8, scope: !5074)
!5204 = !DILocation(line: 1747, column: 14, scope: !5074, atomGroup: 44, atomRank: 1)
!5205 = !DILocation(line: 1748, column: 1, scope: !5074, atomGroup: 45, atomRank: 1)
!5206 = !DISubprogram(name: "Vec4_Add", scope: !22, file: !22, line: 617, type: !48, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5207 = distinct !DISubprogram(name: "EftZap_InitLine", scope: !22, file: !22, line: 1876, type: !5208, scopeLine: 1876, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !5211, keyInstructions: true)
!5208 = !DISubroutineType(types: !5209)
!5209 = !{!74, !5210, !3487}
!5210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3102, size: 64)
!5211 = !{!5212, !5213, !5214, !5215, !5216, !5217, !5218, !5220, !5222, !5227, !5232, !5235}
!5212 = !DILocalVariable(name: "line", arg: 1, scope: !5207, file: !22, line: 1876, type: !5210)
!5213 = !DILocalVariable(name: "w", arg: 2, scope: !5207, file: !22, line: 1876, type: !3487)
!5214 = !DILocalVariable(name: "def", scope: !5207, file: !22, line: 1877, type: !3183)
!5215 = !DILocalVariable(name: "fps", scope: !5207, file: !22, line: 1878, type: !46)
!5216 = !DILocalVariable(name: "key", scope: !5207, file: !22, line: 1879, type: !85)
!5217 = !DILocalVariable(name: "i", scope: !5207, file: !22, line: 1880, type: !74)
!5218 = !DILocalVariable(name: "life", scope: !5219, file: !22, line: 1945, type: !46)
!5219 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1944, column: 5)
!5220 = !DILocalVariable(name: "colEnd", scope: !5221, file: !22, line: 1952, type: !62)
!5221 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1951, column: 5)
!5222 = !DILocalVariable(name: "pt", scope: !5223, file: !22, line: 2000, type: !3139)
!5223 = distinct !DILexicalBlock(scope: !5224, file: !22, line: 1999, column: 36)
!5224 = distinct !DILexicalBlock(scope: !5225, file: !22, line: 1999, column: 13)
!5225 = distinct !DILexicalBlock(scope: !5226, file: !22, line: 1998, column: 40)
!5226 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1998, column: 5)
!5227 = !DILocalVariable(name: "prev_", scope: !5228, file: !22, line: 2004, type: !3139)
!5228 = distinct !DILexicalBlock(scope: !5229, file: !22, line: 2004, column: 40)
!5229 = distinct !DILexicalBlock(scope: !5230, file: !22, line: 2004, column: 21)
!5230 = distinct !DILexicalBlock(scope: !5231, file: !22, line: 2002, column: 59)
!5231 = distinct !DILexicalBlock(scope: !5223, file: !22, line: 2002, column: 13)
!5232 = !DILocalVariable(name: "next_", scope: !5233, file: !22, line: 2004, type: !3139)
!5233 = distinct !DILexicalBlock(scope: !5234, file: !22, line: 2004, column: 104)
!5234 = distinct !DILexicalBlock(scope: !5228, file: !22, line: 2004, column: 92)
!5235 = !DILocalVariable(name: "next_", scope: !5236, file: !22, line: 2004, type: !3139)
!5236 = distinct !DILexicalBlock(scope: !5234, file: !22, line: 2004, column: 263)
!5237 = distinct !DIAssignID()
!5238 = !DILocation(line: 0, scope: !5221)
!5239 = !DILocation(line: 0, scope: !5207)
!5240 = !DILocation(line: 1877, column: 41, scope: !5207)
!5241 = !DILocation(line: 1877, column: 45, scope: !5207, atomGroup: 1, atomRank: 2)
!5242 = !DILocation(line: 1882, column: 39, scope: !5207)
!5243 = !DILocation(line: 1882, column: 68, scope: !5207)
!5244 = !DILocation(line: 1882, column: 61, scope: !5207)
!5245 = !DILocation(line: 1882, column: 18, scope: !5207)
!5246 = !DILocation(line: 1882, column: 79, scope: !5207, atomGroup: 4, atomRank: 2)
!5247 = !DILocation(line: 1882, column: 11, scope: !5207)
!5248 = !DILocation(line: 1882, column: 16, scope: !5207, atomGroup: 4, atomRank: 1)
!5249 = !DILocation(line: 1883, column: 11, scope: !5207)
!5250 = !DILocation(line: 1883, column: 15, scope: !5207, atomGroup: 5, atomRank: 1)
!5251 = !DILocation(line: 1884, column: 20, scope: !5252, atomGroup: 6, atomRank: 2)
!5252 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1884, column: 9)
!5253 = !DILocation(line: 1884, column: 20, scope: !5252, atomGroup: 6, atomRank: 1)
!5254 = !DILocation(line: 1887, column: 11, scope: !5207)
!5255 = !DILocation(line: 1887, column: 16, scope: !5207, atomGroup: 8, atomRank: 1)
!5256 = !DILocation(line: 1888, column: 11, scope: !5207)
!5257 = !DILocation(line: 1888, column: 16, scope: !5207, atomGroup: 9, atomRank: 1)
!5258 = !DILocation(line: 1889, column: 11, scope: !5207)
!5259 = !DILocation(line: 1889, column: 16, scope: !5207, atomGroup: 10, atomRank: 1)
!5260 = !DILocation(line: 1890, column: 11, scope: !5207)
!5261 = !DILocation(line: 1890, column: 16, scope: !5207, atomGroup: 11, atomRank: 1)
!5262 = !DILocation(line: 1891, column: 39, scope: !5207)
!5263 = !DILocation(line: 1891, column: 66, scope: !5207)
!5264 = !DILocation(line: 1891, column: 59, scope: !5207)
!5265 = !DILocation(line: 1891, column: 20, scope: !5207, atomGroup: 12, atomRank: 2)
!5266 = !DILocation(line: 1891, column: 11, scope: !5207)
!5267 = !DILocation(line: 1891, column: 18, scope: !5207, atomGroup: 12, atomRank: 1)
!5268 = !DILocation(line: 1892, column: 22, scope: !5269, atomGroup: 13, atomRank: 2)
!5269 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1892, column: 9)
!5270 = !DILocation(line: 1892, column: 22, scope: !5269, atomGroup: 13, atomRank: 1)
!5271 = !DILocation(line: 1895, column: 30, scope: !5207)
!5272 = !DILocation(line: 1895, column: 42, scope: !5207)
!5273 = !DILocation(line: 1895, column: 35, scope: !5207, atomGroup: 15, atomRank: 2)
!5274 = !DILocation(line: 1895, column: 11, scope: !5207)
!5275 = !DILocation(line: 1895, column: 22, scope: !5207, atomGroup: 15, atomRank: 1)
!5276 = !DILocation(line: 1896, column: 77, scope: !5207)
!5277 = !DILocation(line: 1896, column: 70, scope: !5207)
!5278 = !DILocation(line: 1896, column: 53, scope: !5207, atomGroup: 16, atomRank: 2)
!5279 = !DILocation(line: 1896, column: 28, scope: !5207)
!5280 = !DILocation(line: 1896, column: 40, scope: !5207, atomGroup: 17, atomRank: 1)
!5281 = !DILocation(line: 1896, column: 11, scope: !5207)
!5282 = !DILocation(line: 1896, column: 20, scope: !5207, atomGroup: 16, atomRank: 1)
!5283 = !DILocation(line: 1897, column: 27, scope: !5207)
!5284 = !DILocation(line: 1897, column: 38, scope: !5207, atomGroup: 18, atomRank: 2)
!5285 = !DILocation(line: 1897, column: 11, scope: !5207)
!5286 = !DILocation(line: 1897, column: 22, scope: !5207, atomGroup: 18, atomRank: 1)
!5287 = !DILocation(line: 1898, column: 25, scope: !5207)
!5288 = !DILocation(line: 1898, column: 34, scope: !5207, atomGroup: 19, atomRank: 2)
!5289 = !DILocation(line: 1898, column: 11, scope: !5207)
!5290 = !DILocation(line: 1898, column: 20, scope: !5207, atomGroup: 19, atomRank: 1)
!5291 = !DILocation(line: 1899, column: 11, scope: !5207)
!5292 = !DILocation(line: 1899, column: 22, scope: !5207, atomGroup: 20, atomRank: 1)
!5293 = !DILocation(line: 1900, column: 52, scope: !5207)
!5294 = !DILocation(line: 1900, column: 34, scope: !5207, atomGroup: 21, atomRank: 2)
!5295 = !DILocation(line: 1900, column: 11, scope: !5207)
!5296 = !DILocation(line: 1900, column: 21, scope: !5207, atomGroup: 21, atomRank: 1)
!5297 = !DILocation(line: 1901, column: 40, scope: !5207)
!5298 = !DILocation(line: 1901, column: 71, scope: !5207)
!5299 = !DILocation(line: 1901, column: 64, scope: !5207)
!5300 = !DILocation(line: 1901, column: 19, scope: !5207)
!5301 = !DILocation(line: 1901, column: 83, scope: !5207, atomGroup: 22, atomRank: 2)
!5302 = !DILocation(line: 1901, column: 11, scope: !5207)
!5303 = !DILocation(line: 1901, column: 17, scope: !5207, atomGroup: 22, atomRank: 1)
!5304 = !DILocation(line: 1902, column: 21, scope: !5207)
!5305 = !DILocation(line: 1902, column: 27, scope: !5207)
!5306 = !DILocation(line: 1902, column: 39, scope: !5207)
!5307 = !DILocation(line: 1902, column: 26, scope: !5207)
!5308 = !DILocation(line: 1902, column: 5, scope: !5207)
!5309 = !DILocation(line: 1903, column: 15, scope: !5310)
!5310 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1903, column: 9)
!5311 = !DILocation(line: 1903, column: 30, scope: !5310, atomGroup: 23, atomRank: 1)
!5312 = !DILocation(line: 1903, column: 60, scope: !5310)
!5313 = !DILocation(line: 1903, column: 72, scope: !5310)
!5314 = !DILocation(line: 1903, column: 72, scope: !5310, atomGroup: 25, atomRank: 2)
!5315 = !DILocation(line: 1903, column: 30, scope: !5310, atomGroup: 25, atomRank: 1)
!5316 = !DILocation(line: 1903, column: 87, scope: !5317)
!5317 = distinct !DILexicalBlock(scope: !5310, file: !22, line: 1903, column: 79)
!5318 = !DILocation(line: 1903, column: 93, scope: !5317)
!5319 = !DILocation(line: 1903, column: 93, scope: !5317, atomGroup: 26, atomRank: 2)
!5320 = !DILocation(line: 1903, column: 93, scope: !5317, atomGroup: 26, atomRank: 1)
!5321 = !DILocation(line: 1903, column: 105, scope: !5317)
!5322 = !DILocation(line: 1904, column: 35, scope: !5207)
!5323 = !DILocation(line: 1904, column: 30, scope: !5207)
!5324 = !DILocation(line: 1904, column: 70, scope: !5207)
!5325 = !DILocation(line: 1904, column: 65, scope: !5207)
!5326 = !DILocation(line: 1904, column: 63, scope: !5207)
!5327 = !DILocation(line: 1904, column: 14, scope: !5207, atomGroup: 27, atomRank: 2)
!5328 = !DILocation(line: 1905, column: 30, scope: !5207)
!5329 = !DILocation(line: 1905, column: 65, scope: !5207)
!5330 = !DILocation(line: 1905, column: 63, scope: !5207)
!5331 = !DILocation(line: 1905, column: 14, scope: !5207, atomGroup: 28, atomRank: 2)
!5332 = !DILocation(line: 1906, column: 30, scope: !5207)
!5333 = !DILocation(line: 1906, column: 65, scope: !5207)
!5334 = !DILocation(line: 1906, column: 63, scope: !5207)
!5335 = !DILocation(line: 1906, column: 14, scope: !5207, atomGroup: 29, atomRank: 2)
!5336 = !DILocation(line: 1907, column: 14, scope: !5337)
!5337 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1907, column: 9)
!5338 = !DILocation(line: 1907, column: 20, scope: !5337)
!5339 = !DILocation(line: 1907, column: 20, scope: !5337, atomGroup: 30, atomRank: 2)
!5340 = !DILocation(line: 1907, column: 20, scope: !5337, atomGroup: 30, atomRank: 1)
!5341 = !DILocation(line: 1910, column: 33, scope: !5207)
!5342 = !DILocation(line: 1910, column: 52, scope: !5207)
!5343 = !DILocation(line: 1910, column: 64, scope: !5207)
!5344 = !DILocation(line: 1910, column: 57, scope: !5207)
!5345 = !DILocation(line: 1910, column: 43, scope: !5207, atomGroup: 32, atomRank: 2)
!5346 = !DILocation(line: 1910, column: 11, scope: !5207)
!5347 = !DILocation(line: 1910, column: 23, scope: !5207, atomGroup: 32, atomRank: 1)
!5348 = !DILocation(line: 1911, column: 33, scope: !5207)
!5349 = !DILocation(line: 1911, column: 81, scope: !5207)
!5350 = !DILocation(line: 1911, column: 74, scope: !5207)
!5351 = !DILocation(line: 1911, column: 57, scope: !5207)
!5352 = !DILocation(line: 1911, column: 43, scope: !5207, atomGroup: 33, atomRank: 2)
!5353 = !DILocation(line: 1911, column: 5, scope: !5207)
!5354 = !DILocation(line: 1911, column: 23, scope: !5207, atomGroup: 33, atomRank: 1)
!5355 = !DILocation(line: 1912, column: 11, scope: !5207)
!5356 = !DILocation(line: 1912, column: 16, scope: !5207, atomGroup: 34, atomRank: 1)
!5357 = !DILocation(line: 1913, column: 15, scope: !5358)
!5358 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1913, column: 9)
!5359 = !DILocation(line: 1913, column: 32, scope: !5358, atomGroup: 35, atomRank: 1)
!5360 = !DILocation(line: 1913, column: 64, scope: !5358)
!5361 = !DILocation(line: 1913, column: 76, scope: !5358)
!5362 = !DILocation(line: 1913, column: 76, scope: !5358, atomGroup: 37, atomRank: 2)
!5363 = !DILocation(line: 1913, column: 32, scope: !5358, atomGroup: 37, atomRank: 1)
!5364 = !DILocation(line: 1913, column: 91, scope: !5365)
!5365 = distinct !DILexicalBlock(scope: !5358, file: !22, line: 1913, column: 83)
!5366 = !DILocation(line: 1913, column: 97, scope: !5365)
!5367 = !DILocation(line: 1913, column: 97, scope: !5365, atomGroup: 38, atomRank: 2)
!5368 = !DILocation(line: 1913, column: 97, scope: !5365, atomGroup: 38, atomRank: 1)
!5369 = !DILocation(line: 1913, column: 109, scope: !5365)
!5370 = !DILocation(line: 1914, column: 35, scope: !5207)
!5371 = !DILocation(line: 1914, column: 30, scope: !5207)
!5372 = !DILocation(line: 1914, column: 74, scope: !5207)
!5373 = !DILocation(line: 1914, column: 69, scope: !5207)
!5374 = !DILocation(line: 1914, column: 67, scope: !5207)
!5375 = !DILocation(line: 1914, column: 14, scope: !5207, atomGroup: 39, atomRank: 2)
!5376 = !DILocation(line: 1915, column: 30, scope: !5207)
!5377 = !DILocation(line: 1915, column: 69, scope: !5207)
!5378 = !DILocation(line: 1915, column: 67, scope: !5207)
!5379 = !DILocation(line: 1915, column: 14, scope: !5207, atomGroup: 40, atomRank: 2)
!5380 = !DILocation(line: 1916, column: 30, scope: !5207)
!5381 = !DILocation(line: 1916, column: 69, scope: !5207)
!5382 = !DILocation(line: 1916, column: 67, scope: !5207)
!5383 = !DILocation(line: 1916, column: 14, scope: !5207, atomGroup: 41, atomRank: 2)
!5384 = !DILocation(line: 1917, column: 14, scope: !5385)
!5385 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1917, column: 9)
!5386 = !DILocation(line: 1917, column: 20, scope: !5385)
!5387 = !DILocation(line: 1917, column: 20, scope: !5385, atomGroup: 42, atomRank: 2)
!5388 = !DILocation(line: 1917, column: 20, scope: !5385, atomGroup: 42, atomRank: 1)
!5389 = !DILocation(line: 1920, column: 35, scope: !5207)
!5390 = !DILocation(line: 1920, column: 54, scope: !5207)
!5391 = !DILocation(line: 1920, column: 66, scope: !5207)
!5392 = !DILocation(line: 1920, column: 59, scope: !5207)
!5393 = !DILocation(line: 1920, column: 45, scope: !5207, atomGroup: 44, atomRank: 2)
!5394 = !DILocation(line: 1920, column: 11, scope: !5207)
!5395 = !DILocation(line: 1920, column: 25, scope: !5207, atomGroup: 44, atomRank: 1)
!5396 = !DILocation(line: 1921, column: 35, scope: !5207)
!5397 = !DILocation(line: 1921, column: 83, scope: !5207)
!5398 = !DILocation(line: 1921, column: 76, scope: !5207)
!5399 = !DILocation(line: 1921, column: 59, scope: !5207)
!5400 = !DILocation(line: 1921, column: 45, scope: !5207, atomGroup: 45, atomRank: 2)
!5401 = !DILocation(line: 1921, column: 5, scope: !5207)
!5402 = !DILocation(line: 1921, column: 25, scope: !5207, atomGroup: 45, atomRank: 1)
!5403 = !DILocation(line: 1922, column: 11, scope: !5207)
!5404 = !DILocation(line: 1922, column: 18, scope: !5207, atomGroup: 46, atomRank: 1)
!5405 = !DILocation(line: 1923, column: 15, scope: !5406)
!5406 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1923, column: 9)
!5407 = !DILocation(line: 1923, column: 30, scope: !5406, atomGroup: 47, atomRank: 1)
!5408 = !DILocation(line: 1923, column: 60, scope: !5406)
!5409 = !DILocation(line: 1923, column: 72, scope: !5406)
!5410 = !DILocation(line: 1923, column: 72, scope: !5406, atomGroup: 49, atomRank: 2)
!5411 = !DILocation(line: 1923, column: 30, scope: !5406, atomGroup: 49, atomRank: 1)
!5412 = !DILocation(line: 1923, column: 87, scope: !5413)
!5413 = distinct !DILexicalBlock(scope: !5406, file: !22, line: 1923, column: 79)
!5414 = !DILocation(line: 1923, column: 93, scope: !5413)
!5415 = !DILocation(line: 1923, column: 93, scope: !5413, atomGroup: 50, atomRank: 2)
!5416 = !DILocation(line: 1923, column: 93, scope: !5413, atomGroup: 50, atomRank: 1)
!5417 = !DILocation(line: 1923, column: 106, scope: !5413)
!5418 = !DILocation(line: 1924, column: 14, scope: !5419)
!5419 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1924, column: 9)
!5420 = !DILocation(line: 1924, column: 31, scope: !5419, atomGroup: 51, atomRank: 1)
!5421 = !DILocation(line: 1924, column: 62, scope: !5419)
!5422 = !DILocation(line: 1924, column: 74, scope: !5419)
!5423 = !DILocation(line: 1924, column: 74, scope: !5419, atomGroup: 53, atomRank: 2)
!5424 = !DILocation(line: 1924, column: 31, scope: !5419, atomGroup: 53, atomRank: 1)
!5425 = !DILocation(line: 1925, column: 15, scope: !5426)
!5426 = distinct !DILexicalBlock(scope: !5419, file: !22, line: 1924, column: 81)
!5427 = !DILocation(line: 1925, column: 21, scope: !5426)
!5428 = !DILocation(line: 1925, column: 21, scope: !5426, atomGroup: 54, atomRank: 2)
!5429 = !DILocation(line: 1925, column: 21, scope: !5426, atomGroup: 54, atomRank: 1)
!5430 = !DILocation(line: 1926, column: 5, scope: !5426)
!5431 = !DILocation(line: 1927, column: 58, scope: !5207)
!5432 = !DILocation(line: 1927, column: 83, scope: !5207)
!5433 = !DILocation(line: 1927, column: 76, scope: !5207)
!5434 = !DILocation(line: 1927, column: 37, scope: !5207)
!5435 = !DILocation(line: 1927, column: 95, scope: !5207)
!5436 = !DILocation(line: 1927, column: 19, scope: !5207, atomGroup: 55, atomRank: 2)
!5437 = !DILocation(line: 1927, column: 11, scope: !5207)
!5438 = !DILocation(line: 1927, column: 17, scope: !5207, atomGroup: 55, atomRank: 1)
!5439 = !DILocation(line: 1928, column: 35, scope: !5207)
!5440 = !DILocation(line: 1928, column: 30, scope: !5207)
!5441 = !DILocation(line: 1928, column: 70, scope: !5207)
!5442 = !DILocation(line: 1928, column: 65, scope: !5207)
!5443 = !DILocation(line: 1928, column: 63, scope: !5207)
!5444 = !DILocation(line: 1928, column: 14, scope: !5207)
!5445 = !DILocation(line: 1928, column: 87, scope: !5207, atomGroup: 56, atomRank: 2)
!5446 = !DILocation(line: 1929, column: 30, scope: !5207)
!5447 = !DILocation(line: 1929, column: 65, scope: !5207)
!5448 = !DILocation(line: 1929, column: 63, scope: !5207)
!5449 = !DILocation(line: 1929, column: 14, scope: !5207)
!5450 = !DILocation(line: 1929, column: 87, scope: !5207, atomGroup: 57, atomRank: 2)
!5451 = !DILocation(line: 1930, column: 30, scope: !5207)
!5452 = !DILocation(line: 1930, column: 65, scope: !5207)
!5453 = !DILocation(line: 1930, column: 63, scope: !5207)
!5454 = !DILocation(line: 1930, column: 14, scope: !5207)
!5455 = !DILocation(line: 1930, column: 87, scope: !5207, atomGroup: 58, atomRank: 2)
!5456 = !DILocation(line: 1931, column: 14, scope: !5457)
!5457 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1931, column: 9)
!5458 = !DILocation(line: 1931, column: 20, scope: !5457)
!5459 = !DILocation(line: 1931, column: 20, scope: !5457, atomGroup: 59, atomRank: 2)
!5460 = !DILocation(line: 1931, column: 20, scope: !5457, atomGroup: 59, atomRank: 1)
!5461 = !DILocation(line: 1934, column: 51, scope: !5207)
!5462 = !DILocation(line: 1934, column: 70, scope: !5207)
!5463 = !DILocation(line: 1934, column: 82, scope: !5207)
!5464 = !DILocation(line: 1934, column: 75, scope: !5207)
!5465 = !DILocation(line: 1934, column: 61, scope: !5207)
!5466 = !DILocation(line: 1934, column: 25, scope: !5207, atomGroup: 61, atomRank: 2)
!5467 = !DILocation(line: 1934, column: 11, scope: !5207)
!5468 = !DILocation(line: 1934, column: 23, scope: !5207, atomGroup: 61, atomRank: 1)
!5469 = !DILocation(line: 1935, column: 51, scope: !5207)
!5470 = !DILocation(line: 1935, column: 70, scope: !5207)
!5471 = !DILocation(line: 1935, column: 99, scope: !5207)
!5472 = !DILocation(line: 1935, column: 92, scope: !5207)
!5473 = !DILocation(line: 1935, column: 75, scope: !5207)
!5474 = !DILocation(line: 1935, column: 61, scope: !5207)
!5475 = !DILocation(line: 1935, column: 25, scope: !5207, atomGroup: 62, atomRank: 2)
!5476 = !DILocation(line: 1935, column: 5, scope: !5207)
!5477 = !DILocation(line: 1935, column: 23, scope: !5207, atomGroup: 62, atomRank: 1)
!5478 = !DILocation(line: 1936, column: 18, scope: !5207, atomGroup: 63, atomRank: 2)
!5479 = !DILocation(line: 1936, column: 11, scope: !5207)
!5480 = !DILocation(line: 1936, column: 16, scope: !5207, atomGroup: 63, atomRank: 1)
!5481 = !DILocation(line: 1937, column: 15, scope: !5482)
!5482 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1937, column: 9)
!5483 = !DILocation(line: 1937, column: 31, scope: !5482, atomGroup: 64, atomRank: 1)
!5484 = !DILocation(line: 1937, column: 62, scope: !5482)
!5485 = !DILocation(line: 1937, column: 74, scope: !5482)
!5486 = !DILocation(line: 1937, column: 74, scope: !5482, atomGroup: 66, atomRank: 2)
!5487 = !DILocation(line: 1937, column: 31, scope: !5482, atomGroup: 66, atomRank: 1)
!5488 = !DILocation(line: 1937, column: 89, scope: !5489)
!5489 = distinct !DILexicalBlock(scope: !5482, file: !22, line: 1937, column: 81)
!5490 = !DILocation(line: 1937, column: 95, scope: !5489)
!5491 = !DILocation(line: 1937, column: 95, scope: !5489, atomGroup: 67, atomRank: 2)
!5492 = !DILocation(line: 1937, column: 95, scope: !5489, atomGroup: 67, atomRank: 1)
!5493 = !DILocation(line: 1937, column: 107, scope: !5489)
!5494 = !DILocation(line: 1938, column: 35, scope: !5207)
!5495 = !DILocation(line: 1938, column: 30, scope: !5207)
!5496 = !DILocation(line: 1938, column: 72, scope: !5207)
!5497 = !DILocation(line: 1938, column: 67, scope: !5207)
!5498 = !DILocation(line: 1938, column: 65, scope: !5207)
!5499 = !DILocation(line: 1938, column: 14, scope: !5207, atomGroup: 68, atomRank: 2)
!5500 = !DILocation(line: 1939, column: 30, scope: !5207)
!5501 = !DILocation(line: 1939, column: 67, scope: !5207)
!5502 = !DILocation(line: 1939, column: 65, scope: !5207)
!5503 = !DILocation(line: 1939, column: 14, scope: !5207, atomGroup: 69, atomRank: 2)
!5504 = !DILocation(line: 1940, column: 30, scope: !5207)
!5505 = !DILocation(line: 1940, column: 67, scope: !5207)
!5506 = !DILocation(line: 1940, column: 65, scope: !5207)
!5507 = !DILocation(line: 1940, column: 14, scope: !5207, atomGroup: 70, atomRank: 2)
!5508 = !DILocation(line: 1941, column: 14, scope: !5509)
!5509 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1941, column: 9)
!5510 = !DILocation(line: 1941, column: 20, scope: !5509)
!5511 = !DILocation(line: 1941, column: 20, scope: !5509, atomGroup: 71, atomRank: 2)
!5512 = !DILocation(line: 1941, column: 20, scope: !5509, atomGroup: 71, atomRank: 1)
!5513 = !DILocation(line: 1945, column: 26, scope: !5219, atomGroup: 73, atomRank: 2)
!5514 = !DILocation(line: 0, scope: !5219)
!5515 = !DILocation(line: 1947, column: 38, scope: !5219)
!5516 = !DILocation(line: 1947, column: 63, scope: !5219)
!5517 = !DILocation(line: 1947, column: 56, scope: !5219)
!5518 = !DILocation(line: 1947, column: 48, scope: !5219, atomGroup: 74, atomRank: 2)
!5519 = !DILocation(line: 1947, column: 15, scope: !5219)
!5520 = !DILocation(line: 1947, column: 28, scope: !5219, atomGroup: 74, atomRank: 1)
!5521 = !DILocation(line: 1948, column: 38, scope: !5219)
!5522 = !DILocation(line: 1948, column: 80, scope: !5219)
!5523 = !DILocation(line: 1948, column: 73, scope: !5219)
!5524 = !DILocation(line: 1948, column: 56, scope: !5219)
!5525 = !DILocation(line: 1948, column: 48, scope: !5219, atomGroup: 75, atomRank: 2)
!5526 = !DILocation(line: 1948, column: 9, scope: !5219)
!5527 = !DILocation(line: 1948, column: 28, scope: !5219, atomGroup: 75, atomRank: 1)
!5528 = !DILocation(line: 1949, column: 15, scope: !5219)
!5529 = !DILocation(line: 1949, column: 21, scope: !5219, atomGroup: 76, atomRank: 1)
!5530 = !DILocation(line: 1952, column: 9, scope: !5221)
!5531 = distinct !DIAssignID()
!5532 = !DILocation(line: 1954, column: 19, scope: !5533)
!5533 = distinct !DILexicalBlock(scope: !5221, file: !22, line: 1954, column: 13)
!5534 = !DILocation(line: 1954, column: 35, scope: !5533, atomGroup: 78, atomRank: 1)
!5535 = !DILocation(line: 1954, column: 66, scope: !5533)
!5536 = !DILocation(line: 1954, column: 78, scope: !5533)
!5537 = !DILocation(line: 1954, column: 78, scope: !5533, atomGroup: 80, atomRank: 2)
!5538 = !DILocation(line: 1954, column: 35, scope: !5533, atomGroup: 80, atomRank: 1)
!5539 = !DILocation(line: 1954, column: 93, scope: !5540)
!5540 = distinct !DILexicalBlock(scope: !5533, file: !22, line: 1954, column: 85)
!5541 = !DILocation(line: 1954, column: 99, scope: !5540)
!5542 = !DILocation(line: 1954, column: 99, scope: !5540, atomGroup: 81, atomRank: 2)
!5543 = !DILocation(line: 1954, column: 99, scope: !5540, atomGroup: 81, atomRank: 1)
!5544 = !DILocation(line: 1954, column: 111, scope: !5540)
!5545 = !DILocation(line: 1955, column: 45, scope: !5221)
!5546 = !DILocation(line: 1955, column: 50, scope: !5221)
!5547 = !DILocation(line: 1955, column: 68, scope: !5221)
!5548 = !DILocation(line: 1955, column: 73, scope: !5221)
!5549 = !DILocation(line: 1955, column: 63, scope: !5221)
!5550 = !DILocation(line: 1955, column: 26, scope: !5221, atomGroup: 82, atomRank: 2)
!5551 = !DILocation(line: 1955, column: 24, scope: !5221, atomGroup: 82, atomRank: 1)
!5552 = !DILocation(line: 1956, column: 50, scope: !5221)
!5553 = !DILocation(line: 1956, column: 73, scope: !5221)
!5554 = !DILocation(line: 1956, column: 63, scope: !5221)
!5555 = !DILocation(line: 1956, column: 26, scope: !5221, atomGroup: 83, atomRank: 2)
!5556 = !DILocation(line: 1956, column: 22, scope: !5221)
!5557 = !DILocation(line: 1956, column: 24, scope: !5221, atomGroup: 83, atomRank: 1)
!5558 = !DILocation(line: 1957, column: 50, scope: !5221)
!5559 = !DILocation(line: 1957, column: 73, scope: !5221)
!5560 = !DILocation(line: 1957, column: 63, scope: !5221)
!5561 = !DILocation(line: 1957, column: 26, scope: !5221, atomGroup: 84, atomRank: 2)
!5562 = !DILocation(line: 1957, column: 22, scope: !5221)
!5563 = !DILocation(line: 1957, column: 24, scope: !5221, atomGroup: 84, atomRank: 1)
!5564 = !DILocation(line: 1958, column: 50, scope: !5221)
!5565 = !DILocation(line: 1958, column: 73, scope: !5221)
!5566 = !DILocation(line: 1958, column: 63, scope: !5221)
!5567 = !DILocation(line: 1958, column: 26, scope: !5221, atomGroup: 85, atomRank: 2)
!5568 = !DILocation(line: 1958, column: 22, scope: !5221)
!5569 = !DILocation(line: 1958, column: 24, scope: !5221, atomGroup: 85, atomRank: 1)
!5570 = !DILocation(line: 1959, column: 39, scope: !5221)
!5571 = !DILocation(line: 1959, column: 44, scope: !5221)
!5572 = !DILocation(line: 1959, column: 62, scope: !5221)
!5573 = !DILocation(line: 1959, column: 67, scope: !5221)
!5574 = !DILocation(line: 1959, column: 57, scope: !5221)
!5575 = !DILocation(line: 1959, column: 20, scope: !5221, atomGroup: 86, atomRank: 2)
!5576 = !DILocation(line: 1959, column: 18, scope: !5221, atomGroup: 86, atomRank: 1)
!5577 = distinct !DIAssignID()
!5578 = !DILocation(line: 1960, column: 44, scope: !5221)
!5579 = !DILocation(line: 1960, column: 67, scope: !5221)
!5580 = !DILocation(line: 1960, column: 57, scope: !5221)
!5581 = !DILocation(line: 1960, column: 20, scope: !5221, atomGroup: 87, atomRank: 2)
!5582 = !DILocation(line: 1960, column: 16, scope: !5221)
!5583 = !DILocation(line: 1960, column: 18, scope: !5221, atomGroup: 87, atomRank: 1)
!5584 = distinct !DIAssignID()
!5585 = !DILocation(line: 1961, column: 44, scope: !5221)
!5586 = !DILocation(line: 1961, column: 67, scope: !5221)
!5587 = !DILocation(line: 1961, column: 57, scope: !5221)
!5588 = !DILocation(line: 1961, column: 20, scope: !5221, atomGroup: 88, atomRank: 2)
!5589 = !DILocation(line: 1961, column: 16, scope: !5221)
!5590 = !DILocation(line: 1961, column: 18, scope: !5221, atomGroup: 88, atomRank: 1)
!5591 = distinct !DIAssignID()
!5592 = !DILocation(line: 1962, column: 16, scope: !5221)
!5593 = !DILocation(line: 1962, column: 18, scope: !5221, atomGroup: 89, atomRank: 1)
!5594 = distinct !DIAssignID()
!5595 = !DILocation(line: 1963, column: 9, scope: !5221)
!5596 = !DILocation(line: 1964, column: 9, scope: !5221)
!5597 = !DILocation(line: 1965, column: 184, scope: !5221)
!5598 = !DILocation(line: 1965, column: 9, scope: !5221)
!5599 = !DILocation(line: 1966, column: 21, scope: !5221)
!5600 = !DILocation(line: 1966, column: 23, scope: !5221, atomGroup: 90, atomRank: 1)
!5601 = !DILocation(line: 1967, column: 196, scope: !5221)
!5602 = !DILocation(line: 1967, column: 9, scope: !5221)
!5603 = !DILocation(line: 1968, column: 5, scope: !5207)
!5604 = !DILocation(line: 1969, column: 14, scope: !5605)
!5605 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1969, column: 9)
!5606 = !DILocation(line: 1969, column: 20, scope: !5605)
!5607 = !DILocation(line: 1969, column: 20, scope: !5605, atomGroup: 91, atomRank: 2)
!5608 = !DILocation(line: 1969, column: 20, scope: !5605, atomGroup: 91, atomRank: 1)
!5609 = !DILocation(line: 1970, column: 29, scope: !5610)
!5610 = distinct !DILexicalBlock(scope: !5605, file: !22, line: 1969, column: 28)
!5611 = !DILocation(line: 1970, column: 38, scope: !5610)
!5612 = !DILocation(line: 1970, column: 42, scope: !5610, atomGroup: 92, atomRank: 2)
!5613 = !DILocation(line: 1970, column: 15, scope: !5610)
!5614 = !DILocation(line: 1970, column: 24, scope: !5610, atomGroup: 92, atomRank: 1)
!5615 = !DILocation(line: 1971, column: 15, scope: !5610)
!5616 = !DILocation(line: 1971, column: 25, scope: !5610, atomGroup: 93, atomRank: 1)
!5617 = !DILocation(line: 1972, column: 28, scope: !5618, atomGroup: 94, atomRank: 2)
!5618 = distinct !DILexicalBlock(scope: !5610, file: !22, line: 1972, column: 13)
!5619 = !DILocation(line: 1972, column: 28, scope: !5618, atomGroup: 94, atomRank: 1)
!5620 = !DILocation(line: 1975, column: 32, scope: !5610)
!5621 = !DILocation(line: 1975, column: 29, scope: !5610)
!5622 = !DILocation(line: 1975, column: 47, scope: !5610)
!5623 = !DILocation(line: 1975, column: 45, scope: !5610, atomGroup: 96, atomRank: 2)
!5624 = !DILocation(line: 1975, column: 15, scope: !5610)
!5625 = !DILocation(line: 1975, column: 27, scope: !5610, atomGroup: 96, atomRank: 1)
!5626 = !DILocation(line: 1976, column: 32, scope: !5610)
!5627 = !DILocation(line: 1976, column: 29, scope: !5610)
!5628 = !DILocation(line: 1976, column: 47, scope: !5610)
!5629 = !DILocation(line: 1976, column: 45, scope: !5610, atomGroup: 97, atomRank: 2)
!5630 = !DILocation(line: 1976, column: 9, scope: !5610)
!5631 = !DILocation(line: 1976, column: 27, scope: !5610, atomGroup: 97, atomRank: 1)
!5632 = !DILocation(line: 1977, column: 32, scope: !5610)
!5633 = !DILocation(line: 1977, column: 29, scope: !5610)
!5634 = !DILocation(line: 1977, column: 47, scope: !5610)
!5635 = !DILocation(line: 1977, column: 45, scope: !5610, atomGroup: 98, atomRank: 2)
!5636 = !DILocation(line: 1977, column: 9, scope: !5610)
!5637 = !DILocation(line: 1977, column: 27, scope: !5610, atomGroup: 98, atomRank: 1)
!5638 = !DILocation(line: 1978, column: 25, scope: !5610, atomGroup: 99, atomRank: 2)
!5639 = !DILocation(line: 1978, column: 15, scope: !5610)
!5640 = !DILocation(line: 1978, column: 23, scope: !5610, atomGroup: 99, atomRank: 1)
!5641 = !DILocation(line: 1979, column: 25, scope: !5610, atomGroup: 100, atomRank: 2)
!5642 = !DILocation(line: 1979, column: 9, scope: !5610)
!5643 = !DILocation(line: 1979, column: 23, scope: !5610, atomGroup: 100, atomRank: 1)
!5644 = !DILocation(line: 1980, column: 25, scope: !5610, atomGroup: 101, atomRank: 2)
!5645 = !DILocation(line: 1980, column: 9, scope: !5610)
!5646 = !DILocation(line: 1980, column: 23, scope: !5610, atomGroup: 101, atomRank: 1)
!5647 = !DILocation(line: 1981, column: 5, scope: !5610)
!5648 = !DILocation(line: 1982, column: 18, scope: !5207)
!5649 = !DILocation(line: 1982, column: 18, scope: !5207, atomGroup: 102, atomRank: 3)
!5650 = !DILocation(line: 1982, column: 5, scope: !5207, atomGroup: 102, atomRank: 1)
!5651 = !DILocation(line: 1984, column: 40, scope: !5652)
!5652 = distinct !DILexicalBlock(scope: !5207, file: !22, line: 1982, column: 26)
!5653 = !DILocation(line: 1984, column: 24, scope: !5652)
!5654 = !DILocation(line: 1984, column: 55, scope: !5652)
!5655 = !DILocation(line: 1984, column: 47, scope: !5652)
!5656 = !DILocation(line: 1984, column: 71, scope: !5652)
!5657 = !DILocation(line: 1984, column: 62, scope: !5652, atomGroup: 103, atomRank: 2)
!5658 = !DILocation(line: 1984, column: 15, scope: !5652)
!5659 = !DILocation(line: 1984, column: 22, scope: !5652, atomGroup: 103, atomRank: 1)
!5660 = !DILocation(line: 1985, column: 40, scope: !5652)
!5661 = !DILocation(line: 1985, column: 24, scope: !5652)
!5662 = !DILocation(line: 1985, column: 55, scope: !5652)
!5663 = !DILocation(line: 1985, column: 47, scope: !5652)
!5664 = !DILocation(line: 1985, column: 71, scope: !5652)
!5665 = !DILocation(line: 1985, column: 62, scope: !5652, atomGroup: 104, atomRank: 2)
!5666 = !DILocation(line: 1985, column: 20, scope: !5652)
!5667 = !DILocation(line: 1985, column: 22, scope: !5652, atomGroup: 104, atomRank: 1)
!5668 = !DILocation(line: 1988, column: 9, scope: !5652, atomGroup: 107, atomRank: 1)
!5669 = !DILocation(line: 1990, column: 61, scope: !5652)
!5670 = !DILocation(line: 1990, column: 75, scope: !5652)
!5671 = !DILocation(line: 1990, column: 40, scope: !5652)
!5672 = !DILocation(line: 1990, column: 84, scope: !5652)
!5673 = !DILocation(line: 1990, column: 22, scope: !5652, atomGroup: 108, atomRank: 2)
!5674 = !DILocation(line: 1990, column: 15, scope: !5652)
!5675 = !DILocation(line: 1990, column: 20, scope: !5652, atomGroup: 108, atomRank: 1)
!5676 = !DILocation(line: 1991, column: 40, scope: !5652)
!5677 = !DILocation(line: 1991, column: 24, scope: !5652)
!5678 = !DILocation(line: 1991, column: 56, scope: !5652)
!5679 = !DILocation(line: 1991, column: 81, scope: !5652)
!5680 = !DILocation(line: 1991, column: 65, scope: !5652)
!5681 = !DILocation(line: 1991, column: 63, scope: !5652)
!5682 = !DILocation(line: 1991, column: 47, scope: !5652)
!5683 = !DILocation(line: 1991, column: 97, scope: !5652)
!5684 = !DILocation(line: 1991, column: 88, scope: !5652, atomGroup: 109, atomRank: 2)
!5685 = !DILocation(line: 1991, column: 15, scope: !5652)
!5686 = !DILocation(line: 1991, column: 22, scope: !5652, atomGroup: 109, atomRank: 1)
!5687 = !DILocation(line: 1992, column: 40, scope: !5652)
!5688 = !DILocation(line: 1992, column: 24, scope: !5652)
!5689 = !DILocation(line: 1992, column: 56, scope: !5652)
!5690 = !DILocation(line: 1992, column: 81, scope: !5652)
!5691 = !DILocation(line: 1992, column: 65, scope: !5652)
!5692 = !DILocation(line: 1992, column: 63, scope: !5652)
!5693 = !DILocation(line: 1992, column: 47, scope: !5652)
!5694 = !DILocation(line: 1992, column: 97, scope: !5652)
!5695 = !DILocation(line: 1992, column: 88, scope: !5652, atomGroup: 110, atomRank: 2)
!5696 = !DILocation(line: 1992, column: 20, scope: !5652)
!5697 = !DILocation(line: 1992, column: 22, scope: !5652, atomGroup: 110, atomRank: 1)
!5698 = !DILocation(line: 1993, column: 40, scope: !5652)
!5699 = !DILocation(line: 1993, column: 24, scope: !5652)
!5700 = !DILocation(line: 1993, column: 54, scope: !5652)
!5701 = !DILocation(line: 1993, column: 46, scope: !5652)
!5702 = !DILocation(line: 1993, column: 70, scope: !5652)
!5703 = !DILocation(line: 1993, column: 61, scope: !5652, atomGroup: 111, atomRank: 2)
!5704 = !DILocation(line: 1995, column: 9, scope: !5652, atomGroup: 113, atomRank: 1)
!5705 = !DILocation(line: 0, scope: !5652)
!5706 = !DILocation(line: 1997, column: 190, scope: !5207)
!5707 = !DILocation(line: 1997, column: 232, scope: !5207)
!5708 = !DILocation(line: 1997, column: 5, scope: !5207)
!5709 = !DILocation(line: 1998, column: 27, scope: !5226)
!5710 = !DILocation(line: 1998, column: 19, scope: !5226, atomGroup: 348, atomRank: 1)
!5711 = !DILocation(line: 1998, column: 5, scope: !5207, atomGroup: 349, atomRank: 1)
!5712 = !DILocation(line: 1998, column: 36, scope: !5226, atomGroup: 140, atomRank: 2)
!5713 = !DILocation(line: 1998, column: 19, scope: !5226, atomGroup: 115, atomRank: 1)
!5714 = !DILocation(line: 1998, column: 5, scope: !5207, atomGroup: 116, atomRank: 1)
!5715 = distinct !{!5715, !5716, !5717}
!5716 = !DILocation(line: 1998, column: 5, scope: !5207)
!5717 = !DILocation(line: 2008, column: 5, scope: !5207)
!5718 = !DILocation(line: 1999, column: 14, scope: !5224)
!5719 = !DILocation(line: 1999, column: 14, scope: !5224, atomGroup: 117, atomRank: 2)
!5720 = !DILocation(line: 1999, column: 13, scope: !5224, atomGroup: 117, atomRank: 1)
!5721 = !DILocation(line: 2002, column: 29, scope: !5223, atomGroup: 118, atomRank: 2)
!5722 = !DILocation(line: 0, scope: !5223)
!5723 = !DILocation(line: 2002, column: 38, scope: !5231, atomGroup: 350, atomRank: 1)
!5724 = !DILocation(line: 2002, column: 13, scope: !5223, atomGroup: 351, atomRank: 1)
!5725 = !DILocation(line: 2003, column: 21, scope: !5230)
!5726 = !DILocation(line: 2003, column: 27, scope: !5230, atomGroup: 121, atomRank: 1)
!5727 = !DILocation(line: 2004, column: 29, scope: !5229)
!5728 = !DILocation(line: 2004, column: 34, scope: !5229, atomGroup: 122, atomRank: 2)
!5729 = !DILocation(line: 2004, column: 34, scope: !5229, atomGroup: 122, atomRank: 1)
!5730 = !DILocation(line: 2004, column: 82, scope: !5228)
!5731 = !DILocation(line: 2004, column: 82, scope: !5228, atomGroup: 123, atomRank: 2)
!5732 = !DILocation(line: 0, scope: !5228)
!5733 = !DILocation(line: 2004, column: 98, scope: !5234, atomGroup: 124, atomRank: 2)
!5734 = !DILocation(line: 2004, scope: !5234)
!5735 = !DILocation(line: 2004, scope: !5234, atomGroup: 125, atomRank: 2)
!5736 = !DILocation(line: 2004, scope: !5234, atomGroup: 126, atomRank: 2)
!5737 = !DILocation(line: 2004, column: 98, scope: !5234, atomGroup: 124, atomRank: 1)
!5738 = !DILocation(line: 0, scope: !5233)
!5739 = !DILocation(line: 2004, column: 162, scope: !5740, atomGroup: 126, atomRank: 1)
!5740 = distinct !DILexicalBlock(scope: !5233, file: !22, line: 2004, column: 156)
!5741 = !DILocation(line: 2004, column: 183, scope: !5742, atomGroup: 127, atomRank: 1)
!5742 = distinct !DILexicalBlock(scope: !5740, file: !22, line: 2004, column: 168)
!5743 = !DILocation(line: 2004, column: 201, scope: !5742, atomGroup: 128, atomRank: 1)
!5744 = !DILocation(line: 2004, column: 206, scope: !5742)
!5745 = !DILocation(line: 2004, column: 228, scope: !5746, atomGroup: 129, atomRank: 1)
!5746 = distinct !DILexicalBlock(scope: !5740, file: !22, line: 2004, column: 213)
!5747 = !DILocation(line: 2004, column: 244, scope: !5746)
!5748 = !DILocation(line: 2004, column: 249, scope: !5746, atomGroup: 130, atomRank: 1)
!5749 = !DILocation(line: 0, scope: !5236)
!5750 = !DILocation(line: 2004, column: 321, scope: !5751, atomGroup: 132, atomRank: 1)
!5751 = distinct !DILexicalBlock(scope: !5236, file: !22, line: 2004, column: 315)
!5752 = !DILocation(line: 2004, column: 342, scope: !5753, atomGroup: 133, atomRank: 1)
!5753 = distinct !DILexicalBlock(scope: !5751, file: !22, line: 2004, column: 327)
!5754 = !DILocation(line: 2004, column: 358, scope: !5753)
!5755 = !DILocation(line: 2004, column: 363, scope: !5753, atomGroup: 134, atomRank: 1)
!5756 = !DILocation(line: 2004, column: 368, scope: !5753)
!5757 = !DILocation(line: 2004, column: 384, scope: !5758)
!5758 = distinct !DILexicalBlock(scope: !5751, file: !22, line: 2004, column: 375)
!5759 = !DILocation(line: 2004, column: 389, scope: !5758, atomGroup: 135, atomRank: 1)
!5760 = !DILocation(line: 2004, column: 423, scope: !5758, atomGroup: 136, atomRank: 2)
!5761 = !DILocation(line: 2004, column: 404, scope: !5758)
!5762 = !DILocation(line: 2004, column: 410, scope: !5758)
!5763 = !DILocation(line: 2004, column: 415, scope: !5758, atomGroup: 136, atomRank: 1)
!5764 = !DILocation(line: 2002, column: 53, scope: !5231)
!5765 = !DILocation(line: 2002, column: 53, scope: !5231, atomGroup: 137, atomRank: 2)
!5766 = !DILocation(line: 2002, column: 38, scope: !5231, atomGroup: 119, atomRank: 1)
!5767 = !DILocation(line: 2002, column: 13, scope: !5223, atomGroup: 120, atomRank: 1)
!5768 = distinct !{!5768, !5769, !5770}
!5769 = !DILocation(line: 2002, column: 13, scope: !5223)
!5770 = !DILocation(line: 2005, column: 13, scope: !5223)
!5771 = !DILocation(line: 2010, column: 1, scope: !5207, atomGroup: 143, atomRank: 1)
!5772 = !DISubprogram(name: "Rand_FloatRange", scope: !22, file: !22, line: 629, type: !5773, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5773 = !DISubroutineType(types: !5774)
!5774 = !{!46, !46, !46}
!5775 = !DISubprogram(name: "Rand_IntRange", scope: !22, file: !22, line: 630, type: !2510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5776 = !DISubprogram(name: "Mtx_Copy", scope: !22, file: !22, line: 627, type: !5777, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5777 = !DISubroutineType(types: !5778)
!5778 = !{null, !2579, !2579}
!5779 = !DISubprogram(name: "EftMath_WrapAngle", scope: !22, file: !22, line: 621, type: !5780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5780 = !DISubroutineType(types: !5781)
!5781 = !{!46, !46}
!5782 = !DISubprogram(name: "Vec4_Clamp", scope: !22, file: !22, line: 628, type: !5783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5783 = !DISubroutineType(types: !5784)
!5784 = !{null, !9, !9, !46, !46}
!5785 = !DISubprogram(name: "Port_cosf", scope: !22, file: !22, line: 620, type: !2513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5786 = !DISubprogram(name: "Port_sinf", scope: !22, file: !22, line: 619, type: !2513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5787 = !DISubprogram(name: "EftZap_AddNode", scope: !22, file: !22, line: 634, type: !5788, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5788 = !DISubroutineType(types: !5789)
!5789 = !{!74, !5210}
!5790 = !DISubprogram(name: "Mathf_Asin", scope: !22, file: !22, line: 623, type: !5780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5791 = !DISubprogram(name: "Port_atan2f", scope: !22, file: !22, line: 622, type: !5792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5792 = !DISubroutineType(types: !5793)
!5793 = !{!15, !46, !46}
!5794 = !DISubprogram(name: "Mtx_RotateX", scope: !22, file: !22, line: 624, type: !5795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5795 = !DISubroutineType(types: !5796)
!5796 = !{null, !2579, !2579, !46}
!5797 = !DISubprogram(name: "Mtx_RotateY", scope: !22, file: !22, line: 625, type: !5795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5798 = !DISubprogram(name: "Mtx_Translate", scope: !22, file: !22, line: 626, type: !5799, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5799 = !DISubroutineType(types: !5800)
!5800 = !{null, !2579, !2579, !9}
!5801 = !DISubprogram(name: "Vec4_Set", scope: !22, file: !22, line: 603, type: !5802, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5802 = !DISubroutineType(types: !5803)
!5803 = !{null, !9, !46, !46, !46, !46}
!5804 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !22, file: !22, line: 604, type: !5805, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5805 = !DISubroutineType(types: !5806)
!5806 = !{!74, !1740, !9, !9, !9, !74}
!5807 = !DISubprogram(name: "Vec4_ToInt", scope: !22, file: !22, line: 605, type: !5808, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5808 = !DISubroutineType(types: !5809)
!5809 = !{null, !1740, !9}

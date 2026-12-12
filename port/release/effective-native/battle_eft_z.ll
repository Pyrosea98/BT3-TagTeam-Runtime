; ModuleID = '/src/port/build/gen/src/src/battle/eft_z.c'
source_filename = "/src/port/build/gen/src/src/battle/eft_z.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%union.EftZVec = type { [4 x float] }
%struct.EftYTex = type { i64, i64 }
%union.EftYVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%struct.EftYVecU = type { float, float, float, float }
%struct.EftYScr = type { i32, i32, i32, i32 }
%struct.EftYCol = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftYClipVtx = type { [48 x i8] }
%struct.EftBillArg = type { %union.EftZVec, %union.EftZVec, i32, i32, float, float, i32, i32, i32, [4 x i8] }
%struct.EftGndDustArg = type { %union.EftZVec, %union.EftZVec, %union.EftZVec, [4 x i8], [4 x i8], i8, i8, i8, i8, i16, i16, i16, i16, i16, i16, float, float, float, float, float, float, float, [12 x i8] }
%struct.EftGndDustPart = type { %struct.ListNode, [8 x i8], %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, [4 x i8], [4 x i8], i16, i16, i16, i16, i16, i16, float, float, float, float, float, float, i32 }
%struct.ListNode = type { i32, i32 }
%struct.Vec4 = type { float, float, float, float }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftBillUnused = external local_unnamed_addr global i32, align 4
@gEftBillList = external local_unnamed_addr global i32, align 4
@D_002C40F0 = external global [0 x i32], align 4
@gEftGndDust = external local_unnamed_addr global i32, align 4
@gEftGndDustList = external local_unnamed_addr global i32, align 4
@D_002C4120 = external global [0 x i32], align 4
@D_002C4138 = external global [0 x i32], align 4
@D_002C4150 = external global [0 x i32], align 4
@D_002C4168 = external global [0 x i32], align 4
@D_002C4180 = external global [0 x i32], align 4
@D_002C4198 = external global [0 x i32], align 4
@__const.EftGndDust_SpawnImpact.up = private unnamed_addr constant %union.EftZVec { [4 x float] [float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00] }, align 16
@switch.table.EftGndDust_Create = private unnamed_addr constant [6 x ptr] [ptr @D_002C4120, ptr @D_002C4138, ptr @D_002C4150, ptr @D_002C4168, ptr @D_002C4180, ptr @D_002C4198], align 8

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftLine_SetTex(ptr noundef writeonly captures(none) initializes((36, 40), (280, 312)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !327 {
    #dbg_value(ptr %0, !451, !DIExpression(), !455)
    #dbg_value(ptr %1, !452, !DIExpression(), !455)
    #dbg_value(i32 %2, !453, !DIExpression(), !455)
    #dbg_value(i32 %3, !454, !DIExpression(), !455)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !456
  %6 = sext i32 %2 to i64, !dbg !457
  %7 = getelementptr inbounds %struct.EftYTex, ptr %1, i64 %6, !dbg !457
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !dbg !458
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !459
  %9 = sext i32 %3 to i64, !dbg !460
  %10 = getelementptr inbounds %struct.EftYTex, ptr %1, i64 %9, !dbg !460
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %10, i64 16, i1 false), !dbg !461
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !462
  store i32 %3, ptr %11, align 4, !dbg !463
  ret void, !dbg !464
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLine_LoadTex(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !465 {
    #dbg_value(ptr %0, !470, !DIExpression(), !472)
    #dbg_value(ptr %1, !471, !DIExpression(), !472)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !473
  %4 = load ptr addrspace(271), ptr %3, align 16, !dbg !473
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !475
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !475
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !476
  %8 = load i32, ptr %7, align 4, !dbg !476
  %9 = shl nuw i32 1, %8, !dbg !477
  %10 = and i32 %9, %6, !dbg !478
  %11 = icmp eq i32 %10, 0, !dbg !479
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !480
  br i1 %11, label %13, label %30, !dbg !481

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !482
  %15 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %14, i32 noundef 1, i32 noundef 0) #10, !dbg !484
  store i64 %15, ptr %12, align 8, !dbg !485
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !486
  %17 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %16) #10, !dbg !487
  %18 = shl i64 %17, 37, !dbg !488
  %19 = load i64, ptr %12, align 8, !dbg !489
  %20 = or i64 %19, %18, !dbg !490
  store i64 %20, ptr %12, align 8, !dbg !491
  %21 = load ptr addrspace(271), ptr %3, align 16, !dbg !492
  %22 = load i32, ptr %7, align 4, !dbg !493
  %23 = getelementptr inbounds %struct.EftYTex, ptr addrspace(271) %21, i32 %22, !dbg !494
  store i64 %20, ptr addrspace(271) %23, align 8, !dbg !495
  %24 = load i32, ptr %7, align 4, !dbg !496
  %25 = shl nuw i32 1, %24, !dbg !497
  %26 = load ptr addrspace(271), ptr %3, align 16, !dbg !498
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 260, !dbg !499
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !500
  %29 = or i32 %28, %25, !dbg !501
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !502
  br label %33, !dbg !503

30:                                               ; preds = %2
  %31 = getelementptr inbounds %struct.EftYTex, ptr addrspace(271) %4, i32 %8, !dbg !504
  %32 = load i64, ptr addrspace(271) %31, align 8, !dbg !506
  store i64 %32, ptr %12, align 8, !dbg !507
  br label %33

33:                                               ; preds = %30, %13
  ret void, !dbg !508
}

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !513 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLine_SetKey(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #2 !dbg !516 {
    #dbg_value(ptr %0, !521, !DIExpression(), !530)
    #dbg_value(ptr %1, !522, !DIExpression(), !530)
    #dbg_value(i32 %2, !523, !DIExpression(), !530)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !531
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !532
    #dbg_value(ptr addrspace(271) %5, !527, !DIExpression(), !530)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !533
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !534
    #dbg_value(ptr addrspace(271) %7, !528, !DIExpression(), !530)
  %8 = getelementptr inbounds %union.EftYVec, ptr addrspace(271) %7, i32 %2, !dbg !535
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !536
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %9) #10, !dbg !537
    #dbg_value(i32 0, !529, !DIExpression(), !530)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48
  %11 = getelementptr inbounds [2 x float], ptr addrspace(271) %10, i32 %2
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72
  %13 = getelementptr inbounds [2 x float], ptr addrspace(271) %12, i32 %2
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96
  %15 = getelementptr inbounds [2 x float], ptr addrspace(271) %14, i32 %2
    #dbg_value(i64 0, !529, !DIExpression(), !530)
  %16 = load float, ptr addrspace(271) %11, align 4, !dbg !538
    #dbg_value(float %16, !524, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !530)
  %17 = load float, ptr addrspace(271) %13, align 4, !dbg !541
    #dbg_value(float %17, !525, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !530)
  %18 = load float, ptr addrspace(271) %15, align 4, !dbg !542
    #dbg_value(float %18, !526, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !530)
    #dbg_value(i64 1, !529, !DIExpression(), !530)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !543
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !544
    #dbg_value(float %20, !524, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !530)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !545
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !546
    #dbg_value(float %22, !525, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !530)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !547
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !548
    #dbg_value(float %24, !526, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !530)
    #dbg_value(i64 2, !529, !DIExpression(), !530)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !549
  store float %16, ptr %25, align 16, !dbg !550
  %26 = fsub float %20, %16, !dbg !551
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !552
  store float %26, ptr %27, align 4, !dbg !553
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !554
  store float %17, ptr %28, align 4, !dbg !555
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !556
  store float %18, ptr %29, align 8, !dbg !557
  %30 = fsub float %22, %17, !dbg !558
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !559
  store float %30, ptr %31, align 16, !dbg !560
  %32 = fsub float %24, %18, !dbg !561
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !562
  store float %32, ptr %33, align 4, !dbg !563
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 120, !dbg !564
  %35 = getelementptr inbounds float, ptr addrspace(271) %34, i32 %2, !dbg !565
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !565
  %37 = fmul float %36, 3.000000e+01, !dbg !566
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !567
  store float %37, ptr %38, align 8, !dbg !568
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !569
  %40 = getelementptr inbounds float, ptr addrspace(271) %39, i32 %2, !dbg !570
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !570
  %42 = fmul float %41, 0x400921FB40000000, !dbg !571
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !572
  store float %42, ptr %43, align 4, !dbg !573
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !574
  %45 = getelementptr inbounds float, ptr addrspace(271) %44, i32 %2, !dbg !575
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !576
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !577
  store float %46, ptr %47, align 16, !dbg !578
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !579
  %49 = getelementptr inbounds float, ptr addrspace(271) %48, i32 %2, !dbg !580
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !581
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !582
  store float %50, ptr %51, align 4, !dbg !583
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !584
  %53 = getelementptr inbounds float, ptr addrspace(271) %52, i32 %2, !dbg !585
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !586
    #dbg_value(float %54, !524, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !530)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76, !dbg !587
  %56 = getelementptr inbounds float, ptr addrspace(271) %55, i32 %2, !dbg !588
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !589
    #dbg_value(float %57, !524, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !530)
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !590
  store float %54, ptr %58, align 8, !dbg !591
  %59 = fsub float %57, %54, !dbg !592
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !593
  store float %59, ptr %60, align 4, !dbg !594
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !595
  %62 = getelementptr inbounds float, ptr addrspace(271) %61, i32 %2, !dbg !596
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !596
  %64 = fmul float %63, 3.000000e+01, !dbg !597
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !598
  store float %64, ptr %65, align 16, !dbg !599
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !600
  %67 = getelementptr inbounds float, ptr addrspace(271) %66, i32 %2, !dbg !601
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !602
    #dbg_value(float %68, !524, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !530)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !603
  %70 = getelementptr inbounds float, ptr addrspace(271) %69, i32 %2, !dbg !604
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !605
    #dbg_value(float %71, !524, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !530)
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !606
  store float %68, ptr %72, align 4, !dbg !607
  %73 = fsub float %71, %68, !dbg !608
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !609
  store float %73, ptr %74, align 8, !dbg !610
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 124, !dbg !611
  %76 = getelementptr inbounds float, ptr addrspace(271) %75, i32 %2, !dbg !612
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !612
  %78 = fmul float %77, 3.000000e+01, !dbg !613
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !614
  store float %78, ptr %79, align 4, !dbg !615
  ret void, !dbg !616
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat
declare !dbg !617 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLine_Animate(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !621 {
  %2 = alloca %union.EftYVec, align 16, !DIAssignID !638
    #dbg_assign(i1 poison, !626, !DIExpression(), !638, ptr %2, !DIExpression(), !639)
    #dbg_value(ptr %0, !625, !DIExpression(), !639)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !640
    #dbg_value(ptr addrspace(271) poison, !630, !DIExpression(), !639)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !641
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !642
    #dbg_value(ptr addrspace(271) %4, !632, !DIExpression(), !639)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !643
  %6 = load ptr addrspace(271), ptr %5, align 8, !dbg !644
    #dbg_value(ptr addrspace(271) %6, !633, !DIExpression(), !639)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !645
  %8 = load float, ptr %7, align 4, !dbg !645
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !647
  %10 = load float, ptr %9, align 4, !dbg !647
  %11 = fcmp olt float %8, %10, !dbg !648
  br i1 %11, label %12, label %14, !dbg !649

12:                                               ; preds = %1
  %13 = fdiv float %8, %10, !dbg !650
    #dbg_value(float %13, !634, !DIExpression(), !639)
    #dbg_value(i32 0, !635, !DIExpression(), !639)
    #dbg_value(i32 1, !636, !DIExpression(), !639)
  br label %20, !dbg !652

14:                                               ; preds = %1
  %15 = fsub float %8, %10, !dbg !653
    #dbg_value(float %15, !634, !DIExpression(), !639)
    #dbg_value(i32 1, !635, !DIExpression(), !639)
    #dbg_value(i32 2, !636, !DIExpression(), !639)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !655
  %17 = load float, ptr %16, align 16, !dbg !655
  %18 = fsub float %17, %10, !dbg !656
  %19 = fdiv float %15, %18, !dbg !657
    #dbg_value(float %19, !634, !DIExpression(), !639)
  br label %20

20:                                               ; preds = %14, %12
  %21 = phi float [ %13, %12 ], [ %19, %14 ], !dbg !658
  %22 = phi i32 [ 0, %12 ], [ 1, %14 ], !dbg !658
  %23 = phi i32 [ 1, %12 ], [ 2, %14 ], !dbg !658
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !659
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !660
    #dbg_value(ptr addrspace(271) %25, !630, !DIExpression(), !639)
    #dbg_value(i64 poison, !636, !DIExpression(), !639)
    #dbg_value(i64 poison, !635, !DIExpression(), !639)
    #dbg_value(float %21, !634, !DIExpression(), !639)
  %26 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %6, i32 %23, !dbg !661
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !662
  %28 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %6, i32 %22, !dbg !663
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !664
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %27, ptr noundef %29) #10, !dbg !665
  %30 = load float, ptr addrspace(271) %28, align 16, !dbg !666
  %31 = load float, ptr %2, align 16, !dbg !667
  %32 = fmul float %21, %31, !dbg !668
  %33 = fadd float %30, %32, !dbg !669
  store float %33, ptr addrspace(271) %25, align 16, !dbg !670
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !671
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !671
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !672
  %37 = load float, ptr %36, align 4, !dbg !672
  %38 = fmul float %21, %37, !dbg !673
  %39 = fadd float %35, %38, !dbg !674
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !675
  store float %39, ptr addrspace(271) %40, align 4, !dbg !676
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !677
  %42 = load float, ptr addrspace(271) %41, align 8, !dbg !677
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !678
  %44 = load float, ptr %43, align 8, !dbg !678
  %45 = fmul float %21, %44, !dbg !679
  %46 = fadd float %42, %45, !dbg !680
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !681
  store float %46, ptr addrspace(271) %47, align 8, !dbg !682
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !683
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !683
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !684
  %51 = load float, ptr %50, align 4, !dbg !684
  %52 = fmul float %21, %51, !dbg !685
  %53 = fadd float %49, %52, !dbg !686
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 12, !dbg !687
  store float %53, ptr addrspace(271) %54, align 4, !dbg !688
    #dbg_value(i32 0, !637, !DIExpression(), !639)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48
  %56 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %55, i32 %23
  %57 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %55, i32 %22
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72
  %59 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %58, i32 %23
  %60 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %58, i32 %22
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96
  %62 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %61, i32 %23
  %63 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %61, i32 %22
    #dbg_value(i64 0, !637, !DIExpression(), !639)
  %64 = load float, ptr addrspace(271) %56, align 4, !dbg !689
  %65 = load float, ptr addrspace(271) %57, align 4, !dbg !692
  %66 = fsub float %64, %65, !dbg !693
    #dbg_assign(float %66, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !694, ptr %2, !DIExpression(), !639)
  %67 = load float, ptr addrspace(271) %59, align 4, !dbg !695
  %68 = load float, ptr addrspace(271) %60, align 4, !dbg !696
  %69 = fsub float %67, %68, !dbg !697
    #dbg_assign(float %69, !626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !698, ptr %36, !DIExpression(), !639)
  %70 = load float, ptr addrspace(271) %62, align 4, !dbg !699
  %71 = load float, ptr addrspace(271) %63, align 4, !dbg !700
  %72 = fsub float %70, %71, !dbg !701
    #dbg_assign(float %72, !626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !702, ptr %43, !DIExpression(), !639)
  %73 = fmul float %21, %66, !dbg !703
  %74 = fadd float %73, %65, !dbg !704
    #dbg_value(float %74, !627, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639)
  %75 = fmul float %21, %69, !dbg !705
  %76 = fadd float %75, %68, !dbg !706
    #dbg_value(float %76, !628, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639)
  %77 = fmul float %21, %72, !dbg !707
  %78 = fadd float %77, %71, !dbg !708
    #dbg_value(float %78, !629, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639)
    #dbg_value(i64 1, !637, !DIExpression(), !639)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !689
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !689
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !692
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !692
  %83 = fsub float %80, %82, !dbg !709
    #dbg_assign(float %83, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !694, ptr %2, !DIExpression(), !639)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !695
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !695
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !696
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !696
  %88 = fsub float %85, %87, !dbg !710
    #dbg_assign(float %88, !626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !698, ptr %36, !DIExpression(), !639)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !699
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !699
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 4, !dbg !700
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !700
  %93 = fsub float %90, %92, !dbg !711
    #dbg_assign(float %93, !626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !702, ptr %43, !DIExpression(), !639)
  %94 = fmul float %21, %83, !dbg !703
  %95 = fadd float %94, %82, !dbg !712
    #dbg_value(float %95, !627, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !639)
  %96 = fmul float %21, %88, !dbg !705
  %97 = fadd float %96, %87, !dbg !713
    #dbg_value(float %97, !628, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !639)
  %98 = fmul float %21, %93, !dbg !707
  %99 = fadd float %98, %92, !dbg !714
    #dbg_value(float %99, !629, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !639)
    #dbg_value(i64 2, !637, !DIExpression(), !639)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !715
  store float %74, ptr addrspace(271) %100, align 16, !dbg !716
  %101 = fsub float %95, %74, !dbg !717
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 28, !dbg !718
  store float %101, ptr addrspace(271) %102, align 4, !dbg !719
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !720
  store float %76, ptr addrspace(271) %103, align 4, !dbg !721
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 24, !dbg !722
  store float %78, ptr addrspace(271) %104, align 8, !dbg !723
  %105 = fsub float %97, %76, !dbg !724
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 32, !dbg !725
  store float %105, ptr addrspace(271) %106, align 16, !dbg !726
  %107 = fsub float %99, %78, !dbg !727
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 36, !dbg !728
  store float %107, ptr addrspace(271) %108, align 4, !dbg !729
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 120, !dbg !730
  %110 = getelementptr inbounds nuw float, ptr addrspace(271) %109, i32 %23, !dbg !731
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !731
  %112 = getelementptr inbounds nuw float, ptr addrspace(271) %109, i32 %22, !dbg !732
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !732
  %114 = fsub float %111, %113, !dbg !733
    #dbg_assign(float %114, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !734, ptr %2, !DIExpression(), !639)
  %115 = fmul float %21, %114, !dbg !735
  %116 = fadd float %113, %115, !dbg !736
  %117 = fmul float %116, 3.000000e+01, !dbg !737
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 40, !dbg !738
  store float %117, ptr addrspace(271) %118, align 8, !dbg !739
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !740
  %120 = getelementptr inbounds nuw float, ptr addrspace(271) %119, i32 %23, !dbg !741
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !741
  %122 = getelementptr inbounds nuw float, ptr addrspace(271) %119, i32 %22, !dbg !742
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !742
  %124 = fsub float %121, %123, !dbg !743
    #dbg_assign(float %124, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !744, ptr %2, !DIExpression(), !639)
  %125 = fmul float %21, %124, !dbg !745
  %126 = fadd float %123, %125, !dbg !746
  %127 = fmul float %126, 0x400921FB40000000, !dbg !747
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 44, !dbg !748
  store float %127, ptr addrspace(271) %128, align 4, !dbg !749
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !750
  %130 = getelementptr inbounds nuw float, ptr addrspace(271) %129, i32 %23, !dbg !751
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !751
  %132 = getelementptr inbounds nuw float, ptr addrspace(271) %129, i32 %22, !dbg !752
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !752
  %134 = fsub float %131, %133, !dbg !753
    #dbg_assign(float %134, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !754, ptr %2, !DIExpression(), !639)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !755
  %136 = getelementptr inbounds nuw float, ptr addrspace(271) %135, i32 %23, !dbg !756
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !756
  %138 = getelementptr inbounds nuw float, ptr addrspace(271) %135, i32 %22, !dbg !757
  %139 = load float, ptr addrspace(271) %138, align 4, !dbg !757
  %140 = fsub float %137, %139, !dbg !758
    #dbg_assign(float %140, !626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !759, ptr %36, !DIExpression(), !639)
  %141 = fmul float %21, %134, !dbg !760
  %142 = fadd float %141, %133, !dbg !761
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !762
  store float %142, ptr addrspace(271) %143, align 16, !dbg !763
  %144 = load float, ptr addrspace(271) %138, align 4, !dbg !764
  %145 = fmul float %21, %140, !dbg !765
  %146 = fadd float %145, %144, !dbg !766
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 52, !dbg !767
  store float %146, ptr addrspace(271) %147, align 4, !dbg !768
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !769
  %149 = getelementptr inbounds nuw float, ptr addrspace(271) %148, i32 %23, !dbg !770
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !770
  %151 = getelementptr inbounds nuw float, ptr addrspace(271) %148, i32 %22, !dbg !771
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !771
  %153 = fsub float %150, %152, !dbg !772
    #dbg_assign(float %153, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !773, ptr %2, !DIExpression(), !639)
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !774
  %155 = getelementptr inbounds nuw float, ptr addrspace(271) %154, i32 %23, !dbg !775
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !775
  %157 = getelementptr inbounds nuw float, ptr addrspace(271) %154, i32 %22, !dbg !776
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !776
  %159 = fsub float %156, %158, !dbg !777
    #dbg_assign(float %159, !626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !778, ptr %36, !DIExpression(), !639)
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !779
  %161 = getelementptr inbounds nuw float, ptr addrspace(271) %160, i32 %23, !dbg !780
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !780
  %163 = getelementptr inbounds nuw float, ptr addrspace(271) %160, i32 %22, !dbg !781
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !781
  %165 = fsub float %162, %164, !dbg !782
    #dbg_assign(float %165, !626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !783, ptr %43, !DIExpression(), !639)
  %166 = fmul float %21, %153, !dbg !784
  %167 = fadd float %166, %152, !dbg !785
    #dbg_value(float %167, !627, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639)
  %168 = fmul float %21, %159, !dbg !786
  %169 = fadd float %168, %158, !dbg !787
    #dbg_value(float %169, !627, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !639)
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 56, !dbg !788
  store float %167, ptr addrspace(271) %170, align 8, !dbg !789
  %171 = fsub float %169, %167, !dbg !790
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 60, !dbg !791
  store float %171, ptr addrspace(271) %172, align 4, !dbg !792
  %173 = load float, ptr addrspace(271) %163, align 4, !dbg !793
  %174 = fmul float %21, %165, !dbg !794
  %175 = fadd float %174, %173, !dbg !795
  %176 = fmul float %175, 3.000000e+01, !dbg !796
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !797
  store float %176, ptr addrspace(271) %177, align 16, !dbg !798
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !799
  %179 = getelementptr inbounds nuw float, ptr addrspace(271) %178, i32 %23, !dbg !800
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !800
  %181 = getelementptr inbounds nuw float, ptr addrspace(271) %178, i32 %22, !dbg !801
  %182 = load float, ptr addrspace(271) %181, align 4, !dbg !801
  %183 = fsub float %180, %182, !dbg !802
    #dbg_assign(float %183, !626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !803, ptr %2, !DIExpression(), !639)
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !804
  %185 = getelementptr inbounds nuw float, ptr addrspace(271) %184, i32 %23, !dbg !805
  %186 = load float, ptr addrspace(271) %185, align 4, !dbg !805
  %187 = getelementptr inbounds nuw float, ptr addrspace(271) %184, i32 %22, !dbg !806
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !806
  %189 = fsub float %186, %188, !dbg !807
    #dbg_assign(float %189, !626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !808, ptr %36, !DIExpression(), !639)
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 124, !dbg !809
  %191 = getelementptr inbounds nuw float, ptr addrspace(271) %190, i32 %23, !dbg !810
  %192 = load float, ptr addrspace(271) %191, align 4, !dbg !810
  %193 = getelementptr inbounds nuw float, ptr addrspace(271) %190, i32 %22, !dbg !811
  %194 = load float, ptr addrspace(271) %193, align 4, !dbg !811
  %195 = fsub float %192, %194, !dbg !812
    #dbg_assign(float %195, !626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !813, ptr %43, !DIExpression(), !639)
  %196 = fmul float %21, %183, !dbg !814
  %197 = fadd float %196, %182, !dbg !815
    #dbg_value(float %197, !627, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639)
  %198 = fmul float %21, %189, !dbg !816
  %199 = fadd float %198, %188, !dbg !817
    #dbg_value(float %199, !627, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !639)
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 68, !dbg !818
  store float %197, ptr addrspace(271) %200, align 4, !dbg !819
  %201 = fsub float %199, %197, !dbg !820
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 72, !dbg !821
  store float %201, ptr addrspace(271) %202, align 8, !dbg !822
  %203 = load float, ptr addrspace(271) %193, align 4, !dbg !823
  %204 = fmul float %21, %195, !dbg !824
  %205 = fadd float %204, %203, !dbg !825
  %206 = fmul float %205, 3.000000e+01, !dbg !826
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 76, !dbg !827
  store float %206, ptr addrspace(271) %207, align 4, !dbg !828
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !829
  ret void, !dbg !830
}

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLine_DrawSprite(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !834 {
  %2 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !903
    #dbg_assign(i1 poison, !849, !DIExpression(), !903, ptr %2, !DIExpression(), !904)
  %3 = alloca [4 x %struct.EftYVecU], align 16, !DIAssignID !905
    #dbg_assign(i1 poison, !851, !DIExpression(), !905, ptr %3, !DIExpression(), !904)
  %4 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !906
    #dbg_assign(i1 poison, !860, !DIExpression(), !906, ptr %4, !DIExpression(), !904)
  %5 = alloca %union.EftYVec, align 16, !DIAssignID !907
    #dbg_assign(i1 poison, !861, !DIExpression(), !907, ptr %5, !DIExpression(), !904)
  %6 = alloca %union.EftYVec, align 16, !DIAssignID !908
    #dbg_assign(i1 poison, !862, !DIExpression(), !908, ptr %6, !DIExpression(), !904)
  %7 = alloca %union.EftYVec, align 16, !DIAssignID !909
    #dbg_assign(i1 poison, !863, !DIExpression(), !909, ptr %7, !DIExpression(), !904)
  %8 = alloca %union.EftYVec, align 16, !DIAssignID !910
    #dbg_assign(i1 poison, !864, !DIExpression(), !910, ptr %8, !DIExpression(), !904)
  %9 = alloca [4 x %struct.EftYScr], align 16, !DIAssignID !911
    #dbg_assign(i1 poison, !865, !DIExpression(), !911, ptr %9, !DIExpression(), !904)
  %10 = alloca %struct.EftYCol, align 4, !DIAssignID !912
    #dbg_assign(i1 poison, !874, !DIExpression(), !912, ptr %10, !DIExpression(), !904)
    #dbg_value(ptr %0, !848, !DIExpression(), !904)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !913
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !914
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !915
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !916
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !917
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !918
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !919
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !920
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !921
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !922
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !923
    #dbg_value(ptr addrspace(271) %12, !883, !DIExpression(), !904)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 52, !dbg !924
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !925
    #dbg_value(ptr addrspace(271) %14, !882, !DIExpression(), !904)
  %15 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !926
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 544, !dbg !927
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !928
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %17) #10, !dbg !929
  %18 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !930
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef %18, ptr noundef nonnull %5) #10, !dbg !931
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !932
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !933
  call void @Vec3_Cross(ptr noundef nonnull %6, ptr noundef %20, ptr noundef nonnull %6) #10, !dbg !934
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #10, !dbg !935
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 240, !dbg !936
  %22 = load float, ptr addrspace(271) %21, align 16, !dbg !936
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %22) #10, !dbg !937
  call void @Vec3_Add(ptr noundef nonnull %2, ptr noundef %18, ptr noundef nonnull %7) #10, !dbg !938
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !939
  call void @Vec3_Sub(ptr noundef nonnull %23, ptr noundef %18, ptr noundef nonnull %7) #10, !dbg !940
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 244, !dbg !941
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !941
  call void @Vec3_Scale(ptr noundef nonnull %8, ptr noundef %20, float noundef %25) #10, !dbg !942
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !943
  call void @Vec3_Add(ptr noundef nonnull %26, ptr noundef nonnull %2, ptr noundef nonnull %8) #10, !dbg !944
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !945
  call void @Vec3_Add(ptr noundef nonnull %27, ptr noundef nonnull %23, ptr noundef nonnull %8) #10, !dbg !946
  %28 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %9, ptr noundef nonnull %2, i32 noundef 4) #10, !dbg !947
  %29 = icmp eq i32 %28, 0, !dbg !948
  br i1 %29, label %308, label %30, !dbg !949

30:                                               ; preds = %1
  %31 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !950
    #dbg_value(ptr addrspace(271) %31, !885, !DIExpression(), !904)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 144, !dbg !951
  store ptr addrspace(271) %32, ptr @gOtCur, align 4, !dbg !952
  %33 = icmp eq ptr addrspace(271) %31, null, !dbg !953
  br i1 %33, label %308, label %34, !dbg !954

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !955
  %36 = load i8, ptr addrspace(271) %35, align 4, !dbg !955
  %37 = icmp ult i8 %36, 2, !dbg !957
  %38 = select i1 %37, i64 92, i64 604, !dbg !958
  %39 = select i1 %37, i64 18599481537995104, i64 18599481537995120, !dbg !958
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !959
  store i64 %38, ptr addrspace(271) %40, align 8, !dbg !959
  store i32 536870920, ptr addrspace(271) %31, align 8, !dbg !959
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !959
  store i32 268435456, ptr addrspace(271) %41, align 8, !dbg !959
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !959
  store i32 1342177288, ptr addrspace(271) %42, align 4, !dbg !959
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !959
  store i64 -2017612633061949439, ptr addrspace(271) %43, align 8, !dbg !959
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !959
  store i64 %39, ptr addrspace(271) %44, align 8, !dbg !959
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !959
  store ptr addrspace(271) null, ptr addrspace(271) %45, align 4, !dbg !959
    #dbg_value(i32 0, !893, !DIExpression(), !904)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 160
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 192
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 168
    #dbg_value(i64 0, !893, !DIExpression(), !904)
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !960
  %51 = load i32, ptr %50, align 4, !dbg !960
  %52 = sitofp i32 %51 to float, !dbg !961
  %53 = fdiv float 1.000000e+00, %52, !dbg !962
    #dbg_value(float %53, !896, !DIExpression(), !963)
  %54 = load float, ptr addrspace(271) %46, align 4, !dbg !964
  %55 = fmul float %54, 0.000000e+00, !dbg !965
  %56 = load float, ptr addrspace(271) %47, align 16, !dbg !966
  %57 = fadd float %55, %56, !dbg !967
  store float %57, ptr %3, align 16, !dbg !968
  %58 = load float, ptr addrspace(271) %48, align 16, !dbg !969
  %59 = fmul float %58, 0.000000e+00, !dbg !970
  %60 = load float, ptr addrspace(271) %49, align 8, !dbg !971
  %61 = fadd float %59, %60, !dbg !972
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !973
  store float %61, ptr %62, align 4, !dbg !974
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !975
  store float 1.000000e+00, ptr %63, align 8, !dbg !976
  %64 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !977
  store float 0.000000e+00, ptr %64, align 4, !dbg !978
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %3, float noundef %53) #10, !dbg !979
    #dbg_value(i64 1, !893, !DIExpression(), !904)
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !961
  %66 = getelementptr inbounds nuw i8, ptr %9, i64 28, !dbg !960
  %67 = load i32, ptr %66, align 4, !dbg !960
  %68 = sitofp i32 %67 to float, !dbg !961
  %69 = fdiv float 1.000000e+00, %68, !dbg !980
    #dbg_value(float %69, !896, !DIExpression(), !963)
  %70 = load float, ptr addrspace(271) %46, align 4, !dbg !964
  %71 = load float, ptr addrspace(271) %47, align 16, !dbg !966
  %72 = fadd float %70, %71, !dbg !981
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !982
  store float %72, ptr %73, align 16, !dbg !983
  %74 = load float, ptr addrspace(271) %48, align 16, !dbg !969
  %75 = fmul float %74, 0.000000e+00, !dbg !970
  %76 = load float, ptr addrspace(271) %49, align 8, !dbg !971
  %77 = fadd float %75, %76, !dbg !984
  %78 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !973
  store float %77, ptr %78, align 4, !dbg !985
  %79 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !975
  store float 1.000000e+00, ptr %79, align 8, !dbg !986
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !977
  store float 0.000000e+00, ptr %80, align 4, !dbg !987
  %81 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !988
  call void @Vec3_Scale(ptr noundef nonnull %81, ptr noundef nonnull %73, float noundef %69) #10, !dbg !979
    #dbg_value(i64 2, !893, !DIExpression(), !904)
  %82 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !961
  %83 = getelementptr inbounds nuw i8, ptr %9, i64 44, !dbg !960
  %84 = load i32, ptr %83, align 4, !dbg !960
  %85 = sitofp i32 %84 to float, !dbg !961
  %86 = fdiv float 1.000000e+00, %85, !dbg !989
    #dbg_value(float %86, !896, !DIExpression(), !963)
  %87 = load float, ptr addrspace(271) %46, align 4, !dbg !964
  %88 = fmul float %87, 0.000000e+00, !dbg !965
  %89 = load float, ptr addrspace(271) %47, align 16, !dbg !966
  %90 = fadd float %88, %89, !dbg !990
  %91 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !982
  store float %90, ptr %91, align 16, !dbg !991
  %92 = load float, ptr addrspace(271) %48, align 16, !dbg !969
  %93 = load float, ptr addrspace(271) %49, align 8, !dbg !971
  %94 = fadd float %92, %93, !dbg !992
  %95 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !973
  store float %94, ptr %95, align 4, !dbg !993
  %96 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !975
  store float 1.000000e+00, ptr %96, align 8, !dbg !994
  %97 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !977
  store float 0.000000e+00, ptr %97, align 4, !dbg !995
  %98 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !988
  call void @Vec3_Scale(ptr noundef nonnull %98, ptr noundef nonnull %91, float noundef %86) #10, !dbg !979
    #dbg_value(i64 3, !893, !DIExpression(), !904)
  %99 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !961
  %100 = getelementptr inbounds nuw i8, ptr %9, i64 60, !dbg !960
  %101 = load i32, ptr %100, align 4, !dbg !960
  %102 = sitofp i32 %101 to float, !dbg !961
  %103 = fdiv float 1.000000e+00, %102, !dbg !996
    #dbg_value(float %103, !896, !DIExpression(), !963)
  %104 = load float, ptr addrspace(271) %46, align 4, !dbg !964
  %105 = load float, ptr addrspace(271) %47, align 16, !dbg !966
  %106 = fadd float %104, %105, !dbg !997
  %107 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !982
  store float %106, ptr %107, align 16, !dbg !998
  %108 = load float, ptr addrspace(271) %48, align 16, !dbg !969
  %109 = load float, ptr addrspace(271) %49, align 8, !dbg !971
  %110 = fadd float %108, %109, !dbg !999
  %111 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !973
  store float %110, ptr %111, align 4, !dbg !1000
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !975
  store float 1.000000e+00, ptr %112, align 8, !dbg !1001
  %113 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !977
  store float 0.000000e+00, ptr %113, align 4, !dbg !1002
  %114 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !988
  call void @Vec3_Scale(ptr noundef nonnull %114, ptr noundef nonnull %107, float noundef %103) #10, !dbg !979
    #dbg_value(i64 4, !893, !DIExpression(), !904)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 176, !dbg !1003
  %116 = load i32, ptr addrspace(271) %115, align 16, !dbg !1003
  %117 = and i32 %116, 32, !dbg !1005
  %118 = icmp eq i32 %117, 0, !dbg !1006
  br i1 %118, label %119, label %132, !dbg !1007

119:                                              ; preds = %34
  %120 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %121 = load i32, ptr %120, align 8, !dbg !1008
  %122 = getelementptr inbounds nuw i8, ptr %9, i64 24
  %123 = load i32, ptr %122, align 8, !dbg !1009
  %124 = getelementptr inbounds nuw i8, ptr %9, i64 40
  %125 = load i32, ptr %124, align 8, !dbg !1010
  %126 = getelementptr inbounds nuw i8, ptr %9, i64 56
  %127 = load i32, ptr %126, align 8, !dbg !1011
  %128 = add nsw i32 %123, %121, !dbg !1007
  %129 = add nsw i32 %128, %125, !dbg !1007
  %130 = add nsw i32 %129, %127, !dbg !1007
  %131 = ashr i32 %130, 10, !dbg !1012
  br label %137, !dbg !1007

132:                                              ; preds = %34
    #dbg_value(i64 3, !893, !DIExpression(), !904)
  %133 = getelementptr inbounds nuw i8, ptr %9, i64 56, !dbg !1013
  store i32 16777215, ptr %133, align 8, !dbg !1017
    #dbg_value(i64 2, !893, !DIExpression(), !904)
  %134 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !1013
  store i32 16777215, ptr %134, align 8, !dbg !1018
    #dbg_value(i64 1, !893, !DIExpression(), !904)
  %135 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !1013
  store i32 16777215, ptr %135, align 8, !dbg !1019
    #dbg_value(i64 0, !893, !DIExpression(), !904)
  %136 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1013
  store i32 16777215, ptr %136, align 8, !dbg !1020
    #dbg_value(i64 -1, !893, !DIExpression(), !904)
  br label %137, !dbg !1008

137:                                              ; preds = %119, %132
  %138 = phi i32 [ %131, %119 ], [ 65535, %132 ], !dbg !1021
  %139 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1008
  %140 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !1009
  %141 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !1010
  %142 = getelementptr inbounds nuw i8, ptr %9, i64 56, !dbg !1011
    #dbg_value(i32 %138, !894, !DIExpression(), !904)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 144, !dbg !1022
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !1023
  call void @Vec4_ToInt(ptr noundef nonnull %10, ptr noundef %144) #10, !dbg !1024
  %145 = load i32, ptr %10, align 4, !dbg !1025
  %146 = trunc i32 %145 to i8, !dbg !1026
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 48, !dbg !1027
  store i8 %146, ptr addrspace(271) %147, align 8, !dbg !1028
  %148 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !1029
  %149 = load i32, ptr %148, align 4, !dbg !1030
  %150 = trunc i32 %149 to i8, !dbg !1031
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 49, !dbg !1032
  store i8 %150, ptr addrspace(271) %151, align 1, !dbg !1033
  %152 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !1034
  %153 = load i32, ptr %152, align 4, !dbg !1035
  %154 = trunc i32 %153 to i8, !dbg !1036
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 50, !dbg !1037
  store i8 %154, ptr addrspace(271) %155, align 2, !dbg !1038
  %156 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !1039
  %157 = load i32, ptr %156, align 4, !dbg !1040
  %158 = trunc i32 %157 to i8, !dbg !1041
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 51, !dbg !1042
  store i8 %158, ptr addrspace(271) %159, align 1, !dbg !1043
  %160 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1044
  %161 = load float, ptr %160, align 8, !dbg !1045
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 52, !dbg !1046
  store float %161, ptr addrspace(271) %162, align 4, !dbg !1047
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 72, !dbg !1048
  store i8 %146, ptr addrspace(271) %163, align 8, !dbg !1049
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 73, !dbg !1050
  store i8 %150, ptr addrspace(271) %164, align 1, !dbg !1051
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 74, !dbg !1052
  store i8 %154, ptr addrspace(271) %165, align 2, !dbg !1053
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 75, !dbg !1054
  store i8 %158, ptr addrspace(271) %166, align 1, !dbg !1055
  %167 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !1056
  %168 = load float, ptr %167, align 8, !dbg !1057
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 76, !dbg !1058
  store float %168, ptr addrspace(271) %169, align 4, !dbg !1059
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 96, !dbg !1060
  store i8 %146, ptr addrspace(271) %170, align 8, !dbg !1061
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 97, !dbg !1062
  store i8 %150, ptr addrspace(271) %171, align 1, !dbg !1063
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 98, !dbg !1064
  store i8 %154, ptr addrspace(271) %172, align 2, !dbg !1065
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 99, !dbg !1066
  store i8 %158, ptr addrspace(271) %173, align 1, !dbg !1067
  %174 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !1068
  %175 = load float, ptr %174, align 8, !dbg !1069
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 100, !dbg !1070
  store float %175, ptr addrspace(271) %176, align 4, !dbg !1071
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 120, !dbg !1072
  store i8 %146, ptr addrspace(271) %177, align 8, !dbg !1073
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 121, !dbg !1074
  store i8 %150, ptr addrspace(271) %178, align 1, !dbg !1075
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 122, !dbg !1076
  store i8 %154, ptr addrspace(271) %179, align 2, !dbg !1077
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 123, !dbg !1078
  store i8 %158, ptr addrspace(271) %180, align 1, !dbg !1079
  %181 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !1080
  %182 = load float, ptr %181, align 8, !dbg !1081
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 124, !dbg !1082
  store float %182, ptr addrspace(271) %183, align 4, !dbg !1083
  %184 = load float, ptr %4, align 16, !dbg !1084
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 56, !dbg !1085
  store float %184, ptr addrspace(271) %185, align 8, !dbg !1086
  %186 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1087
  %187 = load float, ptr %186, align 4, !dbg !1088
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 60, !dbg !1089
  store float %187, ptr addrspace(271) %188, align 4, !dbg !1090
  %189 = load float, ptr %81, align 16, !dbg !1091
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 80, !dbg !1092
  store float %189, ptr addrspace(271) %190, align 8, !dbg !1093
  %191 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !1094
  %192 = load float, ptr %191, align 4, !dbg !1095
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 84, !dbg !1096
  store float %192, ptr addrspace(271) %193, align 4, !dbg !1097
  %194 = load float, ptr %98, align 16, !dbg !1098
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 104, !dbg !1099
  store float %194, ptr addrspace(271) %195, align 8, !dbg !1100
  %196 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !1101
  %197 = load float, ptr %196, align 4, !dbg !1102
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 108, !dbg !1103
  store float %197, ptr addrspace(271) %198, align 4, !dbg !1104
  %199 = load float, ptr %114, align 16, !dbg !1105
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 128, !dbg !1106
  store float %199, ptr addrspace(271) %200, align 8, !dbg !1107
  %201 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !1108
  %202 = load float, ptr %201, align 4, !dbg !1109
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 132, !dbg !1110
  store float %202, ptr addrspace(271) %203, align 4, !dbg !1111
  %204 = load i32, ptr %9, align 16, !dbg !1112
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 64, !dbg !1113
  %206 = load i64, ptr addrspace(271) %205, align 8, !dbg !1114
  %207 = and i32 %204, 65535, !dbg !1114
  %208 = zext nneg i32 %207 to i64, !dbg !1114
  %209 = and i64 %206, -65536, !dbg !1114
  %210 = or disjoint i64 %209, %208, !dbg !1115
  store i64 %210, ptr addrspace(271) %205, align 8, !dbg !1116
  %211 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1117
  %212 = load i32, ptr %211, align 4, !dbg !1117
  %213 = shl i32 %212, 16, !dbg !1118
  %214 = zext i32 %213 to i64, !dbg !1118
  %215 = and i64 %210, -4294901761, !dbg !1118
  %216 = or disjoint i64 %215, %214, !dbg !1119
  store i64 %216, ptr addrspace(271) %205, align 8, !dbg !1120
  %217 = load i32, ptr %139, align 8, !dbg !1121
  %218 = and i32 %217, 16777215, !dbg !1122
  %219 = zext nneg i32 %218 to i64, !dbg !1122
  %220 = shl nuw nsw i64 %219, 32, !dbg !1122
  %221 = and i64 %216, 4294967295, !dbg !1122
  %222 = or disjoint i64 %220, %221, !dbg !1123
  %223 = or disjoint i64 %222, -72057594037927936, !dbg !1124
  store i64 %223, ptr addrspace(271) %205, align 8, !dbg !1125
  %224 = load i32, ptr %65, align 16, !dbg !1126
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 88, !dbg !1127
  %226 = load i64, ptr addrspace(271) %225, align 8, !dbg !1128
  %227 = and i32 %224, 65535, !dbg !1128
  %228 = zext nneg i32 %227 to i64, !dbg !1128
  %229 = and i64 %226, -65536, !dbg !1128
  %230 = or disjoint i64 %229, %228, !dbg !1129
  store i64 %230, ptr addrspace(271) %225, align 8, !dbg !1130
  %231 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !1131
  %232 = load i32, ptr %231, align 4, !dbg !1131
  %233 = shl i32 %232, 16, !dbg !1132
  %234 = zext i32 %233 to i64, !dbg !1132
  %235 = and i64 %230, -4294901761, !dbg !1132
  %236 = or disjoint i64 %235, %234, !dbg !1133
  store i64 %236, ptr addrspace(271) %225, align 8, !dbg !1134
  %237 = load i32, ptr %140, align 8, !dbg !1135
  %238 = and i32 %237, 16777215, !dbg !1136
  %239 = zext nneg i32 %238 to i64, !dbg !1136
  %240 = shl nuw nsw i64 %239, 32, !dbg !1136
  %241 = and i64 %236, 4294967295, !dbg !1136
  %242 = or disjoint i64 %240, %241, !dbg !1137
  %243 = or disjoint i64 %242, -72057594037927936, !dbg !1138
  store i64 %243, ptr addrspace(271) %225, align 8, !dbg !1139
  %244 = load i32, ptr %82, align 16, !dbg !1140
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 112, !dbg !1141
  %246 = load i64, ptr addrspace(271) %245, align 8, !dbg !1142
  %247 = and i32 %244, 65535, !dbg !1142
  %248 = zext nneg i32 %247 to i64, !dbg !1142
  %249 = and i64 %246, -65536, !dbg !1142
  %250 = or disjoint i64 %249, %248, !dbg !1143
  store i64 %250, ptr addrspace(271) %245, align 8, !dbg !1144
  %251 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !1145
  %252 = load i32, ptr %251, align 4, !dbg !1145
  %253 = shl i32 %252, 16, !dbg !1146
  %254 = zext i32 %253 to i64, !dbg !1146
  %255 = and i64 %250, -4294901761, !dbg !1146
  %256 = or disjoint i64 %255, %254, !dbg !1147
  store i64 %256, ptr addrspace(271) %245, align 8, !dbg !1148
  %257 = load i32, ptr %141, align 8, !dbg !1149
  %258 = and i32 %257, 16777215, !dbg !1150
  %259 = zext nneg i32 %258 to i64, !dbg !1150
  %260 = shl nuw nsw i64 %259, 32, !dbg !1150
  %261 = and i64 %256, 4294967295, !dbg !1150
  %262 = or disjoint i64 %260, %261, !dbg !1151
  %263 = or disjoint i64 %262, -72057594037927936, !dbg !1152
  store i64 %263, ptr addrspace(271) %245, align 8, !dbg !1153
  %264 = load i32, ptr %99, align 16, !dbg !1154
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 136, !dbg !1155
  %266 = load i64, ptr addrspace(271) %265, align 8, !dbg !1156
  %267 = and i32 %264, 65535, !dbg !1156
  %268 = zext nneg i32 %267 to i64, !dbg !1156
  %269 = and i64 %266, -65536, !dbg !1156
  %270 = or disjoint i64 %269, %268, !dbg !1157
  store i64 %270, ptr addrspace(271) %265, align 8, !dbg !1158
  %271 = getelementptr inbounds nuw i8, ptr %9, i64 52, !dbg !1159
  %272 = load i32, ptr %271, align 4, !dbg !1159
  %273 = shl i32 %272, 16, !dbg !1160
  %274 = zext i32 %273 to i64, !dbg !1160
  %275 = and i64 %270, -4294901761, !dbg !1160
  %276 = or disjoint i64 %275, %274, !dbg !1161
  store i64 %276, ptr addrspace(271) %265, align 8, !dbg !1162
  %277 = load i32, ptr %142, align 8, !dbg !1163
  %278 = and i32 %277, 16777215, !dbg !1164
  %279 = zext nneg i32 %278 to i64, !dbg !1164
  %280 = shl nuw nsw i64 %279, 32, !dbg !1164
  %281 = and i64 %276, 4294967295, !dbg !1164
  %282 = or disjoint i64 %280, %281, !dbg !1165
  %283 = or disjoint i64 %282, -72057594037927936, !dbg !1166
  store i64 %283, ptr addrspace(271) %265, align 8, !dbg !1167
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 312, !dbg !1168
  %285 = load i64, ptr addrspace(271) %284, align 8, !dbg !1169
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 40, !dbg !1170
  store i64 %285, ptr addrspace(271) %286, align 8, !dbg !1171
  %287 = load i8, ptr addrspace(271) %35, align 4, !dbg !1172
  %288 = zext i8 %287 to i32, !dbg !1173
    #dbg_value(i32 %288, !895, !DIExpression(), !904)
  %289 = icmp ugt i8 %287, 1, !dbg !1174
  %290 = add nsw i32 %288, -2
  %291 = select i1 %289, i32 %290, i32 %288, !dbg !1176
    #dbg_value(i32 %291, !895, !DIExpression(), !904)
  %292 = icmp slt i32 %138, 0, !dbg !1177
  br i1 %292, label %293, label %295, !dbg !1179

293:                                              ; preds = %137
  %294 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1180
    #dbg_value(ptr addrspace(271) %304, !886, !DIExpression(), !904)
  br label %302, !dbg !1182

295:                                              ; preds = %137
  %296 = icmp samesign ugt i32 %138, 4095, !dbg !1183
  %297 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1185
    #dbg_value(ptr addrspace(271) %304, !886, !DIExpression(), !904)
    #dbg_value(ptr addrspace(271) %304, !886, !DIExpression(), !904)
  br i1 %296, label %298, label %300, !dbg !1186

298:                                              ; preds = %295
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 65520, !dbg !1187
  br label %302, !dbg !1189

300:                                              ; preds = %295
  %301 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %297, i32 %138, !dbg !1190
  br label %302

302:                                              ; preds = %298, %300, %293
  %303 = phi ptr addrspace(271) [ %299, %298 ], [ %301, %300 ], [ %294, %293 ]
  %304 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %303, i32 %291, !dbg !1192
    #dbg_value(ptr addrspace(271) %304, !886, !DIExpression(), !904)
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 4, !dbg !1193
  %306 = load ptr addrspace(271), ptr addrspace(271) %305, align 4, !dbg !1193
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 4, !dbg !1194
  store ptr addrspace(271) %31, ptr addrspace(271) %307, align 4, !dbg !1195
  store ptr addrspace(271) %31, ptr addrspace(271) %305, align 4, !dbg !1196
  br label %308, !dbg !1197

308:                                              ; preds = %30, %302, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1198
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1198
  ret void, !dbg !1199
}

; Function Attrs: noimplicitfloat
declare !dbg !1200 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1201 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1202 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1203 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1206 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1207 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1211 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLine_DrawClipped(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !1215 {
  %2 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1240
    #dbg_assign(i1 poison, !1218, !DIExpression(), !1240, ptr %2, !DIExpression(), !1241)
  %3 = alloca [4 x %struct.EftYVecU], align 16, !DIAssignID !1242
    #dbg_assign(i1 poison, !1219, !DIExpression(), !1242, ptr %3, !DIExpression(), !1241)
  %4 = alloca %union.EftYVec, align 16, !DIAssignID !1243
    #dbg_assign(i1 poison, !1220, !DIExpression(), !1243, ptr %4, !DIExpression(), !1241)
  %5 = alloca %union.EftYVec, align 16, !DIAssignID !1244
    #dbg_assign(i1 poison, !1221, !DIExpression(), !1244, ptr %5, !DIExpression(), !1241)
  %6 = alloca %union.EftYVec, align 16, !DIAssignID !1245
    #dbg_assign(i1 poison, !1222, !DIExpression(), !1245, ptr %6, !DIExpression(), !1241)
  %7 = alloca %union.EftYVec, align 16, !DIAssignID !1246
    #dbg_assign(i1 poison, !1223, !DIExpression(), !1246, ptr %7, !DIExpression(), !1241)
  %8 = alloca [4 x %struct.EftYScr], align 16, !DIAssignID !1247
    #dbg_assign(i1 poison, !1224, !DIExpression(), !1247, ptr %8, !DIExpression(), !1241)
  %9 = alloca [9 x %struct.EftYClipVtx], align 16, !DIAssignID !1248
    #dbg_assign(i1 poison, !1225, !DIExpression(), !1248, ptr %9, !DIExpression(), !1241)
    #dbg_value(ptr %0, !1217, !DIExpression(), !1241)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1249
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1250
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1251
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1252
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1253
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1254
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1255
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1256
    #dbg_value(i32 0, !1238, !DIExpression(), !1241)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1257
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1258
    #dbg_value(ptr addrspace(271) %11, !1237, !DIExpression(), !1241)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !1259
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1260
    #dbg_value(ptr addrspace(271) %13, !1236, !DIExpression(), !1241)
  %14 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1261
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 544, !dbg !1262
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1263
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %16) #10, !dbg !1264
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1265
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %17, ptr noundef nonnull %4) #10, !dbg !1266
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1267
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1268
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef %19, ptr noundef nonnull %5) #10, !dbg !1269
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #10, !dbg !1270
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 240, !dbg !1271
  %21 = load float, ptr addrspace(271) %20, align 16, !dbg !1271
  call void @Vec3_Scale(ptr noundef nonnull %6, ptr noundef nonnull %5, float noundef %21) #10, !dbg !1272
  call void @Vec3_Add(ptr noundef nonnull %2, ptr noundef %17, ptr noundef nonnull %6) #10, !dbg !1273
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1274
  call void @Vec3_Sub(ptr noundef nonnull %22, ptr noundef %17, ptr noundef nonnull %6) #10, !dbg !1275
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 244, !dbg !1276
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1276
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef %19, float noundef %24) #10, !dbg !1277
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1278
  call void @Vec3_Add(ptr noundef nonnull %25, ptr noundef nonnull %2, ptr noundef nonnull %7) #10, !dbg !1279
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1280
  call void @Vec3_Add(ptr noundef nonnull %26, ptr noundef nonnull %22, ptr noundef nonnull %7) #10, !dbg !1281
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 188
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 160
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 192
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 168
    #dbg_value(i32 0, !1238, !DIExpression(), !1241)
    #dbg_value(i64 0, !1238, !DIExpression(), !1241)
  %31 = load float, ptr addrspace(271) %27, align 4, !dbg !1282
  %32 = fmul float %31, 0.000000e+00, !dbg !1285
  %33 = load float, ptr addrspace(271) %28, align 16, !dbg !1286
  %34 = fadd float %32, %33, !dbg !1287
  store float %34, ptr %3, align 16, !dbg !1288
  %35 = load float, ptr addrspace(271) %29, align 16, !dbg !1289
  %36 = fmul float %35, 0.000000e+00, !dbg !1290
  %37 = load float, ptr addrspace(271) %30, align 8, !dbg !1291
  %38 = fadd float %36, %37, !dbg !1292
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1293
  store float %38, ptr %39, align 4, !dbg !1294
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1295
  store float 1.000000e+00, ptr %40, align 8, !dbg !1296
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1297
  store float 0.000000e+00, ptr %41, align 4, !dbg !1298
    #dbg_value(i64 1, !1238, !DIExpression(), !1241)
  %42 = fadd float %31, %33, !dbg !1299
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1300
  store float %42, ptr %43, align 16, !dbg !1301
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1293
  store float %38, ptr %44, align 4, !dbg !1302
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !1295
  store float 1.000000e+00, ptr %45, align 8, !dbg !1303
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !1297
  store float 0.000000e+00, ptr %46, align 4, !dbg !1304
    #dbg_value(i64 2, !1238, !DIExpression(), !1241)
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !1300
  store float %34, ptr %47, align 16, !dbg !1305
  %48 = fadd float %35, %37, !dbg !1306
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !1293
  store float %48, ptr %49, align 4, !dbg !1307
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !1295
  store float 1.000000e+00, ptr %50, align 8, !dbg !1308
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !1297
  store float 0.000000e+00, ptr %51, align 4, !dbg !1309
    #dbg_value(i64 3, !1238, !DIExpression(), !1241)
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !1300
  store float %42, ptr %52, align 16, !dbg !1310
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !1293
  store float %48, ptr %53, align 4, !dbg !1311
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !1295
  store float 1.000000e+00, ptr %54, align 8, !dbg !1312
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !1297
  store float 0.000000e+00, ptr %55, align 4, !dbg !1313
    #dbg_value(i64 4, !1238, !DIExpression(), !1241)
  %56 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %8, ptr noundef nonnull %2, i32 noundef 4) #10, !dbg !1314
  %57 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1315
  %58 = load i32, ptr %57, align 8, !dbg !1315
  %59 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !1316
  %60 = load i32, ptr %59, align 8, !dbg !1316
  %61 = add nsw i32 %60, %58, !dbg !1317
  %62 = getelementptr inbounds nuw i8, ptr %8, i64 40, !dbg !1318
  %63 = load i32, ptr %62, align 8, !dbg !1318
  %64 = add nsw i32 %61, %63, !dbg !1319
  %65 = getelementptr inbounds nuw i8, ptr %8, i64 56, !dbg !1320
  %66 = load i32, ptr %65, align 8, !dbg !1320
  %67 = add nsw i32 %64, %66, !dbg !1321
  %68 = ashr i32 %67, 10, !dbg !1322
    #dbg_value(i32 %68, !1239, !DIExpression(), !1241)
    #dbg_value(i32 0, !1238, !DIExpression(), !1241)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 144
  %70 = addrspacecast ptr addrspace(271) %69 to ptr
  %71 = getelementptr inbounds nuw i8, ptr %9, i64 48
  %72 = getelementptr inbounds nuw i8, ptr %9, i64 96
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 312
    #dbg_value(i64 0, !1238, !DIExpression(), !1241)
  call void @ClipVtx_Set(ptr noundef nonnull %9, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef %70) #10, !dbg !1323
  call void @ClipVtx_Set(ptr noundef nonnull %71, ptr noundef nonnull %22, ptr noundef nonnull %43, ptr noundef %70) #10, !dbg !1326
  call void @ClipVtx_Set(ptr noundef nonnull %72, ptr noundef nonnull %25, ptr noundef nonnull %47, ptr noundef %70) #10, !dbg !1327
  %76 = load i8, ptr addrspace(271) %73, align 4, !dbg !1328
  %77 = zext i8 %76 to i32, !dbg !1329
  %78 = load i32, ptr addrspace(271) %74, align 16, !dbg !1330
  %79 = lshr i32 %78, 5, !dbg !1331
  %80 = and i32 %79, 1, !dbg !1332
  %81 = load i64, ptr addrspace(271) %75, align 8, !dbg !1333
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %9, i32 noundef %77, i32 noundef 0, i32 noundef 0, i32 noundef %80, i32 noundef 0, i64 noundef %81, i32 noundef %68) #10, !dbg !1334
    #dbg_value(i64 1, !1238, !DIExpression(), !1241)
  call void @ClipVtx_Set(ptr noundef nonnull %9, ptr noundef nonnull %22, ptr noundef nonnull %43, ptr noundef %70) #10, !dbg !1323
  call void @ClipVtx_Set(ptr noundef nonnull %71, ptr noundef nonnull %25, ptr noundef nonnull %47, ptr noundef %70) #10, !dbg !1326
  call void @ClipVtx_Set(ptr noundef nonnull %72, ptr noundef nonnull %26, ptr noundef nonnull %52, ptr noundef %70) #10, !dbg !1327
  %82 = load i8, ptr addrspace(271) %73, align 4, !dbg !1328
  %83 = zext i8 %82 to i32, !dbg !1329
  %84 = load i32, ptr addrspace(271) %74, align 16, !dbg !1330
  %85 = lshr i32 %84, 5, !dbg !1331
  %86 = and i32 %85, 1, !dbg !1332
  %87 = load i64, ptr addrspace(271) %75, align 8, !dbg !1333
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %9, i32 noundef %83, i32 noundef 0, i32 noundef 0, i32 noundef %86, i32 noundef 0, i64 noundef %87, i32 noundef %68) #10, !dbg !1334
    #dbg_value(i64 2, !1238, !DIExpression(), !1241)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1335
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1335
  ret void, !dbg !1336
}

; Function Attrs: noimplicitfloat
declare !dbg !1337 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1341 dso_local void @EftGfx_DrawPolyFixedZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBill_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !1344 {
    #dbg_value(ptr %0, !1349, !DIExpression(), !1357)
    #dbg_value(ptr %1, !1350, !DIExpression(), !1357)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1358
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1359
    #dbg_value(ptr addrspace(271) %4, !1351, !DIExpression(), !1357)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1360
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1361
    #dbg_value(ptr addrspace(271) %6, !1353, !DIExpression(), !1357)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1362
    #dbg_value(ptr addrspace(271) %7, !1354, !DIExpression(), !1357)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1363
  %9 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef 320) #10, !dbg !1364
  %p32fix.1 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(64) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(64) %1, i64 64, i1 false), !dbg !1365
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !1366
  %11 = load i32, ptr addrspace(271) %10, align 16, !dbg !1367
  %12 = or i32 %11, 1, !dbg !1368
  store i32 %12, ptr addrspace(271) %10, align 16, !dbg !1369
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1370
  %14 = load float, ptr %13, align 8, !dbg !1370
  %15 = fcmp ugt float %14, 0.000000e+00, !dbg !1372
  br i1 %15, label %18, label %16, !dbg !1373

16:                                               ; preds = %2
  %17 = or i32 %11, 17, !dbg !1374
  store i32 %17, ptr addrspace(271) %10, align 16, !dbg !1376
  br label %21, !dbg !1377

18:                                               ; preds = %2
  %19 = fmul float %14, 3.000000e+01, !dbg !1378
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !1380
  store float %19, ptr addrspace(271) %20, align 4, !dbg !1381
  br label %21

21:                                               ; preds = %18, %16
  %22 = load i32, ptr addrspace(271) %6, align 4, !dbg !1382
  %23 = and i32 %22, 1, !dbg !1384
  %24 = icmp eq i32 %23, 0, !dbg !1385
  br i1 %24, label %34, label %25, !dbg !1386

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1387
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1387
  %28 = fmul float %27, 3.000000e+01, !dbg !1389
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !1390
  store float %28, ptr addrspace(271) %29, align 16, !dbg !1391
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !1392
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !1392
  %32 = fmul float %28, %31, !dbg !1393
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !1394
  store float %32, ptr addrspace(271) %33, align 4, !dbg !1395
  br label %34, !dbg !1396

34:                                               ; preds = %21, %25
  %35 = phi i32 [ 0, %25 ], [ 2, %21 ]
  %36 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1397
  tail call void @EftLine_SetKey(ptr noundef %36, ptr noundef %8, i32 noundef %35) #10, !dbg !1397
  %37 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1398
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 140, !dbg !1399
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !1399
  %40 = tail call i32 @Port_Rand() #10, !dbg !1400
  %41 = sitofp i32 %40 to float, !dbg !1401
  %42 = fdiv float %41, 0x41DFFFFFE0000000, !dbg !1402
  %43 = fmul float %39, %42, !dbg !1403
  %44 = fmul float %43, 0x400921FB40000000, !dbg !1404
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !1405
  store float %44, ptr addrspace(271) %45, align 8, !dbg !1406
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 136, !dbg !1407
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1407
  %48 = tail call i32 @Port_Rand() #10, !dbg !1408
  %49 = sitofp i32 %48 to float, !dbg !1409
  %50 = fdiv float %49, 0x41DFFFFFE0000000, !dbg !1410
  %51 = fmul float %47, %50, !dbg !1411
  %52 = fmul float %51, 0x400921FB40000000, !dbg !1412
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !1413
  store float %52, ptr addrspace(271) %53, align 4, !dbg !1414
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1415
  %55 = load float, ptr addrspace(271) %54, align 8, !dbg !1416
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 240, !dbg !1417
  store float %55, ptr addrspace(271) %56, align 16, !dbg !1418
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !1419
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !1420
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 244, !dbg !1421
  store float %58, ptr addrspace(271) %59, align 4, !dbg !1422
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !1423
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1424
  tail call void @Vec3_Copy(ptr noundef %61, ptr noundef %37) #10, !dbg !1425
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !1426
  store float 0.000000e+00, ptr addrspace(271) %62, align 4, !dbg !1427
    #dbg_value(float 0.000000e+00, !1356, !DIExpression(), !1357)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1428
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !1428
  %65 = fmul float %64, 3.000000e+01, !dbg !1429
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 268, !dbg !1430
  store float %65, ptr addrspace(271) %66, align 4, !dbg !1431
  %67 = fcmp ugt float %65, 0.000000e+00, !dbg !1432
  br i1 %67, label %71, label %68, !dbg !1434

68:                                               ; preds = %34
  %69 = load i32, ptr addrspace(271) %10, align 16, !dbg !1435
  %70 = or i32 %69, 64, !dbg !1437
  store i32 %70, ptr addrspace(271) %10, align 16, !dbg !1438
  br label %71, !dbg !1439

71:                                               ; preds = %68, %34
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !1440
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !1440
  %74 = fmul float %73, 3.000000e+01, !dbg !1441
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 272, !dbg !1442
  store float %74, ptr addrspace(271) %75, align 16, !dbg !1443
  %76 = fcmp ugt float %74, 0.000000e+00, !dbg !1444
  br i1 %76, label %80, label %77, !dbg !1446

77:                                               ; preds = %71
  %78 = load i32, ptr addrspace(271) %10, align 16, !dbg !1447
  %79 = or i32 %78, 128, !dbg !1449
  store i32 %79, ptr addrspace(271) %10, align 16, !dbg !1450
  br label %82, !dbg !1451

80:                                               ; preds = %71
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !1452
  store float %74, ptr addrspace(271) %81, align 8, !dbg !1454
  br label %82

82:                                               ; preds = %80, %77
  %83 = load i32, ptr addrspace(271) %6, align 4, !dbg !1455
  %84 = and i32 %83, 8, !dbg !1457
  %85 = icmp eq i32 %84, 0, !dbg !1458
  br i1 %85, label %106, label %86, !dbg !1459

86:                                               ; preds = %82
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6, !dbg !1460
  %88 = load i8, ptr addrspace(271) %87, align 2, !dbg !1460
  %89 = zext i8 %88 to i32, !dbg !1462
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 7, !dbg !1463
  %91 = load i8, ptr addrspace(271) %90, align 1, !dbg !1463
  %92 = zext i8 %91 to i32, !dbg !1464
  %93 = mul nuw nsw i32 %92, %89, !dbg !1465
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !1466
  store i32 %93, ptr addrspace(271) %94, align 8, !dbg !1467
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1468
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !1468
  %97 = fmul float %96, 3.000000e+01, !dbg !1469
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !1470
  store float %97, ptr addrspace(271) %98, align 8, !dbg !1471
  %99 = load i8, ptr addrspace(271) %87, align 2, !dbg !1472
  %100 = uitofp i8 %99 to float, !dbg !1473
  %101 = fdiv float 1.000000e+00, %100, !dbg !1474
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 188, !dbg !1475
  store float %101, ptr addrspace(271) %102, align 4, !dbg !1476
  %103 = load i8, ptr addrspace(271) %90, align 1, !dbg !1477
  %104 = uitofp i8 %103 to float, !dbg !1478
  %105 = fdiv float 1.000000e+00, %104, !dbg !1479
  br label %112, !dbg !1480

106:                                              ; preds = %82
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !1481
  store float 0.000000e+00, ptr addrspace(271) %107, align 16, !dbg !1483
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 188, !dbg !1484
  store float 1.000000e+00, ptr addrspace(271) %108, align 4, !dbg !1485
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 164, !dbg !1486
  store float 1.000000e+00, ptr addrspace(271) %109, align 4, !dbg !1487
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 172, !dbg !1488
  store float 1.000000e+00, ptr addrspace(271) %110, align 4, !dbg !1489
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !1490
  store float 0.000000e+00, ptr addrspace(271) %111, align 8, !dbg !1491
  br label %112

112:                                              ; preds = %106, %86
  %113 = phi float [ 1.000000e+00, %106 ], [ %105, %86 ], !dbg !1492
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !1492
  store float %113, ptr addrspace(271) %114, align 16, !dbg !1492
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1493
  %116 = load ptr addrspace(271), ptr %115, align 16, !dbg !1493
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !1494
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1495
  %119 = load i32, ptr %118, align 4, !dbg !1495
    #dbg_value(ptr %8, !451, !DIExpression(), !1496)
    #dbg_value(ptr %117, !452, !DIExpression(), !1496)
    #dbg_value(i32 %119, !453, !DIExpression(), !1496)
    #dbg_value(i32 %119, !454, !DIExpression(), !1496)
  %120 = getelementptr inbounds nuw i8, ptr %8, i64 280, !dbg !1498
  %121 = sext i32 %119 to i64, !dbg !1499
  %122 = getelementptr inbounds %struct.EftYTex, ptr %117, i64 %121, !dbg !1499
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %120, ptr noundef nonnull readonly align 8 dereferenceable(16) %122, i64 16, i1 false), !dbg !1500
  %123 = getelementptr inbounds nuw i8, ptr %8, i64 296, !dbg !1501
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %123, ptr noundef nonnull readonly align 8 dereferenceable(16) %122, i64 16, i1 false), !dbg !1502
  %124 = getelementptr inbounds nuw i8, ptr %8, i64 36, !dbg !1503
  store i32 %119, ptr %124, align 4, !dbg !1504
  ret void, !dbg !1505
}

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: noimplicitfloat
declare !dbg !1509 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftBill_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !1512 {
    #dbg_value(ptr %0, !1514, !DIExpression(), !1516)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1517
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1518
    #dbg_value(ptr addrspace(271) %3, !1515, !DIExpression(), !1516)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1519
  store i32 0, ptr addrspace(271) %4, align 16, !dbg !1520
  ret void, !dbg !1521
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBill_Update(ptr noundef %0) #2 !dbg !1522 {
    #dbg_value(ptr %0, !1524, !DIExpression(), !1530)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1531
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1532
    #dbg_value(ptr addrspace(271) %3, !1525, !DIExpression(), !1530)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !1533
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1534
    #dbg_value(ptr addrspace(271) %5, !1526, !DIExpression(), !1530)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1535
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !1535
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 180, !dbg !1537
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !1537
  %10 = zext i8 %9 to i32, !dbg !1538
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %7, i32 noundef %10) #10, !dbg !1539
  %12 = icmp eq i32 %11, 0, !dbg !1540
  br i1 %12, label %16, label %13, !dbg !1541

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !1542
  br label %323, !dbg !1541

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !1544
  %18 = load float, ptr addrspace(271) %17, align 16, !dbg !1544
  %19 = fcmp ugt float %18, 0.000000e+00, !dbg !1547
  br i1 %19, label %298, label %20, !dbg !1548

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1549
    #dbg_value(ptr addrspace(271) %21, !1527, !DIExpression(), !1530)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 108, !dbg !1551
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !1551
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236, !dbg !1552
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !1552
  %26 = fadd float %23, %25, !dbg !1553
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !1554
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !1555
  %29 = fadd float %28, %26, !dbg !1556
  store float %29, ptr addrspace(271) %27, align 8, !dbg !1557
  %30 = tail call float @EftMath_WrapAngle(float noundef %29) #10, !dbg !1558
  store float %30, ptr addrspace(271) %27, align 8, !dbg !1559
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1560
  %32 = load float, ptr addrspace(271) %31, align 8, !dbg !1561
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !1562
  store float %32, ptr addrspace(271) %33, align 16, !dbg !1563
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !1564
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1565
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 244, !dbg !1566
  store float %35, ptr addrspace(271) %36, align 4, !dbg !1567
  %37 = load i32, ptr addrspace(271) %5, align 4, !dbg !1568
  %38 = and i32 %37, 4, !dbg !1570
  %39 = icmp eq i32 %38, 0, !dbg !1571
  br i1 %39, label %103, label %40, !dbg !1572

40:                                               ; preds = %20
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !1573
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !1573
  %43 = fcmp ogt float %42, 0.000000e+00, !dbg !1576
  br i1 %43, label %44, label %71, !dbg !1577

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 248, !dbg !1578
  %46 = load float, ptr addrspace(271) %45, align 8, !dbg !1578
  %47 = fdiv float %46, %42, !dbg !1580
    #dbg_value(float %47, !1528, !DIExpression(), !1530)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !1581
  %49 = load float, ptr addrspace(271) %48, align 8, !dbg !1581
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 124, !dbg !1582
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !1582
  %52 = fmul float %47, %51, !dbg !1583
  %53 = fadd float %49, %52, !dbg !1584
    #dbg_value(float %53, !1529, !DIExpression(), !1530)
  %54 = fmul float %32, %53, !dbg !1585
  store float %54, ptr addrspace(271) %33, align 16, !dbg !1586
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1587
  %56 = load i32, ptr addrspace(271) %55, align 16, !dbg !1587
  %57 = and i32 %56, 256, !dbg !1589
  %58 = icmp eq i32 %57, 0, !dbg !1590
  br i1 %58, label %59, label %64, !dbg !1591

59:                                               ; preds = %44
  %60 = fadd float %46, 1.000000e+00, !dbg !1592
  store float %60, ptr addrspace(271) %45, align 8, !dbg !1594
  %61 = fcmp ugt float %42, %60, !dbg !1595
  br i1 %61, label %71, label %62, !dbg !1597

62:                                               ; preds = %59
  store float %42, ptr addrspace(271) %45, align 8, !dbg !1598
  %63 = or disjoint i32 %56, 256, !dbg !1600
  br label %69, !dbg !1601

64:                                               ; preds = %44
  %65 = fadd float %46, -1.000000e+00, !dbg !1602
  store float %65, ptr addrspace(271) %45, align 8, !dbg !1604
  %66 = fcmp ugt float %65, 0.000000e+00, !dbg !1605
  br i1 %66, label %71, label %67, !dbg !1607

67:                                               ; preds = %64
  store float 0.000000e+00, ptr addrspace(271) %45, align 8, !dbg !1608
  %68 = and i32 %56, -257, !dbg !1610
  br label %69, !dbg !1611

69:                                               ; preds = %67, %62
  %70 = phi i32 [ %63, %62 ], [ %68, %67 ]
  store i32 %70, ptr addrspace(271) %55, align 16, !dbg !1612
  br label %71, !dbg !1613

71:                                               ; preds = %69, %59, %64, %40
  %72 = phi float [ %54, %64 ], [ %54, %59 ], [ %32, %40 ], [ %54, %69 ]
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 140, !dbg !1613
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !1613
  %75 = fcmp ogt float %74, 0.000000e+00, !dbg !1615
  br i1 %75, label %76, label %103, !dbg !1616

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 252, !dbg !1617
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !1617
  %79 = fdiv float %78, %74, !dbg !1619
    #dbg_value(float %79, !1528, !DIExpression(), !1530)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !1620
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !1620
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 136, !dbg !1621
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !1621
  %84 = fmul float %79, %83, !dbg !1622
  %85 = fadd float %81, %84, !dbg !1623
    #dbg_value(float %85, !1529, !DIExpression(), !1530)
  %86 = fmul float %35, %85, !dbg !1624
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1625
  %88 = load i32, ptr addrspace(271) %87, align 16, !dbg !1625
  %89 = and i32 %88, 512, !dbg !1627
  %90 = icmp eq i32 %89, 0, !dbg !1628
  br i1 %90, label %91, label %96, !dbg !1629

91:                                               ; preds = %76
  %92 = fadd float %78, 1.000000e+00, !dbg !1630
  store float %92, ptr addrspace(271) %77, align 4, !dbg !1632
  %93 = fcmp ugt float %74, %92, !dbg !1633
  br i1 %93, label %103, label %94, !dbg !1635

94:                                               ; preds = %91
  store float %74, ptr addrspace(271) %77, align 4, !dbg !1636
  %95 = or disjoint i32 %88, 512, !dbg !1638
  br label %101, !dbg !1639

96:                                               ; preds = %76
  %97 = fadd float %78, -1.000000e+00, !dbg !1640
  store float %97, ptr addrspace(271) %77, align 4, !dbg !1642
  %98 = fcmp ugt float %97, 0.000000e+00, !dbg !1643
  br i1 %98, label %103, label %99, !dbg !1645

99:                                               ; preds = %96
  store float 0.000000e+00, ptr addrspace(271) %77, align 4, !dbg !1646
  %100 = and i32 %88, -513, !dbg !1648
  br label %101, !dbg !1649

101:                                              ; preds = %94, %99
  %102 = phi i32 [ %100, %99 ], [ %95, %94 ]
  store i32 %102, ptr addrspace(271) %87, align 16, !dbg !1650
  br label %103, !dbg !1651

103:                                              ; preds = %101, %71, %96, %91, %20
  %104 = phi float [ %35, %71 ], [ %86, %96 ], [ %35, %20 ], [ %86, %91 ], [ %86, %101 ], !dbg !1652
  %105 = phi float [ %72, %71 ], [ %72, %96 ], [ %32, %20 ], [ %72, %91 ], [ %72, %101 ], !dbg !1653
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !1651
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !1651
  %108 = fmul float %107, %105, !dbg !1654
  store float %108, ptr addrspace(271) %33, align 16, !dbg !1655
  %109 = fmul float %107, %104, !dbg !1656
  store float %109, ptr addrspace(271) %36, align 4, !dbg !1657
  %110 = load i32, ptr addrspace(271) %5, align 4, !dbg !1658
  %111 = and i32 %110, 8, !dbg !1660
  %112 = icmp eq i32 %111, 0, !dbg !1661
  br i1 %112, label %149, label %113, !dbg !1662

113:                                              ; preds = %103
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 183, !dbg !1663
  %115 = load i8, ptr addrspace(271) %114, align 1, !dbg !1663
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 6, !dbg !1665
  %117 = load i8, ptr addrspace(271) %116, align 2, !dbg !1665
  %118 = urem i8 %115, %117, !dbg !1666
  %119 = uitofp i8 %118 to float, !dbg !1667
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 188, !dbg !1668
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !1668
  %122 = fmul float %121, %119, !dbg !1669
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1670
  store float %122, ptr addrspace(271) %123, align 16, !dbg !1671
  %124 = fadd float %121, %122, !dbg !1672
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !1673
  store float %124, ptr addrspace(271) %125, align 4, !dbg !1674
  %126 = load i8, ptr addrspace(271) %116, align 2, !dbg !1675
  %127 = udiv i8 %115, %126, !dbg !1676
  %128 = uitofp i8 %127 to float, !dbg !1677
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !1678
  %130 = load float, ptr addrspace(271) %129, align 16, !dbg !1678
  %131 = fmul float %130, %128, !dbg !1679
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !1680
  store float %131, ptr addrspace(271) %132, align 8, !dbg !1681
  %133 = fadd float %130, %131, !dbg !1682
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !1683
  store float %133, ptr addrspace(271) %134, align 4, !dbg !1684
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 196, !dbg !1685
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !1686
  %137 = fadd float %136, 1.000000e+00, !dbg !1687
  store float %137, ptr addrspace(271) %135, align 4, !dbg !1688
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 200, !dbg !1689
  %139 = load float, ptr addrspace(271) %138, align 8, !dbg !1689
  %140 = fcmp ugt float %139, %137, !dbg !1691
  br i1 %140, label %149, label %141, !dbg !1692

141:                                              ; preds = %113
  %142 = fsub float %137, %139, !dbg !1693
  store float %142, ptr addrspace(271) %135, align 4, !dbg !1695
  %143 = add i8 %115, 1, !dbg !1696
  %144 = zext i8 %143 to i32, !dbg !1697
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !1699
  %146 = load i32, ptr addrspace(271) %145, align 8, !dbg !1699
  %147 = icmp sgt i32 %146, %144, !dbg !1700
  %148 = select i1 %147, i8 %143, i8 0, !dbg !1701
  store i8 %148, ptr addrspace(271) %114, align 1, !dbg !1702
  br label %149, !dbg !1701

149:                                              ; preds = %141, %113, %103
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !1703
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !1704
  %152 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1705
  tail call void @Vec4_Copy(ptr noundef %151, ptr noundef %152) #10, !dbg !1706
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1707
  %154 = load i32, ptr addrspace(271) %153, align 16, !dbg !1707
  %155 = and i32 %154, 64, !dbg !1709
  %156 = icmp eq i32 %155, 0, !dbg !1710
  br i1 %156, label %157, label %172, !dbg !1711

157:                                              ; preds = %149
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 260, !dbg !1712
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !1712
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 268, !dbg !1714
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !1714
  %162 = fdiv float %159, %161, !dbg !1715
    #dbg_value(float %162, !1528, !DIExpression(), !1530)
  %163 = fadd float %159, 1.000000e+00, !dbg !1716
  store float %163, ptr addrspace(271) %158, align 4, !dbg !1717
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !1718
  %165 = load float, ptr addrspace(271) %164, align 4, !dbg !1719
  %166 = fmul float %162, %165, !dbg !1720
  store float %166, ptr addrspace(271) %164, align 4, !dbg !1721
  %167 = fcmp ugt float %161, %163, !dbg !1722
  br i1 %167, label %172, label %168, !dbg !1724

168:                                              ; preds = %157
  %169 = or disjoint i32 %154, 64, !dbg !1725
  store i32 %169, ptr addrspace(271) %153, align 16, !dbg !1727
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 76, !dbg !1728
  %171 = load float, ptr addrspace(271) %170, align 4, !dbg !1729
  store float %171, ptr addrspace(271) %164, align 4, !dbg !1730
  br label %172, !dbg !1731

172:                                              ; preds = %157, %168, %149
  %173 = phi i32 [ %154, %157 ], [ %169, %168 ], [ %154, %149 ], !dbg !1732
  %174 = and i32 %173, 2, !dbg !1734
  %175 = icmp eq i32 %174, 0, !dbg !1735
  br i1 %175, label %198, label %176, !dbg !1736

176:                                              ; preds = %172
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 212, !dbg !1737
  %178 = load float, ptr addrspace(271) %177, align 4, !dbg !1737
  %179 = fcmp ugt float %178, 0.000000e+00, !dbg !1738
  br i1 %179, label %198, label %180, !dbg !1739

180:                                              ; preds = %176
  %181 = and i32 %173, 128, !dbg !1740
  %182 = icmp eq i32 %181, 0, !dbg !1743
  br i1 %182, label %183, label %196, !dbg !1744

183:                                              ; preds = %180
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 264, !dbg !1745
  %185 = load float, ptr addrspace(271) %184, align 8, !dbg !1745
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 272, !dbg !1747
  %187 = load float, ptr addrspace(271) %186, align 16, !dbg !1747
  %188 = fdiv float %185, %187, !dbg !1748
    #dbg_value(float %188, !1528, !DIExpression(), !1530)
  %189 = fadd float %185, -1.000000e+00, !dbg !1749
  store float %189, ptr addrspace(271) %184, align 8, !dbg !1750
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !1751
  %191 = load float, ptr addrspace(271) %190, align 4, !dbg !1752
  %192 = fmul float %188, %191, !dbg !1753
  store float %192, ptr addrspace(271) %190, align 4, !dbg !1754
  %193 = fcmp ugt float %189, 0.000000e+00, !dbg !1755
  br i1 %193, label %198, label %194, !dbg !1757

194:                                              ; preds = %183
  store float 0.000000e+00, ptr addrspace(271) %190, align 4, !dbg !1758
  %195 = or disjoint i32 %173, 128, !dbg !1760
  store i32 %195, ptr addrspace(271) %153, align 16, !dbg !1761
  br label %198, !dbg !1762

196:                                              ; preds = %180
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !1763
  store float 0.000000e+00, ptr addrspace(271) %197, align 4, !dbg !1765
  br label %198

198:                                              ; preds = %196, %194, %183, %176, %172
  %199 = phi i32 [ %173, %196 ], [ %195, %194 ], [ %173, %183 ], [ %173, %176 ], [ %173, %172 ]
  %200 = load i32, ptr addrspace(271) %5, align 4, !dbg !1766
  %201 = and i32 %200, 16, !dbg !1768
  %202 = icmp eq i32 %201, 0, !dbg !1769
  br i1 %202, label %249, label %203, !dbg !1770

203:                                              ; preds = %198
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !1771
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !1771
  %206 = fcmp ogt float %205, 0.000000e+00, !dbg !1772
  br i1 %206, label %207, label %249, !dbg !1773

207:                                              ; preds = %203
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 256, !dbg !1774
  %209 = load float, ptr addrspace(271) %208, align 16, !dbg !1774
  %210 = fdiv float %209, %205, !dbg !1776
    #dbg_value(float %210, !1528, !DIExpression(), !1530)
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !1777
  %212 = load float, ptr addrspace(271) %211, align 16, !dbg !1778
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !1779
  %214 = load float, ptr addrspace(271) %213, align 4, !dbg !1780
  %215 = fmul float %210, %214, !dbg !1781
  %216 = fadd float %212, %215, !dbg !1782
    #dbg_value(float %216, !1529, !DIExpression(), !1530)
  %217 = load float, ptr addrspace(271) %150, align 16, !dbg !1783
  %218 = fmul float %217, %216, !dbg !1784
  store float %218, ptr addrspace(271) %150, align 16, !dbg !1785
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !1786
  %220 = load float, ptr addrspace(271) %219, align 4, !dbg !1786
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !1787
  %222 = load float, ptr addrspace(271) %221, align 16, !dbg !1787
  %223 = fmul float %210, %222, !dbg !1788
  %224 = fadd float %220, %223, !dbg !1789
    #dbg_value(float %224, !1529, !DIExpression(), !1530)
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !1790
  %226 = load float, ptr addrspace(271) %225, align 4, !dbg !1791
  %227 = fmul float %226, %224, !dbg !1792
  store float %227, ptr addrspace(271) %225, align 4, !dbg !1793
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !1794
  %229 = load float, ptr addrspace(271) %228, align 8, !dbg !1794
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1795
  %231 = load float, ptr addrspace(271) %230, align 4, !dbg !1795
  %232 = fmul float %210, %231, !dbg !1796
  %233 = fadd float %229, %232, !dbg !1797
    #dbg_value(float %233, !1529, !DIExpression(), !1530)
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !1798
  %235 = load float, ptr addrspace(271) %234, align 8, !dbg !1799
  %236 = fmul float %235, %233, !dbg !1800
  store float %236, ptr addrspace(271) %234, align 8, !dbg !1801
  %237 = and i32 %199, 1024, !dbg !1802
  %238 = icmp eq i32 %237, 0, !dbg !1804
  br i1 %238, label %239, label %244, !dbg !1805

239:                                              ; preds = %207
  %240 = fadd float %209, 1.000000e+00, !dbg !1806
  store float %240, ptr addrspace(271) %208, align 16, !dbg !1808
  %241 = fcmp ugt float %205, %240, !dbg !1809
  br i1 %241, label %249, label %242, !dbg !1811

242:                                              ; preds = %239
  store float %205, ptr addrspace(271) %208, align 16, !dbg !1812
  %243 = or disjoint i32 %199, 1024, !dbg !1814
  br label %249, !dbg !1815

244:                                              ; preds = %207
  %245 = fadd float %209, -1.000000e+00, !dbg !1816
  store float %245, ptr addrspace(271) %208, align 16, !dbg !1818
  %246 = fcmp ugt float %245, 0.000000e+00, !dbg !1819
  br i1 %246, label %249, label %247, !dbg !1821

247:                                              ; preds = %244
  store float 0.000000e+00, ptr addrspace(271) %208, align 16, !dbg !1822
  %248 = and i32 %199, -1025, !dbg !1824
  br label %249, !dbg !1825

249:                                              ; preds = %242, %239, %247, %244, %203, %198
  %250 = phi i32 [ %243, %242 ], [ %199, %239 ], [ %248, %247 ], [ %199, %244 ], [ %199, %203 ], [ %199, %198 ]
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !1826
  %252 = load float, ptr addrspace(271) %251, align 4, !dbg !1826
  %253 = fcmp ugt float %252, 0.000000e+00, !dbg !1828
  br i1 %253, label %254, label %260, !dbg !1829

254:                                              ; preds = %249
  %255 = load float, ptr addrspace(271) %33, align 16, !dbg !1830
  %256 = fcmp ugt float %255, 0.000000e+00, !dbg !1831
  br i1 %256, label %257, label %260, !dbg !1832

257:                                              ; preds = %254
  %258 = load float, ptr addrspace(271) %36, align 4, !dbg !1833
  %259 = fcmp ugt float %258, 0.000000e+00, !dbg !1834
  br i1 %259, label %262, label %260, !dbg !1835

260:                                              ; preds = %257, %254, %249
  %261 = and i32 %250, -9, !dbg !1836
  br label %264, !dbg !1838

262:                                              ; preds = %257
  %263 = or i32 %250, 8, !dbg !1839
  br label %264

264:                                              ; preds = %262, %260
  %265 = phi i32 [ %263, %262 ], [ %261, %260 ], !dbg !1841
  store i32 %265, ptr addrspace(271) %153, align 16, !dbg !1841
  %266 = load i32, ptr addrspace(271) %5, align 4, !dbg !1842
  %267 = and i32 %266, 1, !dbg !1844
  %268 = icmp eq i32 %267, 0, !dbg !1845
  br i1 %268, label %282, label %269, !dbg !1846

269:                                              ; preds = %264
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 220, !dbg !1847
  %271 = load float, ptr addrspace(271) %270, align 4, !dbg !1847
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !1848
  %273 = load float, ptr addrspace(271) %272, align 16, !dbg !1848
  %274 = fcmp ugt float %271, %273, !dbg !1849
  br i1 %274, label %282, label %275, !dbg !1850

275:                                              ; preds = %269
  %276 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1851
  tail call void @EftLine_Animate(ptr noundef %276) #10, !dbg !1853
  %277 = load float, ptr addrspace(271) %270, align 4, !dbg !1854
  %278 = fadd float %277, 1.000000e+00, !dbg !1855
  store float %278, ptr addrspace(271) %270, align 4, !dbg !1856
  %279 = load float, ptr addrspace(271) %272, align 16, !dbg !1857
  %280 = fcmp ugt float %279, %278, !dbg !1859
  br i1 %280, label %282, label %281, !dbg !1860

281:                                              ; preds = %275
  tail call void @EftLine_SetKey(ptr noundef %152, ptr noundef %276, i32 noundef 2) #10, !dbg !1861
  br label %282, !dbg !1863

282:                                              ; preds = %275, %281, %269, %264
  %283 = load i32, ptr addrspace(271) %153, align 16, !dbg !1864
  %284 = and i32 %283, 16, !dbg !1866
  %285 = icmp eq i32 %284, 0, !dbg !1867
  br i1 %285, label %286, label %302, !dbg !1868

286:                                              ; preds = %282
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !1869
  %288 = load float, ptr addrspace(271) %287, align 4, !dbg !1871
  %289 = fadd float %288, -1.000000e+00, !dbg !1872
  store float %289, ptr addrspace(271) %287, align 4, !dbg !1873
  %290 = fcmp ugt float %289, 0.000000e+00, !dbg !1874
  br i1 %290, label %302, label %291, !dbg !1876

291:                                              ; preds = %286
  %292 = or i32 %283, 2, !dbg !1877
  store i32 %292, ptr addrspace(271) %153, align 16, !dbg !1879
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 216, !dbg !1880
  %294 = load float, ptr addrspace(271) %293, align 8, !dbg !1880
  %295 = fcmp ogt float %294, 0.000000e+00, !dbg !1882
  br i1 %295, label %296, label %302, !dbg !1883

296:                                              ; preds = %291
  %297 = or i32 %283, 2050, !dbg !1884
  store i32 %297, ptr addrspace(271) %153, align 16, !dbg !1886
  br label %302, !dbg !1887

298:                                              ; preds = %16
  %299 = fadd float %18, -1.000000e+00, !dbg !1888
  store float %299, ptr addrspace(271) %17, align 16, !dbg !1890
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176
  %301 = load i32, ptr addrspace(271) %300, align 16, !dbg !1891
  br label %302

302:                                              ; preds = %282, %291, %296, %286, %298
  %303 = phi i32 [ %283, %282 ], [ %292, %291 ], [ %297, %296 ], [ %283, %286 ], [ %301, %298 ], !dbg !1891
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1891
  %305 = and i32 %303, 2, !dbg !1893
  %306 = icmp eq i32 %305, 0, !dbg !1894
  br i1 %306, label %323, label %307, !dbg !1895

307:                                              ; preds = %302
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 212, !dbg !1896
  %309 = load float, ptr addrspace(271) %308, align 4, !dbg !1896
  %310 = fcmp ogt float %309, 0.000000e+00, !dbg !1899
  br i1 %310, label %311, label %313, !dbg !1900

311:                                              ; preds = %307
  %312 = fadd float %309, -1.000000e+00, !dbg !1901
  store float %312, ptr addrspace(271) %308, align 4, !dbg !1903
  br label %313, !dbg !1904

313:                                              ; preds = %311, %307
  %314 = phi float [ %312, %311 ], [ %309, %307 ], !dbg !1905
  %315 = fcmp ugt float %314, 0.000000e+00, !dbg !1907
  br i1 %315, label %323, label %316, !dbg !1908

316:                                              ; preds = %313
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !1909
  %318 = load float, ptr addrspace(271) %317, align 4, !dbg !1909
  %319 = fcmp ugt float %318, 0.000000e+00, !dbg !1910
  br i1 %319, label %323, label %320, !dbg !1911

320:                                              ; preds = %316
  %321 = load i32, ptr addrspace(271) %304, align 16, !dbg !1912
  %322 = or i32 %321, 4, !dbg !1914
  store i32 %322, ptr addrspace(271) %304, align 16, !dbg !1915
  br label %323, !dbg !1916

323:                                              ; preds = %13, %302, %320, %316, %313
  %324 = phi i32 [ %15, %13 ], [ %303, %302 ], [ %322, %320 ], [ %303, %316 ], [ %303, %313 ], !dbg !1542
  %325 = and i32 %324, 4, !dbg !1917
  %326 = icmp eq i32 %325, 0, !dbg !1918
  br i1 %326, label %328, label %327, !dbg !1919

327:                                              ; preds = %323
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #10, !dbg !1920
  br label %360, !dbg !1922

328:                                              ; preds = %323
  %329 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1923
    #dbg_value(ptr %329, !470, !DIExpression(), !1925)
    #dbg_value(ptr %329, !471, !DIExpression(), !1925)
  %330 = getelementptr inbounds nuw i8, ptr %329, i64 48, !dbg !1927
  %331 = load ptr addrspace(271), ptr %330, align 16, !dbg !1927
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 260, !dbg !1928
  %333 = load i32, ptr addrspace(271) %332, align 4, !dbg !1928
  %334 = getelementptr inbounds nuw i8, ptr %329, i64 36, !dbg !1929
  %335 = load i32, ptr %334, align 4, !dbg !1929
  %336 = shl nuw i32 1, %335, !dbg !1930
  %337 = and i32 %336, %333, !dbg !1931
  %338 = icmp eq i32 %337, 0, !dbg !1932
  %339 = getelementptr inbounds nuw i8, ptr %329, i64 312, !dbg !1933
  br i1 %338, label %340, label %357, !dbg !1934

340:                                              ; preds = %328
  %341 = getelementptr inbounds nuw i8, ptr %329, i64 280, !dbg !1935
  %342 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %341, i32 noundef 1, i32 noundef 0) #10, !dbg !1936
  store i64 %342, ptr %339, align 8, !dbg !1937
  %343 = getelementptr inbounds nuw i8, ptr %329, i64 296, !dbg !1938
  %344 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %343) #10, !dbg !1939
  %345 = shl i64 %344, 37, !dbg !1940
  %346 = load i64, ptr %339, align 8, !dbg !1941
  %347 = or i64 %346, %345, !dbg !1942
  store i64 %347, ptr %339, align 8, !dbg !1943
  %348 = load ptr addrspace(271), ptr %330, align 16, !dbg !1944
  %349 = load i32, ptr %334, align 4, !dbg !1945
  %350 = getelementptr inbounds %struct.EftYTex, ptr addrspace(271) %348, i32 %349, !dbg !1946
  store i64 %347, ptr addrspace(271) %350, align 8, !dbg !1947
  %351 = load i32, ptr %334, align 4, !dbg !1948
  %352 = shl nuw i32 1, %351, !dbg !1949
  %353 = load ptr addrspace(271), ptr %330, align 16, !dbg !1950
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 260, !dbg !1951
  %355 = load i32, ptr addrspace(271) %354, align 4, !dbg !1952
  %356 = or i32 %355, %352, !dbg !1953
  store i32 %356, ptr addrspace(271) %354, align 4, !dbg !1954
  br label %360, !dbg !1955

357:                                              ; preds = %328
  %358 = getelementptr inbounds %struct.EftYTex, ptr addrspace(271) %331, i32 %335, !dbg !1956
  %359 = load i64, ptr addrspace(271) %358, align 8, !dbg !1957
  store i64 %359, ptr %339, align 8, !dbg !1958
  br label %360

360:                                              ; preds = %357, %340, %327
  ret void, !dbg !1959
}

; Function Attrs: noimplicitfloat
declare !dbg !1960 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1963 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1966 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBill_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !1967 {
    #dbg_value(ptr %0, !1969, !DIExpression(), !1970)
  ret void, !dbg !1971
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBill_Reset(ptr noundef %0) local_unnamed_addr #2 !dbg !1972 {
    #dbg_value(ptr %0, !1974, !DIExpression(), !1975)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !1976
  ret void, !dbg !1977
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBill_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !1978 {
    #dbg_value(ptr %0, !1980, !DIExpression(), !1983)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1984
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1985
    #dbg_value(ptr addrspace(271) %3, !1981, !DIExpression(), !1983)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !1986
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1987
    #dbg_value(ptr addrspace(271) %5, !1982, !DIExpression(), !1983)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1988
  %7 = load i32, ptr addrspace(271) %6, align 16, !dbg !1988
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 180, !dbg !1990
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !1990
  %10 = zext i8 %9 to i32, !dbg !1991
  %11 = tail call i32 @BtlScene_IsEffectHidden(i32 noundef %7, i32 noundef %10) #10, !dbg !1992
  %12 = icmp eq i32 %11, 0, !dbg !1993
  br i1 %12, label %13, label %94, !dbg !1994

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1995
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !1995
  %16 = and i32 %15, 32, !dbg !1997
  %17 = icmp eq i32 %16, 0, !dbg !1998
  br i1 %17, label %24, label %18, !dbg !1999

18:                                               ; preds = %13
  %19 = load i32, ptr addrspace(271) %6, align 16, !dbg !2000
  %20 = tail call i32 @BtlScene_IsCharInView(i32 noundef %19) #10, !dbg !2001
  %21 = icmp eq i32 %20, 0, !dbg !2002
  br i1 %21, label %94, label %22, !dbg !2003

22:                                               ; preds = %18
  %23 = load i32, ptr addrspace(271) %14, align 16, !dbg !2004
  br label %24, !dbg !2003

24:                                               ; preds = %22, %13
  %25 = phi i32 [ %23, %22 ], [ %15, %13 ], !dbg !2004
  %26 = and i32 %25, 8, !dbg !2006
  %27 = icmp eq i32 %26, 0, !dbg !2007
  br i1 %27, label %94, label %28, !dbg !2008

28:                                               ; preds = %24
  tail call void @Vu0Cur_Push() #10, !dbg !2009
  %29 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2010
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 320, !dbg !2011
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2012
  tail call void @Vu0Cur_LoadMtx(ptr noundef %31) #10, !dbg !2013
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5, !dbg !2014
  %33 = load i8, ptr addrspace(271) %32, align 1, !dbg !2015
  switch i8 %33, label %93 [
    i8 0, label %34
    i8 1, label %87
  ], !dbg !2016

34:                                               ; preds = %28
  %35 = load i32, ptr addrspace(271) %5, align 4, !dbg !2017
  %36 = and i32 %35, 2, !dbg !2020
  %37 = icmp eq i32 %36, 0, !dbg !2021
  %38 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2022
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !2022
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2022
  br i1 %37, label %65, label %41, !dbg !2023

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2024
  %43 = load i8, ptr addrspace(271) %42, align 4, !dbg !2024
  %44 = zext i8 %43 to i32, !dbg !2026
  %45 = load i32, ptr addrspace(271) %14, align 16, !dbg !2027
  %46 = and i32 %45, 32, !dbg !2028
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 312, !dbg !2029
  %48 = load i64, ptr addrspace(271) %47, align 8, !dbg !2029
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !2030
  %50 = load float, ptr addrspace(271) %49, align 16, !dbg !2030
  %51 = fmul float %50, 6.250000e-02, !dbg !2031
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 244, !dbg !2032
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !2032
  %54 = fmul float %53, 6.250000e-02, !dbg !2033
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !2034
  %56 = load float, ptr addrspace(271) %55, align 16, !dbg !2034
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !2035
  %58 = load float, ptr addrspace(271) %57, align 8, !dbg !2035
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2036
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !2036
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !2037
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !2037
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !2038
  %64 = load float, ptr addrspace(271) %63, align 8, !dbg !2038
  tail call void @EftPrim_DrawQuadDepth(ptr noundef %38, ptr noundef %40, i32 noundef %44, i32 noundef %46, i64 noundef %48, float noundef %51, float noundef %54, float noundef %56, float noundef %58, float noundef %60, float noundef %62, float noundef %64) #10, !dbg !2039
  br label %93, !dbg !2040

65:                                               ; preds = %34
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !2041
  %67 = load float, ptr addrspace(271) %66, align 16, !dbg !2041
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 244, !dbg !2043
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !2043
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !2044
  %71 = load float, ptr addrspace(271) %70, align 16, !dbg !2044
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !2045
  %73 = load float, ptr addrspace(271) %72, align 8, !dbg !2045
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 164, !dbg !2046
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !2046
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !2047
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !2047
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !2048
  %79 = load float, ptr addrspace(271) %78, align 8, !dbg !2048
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2049
  %81 = load i8, ptr addrspace(271) %80, align 4, !dbg !2049
  %82 = zext i8 %81 to i32, !dbg !2050
  %83 = load i32, ptr addrspace(271) %14, align 16, !dbg !2051
  %84 = and i32 %83, 32, !dbg !2052
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 312, !dbg !2053
  %86 = load i64, ptr addrspace(271) %85, align 8, !dbg !2053
  tail call void @EftGfx_DrawSprite(ptr noundef %38, ptr noundef %40, float noundef %67, float noundef %69, float noundef %71, float noundef %73, float noundef %75, float noundef %77, float noundef %79, i32 noundef %82, i32 noundef %84, i64 noundef %86) #10, !dbg !2054
  br label %93

87:                                               ; preds = %28
  %88 = load i32, ptr addrspace(271) %5, align 4, !dbg !2055
  %89 = and i32 %88, 2, !dbg !2057
  %90 = icmp eq i32 %89, 0, !dbg !2058
  br i1 %90, label %92, label %91, !dbg !2059

91:                                               ; preds = %87
  tail call void @EftLine_DrawClipped(ptr noundef nonnull %0) #10, !dbg !2060
  br label %93, !dbg !2062

92:                                               ; preds = %87
  tail call void @EftLine_DrawSprite(ptr noundef nonnull %0) #10, !dbg !2063
  br label %93

93:                                               ; preds = %91, %92, %41, %65, %28
  tail call void @Vu0Cur_Pop() #10, !dbg !2065
  br label %94, !dbg !2066

94:                                               ; preds = %24, %18, %1, %93
  ret void, !dbg !2067
}

; Function Attrs: noimplicitfloat
declare !dbg !2068 dso_local i32 @BtlScene_IsEffectHidden(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2069 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2072 dso_local void @Vu0Cur_Push() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2075 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2079 dso_local void @EftPrim_DrawQuadDepth(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i64 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2082 dso_local void @EftGfx_DrawSprite(ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2085 dso_local void @Vu0Cur_Pop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBillMgr_Init(ptr noundef %0) local_unnamed_addr #2 !dbg !2086 {
    #dbg_value(ptr %0, !2088, !DIExpression(), !2091)
  %2 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !2092
    #dbg_value(i32 %2, !2089, !DIExpression(), !2093)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 4) #10, !dbg !2094
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2095
  store ptr addrspace(271) %4, ptr @gEftBillUnused, align 4, !dbg !2096
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2097
  %5 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 40, i32 noundef 320) #10, !dbg !2098
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2099
  store ptr addrspace(271) %6, ptr @gEftBillList, align 4, !dbg !2100
  ret void, !dbg !2101
}

; Function Attrs: noimplicitfloat
declare !dbg !2102 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2103 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2106 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBillMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !2109 {
    #dbg_value(ptr %0, !2111, !DIExpression(), !2116)
  %2 = load ptr addrspace(271), ptr @gEftBillUnused, align 4, !dbg !2117
    #dbg_value(ptr addrspace(271) %2, !2112, !DIExpression(), !2118)
  %3 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !2119
    #dbg_value(i32 %3, !2115, !DIExpression(), !2118)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2120
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #10, !dbg !2121
  store ptr addrspace(271) null, ptr @gEftBillUnused, align 4, !dbg !2122
  ret void, !dbg !2123
}

; Function Attrs: noimplicitfloat
declare !dbg !2124 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBillMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !2127 {
    #dbg_value(ptr %0, !2129, !DIExpression(), !2130)
  ret void, !dbg !2131
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBillMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !2132 {
    #dbg_value(ptr %0, !2134, !DIExpression(), !2135)
  ret void, !dbg !2136
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftBill_Create(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !2137 {
  %2 = alloca %struct.EftBillArg, align 16, !DIAssignID !2143
    #dbg_assign(i1 poison, !2142, !DIExpression(), !2143, ptr %2, !DIExpression(), !2144)
    #dbg_value(ptr %0, !2141, !DIExpression(), !2144)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2145
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %2, ptr noundef nonnull align 16 dereferenceable(64) %0, i64 64, i1 false), !dbg !2146, !DIAssignID !2147
    #dbg_assign(i1 poison, !2142, !DIExpression(), !2147, ptr %2, !DIExpression(), !2144)
  %3 = load ptr addrspace(271), ptr @gEftBillList, align 4, !dbg !2148
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2148
  %5 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %4, ptr noundef nonnull @D_002C40F0, ptr noundef nonnull %2) #10, !dbg !2149
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2150
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2151
  ret ptr %6, !dbg !2152
}

; Function Attrs: noimplicitfloat
declare dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2153 {
    #dbg_value(ptr %0, !2157, !DIExpression(), !2159)
  %2 = icmp eq ptr %0, null, !dbg !2160
  br i1 %2, label %22, label %3, !dbg !2162

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2163
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2163
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2165
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2166
  br i1 %7, label %8, label %22, !dbg !2167

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2168
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2169
    #dbg_value(ptr addrspace(271) %10, !2158, !DIExpression(), !2159)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !2170
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2170
  %13 = and i32 %12, 1, !dbg !2172
  %14 = icmp eq i32 %13, 0, !dbg !2173
  br i1 %14, label %22, label %15, !dbg !2174

15:                                               ; preds = %8
  %16 = or i32 %12, 2, !dbg !2175
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !2176
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 216, !dbg !2177
  %18 = load float, ptr addrspace(271) %17, align 8, !dbg !2177
  %19 = fcmp ogt float %18, 0.000000e+00, !dbg !2179
  br i1 %19, label %20, label %22, !dbg !2180

20:                                               ; preds = %15
  %21 = or i32 %12, 2050, !dbg !2181
  store i32 %21, ptr addrspace(271) %11, align 16, !dbg !2183
  br label %22, !dbg !2184

22:                                               ; preds = %15, %20, %8, %3, %1
  %23 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 0, %8 ], [ 1, %20 ], [ 1, %15 ], !dbg !2159
  ret i32 %23, !dbg !2185
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2186 {
    #dbg_value(ptr %0, !2188, !DIExpression(), !2190)
  %2 = icmp eq ptr %0, null, !dbg !2191
  br i1 %2, label %17, label %3, !dbg !2193

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2194
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2194
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2196
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2197
  br i1 %7, label %8, label %17, !dbg !2198

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2199
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2200
    #dbg_value(ptr addrspace(271) %10, !2189, !DIExpression(), !2190)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !2201
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2201
  %13 = and i32 %12, 1, !dbg !2203
  %14 = icmp eq i32 %13, 0, !dbg !2204
  br i1 %14, label %17, label %15, !dbg !2205

15:                                               ; preds = %8
  %16 = or i32 %12, 4, !dbg !2206
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !2207
  br label %17, !dbg !2208

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !2190
  ret i32 %18, !dbg !2209
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2210 {
    #dbg_value(ptr %0, !2212, !DIExpression(), !2214)
  %2 = icmp eq ptr %0, null, !dbg !2215
  br i1 %2, label %14, label %3, !dbg !2217

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2218
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2218
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2220
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2221
  br i1 %7, label %8, label %14, !dbg !2222

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2223
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2224
    #dbg_value(ptr addrspace(271) %10, !2213, !DIExpression(), !2214)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !2225
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2225
  %13 = and i32 %12, 1, !dbg !2226
  br label %14, !dbg !2227

14:                                               ; preds = %3, %1, %8
  %15 = phi i32 [ %13, %8 ], [ 0, %1 ], [ 0, %3 ], !dbg !2214
  ret i32 %15, !dbg !2228
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2229 {
    #dbg_value(ptr %0, !2233, !DIExpression(), !2236)
    #dbg_value(ptr %1, !2234, !DIExpression(), !2236)
  %3 = icmp eq ptr %0, null, !dbg !2237
  br i1 %3, label %18, label %4, !dbg !2239

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2240
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2240
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2242
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2243
  br i1 %8, label %9, label %18, !dbg !2244

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2245
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2246
    #dbg_value(ptr addrspace(271) %11, !2235, !DIExpression(), !2236)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2247
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2247
  %14 = and i32 %13, 1, !dbg !2249
  %15 = icmp eq i32 %14, 0, !dbg !2250
  br i1 %15, label %18, label %16, !dbg !2251

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2252
  tail call void @Vec3_Copy(ptr noundef %17, ptr noundef %1) #10, !dbg !2253
  br label %18, !dbg !2254

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2236
  ret i32 %19, !dbg !2255
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2256 {
    #dbg_value(ptr %0, !2258, !DIExpression(), !2261)
    #dbg_value(ptr %1, !2259, !DIExpression(), !2261)
  %3 = icmp eq ptr %0, null, !dbg !2262
  br i1 %3, label %20, label %4, !dbg !2264

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2265
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2265
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2267
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2268
  br i1 %8, label %9, label %20, !dbg !2269

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2270
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2271
    #dbg_value(ptr addrspace(271) %11, !2260, !DIExpression(), !2261)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2272
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2272
  %14 = and i32 %13, 1, !dbg !2274
  %15 = icmp eq i32 %14, 0, !dbg !2275
  br i1 %15, label %20, label %16, !dbg !2276

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !2277
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2278
  tail call void @Vec3_Normalize(ptr noundef %18, ptr noundef %1) #10, !dbg !2279
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !2280
  store float 1.000000e+00, ptr addrspace(271) %19, align 4, !dbg !2281
  br label %20, !dbg !2282

20:                                               ; preds = %9, %4, %2, %16
  %21 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2261
  ret i32 %21, !dbg !2283
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2284 {
    #dbg_value(ptr %0, !2288, !DIExpression(), !2291)
    #dbg_value(float %1, !2289, !DIExpression(), !2291)
  %3 = icmp eq ptr %0, null, !dbg !2292
  br i1 %3, label %18, label %4, !dbg !2294

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2295
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2295
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2297
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2298
  br i1 %8, label %9, label %18, !dbg !2299

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2300
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2301
    #dbg_value(ptr addrspace(271) %11, !2290, !DIExpression(), !2291)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2302
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2302
  %14 = and i32 %13, 1, !dbg !2304
  %15 = icmp eq i32 %14, 0, !dbg !2305
  br i1 %15, label %18, label %16, !dbg !2306

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !2307
  store float %1, ptr addrspace(271) %17, align 4, !dbg !2308
  br label %18, !dbg !2309

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2291
  ret i32 %19, !dbg !2310
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2311 {
    #dbg_value(ptr %0, !2313, !DIExpression(), !2316)
    #dbg_value(float %1, !2314, !DIExpression(), !2316)
  %3 = icmp eq ptr %0, null, !dbg !2317
  br i1 %3, label %18, label %4, !dbg !2319

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2320
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2320
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2322
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2323
  br i1 %8, label %9, label %18, !dbg !2324

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2325
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2326
    #dbg_value(ptr addrspace(271) %11, !2315, !DIExpression(), !2316)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2327
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2327
  %14 = and i32 %13, 1, !dbg !2329
  %15 = icmp eq i32 %14, 0, !dbg !2330
  br i1 %15, label %18, label %16, !dbg !2331

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 208, !dbg !2332
  store float %1, ptr addrspace(271) %17, align 16, !dbg !2333
  br label %18, !dbg !2334

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2316
  ret i32 %19, !dbg !2335
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetEndDelay(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2336 {
    #dbg_value(ptr %0, !2338, !DIExpression(), !2341)
    #dbg_value(float %1, !2339, !DIExpression(), !2341)
  %3 = icmp eq ptr %0, null, !dbg !2342
  br i1 %3, label %18, label %4, !dbg !2344

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2345
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2345
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2347
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2348
  br i1 %8, label %9, label %18, !dbg !2349

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2350
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2351
    #dbg_value(ptr addrspace(271) %11, !2340, !DIExpression(), !2341)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2352
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2352
  %14 = and i32 %13, 1, !dbg !2354
  %15 = icmp eq i32 %14, 0, !dbg !2355
  br i1 %15, label %18, label %16, !dbg !2356

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 212, !dbg !2357
  store float %1, ptr addrspace(271) %17, align 4, !dbg !2358
  br label %18, !dbg !2359

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2341
  ret i32 %19, !dbg !2360
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetUnkD8(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2361 {
    #dbg_value(ptr %0, !2363, !DIExpression(), !2366)
    #dbg_value(float %1, !2364, !DIExpression(), !2366)
  %3 = icmp eq ptr %0, null, !dbg !2367
  br i1 %3, label %18, label %4, !dbg !2369

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2370
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2370
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2372
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2373
  br i1 %8, label %9, label %18, !dbg !2374

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2375
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2376
    #dbg_value(ptr addrspace(271) %11, !2365, !DIExpression(), !2366)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2377
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2377
  %14 = and i32 %13, 1, !dbg !2379
  %15 = icmp eq i32 %14, 0, !dbg !2380
  br i1 %15, label %18, label %16, !dbg !2381

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 216, !dbg !2382
  store float %1, ptr addrspace(271) %17, align 8, !dbg !2383
  br label %18, !dbg !2384

18:                                               ; preds = %9, %4, %2, %16
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2366
  ret i32 %19, !dbg !2385
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetTexture(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #7 !dbg !2386 {
    #dbg_value(ptr %0, !2390, !DIExpression(), !2395)
    #dbg_value(i32 %1, !2391, !DIExpression(), !2395)
    #dbg_value(i32 %2, !2392, !DIExpression(), !2395)
    #dbg_value(i32 %3, !2393, !DIExpression(), !2395)
  %5 = icmp eq ptr %0, null, !dbg !2396
  br i1 %5, label %29, label %6, !dbg !2398

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2399
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2399
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2401
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2402
  br i1 %10, label %11, label %29, !dbg !2403

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2404
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2405
    #dbg_value(ptr addrspace(271) %13, !2394, !DIExpression(), !2395)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 176, !dbg !2406
  %15 = load i32, ptr addrspace(271) %14, align 16, !dbg !2406
  %16 = and i32 %15, 1, !dbg !2408
  %17 = icmp eq i32 %16, 0, !dbg !2409
  br i1 %17, label %29, label %18, !dbg !2410

18:                                               ; preds = %11
  %19 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2411
  %20 = inttoptr i32 %1 to ptr addrspace(271), !dbg !2412
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2412
    #dbg_value(ptr %19, !451, !DIExpression(), !2413)
    #dbg_value(ptr %21, !452, !DIExpression(), !2413)
    #dbg_value(i32 %2, !453, !DIExpression(), !2413)
    #dbg_value(i32 %3, !454, !DIExpression(), !2413)
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 280, !dbg !2415
  %23 = sext i32 %2 to i64, !dbg !2416
  %24 = getelementptr inbounds %struct.EftYTex, ptr %21, i64 %23, !dbg !2416
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %22, ptr noundef nonnull readonly align 8 dereferenceable(16) %24, i64 16, i1 false), !dbg !2417
  %25 = getelementptr inbounds nuw i8, ptr %19, i64 296, !dbg !2418
  %26 = sext i32 %3 to i64, !dbg !2419
  %27 = getelementptr inbounds %struct.EftYTex, ptr %21, i64 %26, !dbg !2419
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %25, ptr noundef nonnull readonly align 8 dereferenceable(16) %27, i64 16, i1 false), !dbg !2420
  %28 = getelementptr inbounds nuw i8, ptr %19, i64 36, !dbg !2421
  store i32 %3, ptr %28, align 4, !dbg !2422
  br label %29, !dbg !2423

29:                                               ; preds = %11, %6, %4, %18
  %30 = phi i32 [ 0, %6 ], [ 0, %4 ], [ 1, %18 ], [ 0, %11 ], !dbg !2395
  ret i32 %30, !dbg !2424
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetFront(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2425 {
    #dbg_value(ptr %0, !2427, !DIExpression(), !2429)
  %2 = icmp eq ptr %0, null, !dbg !2430
  br i1 %2, label %17, label %3, !dbg !2432

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2433
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2433
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2435
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2436
  br i1 %7, label %8, label %17, !dbg !2437

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2438
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2439
    #dbg_value(ptr addrspace(271) %10, !2428, !DIExpression(), !2429)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 176, !dbg !2440
  %12 = load i32, ptr addrspace(271) %11, align 16, !dbg !2440
  %13 = and i32 %12, 1, !dbg !2442
  %14 = icmp eq i32 %13, 0, !dbg !2443
  br i1 %14, label %17, label %15, !dbg !2444

15:                                               ; preds = %8
  %16 = or i32 %12, 32, !dbg !2445
  store i32 %16, ptr addrspace(271) %11, align 16, !dbg !2446
  br label %17, !dbg !2447

17:                                               ; preds = %8, %3, %1, %15
  %18 = phi i32 [ 0, %3 ], [ 0, %1 ], [ 1, %15 ], [ 0, %8 ], !dbg !2429
  ret i32 %18, !dbg !2448
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftBill_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2449 {
    #dbg_value(ptr %0, !2453, !DIExpression(), !2456)
    #dbg_value(i32 %1, !2454, !DIExpression(), !2456)
  %3 = icmp eq ptr %0, null, !dbg !2457
  br i1 %3, label %19, label %4, !dbg !2459

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2460
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2460
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2462
  %8 = icmp eq ptr addrspace(271) %7, addrspacecast (ptr @EftBill_Update to ptr addrspace(271)), !dbg !2463
  br i1 %8, label %9, label %19, !dbg !2464

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2465
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2466
    #dbg_value(ptr addrspace(271) %11, !2455, !DIExpression(), !2456)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !2467
  %13 = load i32, ptr addrspace(271) %12, align 16, !dbg !2467
  %14 = and i32 %13, 1, !dbg !2469
  %15 = icmp eq i32 %14, 0, !dbg !2470
  br i1 %15, label %19, label %16, !dbg !2471

16:                                               ; preds = %9
  %17 = trunc i32 %1 to i8, !dbg !2472
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 180, !dbg !2473
  store i8 %17, ptr addrspace(271) %18, align 4, !dbg !2474
  br label %19, !dbg !2475

19:                                               ; preds = %9, %4, %2, %16
  %20 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 1, %16 ], [ 0, %9 ], !dbg !2456
  ret i32 %20, !dbg !2476
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGndDust_Create(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !2477 {
    #dbg_value(ptr %0, !2509, !DIExpression(), !2512)
    #dbg_value(i32 %1, !2510, !DIExpression(), !2512)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2512)
  %3 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2513
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2515
  br i1 %4, label %17, label %5, !dbg !2516

5:                                                ; preds = %2
  %6 = icmp ult i32 %1, 6, !dbg !2517
  br i1 %6, label %7, label %14, !dbg !2517

7:                                                ; preds = %5
  %8 = zext nneg i32 %1 to i64, !dbg !2517
  %9 = getelementptr inbounds nuw ptr, ptr @switch.table.EftGndDust_Create, i64 %8, !dbg !2517
  %10 = load ptr, ptr %9, align 8, !dbg !2517
  %11 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2518
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2518
  %13 = tail call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %12, ptr noundef nonnull %10, ptr noundef %0) #10, !dbg !2518
  br label %14, !dbg !2520

14:                                               ; preds = %5, %7
  %15 = phi ptr addrspace(271) [ null, %5 ], [ %13, %7 ], !dbg !2512
    #dbg_value(ptr addrspace(271) %15, !2511, !DIExpression(), !2512)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2520
  br label %17, !dbg !2521

17:                                               ; preds = %2, %14
  %18 = phi ptr [ %16, %14 ], [ null, %2 ], !dbg !2512
  ret ptr %18, !dbg !2522
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnDebris(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !2523 {
    #dbg_value(ptr %0, !2527, !DIExpression(), !2533)
    #dbg_value(float %1, !2528, !DIExpression(), !2533)
    #dbg_value(float %2, !2529, !DIExpression(), !2533)
    #dbg_value(float %3, !2530, !DIExpression(), !2533)
  %5 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2534
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2536
  br i1 %6, label %18, label %7, !dbg !2537

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25280, !dbg !2538
    #dbg_value(ptr addrspace(271) %8, !2531, !DIExpression(), !2533)
  %p32fix.8 = addrspacecast ptr addrspace(271) %8 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %p32fix.8, ptr noundef nonnull align 4 dereferenceable(16) %0, i64 16, i1 false), !dbg !2545
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25376, !dbg !2546
  store float %1, ptr addrspace(271) %9, align 16, !dbg !2547
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25356, !dbg !2548
  store float %3, ptr addrspace(271) %10, align 4, !dbg !2549
    #dbg_value(ptr poison, !2509, !DIExpression(), !2550)
    #dbg_value(i32 0, !2510, !DIExpression(), !2550)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2550)
  %11 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2552
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2553
  br i1 %12, label %18, label %13, !dbg !2554

13:                                               ; preds = %7
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2538
    #dbg_value(ptr %14, !2509, !DIExpression(), !2550)
  %15 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2555
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2555
  %17 = tail call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %16, ptr noundef nonnull @D_002C4120, ptr noundef %14) #10, !dbg !2555
    #dbg_value(ptr addrspace(271) %17, !2511, !DIExpression(), !2550)
  br label %18, !dbg !2556

18:                                               ; preds = %13, %7, %4
  ret void, !dbg !2557
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftGndDust_GetTemplate() local_unnamed_addr #9 !dbg !2540 {
  %1 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2558
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2559
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25280, !dbg !2560
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2560
  %5 = select i1 %2, ptr null, ptr %4, !dbg !2560
  ret ptr %5, !dbg !2561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SetSlide(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !2562 {
  %4 = alloca %struct.EftGndDustArg, align 16, !DIAssignID !2600
    #dbg_assign(i1 poison, !2569, !DIExpression(), !2600, ptr %4, !DIExpression(), !2601)
    #dbg_value(i32 %0, !2566, !DIExpression(), !2601)
    #dbg_value(i32 %1, !2567, !DIExpression(), !2601)
    #dbg_value(float %2, !2568, !DIExpression(), !2601)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2602
  %5 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2603
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2605
  br i1 %6, label %67, label %7, !dbg !2606

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25392, !dbg !2607
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %0, !dbg !2609
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2609
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2610
  br i1 %11, label %12, label %56, !dbg !2611

12:                                               ; preds = %7
  %13 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 112) #10, !dbg !2612
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2614
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2615
  call void @Vec4_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2616
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2617
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2618
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2619
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2620
  call void @EftGndDust_GetLightColors(ptr noundef nonnull %16, ptr noundef nonnull %17) #10, !dbg !2621
  %18 = trunc i32 %0 to i8, !dbg !2622
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2623
  store i8 %18, ptr %19, align 8, !dbg !2624, !DIAssignID !2625
    #dbg_assign(i8 %18, !2569, !DIExpression(DW_OP_LLVM_fragment, 448, 8), !2625, ptr %19, !DIExpression(), !2601)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 57, !dbg !2626
  store i8 1, ptr %20, align 1, !dbg !2627, !DIAssignID !2628
    #dbg_assign(i8 1, !2569, !DIExpression(DW_OP_LLVM_fragment, 456, 8), !2628, ptr %20, !DIExpression(), !2601)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 58, !dbg !2629
  store i8 0, ptr %21, align 2, !dbg !2630, !DIAssignID !2631
    #dbg_assign(i8 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 464, 8), !2631, ptr %21, !DIExpression(), !2601)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 59, !dbg !2632
  store i8 0, ptr %22, align 1, !dbg !2633, !DIAssignID !2634
    #dbg_assign(i8 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 472, 8), !2634, ptr %22, !DIExpression(), !2601)
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !2635
  store i16 50, ptr %23, align 4, !dbg !2636, !DIAssignID !2637
    #dbg_assign(i16 50, !2569, !DIExpression(DW_OP_LLVM_fragment, 480, 16), !2637, ptr %23, !DIExpression(), !2601)
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 62, !dbg !2638
  store i16 15, ptr %24, align 2, !dbg !2639, !DIAssignID !2640
    #dbg_assign(i16 15, !2569, !DIExpression(DW_OP_LLVM_fragment, 496, 16), !2640, ptr %24, !DIExpression(), !2601)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !2641
  store i16 10, ptr %25, align 16, !dbg !2642, !DIAssignID !2643
    #dbg_assign(i16 10, !2569, !DIExpression(DW_OP_LLVM_fragment, 512, 16), !2643, ptr %25, !DIExpression(), !2601)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 66, !dbg !2644
  store i16 0, ptr %26, align 2, !dbg !2645, !DIAssignID !2646
    #dbg_assign(i16 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 528, 16), !2646, ptr %26, !DIExpression(), !2601)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !2647
  store i16 0, ptr %27, align 4, !dbg !2648, !DIAssignID !2649
    #dbg_assign(i16 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 544, 16), !2649, ptr %27, !DIExpression(), !2601)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 70, !dbg !2650
  store i16 0, ptr %28, align 2, !dbg !2651, !DIAssignID !2652
    #dbg_assign(i16 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 560, 16), !2652, ptr %28, !DIExpression(), !2601)
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 72, !dbg !2653
  store float 0x3FB9999980000000, ptr %29, align 8, !dbg !2654, !DIAssignID !2655
    #dbg_assign(float 0x3FB9999980000000, !2569, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2655, ptr %29, !DIExpression(), !2601)
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !2656
  store float %2, ptr %30, align 4, !dbg !2657, !DIAssignID !2658
    #dbg_assign(float %2, !2569, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2658, ptr %30, !DIExpression(), !2601)
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 80, !dbg !2659
  store float 0x3FF1999980000000, ptr %31, align 16, !dbg !2660, !DIAssignID !2661
    #dbg_assign(float 0x3FF1999980000000, !2569, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2661, ptr %31, !DIExpression(), !2601)
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 84, !dbg !2662
  store float 0.000000e+00, ptr %32, align 4, !dbg !2663, !DIAssignID !2664
    #dbg_assign(float 0.000000e+00, !2569, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2664, ptr %32, !DIExpression(), !2601)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 88, !dbg !2665
  store float 1.000000e+00, ptr %33, align 8, !dbg !2666, !DIAssignID !2667
    #dbg_assign(float 1.000000e+00, !2569, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2667, ptr %33, !DIExpression(), !2601)
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 92, !dbg !2668
  store float 0.000000e+00, ptr %34, align 4, !dbg !2669, !DIAssignID !2670
    #dbg_assign(float 0.000000e+00, !2569, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2670, ptr %34, !DIExpression(), !2601)
  %35 = call float @BtlScene_GetCharScale(i32 noundef %0) #10, !dbg !2671
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !2672
  store float %35, ptr %36, align 16, !dbg !2673, !DIAssignID !2674
    #dbg_assign(float %35, !2569, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2674, ptr %36, !DIExpression(), !2601)
    #dbg_value(ptr %4, !2509, !DIExpression(), !2675)
    #dbg_value(i32 1, !2510, !DIExpression(), !2675)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2675)
  %37 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2677
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !2678
  br i1 %38, label %45, label %39, !dbg !2679

39:                                               ; preds = %12
    #dbg_value(ptr addrspace(271) %42, !2511, !DIExpression(), !2675)
  %40 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2680
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2680
  %42 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %41, ptr noundef nonnull @D_002C4138, ptr noundef nonnull %4) #10, !dbg !2680
    #dbg_value(ptr addrspace(271) %42, !2511, !DIExpression(), !2675)
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !2681
  %44 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2682
  br label %45, !dbg !2683

45:                                               ; preds = %12, %39
  %46 = phi ptr addrspace(271) [ %44, %39 ], [ null, %12 ], !dbg !2682
  %47 = phi ptr [ %43, %39 ], [ null, %12 ], !dbg !2675
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !2684
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 25392, !dbg !2685
  %50 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %49, i32 %0, !dbg !2682
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !2686
  %51 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2687
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 25392, !dbg !2689
  %53 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %52, i32 %0, !dbg !2687
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !2687
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !2690
  br i1 %55, label %67, label %56, !dbg !2691

56:                                               ; preds = %45, %7
  %57 = phi ptr addrspace(271) [ %54, %45 ], [ %10, %7 ], !dbg !2692
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !2693
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2694
    #dbg_value(ptr addrspace(271) %59, !2570, !DIExpression(), !2601)
  switch i32 %1, label %67 [
    i32 0, label %61
    i32 1, label %60
  ], !dbg !2695

60:                                               ; preds = %56
  br label %61, !dbg !2696

61:                                               ; preds = %56, %60
  %62 = phi i32 [ 4, %60 ], [ 2, %56 ]
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 180, !dbg !2698
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2698
  %65 = and i32 %64, -7, !dbg !2698
  %66 = or disjoint i32 %65, %62, !dbg !2698
  store i32 %66, ptr addrspace(271) %63, align 4, !dbg !2698
  br label %67, !dbg !2699

67:                                               ; preds = %61, %56, %45, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2699
  ret void, !dbg !2700
}

; Function Attrs: noimplicitfloat
declare dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2701 dso_local void @EftGndDust_GetLightColors(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2705 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SetDash(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !2708 {
  %4 = alloca %struct.EftGndDustArg, align 16, !DIAssignID !2715
    #dbg_assign(i1 poison, !2713, !DIExpression(), !2715, ptr %4, !DIExpression(), !2716)
    #dbg_value(i32 %0, !2710, !DIExpression(), !2716)
    #dbg_value(i32 %1, !2711, !DIExpression(), !2716)
    #dbg_value(float %2, !2712, !DIExpression(), !2716)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2717
  %5 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2718
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2720
  br i1 %6, label %68, label %7, !dbg !2721

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25440, !dbg !2722
  %9 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %8, i32 %0, !dbg !2724
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2724
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2725
  br i1 %11, label %12, label %56, !dbg !2726

12:                                               ; preds = %7
  %13 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 112) #10, !dbg !2727
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2729
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2730
  call void @Vec4_Set(ptr noundef nonnull %14, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2731
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2732
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2733
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2734
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2735
  call void @EftGndDust_GetLightColors(ptr noundef nonnull %16, ptr noundef nonnull %17) #10, !dbg !2736
  %18 = trunc i32 %0 to i8, !dbg !2737
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2738
  store i8 %18, ptr %19, align 8, !dbg !2739, !DIAssignID !2740
    #dbg_assign(i8 %18, !2713, !DIExpression(DW_OP_LLVM_fragment, 448, 8), !2740, ptr %19, !DIExpression(), !2716)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 57, !dbg !2741
  store i8 1, ptr %20, align 1, !dbg !2742, !DIAssignID !2743
    #dbg_assign(i8 1, !2713, !DIExpression(DW_OP_LLVM_fragment, 456, 8), !2743, ptr %20, !DIExpression(), !2716)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 58, !dbg !2744
  store i8 0, ptr %21, align 2, !dbg !2745, !DIAssignID !2746
    #dbg_assign(i8 0, !2713, !DIExpression(DW_OP_LLVM_fragment, 464, 8), !2746, ptr %21, !DIExpression(), !2716)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 59, !dbg !2747
  store i8 0, ptr %22, align 1, !dbg !2748, !DIAssignID !2749
    #dbg_assign(i8 0, !2713, !DIExpression(DW_OP_LLVM_fragment, 472, 8), !2749, ptr %22, !DIExpression(), !2716)
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !2750
  store i16 100, ptr %23, align 4, !dbg !2751, !DIAssignID !2752
    #dbg_assign(i16 100, !2713, !DIExpression(DW_OP_LLVM_fragment, 480, 16), !2752, ptr %23, !DIExpression(), !2716)
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 62, !dbg !2753
  store i16 25, ptr %24, align 2, !dbg !2754, !DIAssignID !2755
    #dbg_assign(i16 25, !2713, !DIExpression(DW_OP_LLVM_fragment, 496, 16), !2755, ptr %24, !DIExpression(), !2716)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !2756
  store i16 10, ptr %25, align 16, !dbg !2757, !DIAssignID !2758
    #dbg_assign(i16 10, !2713, !DIExpression(DW_OP_LLVM_fragment, 512, 16), !2758, ptr %25, !DIExpression(), !2716)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 66, !dbg !2759
  store i16 2, ptr %26, align 2, !dbg !2760, !DIAssignID !2761
    #dbg_assign(i16 2, !2713, !DIExpression(DW_OP_LLVM_fragment, 528, 16), !2761, ptr %26, !DIExpression(), !2716)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !2762
  store i16 0, ptr %27, align 4, !dbg !2763, !DIAssignID !2764
    #dbg_assign(i16 0, !2713, !DIExpression(DW_OP_LLVM_fragment, 544, 16), !2764, ptr %27, !DIExpression(), !2716)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 70, !dbg !2765
  store i16 0, ptr %28, align 2, !dbg !2766, !DIAssignID !2767
    #dbg_assign(i16 0, !2713, !DIExpression(DW_OP_LLVM_fragment, 560, 16), !2767, ptr %28, !DIExpression(), !2716)
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 72, !dbg !2768
  store float 0x3FA9999980000000, ptr %29, align 8, !dbg !2769, !DIAssignID !2770
    #dbg_assign(float 0x3FA9999980000000, !2713, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2770, ptr %29, !DIExpression(), !2716)
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !2771
  store float %2, ptr %30, align 4, !dbg !2772, !DIAssignID !2773
    #dbg_assign(float %2, !2713, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2773, ptr %30, !DIExpression(), !2716)
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 80, !dbg !2774
  store float 0x3FF1999980000000, ptr %31, align 16, !dbg !2775, !DIAssignID !2776
    #dbg_assign(float 0x3FF1999980000000, !2713, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2776, ptr %31, !DIExpression(), !2716)
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 84, !dbg !2777
  store float 0x3F847AE140000000, ptr %32, align 4, !dbg !2778, !DIAssignID !2779
    #dbg_assign(float 0x3F847AE140000000, !2713, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2779, ptr %32, !DIExpression(), !2716)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 88, !dbg !2780
  store float 1.000000e+00, ptr %33, align 8, !dbg !2781, !DIAssignID !2782
    #dbg_assign(float 1.000000e+00, !2713, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2782, ptr %33, !DIExpression(), !2716)
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 92, !dbg !2783
  store float 0x3F747AE140000000, ptr %34, align 4, !dbg !2784, !DIAssignID !2785
    #dbg_assign(float 0x3F747AE140000000, !2713, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2785, ptr %34, !DIExpression(), !2716)
  %35 = call float @BtlScene_GetCharScale(i32 noundef %0) #10, !dbg !2786
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !2787
  store float %35, ptr %36, align 16, !dbg !2788, !DIAssignID !2789
    #dbg_assign(float %35, !2713, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2789, ptr %36, !DIExpression(), !2716)
    #dbg_value(ptr %4, !2509, !DIExpression(), !2790)
    #dbg_value(i32 2, !2510, !DIExpression(), !2790)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2790)
  %37 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2792
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !2793
  br i1 %38, label %45, label %39, !dbg !2794

39:                                               ; preds = %12
    #dbg_value(ptr addrspace(271) %42, !2511, !DIExpression(), !2790)
  %40 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2795
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2795
  %42 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %41, ptr noundef nonnull @D_002C4150, ptr noundef nonnull %4) #10, !dbg !2795
    #dbg_value(ptr addrspace(271) %42, !2511, !DIExpression(), !2790)
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !2796
  %44 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2797
  br label %45, !dbg !2798

45:                                               ; preds = %12, %39
  %46 = phi ptr addrspace(271) [ %44, %39 ], [ null, %12 ], !dbg !2797
  %47 = phi ptr [ %43, %39 ], [ null, %12 ], !dbg !2790
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !2799
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 25440, !dbg !2800
  %50 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %49, i32 %0, !dbg !2797
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !2801
  %51 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2802
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 25440, !dbg !2804
  %53 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %52, i32 %0, !dbg !2802
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !2802
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !2805
  br i1 %55, label %68, label %56, !dbg !2806

56:                                               ; preds = %45, %7
  %57 = phi ptr addrspace(271) [ %54, %45 ], [ %10, %7 ], !dbg !2807
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !2808
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2809
    #dbg_value(ptr addrspace(271) %59, !2714, !DIExpression(), !2716)
  switch i32 %1, label %68 [
    i32 0, label %60
    i32 1, label %64
  ], !dbg !2810

60:                                               ; preds = %56
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 180, !dbg !2811
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !2813
  %63 = or i32 %62, 2, !dbg !2814
  store i32 %63, ptr addrspace(271) %61, align 4, !dbg !2815
  br label %68, !dbg !2816

64:                                               ; preds = %56
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 180, !dbg !2817
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !2818
  %67 = and i32 %66, -3, !dbg !2819
  store i32 %67, ptr addrspace(271) %65, align 4, !dbg !2820
  br label %68, !dbg !2821

68:                                               ; preds = %60, %64, %56, %45, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2822
  ret void, !dbg !2823
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnBurst(i32 noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !2824 {
  %4 = alloca %struct.EftGndDustArg, align 16, !DIAssignID !2832
    #dbg_assign(i1 poison, !2831, !DIExpression(), !2832, ptr %4, !DIExpression(), !2833)
    #dbg_value(i32 %0, !2828, !DIExpression(), !2833)
    #dbg_value(float %1, !2829, !DIExpression(), !2833)
    #dbg_value(float %2, !2830, !DIExpression(), !2833)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2834
  %5 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2835
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2837
  br i1 %6, label %36, label %7, !dbg !2838

7:                                                ; preds = %3
  %8 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 112) #10, !dbg !2839
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2841
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2842
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2843
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2844
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2845
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2846
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2847
  call void @EftGndDust_GetLightColors(ptr noundef nonnull %11, ptr noundef nonnull %12) #10, !dbg !2848
  %13 = trunc i32 %0 to i8, !dbg !2849
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2850
  store i8 %13, ptr %14, align 8, !dbg !2851, !DIAssignID !2852
    #dbg_assign(i8 %13, !2831, !DIExpression(DW_OP_LLVM_fragment, 448, 8), !2852, ptr %14, !DIExpression(), !2833)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 57, !dbg !2853
  store i8 1, ptr %15, align 1, !dbg !2854, !DIAssignID !2855
    #dbg_assign(i8 1, !2831, !DIExpression(DW_OP_LLVM_fragment, 456, 8), !2855, ptr %15, !DIExpression(), !2833)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 58, !dbg !2856
  store i8 0, ptr %16, align 2, !dbg !2857, !DIAssignID !2858
    #dbg_assign(i8 0, !2831, !DIExpression(DW_OP_LLVM_fragment, 464, 8), !2858, ptr %16, !DIExpression(), !2833)
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 59, !dbg !2859
  store i8 0, ptr %17, align 1, !dbg !2860, !DIAssignID !2861
    #dbg_assign(i8 0, !2831, !DIExpression(DW_OP_LLVM_fragment, 472, 8), !2861, ptr %17, !DIExpression(), !2833)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !2862
  store i16 20, ptr %18, align 4, !dbg !2863, !DIAssignID !2864
    #dbg_assign(i16 20, !2831, !DIExpression(DW_OP_LLVM_fragment, 480, 16), !2864, ptr %18, !DIExpression(), !2833)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 62, !dbg !2865
  store i16 15, ptr %19, align 2, !dbg !2866, !DIAssignID !2867
    #dbg_assign(i16 15, !2831, !DIExpression(DW_OP_LLVM_fragment, 496, 16), !2867, ptr %19, !DIExpression(), !2833)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !2868
  store i16 10, ptr %20, align 16, !dbg !2869, !DIAssignID !2870
    #dbg_assign(i16 10, !2831, !DIExpression(DW_OP_LLVM_fragment, 512, 16), !2870, ptr %20, !DIExpression(), !2833)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 66, !dbg !2871
  store i16 2, ptr %21, align 2, !dbg !2872, !DIAssignID !2873
    #dbg_assign(i16 2, !2831, !DIExpression(DW_OP_LLVM_fragment, 528, 16), !2873, ptr %21, !DIExpression(), !2833)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !2874
  store i16 0, ptr %22, align 4, !dbg !2875, !DIAssignID !2876
    #dbg_assign(i16 0, !2831, !DIExpression(DW_OP_LLVM_fragment, 544, 16), !2876, ptr %22, !DIExpression(), !2833)
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 70, !dbg !2877
  store i16 0, ptr %23, align 2, !dbg !2878, !DIAssignID !2879
    #dbg_assign(i16 0, !2831, !DIExpression(DW_OP_LLVM_fragment, 560, 16), !2879, ptr %23, !DIExpression(), !2833)
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !2880
  store float %2, ptr %24, align 4, !dbg !2881, !DIAssignID !2882
    #dbg_assign(float %2, !2831, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2882, ptr %24, !DIExpression(), !2833)
  %25 = call float @BtlScene_GetCharScale(i32 noundef %0) #10, !dbg !2883
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !2884
    #dbg_assign(float %25, !2831, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2885, ptr %26, !DIExpression(), !2833)
  %27 = fcmp ogt float %25, 1.000000e+00, !dbg !2886
  %28 = select i1 %27, float 1.000000e+00, float %25, !dbg !2888
  %29 = fmul float %1, %28, !dbg !2889
  store float %29, ptr %26, align 16, !dbg !2890, !DIAssignID !2891
    #dbg_assign(float %29, !2831, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2891, ptr %26, !DIExpression(), !2833)
    #dbg_value(ptr %4, !2509, !DIExpression(), !2892)
    #dbg_value(i32 3, !2510, !DIExpression(), !2892)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2892)
  %30 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2894
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !2895
  br i1 %31, label %36, label %32, !dbg !2896

32:                                               ; preds = %7
    #dbg_value(ptr addrspace(271) %35, !2511, !DIExpression(), !2892)
  %33 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2897
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !2897
  %35 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %34, ptr noundef nonnull @D_002C4168, ptr noundef nonnull %4) #10, !dbg !2897
  br label %36, !dbg !2898

36:                                               ; preds = %32, %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2899
  ret void, !dbg !2900
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnLanding(i32 noundef %0, ptr noundef %1, ptr noundef readnone captures(none) %2, float noundef %3) local_unnamed_addr #2 !dbg !2901 {
  %5 = alloca %struct.EftGndDustArg, align 16, !DIAssignID !2911
    #dbg_assign(i1 poison, !2909, !DIExpression(), !2911, ptr %5, !DIExpression(), !2912)
  %6 = alloca %union.EftZVec, align 16, !DIAssignID !2913
    #dbg_assign(i1 poison, !2910, !DIExpression(), !2913, ptr %6, !DIExpression(), !2912)
    #dbg_value(i32 %0, !2905, !DIExpression(), !2912)
    #dbg_value(ptr %1, !2906, !DIExpression(), !2912)
    #dbg_value(ptr %2, !2907, !DIExpression(), !2912)
    #dbg_value(float %3, !2908, !DIExpression(), !2912)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2914
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2915
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftGndDust_SpawnImpact.up, i64 16, i1 false), !dbg !2916, !DIAssignID !2917
    #dbg_assign(i1 poison, !2910, !DIExpression(), !2917, ptr %6, !DIExpression(), !2912)
  %7 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2918
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2920
  br i1 %8, label %22, label %9, !dbg !2921

9:                                                ; preds = %4
  %10 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 112) #10, !dbg !2922
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %1) #10, !dbg !2924
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2925
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef nonnull %6) #10, !dbg !2926
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 76, !dbg !2927
  store float %3, ptr %12, align 4, !dbg !2928, !DIAssignID !2929
    #dbg_assign(float %3, !2909, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2929, ptr %12, !DIExpression(), !2912)
  %13 = trunc i32 %0 to i8, !dbg !2930
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !2931
  store i8 %13, ptr %14, align 8, !dbg !2932, !DIAssignID !2933
    #dbg_assign(i8 %13, !2909, !DIExpression(DW_OP_LLVM_fragment, 448, 8), !2933, ptr %14, !DIExpression(), !2912)
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 96, !dbg !2934
  store float 1.000000e+00, ptr %15, align 16, !dbg !2935, !DIAssignID !2936
    #dbg_assign(float 1.000000e+00, !2909, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2936, ptr %15, !DIExpression(), !2912)
    #dbg_value(ptr %5, !2509, !DIExpression(), !2937)
    #dbg_value(i32 4, !2510, !DIExpression(), !2937)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2937)
  %16 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2939
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2940
  br i1 %17, label %22, label %18, !dbg !2941

18:                                               ; preds = %9
    #dbg_value(ptr addrspace(271) %21, !2511, !DIExpression(), !2937)
  %19 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2942
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2942
  %21 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %20, ptr noundef nonnull @D_002C4180, ptr noundef nonnull %5) #10, !dbg !2942
  br label %22, !dbg !2943

22:                                               ; preds = %18, %9, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2944
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2944
  ret void, !dbg !2945
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnLandingScaled(i32 noundef %0, ptr noundef %1, ptr noundef readnone captures(none) %2, float noundef %3, float noundef %4) local_unnamed_addr #2 !dbg !2946 {
  %6 = alloca %struct.EftGndDustArg, align 16, !DIAssignID !2957
    #dbg_assign(i1 poison, !2955, !DIExpression(), !2957, ptr %6, !DIExpression(), !2958)
  %7 = alloca %union.EftZVec, align 16, !DIAssignID !2959
    #dbg_assign(i1 poison, !2956, !DIExpression(), !2959, ptr %7, !DIExpression(), !2958)
    #dbg_value(i32 %0, !2950, !DIExpression(), !2958)
    #dbg_value(ptr %1, !2951, !DIExpression(), !2958)
    #dbg_value(ptr %2, !2952, !DIExpression(), !2958)
    #dbg_value(float %3, !2953, !DIExpression(), !2958)
    #dbg_value(float %4, !2954, !DIExpression(), !2958)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2960
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !2961
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftGndDust_SpawnImpact.up, i64 16, i1 false), !dbg !2962, !DIAssignID !2963
    #dbg_assign(i1 poison, !2956, !DIExpression(), !2963, ptr %7, !DIExpression(), !2958)
  %8 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2964
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2966
  br i1 %9, label %23, label %10, !dbg !2967

10:                                               ; preds = %5
  %11 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 112) #10, !dbg !2968
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %1) #10, !dbg !2970
  %12 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !2971
  call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef nonnull %7) #10, !dbg !2972
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 76, !dbg !2973
  store float %3, ptr %13, align 4, !dbg !2974, !DIAssignID !2975
    #dbg_assign(float %3, !2955, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2975, ptr %13, !DIExpression(), !2958)
  %14 = trunc i32 %0 to i8, !dbg !2976
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 56, !dbg !2977
  store i8 %14, ptr %15, align 8, !dbg !2978, !DIAssignID !2979
    #dbg_assign(i8 %14, !2955, !DIExpression(DW_OP_LLVM_fragment, 448, 8), !2979, ptr %15, !DIExpression(), !2958)
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 96, !dbg !2980
  store float %4, ptr %16, align 16, !dbg !2981, !DIAssignID !2982
    #dbg_assign(float %4, !2955, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2982, ptr %16, !DIExpression(), !2958)
    #dbg_value(ptr %6, !2509, !DIExpression(), !2983)
    #dbg_value(i32 4, !2510, !DIExpression(), !2983)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !2983)
  %17 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !2985
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !2986
  br i1 %18, label %23, label %19, !dbg !2987

19:                                               ; preds = %10
    #dbg_value(ptr addrspace(271) %22, !2511, !DIExpression(), !2983)
  %20 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !2988
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2988
  %22 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %21, ptr noundef nonnull @D_002C4180, ptr noundef nonnull %6) #10, !dbg !2988
  br label %23, !dbg !2989

23:                                               ; preds = %19, %10, %5
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2990
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2990
  ret void, !dbg !2991
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftGndDust_Stub(i32 noundef %0, float noundef %1) local_unnamed_addr #6 !dbg !2992 {
    #dbg_value(i32 %0, !2996, !DIExpression(), !2998)
    #dbg_value(float %1, !2997, !DIExpression(), !2998)
  ret void, !dbg !2999
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_SpawnImpact(i32 noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !3000 {
  %4 = alloca %struct.EftGndDustArg, align 16, !DIAssignID !3009
    #dbg_assign(i1 poison, !3007, !DIExpression(), !3009, ptr %4, !DIExpression(), !3010)
  %5 = alloca %union.EftZVec, align 16, !DIAssignID !3011
    #dbg_assign(i1 poison, !3008, !DIExpression(), !3011, ptr %5, !DIExpression(), !3010)
    #dbg_value(i32 %0, !3004, !DIExpression(), !3010)
    #dbg_value(ptr %1, !3005, !DIExpression(), !3010)
    #dbg_value(float %2, !3006, !DIExpression(), !3010)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3012
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3013
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftGndDust_SpawnImpact.up, i64 16, i1 false), !dbg !3014, !DIAssignID !3015
    #dbg_assign(i1 poison, !3008, !DIExpression(), !3015, ptr %5, !DIExpression(), !3010)
  %6 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3016
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3018
  br i1 %7, label %20, label %8, !dbg !3019

8:                                                ; preds = %3
  %9 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 112) #10, !dbg !3020
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #10, !dbg !3022
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !3023
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %5) #10, !dbg !3024
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !3025
  store float %2, ptr %11, align 4, !dbg !3026, !DIAssignID !3027
    #dbg_assign(float %2, !3007, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !3027, ptr %11, !DIExpression(), !3010)
  %12 = trunc i32 %0 to i8, !dbg !3028
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !3029
  store i8 %12, ptr %13, align 8, !dbg !3030, !DIAssignID !3031
    #dbg_assign(i8 %12, !3007, !DIExpression(DW_OP_LLVM_fragment, 448, 8), !3031, ptr %13, !DIExpression(), !3010)
    #dbg_value(ptr %4, !2509, !DIExpression(), !3032)
    #dbg_value(i32 5, !2510, !DIExpression(), !3032)
    #dbg_value(ptr addrspace(271) null, !2511, !DIExpression(), !3032)
  %14 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3034
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3035
  br i1 %15, label %20, label %16, !dbg !3036

16:                                               ; preds = %8
    #dbg_value(ptr addrspace(271) %19, !2511, !DIExpression(), !3032)
  %17 = load ptr addrspace(271), ptr @gEftGndDustList, align 4, !dbg !3037
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3037
  %19 = call ptr addrspace(271) @BtlTaskList_AddTail(ptr noundef %18, ptr noundef nonnull @D_002C4198, ptr noundef nonnull %4) #10, !dbg !3037
  br label %20, !dbg !3038

20:                                               ; preds = %16, %8, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3039
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !3039
  ret void, !dbg !3040
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDust_InitTemplate() local_unnamed_addr #2 !dbg !3041 {
  %1 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3057
    #dbg_value(ptr addrspace(271) %1, !3043, !DIExpression(DW_OP_plus_uconst, 25280, DW_OP_stack_value), !3058)
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3059
  br i1 %2, label %68, label %3, !dbg !3061

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25280, !dbg !3062
    #dbg_value(ptr addrspace(271) %4, !3043, !DIExpression(), !3058)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3063
  tail call void @Vec4_Set(ptr noundef %5, float noundef 0.000000e+00, float noundef -1.000000e+02, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3065
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25296, !dbg !3066
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3067
  tail call void @Vec4_Set(ptr noundef %7, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3068
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25312, !dbg !3069
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3070
  tail call void @Vec4_Set(ptr noundef %9, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3071
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25328, !dbg !3072
  store i8 80, ptr addrspace(271) %10, align 16, !dbg !3073
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25331, !dbg !3074
  store i8 80, ptr addrspace(271) %11, align 1, !dbg !3075
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25330, !dbg !3076
  store i8 35, ptr addrspace(271) %12, align 2, !dbg !3077
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25337, !dbg !3078
  store i8 0, ptr addrspace(271) %13, align 1, !dbg !3079
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25364, !dbg !3080
  store float 0.000000e+00, ptr addrspace(271) %14, align 4, !dbg !3081
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25332, !dbg !3082
  store i8 80, ptr addrspace(271) %15, align 4, !dbg !3083
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25329, !dbg !3084
  store i8 55, ptr addrspace(271) %16, align 1, !dbg !3085
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25333, !dbg !3086
  store i8 65, ptr addrspace(271) %17, align 1, !dbg !3087
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25334, !dbg !3088
  store i8 45, ptr addrspace(271) %18, align 2, !dbg !3089
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25335, !dbg !3090
  store i8 30, ptr addrspace(271) %19, align 1, !dbg !3091
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25338, !dbg !3092
  store i8 0, ptr addrspace(271) %20, align 2, !dbg !3093
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25339, !dbg !3094
  store i8 0, ptr addrspace(271) %21, align 1, !dbg !3095
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25336, !dbg !3096
  store i8 -1, ptr addrspace(271) %22, align 8, !dbg !3097
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25360, !dbg !3098
  store float 5.000000e-01, ptr addrspace(271) %23, align 16, !dbg !3099
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25368, !dbg !3100
  store float 0x3FECCCCCC0000000, ptr addrspace(271) %24, align 8, !dbg !3101
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25346, !dbg !3102
  store i16 0, ptr addrspace(271) %25, align 2, !dbg !3103
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25340, !dbg !3104
  store i16 500, ptr addrspace(271) %26, align 4, !dbg !3105
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25352, !dbg !3106
  store float 0x3F847AE140000000, ptr addrspace(271) %27, align 8, !dbg !3107
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25342, !dbg !3108
  store i16 30, ptr addrspace(271) %28, align 2, !dbg !3109
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25356, !dbg !3110
  store float 1.000000e+00, ptr addrspace(271) %29, align 4, !dbg !3111
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25344, !dbg !3112
  store i16 30, ptr addrspace(271) %30, align 16, !dbg !3113
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25372, !dbg !3114
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !3115
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25348, !dbg !3116
  store i16 17, ptr addrspace(271) %32, align 4, !dbg !3117
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25350, !dbg !3118
  store i16 40, ptr addrspace(271) %33, align 2, !dbg !3119
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 25376, !dbg !3120
  store float 1.000000e+00, ptr addrspace(271) %34, align 16, !dbg !3121
  %35 = tail call ptr @BtlStage_GetList68() #10, !dbg !3122
  %36 = addrspacecast ptr %35 to ptr addrspace(271), !dbg !3123
    #dbg_value(ptr addrspace(271) %36, !3044, !DIExpression(), !3058)
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !3124
  %38 = icmp eq i32 %37, 0, !dbg !3126
  br i1 %38, label %68, label %39, !dbg !3127

39:                                               ; preds = %3
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !3128
  %41 = load i8, ptr addrspace(271) %40, align 4, !dbg !3130
  store i8 %41, ptr addrspace(271) %10, align 16, !dbg !3131
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 5, !dbg !3132
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !3133
  store i8 %43, ptr addrspace(271) %16, align 1, !dbg !3134
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 6, !dbg !3135
  %45 = load i8, ptr addrspace(271) %44, align 2, !dbg !3136
  store i8 %45, ptr addrspace(271) %12, align 2, !dbg !3137
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 7, !dbg !3138
  %47 = load i8, ptr addrspace(271) %46, align 1, !dbg !3139
  store i8 %47, ptr addrspace(271) %11, align 1, !dbg !3140
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !3141
  %49 = load i8, ptr addrspace(271) %48, align 4, !dbg !3142
  store i8 %49, ptr addrspace(271) %15, align 4, !dbg !3143
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 9, !dbg !3144
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !3145
  store i8 %51, ptr addrspace(271) %17, align 1, !dbg !3146
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 10, !dbg !3147
  %53 = load i8, ptr addrspace(271) %52, align 2, !dbg !3148
  store i8 %53, ptr addrspace(271) %18, align 2, !dbg !3149
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 11, !dbg !3150
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !3151
  store i8 %55, ptr addrspace(271) %19, align 1, !dbg !3152
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 12, !dbg !3153
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !3154
  store float %57, ptr addrspace(271) %23, align 16, !dbg !3155
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 16, !dbg !3156
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !3157
  store float %59, ptr addrspace(271) %14, align 4, !dbg !3158
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 20, !dbg !3159
  %61 = load i16, ptr addrspace(271) %60, align 4, !dbg !3160
  store i16 %61, ptr addrspace(271) %26, align 4, !dbg !3161
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 22, !dbg !3162
  %63 = load i8, ptr addrspace(271) %62, align 2, !dbg !3163
  %64 = zext i8 %63 to i16, !dbg !3164
  store i16 %64, ptr addrspace(271) %32, align 4, !dbg !3165
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 23, !dbg !3166
  %66 = load i8, ptr addrspace(271) %65, align 1, !dbg !3167
  %67 = zext i8 %66 to i16, !dbg !3168
  store i16 %67, ptr addrspace(271) %33, align 2, !dbg !3169
  br label %68, !dbg !3170

68:                                               ; preds = %3, %39, %0
  ret void, !dbg !3171
}

; Function Attrs: noimplicitfloat
declare !dbg !3172 dso_local ptr @BtlStage_GetList68() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustMgr_Init(ptr noundef %0) local_unnamed_addr #2 !dbg !3176 {
    #dbg_value(ptr %0, !3178, !DIExpression(), !3196)
    #dbg_value(i64 25488, !3180, !DIExpression(), !3197)
  %2 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !3198
    #dbg_value(i32 %2, !3182, !DIExpression(), !3197)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 25488) #10, !dbg !3199
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3200
  store ptr addrspace(271) %4, ptr @gEftGndDust, align 4, !dbg !3201
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 25488) #10, !dbg !3202
  %6 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3203
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24600, !dbg !3204
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 8, !dbg !3205
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24576, !dbg !3206
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3207
  tail call void @List_Init(ptr noundef %9) #10, !dbg !3208
    #dbg_value(i32 0, !3179, !DIExpression(), !3196)
  br label %10, !dbg !3209

10:                                               ; preds = %1, %10
  %11 = phi i32 [ 0, %1 ], [ %19, %10 ]
    #dbg_value(i32 %11, !3179, !DIExpression(), !3196)
  %12 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3210
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24576, !dbg !3213
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3214
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24600, !dbg !3215
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 8, !dbg !3216
  %17 = getelementptr inbounds nuw %struct.EftGndDustPart, ptr addrspace(271) %16, i32 %11, !dbg !3216
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3217
  tail call void @List_PushBack(ptr noundef %14, ptr noundef %18) #10, !dbg !3218
  %19 = add nuw nsw i32 %11, 1, !dbg !3219
    #dbg_value(i32 %19, !3179, !DIExpression(), !3196)
  %20 = icmp eq i32 %19, 64, !dbg !3220
  br i1 %20, label %21, label %10, !dbg !3221, !llvm.loop !3222

21:                                               ; preds = %10
  %22 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3225
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12288, !dbg !3226
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24604, !dbg !3227
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !3228
  %25 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3229
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 24588, !dbg !3229
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !3230
  tail call void @List_Init(ptr noundef %27) #10, !dbg !3231
    #dbg_value(i32 0, !3179, !DIExpression(), !3196)
  br label %28, !dbg !3232

28:                                               ; preds = %21, %28
  %29 = phi i32 [ 0, %21 ], [ %37, %28 ]
    #dbg_value(i32 %29, !3179, !DIExpression(), !3196)
  %30 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3233
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24588, !dbg !3233
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3236
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24604, !dbg !3237
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !3237
  %35 = getelementptr inbounds nuw %struct.EftGndDustPart, ptr addrspace(271) %34, i32 %29, !dbg !3237
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !3238
  tail call void @List_PushBack(ptr noundef %32, ptr noundef %36) #10, !dbg !3239
  %37 = add nuw nsw i32 %29, 1, !dbg !3240
    #dbg_value(i32 %37, !3179, !DIExpression(), !3196)
  %38 = icmp eq i32 %37, 63, !dbg !3241
  br i1 %38, label %39, label %28, !dbg !3242, !llvm.loop !3243

39:                                               ; preds = %28
  %40 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 11) #10, !dbg !3246
    #dbg_value(ptr %40, !3183, !DIExpression(), !3247)
  %41 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3248
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 25128, !dbg !3249
    #dbg_value(ptr addrspace(271) %42, !3186, !DIExpression(), !3247)
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !3250
  tail call void @EftTexSet_Load8(ptr noundef %43, ptr noundef %40) #10, !dbg !3251
  %44 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3252
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 25128, !dbg !3253
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 25264, !dbg !3254
  store ptr addrspace(271) %45, ptr addrspace(271) %46, align 16, !dbg !3255
  %47 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 16, i32 noundef 224) #10, !dbg !3256
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !3257
  store ptr addrspace(271) %48, ptr @gEftGndDustList, align 4, !dbg !3258
  tail call void @EftGndDust_InitTemplate() #12, !dbg !3259
  ret void, !dbg !3260
}

; Function Attrs: noimplicitfloat
declare !dbg !3261 dso_local void @List_Init(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3265 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3269 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3272 dso_local void @EftTexSet_Load8(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #2 !dbg !3276 {
    #dbg_value(ptr %0, !3278, !DIExpression(), !3307)
  %2 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3308
    #dbg_value(ptr addrspace(271) %2, !3279, !DIExpression(), !3309)
  %3 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !3310
    #dbg_value(i32 %3, !3306, !DIExpression(), !3309)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !3311
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #10, !dbg !3312
  store ptr addrspace(271) null, ptr @gEftGndDust, align 4, !dbg !3313
  ret void, !dbg !3314
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftGndDustMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !3315 {
    #dbg_value(ptr %0, !3317, !DIExpression(), !3318)
  %2 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3319
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3321
  br i1 %3, label %8, label %4, !dbg !3322

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 25264, !dbg !3323
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 16, !dbg !3323
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 132, !dbg !3325
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !3326
  br label %8, !dbg !3327

8:                                                ; preds = %4, %1
  ret void, !dbg !3328
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustPuff_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !3329 {
    #dbg_value(ptr %0, !3333, !DIExpression(), !3341)
    #dbg_value(ptr %1, !3334, !DIExpression(), !3341)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3342
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3343
    #dbg_value(ptr addrspace(271) %4, !3335, !DIExpression(), !3341)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3344
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 224) #10, !dbg !3345
  %p32fix.34 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.34, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !3346
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !3347
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3348
  tail call void @List_Init(ptr noundef %8) #10, !dbg !3349
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 57, !dbg !3350
  %10 = load i8, ptr %9, align 1, !dbg !3350
  %11 = sext i8 %10 to i32, !dbg !3351
  %12 = tail call ptr @EftGndDust_GetFreeList(i32 noundef %11) #10, !dbg !3352
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !3353
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !3354
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 8, !dbg !3355
    #dbg_value(i32 0, !3337, !DIExpression(), !3341)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 92
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 96
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 84
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %22 = addrspacecast ptr %21 to ptr addrspace(271)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %24 = addrspacecast ptr %23 to ptr addrspace(271)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 68
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 70
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 88
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 62
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 60
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 66
  br label %35, !dbg !3356

35:                                               ; preds = %2, %42
  %36 = phi i32 [ 0, %2 ], [ %146, %42 ]
    #dbg_value(i32 %36, !3337, !DIExpression(), !3341)
  %37 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !3357
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3360
  %39 = tail call ptr @EftGndDust_AllocPart(ptr noundef %8, ptr noundef %38) #10, !dbg !3361
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !3362
    #dbg_value(ptr addrspace(271) %40, !3336, !DIExpression(), !3341)
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !3363
  br i1 %41, label %148, label %42, !dbg !3365

42:                                               ; preds = %35
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !3366
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3367
  tail call void @Vec4_Copy(ptr noundef %44, ptr noundef nonnull %1) #10, !dbg !3368
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 48, !dbg !3369
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !3370
  tail call void @Vec4_Copy(ptr noundef %46, ptr noundef nonnull %15) #10, !dbg !3371
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 64, !dbg !3372
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !3373
  tail call void @Vec4_Set(ptr noundef %48, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02, float noundef 1.280000e+02) #10, !dbg !3374
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 32, !dbg !3375
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !3376
  tail call void @Vec4_Set(ptr noundef %50, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !3377
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 96, !dbg !3378
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !3379
  tail call void @Vec4_Set(ptr noundef %52, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !3380
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 112, !dbg !3381
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !3382
  %55 = load float, ptr %16, align 8, !dbg !3383
  tail call void @Vec4_Set(ptr noundef %54, float noundef %55, float noundef %55, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !3384
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 128, !dbg !3385
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !3386
  %58 = load float, ptr %18, align 4, !dbg !3387
  %59 = load float, ptr %19, align 16, !dbg !3388
  %60 = fmul float %58, %59, !dbg !3389
  %61 = load float, ptr %20, align 4, !dbg !3390
  %62 = fadd float %60, %61, !dbg !3391
  tail call void @Vec3_Scale(ptr noundef %57, ptr noundef nonnull %17, float noundef %62) #10, !dbg !3392
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 144, !dbg !3393
  %64 = load i32, ptr addrspace(271) %22, align 16, !dbg !3394
  store i32 %64, ptr addrspace(271) %63, align 4, !dbg !3394
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 148, !dbg !3395
  %66 = load i32, ptr addrspace(271) %24, align 4, !dbg !3396
  store i32 %66, ptr addrspace(271) %65, align 4, !dbg !3396
  %67 = tail call float @Rand_Float01() #10, !dbg !3397
  %68 = fmul float %67, 2.000000e+00, !dbg !3398
  %69 = fadd float %68, -1.000000e+00, !dbg !3399
  store float %69, ptr addrspace(271) %45, align 4, !dbg !3400
  %70 = tail call float @Rand_Float01() #10, !dbg !3401
  %71 = fmul float %70, 2.000000e+00, !dbg !3402
  %72 = fadd float %71, -1.000000e+00, !dbg !3403
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 52, !dbg !3404
  store float %72, ptr addrspace(271) %73, align 4, !dbg !3405
  %74 = tail call float @Rand_Float01() #10, !dbg !3406
  %75 = fmul float %74, 2.000000e+00, !dbg !3407
  %76 = fadd float %75, -1.000000e+00, !dbg !3408
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 56, !dbg !3409
  store float %76, ptr addrspace(271) %77, align 4, !dbg !3410
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 60, !dbg !3411
  store float 1.000000e+00, ptr addrspace(271) %78, align 4, !dbg !3412
  tail call void @Vec3_Normalize(ptr noundef %46, ptr noundef %46) #10, !dbg !3413
  %79 = load i16, ptr %25, align 4, !dbg !3414
  %80 = sitofp i16 %79 to float, !dbg !3415
  %81 = load float, ptr %19, align 16, !dbg !3416
  %82 = fmul float %81, %80, !dbg !3417
    #dbg_value(float %82, !3338, !DIExpression(), !3341)
  %83 = load i16, ptr %26, align 2, !dbg !3418
  %84 = sitofp i16 %83 to float, !dbg !3419
  %85 = fmul float %81, %84, !dbg !3420
    #dbg_value(float %85, !3339, !DIExpression(), !3341)
  %86 = load float, ptr %1, align 16, !dbg !3421
  %87 = load float, ptr addrspace(271) %45, align 4, !dbg !3422
  %88 = tail call float @Rand_Float01() #10, !dbg !3423
  %89 = fsub float %85, %82, !dbg !3424
  %90 = fmul float %88, %89, !dbg !3425
  %91 = fadd float %82, %90, !dbg !3426
  %92 = fmul float %87, %91, !dbg !3427
  %93 = fadd float %86, %92, !dbg !3428
  store float %93, ptr addrspace(271) %43, align 4, !dbg !3429
  %94 = load float, ptr %27, align 4, !dbg !3430
  %95 = load float, ptr addrspace(271) %73, align 4, !dbg !3431
  %96 = tail call float @Rand_Float01() #10, !dbg !3432
  %97 = fmul float %89, %96, !dbg !3433
  %98 = fadd float %82, %97, !dbg !3434
  %99 = fmul float %95, %98, !dbg !3435
  %100 = fadd float %94, %99, !dbg !3436
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 20, !dbg !3437
  store float %100, ptr addrspace(271) %101, align 4, !dbg !3438
  %102 = load float, ptr %28, align 8, !dbg !3439
  %103 = load float, ptr addrspace(271) %77, align 4, !dbg !3440
  %104 = tail call float @Rand_Float01() #10, !dbg !3441
  %105 = fmul float %89, %104, !dbg !3442
  %106 = fadd float %82, %105, !dbg !3443
  %107 = fmul float %103, %106, !dbg !3444
  %108 = fadd float %102, %107, !dbg !3445
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 24, !dbg !3446
  store float %108, ptr addrspace(271) %109, align 4, !dbg !3447
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 28, !dbg !3448
  store float 1.000000e+00, ptr addrspace(271) %110, align 4, !dbg !3449
  %111 = load float, ptr %29, align 16, !dbg !3450
  %112 = load float, ptr %20, align 4, !dbg !3451
  %113 = tail call float @Rand_Float01() #10, !dbg !3452
  %114 = fmul float %112, %113, !dbg !3453
  %115 = fadd float %111, %114, !dbg !3454
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 172, !dbg !3455
  store float %115, ptr addrspace(271) %116, align 4, !dbg !3456
  %117 = load float, ptr %30, align 8, !dbg !3457
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 176, !dbg !3458
  store float %117, ptr addrspace(271) %118, align 4, !dbg !3459
  %119 = load i16, ptr %31, align 2, !dbg !3460
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 152, !dbg !3461
  store i16 %119, ptr addrspace(271) %120, align 4, !dbg !3462
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 154, !dbg !3463
  store i16 %119, ptr addrspace(271) %121, align 2, !dbg !3464
  %122 = load i16, ptr %32, align 16, !dbg !3465
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 158, !dbg !3466
  store i16 %122, ptr addrspace(271) %123, align 2, !dbg !3467
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 156, !dbg !3468
  store i16 %122, ptr addrspace(271) %124, align 4, !dbg !3469
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 180, !dbg !3470
  store float 1.000000e+00, ptr addrspace(271) %125, align 4, !dbg !3471
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 184, !dbg !3472
  store float 1.000000e+00, ptr addrspace(271) %126, align 4, !dbg !3473
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 164, !dbg !3474
  store float 0.000000e+00, ptr addrspace(271) %127, align 4, !dbg !3475
  %128 = load i16, ptr %33, align 4, !dbg !3476
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 160, !dbg !3477
  store i16 %128, ptr addrspace(271) %129, align 4, !dbg !3478
  %130 = load i16, ptr %34, align 2, !dbg !3479
  %131 = sitofp i16 %130 to float, !dbg !3480
  %132 = fmul float %131, 0x3FB9999980000000, !dbg !3481
    #dbg_value(float %132, !3340, !DIExpression(), !3341)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !3482
  store float %132, ptr addrspace(271) %133, align 4, !dbg !3483
  %134 = tail call float @Rand_Float01() #10, !dbg !3484
  %135 = fcmp ogt float %134, 5.000000e-01, !dbg !3485
  %136 = fneg float %132, !dbg !3486
  %137 = select i1 %135, float %136, float %132, !dbg !3486
  store float %137, ptr addrspace(271) %133, align 4, !dbg !3487
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 80, !dbg !3488
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !3489
  %140 = load float, ptr addrspace(271) %116, align 4, !dbg !3490
  tail call void @Vec3_Scale(ptr noundef %139, ptr noundef %46, float noundef %140) #10, !dbg !3491
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 188, !dbg !3492
  store i32 2, ptr addrspace(271) %141, align 4, !dbg !3493
  %142 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3494
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 25268, !dbg !3495
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !3496
  %145 = add nsw i32 %144, 1, !dbg !3497
  store i32 %145, ptr addrspace(271) %143, align 4, !dbg !3498
  %146 = add nuw nsw i32 %36, 1, !dbg !3499
    #dbg_value(i32 %146, !3337, !DIExpression(), !3341)
  %147 = icmp eq i32 %146, 4, !dbg !3500
  br i1 %147, label %148, label %35, !dbg !3501, !llvm.loop !3502

148:                                              ; preds = %42, %35
  ret void, !dbg !3505
}

; Function Attrs: noimplicitfloat
declare !dbg !3506 dso_local ptr @EftGndDust_GetFreeList(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3509 dso_local ptr @EftGndDust_AllocPart(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3513 dso_local float @Rand_Float01() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustPuff_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3516 {
    #dbg_value(ptr %0, !3518, !DIExpression(), !3520)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3521
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3522
    #dbg_value(ptr addrspace(271) %3, !3519, !DIExpression(), !3520)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3523
    #dbg_value(ptr %4, !3524, !DIExpression(), !3531)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 204, !dbg !3533
  %6 = tail call ptr @List_GetHead(ptr noundef nonnull %5) #10, !dbg !3534
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !3531)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3531
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3535
  br i1 %8, label %26, label %9, !dbg !3536

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 200
  br label %11, !dbg !3536

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %7, %9 ], [ %24, %11 ]
  %13 = phi ptr [ %6, %9 ], [ %19, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188, !dbg !3537
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3539
  %16 = and i32 %15, -3, !dbg !3540
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !3541
  %17 = load ptr addrspace(271), ptr %10, align 8, !dbg !3542
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3543
  %19 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %5, ptr noundef %18, ptr noundef %13) #10, !dbg !3544
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !3531)
  %20 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3545
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 25268, !dbg !3546
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3547
  %23 = add nsw i32 %22, -1, !dbg !3548
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !3549
  %24 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !3531
    #dbg_value(ptr addrspace(271) %24, !3530, !DIExpression(), !3531)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !3550
  br i1 %25, label %26, label %11, !dbg !3551, !llvm.loop !3552

26:                                               ; preds = %11, %1
  ret void, !dbg !3555
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustPuff_Reset(ptr noundef %0) local_unnamed_addr #2 !dbg !3556 {
    #dbg_value(ptr %0, !3558, !DIExpression(), !3559)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !3560
  ret void, !dbg !3561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustPuff_Update(ptr noundef %0) local_unnamed_addr #2 !dbg !3562 {
    #dbg_value(ptr %0, !3564, !DIExpression(), !3566)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3567
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3568
    #dbg_value(ptr addrspace(271) %3, !3565, !DIExpression(), !3566)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #10, !dbg !3569
  %5 = icmp eq i32 %4, 0, !dbg !3571
  br i1 %5, label %6, label %8, !dbg !3572

6:                                                ; preds = %1
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3573
  tail call void @EftGndDust_UpdateParts(ptr noundef %7) #10, !dbg !3575
  br label %8, !dbg !3576

8:                                                ; preds = %6, %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !3577
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3579
  %11 = tail call ptr @List_GetHead(ptr noundef %10) #10, !dbg !3580
  %12 = icmp eq ptr %11, null, !dbg !3581
  br i1 %12, label %23, label %13, !dbg !3582

13:                                               ; preds = %8
  %14 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3583
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 25264, !dbg !3585
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 16, !dbg !3585
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !3583
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 59, !dbg !3586
  %19 = load i8, ptr addrspace(271) %18, align 1, !dbg !3586
  %20 = sext i8 %19 to i32, !dbg !3587
  %21 = tail call i64 @EftGndDust_GetTex(ptr noundef %17, i32 noundef %20) #10, !dbg !3588
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !3589
  store i64 %21, ptr addrspace(271) %22, align 8, !dbg !3590
  br label %24, !dbg !3591

23:                                               ; preds = %8
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #10, !dbg !3592
  br label %24

24:                                               ; preds = %23, %13
  ret void, !dbg !3594
}

; Function Attrs: noimplicitfloat
declare !dbg !3595 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3596 dso_local void @EftGndDust_UpdateParts(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3597 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3600 dso_local i64 @EftGndDust_GetTex(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustPuff_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3603 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3610
    #dbg_assign(i1 poison, !3608, !DIExpression(), !3610, ptr %2, !DIExpression(), !3611)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3612
    #dbg_assign(i1 poison, !3609, !DIExpression(), !3612, ptr %3, !DIExpression(), !3611)
    #dbg_value(ptr %0, !3605, !DIExpression(), !3611)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3613
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3614
    #dbg_value(ptr addrspace(271) %5, !3606, !DIExpression(), !3611)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 204, !dbg !3615
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3616
  %8 = tail call ptr @List_GetHead(ptr noundef %7) #10, !dbg !3617
    #dbg_value(ptr addrspace(271) poison, !3607, !DIExpression(), !3611)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !3618
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3619
  tail call void @Vu0Cur_Push() #10, !dbg !3620
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3621
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 320, !dbg !3622
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3623
  tail call void @Vu0Cur_LoadMtx(ptr noundef %11) #10, !dbg !3624
  %12 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3611
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3625
  br i1 %13, label %60, label %14, !dbg !3626

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 58
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 184
  br label %19, !dbg !3626

19:                                               ; preds = %14, %19
  %20 = phi ptr addrspace(271) [ %12, %14 ], [ %58, %19 ]
  %21 = phi ptr [ %8, %14 ], [ %57, %19 ]
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !3627
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !3629
  %24 = load float, ptr addrspace(271) %15, align 4, !dbg !3630
  %25 = fmul float %23, %24, !dbg !3631
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 68, !dbg !3632
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !3632
  %28 = fmul float %24, %27, !dbg !3633
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 72, !dbg !3634
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !3634
  %31 = fmul float %24, %30, !dbg !3635
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 76, !dbg !3636
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !3636
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 180, !dbg !3637
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !3637
  %36 = fmul float %33, %35, !dbg !3638
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %25, float noundef %28, float noundef %31, float noundef %36) #10, !dbg !3639
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !3640
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3641
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !3642
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !3643
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %38, ptr noundef %40) #10, !dbg !3644
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 160, !dbg !3645
  %42 = load i16, ptr addrspace(271) %41, align 4, !dbg !3645
  %43 = sitofp i16 %42 to float, !dbg !3646
  %44 = load float, ptr addrspace(271) %16, align 16, !dbg !3647
  %45 = fmul float %44, %43, !dbg !3648
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 96, !dbg !3649
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !3650
  %48 = fmul float %45, %47, !dbg !3651
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !3652
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !3652
  %51 = fmul float %45, %50, !dbg !3653
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !3654
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !3654
  %54 = load i8, ptr addrspace(271) %17, align 2, !dbg !3655
  %55 = sext i8 %54 to i32, !dbg !3656
  %56 = load i64, ptr addrspace(271) %18, align 8, !dbg !3657
  call void @EftGfx_DrawSprite(ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef %48, float noundef %51, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %53, i32 noundef %55, i32 noundef 0, i64 noundef %56) #10, !dbg !3658
  %57 = call ptr @List_GetNext(ptr noundef %21) #10, !dbg !3659
    #dbg_value(ptr addrspace(271) poison, !3607, !DIExpression(), !3611)
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !3611
    #dbg_value(ptr addrspace(271) %58, !3607, !DIExpression(), !3611)
  %59 = icmp eq ptr addrspace(271) %58, null, !dbg !3660
  br i1 %59, label %60, label %19, !dbg !3661, !llvm.loop !3662

60:                                               ; preds = %19, %1
  call void @Vu0Cur_Pop() #10, !dbg !3665
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3666
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !3666
  ret void, !dbg !3667
}

; Function Attrs: noimplicitfloat
declare !dbg !3668 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustSlide_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !3671 {
    #dbg_value(ptr %0, !3673, !DIExpression(), !3676)
    #dbg_value(ptr %1, !3674, !DIExpression(), !3676)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3677
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3678
    #dbg_value(ptr addrspace(271) %4, !3675, !DIExpression(), !3676)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3679
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 224) #10, !dbg !3680
  %p32fix.46 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.46, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !3681
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !3682
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3683
  tail call void @List_Init(ptr noundef %8) #10, !dbg !3684
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 57, !dbg !3685
  %10 = load i8, ptr %9, align 1, !dbg !3685
  %11 = sext i8 %10 to i32, !dbg !3686
  %12 = tail call ptr @EftGndDust_GetFreeList(i32 noundef %11) #10, !dbg !3687
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !3688
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !3689
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 8, !dbg !3690
  %15 = tail call ptr @EftGndDust_SpawnPiece(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 48, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !3691
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3692
  %17 = load i8, ptr %16, align 8, !dbg !3692
  %18 = sext i8 %17 to i32, !dbg !3693
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3694
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !3695
  tail call void @BtlCharApi_GetPos(i32 noundef %18, ptr noundef %20) #10, !dbg !3696
  %21 = load i8, ptr %16, align 8, !dbg !3697
  %22 = sext i8 %21 to i32, !dbg !3698
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !3699
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !3700
  tail call void @BtlCharApi_GetDir(i32 noundef %22, ptr noundef %24) #10, !dbg !3701
  tail call void @Vec3_Scale(ptr noundef %24, ptr noundef %24, float noundef -1.000000e+00) #10, !dbg !3702
  tail call void @Vec3_Normalize(ptr noundef %24, ptr noundef %24) #10, !dbg !3703
  ret void, !dbg !3704
}

; Function Attrs: noimplicitfloat
declare !dbg !3705 dso_local ptr @EftGndDust_SpawnPiece(ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3708 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3711 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustSlide_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3712 {
    #dbg_value(ptr %0, !3714, !DIExpression(), !3716)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3717
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3718
    #dbg_value(ptr addrspace(271) %3, !3715, !DIExpression(), !3716)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3719
    #dbg_value(ptr %4, !3524, !DIExpression(), !3720)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 204, !dbg !3722
  %6 = tail call ptr @List_GetHead(ptr noundef nonnull %5) #10, !dbg !3723
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !3720)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3720
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3724
  br i1 %8, label %26, label %9, !dbg !3725

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 200
  br label %11, !dbg !3725

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %7, %9 ], [ %24, %11 ]
  %13 = phi ptr [ %6, %9 ], [ %19, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188, !dbg !3726
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3727
  %16 = and i32 %15, -3, !dbg !3728
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !3729
  %17 = load ptr addrspace(271), ptr %10, align 8, !dbg !3730
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3731
  %19 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %5, ptr noundef %18, ptr noundef %13) #10, !dbg !3732
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !3720)
  %20 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3733
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 25268, !dbg !3734
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3735
  %23 = add nsw i32 %22, -1, !dbg !3736
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !3737
  %24 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !3720
    #dbg_value(ptr addrspace(271) %24, !3530, !DIExpression(), !3720)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !3738
  br i1 %25, label %26, label %11, !dbg !3739, !llvm.loop !3740

26:                                               ; preds = %11, %1
  %27 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3743
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 25392, !dbg !3744
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !3745
  %30 = load i8, ptr addrspace(271) %29, align 8, !dbg !3745
  %31 = sext i8 %30 to i32, !dbg !3743
  %32 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %28, i32 %31, !dbg !3743
  store ptr addrspace(271) null, ptr addrspace(271) %32, align 4, !dbg !3746
  ret void, !dbg !3747
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustSlide_Reset(ptr noundef %0) local_unnamed_addr #2 !dbg !3748 {
    #dbg_value(ptr %0, !3750, !DIExpression(), !3751)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !3752
  ret void, !dbg !3753
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustSlide_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3754 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3760
    #dbg_assign(i1 poison, !3759, !DIExpression(), !3760, ptr %2, !DIExpression(), !3761)
    #dbg_value(ptr %0, !3756, !DIExpression(), !3761)
    #dbg_value(i32 5, !3757, !DIExpression(), !3761)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3762
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3763
    #dbg_value(ptr addrspace(271) %4, !3758, !DIExpression(), !3761)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !3764
  %5 = tail call i32 @BtlScene_IsTimeStopped() #10, !dbg !3765
  %6 = icmp eq i32 %5, 0, !dbg !3767
  br i1 %6, label %7, label %60, !dbg !3768

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !3769
  %9 = load i8, ptr addrspace(271) %8, align 8, !dbg !3769
  %10 = sext i8 %9 to i32, !dbg !3771
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3772
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3773
  tail call void @BtlCharApi_GetPos(i32 noundef %10, ptr noundef %12) #10, !dbg !3774
  %13 = load i8, ptr addrspace(271) %8, align 8, !dbg !3775
  %14 = sext i8 %13 to i32, !dbg !3776
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !3777
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3778
  tail call void @BtlCharApi_GetDir(i32 noundef %14, ptr noundef %16) #10, !dbg !3779
  tail call void @Vec3_Scale(ptr noundef %16, ptr noundef %16, float noundef -1.000000e+00) #10, !dbg !3780
  tail call void @Vec3_Normalize(ptr noundef %16, ptr noundef %16) #10, !dbg !3781
  %17 = load i8, ptr addrspace(271) %8, align 8, !dbg !3782
  %18 = sext i8 %17 to i32, !dbg !3783
  %19 = tail call float @BtlScene_GetCharScale(i32 noundef %18) #10, !dbg !3784
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !3785
  %21 = fcmp ogt float %19, 0x4002666660000000, !dbg !3786
  %22 = select i1 %21, float 0x4002666660000000, float %19, !dbg !3788
  %23 = fcmp olt float %22, 0x3FE9999980000000, !dbg !3789
  %24 = select i1 %23, float 0x3FE9999980000000, float %22, !dbg !3791
  store float %24, ptr addrspace(271) %20, align 16, !dbg !3792
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !3793
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3793
  %27 = and i32 %26, 2, !dbg !3795
  %28 = icmp eq i32 %27, 0, !dbg !3796
  br i1 %28, label %42, label %29, !dbg !3797

29:                                               ; preds = %7
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !3798
  %31 = load i32, ptr addrspace(271) %30, align 16, !dbg !3800
  %32 = add nsw i32 %31, 1, !dbg !3801
  store i32 %32, ptr addrspace(271) %30, align 16, !dbg !3802
  %33 = srem i32 %32, 5, !dbg !3803
  %34 = icmp eq i32 %33, 0, !dbg !3805
  br i1 %34, label %35, label %42, !dbg !3806

35:                                               ; preds = %29
  %36 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3807
  %37 = tail call ptr @EftGndDust_SpawnPiece(ptr noundef %36, ptr noundef %36, i32 noundef 48, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !3809
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3810
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !3811
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 52, !dbg !3812
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3813
  tail call void @EftGndDust_SpawnChip(ptr noundef %36, ptr noundef %36, ptr noundef %16, ptr noundef %39, ptr noundef %41, i32 noundef 5, i32 noundef 10) #10, !dbg !3814
  br label %42, !dbg !3815

42:                                               ; preds = %29, %35, %7
  %43 = load i8, ptr addrspace(271) %8, align 8, !dbg !3816
  %44 = sext i8 %43 to i32, !dbg !3817
  call void @BtlCharApi_GetFrameMove(i32 noundef %44, ptr noundef nonnull %2) #10, !dbg !3818
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #10, !dbg !3819
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !3820
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !3822
  %47 = call float @Vec3_Dot(ptr noundef %46, ptr noundef nonnull %2) #10, !dbg !3823
  %48 = fcmp uge float %47, 0.000000e+00, !dbg !3824
  %49 = load i32, ptr addrspace(271) %25, align 4, !dbg !3825
  %50 = and i32 %49, 4
  %51 = icmp eq i32 %50, 0
  %52 = select i1 %48, i1 %51, i1 false, !dbg !3827
  br i1 %52, label %56, label %53, !dbg !3827

53:                                               ; preds = %42
  %54 = or i32 %49, 8, !dbg !3828
  store i32 %54, ptr addrspace(271) %25, align 4, !dbg !3829
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !3830
  store i32 16, ptr addrspace(271) %55, align 16, !dbg !3831
  br label %58, !dbg !3832

56:                                               ; preds = %42
  %57 = and i32 %49, -13, !dbg !3833
  store i32 %57, ptr addrspace(271) %25, align 4, !dbg !3835
  br label %58

58:                                               ; preds = %56, %53
  call void @Vec4_Copy(ptr noundef %46, ptr noundef nonnull %2) #10, !dbg !3836
  %59 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3837
  call void @EftGndDust_UpdateParts(ptr noundef %59) #10, !dbg !3838
  br label %60, !dbg !3839

60:                                               ; preds = %58, %1
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !3840
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !3842
  %63 = call ptr @List_GetHead(ptr noundef %62) #10, !dbg !3843
  %64 = icmp eq ptr %63, null, !dbg !3844
  br i1 %64, label %78, label %65, !dbg !3845

65:                                               ; preds = %60
  %66 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3846
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 25264, !dbg !3848
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 16, !dbg !3848
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !3846
  %70 = call i64 @EftGndDust_GetTex(ptr noundef %69, i32 noundef 0) #10, !dbg !3849
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !3850
  store i64 %70, ptr addrspace(271) %71, align 8, !dbg !3851
  %72 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !3852
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 25264, !dbg !3853
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 16, !dbg !3853
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !3852
  %76 = call i64 @EftGndDust_GetTex(ptr noundef %75, i32 noundef 2) #10, !dbg !3854
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !3855
  store i64 %76, ptr addrspace(271) %77, align 16, !dbg !3856
  br label %78, !dbg !3857

78:                                               ; preds = %65, %60
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !3858
  ret void, !dbg !3859
}

; Function Attrs: noimplicitfloat
declare !dbg !3860 dso_local void @EftGndDust_SpawnChip(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3863 dso_local void @BtlCharApi_GetFrameMove(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3864 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustSlide_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3867 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3875
    #dbg_assign(i1 poison, !3872, !DIExpression(), !3875, ptr %2, !DIExpression(), !3876)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3877
    #dbg_assign(i1 poison, !3873, !DIExpression(), !3877, ptr %3, !DIExpression(), !3876)
    #dbg_value(ptr %0, !3869, !DIExpression(), !3876)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3878
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3879
    #dbg_value(ptr addrspace(271) %5, !3870, !DIExpression(), !3876)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 204, !dbg !3880
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3881
  %8 = tail call ptr @List_GetHead(ptr noundef %7) #10, !dbg !3882
    #dbg_value(ptr addrspace(271) poison, !3871, !DIExpression(), !3876)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !3883
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3884
  tail call void @Vu0Cur_Push() #10, !dbg !3885
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3886
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 320, !dbg !3887
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3888
  tail call void @Vu0Cur_LoadMtx(ptr noundef %11) #10, !dbg !3889
  %12 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3876
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3890
  br i1 %13, label %68, label %14, !dbg !3891

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 58
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96
  br label %18, !dbg !3891

18:                                               ; preds = %14, %18
  %19 = phi ptr addrspace(271) [ %12, %14 ], [ %66, %18 ]
  %20 = phi ptr [ %8, %14 ], [ %65, %18 ]
    #dbg_value(i32 0, !3874, !DIExpression(), !3876)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 188, !dbg !3892
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3892
  %23 = and i32 %22, 64, !dbg !3895
  %24 = icmp eq i32 %23, 0, !dbg !3896
  %25 = lshr exact i32 %23, 6, !dbg !3897
    #dbg_value(i32 %25, !3874, !DIExpression(), !3876)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !3898
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !3899
  %28 = load float, ptr addrspace(271) %15, align 4, !dbg !3900
  %29 = fmul float %27, %28, !dbg !3901
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 68, !dbg !3902
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !3902
  %32 = fmul float %28, %31, !dbg !3903
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 72, !dbg !3904
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !3904
  %35 = fmul float %28, %34, !dbg !3905
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 76, !dbg !3906
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !3906
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 180, !dbg !3907
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !3907
  %40 = fmul float %37, %39, !dbg !3908
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %29, float noundef %32, float noundef %35, float noundef %40) #10, !dbg !3909
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !3910
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3911
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !3912
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3913
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %42, ptr noundef %44) #10, !dbg !3914
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !3915
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !3916
  %47 = load i8, ptr addrspace(271) %16, align 2, !dbg !3917
  %48 = sext i8 %47 to i32, !dbg !3918
  %49 = select i1 %24, i32 184, i32 192, !dbg !3919
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %49, !dbg !3919
  %51 = load i64, ptr addrspace(271) %50, align 8, !dbg !3920
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 160, !dbg !3921
  %53 = load i16, ptr addrspace(271) %52, align 4, !dbg !3921
  %54 = sitofp i16 %53 to float, !dbg !3922
  %55 = load float, ptr addrspace(271) %17, align 16, !dbg !3923
  %56 = fmul float %55, %54, !dbg !3924
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !3925
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !3926
  %59 = fmul float %56, %58, !dbg !3927
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 100, !dbg !3928
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !3928
  %62 = fmul float %56, %61, !dbg !3929
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 164, !dbg !3930
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !3930
  call void @EftGndDust_DrawPiece(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %46, i32 noundef %48, i64 noundef %51, i32 noundef %25, float noundef %59, float noundef %62, float noundef %64) #10, !dbg !3931
  %65 = call ptr @List_GetNext(ptr noundef %20) #10, !dbg !3932
    #dbg_value(ptr addrspace(271) poison, !3871, !DIExpression(), !3876)
  %66 = addrspacecast ptr %65 to ptr addrspace(271), !dbg !3876
    #dbg_value(ptr addrspace(271) %66, !3871, !DIExpression(), !3876)
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !3933
  br i1 %67, label %68, label %18, !dbg !3934, !llvm.loop !3935

68:                                               ; preds = %18, %1
  call void @Vu0Cur_Pop() #10, !dbg !3938
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3939
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !3939
  ret void, !dbg !3940
}

; Function Attrs: noimplicitfloat
declare !dbg !3941 dso_local void @EftGndDust_DrawPiece(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i64 noundef, i32 noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustDash_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !3944 {
    #dbg_value(ptr %0, !3946, !DIExpression(), !3954)
    #dbg_value(ptr %1, !3947, !DIExpression(), !3954)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3955
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3956
    #dbg_value(ptr addrspace(271) %4, !3948, !DIExpression(), !3954)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3957
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 224) #10, !dbg !3958
  %p32fix.55 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.55, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !3959
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !3960
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3961
  tail call void @List_Init(ptr noundef %8) #10, !dbg !3962
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 57, !dbg !3963
  %10 = load i8, ptr %9, align 1, !dbg !3963
  %11 = sext i8 %10 to i32, !dbg !3964
  %12 = tail call ptr @EftGndDust_GetFreeList(i32 noundef %11) #10, !dbg !3965
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !3966
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !3967
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 8, !dbg !3968
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3969
  %16 = load i8, ptr %15, align 8, !dbg !3969
  %17 = sext i8 %16 to i32, !dbg !3970
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3971
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3972
  tail call void @BtlCharApi_GetPos(i32 noundef %17, ptr noundef %19) #10, !dbg !3973
  %20 = load i8, ptr %15, align 8, !dbg !3974
  %21 = sext i8 %20 to i32, !dbg !3975
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !3976
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !3977
  tail call void @BtlCharApi_GetDir(i32 noundef %21, ptr noundef %23) #10, !dbg !3978
  tail call void @Vec3_Scale(ptr noundef %23, ptr noundef %23, float noundef -1.000000e+00) #10, !dbg !3979
  tail call void @Vec3_Normalize(ptr noundef %23, ptr noundef %23) #10, !dbg !3980
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3981
  tail call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef %23) #10, !dbg !3982
  %25 = tail call i32 @Port_Rand() #10, !dbg !3983
  %26 = sitofp i32 %25 to float, !dbg !3984
  %27 = fdiv float %26, 0x41DFFFFFE0000000, !dbg !3985
  %28 = fmul float %27, 0x400921FB40000000, !dbg !3986
    #dbg_value(float %28, !3949, !DIExpression(), !3987)
    #dbg_value(float 1.000000e+00, !3951, !DIExpression(), !3987)
    #dbg_value(ptr %1, !3952, !DIExpression(), !3987)
    #dbg_value(ptr addrspace(271) %4, !3953, !DIExpression(), !3987)
  %29 = tail call ptr @EftGndDust_SpawnPiece(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 16, float noundef 1.000000e+00, float noundef %28) #10, !dbg !3988
  ret void, !dbg !3989
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustDash_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3990 {
    #dbg_value(ptr %0, !3992, !DIExpression(), !3994)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3995
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3996
    #dbg_value(ptr addrspace(271) %3, !3993, !DIExpression(), !3994)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3997
    #dbg_value(ptr %4, !3524, !DIExpression(), !3998)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 204, !dbg !4000
  %6 = tail call ptr @List_GetHead(ptr noundef nonnull %5) #10, !dbg !4001
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !3998)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3998
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4002
  br i1 %8, label %26, label %9, !dbg !4003

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 200
  br label %11, !dbg !4003

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %7, %9 ], [ %24, %11 ]
  %13 = phi ptr [ %6, %9 ], [ %19, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188, !dbg !4004
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !4005
  %16 = and i32 %15, -3, !dbg !4006
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !4007
  %17 = load ptr addrspace(271), ptr %10, align 8, !dbg !4008
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4009
  %19 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %5, ptr noundef %18, ptr noundef %13) #10, !dbg !4010
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !3998)
  %20 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !4011
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 25268, !dbg !4012
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4013
  %23 = add nsw i32 %22, -1, !dbg !4014
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !4015
  %24 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !3998
    #dbg_value(ptr addrspace(271) %24, !3530, !DIExpression(), !3998)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !4016
  br i1 %25, label %26, label %11, !dbg !4017, !llvm.loop !4018

26:                                               ; preds = %11, %1
  %27 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !4021
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 25440, !dbg !4022
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !4023
  %30 = load i8, ptr addrspace(271) %29, align 8, !dbg !4023
  %31 = sext i8 %30 to i32, !dbg !4021
  %32 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %28, i32 %31, !dbg !4021
  store ptr addrspace(271) null, ptr addrspace(271) %32, align 4, !dbg !4024
  ret void, !dbg !4025
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustDash_Reset(ptr noundef %0) local_unnamed_addr #2 !dbg !4026 {
    #dbg_value(ptr %0, !4028, !DIExpression(), !4029)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !4030
  ret void, !dbg !4031
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustDash_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4032 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4049
    #dbg_assign(i1 poison, !4037, !DIExpression(), !4049, ptr %2, !DIExpression(), !4050)
    #dbg_value(ptr %0, !4034, !DIExpression(), !4050)
    #dbg_value(i32 6, !4035, !DIExpression(), !4050)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4051
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4052
    #dbg_value(ptr addrspace(271) %4, !4036, !DIExpression(), !4050)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !4053
  %5 = tail call i32 @BtlScene_IsTimeStopped() #10, !dbg !4054
  %6 = icmp eq i32 %5, 0, !dbg !4055
  br i1 %6, label %7, label %61, !dbg !4056

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !4057
  %9 = load i8, ptr addrspace(271) %8, align 8, !dbg !4057
  %10 = sext i8 %9 to i32, !dbg !4058
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !4059
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4060
  tail call void @BtlCharApi_GetPos(i32 noundef %10, ptr noundef %12) #10, !dbg !4061
  %13 = load i8, ptr addrspace(271) %8, align 8, !dbg !4062
  %14 = sext i8 %13 to i32, !dbg !4063
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !4064
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4065
  tail call void @BtlCharApi_GetDir(i32 noundef %14, ptr noundef %16) #10, !dbg !4066
  tail call void @Vec3_Scale(ptr noundef %16, ptr noundef %16, float noundef -1.000000e+00) #10, !dbg !4067
  tail call void @Vec3_Normalize(ptr noundef %16, ptr noundef %16) #10, !dbg !4068
  %17 = load i8, ptr addrspace(271) %8, align 8, !dbg !4069
  %18 = sext i8 %17 to i32, !dbg !4070
  %19 = tail call float @BtlScene_GetCharScale(i32 noundef %18) #10, !dbg !4071
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !4072
  %21 = fcmp ogt float %19, 0x4002666660000000, !dbg !4073
  %22 = select i1 %21, float 0x4002666660000000, float %19, !dbg !4075
  %23 = fcmp olt float %22, 0x3FE9999980000000, !dbg !4076
  %24 = select i1 %23, float 0x3FE9999980000000, float %22, !dbg !4078
  store float %24, ptr addrspace(271) %20, align 16, !dbg !4079
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !4080
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !4080
  %27 = and i32 %26, 2, !dbg !4081
  %28 = icmp eq i32 %27, 0, !dbg !4082
  br i1 %28, label %44, label %29, !dbg !4083

29:                                               ; preds = %7
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4084
  %31 = load i32, ptr addrspace(271) %30, align 16, !dbg !4085
  %32 = add nsw i32 %31, 1, !dbg !4086
  store i32 %32, ptr addrspace(271) %30, align 16, !dbg !4087
  %33 = srem i32 %32, 6, !dbg !4088
  %34 = icmp eq i32 %33, 0, !dbg !4089
  br i1 %34, label %35, label %44, !dbg !4090

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !4091
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !4092
  tail call void @Vec4_Copy(ptr noundef %37, ptr noundef %16) #10, !dbg !4093
  %38 = tail call i32 @Port_Rand() #10, !dbg !4094
  %39 = sitofp i32 %38 to float, !dbg !4095
  %40 = fdiv float %39, 0x41DFFFFFE0000000, !dbg !4096
  %41 = fmul float %40, 0x400921FB40000000, !dbg !4097
    #dbg_value(float %41, !4038, !DIExpression(), !4098)
    #dbg_value(float 1.000000e+00, !4046, !DIExpression(), !4098)
    #dbg_value(ptr addrspace(271) %4, !4047, !DIExpression(), !4098)
    #dbg_value(ptr addrspace(271) %4, !4048, !DIExpression(), !4098)
  %42 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4099
  %43 = tail call ptr @EftGndDust_SpawnPiece(ptr noundef %42, ptr noundef %42, i32 noundef 16, float noundef 1.000000e+00, float noundef %41) #10, !dbg !4100
  br label %44, !dbg !4101

44:                                               ; preds = %29, %35, %7
  %45 = load i8, ptr addrspace(271) %8, align 8, !dbg !4102
  %46 = sext i8 %45 to i32, !dbg !4103
  call void @BtlCharApi_GetFrameMove(i32 noundef %46, ptr noundef nonnull %2) #10, !dbg !4104
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #10, !dbg !4105
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !4106
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4108
  %49 = call float @Vec3_Dot(ptr noundef %48, ptr noundef nonnull %2) #10, !dbg !4109
  %50 = fcmp olt float %49, 0.000000e+00, !dbg !4110
  br i1 %50, label %51, label %55, !dbg !4111

51:                                               ; preds = %44
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !4112
  store i32 16, ptr addrspace(271) %52, align 16, !dbg !4114
  %53 = load i32, ptr addrspace(271) %25, align 4, !dbg !4115
  %54 = or i32 %53, 8, !dbg !4116
  br label %58, !dbg !4117

55:                                               ; preds = %44
  %56 = load i32, ptr addrspace(271) %25, align 4, !dbg !4118
  %57 = and i32 %56, -9, !dbg !4120
  br label %58

58:                                               ; preds = %55, %51
  %59 = phi i32 [ %57, %55 ], [ %54, %51 ], !dbg !4121
  store i32 %59, ptr addrspace(271) %25, align 4, !dbg !4121
  call void @Vec4_Copy(ptr noundef %48, ptr noundef nonnull %2) #10, !dbg !4122
  %60 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4123
  call void @EftGndDust_UpdateParts(ptr noundef %60) #10, !dbg !4124
  br label %61, !dbg !4125

61:                                               ; preds = %58, %1
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !4126
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !4128
  %64 = call ptr @List_GetHead(ptr noundef %63) #10, !dbg !4129
  %65 = icmp eq ptr %64, null, !dbg !4130
  br i1 %65, label %76, label %66, !dbg !4131

66:                                               ; preds = %61
  %67 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !4132
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 25264, !dbg !4134
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 16, !dbg !4134
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !4132
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 59, !dbg !4135
  %72 = load i8, ptr addrspace(271) %71, align 1, !dbg !4135
  %73 = sext i8 %72 to i32, !dbg !4136
  %74 = call i64 @EftGndDust_GetTex(ptr noundef %70, i32 noundef %73) #10, !dbg !4137
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !4138
  store i64 %74, ptr addrspace(271) %75, align 8, !dbg !4139
  br label %76, !dbg !4140

76:                                               ; preds = %66, %61
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !4141
  ret void, !dbg !4142
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustDash_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4143 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4150
    #dbg_assign(i1 poison, !4148, !DIExpression(), !4150, ptr %2, !DIExpression(), !4151)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4152
    #dbg_assign(i1 poison, !4149, !DIExpression(), !4152, ptr %3, !DIExpression(), !4151)
    #dbg_value(ptr %0, !4145, !DIExpression(), !4151)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4153
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4154
    #dbg_value(ptr addrspace(271) %5, !4146, !DIExpression(), !4151)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 204, !dbg !4155
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4156
  %8 = tail call ptr @List_GetHead(ptr noundef %7) #10, !dbg !4157
    #dbg_value(ptr addrspace(271) poison, !4147, !DIExpression(), !4151)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !4158
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !4159
  tail call void @Vu0Cur_Push() #10, !dbg !4160
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4161
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 320, !dbg !4162
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4163
  tail call void @Vu0Cur_LoadMtx(ptr noundef %11) #10, !dbg !4164
  %12 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4151
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4165
  br i1 %13, label %60, label %14, !dbg !4166

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 58
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 184
  br label %19, !dbg !4166

19:                                               ; preds = %14, %19
  %20 = phi ptr addrspace(271) [ %12, %14 ], [ %58, %19 ]
  %21 = phi ptr [ %8, %14 ], [ %57, %19 ]
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !4167
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !4169
  %24 = load float, ptr addrspace(271) %15, align 4, !dbg !4170
  %25 = fmul float %23, %24, !dbg !4171
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 68, !dbg !4172
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !4172
  %28 = fmul float %24, %27, !dbg !4173
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 72, !dbg !4174
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !4174
  %31 = fmul float %24, %30, !dbg !4175
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 76, !dbg !4176
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !4176
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 180, !dbg !4177
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !4177
  %36 = fmul float %33, %35, !dbg !4178
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %25, float noundef %28, float noundef %31, float noundef %36) #10, !dbg !4179
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !4180
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !4181
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !4182
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !4183
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %38, ptr noundef %40) #10, !dbg !4184
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 160, !dbg !4185
  %42 = load i16, ptr addrspace(271) %41, align 4, !dbg !4185
  %43 = sitofp i16 %42 to float, !dbg !4186
  %44 = load float, ptr addrspace(271) %16, align 16, !dbg !4187
  %45 = fmul float %44, %43, !dbg !4188
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 96, !dbg !4189
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !4190
  %48 = fmul float %45, %47, !dbg !4191
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !4192
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !4192
  %51 = fmul float %45, %50, !dbg !4193
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !4194
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !4194
  %54 = load i8, ptr addrspace(271) %17, align 2, !dbg !4195
  %55 = sext i8 %54 to i32, !dbg !4196
  %56 = load i64, ptr addrspace(271) %18, align 8, !dbg !4197
  call void @EftGfx_DrawSprite(ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef %48, float noundef %51, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %53, i32 noundef %55, i32 noundef 0, i64 noundef %56) #10, !dbg !4198
  %57 = call ptr @List_GetNext(ptr noundef %21) #10, !dbg !4199
    #dbg_value(ptr addrspace(271) poison, !4147, !DIExpression(), !4151)
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !4151
    #dbg_value(ptr addrspace(271) %58, !4147, !DIExpression(), !4151)
  %59 = icmp eq ptr addrspace(271) %58, null, !dbg !4200
  br i1 %59, label %60, label %19, !dbg !4201, !llvm.loop !4202

60:                                               ; preds = %19, %1
  call void @Vu0Cur_Pop() #10, !dbg !4205
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !4206
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !4206
  ret void, !dbg !4207
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustBurst_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !4208 {
    #dbg_value(ptr %0, !4210, !DIExpression(), !4213)
    #dbg_value(ptr %1, !4211, !DIExpression(), !4213)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4214
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4215
    #dbg_value(ptr addrspace(271) %4, !4212, !DIExpression(), !4213)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4216
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 224) #10, !dbg !4217
  %p32fix.66 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.66, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !4218
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !4219
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4220
  tail call void @List_Init(ptr noundef %8) #10, !dbg !4221
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 57, !dbg !4222
  %10 = load i8, ptr %9, align 1, !dbg !4222
  %11 = sext i8 %10 to i32, !dbg !4223
  %12 = tail call ptr @EftGndDust_GetFreeList(i32 noundef %11) #10, !dbg !4224
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4225
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !4226
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 8, !dbg !4227
  tail call void @EftGndDust_SpawnBodyDust(ptr noundef %5, ptr noundef %5, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !4228
  ret void, !dbg !4229
}

; Function Attrs: noimplicitfloat
declare !dbg !4230 dso_local void @EftGndDust_SpawnBodyDust(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustBurst_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4233 {
    #dbg_value(ptr %0, !4235, !DIExpression(), !4237)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4238
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4239
    #dbg_value(ptr addrspace(271) %3, !4236, !DIExpression(), !4237)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4240
    #dbg_value(ptr %4, !3524, !DIExpression(), !4241)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 204, !dbg !4243
  %6 = tail call ptr @List_GetHead(ptr noundef nonnull %5) #10, !dbg !4244
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !4241)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4241
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4245
  br i1 %8, label %26, label %9, !dbg !4246

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 200
  br label %11, !dbg !4246

11:                                               ; preds = %11, %9
  %12 = phi ptr addrspace(271) [ %7, %9 ], [ %24, %11 ]
  %13 = phi ptr [ %6, %9 ], [ %19, %11 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 188, !dbg !4247
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !4248
  %16 = and i32 %15, -3, !dbg !4249
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !4250
  %17 = load ptr addrspace(271), ptr %10, align 8, !dbg !4251
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4252
  %19 = tail call ptr @EftGndDust_MoveNode(ptr noundef nonnull %5, ptr noundef %18, ptr noundef %13) #10, !dbg !4253
    #dbg_value(ptr addrspace(271) poison, !3530, !DIExpression(), !4241)
  %20 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !4254
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 25268, !dbg !4255
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4256
  %23 = add nsw i32 %22, -1, !dbg !4257
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !4258
  %24 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !4241
    #dbg_value(ptr addrspace(271) %24, !3530, !DIExpression(), !4241)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !4259
  br i1 %25, label %26, label %11, !dbg !4260, !llvm.loop !4261

26:                                               ; preds = %11, %1
  ret void, !dbg !4264
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustBurst_Reset(ptr noundef %0) local_unnamed_addr #2 !dbg !4265 {
    #dbg_value(ptr %0, !4267, !DIExpression(), !4268)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !4269
  ret void, !dbg !4270
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustBurst_Update(ptr noundef %0) local_unnamed_addr #2 !dbg !4271 {
    #dbg_value(ptr %0, !4273, !DIExpression(), !4275)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4276
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4277
    #dbg_value(ptr addrspace(271) %3, !4274, !DIExpression(), !4275)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #10, !dbg !4278
  %5 = icmp eq i32 %4, 0, !dbg !4280
  br i1 %5, label %6, label %17, !dbg !4281

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !4282
  %8 = load i8, ptr addrspace(271) %7, align 8, !dbg !4282
  %9 = sext i8 %8 to i32, !dbg !4284
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !4285
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !4286
  tail call void @BtlCharApi_GetPos(i32 noundef %9, ptr noundef %11) #10, !dbg !4287
  %12 = load i8, ptr addrspace(271) %7, align 8, !dbg !4288
  %13 = sext i8 %12 to i32, !dbg !4289
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !4290
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4291
  tail call void @BtlCharApi_GetDir(i32 noundef %13, ptr noundef %15) #10, !dbg !4292
  tail call void @Vec3_Scale(ptr noundef %15, ptr noundef %15, float noundef -1.000000e+00) #10, !dbg !4293
  tail call void @Vec3_Normalize(ptr noundef %15, ptr noundef %15) #10, !dbg !4294
  %16 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4295
  tail call void @EftGndDust_UpdateParts(ptr noundef %16) #10, !dbg !4296
  br label %17, !dbg !4297

17:                                               ; preds = %6, %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !4298
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4300
  %20 = tail call ptr @List_GetHead(ptr noundef %19) #10, !dbg !4301
  %21 = icmp eq ptr %20, null, !dbg !4302
  br i1 %21, label %32, label %22, !dbg !4303

22:                                               ; preds = %17
  %23 = load ptr addrspace(271), ptr @gEftGndDust, align 4, !dbg !4304
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 25264, !dbg !4306
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 16, !dbg !4306
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !4304
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 59, !dbg !4307
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !4307
  %29 = sext i8 %28 to i32, !dbg !4308
  %30 = tail call i64 @EftGndDust_GetTex(ptr noundef %26, i32 noundef %29) #10, !dbg !4309
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !4310
  store i64 %30, ptr addrspace(271) %31, align 8, !dbg !4311
  br label %33, !dbg !4312

32:                                               ; preds = %17
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #10, !dbg !4313
  br label %33

33:                                               ; preds = %32, %22
  ret void, !dbg !4315
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGndDustBurst_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4316 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4324
    #dbg_assign(i1 poison, !4321, !DIExpression(), !4324, ptr %2, !DIExpression(), !4325)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4326
    #dbg_assign(i1 poison, !4322, !DIExpression(), !4326, ptr %3, !DIExpression(), !4325)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !4327
    #dbg_assign(i1 poison, !4323, !DIExpression(), !4327, ptr %4, !DIExpression(), !4325)
    #dbg_value(ptr %0, !4318, !DIExpression(), !4325)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4328
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !4329
    #dbg_value(ptr addrspace(271) %6, !4319, !DIExpression(), !4325)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !4330
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !4331
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !4332
  %7 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #10, !dbg !4333
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !4334
  store float 1.000000e+00, ptr %8, align 4, !dbg !4335, !DIAssignID !4336
    #dbg_assign(float 1.000000e+00, !4323, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4336, ptr %8, !DIExpression(), !4325)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 204, !dbg !4337
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4338
  %11 = call ptr @List_GetHead(ptr noundef %10) #10, !dbg !4339
    #dbg_value(ptr addrspace(271) poison, !4320, !DIExpression(), !4325)
  call void @Vu0Cur_Push() #10, !dbg !4340
  %12 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4341
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !4342
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4343
  call void @Vu0Cur_LoadMtx(ptr noundef %14) #10, !dbg !4344
  %15 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4325
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !4345
  br i1 %16, label %67, label %17, !dbg !4346

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 76
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 58
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 184
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96
  br label %22, !dbg !4346

22:                                               ; preds = %17, %22
  %23 = phi ptr addrspace(271) [ %15, %17 ], [ %65, %22 ]
  %24 = phi ptr [ %11, %17 ], [ %64, %22 ]
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 64, !dbg !4347
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !4349
  %27 = load float, ptr addrspace(271) %18, align 4, !dbg !4350
  %28 = fmul float %26, %27, !dbg !4351
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 68, !dbg !4352
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !4352
  %31 = fmul float %27, %30, !dbg !4353
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 72, !dbg !4354
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !4354
  %34 = fmul float %27, %33, !dbg !4355
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 76, !dbg !4356
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !4356
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 180, !dbg !4357
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !4357
  %39 = fmul float %36, %38, !dbg !4358
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %28, float noundef %31, float noundef %34, float noundef %39) #10, !dbg !4359
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !4360
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !4361
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 32, !dbg !4362
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !4363
  call void @Vec3_Add(ptr noundef nonnull %3, ptr noundef %41, ptr noundef %43) #10, !dbg !4364
  %44 = load i8, ptr addrspace(271) %19, align 2, !dbg !4365
  %45 = sext i8 %44 to i32, !dbg !4366
  %46 = load i64, ptr addrspace(271) %20, align 8, !dbg !4367
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 188, !dbg !4368
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !4368
  %49 = lshr i32 %48, 6, !dbg !4369
  %50 = and i32 %49, 1, !dbg !4370
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 160, !dbg !4371
  %52 = load i16, ptr addrspace(271) %51, align 4, !dbg !4371
  %53 = sitofp i16 %52 to float, !dbg !4372
  %54 = load float, ptr addrspace(271) %21, align 16, !dbg !4373
  %55 = fmul float %54, %53, !dbg !4374
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 96, !dbg !4375
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !4376
  %58 = fmul float %55, %57, !dbg !4377
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 100, !dbg !4378
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !4378
  %61 = fmul float %55, %60, !dbg !4379
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 164, !dbg !4380
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !4380
  call void @EftGndDust_DrawPiece(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %4, i32 noundef %45, i64 noundef %46, i32 noundef %50, float noundef %58, float noundef %61, float noundef %63) #10, !dbg !4381
  %64 = call ptr @List_GetNext(ptr noundef %24) #10, !dbg !4382
    #dbg_value(ptr addrspace(271) poison, !4320, !DIExpression(), !4325)
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !4325
    #dbg_value(ptr addrspace(271) %65, !4320, !DIExpression(), !4325)
  %66 = icmp eq ptr addrspace(271) %65, null, !dbg !4383
  br i1 %66, label %67, label %22, !dbg !4384, !llvm.loop !4385

67:                                               ; preds = %22, %1
  call void @Vu0Cur_Pop() #10, !dbg !4388
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !4389
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !4389
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !4389
  ret void, !dbg !4390
}

; Function Attrs: noimplicitfloat
declare !dbg !4391 dso_local ptr @EftGndDust_MoveNode(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!319, !320, !321, !322, !323, !324, !325}
!llvm.ident = !{!326}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/eft_z.c", directory: "/src")
!2 = !{!3, !6, !55, !56, !69, !84, !37, !206, !210, !214, !217, !220, !240, !241, !259, !144, !263, !266, !269, !275, !316}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYStripPkt", file: !8, line: 425, baseType: !9)
!8 = !DIFile(filename: "include/battle/eft_y.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYStripPkt", file: !8, line: 411, size: 1152, elements: !10)
!10 = !{!11, !14, !16, !17, !18, !19, !20, !21, !22}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !9, file: !8, line: 412, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !13)
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !9, file: !8, line: 413, baseType: !15, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !9, file: !8, line: 414, baseType: !12, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !9, file: !8, line: 415, baseType: !12, size: 32, offset: 96)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !9, file: !8, line: 416, baseType: !3, size: 64, offset: 128)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !9, file: !8, line: 417, baseType: !3, size: 64, offset: 192)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !9, file: !8, line: 418, baseType: !3, size: 64, offset: 256)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !9, file: !8, line: 419, baseType: !3, size: 64, offset: 320)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !9, file: !8, line: 424, baseType: !23, size: 768, offset: 384)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 768, elements: !53)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !9, file: !8, line: 420, size: 192, elements: !25)
!25 = !{!26, !39, !45}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !24, file: !8, line: 421, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYRgbaq", file: !8, line: 396, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYRgbaq", file: !8, line: 390, size: 64, elements: !29)
!29 = !{!30, !33, !34, !35, !36}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !28, file: !8, line: 391, baseType: !31, size: 8)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !32)
!32 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !28, file: !8, line: 392, baseType: !31, size: 8, offset: 8)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !28, file: !8, line: 393, baseType: !31, size: 8, offset: 16)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !28, file: !8, line: 394, baseType: !31, size: 8, offset: 24)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !28, file: !8, line: 395, baseType: !37, size: 32, offset: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !38)
!38 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !24, file: !8, line: 422, baseType: !40, size: 64, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYSt", file: !8, line: 401, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYSt", file: !8, line: 398, size: 64, elements: !42)
!42 = !{!43, !44}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !41, file: !8, line: 399, baseType: !37, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !41, file: !8, line: 400, baseType: !37, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !24, file: !8, line: 423, baseType: !46, size: 64, offset: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYXyzf", file: !8, line: 408, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYXyzf", file: !8, line: 403, size: 64, elements: !48)
!48 = !{!49, !50, !51, !52}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !47, file: !8, line: 404, baseType: !3, size: 16, flags: DIFlagBitField, extraData: i64 0)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !47, file: !8, line: 405, baseType: !3, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !47, file: !8, line: 406, baseType: !3, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !47, file: !8, line: 407, baseType: !3, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!53 = !{!54}
!54 = !DISubrange(count: 4)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYVec", file: !8, line: 33, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftYVec", file: !8, line: 25, size: 128, align: 128, elements: !59)
!59 = !{!60, !67}
!60 = !DIDerivedType(tag: DW_TAG_member, scope: !58, file: !8, line: 26, baseType: !61, size: 128)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !58, file: !8, line: 26, size: 128, elements: !62)
!62 = !{!63, !64, !65, !66}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !61, file: !8, line: 27, baseType: !37, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !61, file: !8, line: 28, baseType: !37, size: 32, offset: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !61, file: !8, line: 29, baseType: !37, size: 32, offset: 64)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !61, file: !8, line: 30, baseType: !37, size: 32, offset: 96)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !58, file: !8, line: 32, baseType: !68, size: 128)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 128, elements: !53)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !71, line: 24, baseType: !72)
!71 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !71, line: 19, size: 128, elements: !73)
!73 = !{!74, !77, !78, !80}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !72, file: !71, line: 20, baseType: !75, size: 16)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !76)
!76 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !72, file: !71, line: 21, baseType: !75, size: 16, offset: 16)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !72, file: !71, line: 22, baseType: !79, size: 32, offset: 32)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !72, file: !71, line: 23, baseType: !81, size: 64, offset: 64)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 64, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 2)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !87, !116, !138}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 64)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBillKey", file: !89, line: 91, baseType: !90)
!89 = !DIFile(filename: "include/battle/eft_z.h", directory: "/src")
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBillKey", file: !89, line: 77, size: 640, elements: !91)
!91 = !{!92, !101, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !90, file: !89, line: 78, baseType: !93, size: 128)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !94, line: 13, baseType: !95)
!94 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !94, line: 8, size: 128, elements: !96)
!96 = !{!97, !98, !99, !100}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !95, file: !94, line: 9, baseType: !38, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !95, file: !94, line: 10, baseType: !38, size: 32, offset: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !95, file: !94, line: 11, baseType: !38, size: 32, offset: 64)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !95, file: !94, line: 12, baseType: !38, size: 32, offset: 96)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "pulseCol", scope: !90, file: !89, line: 79, baseType: !102, size: 96, offset: 128)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 3)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "pulseColAmp", scope: !90, file: !89, line: 80, baseType: !102, size: 96, offset: 224)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "pulseColTime", scope: !90, file: !89, line: 81, baseType: !37, size: 32, offset: 320)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !90, file: !89, line: 82, baseType: !37, size: 32, offset: 352)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !90, file: !89, line: 83, baseType: !37, size: 32, offset: 384)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !90, file: !89, line: 84, baseType: !37, size: 32, offset: 416)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "pulseW", scope: !90, file: !89, line: 85, baseType: !37, size: 32, offset: 448)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "pulseWAmp", scope: !90, file: !89, line: 86, baseType: !37, size: 32, offset: 480)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "pulseWTime", scope: !90, file: !89, line: 87, baseType: !37, size: 32, offset: 512)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "pulseH", scope: !90, file: !89, line: 88, baseType: !37, size: 32, offset: 544)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "pulseHAmp", scope: !90, file: !89, line: 89, baseType: !37, size: 32, offset: 576)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "pulseHTime", scope: !90, file: !89, line: 90, baseType: !37, size: 32, offset: 608)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBill", file: !89, line: 143, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBill", file: !89, line: 106, size: 2560, elements: !119)
!119 = !{!120, !167, !168, !169, !170, !171, !172, !173, !174, !175, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !205}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !118, file: !89, line: 107, baseType: !121, size: 512)
!121 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBillArg", file: !89, line: 74, baseType: !122)
!122 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBillArg", file: !89, line: 64, size: 512, elements: !123)
!123 = !{!124, !136, !137, !140, !141, !142, !143, !145, !166}
!124 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !122, file: !89, line: 65, baseType: !125, size: 128, align: 128)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZVec", file: !89, line: 33, baseType: !126)
!126 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftZVec", file: !89, line: 25, size: 128, align: 128, elements: !127)
!127 = !{!128, !129}
!128 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !126, file: !89, line: 26, baseType: !68, size: 128)
!129 = !DIDerivedType(tag: DW_TAG_member, scope: !126, file: !89, line: 27, baseType: !130, size: 128)
!130 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !126, file: !89, line: 27, size: 128, elements: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !130, file: !89, line: 28, baseType: !37, size: 32)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !130, file: !89, line: 29, baseType: !37, size: 32, offset: 32)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !130, file: !89, line: 30, baseType: !37, size: 32, offset: 64)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !130, file: !89, line: 31, baseType: !37, size: 32, offset: 96)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !122, file: !89, line: 66, baseType: !125, size: 128, align: 128, offset: 128)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !122, file: !89, line: 67, baseType: !138, size: 32, offset: 256)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !139)
!139 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !122, file: !89, line: 68, baseType: !138, size: 32, offset: 288)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !122, file: !89, line: 69, baseType: !37, size: 32, offset: 320)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !122, file: !89, line: 70, baseType: !37, size: 32, offset: 352)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !122, file: !89, line: 71, baseType: !144, size: 32, offset: 384)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !122, file: !89, line: 72, baseType: !146, size: 32, offset: 416)
!146 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !147, size: 32)
!147 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBillDef", file: !89, line: 61, baseType: !148)
!148 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBillDef", file: !89, line: 46, size: 1152, elements: !149)
!149 = !{!150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !164, !165}
!150 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !148, file: !89, line: 47, baseType: !138, size: 32)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !148, file: !89, line: 49, baseType: !31, size: 8, offset: 32)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !148, file: !89, line: 50, baseType: !31, size: 8, offset: 40)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !148, file: !89, line: 51, baseType: !31, size: 8, offset: 48)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !148, file: !89, line: 52, baseType: !31, size: 8, offset: 56)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "frameTime", scope: !148, file: !89, line: 53, baseType: !37, size: 32, offset: 64)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !148, file: !89, line: 54, baseType: !37, size: 32, offset: 96)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !148, file: !89, line: 55, baseType: !37, size: 32, offset: 128)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !148, file: !89, line: 56, baseType: !37, size: 32, offset: 160)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !148, file: !89, line: 57, baseType: !37, size: 32, offset: 192)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !148, file: !89, line: 58, baseType: !161, size: 864, offset: 224)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 864, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 108)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !148, file: !89, line: 59, baseType: !37, size: 32, offset: 1088)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "angleRange", scope: !148, file: !89, line: 60, baseType: !37, size: 32, offset: 1120)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !122, file: !89, line: 73, baseType: !144, size: 32, offset: 448)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !118, file: !89, line: 108, baseType: !88, size: 640, offset: 512)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !118, file: !89, line: 109, baseType: !93, size: 128, offset: 1152)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !118, file: !89, line: 110, baseType: !37, size: 32, offset: 1280)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !118, file: !89, line: 111, baseType: !37, size: 32, offset: 1312)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !118, file: !89, line: 112, baseType: !37, size: 32, offset: 1344)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !118, file: !89, line: 113, baseType: !37, size: 32, offset: 1376)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !118, file: !89, line: 114, baseType: !138, size: 32, offset: 1408)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !118, file: !89, line: 115, baseType: !31, size: 8, offset: 1440)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unkB5", scope: !118, file: !89, line: 116, baseType: !176, size: 16, offset: 1448)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 16, elements: !82)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !118, file: !89, line: 117, baseType: !31, size: 8, offset: 1464)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "frameCount", scope: !118, file: !89, line: 118, baseType: !138, size: 32, offset: 1472)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "du", scope: !118, file: !89, line: 119, baseType: !37, size: 32, offset: 1504)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "dv", scope: !118, file: !89, line: 120, baseType: !37, size: 32, offset: 1536)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "frameTimer", scope: !118, file: !89, line: 121, baseType: !37, size: 32, offset: 1568)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "frameTime", scope: !118, file: !89, line: 122, baseType: !37, size: 32, offset: 1600)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !118, file: !89, line: 123, baseType: !37, size: 32, offset: 1632)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !118, file: !89, line: 124, baseType: !37, size: 32, offset: 1664)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "endDelay", scope: !118, file: !89, line: 125, baseType: !37, size: 32, offset: 1696)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !118, file: !89, line: 126, baseType: !37, size: 32, offset: 1728)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "keyTimer", scope: !118, file: !89, line: 127, baseType: !37, size: 32, offset: 1760)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "keyTime", scope: !118, file: !89, line: 128, baseType: !37, size: 32, offset: 1792)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4", scope: !118, file: !89, line: 129, baseType: !37, size: 32, offset: 1824)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !118, file: !89, line: 130, baseType: !37, size: 32, offset: 1856)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !118, file: !89, line: 131, baseType: !37, size: 32, offset: 1888)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !118, file: !89, line: 132, baseType: !37, size: 32, offset: 1920)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !118, file: !89, line: 133, baseType: !37, size: 32, offset: 1952)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "pulseWTimer", scope: !118, file: !89, line: 134, baseType: !37, size: 32, offset: 1984)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "pulseHTimer", scope: !118, file: !89, line: 135, baseType: !37, size: 32, offset: 2016)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "pulseColTimer", scope: !118, file: !89, line: 136, baseType: !37, size: 32, offset: 2048)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !118, file: !89, line: 137, baseType: !37, size: 32, offset: 2080)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !118, file: !89, line: 138, baseType: !37, size: 32, offset: 2112)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInLen", scope: !118, file: !89, line: 139, baseType: !37, size: 32, offset: 2144)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutLen", scope: !118, file: !89, line: 140, baseType: !37, size: 32, offset: 2176)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk114", scope: !118, file: !89, line: 141, baseType: !202, size: 288, offset: 2208)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 288, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 36)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !118, file: !89, line: 142, baseType: !3, size: 64, offset: 2496)
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !207, size: 32)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !209, !209}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !211, size: 32)
!211 = !DISubroutineType(types: !212)
!212 = !{null, !116, !213, !138, !138}
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 32)
!215 = !DISubroutineType(types: !216)
!216 = !{null, !116}
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 32)
!218 = !DISubroutineType(types: !219)
!219 = !{null, !116, !116}
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 32)
!221 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZView", file: !89, line: 335, baseType: !222)
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZView", file: !89, line: 330, size: 4480, elements: !223)
!223 = !{!224, !228, !235, !239}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !222, file: !89, line: 331, baseType: !225, size: 2560)
!225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 2560, elements: !226)
!226 = !{!227}
!227 = !DISubrange(count: 320)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !222, file: !89, line: 332, baseType: !229, size: 512, offset: 2560)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !94, line: 27, baseType: !230)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !94, line: 25, size: 512, elements: !231)
!231 = !{!232}
!232 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !230, file: !94, line: 26, baseType: !233, size: 512)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 512, elements: !234)
!234 = !{!54, !54}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !222, file: !89, line: 333, baseType: !236, size: 1280, offset: 3072)
!236 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 1280, elements: !237)
!237 = !{!238}
!238 = !DISubrange(count: 160)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !222, file: !89, line: 334, baseType: !93, size: 128, offset: 4352)
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !242, size: 32)
!242 = !DISubroutineType(types: !243)
!243 = !{null, !244}
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZTask", file: !89, line: 41, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZTask", file: !89, line: 36, size: 480, elements: !247)
!247 = !{!248, !252, !254, !258}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !246, file: !89, line: 37, baseType: !249, size: 320)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 320, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 40)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !246, file: !89, line: 38, baseType: !253, size: 32, offset: 320)
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !246, file: !89, line: 39, baseType: !255, size: 96, offset: 352)
!255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 96, elements: !256)
!256 = !{!257}
!257 = !DISubrange(count: 12)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !246, file: !89, line: 40, baseType: !144, size: 32, offset: 448)
!259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !260, size: 32)
!260 = !DISubroutineType(types: !261)
!261 = !{!262, !213, !213, !213}
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!264 = !DISubroutineType(types: !265)
!265 = !{null, !209, !37, !37, !37, !37}
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !267, size: 32)
!267 = !DISubroutineType(types: !268)
!268 = !{null, !209, !209, !37}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 32)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftZCol", file: !89, line: 150, baseType: !271)
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftZCol", file: !89, line: 148, size: 32, elements: !272)
!272 = !{!273}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !271, file: !89, line: 149, baseType: !274, size: 32)
!274 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 32, elements: !53)
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 32)
!276 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustPart", file: !89, line: 211, baseType: !277)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustPart", file: !89, line: 185, size: 1536, elements: !278)
!278 = !{!279, !287, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315}
!279 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !277, file: !89, line: 186, baseType: !280, size: 64)
!280 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !281, line: 10, baseType: !282)
!281 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !281, line: 7, size: 64, elements: !283)
!283 = !{!284, !286}
!284 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !282, file: !281, line: 8, baseType: !285, size: 32)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !282, size: 32)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !282, file: !281, line: 9, baseType: !285, size: 32, offset: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !277, file: !89, line: 187, baseType: !288, size: 64, offset: 64)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 64, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 8)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !277, file: !89, line: 188, baseType: !93, size: 128, offset: 128)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !277, file: !89, line: 189, baseType: !93, size: 128, offset: 256)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !277, file: !89, line: 190, baseType: !93, size: 128, offset: 384)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !277, file: !89, line: 191, baseType: !93, size: 128, offset: 512)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !277, file: !89, line: 192, baseType: !93, size: 128, offset: 640)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !277, file: !89, line: 193, baseType: !93, size: 128, offset: 768)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !277, file: !89, line: 194, baseType: !93, size: 128, offset: 896)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !277, file: !89, line: 195, baseType: !93, size: 128, offset: 1024)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !277, file: !89, line: 196, baseType: !274, size: 32, offset: 1152)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !277, file: !89, line: 197, baseType: !274, size: 32, offset: 1184)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !277, file: !89, line: 198, baseType: !302, size: 16, offset: 1216)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !303)
!303 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !277, file: !89, line: 199, baseType: !302, size: 16, offset: 1232)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLen", scope: !277, file: !89, line: 200, baseType: !302, size: 16, offset: 1248)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !277, file: !89, line: 201, baseType: !302, size: 16, offset: 1264)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !277, file: !89, line: 202, baseType: !302, size: 16, offset: 1280)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "unkA2", scope: !277, file: !89, line: 203, baseType: !302, size: 16, offset: 1296)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !277, file: !89, line: 204, baseType: !37, size: 32, offset: 1312)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !277, file: !89, line: 205, baseType: !37, size: 32, offset: 1344)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !277, file: !89, line: 206, baseType: !37, size: 32, offset: 1376)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !277, file: !89, line: 207, baseType: !37, size: 32, offset: 1408)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !277, file: !89, line: 208, baseType: !37, size: 32, offset: 1440)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "growDamp", scope: !277, file: !89, line: 209, baseType: !37, size: 32, offset: 1472)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !277, file: !89, line: 210, baseType: !138, size: 32, offset: 1504)
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !317, size: 32)
!317 = !DISubroutineType(types: !318)
!318 = !{null, !209, !209, !209}
!319 = !{i32 7, !"Dwarf Version", i32 4}
!320 = !{i32 2, !"Debug Info Version", i32 3}
!321 = !{i32 1, !"wchar_size", i32 2}
!322 = !{i32 8, !"PIC Level", i32 2}
!323 = !{i32 7, !"uwtable", i32 2}
!324 = !{i32 1, !"MaxTLSAlign", i32 65536}
!325 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!326 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!327 = distinct !DISubprogram(name: "EftLine_SetTex", scope: !328, file: !328, line: 65, type: !329, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !450, keyInstructions: true)
!328 = !DIFile(filename: "port/build/gen/src/src/battle/eft_z.c", directory: "/src")
!329 = !DISubroutineType(types: !330)
!330 = !{null, !331, !449, !138, !138}
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !332, size: 64)
!332 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLineWork", file: !8, line: 519, baseType: !333)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLineWork", file: !8, line: 496, size: 2560, elements: !334)
!334 = !{!335, !401, !422, !423, !424, !425, !426, !427, !428, !429, !430, !431, !435, !436, !437, !438, !440, !441, !442, !446, !447, !448}
!335 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !333, file: !8, line: 497, baseType: !336, size: 512)
!336 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLineArg", file: !8, line: 493, baseType: !337)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLineArg", file: !8, line: 482, size: 512, elements: !338)
!338 = !{!339, !340, !341, !342, !343, !344, !345, !361, !387, !400}
!339 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !337, file: !8, line: 483, baseType: !57, size: 128, align: 128)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !337, file: !8, line: 484, baseType: !57, size: 128, align: 128, offset: 128)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !337, file: !8, line: 485, baseType: !138, size: 32, offset: 256)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !337, file: !8, line: 486, baseType: !138, size: 32, offset: 288)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !337, file: !8, line: 487, baseType: !37, size: 32, offset: 320)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !337, file: !8, line: 488, baseType: !138, size: 32, offset: 352)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !337, file: !8, line: 489, baseType: !346, size: 32, offset: 384)
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 32)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYTex16", file: !8, line: 79, baseType: !348)
!348 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYTex16", file: !8, line: 75, size: 2112, elements: !349)
!349 = !{!350, !359, !360}
!350 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !348, file: !8, line: 76, baseType: !351, size: 2048)
!351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !352, size: 2048, elements: !357)
!352 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYTex", file: !8, line: 65, baseType: !353)
!353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYTex", file: !8, line: 62, size: 128, elements: !354)
!354 = !{!355, !356}
!355 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !353, file: !8, line: 63, baseType: !3, size: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !353, file: !8, line: 64, baseType: !3, size: 64, offset: 64)
!357 = !{!358}
!358 = !DISubrange(count: 16)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !348, file: !8, line: 77, baseType: !138, size: 32, offset: 2048)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !348, file: !8, line: 78, baseType: !12, size: 32, offset: 2080)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !337, file: !8, line: 490, baseType: !362, size: 32, offset: 416)
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !363, size: 32)
!363 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLineDef", file: !8, line: 449, baseType: !364)
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLineDef", file: !8, line: 430, size: 1152, elements: !365)
!365 = !{!366, !367, !368, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!366 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !364, file: !8, line: 431, baseType: !138, size: 32)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !364, file: !8, line: 432, baseType: !31, size: 8, offset: 32)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !364, file: !8, line: 433, baseType: !369, size: 56, offset: 40)
!369 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 56, elements: !370)
!370 = !{!371}
!371 = !DISubrange(count: 7)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !364, file: !8, line: 434, baseType: !37, size: 32, offset: 96)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !364, file: !8, line: 435, baseType: !37, size: 32, offset: 128)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !364, file: !8, line: 436, baseType: !37, size: 32, offset: 160)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !364, file: !8, line: 437, baseType: !37, size: 32, offset: 192)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !364, file: !8, line: 438, baseType: !102, size: 96, offset: 224)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !364, file: !8, line: 439, baseType: !102, size: 96, offset: 320)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !364, file: !8, line: 440, baseType: !102, size: 96, offset: 416)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "b0", scope: !364, file: !8, line: 441, baseType: !102, size: 96, offset: 512)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "b1", scope: !364, file: !8, line: 442, baseType: !102, size: 96, offset: 608)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "bTime", scope: !364, file: !8, line: 443, baseType: !102, size: 96, offset: 704)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "c0", scope: !364, file: !8, line: 444, baseType: !102, size: 96, offset: 800)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "c1", scope: !364, file: !8, line: 445, baseType: !102, size: 96, offset: 896)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "cTime", scope: !364, file: !8, line: 446, baseType: !102, size: 96, offset: 992)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !364, file: !8, line: 447, baseType: !37, size: 32, offset: 1088)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !364, file: !8, line: 448, baseType: !37, size: 32, offset: 1120)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !337, file: !8, line: 491, baseType: !388, size: 32, offset: 448)
!388 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !389, size: 32)
!389 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLineDef2", file: !8, line: 458, baseType: !390)
!390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLineDef2", file: !8, line: 452, size: 1152, elements: !391)
!391 = !{!392, !394, !397, !398, !399}
!392 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !390, file: !8, line: 453, baseType: !393, size: 384, align: 128)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 384, align: 128, elements: !103)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !390, file: !8, line: 454, baseType: !395, size: 192, offset: 384)
!395 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 192, elements: !396)
!396 = !{!104, !83}
!397 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !390, file: !8, line: 455, baseType: !395, size: 192, offset: 576)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !390, file: !8, line: 456, baseType: !395, size: 192, offset: 768)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !390, file: !8, line: 457, baseType: !102, size: 96, offset: 960)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !337, file: !8, line: 492, baseType: !138, size: 32, offset: 480)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !333, file: !8, line: 498, baseType: !402, size: 640, offset: 512)
!402 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftLineCur", file: !8, line: 479, baseType: !403)
!403 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftLineCur", file: !8, line: 461, size: 640, elements: !404)
!404 = !{!405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421}
!405 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !403, file: !8, line: 462, baseType: !57, size: 128, align: 128)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !403, file: !8, line: 463, baseType: !37, size: 32, offset: 128)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !403, file: !8, line: 464, baseType: !37, size: 32, offset: 160)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "q0", scope: !403, file: !8, line: 465, baseType: !37, size: 32, offset: 192)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "du", scope: !403, file: !8, line: 466, baseType: !37, size: 32, offset: 224)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "dv", scope: !403, file: !8, line: 467, baseType: !37, size: 32, offset: 256)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "dq", scope: !403, file: !8, line: 468, baseType: !37, size: 32, offset: 288)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !403, file: !8, line: 469, baseType: !37, size: 32, offset: 320)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !403, file: !8, line: 470, baseType: !37, size: 32, offset: 352)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !403, file: !8, line: 471, baseType: !37, size: 32, offset: 384)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !403, file: !8, line: 472, baseType: !37, size: 32, offset: 416)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "b0", scope: !403, file: !8, line: 473, baseType: !37, size: 32, offset: 448)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "bRange", scope: !403, file: !8, line: 474, baseType: !37, size: 32, offset: 480)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "bTime", scope: !403, file: !8, line: 475, baseType: !37, size: 32, offset: 512)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "c0", scope: !403, file: !8, line: 476, baseType: !37, size: 32, offset: 544)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "cRange", scope: !403, file: !8, line: 477, baseType: !37, size: 32, offset: 576)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "cTime", scope: !403, file: !8, line: 478, baseType: !37, size: 32, offset: 608)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !333, file: !8, line: 499, baseType: !57, size: 128, align: 128, offset: 1152)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !333, file: !8, line: 500, baseType: !37, size: 32, offset: 1280)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !333, file: !8, line: 501, baseType: !37, size: 32, offset: 1312)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !333, file: !8, line: 502, baseType: !37, size: 32, offset: 1344)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "unkAC", scope: !333, file: !8, line: 503, baseType: !37, size: 32, offset: 1376)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !333, file: !8, line: 504, baseType: !138, size: 32, offset: 1408)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !333, file: !8, line: 505, baseType: !288, size: 64, offset: 1440)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "du", scope: !333, file: !8, line: 506, baseType: !37, size: 32, offset: 1504)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "dv", scope: !333, file: !8, line: 507, baseType: !37, size: 32, offset: 1536)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "unkC4", scope: !333, file: !8, line: 508, baseType: !432, size: 192, offset: 1568)
!432 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 192, elements: !433)
!433 = !{!434}
!434 = !DISubrange(count: 24)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !333, file: !8, line: 509, baseType: !37, size: 32, offset: 1760)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "animEnd", scope: !333, file: !8, line: 510, baseType: !37, size: 32, offset: 1792)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "animSplit", scope: !333, file: !8, line: 511, baseType: !37, size: 32, offset: 1824)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "unkE8", scope: !333, file: !8, line: 512, baseType: !439, size: 64, offset: 1856)
!439 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !82)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !333, file: !8, line: 513, baseType: !37, size: 32, offset: 1920)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !333, file: !8, line: 514, baseType: !37, size: 32, offset: 1952)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "unkF8", scope: !333, file: !8, line: 515, baseType: !443, size: 256, offset: 1984)
!443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 256, elements: !444)
!444 = !{!445}
!445 = !DISubrange(count: 32)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !333, file: !8, line: 516, baseType: !352, size: 128, offset: 2240)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "tex1", scope: !333, file: !8, line: 517, baseType: !352, size: 128, offset: 2368)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "gsTex0", scope: !333, file: !8, line: 518, baseType: !3, size: 64, offset: 2496)
!449 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 64)
!450 = !{!451, !452, !453, !454}
!451 = !DILocalVariable(name: "w", arg: 1, scope: !327, file: !328, line: 65, type: !331)
!452 = !DILocalVariable(name: "tex", arg: 2, scope: !327, file: !328, line: 65, type: !449)
!453 = !DILocalVariable(name: "a", arg: 3, scope: !327, file: !328, line: 65, type: !138)
!454 = !DILocalVariable(name: "b", arg: 4, scope: !327, file: !328, line: 65, type: !138)
!455 = !DILocation(line: 0, scope: !327)
!456 = !DILocation(line: 66, column: 8, scope: !327)
!457 = !DILocation(line: 66, column: 15, scope: !327)
!458 = !DILocation(line: 66, column: 15, scope: !327, atomGroup: 1, atomRank: 1)
!459 = !DILocation(line: 67, column: 8, scope: !327)
!460 = !DILocation(line: 67, column: 15, scope: !327)
!461 = !DILocation(line: 67, column: 15, scope: !327, atomGroup: 2, atomRank: 1)
!462 = !DILocation(line: 68, column: 12, scope: !327)
!463 = !DILocation(line: 68, column: 19, scope: !327, atomGroup: 3, atomRank: 1)
!464 = !DILocation(line: 69, column: 1, scope: !327, atomGroup: 4, atomRank: 1)
!465 = distinct !DISubprogram(name: "EftLine_LoadTex", scope: !328, file: !328, line: 72, type: !466, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !469, keyInstructions: true)
!466 = !DISubroutineType(types: !467)
!467 = !{null, !331, !468}
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !336, size: 64)
!469 = !{!470, !471}
!470 = !DILocalVariable(name: "w", arg: 1, scope: !465, file: !328, line: 72, type: !331)
!471 = !DILocalVariable(name: "arg", arg: 2, scope: !465, file: !328, line: 72, type: !468)
!472 = !DILocation(line: 0, scope: !465)
!473 = !DILocation(line: 73, column: 16, scope: !474)
!474 = distinct !DILexicalBlock(scope: !465, file: !328, line: 73, column: 9)
!475 = !DILocation(line: 73, column: 21, scope: !474)
!476 = !DILocation(line: 73, column: 41, scope: !474)
!477 = !DILocation(line: 73, column: 33, scope: !474)
!478 = !DILocation(line: 73, column: 28, scope: !474)
!479 = !DILocation(line: 73, column: 28, scope: !474, atomGroup: 1, atomRank: 2)
!480 = !DILocation(line: 0, scope: !474)
!481 = !DILocation(line: 73, column: 9, scope: !474, atomGroup: 1, atomRank: 1)
!482 = !DILocation(line: 74, column: 42, scope: !483)
!483 = distinct !DILexicalBlock(scope: !474, file: !328, line: 73, column: 51)
!484 = !DILocation(line: 74, column: 21, scope: !483, atomGroup: 2, atomRank: 2)
!485 = !DILocation(line: 74, column: 19, scope: !483, atomGroup: 2, atomRank: 1)
!486 = !DILocation(line: 75, column: 47, scope: !483)
!487 = !DILocation(line: 75, column: 27, scope: !483)
!488 = !DILocation(line: 75, column: 53, scope: !483)
!489 = !DILocation(line: 75, column: 19, scope: !483)
!490 = !DILocation(line: 75, column: 19, scope: !483, atomGroup: 3, atomRank: 2)
!491 = !DILocation(line: 75, column: 19, scope: !483, atomGroup: 3, atomRank: 1)
!492 = !DILocation(line: 76, column: 14, scope: !483)
!493 = !DILocation(line: 76, column: 26, scope: !483)
!494 = !DILocation(line: 76, column: 9, scope: !483)
!495 = !DILocation(line: 76, column: 39, scope: !483, atomGroup: 4, atomRank: 1)
!496 = !DILocation(line: 77, column: 39, scope: !483)
!497 = !DILocation(line: 77, column: 31, scope: !483)
!498 = !DILocation(line: 77, column: 14, scope: !483)
!499 = !DILocation(line: 77, column: 19, scope: !483)
!500 = !DILocation(line: 77, column: 26, scope: !483)
!501 = !DILocation(line: 77, column: 26, scope: !483, atomGroup: 5, atomRank: 2)
!502 = !DILocation(line: 77, column: 26, scope: !483, atomGroup: 5, atomRank: 1)
!503 = !DILocation(line: 78, column: 5, scope: !483)
!504 = !DILocation(line: 79, column: 21, scope: !505)
!505 = distinct !DILexicalBlock(scope: !474, file: !328, line: 78, column: 12)
!506 = !DILocation(line: 79, column: 46, scope: !505, atomGroup: 6, atomRank: 2)
!507 = !DILocation(line: 79, column: 19, scope: !505, atomGroup: 6, atomRank: 1)
!508 = !DILocation(line: 81, column: 1, scope: !465, atomGroup: 7, atomRank: 1)
!509 = !DISubprogram(name: "EftVram_AddImage", scope: !328, file: !328, line: 50, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DISubroutineType(types: !511)
!511 = !{!3, !512, !138, !138}
!512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !352, size: 64)
!513 = !DISubprogram(name: "EftVram_AddClut", scope: !328, file: !328, line: 51, type: !514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!514 = !DISubroutineType(types: !515)
!515 = !{!3, !512}
!516 = distinct !DISubprogram(name: "EftLine_SetKey", scope: !328, file: !328, line: 84, type: !517, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !520, keyInstructions: true)
!517 = !DISubroutineType(types: !518)
!518 = !{null, !519, !468, !138}
!519 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !402, size: 64)
!520 = !{!521, !522, !523, !524, !525, !526, !527, !528, !529}
!521 = !DILocalVariable(name: "out", arg: 1, scope: !516, file: !328, line: 84, type: !519)
!522 = !DILocalVariable(name: "arg", arg: 2, scope: !516, file: !328, line: 84, type: !468)
!523 = !DILocalVariable(name: "key", arg: 3, scope: !516, file: !328, line: 84, type: !138)
!524 = !DILocalVariable(name: "a", scope: !516, file: !328, line: 85, type: !57)
!525 = !DILocalVariable(name: "b", scope: !516, file: !328, line: 86, type: !57)
!526 = !DILocalVariable(name: "c", scope: !516, file: !328, line: 87, type: !57)
!527 = !DILocalVariable(name: "def", scope: !516, file: !328, line: 88, type: !362)
!528 = !DILocalVariable(name: "def2", scope: !516, file: !328, line: 89, type: !388)
!529 = !DILocalVariable(name: "i", scope: !516, file: !328, line: 90, type: !138)
!530 = !DILocation(line: 0, scope: !516)
!531 = !DILocation(line: 88, column: 44, scope: !516)
!532 = !DILocation(line: 88, column: 44, scope: !516, atomGroup: 1, atomRank: 2)
!533 = !DILocation(line: 89, column: 46, scope: !516)
!534 = !DILocation(line: 89, column: 46, scope: !516, atomGroup: 2, atomRank: 2)
!535 = !DILocation(line: 92, column: 29, scope: !516)
!536 = !DILocation(line: 92, column: 28, scope: !516)
!537 = !DILocation(line: 92, column: 5, scope: !516)
!538 = !DILocation(line: 94, column: 18, scope: !539, atomGroup: 6, atomRank: 2)
!539 = distinct !DILexicalBlock(scope: !540, file: !328, line: 93, column: 29)
!540 = distinct !DILexicalBlock(scope: !516, file: !328, line: 93, column: 5)
!541 = !DILocation(line: 95, column: 18, scope: !539, atomGroup: 7, atomRank: 2)
!542 = !DILocation(line: 96, column: 18, scope: !539, atomGroup: 8, atomRank: 2)
!543 = !DILocation(line: 94, column: 18, scope: !539)
!544 = !DILocation(line: 94, column: 18, scope: !539, atomGroup: 111, atomRank: 2)
!545 = !DILocation(line: 95, column: 18, scope: !539)
!546 = !DILocation(line: 95, column: 18, scope: !539, atomGroup: 112, atomRank: 2)
!547 = !DILocation(line: 96, column: 18, scope: !539)
!548 = !DILocation(line: 96, column: 18, scope: !539, atomGroup: 113, atomRank: 2)
!549 = !DILocation(line: 98, column: 10, scope: !516)
!550 = !DILocation(line: 98, column: 13, scope: !516, atomGroup: 11, atomRank: 1)
!551 = !DILocation(line: 99, column: 22, scope: !516, atomGroup: 12, atomRank: 2)
!552 = !DILocation(line: 99, column: 10, scope: !516)
!553 = !DILocation(line: 99, column: 13, scope: !516, atomGroup: 12, atomRank: 1)
!554 = !DILocation(line: 100, column: 10, scope: !516)
!555 = !DILocation(line: 100, column: 13, scope: !516, atomGroup: 13, atomRank: 1)
!556 = !DILocation(line: 101, column: 10, scope: !516)
!557 = !DILocation(line: 101, column: 13, scope: !516, atomGroup: 14, atomRank: 1)
!558 = !DILocation(line: 102, column: 22, scope: !516, atomGroup: 15, atomRank: 2)
!559 = !DILocation(line: 102, column: 10, scope: !516)
!560 = !DILocation(line: 102, column: 13, scope: !516, atomGroup: 15, atomRank: 1)
!561 = !DILocation(line: 103, column: 22, scope: !516, atomGroup: 16, atomRank: 2)
!562 = !DILocation(line: 103, column: 10, scope: !516)
!563 = !DILocation(line: 103, column: 13, scope: !516, atomGroup: 16, atomRank: 1)
!564 = !DILocation(line: 104, column: 25, scope: !516)
!565 = !DILocation(line: 104, column: 19, scope: !516)
!566 = !DILocation(line: 104, column: 37, scope: !516, atomGroup: 17, atomRank: 2)
!567 = !DILocation(line: 104, column: 10, scope: !516)
!568 = !DILocation(line: 104, column: 17, scope: !516, atomGroup: 17, atomRank: 1)
!569 = !DILocation(line: 105, column: 22, scope: !516)
!570 = !DILocation(line: 105, column: 17, scope: !516)
!571 = !DILocation(line: 105, column: 32, scope: !516, atomGroup: 18, atomRank: 2)
!572 = !DILocation(line: 105, column: 10, scope: !516)
!573 = !DILocation(line: 105, column: 15, scope: !516, atomGroup: 18, atomRank: 1)
!574 = !DILocation(line: 106, column: 23, scope: !516)
!575 = !DILocation(line: 106, column: 18, scope: !516)
!576 = !DILocation(line: 106, column: 18, scope: !516, atomGroup: 19, atomRank: 2)
!577 = !DILocation(line: 106, column: 10, scope: !516)
!578 = !DILocation(line: 106, column: 16, scope: !516, atomGroup: 19, atomRank: 1)
!579 = !DILocation(line: 107, column: 24, scope: !516)
!580 = !DILocation(line: 107, column: 19, scope: !516)
!581 = !DILocation(line: 107, column: 19, scope: !516, atomGroup: 20, atomRank: 2)
!582 = !DILocation(line: 107, column: 10, scope: !516)
!583 = !DILocation(line: 107, column: 17, scope: !516, atomGroup: 20, atomRank: 1)
!584 = !DILocation(line: 108, column: 19, scope: !516)
!585 = !DILocation(line: 108, column: 14, scope: !516)
!586 = !DILocation(line: 108, column: 14, scope: !516, atomGroup: 21, atomRank: 2)
!587 = !DILocation(line: 109, column: 19, scope: !516)
!588 = !DILocation(line: 109, column: 14, scope: !516)
!589 = !DILocation(line: 109, column: 14, scope: !516, atomGroup: 22, atomRank: 2)
!590 = !DILocation(line: 110, column: 10, scope: !516)
!591 = !DILocation(line: 110, column: 13, scope: !516, atomGroup: 23, atomRank: 1)
!592 = !DILocation(line: 111, column: 26, scope: !516, atomGroup: 24, atomRank: 2)
!593 = !DILocation(line: 111, column: 10, scope: !516)
!594 = !DILocation(line: 111, column: 17, scope: !516, atomGroup: 24, atomRank: 1)
!595 = !DILocation(line: 112, column: 23, scope: !516)
!596 = !DILocation(line: 112, column: 18, scope: !516)
!597 = !DILocation(line: 112, column: 34, scope: !516, atomGroup: 25, atomRank: 2)
!598 = !DILocation(line: 112, column: 10, scope: !516)
!599 = !DILocation(line: 112, column: 16, scope: !516, atomGroup: 25, atomRank: 1)
!600 = !DILocation(line: 113, column: 19, scope: !516)
!601 = !DILocation(line: 113, column: 14, scope: !516)
!602 = !DILocation(line: 113, column: 14, scope: !516, atomGroup: 26, atomRank: 2)
!603 = !DILocation(line: 114, column: 19, scope: !516)
!604 = !DILocation(line: 114, column: 14, scope: !516)
!605 = !DILocation(line: 114, column: 14, scope: !516, atomGroup: 27, atomRank: 2)
!606 = !DILocation(line: 115, column: 10, scope: !516)
!607 = !DILocation(line: 115, column: 13, scope: !516, atomGroup: 28, atomRank: 1)
!608 = !DILocation(line: 116, column: 26, scope: !516, atomGroup: 29, atomRank: 2)
!609 = !DILocation(line: 116, column: 10, scope: !516)
!610 = !DILocation(line: 116, column: 17, scope: !516, atomGroup: 29, atomRank: 1)
!611 = !DILocation(line: 117, column: 23, scope: !516)
!612 = !DILocation(line: 117, column: 18, scope: !516)
!613 = !DILocation(line: 117, column: 34, scope: !516, atomGroup: 30, atomRank: 2)
!614 = !DILocation(line: 117, column: 10, scope: !516)
!615 = !DILocation(line: 117, column: 16, scope: !516, atomGroup: 30, atomRank: 1)
!616 = !DILocation(line: 118, column: 1, scope: !516, atomGroup: 31, atomRank: 1)
!617 = !DISubprogram(name: "Vec4_Copy", scope: !328, file: !328, line: 21, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!618 = !DISubroutineType(types: !619)
!619 = !{null, !620, !620}
!620 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!621 = distinct !DISubprogram(name: "EftLine_Animate", scope: !328, file: !328, line: 121, type: !622, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !624, keyInstructions: true)
!622 = !DISubroutineType(types: !623)
!623 = !{null, !331}
!624 = !{!625, !626, !627, !628, !629, !630, !632, !633, !634, !635, !636, !637}
!625 = !DILocalVariable(name: "w", arg: 1, scope: !621, file: !328, line: 121, type: !331)
!626 = !DILocalVariable(name: "d", scope: !621, file: !328, line: 122, type: !57)
!627 = !DILocalVariable(name: "a", scope: !621, file: !328, line: 123, type: !57)
!628 = !DILocalVariable(name: "b", scope: !621, file: !328, line: 124, type: !57)
!629 = !DILocalVariable(name: "c", scope: !621, file: !328, line: 125, type: !57)
!630 = !DILocalVariable(name: "out", scope: !621, file: !328, line: 126, type: !631)
!631 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !402, size: 32)
!632 = !DILocalVariable(name: "def", scope: !621, file: !328, line: 127, type: !362)
!633 = !DILocalVariable(name: "def2", scope: !621, file: !328, line: 128, type: !388)
!634 = !DILocalVariable(name: "t", scope: !621, file: !328, line: 129, type: !37)
!635 = !DILocalVariable(name: "k0", scope: !621, file: !328, line: 130, type: !138)
!636 = !DILocalVariable(name: "k1", scope: !621, file: !328, line: 131, type: !138)
!637 = !DILocalVariable(name: "i", scope: !621, file: !328, line: 132, type: !138)
!638 = distinct !DIAssignID()
!639 = !DILocation(line: 0, scope: !621)
!640 = !DILocation(line: 122, column: 5, scope: !621)
!641 = !DILocation(line: 127, column: 46, scope: !621)
!642 = !DILocation(line: 127, column: 46, scope: !621, atomGroup: 2, atomRank: 2)
!643 = !DILocation(line: 128, column: 48, scope: !621)
!644 = !DILocation(line: 128, column: 48, scope: !621, atomGroup: 3, atomRank: 2)
!645 = !DILocation(line: 134, column: 12, scope: !646)
!646 = distinct !DILexicalBlock(scope: !621, file: !328, line: 134, column: 9)
!647 = !DILocation(line: 134, column: 22, scope: !646)
!648 = !DILocation(line: 134, column: 17, scope: !646, atomGroup: 4, atomRank: 2)
!649 = !DILocation(line: 134, column: 17, scope: !646, atomGroup: 4, atomRank: 1)
!650 = !DILocation(line: 135, column: 21, scope: !651, atomGroup: 5, atomRank: 2)
!651 = distinct !DILexicalBlock(scope: !646, file: !328, line: 134, column: 33)
!652 = !DILocation(line: 138, column: 5, scope: !651)
!653 = !DILocation(line: 139, column: 21, scope: !654, atomGroup: 8, atomRank: 2)
!654 = distinct !DILexicalBlock(scope: !646, file: !328, line: 138, column: 12)
!655 = !DILocation(line: 142, column: 17, scope: !654)
!656 = !DILocation(line: 142, column: 25, scope: !654)
!657 = !DILocation(line: 142, column: 11, scope: !654, atomGroup: 11, atomRank: 2)
!658 = !DILocation(line: 0, scope: !646)
!659 = !DILocation(line: 126, column: 43, scope: !621, atomGroup: 1, atomRank: 3)
!660 = !DILocation(line: 126, column: 39, scope: !621, atomGroup: 1, atomRank: 2)
!661 = !DILocation(line: 144, column: 19, scope: !621)
!662 = !DILocation(line: 144, column: 18, scope: !621)
!663 = !DILocation(line: 144, column: 37, scope: !621)
!664 = !DILocation(line: 144, column: 36, scope: !621)
!665 = !DILocation(line: 144, column: 5, scope: !621)
!666 = !DILocation(line: 145, column: 23, scope: !621)
!667 = !DILocation(line: 145, column: 46, scope: !621)
!668 = !DILocation(line: 145, column: 53, scope: !621)
!669 = !DILocation(line: 145, column: 44, scope: !621, atomGroup: 12, atomRank: 2)
!670 = !DILocation(line: 145, column: 21, scope: !621, atomGroup: 12, atomRank: 1)
!671 = !DILocation(line: 146, column: 23, scope: !621)
!672 = !DILocation(line: 146, column: 46, scope: !621)
!673 = !DILocation(line: 146, column: 53, scope: !621)
!674 = !DILocation(line: 146, column: 44, scope: !621, atomGroup: 13, atomRank: 2)
!675 = !DILocation(line: 146, column: 5, scope: !621)
!676 = !DILocation(line: 146, column: 21, scope: !621, atomGroup: 13, atomRank: 1)
!677 = !DILocation(line: 147, column: 23, scope: !621)
!678 = !DILocation(line: 147, column: 46, scope: !621)
!679 = !DILocation(line: 147, column: 53, scope: !621)
!680 = !DILocation(line: 147, column: 44, scope: !621, atomGroup: 14, atomRank: 2)
!681 = !DILocation(line: 147, column: 5, scope: !621)
!682 = !DILocation(line: 147, column: 21, scope: !621, atomGroup: 14, atomRank: 1)
!683 = !DILocation(line: 148, column: 23, scope: !621)
!684 = !DILocation(line: 148, column: 46, scope: !621)
!685 = !DILocation(line: 148, column: 53, scope: !621)
!686 = !DILocation(line: 148, column: 44, scope: !621, atomGroup: 15, atomRank: 2)
!687 = !DILocation(line: 148, column: 5, scope: !621)
!688 = !DILocation(line: 148, column: 21, scope: !621, atomGroup: 15, atomRank: 1)
!689 = !DILocation(line: 150, column: 15, scope: !690)
!690 = distinct !DILexicalBlock(scope: !691, file: !328, line: 149, column: 29)
!691 = distinct !DILexicalBlock(scope: !621, file: !328, line: 149, column: 5)
!692 = !DILocation(line: 150, column: 32, scope: !690)
!693 = !DILocation(line: 150, column: 30, scope: !690, atomGroup: 19, atomRank: 2)
!694 = distinct !DIAssignID()
!695 = !DILocation(line: 151, column: 15, scope: !690)
!696 = !DILocation(line: 151, column: 32, scope: !690)
!697 = !DILocation(line: 151, column: 30, scope: !690, atomGroup: 20, atomRank: 2)
!698 = distinct !DIAssignID()
!699 = !DILocation(line: 152, column: 15, scope: !690)
!700 = !DILocation(line: 152, column: 32, scope: !690)
!701 = !DILocation(line: 152, column: 30, scope: !690, atomGroup: 21, atomRank: 2)
!702 = distinct !DIAssignID()
!703 = !DILocation(line: 153, column: 39, scope: !690)
!704 = !DILocation(line: 153, column: 33, scope: !690, atomGroup: 22, atomRank: 2)
!705 = !DILocation(line: 154, column: 39, scope: !690)
!706 = !DILocation(line: 154, column: 33, scope: !690, atomGroup: 23, atomRank: 2)
!707 = !DILocation(line: 155, column: 39, scope: !690)
!708 = !DILocation(line: 155, column: 33, scope: !690, atomGroup: 24, atomRank: 2)
!709 = !DILocation(line: 150, column: 30, scope: !690, atomGroup: 119, atomRank: 2)
!710 = !DILocation(line: 151, column: 30, scope: !690, atomGroup: 120, atomRank: 2)
!711 = !DILocation(line: 152, column: 30, scope: !690, atomGroup: 121, atomRank: 2)
!712 = !DILocation(line: 153, column: 33, scope: !690, atomGroup: 122, atomRank: 2)
!713 = !DILocation(line: 154, column: 33, scope: !690, atomGroup: 123, atomRank: 2)
!714 = !DILocation(line: 155, column: 33, scope: !690, atomGroup: 124, atomRank: 2)
!715 = !DILocation(line: 157, column: 10, scope: !621)
!716 = !DILocation(line: 157, column: 13, scope: !621, atomGroup: 27, atomRank: 1)
!717 = !DILocation(line: 158, column: 22, scope: !621, atomGroup: 28, atomRank: 2)
!718 = !DILocation(line: 158, column: 10, scope: !621)
!719 = !DILocation(line: 158, column: 13, scope: !621, atomGroup: 28, atomRank: 1)
!720 = !DILocation(line: 159, column: 10, scope: !621)
!721 = !DILocation(line: 159, column: 13, scope: !621, atomGroup: 29, atomRank: 1)
!722 = !DILocation(line: 160, column: 10, scope: !621)
!723 = !DILocation(line: 160, column: 13, scope: !621, atomGroup: 30, atomRank: 1)
!724 = !DILocation(line: 161, column: 22, scope: !621, atomGroup: 31, atomRank: 2)
!725 = !DILocation(line: 161, column: 10, scope: !621)
!726 = !DILocation(line: 161, column: 13, scope: !621, atomGroup: 31, atomRank: 1)
!727 = !DILocation(line: 162, column: 22, scope: !621, atomGroup: 32, atomRank: 2)
!728 = !DILocation(line: 162, column: 10, scope: !621)
!729 = !DILocation(line: 162, column: 13, scope: !621, atomGroup: 32, atomRank: 1)
!730 = !DILocation(line: 163, column: 17, scope: !621)
!731 = !DILocation(line: 163, column: 11, scope: !621)
!732 = !DILocation(line: 163, column: 30, scope: !621)
!733 = !DILocation(line: 163, column: 28, scope: !621, atomGroup: 33, atomRank: 2)
!734 = distinct !DIAssignID()
!735 = !DILocation(line: 164, column: 43, scope: !621)
!736 = !DILocation(line: 164, column: 37, scope: !621)
!737 = !DILocation(line: 164, column: 48, scope: !621, atomGroup: 34, atomRank: 2)
!738 = !DILocation(line: 164, column: 10, scope: !621)
!739 = !DILocation(line: 164, column: 17, scope: !621, atomGroup: 34, atomRank: 1)
!740 = !DILocation(line: 165, column: 16, scope: !621)
!741 = !DILocation(line: 165, column: 11, scope: !621)
!742 = !DILocation(line: 165, column: 27, scope: !621)
!743 = !DILocation(line: 165, column: 25, scope: !621, atomGroup: 35, atomRank: 2)
!744 = distinct !DIAssignID()
!745 = !DILocation(line: 166, column: 38, scope: !621)
!746 = !DILocation(line: 166, column: 32, scope: !621)
!747 = !DILocation(line: 166, column: 43, scope: !621, atomGroup: 36, atomRank: 2)
!748 = !DILocation(line: 166, column: 10, scope: !621)
!749 = !DILocation(line: 166, column: 15, scope: !621, atomGroup: 36, atomRank: 1)
!750 = !DILocation(line: 167, column: 16, scope: !621)
!751 = !DILocation(line: 167, column: 11, scope: !621)
!752 = !DILocation(line: 167, column: 28, scope: !621)
!753 = !DILocation(line: 167, column: 26, scope: !621, atomGroup: 37, atomRank: 2)
!754 = distinct !DIAssignID()
!755 = !DILocation(line: 168, column: 16, scope: !621)
!756 = !DILocation(line: 168, column: 11, scope: !621)
!757 = !DILocation(line: 168, column: 29, scope: !621)
!758 = !DILocation(line: 168, column: 27, scope: !621, atomGroup: 38, atomRank: 2)
!759 = distinct !DIAssignID()
!760 = !DILocation(line: 169, column: 39, scope: !621)
!761 = !DILocation(line: 169, column: 33, scope: !621, atomGroup: 39, atomRank: 2)
!762 = !DILocation(line: 169, column: 10, scope: !621)
!763 = !DILocation(line: 169, column: 16, scope: !621, atomGroup: 39, atomRank: 1)
!764 = !DILocation(line: 170, column: 19, scope: !621)
!765 = !DILocation(line: 170, column: 41, scope: !621)
!766 = !DILocation(line: 170, column: 35, scope: !621, atomGroup: 40, atomRank: 2)
!767 = !DILocation(line: 170, column: 10, scope: !621)
!768 = !DILocation(line: 170, column: 17, scope: !621, atomGroup: 40, atomRank: 1)
!769 = !DILocation(line: 171, column: 16, scope: !621)
!770 = !DILocation(line: 171, column: 11, scope: !621)
!771 = !DILocation(line: 171, column: 25, scope: !621)
!772 = !DILocation(line: 171, column: 23, scope: !621, atomGroup: 41, atomRank: 2)
!773 = distinct !DIAssignID()
!774 = !DILocation(line: 172, column: 16, scope: !621)
!775 = !DILocation(line: 172, column: 11, scope: !621)
!776 = !DILocation(line: 172, column: 25, scope: !621)
!777 = !DILocation(line: 172, column: 23, scope: !621, atomGroup: 42, atomRank: 2)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 173, column: 16, scope: !621)
!780 = !DILocation(line: 173, column: 11, scope: !621)
!781 = !DILocation(line: 173, column: 28, scope: !621)
!782 = !DILocation(line: 173, column: 26, scope: !621, atomGroup: 43, atomRank: 2)
!783 = distinct !DIAssignID()
!784 = !DILocation(line: 174, column: 32, scope: !621)
!785 = !DILocation(line: 174, column: 26, scope: !621, atomGroup: 44, atomRank: 2)
!786 = !DILocation(line: 175, column: 32, scope: !621)
!787 = !DILocation(line: 175, column: 26, scope: !621, atomGroup: 45, atomRank: 2)
!788 = !DILocation(line: 176, column: 10, scope: !621)
!789 = !DILocation(line: 176, column: 13, scope: !621, atomGroup: 46, atomRank: 1)
!790 = !DILocation(line: 177, column: 26, scope: !621, atomGroup: 47, atomRank: 2)
!791 = !DILocation(line: 177, column: 10, scope: !621)
!792 = !DILocation(line: 177, column: 17, scope: !621, atomGroup: 47, atomRank: 1)
!793 = !DILocation(line: 178, column: 19, scope: !621)
!794 = !DILocation(line: 178, column: 40, scope: !621)
!795 = !DILocation(line: 178, column: 34, scope: !621)
!796 = !DILocation(line: 178, column: 45, scope: !621, atomGroup: 48, atomRank: 2)
!797 = !DILocation(line: 178, column: 10, scope: !621)
!798 = !DILocation(line: 178, column: 16, scope: !621, atomGroup: 48, atomRank: 1)
!799 = !DILocation(line: 179, column: 16, scope: !621)
!800 = !DILocation(line: 179, column: 11, scope: !621)
!801 = !DILocation(line: 179, column: 25, scope: !621)
!802 = !DILocation(line: 179, column: 23, scope: !621, atomGroup: 49, atomRank: 2)
!803 = distinct !DIAssignID()
!804 = !DILocation(line: 180, column: 16, scope: !621)
!805 = !DILocation(line: 180, column: 11, scope: !621)
!806 = !DILocation(line: 180, column: 25, scope: !621)
!807 = !DILocation(line: 180, column: 23, scope: !621, atomGroup: 50, atomRank: 2)
!808 = distinct !DIAssignID()
!809 = !DILocation(line: 181, column: 16, scope: !621)
!810 = !DILocation(line: 181, column: 11, scope: !621)
!811 = !DILocation(line: 181, column: 28, scope: !621)
!812 = !DILocation(line: 181, column: 26, scope: !621, atomGroup: 51, atomRank: 2)
!813 = distinct !DIAssignID()
!814 = !DILocation(line: 182, column: 32, scope: !621)
!815 = !DILocation(line: 182, column: 26, scope: !621, atomGroup: 52, atomRank: 2)
!816 = !DILocation(line: 183, column: 32, scope: !621)
!817 = !DILocation(line: 183, column: 26, scope: !621, atomGroup: 53, atomRank: 2)
!818 = !DILocation(line: 184, column: 10, scope: !621)
!819 = !DILocation(line: 184, column: 13, scope: !621, atomGroup: 54, atomRank: 1)
!820 = !DILocation(line: 185, column: 26, scope: !621, atomGroup: 55, atomRank: 2)
!821 = !DILocation(line: 185, column: 10, scope: !621)
!822 = !DILocation(line: 185, column: 17, scope: !621, atomGroup: 55, atomRank: 1)
!823 = !DILocation(line: 186, column: 19, scope: !621)
!824 = !DILocation(line: 186, column: 40, scope: !621)
!825 = !DILocation(line: 186, column: 34, scope: !621)
!826 = !DILocation(line: 186, column: 45, scope: !621, atomGroup: 56, atomRank: 2)
!827 = !DILocation(line: 186, column: 10, scope: !621)
!828 = !DILocation(line: 186, column: 16, scope: !621, atomGroup: 56, atomRank: 1)
!829 = !DILocation(line: 187, column: 1, scope: !621)
!830 = !DILocation(line: 187, column: 1, scope: !621, atomGroup: 57, atomRank: 1)
!831 = !DISubprogram(name: "Vec4_Sub", scope: !328, file: !328, line: 22, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = !DISubroutineType(types: !833)
!833 = !{null, !620, !620, !620}
!834 = distinct !DISubprogram(name: "EftLine_DrawSprite", scope: !328, file: !328, line: 200, type: !835, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !847, keyInstructions: true)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !837}
!837 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !838, size: 64)
!838 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYTask", file: !8, line: 86, baseType: !839)
!839 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYTask", file: !8, line: 82, size: 480, elements: !840)
!840 = !{!841, !845, !846}
!841 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !839, file: !8, line: 83, baseType: !842, size: 416)
!842 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 416, elements: !843)
!843 = !{!844}
!844 = !DISubrange(count: 52)
!845 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !839, file: !8, line: 84, baseType: !144, size: 32, offset: 416)
!846 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !839, file: !8, line: 85, baseType: !144, size: 32, offset: 448)
!847 = !{!848, !849, !851, !860, !861, !862, !863, !864, !865, !874, !882, !883, !885, !886, !893, !894, !895, !896}
!848 = !DILocalVariable(name: "task", arg: 1, scope: !834, file: !328, line: 200, type: !837)
!849 = !DILocalVariable(name: "p", scope: !834, file: !328, line: 201, type: !850)
!850 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 512, align: 128, elements: !53)
!851 = !DILocalVariable(name: "st", scope: !834, file: !328, line: 202, type: !852)
!852 = !DICompositeType(tag: DW_TAG_array_type, baseType: !853, size: 512, elements: !53)
!853 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYVecU", file: !8, line: 52, baseType: !854)
!854 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYVecU", file: !8, line: 50, size: 128, elements: !855)
!855 = !{!856, !857, !858, !859}
!856 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !854, file: !8, line: 51, baseType: !37, size: 32)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !854, file: !8, line: 51, baseType: !37, size: 32, offset: 32)
!858 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !854, file: !8, line: 51, baseType: !37, size: 32, offset: 64)
!859 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !854, file: !8, line: 51, baseType: !37, size: 32, offset: 96)
!860 = !DILocalVariable(name: "stq", scope: !834, file: !328, line: 203, type: !850)
!861 = !DILocalVariable(name: "cam", scope: !834, file: !328, line: 204, type: !57)
!862 = !DILocalVariable(name: "side", scope: !834, file: !328, line: 205, type: !57)
!863 = !DILocalVariable(name: "ofs", scope: !834, file: !328, line: 206, type: !57)
!864 = !DILocalVariable(name: "len", scope: !834, file: !328, line: 207, type: !57)
!865 = !DILocalVariable(name: "scr", scope: !834, file: !328, line: 208, type: !866)
!866 = !DICompositeType(tag: DW_TAG_array_type, baseType: !867, size: 512, elements: !53)
!867 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYScr", file: !8, line: 380, baseType: !868)
!868 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYScr", file: !8, line: 375, size: 128, elements: !869)
!869 = !{!870, !871, !872, !873}
!870 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !868, file: !8, line: 376, baseType: !138, size: 32)
!871 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !868, file: !8, line: 377, baseType: !138, size: 32, offset: 32)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !868, file: !8, line: 378, baseType: !138, size: 32, offset: 64)
!873 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !868, file: !8, line: 379, baseType: !138, size: 32, offset: 96)
!874 = !DILocalVariable(name: "col", scope: !834, file: !328, line: 209, type: !875)
!875 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYCol", file: !8, line: 388, baseType: !876)
!876 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYCol", file: !8, line: 383, size: 128, elements: !877)
!877 = !{!878, !879, !880, !881}
!878 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !876, file: !8, line: 384, baseType: !138, size: 32)
!879 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !876, file: !8, line: 385, baseType: !138, size: 32, offset: 32)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !876, file: !8, line: 386, baseType: !138, size: 32, offset: 64)
!881 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !876, file: !8, line: 387, baseType: !138, size: 32, offset: 96)
!882 = !DILocalVariable(name: "def", scope: !834, file: !328, line: 210, type: !362)
!883 = !DILocalVariable(name: "w", scope: !834, file: !328, line: 211, type: !884)
!884 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !332, size: 32)
!885 = !DILocalVariable(name: "pk", scope: !834, file: !328, line: 212, type: !6)
!886 = !DILocalVariable(name: "e", scope: !834, file: !328, line: 213, type: !887)
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !888, size: 32)
!888 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !71, line: 30, baseType: !889)
!889 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !71, line: 27, size: 64, elements: !890)
!890 = !{!891, !892}
!891 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !889, file: !71, line: 28, baseType: !69, size: 32)
!892 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !889, file: !71, line: 29, baseType: !69, size: 32, offset: 32)
!893 = !DILocalVariable(name: "i", scope: !834, file: !328, line: 214, type: !138)
!894 = !DILocalVariable(name: "z", scope: !834, file: !328, line: 215, type: !138)
!895 = !DILocalVariable(name: "layer", scope: !834, file: !328, line: 216, type: !138)
!896 = !DILocalVariable(name: "rhw", scope: !897, file: !328, line: 251, type: !37)
!897 = distinct !DILexicalBlock(scope: !898, file: !328, line: 250, column: 37)
!898 = distinct !DILexicalBlock(scope: !899, file: !328, line: 250, column: 13)
!899 = distinct !DILexicalBlock(scope: !900, file: !328, line: 232, column: 22)
!900 = distinct !DILexicalBlock(scope: !901, file: !328, line: 232, column: 13)
!901 = distinct !DILexicalBlock(scope: !902, file: !328, line: 229, column: 42)
!902 = distinct !DILexicalBlock(scope: !834, file: !328, line: 229, column: 9)
!903 = distinct !DIAssignID()
!904 = !DILocation(line: 0, scope: !834)
!905 = distinct !DIAssignID()
!906 = distinct !DIAssignID()
!907 = distinct !DIAssignID()
!908 = distinct !DIAssignID()
!909 = distinct !DIAssignID()
!910 = distinct !DIAssignID()
!911 = distinct !DIAssignID()
!912 = distinct !DIAssignID()
!913 = !DILocation(line: 201, column: 5, scope: !834)
!914 = !DILocation(line: 202, column: 5, scope: !834)
!915 = !DILocation(line: 203, column: 5, scope: !834)
!916 = !DILocation(line: 204, column: 5, scope: !834)
!917 = !DILocation(line: 205, column: 5, scope: !834)
!918 = !DILocation(line: 206, column: 5, scope: !834)
!919 = !DILocation(line: 207, column: 5, scope: !834)
!920 = !DILocation(line: 208, column: 5, scope: !834)
!921 = !DILocation(line: 209, column: 5, scope: !834)
!922 = !DILocation(line: 211, column: 44, scope: !834)
!923 = !DILocation(line: 211, column: 44, scope: !834, atomGroup: 1, atomRank: 2)
!924 = !DILocation(line: 218, column: 18, scope: !834)
!925 = !DILocation(line: 218, column: 18, scope: !834, atomGroup: 2, atomRank: 2)
!926 = !DILocation(line: 219, column: 22, scope: !834)
!927 = !DILocation(line: 219, column: 35, scope: !834)
!928 = !DILocation(line: 219, column: 21, scope: !834)
!929 = !DILocation(line: 219, column: 5, scope: !834)
!930 = !DILocation(line: 220, column: 21, scope: !834)
!931 = !DILocation(line: 220, column: 5, scope: !834)
!932 = !DILocation(line: 221, column: 31, scope: !834)
!933 = !DILocation(line: 221, column: 23, scope: !834)
!934 = !DILocation(line: 221, column: 5, scope: !834)
!935 = !DILocation(line: 222, column: 5, scope: !834)
!936 = !DILocation(line: 223, column: 32, scope: !834)
!937 = !DILocation(line: 223, column: 5, scope: !834)
!938 = !DILocation(line: 224, column: 5, scope: !834)
!939 = !DILocation(line: 225, column: 15, scope: !834)
!940 = !DILocation(line: 225, column: 5, scope: !834)
!941 = !DILocation(line: 226, column: 38, scope: !834)
!942 = !DILocation(line: 226, column: 5, scope: !834)
!943 = !DILocation(line: 227, column: 15, scope: !834)
!944 = !DILocation(line: 227, column: 5, scope: !834)
!945 = !DILocation(line: 228, column: 15, scope: !834)
!946 = !DILocation(line: 228, column: 5, scope: !834)
!947 = !DILocation(line: 229, column: 9, scope: !902)
!948 = !DILocation(line: 229, column: 9, scope: !902, atomGroup: 3, atomRank: 2)
!949 = !DILocation(line: 229, column: 9, scope: !902, atomGroup: 3, atomRank: 1)
!950 = !DILocation(line: 230, column: 46, scope: !901, atomGroup: 4, atomRank: 2)
!951 = !DILocation(line: 231, column: 45, scope: !901, atomGroup: 5, atomRank: 2)
!952 = !DILocation(line: 231, column: 16, scope: !901, atomGroup: 5, atomRank: 1)
!953 = !DILocation(line: 232, column: 16, scope: !900, atomGroup: 6, atomRank: 2)
!954 = !DILocation(line: 232, column: 16, scope: !900, atomGroup: 6, atomRank: 1)
!955 = !DILocation(line: 233, column: 22, scope: !956)
!956 = distinct !DILexicalBlock(scope: !899, file: !328, line: 233, column: 17)
!957 = !DILocation(line: 233, column: 28, scope: !956, atomGroup: 7, atomRank: 2)
!958 = !DILocation(line: 233, column: 28, scope: !956, atomGroup: 7, atomRank: 1)
!959 = !DILocation(line: 0, scope: !956)
!960 = !DILocation(line: 251, column: 50, scope: !897)
!961 = !DILocation(line: 251, column: 43, scope: !897)
!962 = !DILocation(line: 251, column: 41, scope: !897, atomGroup: 25, atomRank: 2)
!963 = !DILocation(line: 0, scope: !897)
!964 = !DILocation(line: 253, column: 40, scope: !897)
!965 = !DILocation(line: 253, column: 35, scope: !897)
!966 = !DILocation(line: 253, column: 48, scope: !897)
!967 = !DILocation(line: 253, column: 43, scope: !897, atomGroup: 26, atomRank: 2)
!968 = !DILocation(line: 253, column: 25, scope: !897, atomGroup: 26, atomRank: 1)
!969 = !DILocation(line: 254, column: 40, scope: !897)
!970 = !DILocation(line: 254, column: 35, scope: !897)
!971 = !DILocation(line: 254, column: 48, scope: !897)
!972 = !DILocation(line: 254, column: 43, scope: !897, atomGroup: 27, atomRank: 2)
!973 = !DILocation(line: 254, column: 23, scope: !897)
!974 = !DILocation(line: 254, column: 25, scope: !897, atomGroup: 27, atomRank: 1)
!975 = !DILocation(line: 255, column: 23, scope: !897)
!976 = !DILocation(line: 255, column: 25, scope: !897, atomGroup: 28, atomRank: 1)
!977 = !DILocation(line: 256, column: 23, scope: !897)
!978 = !DILocation(line: 256, column: 25, scope: !897, atomGroup: 29, atomRank: 1)
!979 = !DILocation(line: 257, column: 17, scope: !897)
!980 = !DILocation(line: 251, column: 41, scope: !897, atomGroup: 132, atomRank: 2)
!981 = !DILocation(line: 253, column: 43, scope: !897, atomGroup: 133, atomRank: 2)
!982 = !DILocation(line: 253, column: 17, scope: !897)
!983 = !DILocation(line: 253, column: 25, scope: !897, atomGroup: 133, atomRank: 1)
!984 = !DILocation(line: 254, column: 43, scope: !897, atomGroup: 134, atomRank: 2)
!985 = !DILocation(line: 254, column: 25, scope: !897, atomGroup: 134, atomRank: 1)
!986 = !DILocation(line: 255, column: 25, scope: !897, atomGroup: 135, atomRank: 1)
!987 = !DILocation(line: 256, column: 25, scope: !897, atomGroup: 136, atomRank: 1)
!988 = !DILocation(line: 257, column: 29, scope: !897)
!989 = !DILocation(line: 251, column: 41, scope: !897, atomGroup: 140, atomRank: 2)
!990 = !DILocation(line: 253, column: 43, scope: !897, atomGroup: 141, atomRank: 2)
!991 = !DILocation(line: 253, column: 25, scope: !897, atomGroup: 141, atomRank: 1)
!992 = !DILocation(line: 254, column: 43, scope: !897, atomGroup: 142, atomRank: 2)
!993 = !DILocation(line: 254, column: 25, scope: !897, atomGroup: 142, atomRank: 1)
!994 = !DILocation(line: 255, column: 25, scope: !897, atomGroup: 143, atomRank: 1)
!995 = !DILocation(line: 256, column: 25, scope: !897, atomGroup: 144, atomRank: 1)
!996 = !DILocation(line: 251, column: 41, scope: !897, atomGroup: 148, atomRank: 2)
!997 = !DILocation(line: 253, column: 43, scope: !897, atomGroup: 149, atomRank: 2)
!998 = !DILocation(line: 253, column: 25, scope: !897, atomGroup: 149, atomRank: 1)
!999 = !DILocation(line: 254, column: 43, scope: !897, atomGroup: 150, atomRank: 2)
!1000 = !DILocation(line: 254, column: 25, scope: !897, atomGroup: 150, atomRank: 1)
!1001 = !DILocation(line: 255, column: 25, scope: !897, atomGroup: 151, atomRank: 1)
!1002 = !DILocation(line: 256, column: 25, scope: !897, atomGroup: 152, atomRank: 1)
!1003 = !DILocation(line: 259, column: 20, scope: !1004)
!1004 = distinct !DILexicalBlock(scope: !899, file: !328, line: 259, column: 17)
!1005 = !DILocation(line: 259, column: 26, scope: !1004)
!1006 = !DILocation(line: 259, column: 26, scope: !1004, atomGroup: 32, atomRank: 2)
!1007 = !DILocation(line: 259, column: 26, scope: !1004, atomGroup: 32, atomRank: 1)
!1008 = !DILocation(line: 264, column: 25, scope: !899)
!1009 = !DILocation(line: 264, column: 36, scope: !899)
!1010 = !DILocation(line: 264, column: 47, scope: !899)
!1011 = !DILocation(line: 264, column: 58, scope: !899)
!1012 = !DILocation(line: 264, column: 61, scope: !899, atomGroup: 39, atomRank: 2)
!1013 = !DILocation(line: 261, column: 28, scope: !1014)
!1014 = distinct !DILexicalBlock(scope: !1015, file: !328, line: 260, column: 42)
!1015 = distinct !DILexicalBlock(scope: !1016, file: !328, line: 260, column: 17)
!1016 = distinct !DILexicalBlock(scope: !1004, file: !328, line: 259, column: 34)
!1017 = !DILocation(line: 261, column: 30, scope: !1014, atomGroup: 36, atomRank: 1)
!1018 = !DILocation(line: 261, column: 30, scope: !1014, atomGroup: 156, atomRank: 1)
!1019 = !DILocation(line: 261, column: 30, scope: !1014, atomGroup: 160, atomRank: 1)
!1020 = !DILocation(line: 261, column: 30, scope: !1014, atomGroup: 164, atomRank: 1)
!1021 = !DILocation(line: 264, column: 49, scope: !899)
!1022 = !DILocation(line: 265, column: 34, scope: !899)
!1023 = !DILocation(line: 265, column: 30, scope: !899)
!1024 = !DILocation(line: 265, column: 13, scope: !899)
!1025 = !DILocation(line: 266, column: 36, scope: !899, atomGroup: 40, atomRank: 3)
!1026 = !DILocation(line: 266, column: 32, scope: !899, atomGroup: 40, atomRank: 2)
!1027 = !DILocation(line: 266, column: 17, scope: !899)
!1028 = !DILocation(line: 266, column: 30, scope: !899, atomGroup: 40, atomRank: 1)
!1029 = !DILocation(line: 267, column: 36, scope: !899)
!1030 = !DILocation(line: 267, column: 36, scope: !899, atomGroup: 41, atomRank: 3)
!1031 = !DILocation(line: 267, column: 32, scope: !899, atomGroup: 41, atomRank: 2)
!1032 = !DILocation(line: 267, column: 28, scope: !899)
!1033 = !DILocation(line: 267, column: 30, scope: !899, atomGroup: 41, atomRank: 1)
!1034 = !DILocation(line: 268, column: 36, scope: !899)
!1035 = !DILocation(line: 268, column: 36, scope: !899, atomGroup: 42, atomRank: 3)
!1036 = !DILocation(line: 268, column: 32, scope: !899, atomGroup: 42, atomRank: 2)
!1037 = !DILocation(line: 268, column: 28, scope: !899)
!1038 = !DILocation(line: 268, column: 30, scope: !899, atomGroup: 42, atomRank: 1)
!1039 = !DILocation(line: 269, column: 36, scope: !899)
!1040 = !DILocation(line: 269, column: 36, scope: !899, atomGroup: 43, atomRank: 3)
!1041 = !DILocation(line: 269, column: 32, scope: !899, atomGroup: 43, atomRank: 2)
!1042 = !DILocation(line: 269, column: 28, scope: !899)
!1043 = !DILocation(line: 269, column: 30, scope: !899, atomGroup: 43, atomRank: 1)
!1044 = !DILocation(line: 270, column: 39, scope: !899)
!1045 = !DILocation(line: 270, column: 39, scope: !899, atomGroup: 44, atomRank: 2)
!1046 = !DILocation(line: 270, column: 28, scope: !899)
!1047 = !DILocation(line: 270, column: 30, scope: !899, atomGroup: 44, atomRank: 1)
!1048 = !DILocation(line: 271, column: 13, scope: !899)
!1049 = !DILocation(line: 271, column: 30, scope: !899, atomGroup: 45, atomRank: 1)
!1050 = !DILocation(line: 272, column: 28, scope: !899)
!1051 = !DILocation(line: 272, column: 30, scope: !899, atomGroup: 46, atomRank: 1)
!1052 = !DILocation(line: 273, column: 28, scope: !899)
!1053 = !DILocation(line: 273, column: 30, scope: !899, atomGroup: 47, atomRank: 1)
!1054 = !DILocation(line: 274, column: 28, scope: !899)
!1055 = !DILocation(line: 274, column: 30, scope: !899, atomGroup: 48, atomRank: 1)
!1056 = !DILocation(line: 275, column: 39, scope: !899)
!1057 = !DILocation(line: 275, column: 39, scope: !899, atomGroup: 49, atomRank: 2)
!1058 = !DILocation(line: 275, column: 28, scope: !899)
!1059 = !DILocation(line: 275, column: 30, scope: !899, atomGroup: 49, atomRank: 1)
!1060 = !DILocation(line: 276, column: 13, scope: !899)
!1061 = !DILocation(line: 276, column: 30, scope: !899, atomGroup: 50, atomRank: 1)
!1062 = !DILocation(line: 277, column: 28, scope: !899)
!1063 = !DILocation(line: 277, column: 30, scope: !899, atomGroup: 51, atomRank: 1)
!1064 = !DILocation(line: 278, column: 28, scope: !899)
!1065 = !DILocation(line: 278, column: 30, scope: !899, atomGroup: 52, atomRank: 1)
!1066 = !DILocation(line: 279, column: 28, scope: !899)
!1067 = !DILocation(line: 279, column: 30, scope: !899, atomGroup: 53, atomRank: 1)
!1068 = !DILocation(line: 280, column: 39, scope: !899)
!1069 = !DILocation(line: 280, column: 39, scope: !899, atomGroup: 54, atomRank: 2)
!1070 = !DILocation(line: 280, column: 28, scope: !899)
!1071 = !DILocation(line: 280, column: 30, scope: !899, atomGroup: 54, atomRank: 1)
!1072 = !DILocation(line: 281, column: 13, scope: !899)
!1073 = !DILocation(line: 281, column: 30, scope: !899, atomGroup: 55, atomRank: 1)
!1074 = !DILocation(line: 282, column: 28, scope: !899)
!1075 = !DILocation(line: 282, column: 30, scope: !899, atomGroup: 56, atomRank: 1)
!1076 = !DILocation(line: 283, column: 28, scope: !899)
!1077 = !DILocation(line: 283, column: 30, scope: !899, atomGroup: 57, atomRank: 1)
!1078 = !DILocation(line: 284, column: 28, scope: !899)
!1079 = !DILocation(line: 284, column: 30, scope: !899, atomGroup: 58, atomRank: 1)
!1080 = !DILocation(line: 285, column: 39, scope: !899)
!1081 = !DILocation(line: 285, column: 39, scope: !899, atomGroup: 59, atomRank: 2)
!1082 = !DILocation(line: 285, column: 28, scope: !899)
!1083 = !DILocation(line: 285, column: 30, scope: !899, atomGroup: 59, atomRank: 1)
!1084 = !DILocation(line: 286, column: 36, scope: !899, atomGroup: 60, atomRank: 2)
!1085 = !DILocation(line: 286, column: 22, scope: !899)
!1086 = !DILocation(line: 286, column: 27, scope: !899, atomGroup: 60, atomRank: 1)
!1087 = !DILocation(line: 287, column: 36, scope: !899)
!1088 = !DILocation(line: 287, column: 36, scope: !899, atomGroup: 61, atomRank: 2)
!1089 = !DILocation(line: 287, column: 25, scope: !899)
!1090 = !DILocation(line: 287, column: 27, scope: !899, atomGroup: 61, atomRank: 1)
!1091 = !DILocation(line: 288, column: 36, scope: !899, atomGroup: 62, atomRank: 2)
!1092 = !DILocation(line: 288, column: 22, scope: !899)
!1093 = !DILocation(line: 288, column: 27, scope: !899, atomGroup: 62, atomRank: 1)
!1094 = !DILocation(line: 289, column: 36, scope: !899)
!1095 = !DILocation(line: 289, column: 36, scope: !899, atomGroup: 63, atomRank: 2)
!1096 = !DILocation(line: 289, column: 25, scope: !899)
!1097 = !DILocation(line: 289, column: 27, scope: !899, atomGroup: 63, atomRank: 1)
!1098 = !DILocation(line: 290, column: 36, scope: !899, atomGroup: 64, atomRank: 2)
!1099 = !DILocation(line: 290, column: 22, scope: !899)
!1100 = !DILocation(line: 290, column: 27, scope: !899, atomGroup: 64, atomRank: 1)
!1101 = !DILocation(line: 291, column: 36, scope: !899)
!1102 = !DILocation(line: 291, column: 36, scope: !899, atomGroup: 65, atomRank: 2)
!1103 = !DILocation(line: 291, column: 25, scope: !899)
!1104 = !DILocation(line: 291, column: 27, scope: !899, atomGroup: 65, atomRank: 1)
!1105 = !DILocation(line: 292, column: 36, scope: !899, atomGroup: 66, atomRank: 2)
!1106 = !DILocation(line: 292, column: 22, scope: !899)
!1107 = !DILocation(line: 292, column: 27, scope: !899, atomGroup: 66, atomRank: 1)
!1108 = !DILocation(line: 293, column: 36, scope: !899)
!1109 = !DILocation(line: 293, column: 36, scope: !899, atomGroup: 67, atomRank: 2)
!1110 = !DILocation(line: 293, column: 25, scope: !899)
!1111 = !DILocation(line: 293, column: 27, scope: !899, atomGroup: 67, atomRank: 1)
!1112 = !DILocation(line: 294, column: 37, scope: !899)
!1113 = !DILocation(line: 294, column: 22, scope: !899)
!1114 = !DILocation(line: 294, column: 28, scope: !899)
!1115 = !DILocation(line: 294, column: 28, scope: !899, atomGroup: 68, atomRank: 2)
!1116 = !DILocation(line: 294, column: 28, scope: !899, atomGroup: 68, atomRank: 1)
!1117 = !DILocation(line: 295, column: 37, scope: !899)
!1118 = !DILocation(line: 295, column: 28, scope: !899)
!1119 = !DILocation(line: 295, column: 28, scope: !899, atomGroup: 69, atomRank: 2)
!1120 = !DILocation(line: 295, column: 28, scope: !899, atomGroup: 69, atomRank: 1)
!1121 = !DILocation(line: 296, column: 37, scope: !899)
!1122 = !DILocation(line: 296, column: 28, scope: !899)
!1123 = !DILocation(line: 296, column: 28, scope: !899, atomGroup: 70, atomRank: 2)
!1124 = !DILocation(line: 297, column: 28, scope: !899, atomGroup: 71, atomRank: 2)
!1125 = !DILocation(line: 297, column: 28, scope: !899, atomGroup: 71, atomRank: 1)
!1126 = !DILocation(line: 298, column: 37, scope: !899)
!1127 = !DILocation(line: 298, column: 22, scope: !899)
!1128 = !DILocation(line: 298, column: 28, scope: !899)
!1129 = !DILocation(line: 298, column: 28, scope: !899, atomGroup: 72, atomRank: 2)
!1130 = !DILocation(line: 298, column: 28, scope: !899, atomGroup: 72, atomRank: 1)
!1131 = !DILocation(line: 299, column: 37, scope: !899)
!1132 = !DILocation(line: 299, column: 28, scope: !899)
!1133 = !DILocation(line: 299, column: 28, scope: !899, atomGroup: 73, atomRank: 2)
!1134 = !DILocation(line: 299, column: 28, scope: !899, atomGroup: 73, atomRank: 1)
!1135 = !DILocation(line: 300, column: 37, scope: !899)
!1136 = !DILocation(line: 300, column: 28, scope: !899)
!1137 = !DILocation(line: 300, column: 28, scope: !899, atomGroup: 74, atomRank: 2)
!1138 = !DILocation(line: 301, column: 28, scope: !899, atomGroup: 75, atomRank: 2)
!1139 = !DILocation(line: 301, column: 28, scope: !899, atomGroup: 75, atomRank: 1)
!1140 = !DILocation(line: 302, column: 37, scope: !899)
!1141 = !DILocation(line: 302, column: 22, scope: !899)
!1142 = !DILocation(line: 302, column: 28, scope: !899)
!1143 = !DILocation(line: 302, column: 28, scope: !899, atomGroup: 76, atomRank: 2)
!1144 = !DILocation(line: 302, column: 28, scope: !899, atomGroup: 76, atomRank: 1)
!1145 = !DILocation(line: 303, column: 37, scope: !899)
!1146 = !DILocation(line: 303, column: 28, scope: !899)
!1147 = !DILocation(line: 303, column: 28, scope: !899, atomGroup: 77, atomRank: 2)
!1148 = !DILocation(line: 303, column: 28, scope: !899, atomGroup: 77, atomRank: 1)
!1149 = !DILocation(line: 304, column: 37, scope: !899)
!1150 = !DILocation(line: 304, column: 28, scope: !899)
!1151 = !DILocation(line: 304, column: 28, scope: !899, atomGroup: 78, atomRank: 2)
!1152 = !DILocation(line: 305, column: 28, scope: !899, atomGroup: 79, atomRank: 2)
!1153 = !DILocation(line: 305, column: 28, scope: !899, atomGroup: 79, atomRank: 1)
!1154 = !DILocation(line: 306, column: 37, scope: !899)
!1155 = !DILocation(line: 306, column: 22, scope: !899)
!1156 = !DILocation(line: 306, column: 28, scope: !899)
!1157 = !DILocation(line: 306, column: 28, scope: !899, atomGroup: 80, atomRank: 2)
!1158 = !DILocation(line: 306, column: 28, scope: !899, atomGroup: 80, atomRank: 1)
!1159 = !DILocation(line: 307, column: 37, scope: !899)
!1160 = !DILocation(line: 307, column: 28, scope: !899)
!1161 = !DILocation(line: 307, column: 28, scope: !899, atomGroup: 81, atomRank: 2)
!1162 = !DILocation(line: 307, column: 28, scope: !899, atomGroup: 81, atomRank: 1)
!1163 = !DILocation(line: 308, column: 37, scope: !899)
!1164 = !DILocation(line: 308, column: 28, scope: !899)
!1165 = !DILocation(line: 308, column: 28, scope: !899, atomGroup: 82, atomRank: 2)
!1166 = !DILocation(line: 309, column: 28, scope: !899, atomGroup: 83, atomRank: 2)
!1167 = !DILocation(line: 309, column: 28, scope: !899, atomGroup: 83, atomRank: 1)
!1168 = !DILocation(line: 310, column: 27, scope: !899)
!1169 = !DILocation(line: 310, column: 27, scope: !899, atomGroup: 84, atomRank: 2)
!1170 = !DILocation(line: 310, column: 17, scope: !899)
!1171 = !DILocation(line: 310, column: 22, scope: !899, atomGroup: 84, atomRank: 1)
!1172 = !DILocation(line: 311, column: 26, scope: !899, atomGroup: 85, atomRank: 3)
!1173 = !DILocation(line: 311, column: 21, scope: !899, atomGroup: 85, atomRank: 2)
!1174 = !DILocation(line: 312, column: 23, scope: !1175, atomGroup: 86, atomRank: 2)
!1175 = distinct !DILexicalBlock(scope: !899, file: !328, line: 312, column: 17)
!1176 = !DILocation(line: 312, column: 23, scope: !1175, atomGroup: 86, atomRank: 1)
!1177 = !DILocation(line: 315, column: 19, scope: !1178, atomGroup: 88, atomRank: 2)
!1178 = distinct !DILexicalBlock(scope: !899, file: !328, line: 315, column: 17)
!1179 = !DILocation(line: 315, column: 19, scope: !1178, atomGroup: 88, atomRank: 1)
!1180 = !DILocation(line: 316, column: 22, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1178, file: !328, line: 315, column: 24)
!1182 = !DILocation(line: 317, column: 13, scope: !1181)
!1183 = !DILocation(line: 317, column: 26, scope: !1184, atomGroup: 90, atomRank: 2)
!1184 = distinct !DILexicalBlock(scope: !1178, file: !328, line: 317, column: 24)
!1185 = !DILocation(line: 0, scope: !1184)
!1186 = !DILocation(line: 317, column: 26, scope: !1184, atomGroup: 90, atomRank: 1)
!1187 = !DILocation(line: 318, column: 22, scope: !1188)
!1188 = distinct !DILexicalBlock(scope: !1184, file: !328, line: 317, column: 37)
!1189 = !DILocation(line: 319, column: 13, scope: !1188)
!1190 = !DILocation(line: 320, column: 22, scope: !1191)
!1191 = distinct !DILexicalBlock(scope: !1184, file: !328, line: 319, column: 20)
!1192 = !DILocation(line: 0, scope: !1178)
!1193 = !DILocation(line: 322, column: 16, scope: !899)
!1194 = !DILocation(line: 322, column: 22, scope: !899)
!1195 = !DILocation(line: 322, column: 27, scope: !899, atomGroup: 93, atomRank: 1)
!1196 = !DILocation(line: 323, column: 21, scope: !899, atomGroup: 94, atomRank: 1)
!1197 = !DILocation(line: 324, column: 9, scope: !899)
!1198 = !DILocation(line: 326, column: 1, scope: !834)
!1199 = !DILocation(line: 326, column: 1, scope: !834, atomGroup: 95, atomRank: 1)
!1200 = !DISubprogram(name: "Vec3_Sub", scope: !328, file: !328, line: 26, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1201 = !DISubprogram(name: "Vec3_Cross", scope: !328, file: !328, line: 28, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1202 = !DISubprogram(name: "Vec3_Normalize", scope: !328, file: !328, line: 29, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1203 = !DISubprogram(name: "Vec3_Scale", scope: !328, file: !328, line: 27, type: !1204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{null, !620, !620, !37}
!1206 = !DISubprogram(name: "Vec3_Add", scope: !328, file: !328, line: 25, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1207 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !328, file: !328, line: 39, type: !1208, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{!138, !1210, !620, !138}
!1210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !867, size: 64)
!1211 = !DISubprogram(name: "Vec4_ToInt", scope: !328, file: !328, line: 43, type: !1212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1212 = !DISubroutineType(types: !1213)
!1213 = !{null, !1214, !620}
!1214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !875, size: 64)
!1215 = distinct !DISubprogram(name: "EftLine_DrawClipped", scope: !328, file: !328, line: 333, type: !835, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1216, keyInstructions: true)
!1216 = !{!1217, !1218, !1219, !1220, !1221, !1222, !1223, !1224, !1225, !1236, !1237, !1238, !1239}
!1217 = !DILocalVariable(name: "task", arg: 1, scope: !1215, file: !328, line: 333, type: !837)
!1218 = !DILocalVariable(name: "p", scope: !1215, file: !328, line: 334, type: !850)
!1219 = !DILocalVariable(name: "st", scope: !1215, file: !328, line: 335, type: !852)
!1220 = !DILocalVariable(name: "cam", scope: !1215, file: !328, line: 336, type: !57)
!1221 = !DILocalVariable(name: "side", scope: !1215, file: !328, line: 337, type: !57)
!1222 = !DILocalVariable(name: "ofs", scope: !1215, file: !328, line: 338, type: !57)
!1223 = !DILocalVariable(name: "len", scope: !1215, file: !328, line: 339, type: !57)
!1224 = !DILocalVariable(name: "scr", scope: !1215, file: !328, line: 340, type: !866)
!1225 = !DILocalVariable(name: "v", scope: !1215, file: !328, line: 341, type: !1226)
!1226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1227, size: 3456, elements: !1234)
!1227 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYClipVtx", file: !8, line: 372, baseType: !1228)
!1228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYClipVtx", file: !8, line: 370, size: 384, elements: !1229)
!1229 = !{!1230}
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1228, file: !8, line: 371, baseType: !1231, size: 384)
!1231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 384, elements: !1232)
!1232 = !{!1233}
!1233 = !DISubrange(count: 48)
!1234 = !{!1235}
!1235 = !DISubrange(count: 9)
!1236 = !DILocalVariable(name: "def", scope: !1215, file: !328, line: 342, type: !362)
!1237 = !DILocalVariable(name: "w", scope: !1215, file: !328, line: 343, type: !884)
!1238 = !DILocalVariable(name: "i", scope: !1215, file: !328, line: 344, type: !138)
!1239 = !DILocalVariable(name: "z", scope: !1215, file: !328, line: 345, type: !138)
!1240 = distinct !DIAssignID()
!1241 = !DILocation(line: 0, scope: !1215)
!1242 = distinct !DIAssignID()
!1243 = distinct !DIAssignID()
!1244 = distinct !DIAssignID()
!1245 = distinct !DIAssignID()
!1246 = distinct !DIAssignID()
!1247 = distinct !DIAssignID()
!1248 = distinct !DIAssignID()
!1249 = !DILocation(line: 334, column: 5, scope: !1215)
!1250 = !DILocation(line: 335, column: 5, scope: !1215)
!1251 = !DILocation(line: 336, column: 5, scope: !1215)
!1252 = !DILocation(line: 337, column: 5, scope: !1215)
!1253 = !DILocation(line: 338, column: 5, scope: !1215)
!1254 = !DILocation(line: 339, column: 5, scope: !1215)
!1255 = !DILocation(line: 340, column: 5, scope: !1215)
!1256 = !DILocation(line: 341, column: 5, scope: !1215)
!1257 = !DILocation(line: 348, column: 15, scope: !1215)
!1258 = !DILocation(line: 348, column: 15, scope: !1215, atomGroup: 2, atomRank: 2)
!1259 = !DILocation(line: 349, column: 18, scope: !1215)
!1260 = !DILocation(line: 349, column: 18, scope: !1215, atomGroup: 3, atomRank: 2)
!1261 = !DILocation(line: 350, column: 22, scope: !1215)
!1262 = !DILocation(line: 350, column: 35, scope: !1215)
!1263 = !DILocation(line: 350, column: 21, scope: !1215)
!1264 = !DILocation(line: 350, column: 5, scope: !1215)
!1265 = !DILocation(line: 351, column: 21, scope: !1215)
!1266 = !DILocation(line: 351, column: 5, scope: !1215)
!1267 = !DILocation(line: 352, column: 31, scope: !1215)
!1268 = !DILocation(line: 352, column: 23, scope: !1215)
!1269 = !DILocation(line: 352, column: 5, scope: !1215)
!1270 = !DILocation(line: 353, column: 5, scope: !1215)
!1271 = !DILocation(line: 354, column: 32, scope: !1215)
!1272 = !DILocation(line: 354, column: 5, scope: !1215)
!1273 = !DILocation(line: 355, column: 5, scope: !1215)
!1274 = !DILocation(line: 356, column: 15, scope: !1215)
!1275 = !DILocation(line: 356, column: 5, scope: !1215)
!1276 = !DILocation(line: 357, column: 38, scope: !1215)
!1277 = !DILocation(line: 357, column: 5, scope: !1215)
!1278 = !DILocation(line: 358, column: 15, scope: !1215)
!1279 = !DILocation(line: 358, column: 5, scope: !1215)
!1280 = !DILocation(line: 359, column: 15, scope: !1215)
!1281 = !DILocation(line: 359, column: 5, scope: !1215)
!1282 = !DILocation(line: 361, column: 32, scope: !1283)
!1283 = distinct !DILexicalBlock(scope: !1284, file: !328, line: 360, column: 24)
!1284 = distinct !DILexicalBlock(scope: !1215, file: !328, line: 360, column: 5)
!1285 = !DILocation(line: 361, column: 27, scope: !1283)
!1286 = !DILocation(line: 361, column: 40, scope: !1283)
!1287 = !DILocation(line: 361, column: 35, scope: !1283, atomGroup: 6, atomRank: 2)
!1288 = !DILocation(line: 361, column: 17, scope: !1283, atomGroup: 6, atomRank: 1)
!1289 = !DILocation(line: 362, column: 32, scope: !1283)
!1290 = !DILocation(line: 362, column: 27, scope: !1283)
!1291 = !DILocation(line: 362, column: 40, scope: !1283)
!1292 = !DILocation(line: 362, column: 35, scope: !1283, atomGroup: 7, atomRank: 2)
!1293 = !DILocation(line: 362, column: 15, scope: !1283)
!1294 = !DILocation(line: 362, column: 17, scope: !1283, atomGroup: 7, atomRank: 1)
!1295 = !DILocation(line: 363, column: 15, scope: !1283)
!1296 = !DILocation(line: 363, column: 17, scope: !1283, atomGroup: 8, atomRank: 1)
!1297 = !DILocation(line: 364, column: 15, scope: !1283)
!1298 = !DILocation(line: 364, column: 17, scope: !1283, atomGroup: 9, atomRank: 1)
!1299 = !DILocation(line: 361, column: 35, scope: !1283, atomGroup: 172, atomRank: 2)
!1300 = !DILocation(line: 361, column: 9, scope: !1283)
!1301 = !DILocation(line: 361, column: 17, scope: !1283, atomGroup: 172, atomRank: 1)
!1302 = !DILocation(line: 362, column: 17, scope: !1283, atomGroup: 173, atomRank: 1)
!1303 = !DILocation(line: 363, column: 17, scope: !1283, atomGroup: 174, atomRank: 1)
!1304 = !DILocation(line: 364, column: 17, scope: !1283, atomGroup: 175, atomRank: 1)
!1305 = !DILocation(line: 361, column: 17, scope: !1283, atomGroup: 179, atomRank: 1)
!1306 = !DILocation(line: 362, column: 35, scope: !1283, atomGroup: 180, atomRank: 2)
!1307 = !DILocation(line: 362, column: 17, scope: !1283, atomGroup: 180, atomRank: 1)
!1308 = !DILocation(line: 363, column: 17, scope: !1283, atomGroup: 181, atomRank: 1)
!1309 = !DILocation(line: 364, column: 17, scope: !1283, atomGroup: 182, atomRank: 1)
!1310 = !DILocation(line: 361, column: 17, scope: !1283, atomGroup: 186, atomRank: 1)
!1311 = !DILocation(line: 362, column: 17, scope: !1283, atomGroup: 187, atomRank: 1)
!1312 = !DILocation(line: 363, column: 17, scope: !1283, atomGroup: 188, atomRank: 1)
!1313 = !DILocation(line: 364, column: 17, scope: !1283, atomGroup: 189, atomRank: 1)
!1314 = !DILocation(line: 366, column: 5, scope: !1215)
!1315 = !DILocation(line: 367, column: 17, scope: !1215)
!1316 = !DILocation(line: 367, column: 28, scope: !1215)
!1317 = !DILocation(line: 367, column: 19, scope: !1215)
!1318 = !DILocation(line: 367, column: 39, scope: !1215)
!1319 = !DILocation(line: 367, column: 30, scope: !1215)
!1320 = !DILocation(line: 367, column: 50, scope: !1215)
!1321 = !DILocation(line: 367, column: 41, scope: !1215)
!1322 = !DILocation(line: 367, column: 53, scope: !1215, atomGroup: 12, atomRank: 2)
!1323 = !DILocation(line: 369, column: 9, scope: !1324)
!1324 = distinct !DILexicalBlock(scope: !1325, file: !328, line: 368, column: 29)
!1325 = distinct !DILexicalBlock(scope: !1215, file: !328, line: 368, column: 5)
!1326 = !DILocation(line: 370, column: 9, scope: !1324)
!1327 = !DILocation(line: 371, column: 9, scope: !1324)
!1328 = !DILocation(line: 372, column: 39, scope: !1324)
!1329 = !DILocation(line: 372, column: 34, scope: !1324)
!1330 = !DILocation(line: 372, column: 56, scope: !1324)
!1331 = !DILocation(line: 372, column: 62, scope: !1324)
!1332 = !DILocation(line: 372, column: 68, scope: !1324)
!1333 = !DILocation(line: 372, column: 79, scope: !1324)
!1334 = !DILocation(line: 372, column: 9, scope: !1324)
!1335 = !DILocation(line: 374, column: 1, scope: !1215)
!1336 = !DILocation(line: 374, column: 1, scope: !1215, atomGroup: 18, atomRank: 1)
!1337 = !DISubprogram(name: "ClipVtx_Set", scope: !328, file: !328, line: 41, type: !1338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1338 = !DISubroutineType(types: !1339)
!1339 = !{null, !1340, !620, !620, !620}
!1340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1227, size: 64)
!1341 = !DISubprogram(name: "EftGfx_DrawPolyFixedZ", scope: !328, file: !328, line: 46, type: !1342, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1342 = !DISubroutineType(types: !1343)
!1343 = !{null, !1340, !138, !138, !138, !138, !138, !3, !138}
!1344 = distinct !DISubprogram(name: "EftBill_Init", scope: !328, file: !328, line: 444, type: !1345, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1348, keyInstructions: true)
!1345 = !DISubroutineType(types: !1346)
!1346 = !{null, !244, !1347}
!1347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !121, size: 64)
!1348 = !{!1349, !1350, !1351, !1353, !1354, !1356}
!1349 = !DILocalVariable(name: "task", arg: 1, scope: !1344, file: !328, line: 444, type: !244)
!1350 = !DILocalVariable(name: "arg", arg: 2, scope: !1344, file: !328, line: 444, type: !1347)
!1351 = !DILocalVariable(name: "w", scope: !1344, file: !328, line: 445, type: !1352)
!1352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!1353 = !DILocalVariable(name: "def", scope: !1344, file: !328, line: 446, type: !146)
!1354 = !DILocalVariable(name: "key", scope: !1344, file: !328, line: 447, type: !1355)
!1355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!1356 = !DILocalVariable(name: "a", scope: !1344, file: !328, line: 448, type: !37)
!1357 = !DILocation(line: 0, scope: !1344)
!1358 = !DILocation(line: 445, column: 40, scope: !1344)
!1359 = !DILocation(line: 445, column: 40, scope: !1344, atomGroup: 1, atomRank: 2)
!1360 = !DILocation(line: 446, column: 44, scope: !1344)
!1361 = !DILocation(line: 446, column: 44, scope: !1344, atomGroup: 2, atomRank: 2)
!1362 = !DILocation(line: 447, column: 43, scope: !1344, atomGroup: 3, atomRank: 2)
!1363 = !DILocation(line: 450, column: 12, scope: !1344)
!1364 = !DILocation(line: 450, column: 5, scope: !1344)
!1365 = !DILocation(line: 451, column: 14, scope: !1344, atomGroup: 4, atomRank: 1)
!1366 = !DILocation(line: 452, column: 8, scope: !1344)
!1367 = !DILocation(line: 452, column: 14, scope: !1344)
!1368 = !DILocation(line: 452, column: 14, scope: !1344, atomGroup: 5, atomRank: 2)
!1369 = !DILocation(line: 452, column: 14, scope: !1344, atomGroup: 5, atomRank: 1)
!1370 = !DILocation(line: 453, column: 14, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1344, file: !328, line: 453, column: 9)
!1372 = !DILocation(line: 453, column: 19, scope: !1371, atomGroup: 6, atomRank: 2)
!1373 = !DILocation(line: 453, column: 19, scope: !1371, atomGroup: 6, atomRank: 1)
!1374 = !DILocation(line: 454, column: 18, scope: !1375, atomGroup: 7, atomRank: 2)
!1375 = distinct !DILexicalBlock(scope: !1371, file: !328, line: 453, column: 30)
!1376 = !DILocation(line: 454, column: 18, scope: !1375, atomGroup: 7, atomRank: 1)
!1377 = !DILocation(line: 455, column: 5, scope: !1375)
!1378 = !DILocation(line: 456, column: 29, scope: !1379, atomGroup: 8, atomRank: 2)
!1379 = distinct !DILexicalBlock(scope: !1371, file: !328, line: 455, column: 12)
!1380 = !DILocation(line: 456, column: 12, scope: !1379)
!1381 = !DILocation(line: 456, column: 17, scope: !1379, atomGroup: 8, atomRank: 1)
!1382 = !DILocation(line: 458, column: 14, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1344, file: !328, line: 458, column: 9)
!1384 = !DILocation(line: 458, column: 20, scope: !1383)
!1385 = !DILocation(line: 458, column: 20, scope: !1383, atomGroup: 9, atomRank: 2)
!1386 = !DILocation(line: 458, column: 20, scope: !1383, atomGroup: 9, atomRank: 1)
!1387 = !DILocation(line: 459, column: 27, scope: !1388)
!1388 = distinct !DILexicalBlock(scope: !1383, file: !328, line: 458, column: 25)
!1389 = !DILocation(line: 459, column: 35, scope: !1388, atomGroup: 10, atomRank: 2)
!1390 = !DILocation(line: 459, column: 12, scope: !1388)
!1391 = !DILocation(line: 459, column: 20, scope: !1388, atomGroup: 10, atomRank: 1)
!1392 = !DILocation(line: 460, column: 38, scope: !1388)
!1393 = !DILocation(line: 460, column: 31, scope: !1388, atomGroup: 11, atomRank: 2)
!1394 = !DILocation(line: 460, column: 12, scope: !1388)
!1395 = !DILocation(line: 460, column: 18, scope: !1388, atomGroup: 11, atomRank: 1)
!1396 = !DILocation(line: 462, column: 5, scope: !1388)
!1397 = !DILocation(line: 0, scope: !1383)
!1398 = !DILocation(line: 469, column: 158, scope: !1344)
!1399 = !DILocation(line: 465, column: 21, scope: !1344)
!1400 = !DILocation(line: 465, column: 40, scope: !1344)
!1401 = !DILocation(line: 465, column: 35, scope: !1344)
!1402 = !DILocation(line: 465, column: 52, scope: !1344)
!1403 = !DILocation(line: 465, column: 32, scope: !1344)
!1404 = !DILocation(line: 465, column: 67, scope: !1344, atomGroup: 12, atomRank: 2)
!1405 = !DILocation(line: 465, column: 8, scope: !1344)
!1406 = !DILocation(line: 465, column: 14, scope: !1344, atomGroup: 12, atomRank: 1)
!1407 = !DILocation(line: 466, column: 20, scope: !1344)
!1408 = !DILocation(line: 466, column: 38, scope: !1344)
!1409 = !DILocation(line: 466, column: 33, scope: !1344)
!1410 = !DILocation(line: 466, column: 50, scope: !1344)
!1411 = !DILocation(line: 466, column: 30, scope: !1344)
!1412 = !DILocation(line: 466, column: 65, scope: !1344, atomGroup: 13, atomRank: 2)
!1413 = !DILocation(line: 466, column: 8, scope: !1344)
!1414 = !DILocation(line: 466, column: 13, scope: !1344, atomGroup: 13, atomRank: 1)
!1415 = !DILocation(line: 467, column: 17, scope: !1344)
!1416 = !DILocation(line: 467, column: 17, scope: !1344, atomGroup: 14, atomRank: 2)
!1417 = !DILocation(line: 467, column: 8, scope: !1344)
!1418 = !DILocation(line: 467, column: 10, scope: !1344, atomGroup: 14, atomRank: 1)
!1419 = !DILocation(line: 468, column: 17, scope: !1344)
!1420 = !DILocation(line: 468, column: 17, scope: !1344, atomGroup: 15, atomRank: 2)
!1421 = !DILocation(line: 468, column: 8, scope: !1344)
!1422 = !DILocation(line: 468, column: 10, scope: !1344, atomGroup: 15, atomRank: 1)
!1423 = !DILocation(line: 469, column: 151, scope: !1344)
!1424 = !DILocation(line: 469, column: 147, scope: !1344)
!1425 = !DILocation(line: 469, column: 5, scope: !1344)
!1426 = !DILocation(line: 470, column: 14, scope: !1344)
!1427 = !DILocation(line: 470, column: 16, scope: !1344, atomGroup: 16, atomRank: 1)
!1428 = !DILocation(line: 472, column: 25, scope: !1344)
!1429 = !DILocation(line: 472, column: 32, scope: !1344, atomGroup: 18, atomRank: 2)
!1430 = !DILocation(line: 472, column: 8, scope: !1344)
!1431 = !DILocation(line: 472, column: 18, scope: !1344, atomGroup: 18, atomRank: 1)
!1432 = !DILocation(line: 473, column: 22, scope: !1433, atomGroup: 19, atomRank: 2)
!1433 = distinct !DILexicalBlock(scope: !1344, file: !328, line: 473, column: 9)
!1434 = !DILocation(line: 473, column: 22, scope: !1433, atomGroup: 19, atomRank: 1)
!1435 = !DILocation(line: 474, column: 18, scope: !1436)
!1436 = distinct !DILexicalBlock(scope: !1433, file: !328, line: 473, column: 28)
!1437 = !DILocation(line: 474, column: 18, scope: !1436, atomGroup: 20, atomRank: 2)
!1438 = !DILocation(line: 474, column: 18, scope: !1436, atomGroup: 20, atomRank: 1)
!1439 = !DILocation(line: 475, column: 5, scope: !1436)
!1440 = !DILocation(line: 476, column: 26, scope: !1344)
!1441 = !DILocation(line: 476, column: 34, scope: !1344, atomGroup: 21, atomRank: 2)
!1442 = !DILocation(line: 476, column: 8, scope: !1344)
!1443 = !DILocation(line: 476, column: 19, scope: !1344, atomGroup: 21, atomRank: 1)
!1444 = !DILocation(line: 477, column: 23, scope: !1445, atomGroup: 22, atomRank: 2)
!1445 = distinct !DILexicalBlock(scope: !1344, file: !328, line: 477, column: 9)
!1446 = !DILocation(line: 477, column: 23, scope: !1445, atomGroup: 22, atomRank: 1)
!1447 = !DILocation(line: 478, column: 18, scope: !1448)
!1448 = distinct !DILexicalBlock(scope: !1445, file: !328, line: 477, column: 29)
!1449 = !DILocation(line: 478, column: 18, scope: !1448, atomGroup: 23, atomRank: 2)
!1450 = !DILocation(line: 478, column: 18, scope: !1448, atomGroup: 23, atomRank: 1)
!1451 = !DILocation(line: 479, column: 5, scope: !1448)
!1452 = !DILocation(line: 480, column: 12, scope: !1453)
!1453 = distinct !DILexicalBlock(scope: !1445, file: !328, line: 479, column: 12)
!1454 = !DILocation(line: 480, column: 20, scope: !1453, atomGroup: 24, atomRank: 1)
!1455 = !DILocation(line: 482, column: 14, scope: !1456)
!1456 = distinct !DILexicalBlock(scope: !1344, file: !328, line: 482, column: 9)
!1457 = !DILocation(line: 482, column: 20, scope: !1456)
!1458 = !DILocation(line: 482, column: 20, scope: !1456, atomGroup: 25, atomRank: 2)
!1459 = !DILocation(line: 482, column: 20, scope: !1456, atomGroup: 25, atomRank: 1)
!1460 = !DILocation(line: 483, column: 30, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1456, file: !328, line: 482, column: 25)
!1462 = !DILocation(line: 483, column: 25, scope: !1461)
!1463 = !DILocation(line: 483, column: 42, scope: !1461)
!1464 = !DILocation(line: 483, column: 37, scope: !1461)
!1465 = !DILocation(line: 483, column: 35, scope: !1461, atomGroup: 26, atomRank: 2)
!1466 = !DILocation(line: 483, column: 12, scope: !1461)
!1467 = !DILocation(line: 483, column: 23, scope: !1461, atomGroup: 26, atomRank: 1)
!1468 = !DILocation(line: 484, column: 29, scope: !1461)
!1469 = !DILocation(line: 484, column: 39, scope: !1461, atomGroup: 27, atomRank: 2)
!1470 = !DILocation(line: 484, column: 12, scope: !1461)
!1471 = !DILocation(line: 484, column: 22, scope: !1461, atomGroup: 27, atomRank: 1)
!1472 = !DILocation(line: 485, column: 38, scope: !1461)
!1473 = !DILocation(line: 485, column: 33, scope: !1461)
!1474 = !DILocation(line: 485, column: 31, scope: !1461, atomGroup: 28, atomRank: 2)
!1475 = !DILocation(line: 485, column: 12, scope: !1461)
!1476 = !DILocation(line: 485, column: 15, scope: !1461, atomGroup: 28, atomRank: 1)
!1477 = !DILocation(line: 486, column: 38, scope: !1461)
!1478 = !DILocation(line: 486, column: 33, scope: !1461)
!1479 = !DILocation(line: 486, column: 31, scope: !1461, atomGroup: 29, atomRank: 2)
!1480 = !DILocation(line: 487, column: 5, scope: !1461)
!1481 = !DILocation(line: 488, column: 12, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1456, file: !328, line: 487, column: 12)
!1483 = !DILocation(line: 488, column: 15, scope: !1482, atomGroup: 30, atomRank: 1)
!1484 = !DILocation(line: 489, column: 36, scope: !1482)
!1485 = !DILocation(line: 489, column: 39, scope: !1482, atomGroup: 34, atomRank: 1)
!1486 = !DILocation(line: 489, column: 20, scope: !1482)
!1487 = !DILocation(line: 489, column: 23, scope: !1482, atomGroup: 32, atomRank: 1)
!1488 = !DILocation(line: 489, column: 12, scope: !1482)
!1489 = !DILocation(line: 489, column: 15, scope: !1482, atomGroup: 31, atomRank: 1)
!1490 = !DILocation(line: 490, column: 12, scope: !1482)
!1491 = !DILocation(line: 490, column: 15, scope: !1482, atomGroup: 35, atomRank: 1)
!1492 = !DILocation(line: 0, scope: !1456)
!1493 = !DILocation(line: 492, column: 199, scope: !1344)
!1494 = !DILocation(line: 492, column: 194, scope: !1344)
!1495 = !DILocation(line: 492, column: 209, scope: !1344)
!1496 = !DILocation(line: 0, scope: !327, inlinedAt: !1497)
!1497 = distinct !DILocation(line: 492, column: 5, scope: !1344)
!1498 = !DILocation(line: 66, column: 8, scope: !327, inlinedAt: !1497)
!1499 = !DILocation(line: 66, column: 15, scope: !327, inlinedAt: !1497)
!1500 = !DILocation(line: 66, column: 15, scope: !327, inlinedAt: !1497, atomGroup: 1, atomRank: 1)
!1501 = !DILocation(line: 67, column: 8, scope: !327, inlinedAt: !1497)
!1502 = !DILocation(line: 67, column: 15, scope: !327, inlinedAt: !1497, atomGroup: 2, atomRank: 1)
!1503 = !DILocation(line: 68, column: 12, scope: !327, inlinedAt: !1497)
!1504 = !DILocation(line: 68, column: 19, scope: !327, inlinedAt: !1497, atomGroup: 3, atomRank: 1)
!1505 = !DILocation(line: 493, column: 1, scope: !1344, atomGroup: 36, atomRank: 1)
!1506 = !DISubprogram(name: "memset", scope: !89, file: !89, line: 348, type: !1507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{!213, !213, !138, !12}
!1509 = !DISubprogram(name: "Port_Rand", scope: !89, file: !89, line: 347, type: !1510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1510 = !DISubroutineType(types: !1511)
!1511 = !{!138}
!1512 = distinct !DISubprogram(name: "EftBill_Term", scope: !328, file: !328, line: 496, type: !242, scopeLine: 496, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1513, keyInstructions: true)
!1513 = !{!1514, !1515}
!1514 = !DILocalVariable(name: "task", arg: 1, scope: !1512, file: !328, line: 496, type: !244)
!1515 = !DILocalVariable(name: "w", scope: !1512, file: !328, line: 497, type: !1352)
!1516 = !DILocation(line: 0, scope: !1512)
!1517 = !DILocation(line: 497, column: 40, scope: !1512)
!1518 = !DILocation(line: 497, column: 40, scope: !1512, atomGroup: 1, atomRank: 2)
!1519 = !DILocation(line: 499, column: 8, scope: !1512)
!1520 = !DILocation(line: 499, column: 14, scope: !1512, atomGroup: 2, atomRank: 1)
!1521 = !DILocation(line: 500, column: 1, scope: !1512, atomGroup: 3, atomRank: 1)
!1522 = distinct !DISubprogram(name: "EftBill_Update", scope: !328, file: !328, line: 504, type: !242, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1523, keyInstructions: true)
!1523 = !{!1524, !1525, !1526, !1527, !1528, !1529}
!1524 = !DILocalVariable(name: "task", arg: 1, scope: !1522, file: !328, line: 504, type: !244)
!1525 = !DILocalVariable(name: "w", scope: !1522, file: !328, line: 505, type: !1352)
!1526 = !DILocalVariable(name: "def", scope: !1522, file: !328, line: 506, type: !146)
!1527 = !DILocalVariable(name: "key", scope: !1522, file: !328, line: 507, type: !1355)
!1528 = !DILocalVariable(name: "r", scope: !1522, file: !328, line: 508, type: !37)
!1529 = !DILocalVariable(name: "k", scope: !1522, file: !328, line: 509, type: !37)
!1530 = !DILocation(line: 0, scope: !1522)
!1531 = !DILocation(line: 505, column: 40, scope: !1522)
!1532 = !DILocation(line: 505, column: 40, scope: !1522, atomGroup: 1, atomRank: 2)
!1533 = !DILocation(line: 506, column: 46, scope: !1522)
!1534 = !DILocation(line: 506, column: 46, scope: !1522, atomGroup: 2, atomRank: 2)
!1535 = !DILocation(line: 511, column: 42, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1522, file: !328, line: 511, column: 9)
!1537 = !DILocation(line: 511, column: 50, scope: !1536)
!1538 = !DILocation(line: 511, column: 47, scope: !1536)
!1539 = !DILocation(line: 511, column: 10, scope: !1536)
!1540 = !DILocation(line: 511, column: 10, scope: !1536, atomGroup: 3, atomRank: 2)
!1541 = !DILocation(line: 511, column: 9, scope: !1536, atomGroup: 3, atomRank: 1)
!1542 = !DILocation(line: 650, column: 12, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1522, file: !328, line: 650, column: 9)
!1544 = !DILocation(line: 512, column: 16, scope: !1545)
!1545 = distinct !DILexicalBlock(scope: !1546, file: !328, line: 512, column: 13)
!1546 = distinct !DILexicalBlock(scope: !1536, file: !328, line: 511, column: 57)
!1547 = !DILocation(line: 512, column: 22, scope: !1545, atomGroup: 4, atomRank: 2)
!1548 = !DILocation(line: 512, column: 22, scope: !1545, atomGroup: 4, atomRank: 1)
!1549 = !DILocation(line: 513, column: 23, scope: !1550, atomGroup: 5, atomRank: 2)
!1550 = distinct !DILexicalBlock(scope: !1545, file: !328, line: 512, column: 33)
!1551 = !DILocation(line: 514, column: 30, scope: !1550)
!1552 = !DILocation(line: 514, column: 40, scope: !1550)
!1553 = !DILocation(line: 514, column: 35, scope: !1550)
!1554 = !DILocation(line: 514, column: 16, scope: !1550)
!1555 = !DILocation(line: 514, column: 22, scope: !1550)
!1556 = !DILocation(line: 514, column: 22, scope: !1550, atomGroup: 6, atomRank: 2)
!1557 = !DILocation(line: 514, column: 22, scope: !1550, atomGroup: 6, atomRank: 1)
!1558 = !DILocation(line: 515, column: 24, scope: !1550, atomGroup: 7, atomRank: 2)
!1559 = !DILocation(line: 515, column: 22, scope: !1550, atomGroup: 7, atomRank: 1)
!1560 = !DILocation(line: 516, column: 25, scope: !1550)
!1561 = !DILocation(line: 516, column: 25, scope: !1550, atomGroup: 8, atomRank: 2)
!1562 = !DILocation(line: 516, column: 16, scope: !1550)
!1563 = !DILocation(line: 516, column: 18, scope: !1550, atomGroup: 8, atomRank: 1)
!1564 = !DILocation(line: 517, column: 25, scope: !1550)
!1565 = !DILocation(line: 517, column: 25, scope: !1550, atomGroup: 9, atomRank: 2)
!1566 = !DILocation(line: 517, column: 16, scope: !1550)
!1567 = !DILocation(line: 517, column: 18, scope: !1550, atomGroup: 9, atomRank: 1)
!1568 = !DILocation(line: 518, column: 22, scope: !1569)
!1569 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 518, column: 17)
!1570 = !DILocation(line: 518, column: 28, scope: !1569)
!1571 = !DILocation(line: 518, column: 28, scope: !1569, atomGroup: 10, atomRank: 2)
!1572 = !DILocation(line: 518, column: 28, scope: !1569, atomGroup: 10, atomRank: 1)
!1573 = !DILocation(line: 519, column: 26, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1575, file: !328, line: 519, column: 21)
!1575 = distinct !DILexicalBlock(scope: !1569, file: !328, line: 518, column: 33)
!1576 = !DILocation(line: 519, column: 37, scope: !1574, atomGroup: 11, atomRank: 2)
!1577 = !DILocation(line: 519, column: 37, scope: !1574, atomGroup: 11, atomRank: 1)
!1578 = !DILocation(line: 520, column: 28, scope: !1579)
!1579 = distinct !DILexicalBlock(scope: !1574, file: !328, line: 519, column: 47)
!1580 = !DILocation(line: 520, column: 40, scope: !1579, atomGroup: 12, atomRank: 2)
!1581 = !DILocation(line: 521, column: 30, scope: !1579)
!1582 = !DILocation(line: 521, column: 44, scope: !1579)
!1583 = !DILocation(line: 521, column: 54, scope: !1579)
!1584 = !DILocation(line: 521, column: 37, scope: !1579, atomGroup: 13, atomRank: 2)
!1585 = !DILocation(line: 522, column: 26, scope: !1579, atomGroup: 14, atomRank: 2)
!1586 = !DILocation(line: 522, column: 26, scope: !1579, atomGroup: 14, atomRank: 1)
!1587 = !DILocation(line: 523, column: 30, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1579, file: !328, line: 523, column: 25)
!1589 = !DILocation(line: 523, column: 36, scope: !1588)
!1590 = !DILocation(line: 523, column: 36, scope: !1588, atomGroup: 15, atomRank: 2)
!1591 = !DILocation(line: 523, column: 25, scope: !1588, atomGroup: 15, atomRank: 1)
!1592 = !DILocation(line: 524, column: 40, scope: !1593, atomGroup: 16, atomRank: 2)
!1593 = distinct !DILexicalBlock(scope: !1588, file: !328, line: 523, column: 46)
!1594 = !DILocation(line: 524, column: 40, scope: !1593, atomGroup: 16, atomRank: 1)
!1595 = !DILocation(line: 525, column: 45, scope: !1596, atomGroup: 17, atomRank: 2)
!1596 = distinct !DILexicalBlock(scope: !1593, file: !328, line: 525, column: 29)
!1597 = !DILocation(line: 525, column: 45, scope: !1596, atomGroup: 17, atomRank: 1)
!1598 = !DILocation(line: 526, column: 44, scope: !1599, atomGroup: 18, atomRank: 1)
!1599 = distinct !DILexicalBlock(scope: !1596, file: !328, line: 525, column: 64)
!1600 = !DILocation(line: 527, column: 38, scope: !1599, atomGroup: 19, atomRank: 2)
!1601 = !DILocation(line: 528, column: 25, scope: !1599)
!1602 = !DILocation(line: 530, column: 40, scope: !1603, atomGroup: 20, atomRank: 2)
!1603 = distinct !DILexicalBlock(scope: !1588, file: !328, line: 529, column: 28)
!1604 = !DILocation(line: 530, column: 40, scope: !1603, atomGroup: 20, atomRank: 1)
!1605 = !DILocation(line: 531, column: 44, scope: !1606, atomGroup: 21, atomRank: 2)
!1606 = distinct !DILexicalBlock(scope: !1603, file: !328, line: 531, column: 29)
!1607 = !DILocation(line: 531, column: 44, scope: !1606, atomGroup: 21, atomRank: 1)
!1608 = !DILocation(line: 532, column: 44, scope: !1609, atomGroup: 22, atomRank: 1)
!1609 = distinct !DILexicalBlock(scope: !1606, file: !328, line: 531, column: 55)
!1610 = !DILocation(line: 533, column: 38, scope: !1609, atomGroup: 23, atomRank: 2)
!1611 = !DILocation(line: 534, column: 25, scope: !1609)
!1612 = !DILocation(line: 0, scope: !1588)
!1613 = !DILocation(line: 537, column: 26, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1575, file: !328, line: 537, column: 21)
!1615 = !DILocation(line: 537, column: 37, scope: !1614, atomGroup: 24, atomRank: 2)
!1616 = !DILocation(line: 537, column: 37, scope: !1614, atomGroup: 24, atomRank: 1)
!1617 = !DILocation(line: 538, column: 28, scope: !1618)
!1618 = distinct !DILexicalBlock(scope: !1614, file: !328, line: 537, column: 47)
!1619 = !DILocation(line: 538, column: 40, scope: !1618, atomGroup: 25, atomRank: 2)
!1620 = !DILocation(line: 539, column: 30, scope: !1618)
!1621 = !DILocation(line: 539, column: 44, scope: !1618)
!1622 = !DILocation(line: 539, column: 54, scope: !1618)
!1623 = !DILocation(line: 539, column: 37, scope: !1618, atomGroup: 26, atomRank: 2)
!1624 = !DILocation(line: 540, column: 26, scope: !1618, atomGroup: 27, atomRank: 2)
!1625 = !DILocation(line: 541, column: 30, scope: !1626)
!1626 = distinct !DILexicalBlock(scope: !1618, file: !328, line: 541, column: 25)
!1627 = !DILocation(line: 541, column: 36, scope: !1626)
!1628 = !DILocation(line: 541, column: 36, scope: !1626, atomGroup: 28, atomRank: 2)
!1629 = !DILocation(line: 541, column: 25, scope: !1626, atomGroup: 28, atomRank: 1)
!1630 = !DILocation(line: 542, column: 40, scope: !1631, atomGroup: 29, atomRank: 2)
!1631 = distinct !DILexicalBlock(scope: !1626, file: !328, line: 541, column: 46)
!1632 = !DILocation(line: 542, column: 40, scope: !1631, atomGroup: 29, atomRank: 1)
!1633 = !DILocation(line: 543, column: 45, scope: !1634, atomGroup: 30, atomRank: 2)
!1634 = distinct !DILexicalBlock(scope: !1631, file: !328, line: 543, column: 29)
!1635 = !DILocation(line: 543, column: 45, scope: !1634, atomGroup: 30, atomRank: 1)
!1636 = !DILocation(line: 544, column: 44, scope: !1637, atomGroup: 31, atomRank: 1)
!1637 = distinct !DILexicalBlock(scope: !1634, file: !328, line: 543, column: 64)
!1638 = !DILocation(line: 545, column: 38, scope: !1637, atomGroup: 32, atomRank: 2)
!1639 = !DILocation(line: 546, column: 25, scope: !1637)
!1640 = !DILocation(line: 548, column: 40, scope: !1641, atomGroup: 33, atomRank: 2)
!1641 = distinct !DILexicalBlock(scope: !1626, file: !328, line: 547, column: 28)
!1642 = !DILocation(line: 548, column: 40, scope: !1641, atomGroup: 33, atomRank: 1)
!1643 = !DILocation(line: 549, column: 44, scope: !1644, atomGroup: 34, atomRank: 2)
!1644 = distinct !DILexicalBlock(scope: !1641, file: !328, line: 549, column: 29)
!1645 = !DILocation(line: 549, column: 44, scope: !1644, atomGroup: 34, atomRank: 1)
!1646 = !DILocation(line: 550, column: 44, scope: !1647, atomGroup: 35, atomRank: 1)
!1647 = distinct !DILexicalBlock(scope: !1644, file: !328, line: 549, column: 55)
!1648 = !DILocation(line: 551, column: 38, scope: !1647, atomGroup: 36, atomRank: 2)
!1649 = !DILocation(line: 552, column: 25, scope: !1647)
!1650 = !DILocation(line: 0, scope: !1626)
!1651 = !DILocation(line: 556, column: 28, scope: !1550)
!1652 = !DILocation(line: 557, column: 18, scope: !1550)
!1653 = !DILocation(line: 556, column: 18, scope: !1550)
!1654 = !DILocation(line: 556, column: 18, scope: !1550, atomGroup: 37, atomRank: 2)
!1655 = !DILocation(line: 556, column: 18, scope: !1550, atomGroup: 37, atomRank: 1)
!1656 = !DILocation(line: 557, column: 18, scope: !1550, atomGroup: 38, atomRank: 2)
!1657 = !DILocation(line: 557, column: 18, scope: !1550, atomGroup: 38, atomRank: 1)
!1658 = !DILocation(line: 558, column: 22, scope: !1659)
!1659 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 558, column: 17)
!1660 = !DILocation(line: 558, column: 28, scope: !1659)
!1661 = !DILocation(line: 558, column: 28, scope: !1659, atomGroup: 39, atomRank: 2)
!1662 = !DILocation(line: 558, column: 28, scope: !1659, atomGroup: 39, atomRank: 1)
!1663 = !DILocation(line: 559, column: 34, scope: !1664)
!1664 = distinct !DILexicalBlock(scope: !1659, file: !328, line: 558, column: 33)
!1665 = !DILocation(line: 559, column: 47, scope: !1664)
!1666 = !DILocation(line: 559, column: 40, scope: !1664)
!1667 = !DILocation(line: 559, column: 25, scope: !1664)
!1668 = !DILocation(line: 559, column: 58, scope: !1664)
!1669 = !DILocation(line: 559, column: 53, scope: !1664, atomGroup: 40, atomRank: 2)
!1670 = !DILocation(line: 559, column: 20, scope: !1664)
!1671 = !DILocation(line: 559, column: 23, scope: !1664, atomGroup: 40, atomRank: 1)
!1672 = !DILocation(line: 560, column: 31, scope: !1664, atomGroup: 41, atomRank: 2)
!1673 = !DILocation(line: 560, column: 20, scope: !1664)
!1674 = !DILocation(line: 560, column: 23, scope: !1664, atomGroup: 41, atomRank: 1)
!1675 = !DILocation(line: 561, column: 47, scope: !1664)
!1676 = !DILocation(line: 561, column: 40, scope: !1664)
!1677 = !DILocation(line: 561, column: 25, scope: !1664)
!1678 = !DILocation(line: 561, column: 58, scope: !1664)
!1679 = !DILocation(line: 561, column: 53, scope: !1664, atomGroup: 42, atomRank: 2)
!1680 = !DILocation(line: 561, column: 20, scope: !1664)
!1681 = !DILocation(line: 561, column: 23, scope: !1664, atomGroup: 42, atomRank: 1)
!1682 = !DILocation(line: 562, column: 31, scope: !1664, atomGroup: 43, atomRank: 2)
!1683 = !DILocation(line: 562, column: 20, scope: !1664)
!1684 = !DILocation(line: 562, column: 23, scope: !1664, atomGroup: 43, atomRank: 1)
!1685 = !DILocation(line: 563, column: 20, scope: !1664)
!1686 = !DILocation(line: 563, column: 31, scope: !1664)
!1687 = !DILocation(line: 563, column: 31, scope: !1664, atomGroup: 44, atomRank: 2)
!1688 = !DILocation(line: 563, column: 31, scope: !1664, atomGroup: 44, atomRank: 1)
!1689 = !DILocation(line: 564, column: 24, scope: !1690)
!1690 = distinct !DILexicalBlock(scope: !1664, file: !328, line: 564, column: 21)
!1691 = !DILocation(line: 564, column: 34, scope: !1690, atomGroup: 45, atomRank: 2)
!1692 = !DILocation(line: 564, column: 34, scope: !1690, atomGroup: 45, atomRank: 1)
!1693 = !DILocation(line: 565, column: 35, scope: !1694, atomGroup: 46, atomRank: 2)
!1694 = distinct !DILexicalBlock(scope: !1690, file: !328, line: 564, column: 52)
!1695 = !DILocation(line: 565, column: 35, scope: !1694, atomGroup: 46, atomRank: 1)
!1696 = !DILocation(line: 566, column: 29, scope: !1694, atomGroup: 47, atomRank: 2)
!1697 = !DILocation(line: 567, column: 25, scope: !1698)
!1698 = distinct !DILexicalBlock(scope: !1694, file: !328, line: 567, column: 25)
!1699 = !DILocation(line: 567, column: 40, scope: !1698)
!1700 = !DILocation(line: 567, column: 34, scope: !1698, atomGroup: 48, atomRank: 2)
!1701 = !DILocation(line: 567, column: 34, scope: !1698, atomGroup: 48, atomRank: 1)
!1702 = !DILocation(line: 0, scope: !1698)
!1703 = !DILocation(line: 572, column: 159, scope: !1550)
!1704 = !DILocation(line: 572, column: 155, scope: !1550)
!1705 = !DILocation(line: 572, column: 166, scope: !1550)
!1706 = !DILocation(line: 572, column: 13, scope: !1550)
!1707 = !DILocation(line: 573, column: 22, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 573, column: 17)
!1709 = !DILocation(line: 573, column: 28, scope: !1708)
!1710 = !DILocation(line: 573, column: 28, scope: !1708, atomGroup: 50, atomRank: 2)
!1711 = !DILocation(line: 573, column: 17, scope: !1708, atomGroup: 50, atomRank: 1)
!1712 = !DILocation(line: 574, column: 24, scope: !1713)
!1713 = distinct !DILexicalBlock(scope: !1708, file: !328, line: 573, column: 37)
!1714 = !DILocation(line: 574, column: 36, scope: !1713)
!1715 = !DILocation(line: 574, column: 31, scope: !1713, atomGroup: 51, atomRank: 2)
!1716 = !DILocation(line: 575, column: 27, scope: !1713, atomGroup: 52, atomRank: 2)
!1717 = !DILocation(line: 575, column: 27, scope: !1713, atomGroup: 52, atomRank: 1)
!1718 = !DILocation(line: 576, column: 26, scope: !1713)
!1719 = !DILocation(line: 576, column: 28, scope: !1713)
!1720 = !DILocation(line: 576, column: 28, scope: !1713, atomGroup: 53, atomRank: 2)
!1721 = !DILocation(line: 576, column: 28, scope: !1713, atomGroup: 53, atomRank: 1)
!1722 = !DILocation(line: 577, column: 34, scope: !1723, atomGroup: 54, atomRank: 2)
!1723 = distinct !DILexicalBlock(scope: !1713, file: !328, line: 577, column: 21)
!1724 = !DILocation(line: 577, column: 34, scope: !1723, atomGroup: 54, atomRank: 1)
!1725 = !DILocation(line: 578, column: 30, scope: !1726, atomGroup: 55, atomRank: 2)
!1726 = distinct !DILexicalBlock(scope: !1723, file: !328, line: 577, column: 48)
!1727 = !DILocation(line: 578, column: 30, scope: !1726, atomGroup: 55, atomRank: 1)
!1728 = !DILocation(line: 579, column: 45, scope: !1726)
!1729 = !DILocation(line: 579, column: 45, scope: !1726, atomGroup: 56, atomRank: 2)
!1730 = !DILocation(line: 579, column: 32, scope: !1726, atomGroup: 56, atomRank: 1)
!1731 = !DILocation(line: 580, column: 17, scope: !1726)
!1732 = !DILocation(line: 582, column: 21, scope: !1733)
!1733 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 582, column: 17)
!1734 = !DILocation(line: 582, column: 27, scope: !1733)
!1735 = !DILocation(line: 582, column: 27, scope: !1733, atomGroup: 57, atomRank: 2)
!1736 = !DILocation(line: 582, column: 34, scope: !1733, atomGroup: 57, atomRank: 1)
!1737 = !DILocation(line: 582, column: 40, scope: !1733)
!1738 = !DILocation(line: 582, column: 49, scope: !1733, atomGroup: 58, atomRank: 2)
!1739 = !DILocation(line: 582, column: 34, scope: !1733, atomGroup: 58, atomRank: 1)
!1740 = !DILocation(line: 583, column: 32, scope: !1741)
!1741 = distinct !DILexicalBlock(scope: !1742, file: !328, line: 583, column: 21)
!1742 = distinct !DILexicalBlock(scope: !1733, file: !328, line: 582, column: 60)
!1743 = !DILocation(line: 583, column: 32, scope: !1741, atomGroup: 59, atomRank: 2)
!1744 = !DILocation(line: 583, column: 21, scope: !1741, atomGroup: 59, atomRank: 1)
!1745 = !DILocation(line: 584, column: 28, scope: !1746)
!1746 = distinct !DILexicalBlock(scope: !1741, file: !328, line: 583, column: 41)
!1747 = !DILocation(line: 584, column: 41, scope: !1746)
!1748 = !DILocation(line: 584, column: 36, scope: !1746, atomGroup: 60, atomRank: 2)
!1749 = !DILocation(line: 585, column: 32, scope: !1746, atomGroup: 61, atomRank: 2)
!1750 = !DILocation(line: 585, column: 32, scope: !1746, atomGroup: 61, atomRank: 1)
!1751 = !DILocation(line: 586, column: 30, scope: !1746)
!1752 = !DILocation(line: 586, column: 32, scope: !1746)
!1753 = !DILocation(line: 586, column: 32, scope: !1746, atomGroup: 62, atomRank: 2)
!1754 = !DILocation(line: 586, column: 32, scope: !1746, atomGroup: 62, atomRank: 1)
!1755 = !DILocation(line: 587, column: 36, scope: !1756, atomGroup: 63, atomRank: 2)
!1756 = distinct !DILexicalBlock(scope: !1746, file: !328, line: 587, column: 25)
!1757 = !DILocation(line: 587, column: 36, scope: !1756, atomGroup: 63, atomRank: 1)
!1758 = !DILocation(line: 588, column: 36, scope: !1759, atomGroup: 64, atomRank: 1)
!1759 = distinct !DILexicalBlock(scope: !1756, file: !328, line: 587, column: 47)
!1760 = !DILocation(line: 589, column: 34, scope: !1759, atomGroup: 65, atomRank: 2)
!1761 = !DILocation(line: 589, column: 34, scope: !1759, atomGroup: 65, atomRank: 1)
!1762 = !DILocation(line: 590, column: 21, scope: !1759)
!1763 = !DILocation(line: 592, column: 30, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1741, file: !328, line: 591, column: 24)
!1765 = !DILocation(line: 592, column: 32, scope: !1764, atomGroup: 66, atomRank: 1)
!1766 = !DILocation(line: 595, column: 23, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 595, column: 17)
!1768 = !DILocation(line: 595, column: 29, scope: !1767)
!1769 = !DILocation(line: 595, column: 29, scope: !1767, atomGroup: 67, atomRank: 2)
!1770 = !DILocation(line: 595, column: 37, scope: !1767, atomGroup: 67, atomRank: 1)
!1771 = !DILocation(line: 595, column: 45, scope: !1767)
!1772 = !DILocation(line: 595, column: 58, scope: !1767, atomGroup: 68, atomRank: 2)
!1773 = !DILocation(line: 595, column: 37, scope: !1767, atomGroup: 68, atomRank: 1)
!1774 = !DILocation(line: 596, column: 24, scope: !1775)
!1775 = distinct !DILexicalBlock(scope: !1767, file: !328, line: 595, column: 68)
!1776 = !DILocation(line: 596, column: 38, scope: !1775, atomGroup: 69, atomRank: 2)
!1777 = !DILocation(line: 597, column: 26, scope: !1775)
!1778 = !DILocation(line: 597, column: 21, scope: !1775)
!1779 = !DILocation(line: 597, column: 45, scope: !1775)
!1780 = !DILocation(line: 597, column: 40, scope: !1775)
!1781 = !DILocation(line: 597, column: 60, scope: !1775)
!1782 = !DILocation(line: 597, column: 38, scope: !1775, atomGroup: 70, atomRank: 2)
!1783 = !DILocation(line: 598, column: 28, scope: !1775)
!1784 = !DILocation(line: 598, column: 28, scope: !1775, atomGroup: 71, atomRank: 2)
!1785 = !DILocation(line: 598, column: 28, scope: !1775, atomGroup: 71, atomRank: 1)
!1786 = !DILocation(line: 599, column: 21, scope: !1775)
!1787 = !DILocation(line: 599, column: 40, scope: !1775)
!1788 = !DILocation(line: 599, column: 60, scope: !1775)
!1789 = !DILocation(line: 599, column: 38, scope: !1775, atomGroup: 72, atomRank: 2)
!1790 = !DILocation(line: 600, column: 26, scope: !1775)
!1791 = !DILocation(line: 600, column: 28, scope: !1775)
!1792 = !DILocation(line: 600, column: 28, scope: !1775, atomGroup: 73, atomRank: 2)
!1793 = !DILocation(line: 600, column: 28, scope: !1775, atomGroup: 73, atomRank: 1)
!1794 = !DILocation(line: 601, column: 21, scope: !1775)
!1795 = !DILocation(line: 601, column: 40, scope: !1775)
!1796 = !DILocation(line: 601, column: 60, scope: !1775)
!1797 = !DILocation(line: 601, column: 38, scope: !1775, atomGroup: 74, atomRank: 2)
!1798 = !DILocation(line: 602, column: 26, scope: !1775)
!1799 = !DILocation(line: 602, column: 28, scope: !1775)
!1800 = !DILocation(line: 602, column: 28, scope: !1775, atomGroup: 75, atomRank: 2)
!1801 = !DILocation(line: 602, column: 28, scope: !1775, atomGroup: 75, atomRank: 1)
!1802 = !DILocation(line: 603, column: 32, scope: !1803)
!1803 = distinct !DILexicalBlock(scope: !1775, file: !328, line: 603, column: 21)
!1804 = !DILocation(line: 603, column: 32, scope: !1803, atomGroup: 76, atomRank: 2)
!1805 = !DILocation(line: 603, column: 21, scope: !1803, atomGroup: 76, atomRank: 1)
!1806 = !DILocation(line: 604, column: 38, scope: !1807, atomGroup: 77, atomRank: 2)
!1807 = distinct !DILexicalBlock(scope: !1803, file: !328, line: 603, column: 42)
!1808 = !DILocation(line: 604, column: 38, scope: !1807, atomGroup: 77, atomRank: 1)
!1809 = !DILocation(line: 605, column: 43, scope: !1810, atomGroup: 78, atomRank: 2)
!1810 = distinct !DILexicalBlock(scope: !1807, file: !328, line: 605, column: 25)
!1811 = !DILocation(line: 605, column: 43, scope: !1810, atomGroup: 78, atomRank: 1)
!1812 = !DILocation(line: 606, column: 42, scope: !1813, atomGroup: 79, atomRank: 1)
!1813 = distinct !DILexicalBlock(scope: !1810, file: !328, line: 605, column: 64)
!1814 = !DILocation(line: 607, column: 34, scope: !1813, atomGroup: 80, atomRank: 2)
!1815 = !DILocation(line: 608, column: 21, scope: !1813)
!1816 = !DILocation(line: 610, column: 38, scope: !1817, atomGroup: 81, atomRank: 2)
!1817 = distinct !DILexicalBlock(scope: !1803, file: !328, line: 609, column: 24)
!1818 = !DILocation(line: 610, column: 38, scope: !1817, atomGroup: 81, atomRank: 1)
!1819 = !DILocation(line: 611, column: 42, scope: !1820, atomGroup: 82, atomRank: 2)
!1820 = distinct !DILexicalBlock(scope: !1817, file: !328, line: 611, column: 25)
!1821 = !DILocation(line: 611, column: 42, scope: !1820, atomGroup: 82, atomRank: 1)
!1822 = !DILocation(line: 612, column: 42, scope: !1823, atomGroup: 83, atomRank: 1)
!1823 = distinct !DILexicalBlock(scope: !1820, file: !328, line: 611, column: 53)
!1824 = !DILocation(line: 613, column: 34, scope: !1823, atomGroup: 84, atomRank: 2)
!1825 = !DILocation(line: 614, column: 21, scope: !1823)
!1826 = !DILocation(line: 617, column: 26, scope: !1827)
!1827 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 617, column: 17)
!1828 = !DILocation(line: 617, column: 28, scope: !1827, atomGroup: 85, atomRank: 2)
!1829 = !DILocation(line: 617, column: 38, scope: !1827, atomGroup: 85, atomRank: 1)
!1830 = !DILocation(line: 617, column: 44, scope: !1827)
!1831 = !DILocation(line: 617, column: 46, scope: !1827, atomGroup: 86, atomRank: 2)
!1832 = !DILocation(line: 617, column: 56, scope: !1827, atomGroup: 86, atomRank: 1)
!1833 = !DILocation(line: 617, column: 62, scope: !1827)
!1834 = !DILocation(line: 617, column: 64, scope: !1827, atomGroup: 87, atomRank: 2)
!1835 = !DILocation(line: 617, column: 56, scope: !1827, atomGroup: 87, atomRank: 1)
!1836 = !DILocation(line: 618, column: 26, scope: !1837, atomGroup: 88, atomRank: 2)
!1837 = distinct !DILexicalBlock(scope: !1827, file: !328, line: 617, column: 75)
!1838 = !DILocation(line: 619, column: 13, scope: !1837)
!1839 = !DILocation(line: 620, column: 26, scope: !1840, atomGroup: 89, atomRank: 2)
!1840 = distinct !DILexicalBlock(scope: !1827, file: !328, line: 619, column: 20)
!1841 = !DILocation(line: 0, scope: !1827)
!1842 = !DILocation(line: 622, column: 23, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 622, column: 17)
!1844 = !DILocation(line: 622, column: 29, scope: !1843)
!1845 = !DILocation(line: 622, column: 29, scope: !1843, atomGroup: 90, atomRank: 2)
!1846 = !DILocation(line: 622, column: 34, scope: !1843, atomGroup: 90, atomRank: 1)
!1847 = !DILocation(line: 622, column: 40, scope: !1843)
!1848 = !DILocation(line: 622, column: 55, scope: !1843)
!1849 = !DILocation(line: 622, column: 49, scope: !1843, atomGroup: 91, atomRank: 2)
!1850 = !DILocation(line: 622, column: 34, scope: !1843, atomGroup: 91, atomRank: 1)
!1851 = !DILocation(line: 623, column: 151, scope: !1852)
!1852 = distinct !DILexicalBlock(scope: !1843, file: !328, line: 622, column: 64)
!1853 = !DILocation(line: 623, column: 17, scope: !1852)
!1854 = !DILocation(line: 624, column: 29, scope: !1852)
!1855 = !DILocation(line: 624, column: 29, scope: !1852, atomGroup: 92, atomRank: 2)
!1856 = !DILocation(line: 624, column: 29, scope: !1852, atomGroup: 92, atomRank: 1)
!1857 = !DILocation(line: 625, column: 24, scope: !1858)
!1858 = distinct !DILexicalBlock(scope: !1852, file: !328, line: 625, column: 21)
!1859 = !DILocation(line: 625, column: 32, scope: !1858, atomGroup: 93, atomRank: 2)
!1860 = !DILocation(line: 625, column: 32, scope: !1858, atomGroup: 93, atomRank: 1)
!1861 = !DILocation(line: 626, column: 21, scope: !1862)
!1862 = distinct !DILexicalBlock(scope: !1858, file: !328, line: 625, column: 48)
!1863 = !DILocation(line: 627, column: 17, scope: !1862)
!1864 = !DILocation(line: 629, column: 22, scope: !1865)
!1865 = distinct !DILexicalBlock(scope: !1550, file: !328, line: 629, column: 17)
!1866 = !DILocation(line: 629, column: 28, scope: !1865)
!1867 = !DILocation(line: 629, column: 28, scope: !1865, atomGroup: 94, atomRank: 2)
!1868 = !DILocation(line: 629, column: 17, scope: !1865, atomGroup: 94, atomRank: 1)
!1869 = !DILocation(line: 630, column: 20, scope: !1870)
!1870 = distinct !DILexicalBlock(scope: !1865, file: !328, line: 629, column: 37)
!1871 = !DILocation(line: 630, column: 25, scope: !1870)
!1872 = !DILocation(line: 630, column: 25, scope: !1870, atomGroup: 95, atomRank: 2)
!1873 = !DILocation(line: 630, column: 25, scope: !1870, atomGroup: 95, atomRank: 1)
!1874 = !DILocation(line: 631, column: 29, scope: !1875, atomGroup: 96, atomRank: 2)
!1875 = distinct !DILexicalBlock(scope: !1870, file: !328, line: 631, column: 21)
!1876 = !DILocation(line: 631, column: 29, scope: !1875, atomGroup: 96, atomRank: 1)
!1877 = !DILocation(line: 632, column: 30, scope: !1878, atomGroup: 97, atomRank: 2)
!1878 = distinct !DILexicalBlock(scope: !1875, file: !328, line: 631, column: 40)
!1879 = !DILocation(line: 632, column: 30, scope: !1878, atomGroup: 97, atomRank: 1)
!1880 = !DILocation(line: 633, column: 28, scope: !1881)
!1881 = distinct !DILexicalBlock(scope: !1878, file: !328, line: 633, column: 25)
!1882 = !DILocation(line: 633, column: 34, scope: !1881, atomGroup: 98, atomRank: 2)
!1883 = !DILocation(line: 633, column: 34, scope: !1881, atomGroup: 98, atomRank: 1)
!1884 = !DILocation(line: 634, column: 34, scope: !1885, atomGroup: 99, atomRank: 2)
!1885 = distinct !DILexicalBlock(scope: !1881, file: !328, line: 633, column: 44)
!1886 = !DILocation(line: 634, column: 34, scope: !1885, atomGroup: 99, atomRank: 1)
!1887 = !DILocation(line: 635, column: 21, scope: !1885)
!1888 = !DILocation(line: 639, column: 22, scope: !1889, atomGroup: 100, atomRank: 2)
!1889 = distinct !DILexicalBlock(scope: !1545, file: !328, line: 638, column: 16)
!1890 = !DILocation(line: 639, column: 22, scope: !1889, atomGroup: 100, atomRank: 1)
!1891 = !DILocation(line: 641, column: 16, scope: !1892)
!1892 = distinct !DILexicalBlock(scope: !1546, file: !328, line: 641, column: 13)
!1893 = !DILocation(line: 641, column: 22, scope: !1892)
!1894 = !DILocation(line: 641, column: 22, scope: !1892, atomGroup: 101, atomRank: 2)
!1895 = !DILocation(line: 641, column: 22, scope: !1892, atomGroup: 101, atomRank: 1)
!1896 = !DILocation(line: 642, column: 20, scope: !1897)
!1897 = distinct !DILexicalBlock(scope: !1898, file: !328, line: 642, column: 17)
!1898 = distinct !DILexicalBlock(scope: !1892, file: !328, line: 641, column: 29)
!1899 = !DILocation(line: 642, column: 29, scope: !1897, atomGroup: 102, atomRank: 2)
!1900 = !DILocation(line: 642, column: 29, scope: !1897, atomGroup: 102, atomRank: 1)
!1901 = !DILocation(line: 643, column: 29, scope: !1902, atomGroup: 103, atomRank: 2)
!1902 = distinct !DILexicalBlock(scope: !1897, file: !328, line: 642, column: 39)
!1903 = !DILocation(line: 643, column: 29, scope: !1902, atomGroup: 103, atomRank: 1)
!1904 = !DILocation(line: 644, column: 13, scope: !1902)
!1905 = !DILocation(line: 645, column: 20, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1898, file: !328, line: 645, column: 17)
!1907 = !DILocation(line: 645, column: 29, scope: !1906, atomGroup: 104, atomRank: 2)
!1908 = !DILocation(line: 645, column: 39, scope: !1906, atomGroup: 104, atomRank: 1)
!1909 = !DILocation(line: 645, column: 51, scope: !1906)
!1910 = !DILocation(line: 645, column: 53, scope: !1906, atomGroup: 105, atomRank: 2)
!1911 = !DILocation(line: 645, column: 39, scope: !1906, atomGroup: 105, atomRank: 1)
!1912 = !DILocation(line: 646, column: 26, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1906, file: !328, line: 645, column: 64)
!1914 = !DILocation(line: 646, column: 26, scope: !1913, atomGroup: 106, atomRank: 2)
!1915 = !DILocation(line: 646, column: 26, scope: !1913, atomGroup: 106, atomRank: 1)
!1916 = !DILocation(line: 647, column: 13, scope: !1913)
!1917 = !DILocation(line: 650, column: 18, scope: !1543)
!1918 = !DILocation(line: 650, column: 18, scope: !1543, atomGroup: 107, atomRank: 2)
!1919 = !DILocation(line: 650, column: 18, scope: !1543, atomGroup: 107, atomRank: 1)
!1920 = !DILocation(line: 651, column: 9, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1543, file: !328, line: 650, column: 25)
!1922 = !DILocation(line: 652, column: 5, scope: !1921)
!1923 = !DILocation(line: 653, column: 169, scope: !1924)
!1924 = distinct !DILexicalBlock(scope: !1543, file: !328, line: 652, column: 12)
!1925 = !DILocation(line: 0, scope: !465, inlinedAt: !1926)
!1926 = distinct !DILocation(line: 653, column: 9, scope: !1924)
!1927 = !DILocation(line: 73, column: 16, scope: !474, inlinedAt: !1926)
!1928 = !DILocation(line: 73, column: 21, scope: !474, inlinedAt: !1926)
!1929 = !DILocation(line: 73, column: 41, scope: !474, inlinedAt: !1926)
!1930 = !DILocation(line: 73, column: 33, scope: !474, inlinedAt: !1926)
!1931 = !DILocation(line: 73, column: 28, scope: !474, inlinedAt: !1926)
!1932 = !DILocation(line: 73, column: 28, scope: !474, inlinedAt: !1926, atomGroup: 1, atomRank: 2)
!1933 = !DILocation(line: 0, scope: !474, inlinedAt: !1926)
!1934 = !DILocation(line: 73, column: 9, scope: !474, inlinedAt: !1926, atomGroup: 1, atomRank: 1)
!1935 = !DILocation(line: 74, column: 42, scope: !483, inlinedAt: !1926)
!1936 = !DILocation(line: 74, column: 21, scope: !483, inlinedAt: !1926, atomGroup: 2, atomRank: 2)
!1937 = !DILocation(line: 74, column: 19, scope: !483, inlinedAt: !1926, atomGroup: 2, atomRank: 1)
!1938 = !DILocation(line: 75, column: 47, scope: !483, inlinedAt: !1926)
!1939 = !DILocation(line: 75, column: 27, scope: !483, inlinedAt: !1926)
!1940 = !DILocation(line: 75, column: 53, scope: !483, inlinedAt: !1926)
!1941 = !DILocation(line: 75, column: 19, scope: !483, inlinedAt: !1926)
!1942 = !DILocation(line: 75, column: 19, scope: !483, inlinedAt: !1926, atomGroup: 3, atomRank: 2)
!1943 = !DILocation(line: 75, column: 19, scope: !483, inlinedAt: !1926, atomGroup: 3, atomRank: 1)
!1944 = !DILocation(line: 76, column: 14, scope: !483, inlinedAt: !1926)
!1945 = !DILocation(line: 76, column: 26, scope: !483, inlinedAt: !1926)
!1946 = !DILocation(line: 76, column: 9, scope: !483, inlinedAt: !1926)
!1947 = !DILocation(line: 76, column: 39, scope: !483, inlinedAt: !1926, atomGroup: 4, atomRank: 1)
!1948 = !DILocation(line: 77, column: 39, scope: !483, inlinedAt: !1926)
!1949 = !DILocation(line: 77, column: 31, scope: !483, inlinedAt: !1926)
!1950 = !DILocation(line: 77, column: 14, scope: !483, inlinedAt: !1926)
!1951 = !DILocation(line: 77, column: 19, scope: !483, inlinedAt: !1926)
!1952 = !DILocation(line: 77, column: 26, scope: !483, inlinedAt: !1926)
!1953 = !DILocation(line: 77, column: 26, scope: !483, inlinedAt: !1926, atomGroup: 5, atomRank: 2)
!1954 = !DILocation(line: 77, column: 26, scope: !483, inlinedAt: !1926, atomGroup: 5, atomRank: 1)
!1955 = !DILocation(line: 78, column: 5, scope: !483, inlinedAt: !1926)
!1956 = !DILocation(line: 79, column: 21, scope: !505, inlinedAt: !1926)
!1957 = !DILocation(line: 79, column: 46, scope: !505, inlinedAt: !1926, atomGroup: 6, atomRank: 2)
!1958 = !DILocation(line: 79, column: 19, scope: !505, inlinedAt: !1926, atomGroup: 6, atomRank: 1)
!1959 = !DILocation(line: 655, column: 1, scope: !1522, atomGroup: 108, atomRank: 1)
!1960 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !89, file: !89, line: 385, type: !1961, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1961 = !DISubroutineType(types: !1962)
!1962 = !{!138, !138, !138}
!1963 = !DISubprogram(name: "EftMath_WrapAngle", scope: !89, file: !89, line: 367, type: !1964, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1964 = !DISubroutineType(types: !1965)
!1965 = !{!37, !37}
!1966 = !DISubprogram(name: "BtlTask_SetDead", scope: !89, file: !89, line: 382, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1967 = distinct !DISubprogram(name: "EftBill_PostUpdate", scope: !328, file: !328, line: 658, type: !242, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1968, keyInstructions: true)
!1968 = !{!1969}
!1969 = !DILocalVariable(name: "task", arg: 1, scope: !1967, file: !328, line: 658, type: !244)
!1970 = !DILocation(line: 0, scope: !1967)
!1971 = !DILocation(line: 659, column: 1, scope: !1967, atomGroup: 1, atomRank: 1)
!1972 = distinct !DISubprogram(name: "EftBill_Reset", scope: !328, file: !328, line: 662, type: !242, scopeLine: 662, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1973, keyInstructions: true)
!1973 = !{!1974}
!1974 = !DILocalVariable(name: "task", arg: 1, scope: !1972, file: !328, line: 662, type: !244)
!1975 = !DILocation(line: 0, scope: !1972)
!1976 = !DILocation(line: 663, column: 5, scope: !1972)
!1977 = !DILocation(line: 664, column: 1, scope: !1972, atomGroup: 1, atomRank: 1)
!1978 = distinct !DISubprogram(name: "EftBill_Draw", scope: !328, file: !328, line: 667, type: !242, scopeLine: 667, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1979, keyInstructions: true)
!1979 = !{!1980, !1981, !1982}
!1980 = !DILocalVariable(name: "task", arg: 1, scope: !1978, file: !328, line: 667, type: !244)
!1981 = !DILocalVariable(name: "w", scope: !1978, file: !328, line: 668, type: !1352)
!1982 = !DILocalVariable(name: "def", scope: !1978, file: !328, line: 669, type: !146)
!1983 = !DILocation(line: 0, scope: !1978)
!1984 = !DILocation(line: 668, column: 40, scope: !1978)
!1985 = !DILocation(line: 668, column: 40, scope: !1978, atomGroup: 1, atomRank: 2)
!1986 = !DILocation(line: 669, column: 46, scope: !1978)
!1987 = !DILocation(line: 669, column: 46, scope: !1978, atomGroup: 2, atomRank: 2)
!1988 = !DILocation(line: 671, column: 40, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1978, file: !328, line: 671, column: 9)
!1990 = !DILocation(line: 671, column: 48, scope: !1989)
!1991 = !DILocation(line: 671, column: 45, scope: !1989)
!1992 = !DILocation(line: 671, column: 9, scope: !1989)
!1993 = !DILocation(line: 671, column: 9, scope: !1989, atomGroup: 3, atomRank: 2)
!1994 = !DILocation(line: 671, column: 9, scope: !1989, atomGroup: 3, atomRank: 1)
!1995 = !DILocation(line: 674, column: 13, scope: !1996)
!1996 = distinct !DILexicalBlock(scope: !1978, file: !328, line: 674, column: 9)
!1997 = !DILocation(line: 674, column: 19, scope: !1996)
!1998 = !DILocation(line: 674, column: 19, scope: !1996, atomGroup: 5, atomRank: 2)
!1999 = !DILocation(line: 674, column: 27, scope: !1996, atomGroup: 5, atomRank: 1)
!2000 = !DILocation(line: 674, column: 60, scope: !1996)
!2001 = !DILocation(line: 674, column: 31, scope: !1996)
!2002 = !DILocation(line: 674, column: 31, scope: !1996, atomGroup: 6, atomRank: 2)
!2003 = !DILocation(line: 674, column: 27, scope: !1996, atomGroup: 6, atomRank: 1)
!2004 = !DILocation(line: 677, column: 14, scope: !2005)
!2005 = distinct !DILexicalBlock(scope: !1978, file: !328, line: 677, column: 9)
!2006 = !DILocation(line: 677, column: 20, scope: !2005)
!2007 = !DILocation(line: 677, column: 20, scope: !2005, atomGroup: 8, atomRank: 2)
!2008 = !DILocation(line: 677, column: 9, scope: !2005, atomGroup: 8, atomRank: 1)
!2009 = !DILocation(line: 680, column: 5, scope: !1978)
!2010 = !DILocation(line: 681, column: 50, scope: !1978)
!2011 = !DILocation(line: 681, column: 64, scope: !1978)
!2012 = !DILocation(line: 681, column: 20, scope: !1978)
!2013 = !DILocation(line: 681, column: 5, scope: !1978)
!2014 = !DILocation(line: 682, column: 18, scope: !1978)
!2015 = !DILocation(line: 682, column: 18, scope: !1978, atomGroup: 10, atomRank: 3)
!2016 = !DILocation(line: 682, column: 5, scope: !1978, atomGroup: 10, atomRank: 1)
!2017 = !DILocation(line: 684, column: 18, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !2019, file: !328, line: 684, column: 13)
!2019 = distinct !DILexicalBlock(scope: !1978, file: !328, line: 682, column: 25)
!2020 = !DILocation(line: 684, column: 24, scope: !2018)
!2021 = !DILocation(line: 684, column: 24, scope: !2018, atomGroup: 11, atomRank: 2)
!2022 = !DILocation(line: 0, scope: !2018)
!2023 = !DILocation(line: 684, column: 24, scope: !2018, atomGroup: 11, atomRank: 1)
!2024 = !DILocation(line: 685, column: 92, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !2018, file: !328, line: 684, column: 29)
!2026 = !DILocation(line: 685, column: 87, scope: !2025)
!2027 = !DILocation(line: 685, column: 102, scope: !2025)
!2028 = !DILocation(line: 685, column: 108, scope: !2025)
!2029 = !DILocation(line: 685, column: 119, scope: !2025)
!2030 = !DILocation(line: 685, column: 127, scope: !2025)
!2031 = !DILocation(line: 685, column: 129, scope: !2025)
!2032 = !DILocation(line: 685, column: 149, scope: !2025)
!2033 = !DILocation(line: 685, column: 151, scope: !2025)
!2034 = !DILocation(line: 685, column: 171, scope: !2025)
!2035 = !DILocation(line: 685, column: 178, scope: !2025)
!2036 = !DILocation(line: 685, column: 185, scope: !2025)
!2037 = !DILocation(line: 685, column: 192, scope: !2025)
!2038 = !DILocation(line: 685, column: 199, scope: !2025)
!2039 = !DILocation(line: 685, column: 13, scope: !2025)
!2040 = !DILocation(line: 686, column: 9, scope: !2025)
!2041 = !DILocation(line: 687, column: 86, scope: !2042)
!2042 = distinct !DILexicalBlock(scope: !2018, file: !328, line: 686, column: 16)
!2043 = !DILocation(line: 687, column: 92, scope: !2042)
!2044 = !DILocation(line: 687, column: 98, scope: !2042)
!2045 = !DILocation(line: 687, column: 105, scope: !2042)
!2046 = !DILocation(line: 687, column: 112, scope: !2042)
!2047 = !DILocation(line: 687, column: 119, scope: !2042)
!2048 = !DILocation(line: 687, column: 126, scope: !2042)
!2049 = !DILocation(line: 687, column: 138, scope: !2042)
!2050 = !DILocation(line: 687, column: 133, scope: !2042)
!2051 = !DILocation(line: 687, column: 148, scope: !2042)
!2052 = !DILocation(line: 687, column: 154, scope: !2042)
!2053 = !DILocation(line: 687, column: 165, scope: !2042)
!2054 = !DILocation(line: 687, column: 13, scope: !2042)
!2055 = !DILocation(line: 691, column: 18, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2019, file: !328, line: 691, column: 13)
!2057 = !DILocation(line: 691, column: 24, scope: !2056)
!2058 = !DILocation(line: 691, column: 24, scope: !2056, atomGroup: 13, atomRank: 2)
!2059 = !DILocation(line: 691, column: 24, scope: !2056, atomGroup: 13, atomRank: 1)
!2060 = !DILocation(line: 692, column: 13, scope: !2061)
!2061 = distinct !DILexicalBlock(scope: !2056, file: !328, line: 691, column: 29)
!2062 = !DILocation(line: 693, column: 9, scope: !2061)
!2063 = !DILocation(line: 694, column: 13, scope: !2064)
!2064 = distinct !DILexicalBlock(scope: !2056, file: !328, line: 693, column: 16)
!2065 = !DILocation(line: 698, column: 5, scope: !1978)
!2066 = !DILocation(line: 699, column: 1, scope: !1978)
!2067 = !DILocation(line: 699, column: 1, scope: !1978, atomGroup: 15, atomRank: 1)
!2068 = !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !89, file: !89, line: 386, type: !1961, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2069 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !89, file: !89, line: 387, type: !2070, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2070 = !DISubroutineType(types: !2071)
!2071 = !{!138, !138}
!2072 = !DISubprogram(name: "Vu0Cur_Push", scope: !89, file: !89, line: 364, type: !2073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2073 = !DISubroutineType(types: !2074)
!2074 = !{null}
!2075 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !89, file: !89, line: 365, type: !2076, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2076 = !DISubroutineType(types: !2077)
!2077 = !{null, !2078}
!2078 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !229, size: 64)
!2079 = !DISubprogram(name: "EftPrim_DrawQuadDepth", scope: !89, file: !89, line: 372, type: !2080, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2080 = !DISubroutineType(types: !2081)
!2081 = !{null, !209, !209, !138, !138, !3, !37, !37, !37, !37, !37, !37, !37}
!2082 = !DISubprogram(name: "EftGfx_DrawSprite", scope: !89, file: !89, line: 370, type: !2083, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2083 = !DISubroutineType(types: !2084)
!2084 = !{null, !209, !209, !37, !37, !37, !37, !37, !37, !37, !138, !138, !3}
!2085 = !DISubprogram(name: "Vu0Cur_Pop", scope: !89, file: !89, line: 366, type: !2073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2086 = distinct !DISubprogram(name: "EftBillMgr_Init", scope: !328, file: !328, line: 702, type: !242, scopeLine: 702, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2087, keyInstructions: true)
!2087 = !{!2088, !2089}
!2088 = !DILocalVariable(name: "task", arg: 1, scope: !2086, file: !328, line: 702, type: !244)
!2089 = !DILocalVariable(name: "__r2l1", scope: !2090, file: !328, line: 703, type: !138)
!2090 = distinct !DILexicalBlock(scope: !2086, file: !328, line: 703, column: 23)
!2091 = !DILocation(line: 0, scope: !2086)
!2092 = !DILocation(line: 703, column: 47, scope: !2090, atomGroup: 2, atomRank: 2)
!2093 = !DILocation(line: 0, scope: !2090)
!2094 = !DILocation(line: 703, column: 70, scope: !2090, atomGroup: 1, atomRank: 2)
!2095 = !DILocation(line: 703, column: 22, scope: !2086, atomGroup: 1, atomRank: 2)
!2096 = !DILocation(line: 703, column: 20, scope: !2086, atomGroup: 1, atomRank: 1)
!2097 = !DILocation(line: 704, column: 21, scope: !2086, atomGroup: 3, atomRank: 1)
!2098 = !DILocation(line: 705, column: 20, scope: !2086, atomGroup: 4, atomRank: 3)
!2099 = !DILocation(line: 705, column: 20, scope: !2086, atomGroup: 4, atomRank: 2)
!2100 = !DILocation(line: 705, column: 18, scope: !2086, atomGroup: 4, atomRank: 1)
!2101 = !DILocation(line: 706, column: 1, scope: !2086, atomGroup: 5, atomRank: 1)
!2102 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !89, file: !89, line: 377, type: !1510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2103 = !DISubprogram(name: "BtlPool_Alloc", scope: !89, file: !89, line: 378, type: !2104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2104 = !DISubroutineType(types: !2105)
!2105 = !{!213, !138, !138}
!2106 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !89, file: !89, line: 380, type: !2107, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2107 = !DISubroutineType(types: !2108)
!2108 = !{!213, !244, !138, !138}
!2109 = distinct !DISubprogram(name: "EftBillMgr_Term", scope: !328, file: !328, line: 709, type: !242, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2110, keyInstructions: true)
!2110 = !{!2111, !2112, !2115}
!2111 = !DILocalVariable(name: "task", arg: 1, scope: !2109, file: !328, line: 709, type: !244)
!2112 = !DILocalVariable(name: "__r2l2", scope: !2113, file: !328, line: 710, type: !2114)
!2113 = distinct !DILexicalBlock(scope: !2109, file: !328, line: 710, column: 6)
!2114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 32)
!2115 = !DILocalVariable(name: "__r2l3", scope: !2113, file: !328, line: 710, type: !138)
!2116 = !DILocation(line: 0, scope: !2109)
!2117 = !DILocation(line: 710, column: 30, scope: !2113, atomGroup: 1, atomRank: 2)
!2118 = !DILocation(line: 0, scope: !2113)
!2119 = !DILocation(line: 710, column: 69, scope: !2113, atomGroup: 2, atomRank: 2)
!2120 = !DILocation(line: 710, column: 113, scope: !2113)
!2121 = !DILocation(line: 710, column: 92, scope: !2113)
!2122 = !DILocation(line: 711, column: 20, scope: !2109, atomGroup: 3, atomRank: 1)
!2123 = !DILocation(line: 712, column: 1, scope: !2109, atomGroup: 4, atomRank: 1)
!2124 = !DISubprogram(name: "BtlPool_Free", scope: !89, file: !89, line: 379, type: !2125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2125 = !DISubroutineType(types: !2126)
!2126 = !{null, !138, !213}
!2127 = distinct !DISubprogram(name: "EftBillMgr_Update", scope: !328, file: !328, line: 715, type: !242, scopeLine: 715, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2128, keyInstructions: true)
!2128 = !{!2129}
!2129 = !DILocalVariable(name: "task", arg: 1, scope: !2127, file: !328, line: 715, type: !244)
!2130 = !DILocation(line: 0, scope: !2127)
!2131 = !DILocation(line: 716, column: 1, scope: !2127, atomGroup: 1, atomRank: 1)
!2132 = distinct !DISubprogram(name: "EftBillMgr_Reset", scope: !328, file: !328, line: 719, type: !242, scopeLine: 719, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2133, keyInstructions: true)
!2133 = !{!2134}
!2134 = !DILocalVariable(name: "task", arg: 1, scope: !2132, file: !328, line: 719, type: !244)
!2135 = !DILocation(line: 0, scope: !2132)
!2136 = !DILocation(line: 720, column: 1, scope: !2132, atomGroup: 1, atomRank: 1)
!2137 = distinct !DISubprogram(name: "EftBill_Create", scope: !328, file: !328, line: 723, type: !2138, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2140, keyInstructions: true)
!2138 = !DISubroutineType(types: !2139)
!2139 = !{!244, !1347}
!2140 = !{!2141, !2142}
!2141 = !DILocalVariable(name: "arg", arg: 1, scope: !2137, file: !328, line: 723, type: !1347)
!2142 = !DILocalVariable(name: "a", scope: !2137, file: !328, line: 724, type: !121)
!2143 = distinct !DIAssignID()
!2144 = !DILocation(line: 0, scope: !2137)
!2145 = !DILocation(line: 724, column: 5, scope: !2137)
!2146 = !DILocation(line: 724, column: 20, scope: !2137, atomGroup: 1, atomRank: 1)
!2147 = distinct !DIAssignID()
!2148 = !DILocation(line: 726, column: 240, scope: !2137)
!2149 = !DILocation(line: 726, column: 12, scope: !2137, atomGroup: 3, atomRank: 3)
!2150 = !DILocation(line: 726, column: 12, scope: !2137, atomGroup: 3, atomRank: 2)
!2151 = !DILocation(line: 727, column: 1, scope: !2137)
!2152 = !DILocation(line: 726, column: 5, scope: !2137, atomGroup: 3, atomRank: 1)
!2153 = distinct !DISubprogram(name: "EftBill_Stop", scope: !328, file: !328, line: 738, type: !2154, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2156, keyInstructions: true)
!2154 = !DISubroutineType(types: !2155)
!2155 = !{!138, !244}
!2156 = !{!2157, !2158}
!2157 = !DILocalVariable(name: "task", arg: 1, scope: !2153, file: !328, line: 738, type: !244)
!2158 = !DILocalVariable(name: "w", scope: !2153, file: !328, line: 739, type: !1352)
!2159 = !DILocation(line: 0, scope: !2153)
!2160 = !DILocation(line: 741, column: 14, scope: !2161, atomGroup: 1, atomRank: 2)
!2161 = distinct !DILexicalBlock(scope: !2153, file: !328, line: 741, column: 9)
!2162 = !DILocation(line: 741, column: 14, scope: !2161, atomGroup: 1, atomRank: 1)
!2163 = !DILocation(line: 744, column: 16, scope: !2164)
!2164 = distinct !DILexicalBlock(scope: !2153, file: !328, line: 744, column: 9)
!2165 = !DILocation(line: 744, column: 9, scope: !2164)
!2166 = !DILocation(line: 744, column: 20, scope: !2164, atomGroup: 3, atomRank: 2)
!2167 = !DILocation(line: 744, column: 20, scope: !2164, atomGroup: 3, atomRank: 1)
!2168 = !DILocation(line: 747, column: 15, scope: !2153)
!2169 = !DILocation(line: 747, column: 15, scope: !2153, atomGroup: 5, atomRank: 2)
!2170 = !DILocation(line: 748, column: 14, scope: !2171)
!2171 = distinct !DILexicalBlock(scope: !2153, file: !328, line: 748, column: 9)
!2172 = !DILocation(line: 748, column: 20, scope: !2171)
!2173 = !DILocation(line: 748, column: 20, scope: !2171, atomGroup: 6, atomRank: 2)
!2174 = !DILocation(line: 748, column: 9, scope: !2171, atomGroup: 6, atomRank: 1)
!2175 = !DILocation(line: 751, column: 14, scope: !2153, atomGroup: 8, atomRank: 2)
!2176 = !DILocation(line: 751, column: 14, scope: !2153, atomGroup: 8, atomRank: 1)
!2177 = !DILocation(line: 752, column: 12, scope: !2178)
!2178 = distinct !DILexicalBlock(scope: !2153, file: !328, line: 752, column: 9)
!2179 = !DILocation(line: 752, column: 18, scope: !2178, atomGroup: 9, atomRank: 2)
!2180 = !DILocation(line: 752, column: 18, scope: !2178, atomGroup: 9, atomRank: 1)
!2181 = !DILocation(line: 753, column: 18, scope: !2182, atomGroup: 10, atomRank: 2)
!2182 = distinct !DILexicalBlock(scope: !2178, file: !328, line: 752, column: 28)
!2183 = !DILocation(line: 753, column: 18, scope: !2182, atomGroup: 10, atomRank: 1)
!2184 = !DILocation(line: 754, column: 5, scope: !2182)
!2185 = !DILocation(line: 756, column: 1, scope: !2153, atomGroup: 12, atomRank: 1)
!2186 = distinct !DISubprogram(name: "EftBill_Kill", scope: !328, file: !328, line: 759, type: !2154, scopeLine: 759, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2187, keyInstructions: true)
!2187 = !{!2188, !2189}
!2188 = !DILocalVariable(name: "task", arg: 1, scope: !2186, file: !328, line: 759, type: !244)
!2189 = !DILocalVariable(name: "w", scope: !2186, file: !328, line: 760, type: !1352)
!2190 = !DILocation(line: 0, scope: !2186)
!2191 = !DILocation(line: 762, column: 14, scope: !2192, atomGroup: 1, atomRank: 2)
!2192 = distinct !DILexicalBlock(scope: !2186, file: !328, line: 762, column: 9)
!2193 = !DILocation(line: 762, column: 14, scope: !2192, atomGroup: 1, atomRank: 1)
!2194 = !DILocation(line: 765, column: 16, scope: !2195)
!2195 = distinct !DILexicalBlock(scope: !2186, file: !328, line: 765, column: 9)
!2196 = !DILocation(line: 765, column: 9, scope: !2195)
!2197 = !DILocation(line: 765, column: 20, scope: !2195, atomGroup: 3, atomRank: 2)
!2198 = !DILocation(line: 765, column: 20, scope: !2195, atomGroup: 3, atomRank: 1)
!2199 = !DILocation(line: 768, column: 15, scope: !2186)
!2200 = !DILocation(line: 768, column: 15, scope: !2186, atomGroup: 5, atomRank: 2)
!2201 = !DILocation(line: 769, column: 14, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2186, file: !328, line: 769, column: 9)
!2203 = !DILocation(line: 769, column: 20, scope: !2202)
!2204 = !DILocation(line: 769, column: 20, scope: !2202, atomGroup: 6, atomRank: 2)
!2205 = !DILocation(line: 769, column: 9, scope: !2202, atomGroup: 6, atomRank: 1)
!2206 = !DILocation(line: 772, column: 14, scope: !2186, atomGroup: 8, atomRank: 2)
!2207 = !DILocation(line: 772, column: 14, scope: !2186, atomGroup: 8, atomRank: 1)
!2208 = !DILocation(line: 773, column: 5, scope: !2186, atomGroup: 9, atomRank: 1)
!2209 = !DILocation(line: 774, column: 1, scope: !2186, atomGroup: 10, atomRank: 1)
!2210 = distinct !DISubprogram(name: "EftBill_IsAlive", scope: !328, file: !328, line: 777, type: !2154, scopeLine: 777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2211, keyInstructions: true)
!2211 = !{!2212, !2213}
!2212 = !DILocalVariable(name: "task", arg: 1, scope: !2210, file: !328, line: 777, type: !244)
!2213 = !DILocalVariable(name: "w", scope: !2210, file: !328, line: 778, type: !1352)
!2214 = !DILocation(line: 0, scope: !2210)
!2215 = !DILocation(line: 780, column: 14, scope: !2216, atomGroup: 1, atomRank: 2)
!2216 = distinct !DILexicalBlock(scope: !2210, file: !328, line: 780, column: 9)
!2217 = !DILocation(line: 780, column: 14, scope: !2216, atomGroup: 1, atomRank: 1)
!2218 = !DILocation(line: 783, column: 16, scope: !2219)
!2219 = distinct !DILexicalBlock(scope: !2210, file: !328, line: 783, column: 9)
!2220 = !DILocation(line: 783, column: 9, scope: !2219)
!2221 = !DILocation(line: 783, column: 20, scope: !2219, atomGroup: 3, atomRank: 2)
!2222 = !DILocation(line: 783, column: 20, scope: !2219, atomGroup: 3, atomRank: 1)
!2223 = !DILocation(line: 786, column: 15, scope: !2210)
!2224 = !DILocation(line: 786, column: 15, scope: !2210, atomGroup: 5, atomRank: 2)
!2225 = !DILocation(line: 787, column: 16, scope: !2210)
!2226 = !DILocation(line: 787, column: 22, scope: !2210)
!2227 = !DILocation(line: 787, column: 5, scope: !2210, atomGroup: 6, atomRank: 1)
!2228 = !DILocation(line: 788, column: 1, scope: !2210, atomGroup: 8, atomRank: 1)
!2229 = distinct !DISubprogram(name: "EftBill_SetPos", scope: !328, file: !328, line: 791, type: !2230, scopeLine: 791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2232, keyInstructions: true)
!2230 = !DISubroutineType(types: !2231)
!2231 = !{!138, !244, !209}
!2232 = !{!2233, !2234, !2235}
!2233 = !DILocalVariable(name: "task", arg: 1, scope: !2229, file: !328, line: 791, type: !244)
!2234 = !DILocalVariable(name: "pos", arg: 2, scope: !2229, file: !328, line: 791, type: !209)
!2235 = !DILocalVariable(name: "w", scope: !2229, file: !328, line: 792, type: !1352)
!2236 = !DILocation(line: 0, scope: !2229)
!2237 = !DILocation(line: 794, column: 14, scope: !2238, atomGroup: 1, atomRank: 2)
!2238 = distinct !DILexicalBlock(scope: !2229, file: !328, line: 794, column: 9)
!2239 = !DILocation(line: 794, column: 14, scope: !2238, atomGroup: 1, atomRank: 1)
!2240 = !DILocation(line: 797, column: 16, scope: !2241)
!2241 = distinct !DILexicalBlock(scope: !2229, file: !328, line: 797, column: 9)
!2242 = !DILocation(line: 797, column: 9, scope: !2241)
!2243 = !DILocation(line: 797, column: 20, scope: !2241, atomGroup: 3, atomRank: 2)
!2244 = !DILocation(line: 797, column: 20, scope: !2241, atomGroup: 3, atomRank: 1)
!2245 = !DILocation(line: 800, column: 15, scope: !2229)
!2246 = !DILocation(line: 800, column: 15, scope: !2229, atomGroup: 5, atomRank: 2)
!2247 = !DILocation(line: 801, column: 14, scope: !2248)
!2248 = distinct !DILexicalBlock(scope: !2229, file: !328, line: 801, column: 9)
!2249 = !DILocation(line: 801, column: 20, scope: !2248)
!2250 = !DILocation(line: 801, column: 20, scope: !2248, atomGroup: 6, atomRank: 2)
!2251 = !DILocation(line: 801, column: 9, scope: !2248, atomGroup: 6, atomRank: 1)
!2252 = !DILocation(line: 804, column: 147, scope: !2229)
!2253 = !DILocation(line: 804, column: 5, scope: !2229)
!2254 = !DILocation(line: 805, column: 5, scope: !2229, atomGroup: 8, atomRank: 1)
!2255 = !DILocation(line: 806, column: 1, scope: !2229, atomGroup: 9, atomRank: 1)
!2256 = distinct !DISubprogram(name: "EftBill_SetDir", scope: !328, file: !328, line: 809, type: !2230, scopeLine: 809, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2257, keyInstructions: true)
!2257 = !{!2258, !2259, !2260}
!2258 = !DILocalVariable(name: "task", arg: 1, scope: !2256, file: !328, line: 809, type: !244)
!2259 = !DILocalVariable(name: "dir", arg: 2, scope: !2256, file: !328, line: 809, type: !209)
!2260 = !DILocalVariable(name: "w", scope: !2256, file: !328, line: 810, type: !1352)
!2261 = !DILocation(line: 0, scope: !2256)
!2262 = !DILocation(line: 812, column: 14, scope: !2263, atomGroup: 1, atomRank: 2)
!2263 = distinct !DILexicalBlock(scope: !2256, file: !328, line: 812, column: 9)
!2264 = !DILocation(line: 812, column: 14, scope: !2263, atomGroup: 1, atomRank: 1)
!2265 = !DILocation(line: 815, column: 16, scope: !2266)
!2266 = distinct !DILexicalBlock(scope: !2256, file: !328, line: 815, column: 9)
!2267 = !DILocation(line: 815, column: 9, scope: !2266)
!2268 = !DILocation(line: 815, column: 20, scope: !2266, atomGroup: 3, atomRank: 2)
!2269 = !DILocation(line: 815, column: 20, scope: !2266, atomGroup: 3, atomRank: 1)
!2270 = !DILocation(line: 818, column: 15, scope: !2256)
!2271 = !DILocation(line: 818, column: 15, scope: !2256, atomGroup: 5, atomRank: 2)
!2272 = !DILocation(line: 819, column: 14, scope: !2273)
!2273 = distinct !DILexicalBlock(scope: !2256, file: !328, line: 819, column: 9)
!2274 = !DILocation(line: 819, column: 20, scope: !2273)
!2275 = !DILocation(line: 819, column: 20, scope: !2273, atomGroup: 6, atomRank: 2)
!2276 = !DILocation(line: 819, column: 9, scope: !2273, atomGroup: 6, atomRank: 1)
!2277 = !DILocation(line: 822, column: 191, scope: !2256)
!2278 = !DILocation(line: 822, column: 157, scope: !2256)
!2279 = !DILocation(line: 822, column: 5, scope: !2256)
!2280 = !DILocation(line: 823, column: 16, scope: !2256)
!2281 = !DILocation(line: 823, column: 18, scope: !2256, atomGroup: 8, atomRank: 1)
!2282 = !DILocation(line: 824, column: 5, scope: !2256, atomGroup: 9, atomRank: 1)
!2283 = !DILocation(line: 825, column: 1, scope: !2256, atomGroup: 10, atomRank: 1)
!2284 = distinct !DISubprogram(name: "EftBill_SetSize", scope: !328, file: !328, line: 828, type: !2285, scopeLine: 828, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2287, keyInstructions: true)
!2285 = !DISubroutineType(types: !2286)
!2286 = !{!138, !244, !37}
!2287 = !{!2288, !2289, !2290}
!2288 = !DILocalVariable(name: "task", arg: 1, scope: !2284, file: !328, line: 828, type: !244)
!2289 = !DILocalVariable(name: "size", arg: 2, scope: !2284, file: !328, line: 828, type: !37)
!2290 = !DILocalVariable(name: "w", scope: !2284, file: !328, line: 829, type: !1352)
!2291 = !DILocation(line: 0, scope: !2284)
!2292 = !DILocation(line: 831, column: 14, scope: !2293, atomGroup: 1, atomRank: 2)
!2293 = distinct !DILexicalBlock(scope: !2284, file: !328, line: 831, column: 9)
!2294 = !DILocation(line: 831, column: 14, scope: !2293, atomGroup: 1, atomRank: 1)
!2295 = !DILocation(line: 834, column: 16, scope: !2296)
!2296 = distinct !DILexicalBlock(scope: !2284, file: !328, line: 834, column: 9)
!2297 = !DILocation(line: 834, column: 9, scope: !2296)
!2298 = !DILocation(line: 834, column: 20, scope: !2296, atomGroup: 3, atomRank: 2)
!2299 = !DILocation(line: 834, column: 20, scope: !2296, atomGroup: 3, atomRank: 1)
!2300 = !DILocation(line: 837, column: 15, scope: !2284)
!2301 = !DILocation(line: 837, column: 15, scope: !2284, atomGroup: 5, atomRank: 2)
!2302 = !DILocation(line: 838, column: 14, scope: !2303)
!2303 = distinct !DILexicalBlock(scope: !2284, file: !328, line: 838, column: 9)
!2304 = !DILocation(line: 838, column: 20, scope: !2303)
!2305 = !DILocation(line: 838, column: 20, scope: !2303, atomGroup: 6, atomRank: 2)
!2306 = !DILocation(line: 838, column: 9, scope: !2303, atomGroup: 6, atomRank: 1)
!2307 = !DILocation(line: 841, column: 12, scope: !2284)
!2308 = !DILocation(line: 841, column: 17, scope: !2284, atomGroup: 8, atomRank: 1)
!2309 = !DILocation(line: 842, column: 5, scope: !2284, atomGroup: 9, atomRank: 1)
!2310 = !DILocation(line: 843, column: 1, scope: !2284, atomGroup: 10, atomRank: 1)
!2311 = distinct !DISubprogram(name: "EftBill_SetDelay", scope: !328, file: !328, line: 846, type: !2285, scopeLine: 846, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2312, keyInstructions: true)
!2312 = !{!2313, !2314, !2315}
!2313 = !DILocalVariable(name: "task", arg: 1, scope: !2311, file: !328, line: 846, type: !244)
!2314 = !DILocalVariable(name: "frames", arg: 2, scope: !2311, file: !328, line: 846, type: !37)
!2315 = !DILocalVariable(name: "w", scope: !2311, file: !328, line: 847, type: !1352)
!2316 = !DILocation(line: 0, scope: !2311)
!2317 = !DILocation(line: 849, column: 14, scope: !2318, atomGroup: 1, atomRank: 2)
!2318 = distinct !DILexicalBlock(scope: !2311, file: !328, line: 849, column: 9)
!2319 = !DILocation(line: 849, column: 14, scope: !2318, atomGroup: 1, atomRank: 1)
!2320 = !DILocation(line: 852, column: 16, scope: !2321)
!2321 = distinct !DILexicalBlock(scope: !2311, file: !328, line: 852, column: 9)
!2322 = !DILocation(line: 852, column: 9, scope: !2321)
!2323 = !DILocation(line: 852, column: 20, scope: !2321, atomGroup: 3, atomRank: 2)
!2324 = !DILocation(line: 852, column: 20, scope: !2321, atomGroup: 3, atomRank: 1)
!2325 = !DILocation(line: 855, column: 15, scope: !2311)
!2326 = !DILocation(line: 855, column: 15, scope: !2311, atomGroup: 5, atomRank: 2)
!2327 = !DILocation(line: 856, column: 14, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2311, file: !328, line: 856, column: 9)
!2329 = !DILocation(line: 856, column: 20, scope: !2328)
!2330 = !DILocation(line: 856, column: 20, scope: !2328, atomGroup: 6, atomRank: 2)
!2331 = !DILocation(line: 856, column: 9, scope: !2328, atomGroup: 6, atomRank: 1)
!2332 = !DILocation(line: 859, column: 8, scope: !2311)
!2333 = !DILocation(line: 859, column: 14, scope: !2311, atomGroup: 8, atomRank: 1)
!2334 = !DILocation(line: 860, column: 5, scope: !2311, atomGroup: 9, atomRank: 1)
!2335 = !DILocation(line: 861, column: 1, scope: !2311, atomGroup: 10, atomRank: 1)
!2336 = distinct !DISubprogram(name: "EftBill_SetEndDelay", scope: !328, file: !328, line: 864, type: !2285, scopeLine: 864, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2337, keyInstructions: true)
!2337 = !{!2338, !2339, !2340}
!2338 = !DILocalVariable(name: "task", arg: 1, scope: !2336, file: !328, line: 864, type: !244)
!2339 = !DILocalVariable(name: "frames", arg: 2, scope: !2336, file: !328, line: 864, type: !37)
!2340 = !DILocalVariable(name: "w", scope: !2336, file: !328, line: 865, type: !1352)
!2341 = !DILocation(line: 0, scope: !2336)
!2342 = !DILocation(line: 867, column: 14, scope: !2343, atomGroup: 1, atomRank: 2)
!2343 = distinct !DILexicalBlock(scope: !2336, file: !328, line: 867, column: 9)
!2344 = !DILocation(line: 867, column: 14, scope: !2343, atomGroup: 1, atomRank: 1)
!2345 = !DILocation(line: 870, column: 16, scope: !2346)
!2346 = distinct !DILexicalBlock(scope: !2336, file: !328, line: 870, column: 9)
!2347 = !DILocation(line: 870, column: 9, scope: !2346)
!2348 = !DILocation(line: 870, column: 20, scope: !2346, atomGroup: 3, atomRank: 2)
!2349 = !DILocation(line: 870, column: 20, scope: !2346, atomGroup: 3, atomRank: 1)
!2350 = !DILocation(line: 873, column: 15, scope: !2336)
!2351 = !DILocation(line: 873, column: 15, scope: !2336, atomGroup: 5, atomRank: 2)
!2352 = !DILocation(line: 874, column: 14, scope: !2353)
!2353 = distinct !DILexicalBlock(scope: !2336, file: !328, line: 874, column: 9)
!2354 = !DILocation(line: 874, column: 20, scope: !2353)
!2355 = !DILocation(line: 874, column: 20, scope: !2353, atomGroup: 6, atomRank: 2)
!2356 = !DILocation(line: 874, column: 9, scope: !2353, atomGroup: 6, atomRank: 1)
!2357 = !DILocation(line: 877, column: 8, scope: !2336)
!2358 = !DILocation(line: 877, column: 17, scope: !2336, atomGroup: 8, atomRank: 1)
!2359 = !DILocation(line: 878, column: 5, scope: !2336, atomGroup: 9, atomRank: 1)
!2360 = !DILocation(line: 879, column: 1, scope: !2336, atomGroup: 10, atomRank: 1)
!2361 = distinct !DISubprogram(name: "EftBill_SetUnkD8", scope: !328, file: !328, line: 882, type: !2285, scopeLine: 882, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2362, keyInstructions: true)
!2362 = !{!2363, !2364, !2365}
!2363 = !DILocalVariable(name: "task", arg: 1, scope: !2361, file: !328, line: 882, type: !244)
!2364 = !DILocalVariable(name: "v", arg: 2, scope: !2361, file: !328, line: 882, type: !37)
!2365 = !DILocalVariable(name: "w", scope: !2361, file: !328, line: 883, type: !1352)
!2366 = !DILocation(line: 0, scope: !2361)
!2367 = !DILocation(line: 885, column: 14, scope: !2368, atomGroup: 1, atomRank: 2)
!2368 = distinct !DILexicalBlock(scope: !2361, file: !328, line: 885, column: 9)
!2369 = !DILocation(line: 885, column: 14, scope: !2368, atomGroup: 1, atomRank: 1)
!2370 = !DILocation(line: 888, column: 16, scope: !2371)
!2371 = distinct !DILexicalBlock(scope: !2361, file: !328, line: 888, column: 9)
!2372 = !DILocation(line: 888, column: 9, scope: !2371)
!2373 = !DILocation(line: 888, column: 20, scope: !2371, atomGroup: 3, atomRank: 2)
!2374 = !DILocation(line: 888, column: 20, scope: !2371, atomGroup: 3, atomRank: 1)
!2375 = !DILocation(line: 891, column: 15, scope: !2361)
!2376 = !DILocation(line: 891, column: 15, scope: !2361, atomGroup: 5, atomRank: 2)
!2377 = !DILocation(line: 892, column: 14, scope: !2378)
!2378 = distinct !DILexicalBlock(scope: !2361, file: !328, line: 892, column: 9)
!2379 = !DILocation(line: 892, column: 20, scope: !2378)
!2380 = !DILocation(line: 892, column: 20, scope: !2378, atomGroup: 6, atomRank: 2)
!2381 = !DILocation(line: 892, column: 9, scope: !2378, atomGroup: 6, atomRank: 1)
!2382 = !DILocation(line: 895, column: 8, scope: !2361)
!2383 = !DILocation(line: 895, column: 14, scope: !2361, atomGroup: 8, atomRank: 1)
!2384 = !DILocation(line: 896, column: 5, scope: !2361, atomGroup: 9, atomRank: 1)
!2385 = !DILocation(line: 897, column: 1, scope: !2361, atomGroup: 10, atomRank: 1)
!2386 = distinct !DISubprogram(name: "EftBill_SetTexture", scope: !328, file: !328, line: 904, type: !2387, scopeLine: 904, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2389, keyInstructions: true)
!2387 = !DISubroutineType(types: !2388)
!2388 = !{!138, !244, !138, !138, !138}
!2389 = !{!2390, !2391, !2392, !2393, !2394}
!2390 = !DILocalVariable(name: "task", arg: 1, scope: !2386, file: !328, line: 904, type: !244)
!2391 = !DILocalVariable(name: "a1", arg: 2, scope: !2386, file: !328, line: 904, type: !138)
!2392 = !DILocalVariable(name: "a2", arg: 3, scope: !2386, file: !328, line: 904, type: !138)
!2393 = !DILocalVariable(name: "a3", arg: 4, scope: !2386, file: !328, line: 904, type: !138)
!2394 = !DILocalVariable(name: "w", scope: !2386, file: !328, line: 905, type: !1352)
!2395 = !DILocation(line: 0, scope: !2386)
!2396 = !DILocation(line: 907, column: 14, scope: !2397, atomGroup: 1, atomRank: 2)
!2397 = distinct !DILexicalBlock(scope: !2386, file: !328, line: 907, column: 9)
!2398 = !DILocation(line: 907, column: 14, scope: !2397, atomGroup: 1, atomRank: 1)
!2399 = !DILocation(line: 910, column: 16, scope: !2400)
!2400 = distinct !DILexicalBlock(scope: !2386, file: !328, line: 910, column: 9)
!2401 = !DILocation(line: 910, column: 9, scope: !2400)
!2402 = !DILocation(line: 910, column: 20, scope: !2400, atomGroup: 3, atomRank: 2)
!2403 = !DILocation(line: 910, column: 20, scope: !2400, atomGroup: 3, atomRank: 1)
!2404 = !DILocation(line: 913, column: 15, scope: !2386)
!2405 = !DILocation(line: 913, column: 15, scope: !2386, atomGroup: 5, atomRank: 2)
!2406 = !DILocation(line: 914, column: 14, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2386, file: !328, line: 914, column: 9)
!2408 = !DILocation(line: 914, column: 20, scope: !2407)
!2409 = !DILocation(line: 914, column: 20, scope: !2407, atomGroup: 6, atomRank: 2)
!2410 = !DILocation(line: 914, column: 9, scope: !2407, atomGroup: 6, atomRank: 1)
!2411 = !DILocation(line: 917, column: 191, scope: !2386)
!2412 = !DILocation(line: 917, column: 194, scope: !2386)
!2413 = !DILocation(line: 0, scope: !327, inlinedAt: !2414)
!2414 = distinct !DILocation(line: 917, column: 5, scope: !2386)
!2415 = !DILocation(line: 66, column: 8, scope: !327, inlinedAt: !2414)
!2416 = !DILocation(line: 66, column: 15, scope: !327, inlinedAt: !2414)
!2417 = !DILocation(line: 66, column: 15, scope: !327, inlinedAt: !2414, atomGroup: 1, atomRank: 1)
!2418 = !DILocation(line: 67, column: 8, scope: !327, inlinedAt: !2414)
!2419 = !DILocation(line: 67, column: 15, scope: !327, inlinedAt: !2414)
!2420 = !DILocation(line: 67, column: 15, scope: !327, inlinedAt: !2414, atomGroup: 2, atomRank: 1)
!2421 = !DILocation(line: 68, column: 12, scope: !327, inlinedAt: !2414)
!2422 = !DILocation(line: 68, column: 19, scope: !327, inlinedAt: !2414, atomGroup: 3, atomRank: 1)
!2423 = !DILocation(line: 918, column: 5, scope: !2386, atomGroup: 8, atomRank: 1)
!2424 = !DILocation(line: 919, column: 1, scope: !2386, atomGroup: 9, atomRank: 1)
!2425 = distinct !DISubprogram(name: "EftBill_SetFront", scope: !328, file: !328, line: 922, type: !2154, scopeLine: 922, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2426, keyInstructions: true)
!2426 = !{!2427, !2428}
!2427 = !DILocalVariable(name: "task", arg: 1, scope: !2425, file: !328, line: 922, type: !244)
!2428 = !DILocalVariable(name: "w", scope: !2425, file: !328, line: 923, type: !1352)
!2429 = !DILocation(line: 0, scope: !2425)
!2430 = !DILocation(line: 925, column: 14, scope: !2431, atomGroup: 1, atomRank: 2)
!2431 = distinct !DILexicalBlock(scope: !2425, file: !328, line: 925, column: 9)
!2432 = !DILocation(line: 925, column: 14, scope: !2431, atomGroup: 1, atomRank: 1)
!2433 = !DILocation(line: 928, column: 16, scope: !2434)
!2434 = distinct !DILexicalBlock(scope: !2425, file: !328, line: 928, column: 9)
!2435 = !DILocation(line: 928, column: 9, scope: !2434)
!2436 = !DILocation(line: 928, column: 20, scope: !2434, atomGroup: 3, atomRank: 2)
!2437 = !DILocation(line: 928, column: 20, scope: !2434, atomGroup: 3, atomRank: 1)
!2438 = !DILocation(line: 931, column: 15, scope: !2425)
!2439 = !DILocation(line: 931, column: 15, scope: !2425, atomGroup: 5, atomRank: 2)
!2440 = !DILocation(line: 932, column: 14, scope: !2441)
!2441 = distinct !DILexicalBlock(scope: !2425, file: !328, line: 932, column: 9)
!2442 = !DILocation(line: 932, column: 20, scope: !2441)
!2443 = !DILocation(line: 932, column: 20, scope: !2441, atomGroup: 6, atomRank: 2)
!2444 = !DILocation(line: 932, column: 9, scope: !2441, atomGroup: 6, atomRank: 1)
!2445 = !DILocation(line: 935, column: 14, scope: !2425, atomGroup: 8, atomRank: 2)
!2446 = !DILocation(line: 935, column: 14, scope: !2425, atomGroup: 8, atomRank: 1)
!2447 = !DILocation(line: 936, column: 5, scope: !2425, atomGroup: 9, atomRank: 1)
!2448 = !DILocation(line: 937, column: 1, scope: !2425, atomGroup: 10, atomRank: 1)
!2449 = distinct !DISubprogram(name: "EftBill_SetType", scope: !328, file: !328, line: 940, type: !2450, scopeLine: 940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2452, keyInstructions: true)
!2450 = !DISubroutineType(types: !2451)
!2451 = !{!138, !244, !138}
!2452 = !{!2453, !2454, !2455}
!2453 = !DILocalVariable(name: "task", arg: 1, scope: !2449, file: !328, line: 940, type: !244)
!2454 = !DILocalVariable(name: "type", arg: 2, scope: !2449, file: !328, line: 940, type: !138)
!2455 = !DILocalVariable(name: "w", scope: !2449, file: !328, line: 941, type: !1352)
!2456 = !DILocation(line: 0, scope: !2449)
!2457 = !DILocation(line: 943, column: 14, scope: !2458, atomGroup: 1, atomRank: 2)
!2458 = distinct !DILexicalBlock(scope: !2449, file: !328, line: 943, column: 9)
!2459 = !DILocation(line: 943, column: 14, scope: !2458, atomGroup: 1, atomRank: 1)
!2460 = !DILocation(line: 946, column: 16, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2449, file: !328, line: 946, column: 9)
!2462 = !DILocation(line: 946, column: 9, scope: !2461)
!2463 = !DILocation(line: 946, column: 20, scope: !2461, atomGroup: 3, atomRank: 2)
!2464 = !DILocation(line: 946, column: 20, scope: !2461, atomGroup: 3, atomRank: 1)
!2465 = !DILocation(line: 949, column: 15, scope: !2449)
!2466 = !DILocation(line: 949, column: 15, scope: !2449, atomGroup: 5, atomRank: 2)
!2467 = !DILocation(line: 950, column: 14, scope: !2468)
!2468 = distinct !DILexicalBlock(scope: !2449, file: !328, line: 950, column: 9)
!2469 = !DILocation(line: 950, column: 20, scope: !2468)
!2470 = !DILocation(line: 950, column: 20, scope: !2468, atomGroup: 6, atomRank: 2)
!2471 = !DILocation(line: 950, column: 9, scope: !2468, atomGroup: 6, atomRank: 1)
!2472 = !DILocation(line: 953, column: 15, scope: !2449, atomGroup: 8, atomRank: 2)
!2473 = !DILocation(line: 953, column: 8, scope: !2449)
!2474 = !DILocation(line: 953, column: 13, scope: !2449, atomGroup: 8, atomRank: 1)
!2475 = !DILocation(line: 954, column: 5, scope: !2449, atomGroup: 9, atomRank: 1)
!2476 = !DILocation(line: 955, column: 1, scope: !2449, atomGroup: 10, atomRank: 1)
!2477 = distinct !DISubprogram(name: "EftGndDust_Create", scope: !328, file: !328, line: 960, type: !2478, scopeLine: 960, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2508, keyInstructions: true)
!2478 = !DISubroutineType(types: !2479)
!2479 = !{!244, !2480, !138}
!2480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2481, size: 64)
!2481 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustArg", file: !89, line: 176, baseType: !2482)
!2482 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustArg", file: !89, line: 153, size: 896, elements: !2483)
!2483 = !{!2484, !2485, !2486, !2487, !2488, !2489, !2492, !2493, !2494, !2495, !2496, !2497, !2498, !2499, !2500, !2501, !2502, !2503, !2504, !2505, !2506, !2507}
!2484 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2482, file: !89, line: 154, baseType: !125, size: 128, align: 128)
!2485 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2482, file: !89, line: 155, baseType: !125, size: 128, align: 128, offset: 128)
!2486 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !2482, file: !89, line: 156, baseType: !125, size: 128, align: 128, offset: 256)
!2487 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !2482, file: !89, line: 157, baseType: !274, size: 32, offset: 384)
!2488 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !2482, file: !89, line: 158, baseType: !274, size: 32, offset: 416)
!2489 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !2482, file: !89, line: 159, baseType: !2490, size: 8, offset: 448)
!2490 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !2491)
!2491 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!2492 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !2482, file: !89, line: 160, baseType: !2490, size: 8, offset: 456)
!2493 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !2482, file: !89, line: 161, baseType: !2490, size: 8, offset: 464)
!2494 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2482, file: !89, line: 162, baseType: !2490, size: 8, offset: 472)
!2495 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2482, file: !89, line: 163, baseType: !302, size: 16, offset: 480)
!2496 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !2482, file: !89, line: 164, baseType: !302, size: 16, offset: 496)
!2497 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !2482, file: !89, line: 165, baseType: !302, size: 16, offset: 512)
!2498 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !2482, file: !89, line: 166, baseType: !302, size: 16, offset: 528)
!2499 = !DIDerivedType(tag: DW_TAG_member, name: "rMin", scope: !2482, file: !89, line: 167, baseType: !302, size: 16, offset: 544)
!2500 = !DIDerivedType(tag: DW_TAG_member, name: "rMax", scope: !2482, file: !89, line: 168, baseType: !302, size: 16, offset: 560)
!2501 = !DIDerivedType(tag: DW_TAG_member, name: "grow", scope: !2482, file: !89, line: 169, baseType: !37, size: 32, offset: 576)
!2502 = !DIDerivedType(tag: DW_TAG_member, name: "bright", scope: !2482, file: !89, line: 170, baseType: !37, size: 32, offset: 608)
!2503 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !2482, file: !89, line: 171, baseType: !37, size: 32, offset: 640)
!2504 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !2482, file: !89, line: 172, baseType: !37, size: 32, offset: 672)
!2505 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !2482, file: !89, line: 173, baseType: !37, size: 32, offset: 704)
!2506 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !2482, file: !89, line: 174, baseType: !37, size: 32, offset: 736)
!2507 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !2482, file: !89, line: 175, baseType: !37, size: 32, offset: 768)
!2508 = !{!2509, !2510, !2511}
!2509 = !DILocalVariable(name: "arg", arg: 1, scope: !2477, file: !328, line: 960, type: !2480)
!2510 = !DILocalVariable(name: "kind", arg: 2, scope: !2477, file: !328, line: 960, type: !138)
!2511 = !DILocalVariable(name: "task", scope: !2477, file: !328, line: 961, type: !262)
!2512 = !DILocation(line: 0, scope: !2477)
!2513 = !DILocation(line: 963, column: 9, scope: !2514)
!2514 = distinct !DILexicalBlock(scope: !2477, file: !328, line: 963, column: 9)
!2515 = !DILocation(line: 963, column: 21, scope: !2514, atomGroup: 2, atomRank: 2)
!2516 = !DILocation(line: 963, column: 21, scope: !2514, atomGroup: 2, atomRank: 1)
!2517 = !DILocation(line: 966, column: 5, scope: !2477, atomGroup: 4, atomRank: 1)
!2518 = !DILocation(line: 0, scope: !2519)
!2519 = distinct !DILexicalBlock(scope: !2477, file: !328, line: 966, column: 19)
!2520 = !DILocation(line: 986, column: 12, scope: !2477, atomGroup: 17, atomRank: 2)
!2521 = !DILocation(line: 986, column: 5, scope: !2477, atomGroup: 17, atomRank: 1)
!2522 = !DILocation(line: 987, column: 1, scope: !2477, atomGroup: 18, atomRank: 1)
!2523 = distinct !DISubprogram(name: "EftGndDust_SpawnDebris", scope: !328, file: !328, line: 990, type: !2524, scopeLine: 990, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2526, keyInstructions: true)
!2524 = !DISubroutineType(types: !2525)
!2525 = !{null, !209, !37, !37, !37}
!2526 = !{!2527, !2528, !2529, !2530, !2531}
!2527 = !DILocalVariable(name: "pos", arg: 1, scope: !2523, file: !328, line: 990, type: !209)
!2528 = !DILocalVariable(name: "scale", arg: 2, scope: !2523, file: !328, line: 990, type: !37)
!2529 = !DILocalVariable(name: "unused", arg: 3, scope: !2523, file: !328, line: 990, type: !37)
!2530 = !DILocalVariable(name: "bright", arg: 4, scope: !2523, file: !328, line: 990, type: !37)
!2531 = !DILocalVariable(name: "arg", scope: !2523, file: !328, line: 991, type: !2532)
!2532 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2481, size: 32)
!2533 = !DILocation(line: 0, scope: !2523)
!2534 = !DILocation(line: 993, column: 9, scope: !2535)
!2535 = distinct !DILexicalBlock(scope: !2523, file: !328, line: 993, column: 9)
!2536 = !DILocation(line: 993, column: 21, scope: !2535, atomGroup: 1, atomRank: 2)
!2537 = !DILocation(line: 993, column: 21, scope: !2535, atomGroup: 1, atomRank: 1)
!2538 = !DILocation(line: 1183, column: 21, scope: !2539, inlinedAt: !2543, atomGroup: 1, atomRank: 1)
!2539 = distinct !DILexicalBlock(scope: !2540, file: !328, line: 1183, column: 9)
!2540 = distinct !DISubprogram(name: "EftGndDust_GetTemplate", scope: !328, file: !328, line: 1182, type: !2541, scopeLine: 1182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2541 = !DISubroutineType(types: !2542)
!2542 = !{!2480}
!2543 = distinct !DILocation(line: 994, column: 15, scope: !2544)
!2544 = distinct !DILexicalBlock(scope: !2535, file: !328, line: 993, column: 27)
!2545 = !DILocation(line: 995, column: 50, scope: !2544, atomGroup: 3, atomRank: 1)
!2546 = !DILocation(line: 996, column: 14, scope: !2544)
!2547 = !DILocation(line: 996, column: 20, scope: !2544, atomGroup: 4, atomRank: 1)
!2548 = !DILocation(line: 997, column: 14, scope: !2544)
!2549 = !DILocation(line: 997, column: 21, scope: !2544, atomGroup: 5, atomRank: 1)
!2550 = !DILocation(line: 0, scope: !2477, inlinedAt: !2551)
!2551 = distinct !DILocation(line: 998, column: 9, scope: !2544)
!2552 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !2551)
!2553 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2551, atomGroup: 2, atomRank: 2)
!2554 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2551, atomGroup: 2, atomRank: 1)
!2555 = !DILocation(line: 0, scope: !2519, inlinedAt: !2551)
!2556 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !2551, atomGroup: 17, atomRank: 1)
!2557 = !DILocation(line: 1000, column: 1, scope: !2523, atomGroup: 6, atomRank: 1)
!2558 = !DILocation(line: 1183, column: 9, scope: !2539)
!2559 = !DILocation(line: 1183, column: 21, scope: !2539, atomGroup: 1, atomRank: 2)
!2560 = !DILocation(line: 1183, column: 21, scope: !2539, atomGroup: 1, atomRank: 1)
!2561 = !DILocation(line: 1187, column: 1, scope: !2540, atomGroup: 4, atomRank: 1)
!2562 = distinct !DISubprogram(name: "EftGndDust_SetSlide", scope: !328, file: !328, line: 1004, type: !2563, scopeLine: 1004, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2565, keyInstructions: true)
!2563 = !DISubroutineType(types: !2564)
!2564 = !{null, !138, !138, !37}
!2565 = !{!2566, !2567, !2568, !2569, !2570}
!2566 = !DILocalVariable(name: "objId", arg: 1, scope: !2562, file: !328, line: 1004, type: !138)
!2567 = !DILocalVariable(name: "stop", arg: 2, scope: !2562, file: !328, line: 1004, type: !138)
!2568 = !DILocalVariable(name: "bright", arg: 3, scope: !2562, file: !328, line: 1004, type: !37)
!2569 = !DILocalVariable(name: "arg", scope: !2562, file: !328, line: 1005, type: !2481)
!2570 = !DILocalVariable(name: "w", scope: !2562, file: !328, line: 1006, type: !2571)
!2571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2572, size: 32)
!2572 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustEmit", file: !89, line: 232, baseType: !2573)
!2573 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustEmit", file: !89, line: 218, size: 1792, elements: !2574)
!2574 = !{!2575, !2576, !2577, !2578, !2579, !2580, !2581, !2582, !2583, !2584, !2585, !2598, !2599}
!2575 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !2573, file: !89, line: 219, baseType: !2481, size: 896)
!2576 = !DIDerivedType(tag: DW_TAG_member, name: "tick", scope: !2573, file: !89, line: 220, baseType: !138, size: 32, offset: 896)
!2577 = !DIDerivedType(tag: DW_TAG_member, name: "unk74", scope: !2573, file: !89, line: 221, baseType: !255, size: 96, offset: 928)
!2578 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !2573, file: !89, line: 222, baseType: !93, size: 128, offset: 1024)
!2579 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2573, file: !89, line: 223, baseType: !93, size: 128, offset: 1152)
!2580 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2573, file: !89, line: 224, baseType: !93, size: 128, offset: 1280)
!2581 = !DIDerivedType(tag: DW_TAG_member, name: "partFlags", scope: !2573, file: !89, line: 225, baseType: !138, size: 32, offset: 1408)
!2582 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2573, file: !89, line: 226, baseType: !138, size: 32, offset: 1440)
!2583 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2573, file: !89, line: 227, baseType: !3, size: 64, offset: 1472)
!2584 = !DIDerivedType(tag: DW_TAG_member, name: "texFar", scope: !2573, file: !89, line: 228, baseType: !3, size: 64, offset: 1536)
!2585 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2573, file: !89, line: 229, baseType: !2586, size: 32, offset: 1600)
!2586 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2587, size: 32)
!2587 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !281, line: 20, baseType: !2588)
!2588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !281, line: 16, size: 96, elements: !2589)
!2589 = !{!2590, !2592, !2593}
!2590 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !2588, file: !281, line: 17, baseType: !2591, size: 32)
!2591 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !280, size: 32)
!2592 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !2588, file: !281, line: 18, baseType: !2591, size: 32, offset: 32)
!2593 = !DIDerivedType(tag: DW_TAG_member, scope: !2588, file: !281, line: 19, baseType: !2594, size: 32, offset: 64)
!2594 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !2588, file: !281, line: 19, size: 32, elements: !2595)
!2595 = !{!2596, !2597}
!2596 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2594, file: !281, line: 19, baseType: !138, size: 32)
!2597 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !2594, file: !281, line: 19, baseType: !2591, size: 32)
!2598 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !2573, file: !89, line: 230, baseType: !2587, size: 96, offset: 1632)
!2599 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !2573, file: !89, line: 231, baseType: !288, size: 64, offset: 1728)
!2600 = distinct !DIAssignID()
!2601 = !DILocation(line: 0, scope: !2562)
!2602 = !DILocation(line: 1005, column: 5, scope: !2562)
!2603 = !DILocation(line: 1008, column: 9, scope: !2604)
!2604 = distinct !DILexicalBlock(scope: !2562, file: !328, line: 1008, column: 9)
!2605 = !DILocation(line: 1008, column: 21, scope: !2604, atomGroup: 1, atomRank: 2)
!2606 = !DILocation(line: 1008, column: 21, scope: !2604, atomGroup: 1, atomRank: 1)
!2607 = !DILocation(line: 1011, column: 22, scope: !2608)
!2608 = distinct !DILexicalBlock(scope: !2562, file: !328, line: 1011, column: 9)
!2609 = !DILocation(line: 1011, column: 9, scope: !2608)
!2610 = !DILocation(line: 1011, column: 35, scope: !2608, atomGroup: 3, atomRank: 2)
!2611 = !DILocation(line: 1011, column: 35, scope: !2608, atomGroup: 3, atomRank: 1)
!2612 = !DILocation(line: 1012, column: 9, scope: !2613)
!2613 = distinct !DILexicalBlock(scope: !2608, file: !328, line: 1011, column: 41)
!2614 = !DILocation(line: 1013, column: 9, scope: !2613)
!2615 = !DILocation(line: 1014, column: 214, scope: !2613)
!2616 = !DILocation(line: 1014, column: 9, scope: !2613)
!2617 = !DILocation(line: 1015, column: 214, scope: !2613)
!2618 = !DILocation(line: 1015, column: 9, scope: !2613)
!2619 = !DILocation(line: 1016, column: 39, scope: !2613)
!2620 = !DILocation(line: 1016, column: 49, scope: !2613)
!2621 = !DILocation(line: 1016, column: 9, scope: !2613)
!2622 = !DILocation(line: 1017, column: 19, scope: !2613, atomGroup: 4, atomRank: 2)
!2623 = !DILocation(line: 1017, column: 13, scope: !2613)
!2624 = !DILocation(line: 1017, column: 17, scope: !2613, atomGroup: 4, atomRank: 1)
!2625 = distinct !DIAssignID()
!2626 = !DILocation(line: 1018, column: 13, scope: !2613)
!2627 = !DILocation(line: 1018, column: 18, scope: !2613, atomGroup: 5, atomRank: 1)
!2628 = distinct !DIAssignID()
!2629 = !DILocation(line: 1019, column: 13, scope: !2613)
!2630 = !DILocation(line: 1019, column: 19, scope: !2613, atomGroup: 6, atomRank: 1)
!2631 = distinct !DIAssignID()
!2632 = !DILocation(line: 1020, column: 13, scope: !2613)
!2633 = !DILocation(line: 1020, column: 17, scope: !2613, atomGroup: 7, atomRank: 1)
!2634 = distinct !DIAssignID()
!2635 = !DILocation(line: 1021, column: 13, scope: !2613)
!2636 = !DILocation(line: 1021, column: 18, scope: !2613, atomGroup: 8, atomRank: 1)
!2637 = distinct !DIAssignID()
!2638 = !DILocation(line: 1022, column: 13, scope: !2613)
!2639 = !DILocation(line: 1022, column: 18, scope: !2613, atomGroup: 9, atomRank: 1)
!2640 = distinct !DIAssignID()
!2641 = !DILocation(line: 1023, column: 13, scope: !2613)
!2642 = !DILocation(line: 1023, column: 18, scope: !2613, atomGroup: 10, atomRank: 1)
!2643 = distinct !DIAssignID()
!2644 = !DILocation(line: 1024, column: 13, scope: !2613)
!2645 = !DILocation(line: 1024, column: 18, scope: !2613, atomGroup: 11, atomRank: 1)
!2646 = distinct !DIAssignID()
!2647 = !DILocation(line: 1025, column: 13, scope: !2613)
!2648 = !DILocation(line: 1025, column: 18, scope: !2613, atomGroup: 12, atomRank: 1)
!2649 = distinct !DIAssignID()
!2650 = !DILocation(line: 1026, column: 13, scope: !2613)
!2651 = !DILocation(line: 1026, column: 18, scope: !2613, atomGroup: 13, atomRank: 1)
!2652 = distinct !DIAssignID()
!2653 = !DILocation(line: 1027, column: 13, scope: !2613)
!2654 = !DILocation(line: 1027, column: 18, scope: !2613, atomGroup: 14, atomRank: 1)
!2655 = distinct !DIAssignID()
!2656 = !DILocation(line: 1028, column: 13, scope: !2613)
!2657 = !DILocation(line: 1028, column: 20, scope: !2613, atomGroup: 15, atomRank: 1)
!2658 = distinct !DIAssignID()
!2659 = !DILocation(line: 1029, column: 13, scope: !2613)
!2660 = !DILocation(line: 1029, column: 19, scope: !2613, atomGroup: 16, atomRank: 1)
!2661 = distinct !DIAssignID()
!2662 = !DILocation(line: 1030, column: 13, scope: !2613)
!2663 = !DILocation(line: 1030, column: 19, scope: !2613, atomGroup: 17, atomRank: 1)
!2664 = distinct !DIAssignID()
!2665 = !DILocation(line: 1031, column: 13, scope: !2613)
!2666 = !DILocation(line: 1031, column: 18, scope: !2613, atomGroup: 18, atomRank: 1)
!2667 = distinct !DIAssignID()
!2668 = !DILocation(line: 1032, column: 13, scope: !2613)
!2669 = !DILocation(line: 1032, column: 19, scope: !2613, atomGroup: 19, atomRank: 1)
!2670 = distinct !DIAssignID()
!2671 = !DILocation(line: 1033, column: 21, scope: !2613, atomGroup: 20, atomRank: 2)
!2672 = !DILocation(line: 1033, column: 13, scope: !2613)
!2673 = !DILocation(line: 1033, column: 19, scope: !2613, atomGroup: 20, atomRank: 1)
!2674 = distinct !DIAssignID()
!2675 = !DILocation(line: 0, scope: !2477, inlinedAt: !2676)
!2676 = distinct !DILocation(line: 1034, column: 37, scope: !2613)
!2677 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !2676)
!2678 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2676, atomGroup: 2, atomRank: 2)
!2679 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2676, atomGroup: 2, atomRank: 1)
!2680 = !DILocation(line: 0, scope: !2519, inlinedAt: !2676)
!2681 = !DILocation(line: 986, column: 12, scope: !2477, inlinedAt: !2676, atomGroup: 17, atomRank: 2)
!2682 = !DILocation(line: 1034, column: 9, scope: !2613)
!2683 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !2676, atomGroup: 17, atomRank: 1)
!2684 = !DILocation(line: 1034, column: 37, scope: !2613, atomGroup: 21, atomRank: 2)
!2685 = !DILocation(line: 1034, column: 22, scope: !2613)
!2686 = !DILocation(line: 1034, column: 35, scope: !2613, atomGroup: 21, atomRank: 1)
!2687 = !DILocation(line: 1035, column: 13, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2613, file: !328, line: 1035, column: 13)
!2689 = !DILocation(line: 1035, column: 26, scope: !2688)
!2690 = !DILocation(line: 1035, column: 39, scope: !2688, atomGroup: 22, atomRank: 2)
!2691 = !DILocation(line: 1035, column: 39, scope: !2688, atomGroup: 22, atomRank: 1)
!2692 = !DILocation(line: 1039, column: 9, scope: !2562)
!2693 = !DILocation(line: 1039, column: 36, scope: !2562)
!2694 = !DILocation(line: 1039, column: 36, scope: !2562, atomGroup: 24, atomRank: 2)
!2695 = !DILocation(line: 1040, column: 5, scope: !2562, atomGroup: 25, atomRank: 1)
!2696 = !DILocation(line: 1048, column: 9, scope: !2697, atomGroup: 31, atomRank: 1)
!2697 = distinct !DILexicalBlock(scope: !2562, file: !328, line: 1040, column: 19)
!2698 = !DILocation(line: 0, scope: !2697)
!2699 = !DILocation(line: 1050, column: 1, scope: !2562)
!2700 = !DILocation(line: 1050, column: 1, scope: !2562, atomGroup: 32, atomRank: 1)
!2701 = !DISubprogram(name: "EftGndDust_GetLightColors", scope: !89, file: !89, line: 406, type: !2702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2702 = !DISubroutineType(types: !2703)
!2703 = !{null, !2704, !2704}
!2704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!2705 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !89, file: !89, line: 389, type: !2706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2706 = !DISubroutineType(types: !2707)
!2707 = !{!37, !138}
!2708 = distinct !DISubprogram(name: "EftGndDust_SetDash", scope: !328, file: !328, line: 1053, type: !2563, scopeLine: 1053, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2709, keyInstructions: true)
!2709 = !{!2710, !2711, !2712, !2713, !2714}
!2710 = !DILocalVariable(name: "objId", arg: 1, scope: !2708, file: !328, line: 1053, type: !138)
!2711 = !DILocalVariable(name: "stop", arg: 2, scope: !2708, file: !328, line: 1053, type: !138)
!2712 = !DILocalVariable(name: "bright", arg: 3, scope: !2708, file: !328, line: 1053, type: !37)
!2713 = !DILocalVariable(name: "arg", scope: !2708, file: !328, line: 1054, type: !2481)
!2714 = !DILocalVariable(name: "w", scope: !2708, file: !328, line: 1055, type: !2571)
!2715 = distinct !DIAssignID()
!2716 = !DILocation(line: 0, scope: !2708)
!2717 = !DILocation(line: 1054, column: 5, scope: !2708)
!2718 = !DILocation(line: 1057, column: 9, scope: !2719)
!2719 = distinct !DILexicalBlock(scope: !2708, file: !328, line: 1057, column: 9)
!2720 = !DILocation(line: 1057, column: 21, scope: !2719, atomGroup: 1, atomRank: 2)
!2721 = !DILocation(line: 1057, column: 21, scope: !2719, atomGroup: 1, atomRank: 1)
!2722 = !DILocation(line: 1060, column: 22, scope: !2723)
!2723 = distinct !DILexicalBlock(scope: !2708, file: !328, line: 1060, column: 9)
!2724 = !DILocation(line: 1060, column: 9, scope: !2723)
!2725 = !DILocation(line: 1060, column: 34, scope: !2723, atomGroup: 3, atomRank: 2)
!2726 = !DILocation(line: 1060, column: 34, scope: !2723, atomGroup: 3, atomRank: 1)
!2727 = !DILocation(line: 1061, column: 9, scope: !2728)
!2728 = distinct !DILexicalBlock(scope: !2723, file: !328, line: 1060, column: 40)
!2729 = !DILocation(line: 1062, column: 9, scope: !2728)
!2730 = !DILocation(line: 1063, column: 214, scope: !2728)
!2731 = !DILocation(line: 1063, column: 9, scope: !2728)
!2732 = !DILocation(line: 1064, column: 214, scope: !2728)
!2733 = !DILocation(line: 1064, column: 9, scope: !2728)
!2734 = !DILocation(line: 1065, column: 39, scope: !2728)
!2735 = !DILocation(line: 1065, column: 49, scope: !2728)
!2736 = !DILocation(line: 1065, column: 9, scope: !2728)
!2737 = !DILocation(line: 1066, column: 19, scope: !2728, atomGroup: 4, atomRank: 2)
!2738 = !DILocation(line: 1066, column: 13, scope: !2728)
!2739 = !DILocation(line: 1066, column: 17, scope: !2728, atomGroup: 4, atomRank: 1)
!2740 = distinct !DIAssignID()
!2741 = !DILocation(line: 1067, column: 13, scope: !2728)
!2742 = !DILocation(line: 1067, column: 18, scope: !2728, atomGroup: 5, atomRank: 1)
!2743 = distinct !DIAssignID()
!2744 = !DILocation(line: 1068, column: 13, scope: !2728)
!2745 = !DILocation(line: 1068, column: 19, scope: !2728, atomGroup: 6, atomRank: 1)
!2746 = distinct !DIAssignID()
!2747 = !DILocation(line: 1069, column: 13, scope: !2728)
!2748 = !DILocation(line: 1069, column: 17, scope: !2728, atomGroup: 7, atomRank: 1)
!2749 = distinct !DIAssignID()
!2750 = !DILocation(line: 1070, column: 13, scope: !2728)
!2751 = !DILocation(line: 1070, column: 18, scope: !2728, atomGroup: 8, atomRank: 1)
!2752 = distinct !DIAssignID()
!2753 = !DILocation(line: 1071, column: 13, scope: !2728)
!2754 = !DILocation(line: 1071, column: 18, scope: !2728, atomGroup: 9, atomRank: 1)
!2755 = distinct !DIAssignID()
!2756 = !DILocation(line: 1072, column: 13, scope: !2728)
!2757 = !DILocation(line: 1072, column: 18, scope: !2728, atomGroup: 10, atomRank: 1)
!2758 = distinct !DIAssignID()
!2759 = !DILocation(line: 1073, column: 13, scope: !2728)
!2760 = !DILocation(line: 1073, column: 18, scope: !2728, atomGroup: 11, atomRank: 1)
!2761 = distinct !DIAssignID()
!2762 = !DILocation(line: 1074, column: 13, scope: !2728)
!2763 = !DILocation(line: 1074, column: 18, scope: !2728, atomGroup: 12, atomRank: 1)
!2764 = distinct !DIAssignID()
!2765 = !DILocation(line: 1075, column: 13, scope: !2728)
!2766 = !DILocation(line: 1075, column: 18, scope: !2728, atomGroup: 13, atomRank: 1)
!2767 = distinct !DIAssignID()
!2768 = !DILocation(line: 1076, column: 13, scope: !2728)
!2769 = !DILocation(line: 1076, column: 18, scope: !2728, atomGroup: 14, atomRank: 1)
!2770 = distinct !DIAssignID()
!2771 = !DILocation(line: 1077, column: 13, scope: !2728)
!2772 = !DILocation(line: 1077, column: 20, scope: !2728, atomGroup: 15, atomRank: 1)
!2773 = distinct !DIAssignID()
!2774 = !DILocation(line: 1078, column: 13, scope: !2728)
!2775 = !DILocation(line: 1078, column: 19, scope: !2728, atomGroup: 16, atomRank: 1)
!2776 = distinct !DIAssignID()
!2777 = !DILocation(line: 1079, column: 13, scope: !2728)
!2778 = !DILocation(line: 1079, column: 19, scope: !2728, atomGroup: 17, atomRank: 1)
!2779 = distinct !DIAssignID()
!2780 = !DILocation(line: 1080, column: 13, scope: !2728)
!2781 = !DILocation(line: 1080, column: 18, scope: !2728, atomGroup: 18, atomRank: 1)
!2782 = distinct !DIAssignID()
!2783 = !DILocation(line: 1081, column: 13, scope: !2728)
!2784 = !DILocation(line: 1081, column: 19, scope: !2728, atomGroup: 19, atomRank: 1)
!2785 = distinct !DIAssignID()
!2786 = !DILocation(line: 1082, column: 21, scope: !2728, atomGroup: 20, atomRank: 2)
!2787 = !DILocation(line: 1082, column: 13, scope: !2728)
!2788 = !DILocation(line: 1082, column: 19, scope: !2728, atomGroup: 20, atomRank: 1)
!2789 = distinct !DIAssignID()
!2790 = !DILocation(line: 0, scope: !2477, inlinedAt: !2791)
!2791 = distinct !DILocation(line: 1083, column: 36, scope: !2728)
!2792 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !2791)
!2793 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2791, atomGroup: 2, atomRank: 2)
!2794 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2791, atomGroup: 2, atomRank: 1)
!2795 = !DILocation(line: 0, scope: !2519, inlinedAt: !2791)
!2796 = !DILocation(line: 986, column: 12, scope: !2477, inlinedAt: !2791, atomGroup: 17, atomRank: 2)
!2797 = !DILocation(line: 1083, column: 9, scope: !2728)
!2798 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !2791, atomGroup: 17, atomRank: 1)
!2799 = !DILocation(line: 1083, column: 36, scope: !2728, atomGroup: 21, atomRank: 2)
!2800 = !DILocation(line: 1083, column: 22, scope: !2728)
!2801 = !DILocation(line: 1083, column: 34, scope: !2728, atomGroup: 21, atomRank: 1)
!2802 = !DILocation(line: 1084, column: 13, scope: !2803)
!2803 = distinct !DILexicalBlock(scope: !2728, file: !328, line: 1084, column: 13)
!2804 = !DILocation(line: 1084, column: 26, scope: !2803)
!2805 = !DILocation(line: 1084, column: 38, scope: !2803, atomGroup: 22, atomRank: 2)
!2806 = !DILocation(line: 1084, column: 38, scope: !2803, atomGroup: 22, atomRank: 1)
!2807 = !DILocation(line: 1088, column: 9, scope: !2708)
!2808 = !DILocation(line: 1088, column: 35, scope: !2708)
!2809 = !DILocation(line: 1088, column: 35, scope: !2708, atomGroup: 24, atomRank: 2)
!2810 = !DILocation(line: 1089, column: 5, scope: !2708, atomGroup: 25, atomRank: 1)
!2811 = !DILocation(line: 1091, column: 12, scope: !2812)
!2812 = distinct !DILexicalBlock(scope: !2708, file: !328, line: 1089, column: 19)
!2813 = !DILocation(line: 1091, column: 18, scope: !2812)
!2814 = !DILocation(line: 1091, column: 18, scope: !2812, atomGroup: 26, atomRank: 2)
!2815 = !DILocation(line: 1091, column: 18, scope: !2812, atomGroup: 26, atomRank: 1)
!2816 = !DILocation(line: 1092, column: 9, scope: !2812, atomGroup: 27, atomRank: 1)
!2817 = !DILocation(line: 1094, column: 12, scope: !2812)
!2818 = !DILocation(line: 1094, column: 18, scope: !2812)
!2819 = !DILocation(line: 1094, column: 18, scope: !2812, atomGroup: 28, atomRank: 2)
!2820 = !DILocation(line: 1094, column: 18, scope: !2812, atomGroup: 28, atomRank: 1)
!2821 = !DILocation(line: 1095, column: 9, scope: !2812, atomGroup: 29, atomRank: 1)
!2822 = !DILocation(line: 1097, column: 1, scope: !2708)
!2823 = !DILocation(line: 1097, column: 1, scope: !2708, atomGroup: 30, atomRank: 1)
!2824 = distinct !DISubprogram(name: "EftGndDust_SpawnBurst", scope: !328, file: !328, line: 1100, type: !2825, scopeLine: 1100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2827, keyInstructions: true)
!2825 = !DISubroutineType(types: !2826)
!2826 = !{null, !138, !37, !37}
!2827 = !{!2828, !2829, !2830, !2831}
!2828 = !DILocalVariable(name: "objId", arg: 1, scope: !2824, file: !328, line: 1100, type: !138)
!2829 = !DILocalVariable(name: "scale", arg: 2, scope: !2824, file: !328, line: 1100, type: !37)
!2830 = !DILocalVariable(name: "bright", arg: 3, scope: !2824, file: !328, line: 1100, type: !37)
!2831 = !DILocalVariable(name: "arg", scope: !2824, file: !328, line: 1101, type: !2481)
!2832 = distinct !DIAssignID()
!2833 = !DILocation(line: 0, scope: !2824)
!2834 = !DILocation(line: 1101, column: 5, scope: !2824)
!2835 = !DILocation(line: 1103, column: 9, scope: !2836)
!2836 = distinct !DILexicalBlock(scope: !2824, file: !328, line: 1103, column: 9)
!2837 = !DILocation(line: 1103, column: 21, scope: !2836, atomGroup: 1, atomRank: 2)
!2838 = !DILocation(line: 1103, column: 21, scope: !2836, atomGroup: 1, atomRank: 1)
!2839 = !DILocation(line: 1104, column: 9, scope: !2840)
!2840 = distinct !DILexicalBlock(scope: !2836, file: !328, line: 1103, column: 27)
!2841 = !DILocation(line: 1105, column: 9, scope: !2840)
!2842 = !DILocation(line: 1106, column: 214, scope: !2840)
!2843 = !DILocation(line: 1106, column: 9, scope: !2840)
!2844 = !DILocation(line: 1107, column: 214, scope: !2840)
!2845 = !DILocation(line: 1107, column: 9, scope: !2840)
!2846 = !DILocation(line: 1108, column: 39, scope: !2840)
!2847 = !DILocation(line: 1108, column: 49, scope: !2840)
!2848 = !DILocation(line: 1108, column: 9, scope: !2840)
!2849 = !DILocation(line: 1109, column: 19, scope: !2840, atomGroup: 2, atomRank: 2)
!2850 = !DILocation(line: 1109, column: 13, scope: !2840)
!2851 = !DILocation(line: 1109, column: 17, scope: !2840, atomGroup: 2, atomRank: 1)
!2852 = distinct !DIAssignID()
!2853 = !DILocation(line: 1110, column: 13, scope: !2840)
!2854 = !DILocation(line: 1110, column: 18, scope: !2840, atomGroup: 3, atomRank: 1)
!2855 = distinct !DIAssignID()
!2856 = !DILocation(line: 1111, column: 13, scope: !2840)
!2857 = !DILocation(line: 1111, column: 19, scope: !2840, atomGroup: 4, atomRank: 1)
!2858 = distinct !DIAssignID()
!2859 = !DILocation(line: 1112, column: 13, scope: !2840)
!2860 = !DILocation(line: 1112, column: 17, scope: !2840, atomGroup: 5, atomRank: 1)
!2861 = distinct !DIAssignID()
!2862 = !DILocation(line: 1113, column: 13, scope: !2840)
!2863 = !DILocation(line: 1113, column: 18, scope: !2840, atomGroup: 6, atomRank: 1)
!2864 = distinct !DIAssignID()
!2865 = !DILocation(line: 1114, column: 13, scope: !2840)
!2866 = !DILocation(line: 1114, column: 18, scope: !2840, atomGroup: 7, atomRank: 1)
!2867 = distinct !DIAssignID()
!2868 = !DILocation(line: 1115, column: 13, scope: !2840)
!2869 = !DILocation(line: 1115, column: 18, scope: !2840, atomGroup: 8, atomRank: 1)
!2870 = distinct !DIAssignID()
!2871 = !DILocation(line: 1116, column: 13, scope: !2840)
!2872 = !DILocation(line: 1116, column: 18, scope: !2840, atomGroup: 9, atomRank: 1)
!2873 = distinct !DIAssignID()
!2874 = !DILocation(line: 1117, column: 13, scope: !2840)
!2875 = !DILocation(line: 1117, column: 18, scope: !2840, atomGroup: 10, atomRank: 1)
!2876 = distinct !DIAssignID()
!2877 = !DILocation(line: 1118, column: 13, scope: !2840)
!2878 = !DILocation(line: 1118, column: 18, scope: !2840, atomGroup: 11, atomRank: 1)
!2879 = distinct !DIAssignID()
!2880 = !DILocation(line: 1119, column: 13, scope: !2840)
!2881 = !DILocation(line: 1119, column: 20, scope: !2840, atomGroup: 12, atomRank: 1)
!2882 = distinct !DIAssignID()
!2883 = !DILocation(line: 1120, column: 21, scope: !2840, atomGroup: 13, atomRank: 2)
!2884 = !DILocation(line: 1120, column: 13, scope: !2840)
!2885 = distinct !DIAssignID()
!2886 = !DILocation(line: 1121, column: 27, scope: !2887, atomGroup: 14, atomRank: 2)
!2887 = distinct !DILexicalBlock(scope: !2840, file: !328, line: 1121, column: 13)
!2888 = !DILocation(line: 1121, column: 27, scope: !2887, atomGroup: 14, atomRank: 1)
!2889 = !DILocation(line: 1124, column: 19, scope: !2840, atomGroup: 16, atomRank: 2)
!2890 = !DILocation(line: 1124, column: 19, scope: !2840, atomGroup: 16, atomRank: 1)
!2891 = distinct !DIAssignID()
!2892 = !DILocation(line: 0, scope: !2477, inlinedAt: !2893)
!2893 = distinct !DILocation(line: 1125, column: 9, scope: !2840)
!2894 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !2893)
!2895 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2893, atomGroup: 2, atomRank: 2)
!2896 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2893, atomGroup: 2, atomRank: 1)
!2897 = !DILocation(line: 0, scope: !2519, inlinedAt: !2893)
!2898 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !2893, atomGroup: 17, atomRank: 1)
!2899 = !DILocation(line: 1127, column: 1, scope: !2824)
!2900 = !DILocation(line: 1127, column: 1, scope: !2824, atomGroup: 17, atomRank: 1)
!2901 = distinct !DISubprogram(name: "EftGndDust_SpawnLanding", scope: !328, file: !328, line: 1130, type: !2902, scopeLine: 1130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2904, keyInstructions: true)
!2902 = !DISubroutineType(types: !2903)
!2903 = !{null, !138, !209, !209, !37}
!2904 = !{!2905, !2906, !2907, !2908, !2909, !2910}
!2905 = !DILocalVariable(name: "objId", arg: 1, scope: !2901, file: !328, line: 1130, type: !138)
!2906 = !DILocalVariable(name: "pos", arg: 2, scope: !2901, file: !328, line: 1130, type: !209)
!2907 = !DILocalVariable(name: "normal", arg: 3, scope: !2901, file: !328, line: 1130, type: !209)
!2908 = !DILocalVariable(name: "bright", arg: 4, scope: !2901, file: !328, line: 1130, type: !37)
!2909 = !DILocalVariable(name: "arg", scope: !2901, file: !328, line: 1131, type: !2481)
!2910 = !DILocalVariable(name: "up", scope: !2901, file: !328, line: 1132, type: !125)
!2911 = distinct !DIAssignID()
!2912 = !DILocation(line: 0, scope: !2901)
!2913 = distinct !DIAssignID()
!2914 = !DILocation(line: 1131, column: 5, scope: !2901)
!2915 = !DILocation(line: 1132, column: 5, scope: !2901)
!2916 = !DILocation(line: 1132, column: 13, scope: !2901, atomGroup: 1, atomRank: 1)
!2917 = distinct !DIAssignID()
!2918 = !DILocation(line: 1134, column: 9, scope: !2919)
!2919 = distinct !DILexicalBlock(scope: !2901, file: !328, line: 1134, column: 9)
!2920 = !DILocation(line: 1134, column: 21, scope: !2919, atomGroup: 2, atomRank: 2)
!2921 = !DILocation(line: 1134, column: 21, scope: !2919, atomGroup: 2, atomRank: 1)
!2922 = !DILocation(line: 1135, column: 9, scope: !2923)
!2923 = distinct !DILexicalBlock(scope: !2919, file: !328, line: 1134, column: 27)
!2924 = !DILocation(line: 1136, column: 9, scope: !2923)
!2925 = !DILocation(line: 1137, column: 182, scope: !2923)
!2926 = !DILocation(line: 1137, column: 9, scope: !2923)
!2927 = !DILocation(line: 1138, column: 13, scope: !2923)
!2928 = !DILocation(line: 1138, column: 20, scope: !2923, atomGroup: 3, atomRank: 1)
!2929 = distinct !DIAssignID()
!2930 = !DILocation(line: 1139, column: 19, scope: !2923, atomGroup: 4, atomRank: 2)
!2931 = !DILocation(line: 1139, column: 13, scope: !2923)
!2932 = !DILocation(line: 1139, column: 17, scope: !2923, atomGroup: 4, atomRank: 1)
!2933 = distinct !DIAssignID()
!2934 = !DILocation(line: 1140, column: 13, scope: !2923)
!2935 = !DILocation(line: 1140, column: 19, scope: !2923, atomGroup: 5, atomRank: 1)
!2936 = distinct !DIAssignID()
!2937 = !DILocation(line: 0, scope: !2477, inlinedAt: !2938)
!2938 = distinct !DILocation(line: 1141, column: 9, scope: !2923)
!2939 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !2938)
!2940 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2938, atomGroup: 2, atomRank: 2)
!2941 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2938, atomGroup: 2, atomRank: 1)
!2942 = !DILocation(line: 0, scope: !2519, inlinedAt: !2938)
!2943 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !2938, atomGroup: 17, atomRank: 1)
!2944 = !DILocation(line: 1143, column: 1, scope: !2901)
!2945 = !DILocation(line: 1143, column: 1, scope: !2901, atomGroup: 6, atomRank: 1)
!2946 = distinct !DISubprogram(name: "EftGndDust_SpawnLandingScaled", scope: !328, file: !328, line: 1146, type: !2947, scopeLine: 1146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2949, keyInstructions: true)
!2947 = !DISubroutineType(types: !2948)
!2948 = !{null, !138, !209, !209, !37, !37}
!2949 = !{!2950, !2951, !2952, !2953, !2954, !2955, !2956}
!2950 = !DILocalVariable(name: "objId", arg: 1, scope: !2946, file: !328, line: 1146, type: !138)
!2951 = !DILocalVariable(name: "pos", arg: 2, scope: !2946, file: !328, line: 1146, type: !209)
!2952 = !DILocalVariable(name: "dir", arg: 3, scope: !2946, file: !328, line: 1146, type: !209)
!2953 = !DILocalVariable(name: "bright", arg: 4, scope: !2946, file: !328, line: 1146, type: !37)
!2954 = !DILocalVariable(name: "scale", arg: 5, scope: !2946, file: !328, line: 1146, type: !37)
!2955 = !DILocalVariable(name: "arg", scope: !2946, file: !328, line: 1147, type: !2481)
!2956 = !DILocalVariable(name: "up", scope: !2946, file: !328, line: 1148, type: !125)
!2957 = distinct !DIAssignID()
!2958 = !DILocation(line: 0, scope: !2946)
!2959 = distinct !DIAssignID()
!2960 = !DILocation(line: 1147, column: 5, scope: !2946)
!2961 = !DILocation(line: 1148, column: 5, scope: !2946)
!2962 = !DILocation(line: 1148, column: 13, scope: !2946, atomGroup: 1, atomRank: 1)
!2963 = distinct !DIAssignID()
!2964 = !DILocation(line: 1150, column: 9, scope: !2965)
!2965 = distinct !DILexicalBlock(scope: !2946, file: !328, line: 1150, column: 9)
!2966 = !DILocation(line: 1150, column: 21, scope: !2965, atomGroup: 2, atomRank: 2)
!2967 = !DILocation(line: 1150, column: 21, scope: !2965, atomGroup: 2, atomRank: 1)
!2968 = !DILocation(line: 1151, column: 9, scope: !2969)
!2969 = distinct !DILexicalBlock(scope: !2965, file: !328, line: 1150, column: 27)
!2970 = !DILocation(line: 1152, column: 9, scope: !2969)
!2971 = !DILocation(line: 1153, column: 182, scope: !2969)
!2972 = !DILocation(line: 1153, column: 9, scope: !2969)
!2973 = !DILocation(line: 1154, column: 13, scope: !2969)
!2974 = !DILocation(line: 1154, column: 20, scope: !2969, atomGroup: 3, atomRank: 1)
!2975 = distinct !DIAssignID()
!2976 = !DILocation(line: 1155, column: 19, scope: !2969, atomGroup: 4, atomRank: 2)
!2977 = !DILocation(line: 1155, column: 13, scope: !2969)
!2978 = !DILocation(line: 1155, column: 17, scope: !2969, atomGroup: 4, atomRank: 1)
!2979 = distinct !DIAssignID()
!2980 = !DILocation(line: 1156, column: 13, scope: !2969)
!2981 = !DILocation(line: 1156, column: 19, scope: !2969, atomGroup: 5, atomRank: 1)
!2982 = distinct !DIAssignID()
!2983 = !DILocation(line: 0, scope: !2477, inlinedAt: !2984)
!2984 = distinct !DILocation(line: 1157, column: 9, scope: !2969)
!2985 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !2984)
!2986 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2984, atomGroup: 2, atomRank: 2)
!2987 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !2984, atomGroup: 2, atomRank: 1)
!2988 = !DILocation(line: 0, scope: !2519, inlinedAt: !2984)
!2989 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !2984, atomGroup: 17, atomRank: 1)
!2990 = !DILocation(line: 1159, column: 1, scope: !2946)
!2991 = !DILocation(line: 1159, column: 1, scope: !2946, atomGroup: 6, atomRank: 1)
!2992 = distinct !DISubprogram(name: "EftGndDust_Stub", scope: !328, file: !328, line: 1162, type: !2993, scopeLine: 1162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2995, keyInstructions: true)
!2993 = !DISubroutineType(types: !2994)
!2994 = !{null, !138, !37}
!2995 = !{!2996, !2997}
!2996 = !DILocalVariable(name: "objId", arg: 1, scope: !2992, file: !328, line: 1162, type: !138)
!2997 = !DILocalVariable(name: "scale", arg: 2, scope: !2992, file: !328, line: 1162, type: !37)
!2998 = !DILocation(line: 0, scope: !2992)
!2999 = !DILocation(line: 1163, column: 1, scope: !2992, atomGroup: 1, atomRank: 1)
!3000 = distinct !DISubprogram(name: "EftGndDust_SpawnImpact", scope: !328, file: !328, line: 1167, type: !3001, scopeLine: 1167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3003, keyInstructions: true)
!3001 = !DISubroutineType(types: !3002)
!3002 = !{null, !138, !209, !37}
!3003 = !{!3004, !3005, !3006, !3007, !3008}
!3004 = !DILocalVariable(name: "objId", arg: 1, scope: !3000, file: !328, line: 1167, type: !138)
!3005 = !DILocalVariable(name: "pos", arg: 2, scope: !3000, file: !328, line: 1167, type: !209)
!3006 = !DILocalVariable(name: "bright", arg: 3, scope: !3000, file: !328, line: 1167, type: !37)
!3007 = !DILocalVariable(name: "arg", scope: !3000, file: !328, line: 1168, type: !2481)
!3008 = !DILocalVariable(name: "up", scope: !3000, file: !328, line: 1169, type: !125)
!3009 = distinct !DIAssignID()
!3010 = !DILocation(line: 0, scope: !3000)
!3011 = distinct !DIAssignID()
!3012 = !DILocation(line: 1168, column: 5, scope: !3000)
!3013 = !DILocation(line: 1169, column: 5, scope: !3000)
!3014 = !DILocation(line: 1169, column: 13, scope: !3000, atomGroup: 1, atomRank: 1)
!3015 = distinct !DIAssignID()
!3016 = !DILocation(line: 1171, column: 9, scope: !3017)
!3017 = distinct !DILexicalBlock(scope: !3000, file: !328, line: 1171, column: 9)
!3018 = !DILocation(line: 1171, column: 21, scope: !3017, atomGroup: 2, atomRank: 2)
!3019 = !DILocation(line: 1171, column: 21, scope: !3017, atomGroup: 2, atomRank: 1)
!3020 = !DILocation(line: 1172, column: 9, scope: !3021)
!3021 = distinct !DILexicalBlock(scope: !3017, file: !328, line: 1171, column: 27)
!3022 = !DILocation(line: 1173, column: 9, scope: !3021)
!3023 = !DILocation(line: 1174, column: 182, scope: !3021)
!3024 = !DILocation(line: 1174, column: 9, scope: !3021)
!3025 = !DILocation(line: 1175, column: 13, scope: !3021)
!3026 = !DILocation(line: 1175, column: 20, scope: !3021, atomGroup: 3, atomRank: 1)
!3027 = distinct !DIAssignID()
!3028 = !DILocation(line: 1176, column: 19, scope: !3021, atomGroup: 4, atomRank: 2)
!3029 = !DILocation(line: 1176, column: 13, scope: !3021)
!3030 = !DILocation(line: 1176, column: 17, scope: !3021, atomGroup: 4, atomRank: 1)
!3031 = distinct !DIAssignID()
!3032 = !DILocation(line: 0, scope: !2477, inlinedAt: !3033)
!3033 = distinct !DILocation(line: 1177, column: 9, scope: !3021)
!3034 = !DILocation(line: 963, column: 9, scope: !2514, inlinedAt: !3033)
!3035 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !3033, atomGroup: 2, atomRank: 2)
!3036 = !DILocation(line: 963, column: 21, scope: !2514, inlinedAt: !3033, atomGroup: 2, atomRank: 1)
!3037 = !DILocation(line: 0, scope: !2519, inlinedAt: !3033)
!3038 = !DILocation(line: 986, column: 5, scope: !2477, inlinedAt: !3033, atomGroup: 17, atomRank: 1)
!3039 = !DILocation(line: 1179, column: 1, scope: !3000)
!3040 = !DILocation(line: 1179, column: 1, scope: !3000, atomGroup: 5, atomRank: 1)
!3041 = distinct !DISubprogram(name: "EftGndDust_InitTemplate", scope: !328, file: !328, line: 1190, type: !2073, scopeLine: 1190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3042, keyInstructions: true)
!3042 = !{!3043, !3044}
!3043 = !DILocalVariable(name: "t", scope: !3041, file: !328, line: 1191, type: !2532)
!3044 = !DILocalVariable(name: "stg", scope: !3041, file: !328, line: 1192, type: !3045)
!3045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3046, size: 32)
!3046 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustStage", file: !89, line: 272, baseType: !3047)
!3047 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustStage", file: !89, line: 263, size: 192, elements: !3048)
!3048 = !{!3049, !3050, !3051, !3052, !3053, !3054, !3055, !3056}
!3049 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !3047, file: !89, line: 264, baseType: !138, size: 32)
!3050 = !DIDerivedType(tag: DW_TAG_member, name: "colA", scope: !3047, file: !89, line: 265, baseType: !274, size: 32, offset: 32)
!3051 = !DIDerivedType(tag: DW_TAG_member, name: "colB", scope: !3047, file: !89, line: 266, baseType: !274, size: 32, offset: 64)
!3052 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !3047, file: !89, line: 267, baseType: !37, size: 32, offset: 96)
!3053 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !3047, file: !89, line: 268, baseType: !37, size: 32, offset: 128)
!3054 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3047, file: !89, line: 269, baseType: !75, size: 16, offset: 160)
!3055 = !DIDerivedType(tag: DW_TAG_member, name: "rMin", scope: !3047, file: !89, line: 270, baseType: !31, size: 8, offset: 176)
!3056 = !DIDerivedType(tag: DW_TAG_member, name: "rMax", scope: !3047, file: !89, line: 271, baseType: !31, size: 8, offset: 184)
!3057 = !DILocation(line: 1191, column: 41, scope: !3041)
!3058 = !DILocation(line: 0, scope: !3041)
!3059 = !DILocation(line: 1194, column: 21, scope: !3060, atomGroup: 2, atomRank: 2)
!3060 = distinct !DILexicalBlock(scope: !3041, file: !328, line: 1194, column: 9)
!3061 = !DILocation(line: 1194, column: 21, scope: !3060, atomGroup: 2, atomRank: 1)
!3062 = !DILocation(line: 1191, column: 54, scope: !3041, atomGroup: 1, atomRank: 2)
!3063 = !DILocation(line: 1195, column: 183, scope: !3064)
!3064 = distinct !DILexicalBlock(scope: !3060, file: !328, line: 1194, column: 27)
!3065 = !DILocation(line: 1195, column: 9, scope: !3064)
!3066 = !DILocation(line: 1196, column: 213, scope: !3064)
!3067 = !DILocation(line: 1196, column: 183, scope: !3064)
!3068 = !DILocation(line: 1196, column: 9, scope: !3064)
!3069 = !DILocation(line: 1197, column: 213, scope: !3064)
!3070 = !DILocation(line: 1197, column: 183, scope: !3064)
!3071 = !DILocation(line: 1197, column: 9, scope: !3064)
!3072 = !DILocation(line: 1200, column: 12, scope: !3064)
!3073 = !DILocation(line: 1200, column: 20, scope: !3064, atomGroup: 3, atomRank: 1)
!3074 = !DILocation(line: 1201, column: 9, scope: !3064)
!3075 = !DILocation(line: 1201, column: 20, scope: !3064, atomGroup: 4, atomRank: 1)
!3076 = !DILocation(line: 1202, column: 9, scope: !3064)
!3077 = !DILocation(line: 1202, column: 20, scope: !3064, atomGroup: 5, atomRank: 1)
!3078 = !DILocation(line: 1203, column: 12, scope: !3064)
!3079 = !DILocation(line: 1203, column: 17, scope: !3064, atomGroup: 6, atomRank: 1)
!3080 = !DILocation(line: 1204, column: 12, scope: !3064)
!3081 = !DILocation(line: 1204, column: 18, scope: !3064, atomGroup: 7, atomRank: 1)
!3082 = !DILocation(line: 1205, column: 12, scope: !3064)
!3083 = !DILocation(line: 1205, column: 20, scope: !3064, atomGroup: 8, atomRank: 1)
!3084 = !DILocation(line: 1206, column: 9, scope: !3064)
!3085 = !DILocation(line: 1206, column: 20, scope: !3064, atomGroup: 9, atomRank: 1)
!3086 = !DILocation(line: 1207, column: 9, scope: !3064)
!3087 = !DILocation(line: 1207, column: 20, scope: !3064, atomGroup: 10, atomRank: 1)
!3088 = !DILocation(line: 1208, column: 9, scope: !3064)
!3089 = !DILocation(line: 1208, column: 20, scope: !3064, atomGroup: 11, atomRank: 1)
!3090 = !DILocation(line: 1209, column: 9, scope: !3064)
!3091 = !DILocation(line: 1209, column: 20, scope: !3064, atomGroup: 12, atomRank: 1)
!3092 = !DILocation(line: 1210, column: 12, scope: !3064)
!3093 = !DILocation(line: 1210, column: 18, scope: !3064, atomGroup: 13, atomRank: 1)
!3094 = !DILocation(line: 1211, column: 12, scope: !3064)
!3095 = !DILocation(line: 1211, column: 16, scope: !3064, atomGroup: 14, atomRank: 1)
!3096 = !DILocation(line: 1212, column: 12, scope: !3064)
!3097 = !DILocation(line: 1212, column: 16, scope: !3064, atomGroup: 15, atomRank: 1)
!3098 = !DILocation(line: 1213, column: 12, scope: !3064)
!3099 = !DILocation(line: 1213, column: 18, scope: !3064, atomGroup: 16, atomRank: 1)
!3100 = !DILocation(line: 1214, column: 12, scope: !3064)
!3101 = !DILocation(line: 1214, column: 17, scope: !3064, atomGroup: 17, atomRank: 1)
!3102 = !DILocation(line: 1215, column: 12, scope: !3064)
!3103 = !DILocation(line: 1215, column: 17, scope: !3064, atomGroup: 18, atomRank: 1)
!3104 = !DILocation(line: 1216, column: 12, scope: !3064)
!3105 = !DILocation(line: 1216, column: 17, scope: !3064, atomGroup: 19, atomRank: 1)
!3106 = !DILocation(line: 1217, column: 12, scope: !3064)
!3107 = !DILocation(line: 1217, column: 17, scope: !3064, atomGroup: 20, atomRank: 1)
!3108 = !DILocation(line: 1218, column: 12, scope: !3064)
!3109 = !DILocation(line: 1218, column: 17, scope: !3064, atomGroup: 21, atomRank: 1)
!3110 = !DILocation(line: 1219, column: 12, scope: !3064)
!3111 = !DILocation(line: 1219, column: 19, scope: !3064, atomGroup: 22, atomRank: 1)
!3112 = !DILocation(line: 1220, column: 12, scope: !3064)
!3113 = !DILocation(line: 1220, column: 17, scope: !3064, atomGroup: 23, atomRank: 1)
!3114 = !DILocation(line: 1221, column: 12, scope: !3064)
!3115 = !DILocation(line: 1221, column: 18, scope: !3064, atomGroup: 24, atomRank: 1)
!3116 = !DILocation(line: 1222, column: 12, scope: !3064)
!3117 = !DILocation(line: 1222, column: 17, scope: !3064, atomGroup: 25, atomRank: 1)
!3118 = !DILocation(line: 1223, column: 12, scope: !3064)
!3119 = !DILocation(line: 1223, column: 17, scope: !3064, atomGroup: 26, atomRank: 1)
!3120 = !DILocation(line: 1224, column: 12, scope: !3064)
!3121 = !DILocation(line: 1224, column: 18, scope: !3064, atomGroup: 27, atomRank: 1)
!3122 = !DILocation(line: 1225, column: 15, scope: !3064, atomGroup: 28, atomRank: 3)
!3123 = !DILocation(line: 1225, column: 15, scope: !3064, atomGroup: 28, atomRank: 2)
!3124 = !DILocation(line: 1226, column: 18, scope: !3125)
!3125 = distinct !DILexicalBlock(scope: !3064, file: !328, line: 1226, column: 13)
!3126 = !DILocation(line: 1226, column: 26, scope: !3125, atomGroup: 29, atomRank: 2)
!3127 = !DILocation(line: 1226, column: 26, scope: !3125, atomGroup: 29, atomRank: 1)
!3128 = !DILocation(line: 1227, column: 31, scope: !3129)
!3129 = distinct !DILexicalBlock(scope: !3125, file: !328, line: 1226, column: 32)
!3130 = !DILocation(line: 1227, column: 26, scope: !3129, atomGroup: 30, atomRank: 2)
!3131 = !DILocation(line: 1227, column: 24, scope: !3129, atomGroup: 30, atomRank: 1)
!3132 = !DILocation(line: 1228, column: 26, scope: !3129)
!3133 = !DILocation(line: 1228, column: 26, scope: !3129, atomGroup: 31, atomRank: 2)
!3134 = !DILocation(line: 1228, column: 24, scope: !3129, atomGroup: 31, atomRank: 1)
!3135 = !DILocation(line: 1229, column: 26, scope: !3129)
!3136 = !DILocation(line: 1229, column: 26, scope: !3129, atomGroup: 32, atomRank: 2)
!3137 = !DILocation(line: 1229, column: 24, scope: !3129, atomGroup: 32, atomRank: 1)
!3138 = !DILocation(line: 1230, column: 26, scope: !3129)
!3139 = !DILocation(line: 1230, column: 26, scope: !3129, atomGroup: 33, atomRank: 2)
!3140 = !DILocation(line: 1230, column: 24, scope: !3129, atomGroup: 33, atomRank: 1)
!3141 = !DILocation(line: 1231, column: 31, scope: !3129)
!3142 = !DILocation(line: 1231, column: 26, scope: !3129, atomGroup: 34, atomRank: 2)
!3143 = !DILocation(line: 1231, column: 24, scope: !3129, atomGroup: 34, atomRank: 1)
!3144 = !DILocation(line: 1232, column: 26, scope: !3129)
!3145 = !DILocation(line: 1232, column: 26, scope: !3129, atomGroup: 35, atomRank: 2)
!3146 = !DILocation(line: 1232, column: 24, scope: !3129, atomGroup: 35, atomRank: 1)
!3147 = !DILocation(line: 1233, column: 26, scope: !3129)
!3148 = !DILocation(line: 1233, column: 26, scope: !3129, atomGroup: 36, atomRank: 2)
!3149 = !DILocation(line: 1233, column: 24, scope: !3129, atomGroup: 36, atomRank: 1)
!3150 = !DILocation(line: 1234, column: 26, scope: !3129)
!3151 = !DILocation(line: 1234, column: 26, scope: !3129, atomGroup: 37, atomRank: 2)
!3152 = !DILocation(line: 1234, column: 24, scope: !3129, atomGroup: 37, atomRank: 1)
!3153 = !DILocation(line: 1235, column: 29, scope: !3129)
!3154 = !DILocation(line: 1235, column: 29, scope: !3129, atomGroup: 38, atomRank: 2)
!3155 = !DILocation(line: 1235, column: 22, scope: !3129, atomGroup: 38, atomRank: 1)
!3156 = !DILocation(line: 1236, column: 29, scope: !3129)
!3157 = !DILocation(line: 1236, column: 29, scope: !3129, atomGroup: 39, atomRank: 2)
!3158 = !DILocation(line: 1236, column: 22, scope: !3129, atomGroup: 39, atomRank: 1)
!3159 = !DILocation(line: 1237, column: 28, scope: !3129)
!3160 = !DILocation(line: 1237, column: 28, scope: !3129, atomGroup: 40, atomRank: 2)
!3161 = !DILocation(line: 1237, column: 21, scope: !3129, atomGroup: 40, atomRank: 1)
!3162 = !DILocation(line: 1238, column: 28, scope: !3129)
!3163 = !DILocation(line: 1238, column: 28, scope: !3129, atomGroup: 41, atomRank: 3)
!3164 = !DILocation(line: 1238, column: 23, scope: !3129, atomGroup: 41, atomRank: 2)
!3165 = !DILocation(line: 1238, column: 21, scope: !3129, atomGroup: 41, atomRank: 1)
!3166 = !DILocation(line: 1239, column: 28, scope: !3129)
!3167 = !DILocation(line: 1239, column: 28, scope: !3129, atomGroup: 42, atomRank: 3)
!3168 = !DILocation(line: 1239, column: 23, scope: !3129, atomGroup: 42, atomRank: 2)
!3169 = !DILocation(line: 1239, column: 21, scope: !3129, atomGroup: 42, atomRank: 1)
!3170 = !DILocation(line: 1240, column: 9, scope: !3129)
!3171 = !DILocation(line: 1242, column: 1, scope: !3041, atomGroup: 43, atomRank: 1)
!3172 = !DISubprogram(name: "BtlStage_GetList68", scope: !89, file: !89, line: 393, type: !3173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3173 = !DISubroutineType(types: !3174)
!3174 = !{!3175}
!3175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3046, size: 64)
!3176 = distinct !DISubprogram(name: "EftGndDustMgr_Init", scope: !328, file: !328, line: 1245, type: !242, scopeLine: 1245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3177, keyInstructions: true)
!3177 = !{!3178, !3179, !3180, !3182, !3183, !3186}
!3178 = !DILocalVariable(name: "task", arg: 1, scope: !3176, file: !328, line: 1245, type: !244)
!3179 = !DILocalVariable(name: "i", scope: !3176, file: !328, line: 1246, type: !138)
!3180 = !DILocalVariable(name: "__r2l4", scope: !3181, file: !328, line: 1248, type: !5)
!3181 = distinct !DILexicalBlock(scope: !3176, file: !328, line: 1248, column: 20)
!3182 = !DILocalVariable(name: "__r2l5", scope: !3181, file: !328, line: 1248, type: !138)
!3183 = !DILocalVariable(name: "__r2l6", scope: !3184, file: !328, line: 1260, type: !3185)
!3184 = distinct !DILexicalBlock(scope: !3176, file: !328, line: 1260, column: 6)
!3185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 64)
!3186 = !DILocalVariable(name: "__r2l7", scope: !3184, file: !328, line: 1260, type: !3187)
!3187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3188, size: 32)
!3188 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustTex", file: !89, line: 238, baseType: !3189)
!3189 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustTex", file: !89, line: 235, size: 1088, elements: !3190)
!3190 = !{!3191, !3195}
!3191 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3189, file: !89, line: 236, baseType: !3192, size: 1056)
!3192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 1056, elements: !3193)
!3193 = !{!3194}
!3194 = !DISubrange(count: 132)
!3195 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !3189, file: !89, line: 237, baseType: !138, size: 32, offset: 1056)
!3196 = !DILocation(line: 0, scope: !3176)
!3197 = !DILocation(line: 0, scope: !3181)
!3198 = !DILocation(line: 1248, column: 91, scope: !3181, atomGroup: 3, atomRank: 2)
!3199 = !DILocation(line: 1248, column: 114, scope: !3181, atomGroup: 1, atomRank: 2)
!3200 = !DILocation(line: 1248, column: 19, scope: !3176, atomGroup: 1, atomRank: 2)
!3201 = !DILocation(line: 1248, column: 17, scope: !3176, atomGroup: 1, atomRank: 1)
!3202 = !DILocation(line: 1249, column: 5, scope: !3176)
!3203 = !DILocation(line: 1250, column: 28, scope: !3176)
!3204 = !DILocation(line: 1250, column: 18, scope: !3176)
!3205 = !DILocation(line: 1250, column: 26, scope: !3176, atomGroup: 4, atomRank: 1)
!3206 = !DILocation(line: 1251, column: 29, scope: !3176)
!3207 = !DILocation(line: 1251, column: 15, scope: !3176)
!3208 = !DILocation(line: 1251, column: 5, scope: !3176)
!3209 = !DILocation(line: 1252, column: 5, scope: !3176, atomGroup: 196, atomRank: 1)
!3210 = !DILocation(line: 1253, column: 24, scope: !3211)
!3211 = distinct !DILexicalBlock(scope: !3212, file: !328, line: 1252, column: 30)
!3212 = distinct !DILexicalBlock(scope: !3176, file: !328, line: 1252, column: 5)
!3213 = !DILocation(line: 1253, column: 37, scope: !3211)
!3214 = !DILocation(line: 1253, column: 23, scope: !3211)
!3215 = !DILocation(line: 1253, column: 60, scope: !3211)
!3216 = !DILocation(line: 1253, column: 47, scope: !3211)
!3217 = !DILocation(line: 1253, column: 46, scope: !3211)
!3218 = !DILocation(line: 1253, column: 9, scope: !3211)
!3219 = !DILocation(line: 1252, column: 26, scope: !3212, atomGroup: 8, atomRank: 2)
!3220 = !DILocation(line: 1252, column: 19, scope: !3212, atomGroup: 6, atomRank: 1)
!3221 = !DILocation(line: 1252, column: 5, scope: !3176, atomGroup: 7, atomRank: 1)
!3222 = distinct !{!3222, !3223, !3224}
!3223 = !DILocation(line: 1252, column: 5, scope: !3176)
!3224 = !DILocation(line: 1254, column: 5, scope: !3176)
!3225 = !DILocation(line: 1255, column: 28, scope: !3176)
!3226 = !DILocation(line: 1255, column: 41, scope: !3176)
!3227 = !DILocation(line: 1255, column: 5, scope: !3176)
!3228 = !DILocation(line: 1255, column: 26, scope: !3176, atomGroup: 10, atomRank: 1)
!3229 = !DILocation(line: 1256, column: 16, scope: !3176)
!3230 = !DILocation(line: 1256, column: 15, scope: !3176)
!3231 = !DILocation(line: 1256, column: 5, scope: !3176)
!3232 = !DILocation(line: 1257, column: 5, scope: !3176, atomGroup: 198, atomRank: 1)
!3233 = !DILocation(line: 1258, column: 24, scope: !3234)
!3234 = distinct !DILexicalBlock(scope: !3235, file: !328, line: 1257, column: 30)
!3235 = distinct !DILexicalBlock(scope: !3176, file: !328, line: 1257, column: 5)
!3236 = !DILocation(line: 1258, column: 23, scope: !3234)
!3237 = !DILocation(line: 1258, column: 47, scope: !3234)
!3238 = !DILocation(line: 1258, column: 46, scope: !3234)
!3239 = !DILocation(line: 1258, column: 9, scope: !3234)
!3240 = !DILocation(line: 1257, column: 26, scope: !3235, atomGroup: 14, atomRank: 2)
!3241 = !DILocation(line: 1257, column: 19, scope: !3235, atomGroup: 12, atomRank: 1)
!3242 = !DILocation(line: 1257, column: 5, scope: !3176, atomGroup: 13, atomRank: 1)
!3243 = distinct !{!3243, !3244, !3245}
!3244 = !DILocation(line: 1257, column: 5, scope: !3176)
!3245 = !DILocation(line: 1259, column: 5, scope: !3176)
!3246 = !DILocation(line: 1260, column: 30, scope: !3184, atomGroup: 16, atomRank: 2)
!3247 = !DILocation(line: 0, scope: !3184)
!3248 = !DILocation(line: 1260, column: 84, scope: !3184)
!3249 = !DILocation(line: 1260, column: 97, scope: !3184, atomGroup: 17, atomRank: 2)
!3250 = !DILocation(line: 1260, column: 119, scope: !3184)
!3251 = !DILocation(line: 1260, column: 103, scope: !3184)
!3252 = !DILocation(line: 1261, column: 28, scope: !3176)
!3253 = !DILocation(line: 1261, column: 41, scope: !3176, atomGroup: 18, atomRank: 2)
!3254 = !DILocation(line: 1261, column: 18, scope: !3176)
!3255 = !DILocation(line: 1261, column: 25, scope: !3176, atomGroup: 18, atomRank: 1)
!3256 = !DILocation(line: 1262, column: 23, scope: !3176, atomGroup: 19, atomRank: 3)
!3257 = !DILocation(line: 1262, column: 23, scope: !3176, atomGroup: 19, atomRank: 2)
!3258 = !DILocation(line: 1262, column: 21, scope: !3176, atomGroup: 19, atomRank: 1)
!3259 = !DILocation(line: 1263, column: 5, scope: !3176)
!3260 = !DILocation(line: 1264, column: 1, scope: !3176, atomGroup: 20, atomRank: 1)
!3261 = !DISubprogram(name: "List_Init", scope: !281, file: !281, line: 37, type: !3262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3262 = !DISubroutineType(types: !3263)
!3263 = !{null, !3264}
!3264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2587, size: 64)
!3265 = !DISubprogram(name: "List_PushBack", scope: !281, file: !281, line: 42, type: !3266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3266 = !DISubroutineType(types: !3267)
!3267 = !{null, !3264, !3268}
!3268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !280, size: 64)
!3269 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !89, file: !89, line: 384, type: !3270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3270 = !DISubroutineType(types: !3271)
!3271 = !{!3185, !138}
!3272 = !DISubprogram(name: "EftTexSet_Load8", scope: !89, file: !89, line: 383, type: !3273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3273 = !DISubroutineType(types: !3274)
!3274 = !{null, !3275, !3185}
!3275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3188, size: 64)
!3276 = distinct !DISubprogram(name: "EftGndDustMgr_Term", scope: !328, file: !328, line: 1267, type: !242, scopeLine: 1267, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3277, keyInstructions: true)
!3277 = !{!3278, !3279, !3306}
!3278 = !DILocalVariable(name: "task", arg: 1, scope: !3276, file: !328, line: 1267, type: !244)
!3279 = !DILocalVariable(name: "__r2l8", scope: !3280, file: !328, line: 1268, type: !3281)
!3280 = distinct !DILexicalBlock(scope: !3276, file: !328, line: 1268, column: 6)
!3281 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3282, size: 32)
!3282 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGndDustWork", file: !89, line: 260, baseType: !3283)
!3283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGndDustWork", file: !89, line: 241, size: 203904, elements: !3284)
!3284 = !{!3285, !3289, !3290, !3292, !3294, !3298, !3299, !3300, !3301, !3302, !3303, !3305}
!3285 = !DIDerivedType(tag: DW_TAG_member, name: "partsA", scope: !3283, file: !89, line: 242, baseType: !3286, size: 98304)
!3286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !276, size: 98304, elements: !3287)
!3287 = !{!3288}
!3288 = !DISubrange(count: 64)
!3289 = !DIDerivedType(tag: DW_TAG_member, name: "partsB", scope: !3283, file: !89, line: 243, baseType: !3286, size: 98304, offset: 98304)
!3290 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !3283, file: !89, line: 244, baseType: !3291, size: 192, offset: 196608)
!3291 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2587, size: 192, elements: !82)
!3292 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !3283, file: !89, line: 245, baseType: !3293, size: 64, offset: 196800)
!3293 = !DICompositeType(tag: DW_TAG_array_type, baseType: !275, size: 64, elements: !82)
!3294 = !DIDerivedType(tag: DW_TAG_member, name: "unk6020", scope: !3283, file: !89, line: 246, baseType: !3295, size: 4160, offset: 196864)
!3295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 4160, elements: !3296)
!3296 = !{!3297}
!3297 = !DISubrange(count: 520)
!3298 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3283, file: !89, line: 247, baseType: !3188, size: 1088, offset: 201024)
!3299 = !DIDerivedType(tag: DW_TAG_member, name: "texPtr", scope: !3283, file: !89, line: 248, baseType: !3187, size: 32, offset: 202112)
!3300 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3283, file: !89, line: 249, baseType: !138, size: 32, offset: 202144)
!3301 = !DIDerivedType(tag: DW_TAG_member, name: "unk62B8", scope: !3283, file: !89, line: 250, baseType: !288, size: 64, offset: 202176)
!3302 = !DIDerivedType(tag: DW_TAG_member, name: "tmpl", scope: !3283, file: !89, line: 251, baseType: !2481, size: 896, offset: 202240)
!3303 = !DIDerivedType(tag: DW_TAG_member, name: "slide", scope: !3283, file: !89, line: 254, baseType: !3304, size: 384, offset: 203136)
!3304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !262, size: 384, elements: !256)
!3305 = !DIDerivedType(tag: DW_TAG_member, name: "dash", scope: !3283, file: !89, line: 255, baseType: !3304, size: 384, offset: 203520)
!3306 = !DILocalVariable(name: "__r2l9", scope: !3280, file: !328, line: 1268, type: !138)
!3307 = !DILocation(line: 0, scope: !3276)
!3308 = !DILocation(line: 1268, column: 30, scope: !3280, atomGroup: 1, atomRank: 2)
!3309 = !DILocation(line: 0, scope: !3280)
!3310 = !DILocation(line: 1268, column: 66, scope: !3280, atomGroup: 2, atomRank: 2)
!3311 = !DILocation(line: 1268, column: 110, scope: !3280)
!3312 = !DILocation(line: 1268, column: 89, scope: !3280)
!3313 = !DILocation(line: 1269, column: 17, scope: !3276, atomGroup: 3, atomRank: 1)
!3314 = !DILocation(line: 1270, column: 1, scope: !3276, atomGroup: 4, atomRank: 1)
!3315 = distinct !DISubprogram(name: "EftGndDustMgr_Update", scope: !328, file: !328, line: 1273, type: !242, scopeLine: 1273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3316, keyInstructions: true)
!3316 = !{!3317}
!3317 = !DILocalVariable(name: "task", arg: 1, scope: !3315, file: !328, line: 1273, type: !244)
!3318 = !DILocation(line: 0, scope: !3315)
!3319 = !DILocation(line: 1274, column: 9, scope: !3320)
!3320 = distinct !DILexicalBlock(scope: !3315, file: !328, line: 1274, column: 9)
!3321 = !DILocation(line: 1274, column: 21, scope: !3320, atomGroup: 1, atomRank: 2)
!3322 = !DILocation(line: 1274, column: 21, scope: !3320, atomGroup: 1, atomRank: 1)
!3323 = !DILocation(line: 1275, column: 22, scope: !3324)
!3324 = distinct !DILexicalBlock(scope: !3320, file: !328, line: 1274, column: 27)
!3325 = !DILocation(line: 1275, column: 30, scope: !3324)
!3326 = !DILocation(line: 1275, column: 36, scope: !3324, atomGroup: 2, atomRank: 1)
!3327 = !DILocation(line: 1276, column: 5, scope: !3324)
!3328 = !DILocation(line: 1277, column: 1, scope: !3315, atomGroup: 3, atomRank: 1)
!3329 = distinct !DISubprogram(name: "EftGndDustPuff_Init", scope: !328, file: !328, line: 1280, type: !3330, scopeLine: 1280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3332, keyInstructions: true)
!3330 = !DISubroutineType(types: !3331)
!3331 = !{null, !244, !2480}
!3332 = !{!3333, !3334, !3335, !3336, !3337, !3338, !3339, !3340}
!3333 = !DILocalVariable(name: "task", arg: 1, scope: !3329, file: !328, line: 1280, type: !244)
!3334 = !DILocalVariable(name: "arg", arg: 2, scope: !3329, file: !328, line: 1280, type: !2480)
!3335 = !DILocalVariable(name: "w", scope: !3329, file: !328, line: 1281, type: !2571)
!3336 = !DILocalVariable(name: "p", scope: !3329, file: !328, line: 1282, type: !275)
!3337 = !DILocalVariable(name: "i", scope: !3329, file: !328, line: 1283, type: !138)
!3338 = !DILocalVariable(name: "rMin", scope: !3329, file: !328, line: 1284, type: !37)
!3339 = !DILocalVariable(name: "rMax", scope: !3329, file: !328, line: 1285, type: !37)
!3340 = !DILocalVariable(name: "spin", scope: !3329, file: !328, line: 1286, type: !37)
!3341 = !DILocation(line: 0, scope: !3329)
!3342 = !DILocation(line: 1281, column: 47, scope: !3329)
!3343 = !DILocation(line: 1281, column: 47, scope: !3329, atomGroup: 1, atomRank: 2)
!3344 = !DILocation(line: 1288, column: 12, scope: !3329)
!3345 = !DILocation(line: 1288, column: 5, scope: !3329)
!3346 = !DILocation(line: 1289, column: 14, scope: !3329, atomGroup: 2, atomRank: 1)
!3347 = !DILocation(line: 1290, column: 19, scope: !3329)
!3348 = !DILocation(line: 1290, column: 15, scope: !3329)
!3349 = !DILocation(line: 1290, column: 5, scope: !3329)
!3350 = !DILocation(line: 1291, column: 43, scope: !3329)
!3351 = !DILocation(line: 1291, column: 38, scope: !3329)
!3352 = !DILocation(line: 1291, column: 15, scope: !3329, atomGroup: 3, atomRank: 3)
!3353 = !DILocation(line: 1291, column: 15, scope: !3329, atomGroup: 3, atomRank: 2)
!3354 = !DILocation(line: 1291, column: 8, scope: !3329)
!3355 = !DILocation(line: 1291, column: 13, scope: !3329, atomGroup: 3, atomRank: 1)
!3356 = !DILocation(line: 1292, column: 5, scope: !3329, atomGroup: 200, atomRank: 1)
!3357 = !DILocation(line: 1293, column: 48, scope: !3358)
!3358 = distinct !DILexicalBlock(scope: !3359, file: !328, line: 1292, column: 29)
!3359 = distinct !DILexicalBlock(scope: !3329, file: !328, line: 1292, column: 5)
!3360 = !DILocation(line: 1293, column: 45, scope: !3358)
!3361 = !DILocation(line: 1293, column: 13, scope: !3358, atomGroup: 7, atomRank: 3)
!3362 = !DILocation(line: 1293, column: 13, scope: !3358, atomGroup: 7, atomRank: 2)
!3363 = !DILocation(line: 1294, column: 15, scope: !3364, atomGroup: 8, atomRank: 2)
!3364 = distinct !DILexicalBlock(scope: !3358, file: !328, line: 1294, column: 13)
!3365 = !DILocation(line: 1294, column: 15, scope: !3364, atomGroup: 8, atomRank: 1)
!3366 = !DILocation(line: 1297, column: 155, scope: !3358)
!3367 = !DILocation(line: 1297, column: 151, scope: !3358)
!3368 = !DILocation(line: 1297, column: 9, scope: !3358)
!3369 = !DILocation(line: 1298, column: 155, scope: !3358)
!3370 = !DILocation(line: 1298, column: 151, scope: !3358)
!3371 = !DILocation(line: 1298, column: 9, scope: !3358)
!3372 = !DILocation(line: 1299, column: 187, scope: !3358)
!3373 = !DILocation(line: 1299, column: 183, scope: !3358)
!3374 = !DILocation(line: 1299, column: 9, scope: !3358)
!3375 = !DILocation(line: 1300, column: 187, scope: !3358)
!3376 = !DILocation(line: 1300, column: 183, scope: !3358)
!3377 = !DILocation(line: 1300, column: 9, scope: !3358)
!3378 = !DILocation(line: 1301, column: 187, scope: !3358)
!3379 = !DILocation(line: 1301, column: 183, scope: !3358)
!3380 = !DILocation(line: 1301, column: 9, scope: !3358)
!3381 = !DILocation(line: 1302, column: 187, scope: !3358)
!3382 = !DILocation(line: 1302, column: 183, scope: !3358)
!3383 = !DILocation(line: 1302, column: 198, scope: !3358)
!3384 = !DILocation(line: 1302, column: 9, scope: !3358)
!3385 = !DILocation(line: 1303, column: 171, scope: !3358)
!3386 = !DILocation(line: 1303, column: 167, scope: !3358)
!3387 = !DILocation(line: 1303, column: 224, scope: !3358)
!3388 = !DILocation(line: 1303, column: 237, scope: !3358)
!3389 = !DILocation(line: 1303, column: 230, scope: !3358)
!3390 = !DILocation(line: 1303, column: 250, scope: !3358)
!3391 = !DILocation(line: 1303, column: 243, scope: !3358)
!3392 = !DILocation(line: 1303, column: 9, scope: !3358)
!3393 = !DILocation(line: 1304, column: 40, scope: !3358)
!3394 = !DILocation(line: 1304, column: 47, scope: !3358, atomGroup: 10, atomRank: 1)
!3395 = !DILocation(line: 1305, column: 40, scope: !3358)
!3396 = !DILocation(line: 1305, column: 47, scope: !3358, atomGroup: 11, atomRank: 1)
!3397 = !DILocation(line: 1306, column: 20, scope: !3358)
!3398 = !DILocation(line: 1306, column: 35, scope: !3358)
!3399 = !DILocation(line: 1306, column: 51, scope: !3358, atomGroup: 12, atomRank: 2)
!3400 = !DILocation(line: 1306, column: 18, scope: !3358, atomGroup: 12, atomRank: 1)
!3401 = !DILocation(line: 1307, column: 20, scope: !3358)
!3402 = !DILocation(line: 1307, column: 35, scope: !3358)
!3403 = !DILocation(line: 1307, column: 51, scope: !3358, atomGroup: 13, atomRank: 2)
!3404 = !DILocation(line: 1307, column: 16, scope: !3358)
!3405 = !DILocation(line: 1307, column: 18, scope: !3358, atomGroup: 13, atomRank: 1)
!3406 = !DILocation(line: 1308, column: 20, scope: !3358)
!3407 = !DILocation(line: 1308, column: 35, scope: !3358)
!3408 = !DILocation(line: 1308, column: 51, scope: !3358, atomGroup: 14, atomRank: 2)
!3409 = !DILocation(line: 1308, column: 16, scope: !3358)
!3410 = !DILocation(line: 1308, column: 18, scope: !3358, atomGroup: 14, atomRank: 1)
!3411 = !DILocation(line: 1309, column: 16, scope: !3358)
!3412 = !DILocation(line: 1309, column: 18, scope: !3358, atomGroup: 15, atomRank: 1)
!3413 = !DILocation(line: 1310, column: 9, scope: !3358)
!3414 = !DILocation(line: 1311, column: 21, scope: !3358)
!3415 = !DILocation(line: 1311, column: 16, scope: !3358)
!3416 = !DILocation(line: 1311, column: 33, scope: !3358)
!3417 = !DILocation(line: 1311, column: 26, scope: !3358, atomGroup: 16, atomRank: 2)
!3418 = !DILocation(line: 1312, column: 21, scope: !3358)
!3419 = !DILocation(line: 1312, column: 16, scope: !3358)
!3420 = !DILocation(line: 1312, column: 26, scope: !3358, atomGroup: 17, atomRank: 2)
!3421 = !DILocation(line: 1313, column: 29, scope: !3358)
!3422 = !DILocation(line: 1313, column: 40, scope: !3358)
!3423 = !DILocation(line: 1313, column: 52, scope: !3358)
!3424 = !DILocation(line: 1313, column: 75, scope: !3358)
!3425 = !DILocation(line: 1313, column: 67, scope: !3358)
!3426 = !DILocation(line: 1313, column: 50, scope: !3358)
!3427 = !DILocation(line: 1313, column: 42, scope: !3358)
!3428 = !DILocation(line: 1313, column: 31, scope: !3358, atomGroup: 18, atomRank: 2)
!3429 = !DILocation(line: 1313, column: 18, scope: !3358, atomGroup: 18, atomRank: 1)
!3430 = !DILocation(line: 1314, column: 29, scope: !3358)
!3431 = !DILocation(line: 1314, column: 40, scope: !3358)
!3432 = !DILocation(line: 1314, column: 52, scope: !3358)
!3433 = !DILocation(line: 1314, column: 67, scope: !3358)
!3434 = !DILocation(line: 1314, column: 50, scope: !3358)
!3435 = !DILocation(line: 1314, column: 42, scope: !3358)
!3436 = !DILocation(line: 1314, column: 31, scope: !3358, atomGroup: 19, atomRank: 2)
!3437 = !DILocation(line: 1314, column: 16, scope: !3358)
!3438 = !DILocation(line: 1314, column: 18, scope: !3358, atomGroup: 19, atomRank: 1)
!3439 = !DILocation(line: 1315, column: 29, scope: !3358)
!3440 = !DILocation(line: 1315, column: 40, scope: !3358)
!3441 = !DILocation(line: 1315, column: 52, scope: !3358)
!3442 = !DILocation(line: 1315, column: 67, scope: !3358)
!3443 = !DILocation(line: 1315, column: 50, scope: !3358)
!3444 = !DILocation(line: 1315, column: 42, scope: !3358)
!3445 = !DILocation(line: 1315, column: 31, scope: !3358, atomGroup: 20, atomRank: 2)
!3446 = !DILocation(line: 1315, column: 16, scope: !3358)
!3447 = !DILocation(line: 1315, column: 18, scope: !3358, atomGroup: 20, atomRank: 1)
!3448 = !DILocation(line: 1316, column: 16, scope: !3358)
!3449 = !DILocation(line: 1316, column: 18, scope: !3358, atomGroup: 21, atomRank: 1)
!3450 = !DILocation(line: 1317, column: 25, scope: !3358)
!3451 = !DILocation(line: 1317, column: 38, scope: !3358)
!3452 = !DILocation(line: 1317, column: 46, scope: !3358)
!3453 = !DILocation(line: 1317, column: 44, scope: !3358)
!3454 = !DILocation(line: 1317, column: 31, scope: !3358, atomGroup: 22, atomRank: 2)
!3455 = !DILocation(line: 1317, column: 12, scope: !3358)
!3456 = !DILocation(line: 1317, column: 18, scope: !3358, atomGroup: 22, atomRank: 1)
!3457 = !DILocation(line: 1318, column: 24, scope: !3358, atomGroup: 23, atomRank: 2)
!3458 = !DILocation(line: 1318, column: 12, scope: !3358)
!3459 = !DILocation(line: 1318, column: 17, scope: !3358, atomGroup: 23, atomRank: 1)
!3460 = !DILocation(line: 1319, column: 42, scope: !3358, atomGroup: 24, atomRank: 4)
!3461 = !DILocation(line: 1319, column: 25, scope: !3358)
!3462 = !DILocation(line: 1319, column: 30, scope: !3358, atomGroup: 25, atomRank: 1)
!3463 = !DILocation(line: 1319, column: 12, scope: !3358)
!3464 = !DILocation(line: 1319, column: 20, scope: !3358, atomGroup: 24, atomRank: 1)
!3465 = !DILocation(line: 1320, column: 42, scope: !3358, atomGroup: 26, atomRank: 4)
!3466 = !DILocation(line: 1320, column: 25, scope: !3358)
!3467 = !DILocation(line: 1320, column: 30, scope: !3358, atomGroup: 27, atomRank: 1)
!3468 = !DILocation(line: 1320, column: 12, scope: !3358)
!3469 = !DILocation(line: 1320, column: 20, scope: !3358, atomGroup: 26, atomRank: 1)
!3470 = !DILocation(line: 1321, column: 12, scope: !3358)
!3471 = !DILocation(line: 1321, column: 18, scope: !3358, atomGroup: 28, atomRank: 1)
!3472 = !DILocation(line: 1322, column: 12, scope: !3358)
!3473 = !DILocation(line: 1322, column: 21, scope: !3358, atomGroup: 29, atomRank: 1)
!3474 = !DILocation(line: 1323, column: 12, scope: !3358)
!3475 = !DILocation(line: 1323, column: 18, scope: !3358, atomGroup: 30, atomRank: 1)
!3476 = !DILocation(line: 1324, column: 25, scope: !3358, atomGroup: 31, atomRank: 2)
!3477 = !DILocation(line: 1324, column: 12, scope: !3358)
!3478 = !DILocation(line: 1324, column: 18, scope: !3358, atomGroup: 31, atomRank: 1)
!3479 = !DILocation(line: 1325, column: 21, scope: !3358)
!3480 = !DILocation(line: 1325, column: 16, scope: !3358)
!3481 = !DILocation(line: 1325, column: 26, scope: !3358, atomGroup: 32, atomRank: 2)
!3482 = !DILocation(line: 1326, column: 12, scope: !3358)
!3483 = !DILocation(line: 1326, column: 17, scope: !3358, atomGroup: 33, atomRank: 1)
!3484 = !DILocation(line: 1327, column: 19, scope: !3358)
!3485 = !DILocation(line: 1327, column: 34, scope: !3358, atomGroup: 35, atomRank: 2)
!3486 = !DILocation(line: 1327, column: 19, scope: !3358, atomGroup: 35, atomRank: 1)
!3487 = !DILocation(line: 1327, column: 17, scope: !3358, atomGroup: 34, atomRank: 1)
!3488 = !DILocation(line: 1328, column: 171, scope: !3358)
!3489 = !DILocation(line: 1328, column: 167, scope: !3358)
!3490 = !DILocation(line: 1328, column: 188, scope: !3358)
!3491 = !DILocation(line: 1328, column: 9, scope: !3358)
!3492 = !DILocation(line: 1329, column: 12, scope: !3358)
!3493 = !DILocation(line: 1329, column: 18, scope: !3358, atomGroup: 36, atomRank: 1)
!3494 = !DILocation(line: 1330, column: 9, scope: !3358)
!3495 = !DILocation(line: 1330, column: 22, scope: !3358)
!3496 = !DILocation(line: 1330, column: 27, scope: !3358)
!3497 = !DILocation(line: 1330, column: 27, scope: !3358, atomGroup: 37, atomRank: 2)
!3498 = !DILocation(line: 1330, column: 27, scope: !3358, atomGroup: 37, atomRank: 1)
!3499 = !DILocation(line: 1292, column: 25, scope: !3359, atomGroup: 38, atomRank: 2)
!3500 = !DILocation(line: 1292, column: 19, scope: !3359, atomGroup: 5, atomRank: 1)
!3501 = !DILocation(line: 1292, column: 5, scope: !3329, atomGroup: 6, atomRank: 1)
!3502 = distinct !{!3502, !3503, !3504}
!3503 = !DILocation(line: 1292, column: 5, scope: !3329)
!3504 = !DILocation(line: 1331, column: 5, scope: !3329)
!3505 = !DILocation(line: 1332, column: 1, scope: !3329, atomGroup: 40, atomRank: 1)
!3506 = !DISubprogram(name: "EftGndDust_GetFreeList", scope: !89, file: !89, line: 318, type: !3507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3507 = !DISubroutineType(types: !3508)
!3508 = !{!3264, !138}
!3509 = !DISubprogram(name: "EftGndDust_AllocPart", scope: !89, file: !89, line: 319, type: !3510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3510 = !DISubroutineType(types: !3511)
!3511 = !{!3512, !3264, !3264}
!3512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 64)
!3513 = !DISubprogram(name: "Rand_Float01", scope: !89, file: !89, line: 349, type: !3514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3514 = !DISubroutineType(types: !3515)
!3515 = !{!37}
!3516 = distinct !DISubprogram(name: "EftGndDustPuff_Term", scope: !328, file: !328, line: 1335, type: !242, scopeLine: 1335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3517, keyInstructions: true)
!3517 = !{!3518, !3519}
!3518 = !DILocalVariable(name: "task", arg: 1, scope: !3516, file: !328, line: 1335, type: !244)
!3519 = !DILocalVariable(name: "w", scope: !3516, file: !328, line: 1336, type: !2571)
!3520 = !DILocation(line: 0, scope: !3516)
!3521 = !DILocation(line: 1336, column: 47, scope: !3516)
!3522 = !DILocation(line: 1336, column: 47, scope: !3516, atomGroup: 1, atomRank: 2)
!3523 = !DILocation(line: 1338, column: 26, scope: !3516)
!3524 = !DILocalVariable(name: "w", arg: 1, scope: !3525, file: !89, line: 422, type: !3528)
!3525 = distinct !DISubprogram(name: "EftGndDust_FreeParts", scope: !89, file: !89, line: 422, type: !3526, scopeLine: 422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3529, keyInstructions: true)
!3526 = !DISubroutineType(types: !3527)
!3527 = !{null, !3528}
!3528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2572, size: 64)
!3529 = !{!3524, !3530}
!3530 = !DILocalVariable(name: "p", scope: !3525, file: !89, line: 423, type: !275)
!3531 = !DILocation(line: 0, scope: !3525, inlinedAt: !3532)
!3532 = distinct !DILocation(line: 1338, column: 5, scope: !3516)
!3533 = !DILocation(line: 423, column: 92, scope: !3525, inlinedAt: !3532)
!3534 = !DILocation(line: 423, column: 75, scope: !3525, inlinedAt: !3532, atomGroup: 1, atomRank: 3)
!3535 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !3532, atomGroup: 201, atomRank: 1)
!3536 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3532, atomGroup: 202, atomRank: 1)
!3537 = !DILocation(line: 426, column: 12, scope: !3538, inlinedAt: !3532)
!3538 = distinct !DILexicalBlock(scope: !3525, file: !89, line: 425, column: 20)
!3539 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3532)
!3540 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3532, atomGroup: 4, atomRank: 2)
!3541 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3532, atomGroup: 4, atomRank: 1)
!3542 = !DILocation(line: 427, column: 47, scope: !3538, inlinedAt: !3532)
!3543 = !DILocation(line: 427, column: 44, scope: !3538, inlinedAt: !3532)
!3544 = !DILocation(line: 427, column: 13, scope: !3538, inlinedAt: !3532, atomGroup: 5, atomRank: 3)
!3545 = !DILocation(line: 428, column: 9, scope: !3538, inlinedAt: !3532)
!3546 = !DILocation(line: 428, column: 22, scope: !3538, inlinedAt: !3532)
!3547 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3532)
!3548 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3532, atomGroup: 6, atomRank: 2)
!3549 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3532, atomGroup: 6, atomRank: 1)
!3550 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !3532, atomGroup: 2, atomRank: 1)
!3551 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3532, atomGroup: 3, atomRank: 1)
!3552 = distinct !{!3552, !3553, !3554}
!3553 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3532)
!3554 = !DILocation(line: 429, column: 5, scope: !3525, inlinedAt: !3532)
!3555 = !DILocation(line: 1339, column: 1, scope: !3516, atomGroup: 2, atomRank: 1)
!3556 = distinct !DISubprogram(name: "EftGndDustPuff_Reset", scope: !328, file: !328, line: 1342, type: !242, scopeLine: 1342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3557, keyInstructions: true)
!3557 = !{!3558}
!3558 = !DILocalVariable(name: "task", arg: 1, scope: !3556, file: !328, line: 1342, type: !244)
!3559 = !DILocation(line: 0, scope: !3556)
!3560 = !DILocation(line: 1343, column: 5, scope: !3556)
!3561 = !DILocation(line: 1344, column: 1, scope: !3556, atomGroup: 1, atomRank: 1)
!3562 = distinct !DISubprogram(name: "EftGndDustPuff_Update", scope: !328, file: !328, line: 1347, type: !242, scopeLine: 1347, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3563, keyInstructions: true)
!3563 = !{!3564, !3565}
!3564 = !DILocalVariable(name: "task", arg: 1, scope: !3562, file: !328, line: 1347, type: !244)
!3565 = !DILocalVariable(name: "w", scope: !3562, file: !328, line: 1348, type: !2571)
!3566 = !DILocation(line: 0, scope: !3562)
!3567 = !DILocation(line: 1348, column: 47, scope: !3562)
!3568 = !DILocation(line: 1348, column: 47, scope: !3562, atomGroup: 1, atomRank: 2)
!3569 = !DILocation(line: 1350, column: 10, scope: !3570)
!3570 = distinct !DILexicalBlock(scope: !3562, file: !328, line: 1350, column: 9)
!3571 = !DILocation(line: 1350, column: 10, scope: !3570, atomGroup: 2, atomRank: 2)
!3572 = !DILocation(line: 1350, column: 9, scope: !3570, atomGroup: 2, atomRank: 1)
!3573 = !DILocation(line: 1351, column: 32, scope: !3574)
!3574 = distinct !DILexicalBlock(scope: !3570, file: !328, line: 1350, column: 36)
!3575 = !DILocation(line: 1351, column: 9, scope: !3574)
!3576 = !DILocation(line: 1352, column: 5, scope: !3574)
!3577 = !DILocation(line: 1353, column: 26, scope: !3578)
!3578 = distinct !DILexicalBlock(scope: !3562, file: !328, line: 1353, column: 9)
!3579 = !DILocation(line: 1353, column: 22, scope: !3578)
!3580 = !DILocation(line: 1353, column: 9, scope: !3578)
!3581 = !DILocation(line: 1353, column: 33, scope: !3578, atomGroup: 3, atomRank: 2)
!3582 = !DILocation(line: 1353, column: 33, scope: !3578, atomGroup: 3, atomRank: 1)
!3583 = !DILocation(line: 1354, column: 36, scope: !3584)
!3584 = distinct !DILexicalBlock(scope: !3578, file: !328, line: 1353, column: 39)
!3585 = !DILocation(line: 1354, column: 49, scope: !3584)
!3586 = !DILocation(line: 1354, column: 64, scope: !3584)
!3587 = !DILocation(line: 1354, column: 57, scope: !3584)
!3588 = !DILocation(line: 1354, column: 18, scope: !3584, atomGroup: 4, atomRank: 2)
!3589 = !DILocation(line: 1354, column: 12, scope: !3584)
!3590 = !DILocation(line: 1354, column: 16, scope: !3584, atomGroup: 4, atomRank: 1)
!3591 = !DILocation(line: 1355, column: 5, scope: !3584)
!3592 = !DILocation(line: 1356, column: 9, scope: !3593)
!3593 = distinct !DILexicalBlock(scope: !3578, file: !328, line: 1355, column: 12)
!3594 = !DILocation(line: 1358, column: 1, scope: !3562, atomGroup: 5, atomRank: 1)
!3595 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !89, file: !89, line: 388, type: !1510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3596 = !DISubprogram(name: "EftGndDust_UpdateParts", scope: !89, file: !89, line: 316, type: !3526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3597 = !DISubprogram(name: "List_GetHead", scope: !281, file: !281, line: 38, type: !3598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3598 = !DISubroutineType(types: !3599)
!3599 = !{!3268, !3264}
!3600 = !DISubprogram(name: "EftGndDust_GetTex", scope: !89, file: !89, line: 405, type: !3601, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3601 = !DISubroutineType(types: !3602)
!3602 = !{!3, !3275, !138}
!3603 = distinct !DISubprogram(name: "EftGndDustPuff_Draw", scope: !328, file: !328, line: 1361, type: !242, scopeLine: 1361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3604, keyInstructions: true)
!3604 = !{!3605, !3606, !3607, !3608, !3609}
!3605 = !DILocalVariable(name: "task", arg: 1, scope: !3603, file: !328, line: 1361, type: !244)
!3606 = !DILocalVariable(name: "w", scope: !3603, file: !328, line: 1362, type: !2571)
!3607 = !DILocalVariable(name: "p", scope: !3603, file: !328, line: 1363, type: !275)
!3608 = !DILocalVariable(name: "color", scope: !3603, file: !328, line: 1364, type: !93)
!3609 = !DILocalVariable(name: "pos", scope: !3603, file: !328, line: 1365, type: !93)
!3610 = distinct !DIAssignID()
!3611 = !DILocation(line: 0, scope: !3603)
!3612 = distinct !DIAssignID()
!3613 = !DILocation(line: 1362, column: 47, scope: !3603)
!3614 = !DILocation(line: 1362, column: 47, scope: !3603, atomGroup: 1, atomRank: 2)
!3615 = !DILocation(line: 1363, column: 92, scope: !3603)
!3616 = !DILocation(line: 1363, column: 88, scope: !3603)
!3617 = !DILocation(line: 1363, column: 75, scope: !3603, atomGroup: 2, atomRank: 3)
!3618 = !DILocation(line: 1364, column: 5, scope: !3603)
!3619 = !DILocation(line: 1365, column: 5, scope: !3603)
!3620 = !DILocation(line: 1367, column: 5, scope: !3603)
!3621 = !DILocation(line: 1368, column: 50, scope: !3603)
!3622 = !DILocation(line: 1368, column: 64, scope: !3603)
!3623 = !DILocation(line: 1368, column: 20, scope: !3603)
!3624 = !DILocation(line: 1368, column: 5, scope: !3603)
!3625 = !DILocation(line: 1369, column: 14, scope: !3603, atomGroup: 203, atomRank: 1)
!3626 = !DILocation(line: 1369, column: 5, scope: !3603, atomGroup: 204, atomRank: 1)
!3627 = !DILocation(line: 1370, column: 194, scope: !3628)
!3628 = distinct !DILexicalBlock(scope: !3603, file: !328, line: 1369, column: 20)
!3629 = !DILocation(line: 1370, column: 200, scope: !3628)
!3630 = !DILocation(line: 1370, column: 211, scope: !3628)
!3631 = !DILocation(line: 1370, column: 202, scope: !3628)
!3632 = !DILocation(line: 1370, column: 228, scope: !3628)
!3633 = !DILocation(line: 1370, column: 230, scope: !3628)
!3634 = !DILocation(line: 1370, column: 256, scope: !3628)
!3635 = !DILocation(line: 1370, column: 258, scope: !3628)
!3636 = !DILocation(line: 1371, column: 27, scope: !3628)
!3637 = !DILocation(line: 1371, column: 34, scope: !3628)
!3638 = !DILocation(line: 1371, column: 29, scope: !3628)
!3639 = !DILocation(line: 1370, column: 9, scope: !3628)
!3640 = !DILocation(line: 1372, column: 173, scope: !3628)
!3641 = !DILocation(line: 1372, column: 169, scope: !3628)
!3642 = !DILocation(line: 1372, column: 182, scope: !3628)
!3643 = !DILocation(line: 1372, column: 178, scope: !3628)
!3644 = !DILocation(line: 1372, column: 9, scope: !3628)
!3645 = !DILocation(line: 1373, column: 49, scope: !3628)
!3646 = !DILocation(line: 1373, column: 41, scope: !3628)
!3647 = !DILocation(line: 1373, column: 64, scope: !3628)
!3648 = !DILocation(line: 1373, column: 55, scope: !3628)
!3649 = !DILocation(line: 1373, column: 75, scope: !3628)
!3650 = !DILocation(line: 1373, column: 80, scope: !3628)
!3651 = !DILocation(line: 1373, column: 70, scope: !3628)
!3652 = !DILocation(line: 1373, column: 122, scope: !3628)
!3653 = !DILocation(line: 1373, column: 112, scope: !3628)
!3654 = !DILocation(line: 1373, column: 174, scope: !3628)
!3655 = !DILocation(line: 1373, column: 188, scope: !3628)
!3656 = !DILocation(line: 1373, column: 181, scope: !3628)
!3657 = !DILocation(line: 1373, column: 201, scope: !3628)
!3658 = !DILocation(line: 1373, column: 9, scope: !3628)
!3659 = !DILocation(line: 1374, column: 47, scope: !3628, atomGroup: 5, atomRank: 3)
!3660 = !DILocation(line: 1369, column: 14, scope: !3603, atomGroup: 3, atomRank: 1)
!3661 = !DILocation(line: 1369, column: 5, scope: !3603, atomGroup: 4, atomRank: 1)
!3662 = distinct !{!3662, !3663, !3664}
!3663 = !DILocation(line: 1369, column: 5, scope: !3603)
!3664 = !DILocation(line: 1375, column: 5, scope: !3603)
!3665 = !DILocation(line: 1376, column: 5, scope: !3603)
!3666 = !DILocation(line: 1377, column: 1, scope: !3603)
!3667 = !DILocation(line: 1377, column: 1, scope: !3603, atomGroup: 6, atomRank: 1)
!3668 = !DISubprogram(name: "List_GetNext", scope: !281, file: !281, line: 51, type: !3669, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3669 = !DISubroutineType(types: !3670)
!3670 = !{!3268, !3268}
!3671 = distinct !DISubprogram(name: "EftGndDustSlide_Init", scope: !328, file: !328, line: 1380, type: !3330, scopeLine: 1380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3672, keyInstructions: true)
!3672 = !{!3673, !3674, !3675}
!3673 = !DILocalVariable(name: "task", arg: 1, scope: !3671, file: !328, line: 1380, type: !244)
!3674 = !DILocalVariable(name: "arg", arg: 2, scope: !3671, file: !328, line: 1380, type: !2480)
!3675 = !DILocalVariable(name: "w", scope: !3671, file: !328, line: 1381, type: !2571)
!3676 = !DILocation(line: 0, scope: !3671)
!3677 = !DILocation(line: 1381, column: 47, scope: !3671)
!3678 = !DILocation(line: 1381, column: 47, scope: !3671, atomGroup: 1, atomRank: 2)
!3679 = !DILocation(line: 1383, column: 12, scope: !3671)
!3680 = !DILocation(line: 1383, column: 5, scope: !3671)
!3681 = !DILocation(line: 1384, column: 14, scope: !3671, atomGroup: 2, atomRank: 1)
!3682 = !DILocation(line: 1385, column: 19, scope: !3671)
!3683 = !DILocation(line: 1385, column: 15, scope: !3671)
!3684 = !DILocation(line: 1385, column: 5, scope: !3671)
!3685 = !DILocation(line: 1386, column: 43, scope: !3671)
!3686 = !DILocation(line: 1386, column: 38, scope: !3671)
!3687 = !DILocation(line: 1386, column: 15, scope: !3671, atomGroup: 3, atomRank: 3)
!3688 = !DILocation(line: 1386, column: 15, scope: !3671, atomGroup: 3, atomRank: 2)
!3689 = !DILocation(line: 1386, column: 8, scope: !3671)
!3690 = !DILocation(line: 1386, column: 13, scope: !3671, atomGroup: 3, atomRank: 1)
!3691 = !DILocation(line: 1387, column: 5, scope: !3671)
!3692 = !DILocation(line: 1388, column: 28, scope: !3671)
!3693 = !DILocation(line: 1388, column: 23, scope: !3671)
!3694 = !DILocation(line: 1388, column: 37, scope: !3671)
!3695 = !DILocation(line: 1388, column: 33, scope: !3671)
!3696 = !DILocation(line: 1388, column: 5, scope: !3671)
!3697 = !DILocation(line: 1389, column: 28, scope: !3671)
!3698 = !DILocation(line: 1389, column: 23, scope: !3671)
!3699 = !DILocation(line: 1389, column: 37, scope: !3671)
!3700 = !DILocation(line: 1389, column: 33, scope: !3671)
!3701 = !DILocation(line: 1389, column: 5, scope: !3671)
!3702 = !DILocation(line: 1390, column: 5, scope: !3671)
!3703 = !DILocation(line: 1391, column: 5, scope: !3671)
!3704 = !DILocation(line: 1392, column: 1, scope: !3671, atomGroup: 4, atomRank: 1)
!3705 = !DISubprogram(name: "EftGndDust_SpawnPiece", scope: !89, file: !89, line: 407, type: !3706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3706 = !DISubroutineType(types: !3707)
!3707 = !{!3512, !3528, !2480, !138, !37, !37}
!3708 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !89, file: !89, line: 390, type: !3709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3709 = !DISubroutineType(types: !3710)
!3710 = !{null, !138, !209}
!3711 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !89, file: !89, line: 391, type: !3709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3712 = distinct !DISubprogram(name: "EftGndDustSlide_Term", scope: !328, file: !328, line: 1395, type: !242, scopeLine: 1395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3713, keyInstructions: true)
!3713 = !{!3714, !3715}
!3714 = !DILocalVariable(name: "task", arg: 1, scope: !3712, file: !328, line: 1395, type: !244)
!3715 = !DILocalVariable(name: "w", scope: !3712, file: !328, line: 1396, type: !2571)
!3716 = !DILocation(line: 0, scope: !3712)
!3717 = !DILocation(line: 1396, column: 47, scope: !3712)
!3718 = !DILocation(line: 1396, column: 47, scope: !3712, atomGroup: 1, atomRank: 2)
!3719 = !DILocation(line: 1398, column: 26, scope: !3712)
!3720 = !DILocation(line: 0, scope: !3525, inlinedAt: !3721)
!3721 = distinct !DILocation(line: 1398, column: 5, scope: !3712)
!3722 = !DILocation(line: 423, column: 92, scope: !3525, inlinedAt: !3721)
!3723 = !DILocation(line: 423, column: 75, scope: !3525, inlinedAt: !3721, atomGroup: 1, atomRank: 3)
!3724 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !3721, atomGroup: 201, atomRank: 1)
!3725 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3721, atomGroup: 202, atomRank: 1)
!3726 = !DILocation(line: 426, column: 12, scope: !3538, inlinedAt: !3721)
!3727 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3721)
!3728 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3721, atomGroup: 4, atomRank: 2)
!3729 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3721, atomGroup: 4, atomRank: 1)
!3730 = !DILocation(line: 427, column: 47, scope: !3538, inlinedAt: !3721)
!3731 = !DILocation(line: 427, column: 44, scope: !3538, inlinedAt: !3721)
!3732 = !DILocation(line: 427, column: 13, scope: !3538, inlinedAt: !3721, atomGroup: 5, atomRank: 3)
!3733 = !DILocation(line: 428, column: 9, scope: !3538, inlinedAt: !3721)
!3734 = !DILocation(line: 428, column: 22, scope: !3538, inlinedAt: !3721)
!3735 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3721)
!3736 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3721, atomGroup: 6, atomRank: 2)
!3737 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3721, atomGroup: 6, atomRank: 1)
!3738 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !3721, atomGroup: 2, atomRank: 1)
!3739 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3721, atomGroup: 3, atomRank: 1)
!3740 = distinct !{!3740, !3741, !3742}
!3741 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3721)
!3742 = !DILocation(line: 429, column: 5, scope: !3525, inlinedAt: !3721)
!3743 = !DILocation(line: 1399, column: 5, scope: !3712)
!3744 = !DILocation(line: 1399, column: 18, scope: !3712)
!3745 = !DILocation(line: 1399, column: 31, scope: !3712)
!3746 = !DILocation(line: 1399, column: 36, scope: !3712, atomGroup: 2, atomRank: 1)
!3747 = !DILocation(line: 1400, column: 1, scope: !3712, atomGroup: 3, atomRank: 1)
!3748 = distinct !DISubprogram(name: "EftGndDustSlide_Reset", scope: !328, file: !328, line: 1403, type: !242, scopeLine: 1403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3749, keyInstructions: true)
!3749 = !{!3750}
!3750 = !DILocalVariable(name: "task", arg: 1, scope: !3748, file: !328, line: 1403, type: !244)
!3751 = !DILocation(line: 0, scope: !3748)
!3752 = !DILocation(line: 1404, column: 5, scope: !3748)
!3753 = !DILocation(line: 1405, column: 1, scope: !3748, atomGroup: 1, atomRank: 1)
!3754 = distinct !DISubprogram(name: "EftGndDustSlide_Update", scope: !328, file: !328, line: 1409, type: !242, scopeLine: 1409, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3755, keyInstructions: true)
!3755 = !{!3756, !3757, !3758, !3759}
!3756 = !DILocalVariable(name: "task", arg: 1, scope: !3754, file: !328, line: 1409, type: !244)
!3757 = !DILocalVariable(name: "period", scope: !3754, file: !328, line: 1410, type: !138)
!3758 = !DILocalVariable(name: "w", scope: !3754, file: !328, line: 1411, type: !2571)
!3759 = !DILocalVariable(name: "move", scope: !3754, file: !328, line: 1412, type: !93)
!3760 = distinct !DIAssignID()
!3761 = !DILocation(line: 0, scope: !3754)
!3762 = !DILocation(line: 1411, column: 47, scope: !3754)
!3763 = !DILocation(line: 1411, column: 47, scope: !3754, atomGroup: 2, atomRank: 2)
!3764 = !DILocation(line: 1412, column: 5, scope: !3754)
!3765 = !DILocation(line: 1414, column: 10, scope: !3766)
!3766 = distinct !DILexicalBlock(scope: !3754, file: !328, line: 1414, column: 9)
!3767 = !DILocation(line: 1414, column: 10, scope: !3766, atomGroup: 3, atomRank: 2)
!3768 = !DILocation(line: 1414, column: 9, scope: !3766, atomGroup: 3, atomRank: 1)
!3769 = !DILocation(line: 1415, column: 34, scope: !3770)
!3770 = distinct !DILexicalBlock(scope: !3766, file: !328, line: 1414, column: 36)
!3771 = !DILocation(line: 1415, column: 27, scope: !3770)
!3772 = !DILocation(line: 1415, column: 43, scope: !3770)
!3773 = !DILocation(line: 1415, column: 39, scope: !3770)
!3774 = !DILocation(line: 1415, column: 9, scope: !3770)
!3775 = !DILocation(line: 1416, column: 34, scope: !3770)
!3776 = !DILocation(line: 1416, column: 27, scope: !3770)
!3777 = !DILocation(line: 1416, column: 43, scope: !3770)
!3778 = !DILocation(line: 1416, column: 39, scope: !3770)
!3779 = !DILocation(line: 1416, column: 9, scope: !3770)
!3780 = !DILocation(line: 1417, column: 9, scope: !3770)
!3781 = !DILocation(line: 1418, column: 9, scope: !3770)
!3782 = !DILocation(line: 1419, column: 53, scope: !3770)
!3783 = !DILocation(line: 1419, column: 46, scope: !3770)
!3784 = !DILocation(line: 1419, column: 24, scope: !3770, atomGroup: 4, atomRank: 2)
!3785 = !DILocation(line: 1419, column: 16, scope: !3770)
!3786 = !DILocation(line: 1420, column: 27, scope: !3787, atomGroup: 5, atomRank: 2)
!3787 = distinct !DILexicalBlock(scope: !3770, file: !328, line: 1420, column: 13)
!3788 = !DILocation(line: 1420, column: 27, scope: !3787, atomGroup: 5, atomRank: 1)
!3789 = !DILocation(line: 1423, column: 26, scope: !3790, atomGroup: 7, atomRank: 2)
!3790 = distinct !DILexicalBlock(scope: !3770, file: !328, line: 1423, column: 13)
!3791 = !DILocation(line: 1423, column: 26, scope: !3790, atomGroup: 7, atomRank: 1)
!3792 = !DILocation(line: 0, scope: !3770)
!3793 = !DILocation(line: 1426, column: 16, scope: !3794)
!3794 = distinct !DILexicalBlock(scope: !3770, file: !328, line: 1426, column: 13)
!3795 = !DILocation(line: 1426, column: 22, scope: !3794)
!3796 = !DILocation(line: 1426, column: 22, scope: !3794, atomGroup: 9, atomRank: 2)
!3797 = !DILocation(line: 1426, column: 22, scope: !3794, atomGroup: 9, atomRank: 1)
!3798 = !DILocation(line: 1427, column: 16, scope: !3799)
!3799 = distinct !DILexicalBlock(scope: !3794, file: !328, line: 1426, column: 29)
!3800 = !DILocation(line: 1427, column: 20, scope: !3799)
!3801 = !DILocation(line: 1427, column: 20, scope: !3799, atomGroup: 10, atomRank: 2)
!3802 = !DILocation(line: 1427, column: 20, scope: !3799, atomGroup: 10, atomRank: 1)
!3803 = !DILocation(line: 1428, column: 25, scope: !3804)
!3804 = distinct !DILexicalBlock(scope: !3799, file: !328, line: 1428, column: 17)
!3805 = !DILocation(line: 1428, column: 34, scope: !3804, atomGroup: 11, atomRank: 2)
!3806 = !DILocation(line: 1428, column: 34, scope: !3804, atomGroup: 11, atomRank: 1)
!3807 = !DILocation(line: 1429, column: 39, scope: !3808)
!3808 = distinct !DILexicalBlock(scope: !3804, file: !328, line: 1428, column: 40)
!3809 = !DILocation(line: 1429, column: 17, scope: !3808)
!3810 = !DILocation(line: 1430, column: 66, scope: !3808)
!3811 = !DILocation(line: 1430, column: 59, scope: !3808)
!3812 = !DILocation(line: 1430, column: 79, scope: !3808)
!3813 = !DILocation(line: 1430, column: 72, scope: !3808)
!3814 = !DILocation(line: 1430, column: 17, scope: !3808)
!3815 = !DILocation(line: 1431, column: 13, scope: !3808)
!3816 = !DILocation(line: 1433, column: 40, scope: !3770)
!3817 = !DILocation(line: 1433, column: 33, scope: !3770)
!3818 = !DILocation(line: 1433, column: 9, scope: !3770)
!3819 = !DILocation(line: 1434, column: 9, scope: !3770)
!3820 = !DILocation(line: 1435, column: 26, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3770, file: !328, line: 1435, column: 13)
!3822 = !DILocation(line: 1435, column: 22, scope: !3821)
!3823 = !DILocation(line: 1435, column: 13, scope: !3821)
!3824 = !DILocation(line: 1435, column: 39, scope: !3821, atomGroup: 12, atomRank: 2)
!3825 = !DILocation(line: 1436, column: 22, scope: !3826)
!3826 = distinct !DILexicalBlock(scope: !3821, file: !328, line: 1435, column: 69)
!3827 = !DILocation(line: 1435, column: 48, scope: !3821, atomGroup: 12, atomRank: 1)
!3828 = !DILocation(line: 1436, column: 22, scope: !3826, atomGroup: 14, atomRank: 2)
!3829 = !DILocation(line: 1436, column: 22, scope: !3826, atomGroup: 14, atomRank: 1)
!3830 = !DILocation(line: 1437, column: 16, scope: !3826)
!3831 = !DILocation(line: 1437, column: 26, scope: !3826, atomGroup: 15, atomRank: 1)
!3832 = !DILocation(line: 1438, column: 9, scope: !3826)
!3833 = !DILocation(line: 1439, column: 22, scope: !3834, atomGroup: 16, atomRank: 2)
!3834 = distinct !DILexicalBlock(scope: !3821, file: !328, line: 1438, column: 16)
!3835 = !DILocation(line: 1439, column: 22, scope: !3834, atomGroup: 16, atomRank: 1)
!3836 = !DILocation(line: 1441, column: 9, scope: !3770)
!3837 = !DILocation(line: 1442, column: 32, scope: !3770)
!3838 = !DILocation(line: 1442, column: 9, scope: !3770)
!3839 = !DILocation(line: 1443, column: 5, scope: !3770)
!3840 = !DILocation(line: 1444, column: 26, scope: !3841)
!3841 = distinct !DILexicalBlock(scope: !3754, file: !328, line: 1444, column: 9)
!3842 = !DILocation(line: 1444, column: 22, scope: !3841)
!3843 = !DILocation(line: 1444, column: 9, scope: !3841)
!3844 = !DILocation(line: 1444, column: 33, scope: !3841, atomGroup: 17, atomRank: 2)
!3845 = !DILocation(line: 1444, column: 33, scope: !3841, atomGroup: 17, atomRank: 1)
!3846 = !DILocation(line: 1445, column: 36, scope: !3847)
!3847 = distinct !DILexicalBlock(scope: !3841, file: !328, line: 1444, column: 39)
!3848 = !DILocation(line: 1445, column: 49, scope: !3847)
!3849 = !DILocation(line: 1445, column: 18, scope: !3847, atomGroup: 18, atomRank: 2)
!3850 = !DILocation(line: 1445, column: 12, scope: !3847)
!3851 = !DILocation(line: 1445, column: 16, scope: !3847, atomGroup: 18, atomRank: 1)
!3852 = !DILocation(line: 1446, column: 39, scope: !3847)
!3853 = !DILocation(line: 1446, column: 52, scope: !3847)
!3854 = !DILocation(line: 1446, column: 21, scope: !3847, atomGroup: 19, atomRank: 2)
!3855 = !DILocation(line: 1446, column: 12, scope: !3847)
!3856 = !DILocation(line: 1446, column: 19, scope: !3847, atomGroup: 19, atomRank: 1)
!3857 = !DILocation(line: 1447, column: 5, scope: !3847)
!3858 = !DILocation(line: 1448, column: 1, scope: !3754)
!3859 = !DILocation(line: 1448, column: 1, scope: !3754, atomGroup: 20, atomRank: 1)
!3860 = !DISubprogram(name: "EftGndDust_SpawnChip", scope: !89, file: !89, line: 413, type: !3861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3861 = !DISubroutineType(types: !3862)
!3862 = !{null, !3528, !2480, !209, !2704, !2704, !138, !138}
!3863 = !DISubprogram(name: "BtlCharApi_GetFrameMove", scope: !89, file: !89, line: 392, type: !3709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3864 = !DISubprogram(name: "Vec3_Dot", scope: !89, file: !89, line: 360, type: !3865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3865 = !DISubroutineType(types: !3866)
!3866 = !{!37, !209, !209}
!3867 = distinct !DISubprogram(name: "EftGndDustSlide_Draw", scope: !328, file: !328, line: 1451, type: !242, scopeLine: 1451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3868, keyInstructions: true)
!3868 = !{!3869, !3870, !3871, !3872, !3873, !3874}
!3869 = !DILocalVariable(name: "task", arg: 1, scope: !3867, file: !328, line: 1451, type: !244)
!3870 = !DILocalVariable(name: "w", scope: !3867, file: !328, line: 1452, type: !2571)
!3871 = !DILocalVariable(name: "p", scope: !3867, file: !328, line: 1453, type: !275)
!3872 = !DILocalVariable(name: "color", scope: !3867, file: !328, line: 1454, type: !93)
!3873 = !DILocalVariable(name: "pos", scope: !3867, file: !328, line: 1455, type: !93)
!3874 = !DILocalVariable(name: "far", scope: !3867, file: !328, line: 1456, type: !138)
!3875 = distinct !DIAssignID()
!3876 = !DILocation(line: 0, scope: !3867)
!3877 = distinct !DIAssignID()
!3878 = !DILocation(line: 1452, column: 47, scope: !3867)
!3879 = !DILocation(line: 1452, column: 47, scope: !3867, atomGroup: 1, atomRank: 2)
!3880 = !DILocation(line: 1453, column: 92, scope: !3867)
!3881 = !DILocation(line: 1453, column: 88, scope: !3867)
!3882 = !DILocation(line: 1453, column: 75, scope: !3867, atomGroup: 2, atomRank: 3)
!3883 = !DILocation(line: 1454, column: 5, scope: !3867)
!3884 = !DILocation(line: 1455, column: 5, scope: !3867)
!3885 = !DILocation(line: 1458, column: 5, scope: !3867)
!3886 = !DILocation(line: 1459, column: 50, scope: !3867)
!3887 = !DILocation(line: 1459, column: 64, scope: !3867)
!3888 = !DILocation(line: 1459, column: 20, scope: !3867)
!3889 = !DILocation(line: 1459, column: 5, scope: !3867)
!3890 = !DILocation(line: 1460, column: 14, scope: !3867, atomGroup: 205, atomRank: 1)
!3891 = !DILocation(line: 1460, column: 5, scope: !3867, atomGroup: 206, atomRank: 1)
!3892 = !DILocation(line: 1462, column: 16, scope: !3893)
!3893 = distinct !DILexicalBlock(scope: !3894, file: !328, line: 1462, column: 13)
!3894 = distinct !DILexicalBlock(scope: !3867, file: !328, line: 1460, column: 20)
!3895 = !DILocation(line: 1462, column: 22, scope: !3893)
!3896 = !DILocation(line: 1462, column: 22, scope: !3893, atomGroup: 6, atomRank: 2)
!3897 = !DILocation(line: 1462, column: 22, scope: !3893, atomGroup: 6, atomRank: 1)
!3898 = !DILocation(line: 1465, column: 194, scope: !3894)
!3899 = !DILocation(line: 1465, column: 200, scope: !3894)
!3900 = !DILocation(line: 1465, column: 211, scope: !3894)
!3901 = !DILocation(line: 1465, column: 202, scope: !3894)
!3902 = !DILocation(line: 1465, column: 228, scope: !3894)
!3903 = !DILocation(line: 1465, column: 230, scope: !3894)
!3904 = !DILocation(line: 1465, column: 256, scope: !3894)
!3905 = !DILocation(line: 1465, column: 258, scope: !3894)
!3906 = !DILocation(line: 1466, column: 27, scope: !3894)
!3907 = !DILocation(line: 1466, column: 34, scope: !3894)
!3908 = !DILocation(line: 1466, column: 29, scope: !3894)
!3909 = !DILocation(line: 1465, column: 9, scope: !3894)
!3910 = !DILocation(line: 1467, column: 173, scope: !3894)
!3911 = !DILocation(line: 1467, column: 169, scope: !3894)
!3912 = !DILocation(line: 1467, column: 182, scope: !3894)
!3913 = !DILocation(line: 1467, column: 178, scope: !3894)
!3914 = !DILocation(line: 1467, column: 9, scope: !3894)
!3915 = !DILocation(line: 1468, column: 48, scope: !3894)
!3916 = !DILocation(line: 1468, column: 44, scope: !3894)
!3917 = !DILocation(line: 1468, column: 60, scope: !3894)
!3918 = !DILocation(line: 1468, column: 53, scope: !3894)
!3919 = !DILocation(line: 1468, column: 67, scope: !3894, atomGroup: 8, atomRank: 1)
!3920 = !DILocation(line: 1468, scope: !3894)
!3921 = !DILocation(line: 1468, column: 106, scope: !3894)
!3922 = !DILocation(line: 1468, column: 98, scope: !3894)
!3923 = !DILocation(line: 1468, column: 121, scope: !3894)
!3924 = !DILocation(line: 1468, column: 112, scope: !3894)
!3925 = !DILocation(line: 1468, column: 132, scope: !3894)
!3926 = !DILocation(line: 1468, column: 137, scope: !3894)
!3927 = !DILocation(line: 1468, column: 127, scope: !3894)
!3928 = !DILocation(line: 1468, column: 179, scope: !3894)
!3929 = !DILocation(line: 1468, column: 169, scope: !3894)
!3930 = !DILocation(line: 1468, column: 185, scope: !3894)
!3931 = !DILocation(line: 1468, column: 9, scope: !3894)
!3932 = !DILocation(line: 1469, column: 47, scope: !3894, atomGroup: 9, atomRank: 3)
!3933 = !DILocation(line: 1460, column: 14, scope: !3867, atomGroup: 3, atomRank: 1)
!3934 = !DILocation(line: 1460, column: 5, scope: !3867, atomGroup: 4, atomRank: 1)
!3935 = distinct !{!3935, !3936, !3937}
!3936 = !DILocation(line: 1460, column: 5, scope: !3867)
!3937 = !DILocation(line: 1470, column: 5, scope: !3867)
!3938 = !DILocation(line: 1471, column: 5, scope: !3867)
!3939 = !DILocation(line: 1472, column: 1, scope: !3867)
!3940 = !DILocation(line: 1472, column: 1, scope: !3867, atomGroup: 10, atomRank: 1)
!3941 = !DISubprogram(name: "EftGndDust_DrawPiece", scope: !89, file: !89, line: 415, type: !3942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3942 = !DISubroutineType(types: !3943)
!3943 = !{null, !209, !209, !209, !138, !3, !138, !37, !37, !37}
!3944 = distinct !DISubprogram(name: "EftGndDustDash_Init", scope: !328, file: !328, line: 1475, type: !3330, scopeLine: 1475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3945, keyInstructions: true)
!3945 = !{!3946, !3947, !3948, !3949, !3951, !3952, !3953}
!3946 = !DILocalVariable(name: "task", arg: 1, scope: !3944, file: !328, line: 1475, type: !244)
!3947 = !DILocalVariable(name: "arg", arg: 2, scope: !3944, file: !328, line: 1475, type: !2480)
!3948 = !DILocalVariable(name: "w", scope: !3944, file: !328, line: 1476, type: !2571)
!3949 = !DILocalVariable(name: "__r2l10", scope: !3950, file: !328, line: 1487, type: !38)
!3950 = distinct !DILexicalBlock(scope: !3944, file: !328, line: 1487, column: 6)
!3951 = !DILocalVariable(name: "__r2l11", scope: !3950, file: !328, line: 1487, type: !38)
!3952 = !DILocalVariable(name: "__r2l12", scope: !3950, file: !328, line: 1487, type: !2480)
!3953 = !DILocalVariable(name: "__r2l13", scope: !3950, file: !328, line: 1487, type: !2571)
!3954 = !DILocation(line: 0, scope: !3944)
!3955 = !DILocation(line: 1476, column: 47, scope: !3944)
!3956 = !DILocation(line: 1476, column: 47, scope: !3944, atomGroup: 1, atomRank: 2)
!3957 = !DILocation(line: 1478, column: 12, scope: !3944)
!3958 = !DILocation(line: 1478, column: 5, scope: !3944)
!3959 = !DILocation(line: 1479, column: 14, scope: !3944, atomGroup: 2, atomRank: 1)
!3960 = !DILocation(line: 1480, column: 19, scope: !3944)
!3961 = !DILocation(line: 1480, column: 15, scope: !3944)
!3962 = !DILocation(line: 1480, column: 5, scope: !3944)
!3963 = !DILocation(line: 1481, column: 43, scope: !3944)
!3964 = !DILocation(line: 1481, column: 38, scope: !3944)
!3965 = !DILocation(line: 1481, column: 15, scope: !3944, atomGroup: 3, atomRank: 3)
!3966 = !DILocation(line: 1481, column: 15, scope: !3944, atomGroup: 3, atomRank: 2)
!3967 = !DILocation(line: 1481, column: 8, scope: !3944)
!3968 = !DILocation(line: 1481, column: 13, scope: !3944, atomGroup: 3, atomRank: 1)
!3969 = !DILocation(line: 1482, column: 28, scope: !3944)
!3970 = !DILocation(line: 1482, column: 23, scope: !3944)
!3971 = !DILocation(line: 1482, column: 37, scope: !3944)
!3972 = !DILocation(line: 1482, column: 33, scope: !3944)
!3973 = !DILocation(line: 1482, column: 5, scope: !3944)
!3974 = !DILocation(line: 1483, column: 28, scope: !3944)
!3975 = !DILocation(line: 1483, column: 23, scope: !3944)
!3976 = !DILocation(line: 1483, column: 37, scope: !3944)
!3977 = !DILocation(line: 1483, column: 33, scope: !3944)
!3978 = !DILocation(line: 1483, column: 5, scope: !3944)
!3979 = !DILocation(line: 1484, column: 5, scope: !3944)
!3980 = !DILocation(line: 1485, column: 5, scope: !3944)
!3981 = !DILocation(line: 1486, column: 179, scope: !3944)
!3982 = !DILocation(line: 1486, column: 5, scope: !3944)
!3983 = !DILocation(line: 1487, column: 37, scope: !3950)
!3984 = !DILocation(line: 1487, column: 32, scope: !3950)
!3985 = !DILocation(line: 1487, column: 49, scope: !3950)
!3986 = !DILocation(line: 1487, column: 64, scope: !3950, atomGroup: 4, atomRank: 2)
!3987 = !DILocation(line: 0, scope: !3950)
!3988 = !DILocation(line: 1487, column: 177, scope: !3950)
!3989 = !DILocation(line: 1488, column: 1, scope: !3944, atomGroup: 8, atomRank: 1)
!3990 = distinct !DISubprogram(name: "EftGndDustDash_Term", scope: !328, file: !328, line: 1491, type: !242, scopeLine: 1491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3991, keyInstructions: true)
!3991 = !{!3992, !3993}
!3992 = !DILocalVariable(name: "task", arg: 1, scope: !3990, file: !328, line: 1491, type: !244)
!3993 = !DILocalVariable(name: "w", scope: !3990, file: !328, line: 1492, type: !2571)
!3994 = !DILocation(line: 0, scope: !3990)
!3995 = !DILocation(line: 1492, column: 47, scope: !3990)
!3996 = !DILocation(line: 1492, column: 47, scope: !3990, atomGroup: 1, atomRank: 2)
!3997 = !DILocation(line: 1494, column: 26, scope: !3990)
!3998 = !DILocation(line: 0, scope: !3525, inlinedAt: !3999)
!3999 = distinct !DILocation(line: 1494, column: 5, scope: !3990)
!4000 = !DILocation(line: 423, column: 92, scope: !3525, inlinedAt: !3999)
!4001 = !DILocation(line: 423, column: 75, scope: !3525, inlinedAt: !3999, atomGroup: 1, atomRank: 3)
!4002 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !3999, atomGroup: 201, atomRank: 1)
!4003 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3999, atomGroup: 202, atomRank: 1)
!4004 = !DILocation(line: 426, column: 12, scope: !3538, inlinedAt: !3999)
!4005 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3999)
!4006 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3999, atomGroup: 4, atomRank: 2)
!4007 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !3999, atomGroup: 4, atomRank: 1)
!4008 = !DILocation(line: 427, column: 47, scope: !3538, inlinedAt: !3999)
!4009 = !DILocation(line: 427, column: 44, scope: !3538, inlinedAt: !3999)
!4010 = !DILocation(line: 427, column: 13, scope: !3538, inlinedAt: !3999, atomGroup: 5, atomRank: 3)
!4011 = !DILocation(line: 428, column: 9, scope: !3538, inlinedAt: !3999)
!4012 = !DILocation(line: 428, column: 22, scope: !3538, inlinedAt: !3999)
!4013 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3999)
!4014 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3999, atomGroup: 6, atomRank: 2)
!4015 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !3999, atomGroup: 6, atomRank: 1)
!4016 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !3999, atomGroup: 2, atomRank: 1)
!4017 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3999, atomGroup: 3, atomRank: 1)
!4018 = distinct !{!4018, !4019, !4020}
!4019 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !3999)
!4020 = !DILocation(line: 429, column: 5, scope: !3525, inlinedAt: !3999)
!4021 = !DILocation(line: 1495, column: 5, scope: !3990)
!4022 = !DILocation(line: 1495, column: 18, scope: !3990)
!4023 = !DILocation(line: 1495, column: 30, scope: !3990)
!4024 = !DILocation(line: 1495, column: 35, scope: !3990, atomGroup: 2, atomRank: 1)
!4025 = !DILocation(line: 1496, column: 1, scope: !3990, atomGroup: 3, atomRank: 1)
!4026 = distinct !DISubprogram(name: "EftGndDustDash_Reset", scope: !328, file: !328, line: 1499, type: !242, scopeLine: 1499, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4027, keyInstructions: true)
!4027 = !{!4028}
!4028 = !DILocalVariable(name: "task", arg: 1, scope: !4026, file: !328, line: 1499, type: !244)
!4029 = !DILocation(line: 0, scope: !4026)
!4030 = !DILocation(line: 1500, column: 5, scope: !4026)
!4031 = !DILocation(line: 1501, column: 1, scope: !4026, atomGroup: 1, atomRank: 1)
!4032 = distinct !DISubprogram(name: "EftGndDustDash_Update", scope: !328, file: !328, line: 1504, type: !242, scopeLine: 1504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4033, keyInstructions: true)
!4033 = !{!4034, !4035, !4036, !4037, !4038, !4046, !4047, !4048}
!4034 = !DILocalVariable(name: "task", arg: 1, scope: !4032, file: !328, line: 1504, type: !244)
!4035 = !DILocalVariable(name: "period", scope: !4032, file: !328, line: 1505, type: !138)
!4036 = !DILocalVariable(name: "w", scope: !4032, file: !328, line: 1506, type: !2571)
!4037 = !DILocalVariable(name: "move", scope: !4032, file: !328, line: 1507, type: !93)
!4038 = !DILocalVariable(name: "__r2l14", scope: !4039, file: !328, line: 1525, type: !38)
!4039 = distinct !DILexicalBlock(scope: !4040, file: !328, line: 1525, column: 18)
!4040 = distinct !DILexicalBlock(scope: !4041, file: !328, line: 1523, column: 40)
!4041 = distinct !DILexicalBlock(scope: !4042, file: !328, line: 1523, column: 17)
!4042 = distinct !DILexicalBlock(scope: !4043, file: !328, line: 1521, column: 29)
!4043 = distinct !DILexicalBlock(scope: !4044, file: !328, line: 1521, column: 13)
!4044 = distinct !DILexicalBlock(scope: !4045, file: !328, line: 1509, column: 36)
!4045 = distinct !DILexicalBlock(scope: !4032, file: !328, line: 1509, column: 9)
!4046 = !DILocalVariable(name: "__r2l15", scope: !4039, file: !328, line: 1525, type: !38)
!4047 = !DILocalVariable(name: "__r2l16", scope: !4039, file: !328, line: 1525, type: !2532)
!4048 = !DILocalVariable(name: "__r2l17", scope: !4039, file: !328, line: 1525, type: !2571)
!4049 = distinct !DIAssignID()
!4050 = !DILocation(line: 0, scope: !4032)
!4051 = !DILocation(line: 1506, column: 47, scope: !4032)
!4052 = !DILocation(line: 1506, column: 47, scope: !4032, atomGroup: 2, atomRank: 2)
!4053 = !DILocation(line: 1507, column: 5, scope: !4032)
!4054 = !DILocation(line: 1509, column: 10, scope: !4045)
!4055 = !DILocation(line: 1509, column: 10, scope: !4045, atomGroup: 3, atomRank: 2)
!4056 = !DILocation(line: 1509, column: 9, scope: !4045, atomGroup: 3, atomRank: 1)
!4057 = !DILocation(line: 1510, column: 34, scope: !4044)
!4058 = !DILocation(line: 1510, column: 27, scope: !4044)
!4059 = !DILocation(line: 1510, column: 43, scope: !4044)
!4060 = !DILocation(line: 1510, column: 39, scope: !4044)
!4061 = !DILocation(line: 1510, column: 9, scope: !4044)
!4062 = !DILocation(line: 1511, column: 34, scope: !4044)
!4063 = !DILocation(line: 1511, column: 27, scope: !4044)
!4064 = !DILocation(line: 1511, column: 43, scope: !4044)
!4065 = !DILocation(line: 1511, column: 39, scope: !4044)
!4066 = !DILocation(line: 1511, column: 9, scope: !4044)
!4067 = !DILocation(line: 1512, column: 9, scope: !4044)
!4068 = !DILocation(line: 1513, column: 9, scope: !4044)
!4069 = !DILocation(line: 1514, column: 53, scope: !4044)
!4070 = !DILocation(line: 1514, column: 46, scope: !4044)
!4071 = !DILocation(line: 1514, column: 24, scope: !4044, atomGroup: 4, atomRank: 2)
!4072 = !DILocation(line: 1514, column: 16, scope: !4044)
!4073 = !DILocation(line: 1515, column: 27, scope: !4074, atomGroup: 5, atomRank: 2)
!4074 = distinct !DILexicalBlock(scope: !4044, file: !328, line: 1515, column: 13)
!4075 = !DILocation(line: 1515, column: 27, scope: !4074, atomGroup: 5, atomRank: 1)
!4076 = !DILocation(line: 1518, column: 26, scope: !4077, atomGroup: 7, atomRank: 2)
!4077 = distinct !DILexicalBlock(scope: !4044, file: !328, line: 1518, column: 13)
!4078 = !DILocation(line: 1518, column: 26, scope: !4077, atomGroup: 7, atomRank: 1)
!4079 = !DILocation(line: 0, scope: !4044)
!4080 = !DILocation(line: 1521, column: 16, scope: !4043)
!4081 = !DILocation(line: 1521, column: 22, scope: !4043)
!4082 = !DILocation(line: 1521, column: 22, scope: !4043, atomGroup: 9, atomRank: 2)
!4083 = !DILocation(line: 1521, column: 22, scope: !4043, atomGroup: 9, atomRank: 1)
!4084 = !DILocation(line: 1522, column: 16, scope: !4042)
!4085 = !DILocation(line: 1522, column: 20, scope: !4042)
!4086 = !DILocation(line: 1522, column: 20, scope: !4042, atomGroup: 10, atomRank: 2)
!4087 = !DILocation(line: 1522, column: 20, scope: !4042, atomGroup: 10, atomRank: 1)
!4088 = !DILocation(line: 1523, column: 25, scope: !4041)
!4089 = !DILocation(line: 1523, column: 34, scope: !4041, atomGroup: 11, atomRank: 2)
!4090 = !DILocation(line: 1523, column: 34, scope: !4041, atomGroup: 11, atomRank: 1)
!4091 = !DILocation(line: 1524, column: 193, scope: !4040)
!4092 = !DILocation(line: 1524, column: 159, scope: !4040)
!4093 = !DILocation(line: 1524, column: 17, scope: !4040)
!4094 = !DILocation(line: 1525, column: 49, scope: !4039)
!4095 = !DILocation(line: 1525, column: 44, scope: !4039)
!4096 = !DILocation(line: 1525, column: 61, scope: !4039)
!4097 = !DILocation(line: 1525, column: 76, scope: !4039, atomGroup: 12, atomRank: 2)
!4098 = !DILocation(line: 0, scope: !4039)
!4099 = !DILocation(line: 1525, column: 215, scope: !4039)
!4100 = !DILocation(line: 1525, column: 193, scope: !4039)
!4101 = !DILocation(line: 1526, column: 13, scope: !4040)
!4102 = !DILocation(line: 1528, column: 40, scope: !4044)
!4103 = !DILocation(line: 1528, column: 33, scope: !4044)
!4104 = !DILocation(line: 1528, column: 9, scope: !4044)
!4105 = !DILocation(line: 1529, column: 9, scope: !4044)
!4106 = !DILocation(line: 1530, column: 26, scope: !4107)
!4107 = distinct !DILexicalBlock(scope: !4044, file: !328, line: 1530, column: 13)
!4108 = !DILocation(line: 1530, column: 22, scope: !4107)
!4109 = !DILocation(line: 1530, column: 13, scope: !4107)
!4110 = !DILocation(line: 1530, column: 39, scope: !4107, atomGroup: 16, atomRank: 2)
!4111 = !DILocation(line: 1530, column: 39, scope: !4107, atomGroup: 16, atomRank: 1)
!4112 = !DILocation(line: 1531, column: 16, scope: !4113)
!4113 = distinct !DILexicalBlock(scope: !4107, file: !328, line: 1530, column: 49)
!4114 = !DILocation(line: 1531, column: 26, scope: !4113, atomGroup: 17, atomRank: 1)
!4115 = !DILocation(line: 1532, column: 22, scope: !4113)
!4116 = !DILocation(line: 1532, column: 22, scope: !4113, atomGroup: 18, atomRank: 2)
!4117 = !DILocation(line: 1533, column: 9, scope: !4113)
!4118 = !DILocation(line: 1534, column: 22, scope: !4119)
!4119 = distinct !DILexicalBlock(scope: !4107, file: !328, line: 1533, column: 16)
!4120 = !DILocation(line: 1534, column: 22, scope: !4119, atomGroup: 19, atomRank: 2)
!4121 = !DILocation(line: 0, scope: !4107)
!4122 = !DILocation(line: 1536, column: 9, scope: !4044)
!4123 = !DILocation(line: 1537, column: 32, scope: !4044)
!4124 = !DILocation(line: 1537, column: 9, scope: !4044)
!4125 = !DILocation(line: 1538, column: 5, scope: !4044)
!4126 = !DILocation(line: 1539, column: 26, scope: !4127)
!4127 = distinct !DILexicalBlock(scope: !4032, file: !328, line: 1539, column: 9)
!4128 = !DILocation(line: 1539, column: 22, scope: !4127)
!4129 = !DILocation(line: 1539, column: 9, scope: !4127)
!4130 = !DILocation(line: 1539, column: 33, scope: !4127, atomGroup: 20, atomRank: 2)
!4131 = !DILocation(line: 1539, column: 33, scope: !4127, atomGroup: 20, atomRank: 1)
!4132 = !DILocation(line: 1540, column: 36, scope: !4133)
!4133 = distinct !DILexicalBlock(scope: !4127, file: !328, line: 1539, column: 39)
!4134 = !DILocation(line: 1540, column: 49, scope: !4133)
!4135 = !DILocation(line: 1540, column: 64, scope: !4133)
!4136 = !DILocation(line: 1540, column: 57, scope: !4133)
!4137 = !DILocation(line: 1540, column: 18, scope: !4133, atomGroup: 21, atomRank: 2)
!4138 = !DILocation(line: 1540, column: 12, scope: !4133)
!4139 = !DILocation(line: 1540, column: 16, scope: !4133, atomGroup: 21, atomRank: 1)
!4140 = !DILocation(line: 1541, column: 5, scope: !4133)
!4141 = !DILocation(line: 1542, column: 1, scope: !4032)
!4142 = !DILocation(line: 1542, column: 1, scope: !4032, atomGroup: 22, atomRank: 1)
!4143 = distinct !DISubprogram(name: "EftGndDustDash_Draw", scope: !328, file: !328, line: 1545, type: !242, scopeLine: 1545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4144, keyInstructions: true)
!4144 = !{!4145, !4146, !4147, !4148, !4149}
!4145 = !DILocalVariable(name: "task", arg: 1, scope: !4143, file: !328, line: 1545, type: !244)
!4146 = !DILocalVariable(name: "w", scope: !4143, file: !328, line: 1546, type: !2571)
!4147 = !DILocalVariable(name: "p", scope: !4143, file: !328, line: 1547, type: !275)
!4148 = !DILocalVariable(name: "color", scope: !4143, file: !328, line: 1548, type: !93)
!4149 = !DILocalVariable(name: "pos", scope: !4143, file: !328, line: 1549, type: !93)
!4150 = distinct !DIAssignID()
!4151 = !DILocation(line: 0, scope: !4143)
!4152 = distinct !DIAssignID()
!4153 = !DILocation(line: 1546, column: 47, scope: !4143)
!4154 = !DILocation(line: 1546, column: 47, scope: !4143, atomGroup: 1, atomRank: 2)
!4155 = !DILocation(line: 1547, column: 92, scope: !4143)
!4156 = !DILocation(line: 1547, column: 88, scope: !4143)
!4157 = !DILocation(line: 1547, column: 75, scope: !4143, atomGroup: 2, atomRank: 3)
!4158 = !DILocation(line: 1548, column: 5, scope: !4143)
!4159 = !DILocation(line: 1549, column: 5, scope: !4143)
!4160 = !DILocation(line: 1551, column: 5, scope: !4143)
!4161 = !DILocation(line: 1552, column: 50, scope: !4143)
!4162 = !DILocation(line: 1552, column: 64, scope: !4143)
!4163 = !DILocation(line: 1552, column: 20, scope: !4143)
!4164 = !DILocation(line: 1552, column: 5, scope: !4143)
!4165 = !DILocation(line: 1553, column: 14, scope: !4143, atomGroup: 207, atomRank: 1)
!4166 = !DILocation(line: 1553, column: 5, scope: !4143, atomGroup: 208, atomRank: 1)
!4167 = !DILocation(line: 1554, column: 194, scope: !4168)
!4168 = distinct !DILexicalBlock(scope: !4143, file: !328, line: 1553, column: 20)
!4169 = !DILocation(line: 1554, column: 200, scope: !4168)
!4170 = !DILocation(line: 1554, column: 211, scope: !4168)
!4171 = !DILocation(line: 1554, column: 202, scope: !4168)
!4172 = !DILocation(line: 1554, column: 228, scope: !4168)
!4173 = !DILocation(line: 1554, column: 230, scope: !4168)
!4174 = !DILocation(line: 1554, column: 256, scope: !4168)
!4175 = !DILocation(line: 1554, column: 258, scope: !4168)
!4176 = !DILocation(line: 1555, column: 27, scope: !4168)
!4177 = !DILocation(line: 1555, column: 34, scope: !4168)
!4178 = !DILocation(line: 1555, column: 29, scope: !4168)
!4179 = !DILocation(line: 1554, column: 9, scope: !4168)
!4180 = !DILocation(line: 1556, column: 173, scope: !4168)
!4181 = !DILocation(line: 1556, column: 169, scope: !4168)
!4182 = !DILocation(line: 1556, column: 182, scope: !4168)
!4183 = !DILocation(line: 1556, column: 178, scope: !4168)
!4184 = !DILocation(line: 1556, column: 9, scope: !4168)
!4185 = !DILocation(line: 1557, column: 49, scope: !4168)
!4186 = !DILocation(line: 1557, column: 41, scope: !4168)
!4187 = !DILocation(line: 1557, column: 64, scope: !4168)
!4188 = !DILocation(line: 1557, column: 55, scope: !4168)
!4189 = !DILocation(line: 1557, column: 75, scope: !4168)
!4190 = !DILocation(line: 1557, column: 80, scope: !4168)
!4191 = !DILocation(line: 1557, column: 70, scope: !4168)
!4192 = !DILocation(line: 1557, column: 122, scope: !4168)
!4193 = !DILocation(line: 1557, column: 112, scope: !4168)
!4194 = !DILocation(line: 1557, column: 174, scope: !4168)
!4195 = !DILocation(line: 1557, column: 188, scope: !4168)
!4196 = !DILocation(line: 1557, column: 181, scope: !4168)
!4197 = !DILocation(line: 1557, column: 201, scope: !4168)
!4198 = !DILocation(line: 1557, column: 9, scope: !4168)
!4199 = !DILocation(line: 1558, column: 47, scope: !4168, atomGroup: 5, atomRank: 3)
!4200 = !DILocation(line: 1553, column: 14, scope: !4143, atomGroup: 3, atomRank: 1)
!4201 = !DILocation(line: 1553, column: 5, scope: !4143, atomGroup: 4, atomRank: 1)
!4202 = distinct !{!4202, !4203, !4204}
!4203 = !DILocation(line: 1553, column: 5, scope: !4143)
!4204 = !DILocation(line: 1559, column: 5, scope: !4143)
!4205 = !DILocation(line: 1560, column: 5, scope: !4143)
!4206 = !DILocation(line: 1561, column: 1, scope: !4143)
!4207 = !DILocation(line: 1561, column: 1, scope: !4143, atomGroup: 6, atomRank: 1)
!4208 = distinct !DISubprogram(name: "EftGndDustBurst_Init", scope: !328, file: !328, line: 1564, type: !3330, scopeLine: 1564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4209, keyInstructions: true)
!4209 = !{!4210, !4211, !4212}
!4210 = !DILocalVariable(name: "task", arg: 1, scope: !4208, file: !328, line: 1564, type: !244)
!4211 = !DILocalVariable(name: "arg", arg: 2, scope: !4208, file: !328, line: 1564, type: !2480)
!4212 = !DILocalVariable(name: "w", scope: !4208, file: !328, line: 1565, type: !2571)
!4213 = !DILocation(line: 0, scope: !4208)
!4214 = !DILocation(line: 1565, column: 47, scope: !4208)
!4215 = !DILocation(line: 1565, column: 47, scope: !4208, atomGroup: 1, atomRank: 2)
!4216 = !DILocation(line: 1567, column: 12, scope: !4208)
!4217 = !DILocation(line: 1567, column: 5, scope: !4208)
!4218 = !DILocation(line: 1568, column: 14, scope: !4208, atomGroup: 2, atomRank: 1)
!4219 = !DILocation(line: 1569, column: 19, scope: !4208)
!4220 = !DILocation(line: 1569, column: 15, scope: !4208)
!4221 = !DILocation(line: 1569, column: 5, scope: !4208)
!4222 = !DILocation(line: 1570, column: 43, scope: !4208)
!4223 = !DILocation(line: 1570, column: 38, scope: !4208)
!4224 = !DILocation(line: 1570, column: 15, scope: !4208, atomGroup: 3, atomRank: 3)
!4225 = !DILocation(line: 1570, column: 15, scope: !4208, atomGroup: 3, atomRank: 2)
!4226 = !DILocation(line: 1570, column: 8, scope: !4208)
!4227 = !DILocation(line: 1570, column: 13, scope: !4208, atomGroup: 3, atomRank: 1)
!4228 = !DILocation(line: 1571, column: 5, scope: !4208)
!4229 = !DILocation(line: 1572, column: 1, scope: !4208, atomGroup: 4, atomRank: 1)
!4230 = !DISubprogram(name: "EftGndDust_SpawnBodyDust", scope: !89, file: !89, line: 412, type: !4231, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4231 = !DISubroutineType(types: !4232)
!4232 = !{null, !3528, !2480, !37, !37}
!4233 = distinct !DISubprogram(name: "EftGndDustBurst_Term", scope: !328, file: !328, line: 1575, type: !242, scopeLine: 1575, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4234, keyInstructions: true)
!4234 = !{!4235, !4236}
!4235 = !DILocalVariable(name: "task", arg: 1, scope: !4233, file: !328, line: 1575, type: !244)
!4236 = !DILocalVariable(name: "w", scope: !4233, file: !328, line: 1576, type: !2571)
!4237 = !DILocation(line: 0, scope: !4233)
!4238 = !DILocation(line: 1576, column: 47, scope: !4233)
!4239 = !DILocation(line: 1576, column: 47, scope: !4233, atomGroup: 1, atomRank: 2)
!4240 = !DILocation(line: 1578, column: 26, scope: !4233)
!4241 = !DILocation(line: 0, scope: !3525, inlinedAt: !4242)
!4242 = distinct !DILocation(line: 1578, column: 5, scope: !4233)
!4243 = !DILocation(line: 423, column: 92, scope: !3525, inlinedAt: !4242)
!4244 = !DILocation(line: 423, column: 75, scope: !3525, inlinedAt: !4242, atomGroup: 1, atomRank: 3)
!4245 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !4242, atomGroup: 201, atomRank: 1)
!4246 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !4242, atomGroup: 202, atomRank: 1)
!4247 = !DILocation(line: 426, column: 12, scope: !3538, inlinedAt: !4242)
!4248 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !4242)
!4249 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !4242, atomGroup: 4, atomRank: 2)
!4250 = !DILocation(line: 426, column: 18, scope: !3538, inlinedAt: !4242, atomGroup: 4, atomRank: 1)
!4251 = !DILocation(line: 427, column: 47, scope: !3538, inlinedAt: !4242)
!4252 = !DILocation(line: 427, column: 44, scope: !3538, inlinedAt: !4242)
!4253 = !DILocation(line: 427, column: 13, scope: !3538, inlinedAt: !4242, atomGroup: 5, atomRank: 3)
!4254 = !DILocation(line: 428, column: 9, scope: !3538, inlinedAt: !4242)
!4255 = !DILocation(line: 428, column: 22, scope: !3538, inlinedAt: !4242)
!4256 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !4242)
!4257 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !4242, atomGroup: 6, atomRank: 2)
!4258 = !DILocation(line: 428, column: 27, scope: !3538, inlinedAt: !4242, atomGroup: 6, atomRank: 1)
!4259 = !DILocation(line: 425, column: 14, scope: !3525, inlinedAt: !4242, atomGroup: 2, atomRank: 1)
!4260 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !4242, atomGroup: 3, atomRank: 1)
!4261 = distinct !{!4261, !4262, !4263}
!4262 = !DILocation(line: 425, column: 5, scope: !3525, inlinedAt: !4242)
!4263 = !DILocation(line: 429, column: 5, scope: !3525, inlinedAt: !4242)
!4264 = !DILocation(line: 1579, column: 1, scope: !4233, atomGroup: 2, atomRank: 1)
!4265 = distinct !DISubprogram(name: "EftGndDustBurst_Reset", scope: !328, file: !328, line: 1582, type: !242, scopeLine: 1582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4266, keyInstructions: true)
!4266 = !{!4267}
!4267 = !DILocalVariable(name: "task", arg: 1, scope: !4265, file: !328, line: 1582, type: !244)
!4268 = !DILocation(line: 0, scope: !4265)
!4269 = !DILocation(line: 1583, column: 5, scope: !4265)
!4270 = !DILocation(line: 1584, column: 1, scope: !4265, atomGroup: 1, atomRank: 1)
!4271 = distinct !DISubprogram(name: "EftGndDustBurst_Update", scope: !328, file: !328, line: 1587, type: !242, scopeLine: 1587, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4272, keyInstructions: true)
!4272 = !{!4273, !4274}
!4273 = !DILocalVariable(name: "task", arg: 1, scope: !4271, file: !328, line: 1587, type: !244)
!4274 = !DILocalVariable(name: "w", scope: !4271, file: !328, line: 1588, type: !2571)
!4275 = !DILocation(line: 0, scope: !4271)
!4276 = !DILocation(line: 1588, column: 47, scope: !4271)
!4277 = !DILocation(line: 1588, column: 47, scope: !4271, atomGroup: 1, atomRank: 2)
!4278 = !DILocation(line: 1590, column: 10, scope: !4279)
!4279 = distinct !DILexicalBlock(scope: !4271, file: !328, line: 1590, column: 9)
!4280 = !DILocation(line: 1590, column: 10, scope: !4279, atomGroup: 2, atomRank: 2)
!4281 = !DILocation(line: 1590, column: 9, scope: !4279, atomGroup: 2, atomRank: 1)
!4282 = !DILocation(line: 1591, column: 34, scope: !4283)
!4283 = distinct !DILexicalBlock(scope: !4279, file: !328, line: 1590, column: 36)
!4284 = !DILocation(line: 1591, column: 27, scope: !4283)
!4285 = !DILocation(line: 1591, column: 43, scope: !4283)
!4286 = !DILocation(line: 1591, column: 39, scope: !4283)
!4287 = !DILocation(line: 1591, column: 9, scope: !4283)
!4288 = !DILocation(line: 1592, column: 34, scope: !4283)
!4289 = !DILocation(line: 1592, column: 27, scope: !4283)
!4290 = !DILocation(line: 1592, column: 43, scope: !4283)
!4291 = !DILocation(line: 1592, column: 39, scope: !4283)
!4292 = !DILocation(line: 1592, column: 9, scope: !4283)
!4293 = !DILocation(line: 1593, column: 9, scope: !4283)
!4294 = !DILocation(line: 1594, column: 9, scope: !4283)
!4295 = !DILocation(line: 1595, column: 32, scope: !4283)
!4296 = !DILocation(line: 1595, column: 9, scope: !4283)
!4297 = !DILocation(line: 1596, column: 5, scope: !4283)
!4298 = !DILocation(line: 1597, column: 26, scope: !4299)
!4299 = distinct !DILexicalBlock(scope: !4271, file: !328, line: 1597, column: 9)
!4300 = !DILocation(line: 1597, column: 22, scope: !4299)
!4301 = !DILocation(line: 1597, column: 9, scope: !4299)
!4302 = !DILocation(line: 1597, column: 33, scope: !4299, atomGroup: 3, atomRank: 2)
!4303 = !DILocation(line: 1597, column: 33, scope: !4299, atomGroup: 3, atomRank: 1)
!4304 = !DILocation(line: 1598, column: 36, scope: !4305)
!4305 = distinct !DILexicalBlock(scope: !4299, file: !328, line: 1597, column: 39)
!4306 = !DILocation(line: 1598, column: 49, scope: !4305)
!4307 = !DILocation(line: 1598, column: 64, scope: !4305)
!4308 = !DILocation(line: 1598, column: 57, scope: !4305)
!4309 = !DILocation(line: 1598, column: 18, scope: !4305, atomGroup: 4, atomRank: 2)
!4310 = !DILocation(line: 1598, column: 12, scope: !4305)
!4311 = !DILocation(line: 1598, column: 16, scope: !4305, atomGroup: 4, atomRank: 1)
!4312 = !DILocation(line: 1599, column: 5, scope: !4305)
!4313 = !DILocation(line: 1600, column: 9, scope: !4314)
!4314 = distinct !DILexicalBlock(scope: !4299, file: !328, line: 1599, column: 12)
!4315 = !DILocation(line: 1602, column: 1, scope: !4271, atomGroup: 5, atomRank: 1)
!4316 = distinct !DISubprogram(name: "EftGndDustBurst_Draw", scope: !328, file: !328, line: 1605, type: !242, scopeLine: 1605, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4317, keyInstructions: true)
!4317 = !{!4318, !4319, !4320, !4321, !4322, !4323}
!4318 = !DILocalVariable(name: "task", arg: 1, scope: !4316, file: !328, line: 1605, type: !244)
!4319 = !DILocalVariable(name: "w", scope: !4316, file: !328, line: 1606, type: !2571)
!4320 = !DILocalVariable(name: "p", scope: !4316, file: !328, line: 1607, type: !275)
!4321 = !DILocalVariable(name: "color", scope: !4316, file: !328, line: 1608, type: !93)
!4322 = !DILocalVariable(name: "pos", scope: !4316, file: !328, line: 1609, type: !93)
!4323 = !DILocalVariable(name: "dir", scope: !4316, file: !328, line: 1610, type: !93)
!4324 = distinct !DIAssignID()
!4325 = !DILocation(line: 0, scope: !4316)
!4326 = distinct !DIAssignID()
!4327 = distinct !DIAssignID()
!4328 = !DILocation(line: 1606, column: 47, scope: !4316)
!4329 = !DILocation(line: 1606, column: 47, scope: !4316, atomGroup: 1, atomRank: 2)
!4330 = !DILocation(line: 1608, column: 5, scope: !4316)
!4331 = !DILocation(line: 1609, column: 5, scope: !4316)
!4332 = !DILocation(line: 1610, column: 5, scope: !4316)
!4333 = !DILocation(line: 1612, column: 5, scope: !4316)
!4334 = !DILocation(line: 1613, column: 9, scope: !4316)
!4335 = !DILocation(line: 1613, column: 11, scope: !4316, atomGroup: 2, atomRank: 1)
!4336 = distinct !DIAssignID()
!4337 = !DILocation(line: 1614, column: 60, scope: !4316)
!4338 = !DILocation(line: 1614, column: 56, scope: !4316)
!4339 = !DILocation(line: 1614, column: 43, scope: !4316, atomGroup: 3, atomRank: 3)
!4340 = !DILocation(line: 1615, column: 5, scope: !4316)
!4341 = !DILocation(line: 1616, column: 50, scope: !4316)
!4342 = !DILocation(line: 1616, column: 64, scope: !4316)
!4343 = !DILocation(line: 1616, column: 20, scope: !4316)
!4344 = !DILocation(line: 1616, column: 5, scope: !4316)
!4345 = !DILocation(line: 1617, column: 14, scope: !4316, atomGroup: 209, atomRank: 1)
!4346 = !DILocation(line: 1617, column: 5, scope: !4316, atomGroup: 210, atomRank: 1)
!4347 = !DILocation(line: 1618, column: 194, scope: !4348)
!4348 = distinct !DILexicalBlock(scope: !4316, file: !328, line: 1617, column: 20)
!4349 = !DILocation(line: 1618, column: 200, scope: !4348)
!4350 = !DILocation(line: 1618, column: 211, scope: !4348)
!4351 = !DILocation(line: 1618, column: 202, scope: !4348)
!4352 = !DILocation(line: 1618, column: 228, scope: !4348)
!4353 = !DILocation(line: 1618, column: 230, scope: !4348)
!4354 = !DILocation(line: 1618, column: 256, scope: !4348)
!4355 = !DILocation(line: 1618, column: 258, scope: !4348)
!4356 = !DILocation(line: 1619, column: 27, scope: !4348)
!4357 = !DILocation(line: 1619, column: 34, scope: !4348)
!4358 = !DILocation(line: 1619, column: 29, scope: !4348)
!4359 = !DILocation(line: 1618, column: 9, scope: !4348)
!4360 = !DILocation(line: 1620, column: 173, scope: !4348)
!4361 = !DILocation(line: 1620, column: 169, scope: !4348)
!4362 = !DILocation(line: 1620, column: 182, scope: !4348)
!4363 = !DILocation(line: 1620, column: 178, scope: !4348)
!4364 = !DILocation(line: 1620, column: 9, scope: !4348)
!4365 = !DILocation(line: 1621, column: 57, scope: !4348)
!4366 = !DILocation(line: 1621, column: 50, scope: !4348)
!4367 = !DILocation(line: 1621, column: 67, scope: !4348)
!4368 = !DILocation(line: 1621, column: 76, scope: !4348)
!4369 = !DILocation(line: 1621, column: 82, scope: !4348)
!4370 = !DILocation(line: 1621, column: 88, scope: !4348)
!4371 = !DILocation(line: 1621, column: 101, scope: !4348)
!4372 = !DILocation(line: 1621, column: 93, scope: !4348)
!4373 = !DILocation(line: 1621, column: 116, scope: !4348)
!4374 = !DILocation(line: 1621, column: 107, scope: !4348)
!4375 = !DILocation(line: 1621, column: 127, scope: !4348)
!4376 = !DILocation(line: 1621, column: 132, scope: !4348)
!4377 = !DILocation(line: 1621, column: 122, scope: !4348)
!4378 = !DILocation(line: 1621, column: 174, scope: !4348)
!4379 = !DILocation(line: 1621, column: 164, scope: !4348)
!4380 = !DILocation(line: 1621, column: 180, scope: !4348)
!4381 = !DILocation(line: 1621, column: 9, scope: !4348)
!4382 = !DILocation(line: 1622, column: 47, scope: !4348, atomGroup: 6, atomRank: 3)
!4383 = !DILocation(line: 1617, column: 14, scope: !4316, atomGroup: 4, atomRank: 1)
!4384 = !DILocation(line: 1617, column: 5, scope: !4316, atomGroup: 5, atomRank: 1)
!4385 = distinct !{!4385, !4386, !4387}
!4386 = !DILocation(line: 1617, column: 5, scope: !4316)
!4387 = !DILocation(line: 1623, column: 5, scope: !4316)
!4388 = !DILocation(line: 1624, column: 5, scope: !4316)
!4389 = !DILocation(line: 1625, column: 1, scope: !4316)
!4390 = !DILocation(line: 1625, column: 1, scope: !4316, atomGroup: 7, atomRank: 1)
!4391 = !DISubprogram(name: "EftGndDust_MoveNode", scope: !89, file: !89, line: 404, type: !4392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4392 = !DISubroutineType(types: !4393)
!4393 = !{!3512, !3264, !3264, !3512}

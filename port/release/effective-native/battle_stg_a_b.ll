; ModuleID = '/src/src/battle/stg_a_b.c'
source_filename = "/src/src/battle/stg_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.StgVec16 = type { float, float, float, float }
%struct.StgKey = type { float, float, float, i32, float, float, float, i32 }
%struct.StgObj = type { i32, i32, i32, [6 x i32], i32, i32, i32, i32, i32, i32, i32, %struct.Vec4 }
%struct.StgColZone = type { i32, i32, i32, i32, i32, i32, i32, i32, %struct.StgColVec, %struct.StgColVec }
%struct.StgColVec = type { float, float, float, float }
%struct.StgColRec = type { i32, i32, i32, i32 }
%struct.TdScar = type { float, float, float, float, float, float, float, float, float, i32, i32, i32 }
%struct.StgBreakInfo = type { %struct.Vec4, float, i32, i32, i32 }
%struct.StgPath = type { i32, i32, i32, i32 }
%struct.StgMefPoint = type { float, float, float, [36 x i8] }
%struct.StgObjDef = type { i32, i32, i32, i32, [16 x i8], %struct.Vec4, [16 x i8] }
%struct.StgEnv = type { i32, i32, float, i32 }
%struct.StgLight = type { %struct.Vec4, %struct.Vec4 }
%struct.StgVec = type { float, float, float, float }
%struct.StgPlace = type { %struct.Vec4, %struct.Vec4 }
%struct.StgRec18 = type { float, float, float, [12 x i8] }
%struct.StgBox = type { [3 x float], [3 x float] }
%struct.StgGroundHit = type { float, float, float, [36 x i8] }

@gBtlStage = external local_unnamed_addr global i32, align 4
@D_002EC2C0 = external global %struct.Vec4, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@gStgPaths = external local_unnamed_addr global i32, align 4
@gBtlStageFxRes = external local_unnamed_addr global i32, align 4
@gStgWaterY = external local_unnamed_addr global float, align 4
@gStgHasWater = external local_unnamed_addr global i32, align 4
@__const.BtlStage_ProbeGround.ext = private unnamed_addr constant %struct.StgVec16 { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00 }, align 16
@gStgLastLightVecA = external global %struct.Vec4, align 4
@gStgLastLightVecB = external global %struct.Vec4, align 4
@Port_StartPlace.kShrink = internal unnamed_addr constant [5 x float] [float 1.000000e+00, float 0x3FE9999980000000, float 0x3FE3333320000000, float 0x3FDCCCCCC0000000, float 0x3FD3333320000000], align 16, !dbg !0
@sPortStart = internal unnamed_addr global [16 x [2 x float]] zeroinitializer, align 16, !dbg !299
@.str = private unnamed_addr constant [36 x i8] c"start place: fighter / team / x / z\00", align 1, !dbg !290
@.str.1 = private unnamed_addr constant [59 x i8] c"start place: tries / distance of the two points / y / zone\00", align 1, !dbg !294

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPart_Animate(ptr noundef readonly captures(none) %0, float noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !368 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !382
    #dbg_assign(i1 poison, !376, !DIExpression(), !382, ptr %4, !DIExpression(), !383)
    #dbg_value(ptr %0, !373, !DIExpression(), !383)
    #dbg_value(float %1, !374, !DIExpression(), !383)
    #dbg_value(ptr %2, !375, !DIExpression(), !383)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !384
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !385
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !386
    #dbg_value(ptr addrspace(271) %6, !378, !DIExpression(), !383)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !387
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !388
    #dbg_value(ptr addrspace(271) %8, !379, !DIExpression(), !383)
    #dbg_value(float 1.000000e+00, !377, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !383)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !389
    #dbg_assign(float 1.000000e+00, !376, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !390, ptr %9, !DIExpression(), !383)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !391
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !391
  %12 = sitofp i32 %11 to float, !dbg !393
  %13 = fcmp ult float %1, %12, !dbg !394
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64
  %15 = load i32, ptr addrspace(271) %14, align 4
  br i1 %13, label %16, label %18, !dbg !395

16:                                               ; preds = %3
    #dbg_value(i32 1, !380, !DIExpression(), !383)
  %17 = icmp sgt i32 %15, 1, !dbg !396
  br i1 %17, label %46, label %178, !dbg !398

18:                                               ; preds = %3
  %19 = getelementptr %struct.StgKey, ptr addrspace(271) %8, i32 %15, !dbg !399
  %20 = getelementptr i8, ptr addrspace(271) %19, i32 -32, !dbg !399
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !401
  store float %21, ptr %4, align 4, !dbg !402, !DIAssignID !403
    #dbg_assign(float %21, !376, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !403, ptr %4, !DIExpression(), !383)
  %22 = getelementptr i8, ptr addrspace(271) %19, i32 -28, !dbg !404
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !405
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !406
  store float %23, ptr %24, align 4, !dbg !407, !DIAssignID !408
    #dbg_assign(float %23, !376, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !408, ptr %24, !DIExpression(), !383)
  %25 = getelementptr i8, ptr addrspace(271) %19, i32 -24, !dbg !409
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !410
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !411
  store float %26, ptr %27, align 4, !dbg !412, !DIAssignID !413
    #dbg_assign(float %26, !376, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !413, ptr %27, !DIExpression(), !383)
  store float 1.000000e+00, ptr %9, align 4, !dbg !414, !DIAssignID !415
    #dbg_assign(float 1.000000e+00, !376, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !415, ptr %9, !DIExpression(), !383)
  %28 = getelementptr i8, ptr addrspace(271) %19, i32 -16, !dbg !416
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !416
  %30 = fmul float %29, 0x400921FB40000000, !dbg !417
  %31 = fdiv float %30, 1.800000e+02, !dbg !418
  %32 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %31) #18, !dbg !419
    #dbg_value(float %32, !377, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !383)
  %33 = getelementptr i8, ptr addrspace(271) %19, i32 -12, !dbg !420
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !420
  %35 = fmul float %34, 0x400921FB40000000, !dbg !421
  %36 = fdiv float %35, 1.800000e+02, !dbg !422
  %37 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %36) #18, !dbg !423
    #dbg_value(float %37, !377, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !383)
  %38 = getelementptr i8, ptr addrspace(271) %19, i32 -8, !dbg !424
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !424
  %40 = fmul float %39, 0x400921FB40000000, !dbg !425
  %41 = fdiv float %40, 1.800000e+02, !dbg !426
  %42 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %41) #18, !dbg !427
    #dbg_value(float %42, !377, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !383)
    #dbg_value(float 1.000000e+00, !377, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !383)
  br label %171, !dbg !428

43:                                               ; preds = %146
  %44 = add nuw nsw i32 %47, 1, !dbg !429
    #dbg_value(i32 %44, !380, !DIExpression(), !383)
  %45 = icmp eq i32 %44, %15, !dbg !430
  br i1 %45, label %178, label %46, !dbg !431, !llvm.loop !432

46:                                               ; preds = %16, %43
  %47 = phi i32 [ %44, %43 ], [ 1, %16 ]
    #dbg_value(i32 %47, !380, !DIExpression(), !383)
  %48 = getelementptr %struct.StgKey, ptr addrspace(271) %8, i32 %47, !dbg !435
  %49 = getelementptr i8, ptr addrspace(271) %48, i32 -20, !dbg !438
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !438
  %51 = sitofp i32 %50 to float, !dbg !439
  %52 = fcmp oeq float %1, %51, !dbg !440
  br i1 %52, label %53, label %77, !dbg !441

53:                                               ; preds = %46
  %54 = getelementptr i8, ptr addrspace(271) %48, i32 -32
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !442
  store float %55, ptr %4, align 4, !dbg !444, !DIAssignID !445
    #dbg_assign(float %55, !376, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !445, ptr %4, !DIExpression(), !383)
  %56 = getelementptr i8, ptr addrspace(271) %48, i32 -28, !dbg !446
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !447
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !448
  store float %57, ptr %58, align 4, !dbg !449, !DIAssignID !450
    #dbg_assign(float %57, !376, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !450, ptr %58, !DIExpression(), !383)
  %59 = getelementptr i8, ptr addrspace(271) %48, i32 -24, !dbg !451
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !452
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !453
  store float %60, ptr %61, align 4, !dbg !454, !DIAssignID !455
    #dbg_assign(float %60, !376, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !455, ptr %61, !DIExpression(), !383)
  store float 1.000000e+00, ptr %9, align 4, !dbg !456, !DIAssignID !457
    #dbg_assign(float 1.000000e+00, !376, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !457, ptr %9, !DIExpression(), !383)
  %62 = getelementptr i8, ptr addrspace(271) %48, i32 -16, !dbg !458
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !458
  %64 = fmul float %63, 0x400921FB40000000, !dbg !459
  %65 = fdiv float %64, 1.800000e+02, !dbg !460
  %66 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %65) #18, !dbg !461
    #dbg_value(float %66, !377, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !383)
  %67 = getelementptr i8, ptr addrspace(271) %48, i32 -12, !dbg !462
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !462
  %69 = fmul float %68, 0x400921FB40000000, !dbg !463
  %70 = fdiv float %69, 1.800000e+02, !dbg !464
  %71 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %70) #18, !dbg !465
    #dbg_value(float %71, !377, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !383)
  %72 = getelementptr i8, ptr addrspace(271) %48, i32 -8, !dbg !466
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !466
  %74 = fmul float %73, 0x400921FB40000000, !dbg !467
  %75 = fdiv float %74, 1.800000e+02, !dbg !468
  %76 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %75) #18, !dbg !469
    #dbg_value(float %76, !377, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !383)
    #dbg_value(float 1.000000e+00, !377, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !383)
  br label %171, !dbg !470

77:                                               ; preds = %46
  %78 = fcmp ogt float %1, %51, !dbg !471
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 12
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !473
  %81 = sitofp i32 %80 to float, !dbg !473
  %82 = fcmp olt float %1, %81
  %83 = select i1 %78, i1 %82, i1 false, !dbg !474
  br i1 %83, label %84, label %146, !dbg !474

84:                                               ; preds = %77
  %85 = getelementptr i8, ptr addrspace(271) %48, i32 -32
  %86 = fsub float %1, %51, !dbg !475
  %87 = fsub float %81, %51, !dbg !477
  %88 = fdiv float %86, %87, !dbg !478
    #dbg_value(float %88, !381, !DIExpression(), !383)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 16, !dbg !479
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !479
  %91 = fadd float %90, 3.600000e+03, !dbg !480
  %92 = getelementptr i8, ptr addrspace(271) %48, i32 -16, !dbg !481
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !481
  %94 = fadd float %93, 3.600000e+03, !dbg !482
  %95 = fsub float %91, %94, !dbg !483
  %96 = fmul float %88, %95, !dbg !484
  %97 = fadd float %93, %96, !dbg !485
  %98 = fmul float %97, 0x400921FB40000000, !dbg !486
  %99 = fdiv float %98, 1.800000e+02, !dbg !487
  %100 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %99) #18, !dbg !488
    #dbg_value(float %100, !377, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !383)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !489
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !489
  %103 = fadd float %102, 3.600000e+03, !dbg !490
  %104 = getelementptr i8, ptr addrspace(271) %48, i32 -12, !dbg !491
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !491
  %106 = fadd float %105, 3.600000e+03, !dbg !492
  %107 = fsub float %103, %106, !dbg !493
  %108 = fmul float %88, %107, !dbg !494
  %109 = fadd float %105, %108, !dbg !495
  %110 = fmul float %109, 0x400921FB40000000, !dbg !496
  %111 = fdiv float %110, 1.800000e+02, !dbg !497
  %112 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %111) #18, !dbg !498
    #dbg_value(float %112, !377, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !383)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 24, !dbg !499
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !499
  %115 = fadd float %114, 3.600000e+03, !dbg !500
  %116 = getelementptr i8, ptr addrspace(271) %48, i32 -8, !dbg !501
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !501
  %118 = fadd float %117, 3.600000e+03, !dbg !502
  %119 = fsub float %115, %118, !dbg !503
  %120 = fmul float %88, %119, !dbg !504
  %121 = fadd float %117, %120, !dbg !505
  %122 = fmul float %121, 0x400921FB40000000, !dbg !506
  %123 = fdiv float %122, 1.800000e+02, !dbg !507
  %124 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %123) #18, !dbg !508
    #dbg_value(float %124, !377, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !383)
    #dbg_value(float 1.000000e+00, !377, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !383)
  %125 = load float, ptr addrspace(271) %48, align 4, !dbg !509
  %126 = load float, ptr addrspace(271) %85, align 4, !dbg !510
  %127 = fsub float %125, %126, !dbg !511
  %128 = fmul float %88, %127, !dbg !512
  %129 = fadd float %126, %128, !dbg !513
  store float %129, ptr %4, align 4, !dbg !514, !DIAssignID !515
    #dbg_assign(float %129, !376, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !515, ptr %4, !DIExpression(), !383)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !516
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !516
  %132 = getelementptr i8, ptr addrspace(271) %48, i32 -28, !dbg !517
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !517
  %134 = fsub float %131, %133, !dbg !518
  %135 = fmul float %88, %134, !dbg !519
  %136 = fadd float %133, %135, !dbg !520
  %137 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !521
  store float %136, ptr %137, align 4, !dbg !522, !DIAssignID !523
    #dbg_assign(float %136, !376, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !523, ptr %137, !DIExpression(), !383)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !524
  %139 = load float, ptr addrspace(271) %138, align 4, !dbg !524
  %140 = getelementptr i8, ptr addrspace(271) %48, i32 -24, !dbg !525
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !525
  %142 = fsub float %139, %141, !dbg !526
  %143 = fmul float %88, %142, !dbg !527
  %144 = fadd float %141, %143, !dbg !528
  %145 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !529
  store float %144, ptr %145, align 4, !dbg !530, !DIAssignID !531
    #dbg_assign(float %144, !376, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !531, ptr %145, !DIExpression(), !383)
  store float 1.000000e+00, ptr %9, align 4, !dbg !532, !DIAssignID !533
    #dbg_assign(float 1.000000e+00, !376, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !533, ptr %9, !DIExpression(), !383)
  br label %171, !dbg !534

146:                                              ; preds = %77
  %147 = fcmp oeq float %1, %81, !dbg !535
    #dbg_value(i32 %47, !380, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !383)
  br i1 %147, label %148, label %43, !dbg !537

148:                                              ; preds = %146
  %149 = load float, ptr addrspace(271) %48, align 4, !dbg !538
  store float %149, ptr %4, align 4, !dbg !540, !DIAssignID !541
    #dbg_assign(float %149, !376, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !541, ptr %4, !DIExpression(), !383)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !542
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !543
  %152 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !544
  store float %151, ptr %152, align 4, !dbg !545, !DIAssignID !546
    #dbg_assign(float %151, !376, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !546, ptr %152, !DIExpression(), !383)
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !547
  %154 = load float, ptr addrspace(271) %153, align 4, !dbg !548
  %155 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !549
  store float %154, ptr %155, align 4, !dbg !550, !DIAssignID !551
    #dbg_assign(float %154, !376, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !551, ptr %155, !DIExpression(), !383)
  store float 1.000000e+00, ptr %9, align 4, !dbg !552, !DIAssignID !553
    #dbg_assign(float 1.000000e+00, !376, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !553, ptr %9, !DIExpression(), !383)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 16, !dbg !554
  %157 = load float, ptr addrspace(271) %156, align 4, !dbg !554
  %158 = fmul float %157, 0x400921FB40000000, !dbg !555
  %159 = fdiv float %158, 1.800000e+02, !dbg !556
  %160 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %159) #18, !dbg !557
    #dbg_value(float %160, !377, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !383)
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !558
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !558
  %163 = fmul float %162, 0x400921FB40000000, !dbg !559
  %164 = fdiv float %163, 1.800000e+02, !dbg !560
  %165 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %164) #18, !dbg !561
    #dbg_value(float %165, !377, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !383)
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 24, !dbg !562
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !562
  %168 = fmul float %167, 0x400921FB40000000, !dbg !563
  %169 = fdiv float %168, 1.800000e+02, !dbg !564
  %170 = tail call float @Stg_WrapRange(float noundef 0xC00921FB40000000, float noundef 0x400921FB40000000, float noundef %169) #18, !dbg !565
    #dbg_value(float %170, !377, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !383)
    #dbg_value(float 1.000000e+00, !377, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !383)
  br label %171, !dbg !566

171:                                              ; preds = %18, %53, %84, %148
  %172 = phi float [ %160, %148 ], [ %100, %84 ], [ %66, %53 ], [ %32, %18 ]
  %173 = phi float [ %165, %148 ], [ %112, %84 ], [ %71, %53 ], [ %37, %18 ]
  %174 = phi float [ %170, %148 ], [ %124, %84 ], [ %76, %53 ], [ %42, %18 ]
  tail call void @Vu0Cur_LoadIdentity() #19, !dbg !383
  tail call void @StgVu_RotateX(float noundef %172) #19, !dbg !383
  tail call void @StgVu_RotateY(float noundef %173) #19, !dbg !383
  tail call void @StgVu_RotateZ(float noundef %174) #19, !dbg !383
  call void @Vu0Cur_Translate(ptr noundef nonnull %4) #19, !dbg !383
  %175 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !383
  call void @Vu0Cur_StoreMtx(ptr noundef %175) #19, !dbg !383
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !383
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !383
  call void @Vec4_Copy(ptr noundef %2, ptr noundef %177) #19, !dbg !383
  br label %178, !dbg !567

178:                                              ; preds = %43, %171, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !567
  ret void, !dbg !568
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat nosync nounwind willreturn memory(none)
declare !dbg !569 dso_local float @Stg_WrapRange(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !572 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !575 dso_local void @StgVu_RotateX(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !578 dso_local void @StgVu_RotateY(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !579 dso_local void @StgVu_RotateZ(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !580 dso_local void @Vu0Cur_Translate(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !583 dso_local void @Vu0Cur_StoreMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !587 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 -1, 3) i32 @StgObj_GetDust(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #4 !dbg !590 {
    #dbg_value(ptr %0, !596, !DIExpression(), !600)
    #dbg_value(ptr %1, !597, !DIExpression(), !600)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !601
  %4 = load i32, ptr %3, align 4, !dbg !602
    #dbg_value(i32 %4, !598, !DIExpression(), !600)
    #dbg_value(i32 %4, !599, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !600)
  %5 = and i32 %4, 7, !dbg !603
    #dbg_value(i32 %5, !598, !DIExpression(), !600)
  %6 = icmp eq i32 %5, 0, !dbg !604
  br i1 %6, label %20, label %7, !dbg !606

7:                                                ; preds = %2
  %8 = and i32 %4, 512, !dbg !607
    #dbg_value(i32 %8, !599, !DIExpression(), !600)
  %9 = icmp eq i32 %8, 0, !dbg !608
  %10 = select i1 %9, float 1.000000e+00, float 0x3FE6666660000000
  store float %10, ptr %1, align 4, !dbg !610
  %11 = load i32, ptr %3, align 4, !dbg !611
  %12 = and i32 %11, 1, !dbg !613
  %13 = icmp eq i32 %12, 0, !dbg !614
  br i1 %13, label %14, label %20, !dbg !615

14:                                               ; preds = %7
  %15 = and i32 %11, 2, !dbg !616
  %16 = icmp eq i32 %15, 0, !dbg !618
  br i1 %16, label %17, label %20, !dbg !619

17:                                               ; preds = %14
  %18 = lshr exact i32 %11, 1, !dbg !620
  %19 = and i32 %18, 2, !dbg !620
  br label %20, !dbg !620

20:                                               ; preds = %17, %14, %7, %2
  %21 = phi i32 [ 1, %14 ], [ -1, %2 ], [ 0, %7 ], [ %19, %17 ], !dbg !600
  ret i32 %21, !dbg !621
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 3) i32 @StgObj_GetMaterial(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !622 {
    #dbg_value(ptr %0, !626, !DIExpression(), !627)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !628
  %3 = load i32, ptr %2, align 4, !dbg !628
  %4 = and i32 %3, 1, !dbg !630
  %5 = icmp eq i32 %4, 0, !dbg !631
  br i1 %5, label %6, label %12, !dbg !632

6:                                                ; preds = %1
  %7 = and i32 %3, 2, !dbg !633
  %8 = icmp eq i32 %7, 0, !dbg !635
  br i1 %8, label %9, label %12, !dbg !636

9:                                                ; preds = %6
  %10 = lshr exact i32 %3, 1, !dbg !637
  %11 = and i32 %10, 2, !dbg !637
  br label %12, !dbg !637

12:                                               ; preds = %9, %6, %1
  %13 = phi i32 [ 1, %6 ], [ 0, %1 ], [ %11, %9 ], !dbg !638
  ret i32 %13, !dbg !639
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlStage_CountItemHolders() local_unnamed_addr #6 !dbg !640 {
    #dbg_value(i32 0, !645, !DIExpression(), !646)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !647
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !649
  br i1 %2, label %66, label %3, !dbg !650

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 72, !dbg !651
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !651
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !652
  br i1 %6, label %66, label %7, !dbg !653

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 68
  %9 = load i32, ptr addrspace(271) %8, align 4
    #dbg_value(i32 0, !645, !DIExpression(), !646)
    #dbg_value(i32 0, !644, !DIExpression(), !646)
  %10 = icmp eq i32 %9, 0, !dbg !654
  br i1 %10, label %66, label %11, !dbg !656

11:                                               ; preds = %7
  %12 = and i32 %9, 3, !dbg !657
  %13 = icmp ult i32 %9, 4, !dbg !657
  br i1 %13, label %49, label %14, !dbg !657

14:                                               ; preds = %11
  %15 = and i32 %9, -4, !dbg !657
  br label %16, !dbg !657

16:                                               ; preds = %16, %14
  %17 = phi i32 [ 0, %14 ], [ %43, %16 ]
  %18 = phi i32 [ 0, %14 ], [ %44, %16 ]
  %19 = phi i32 [ 0, %14 ], [ %45, %16 ]
    #dbg_value(i32 %17, !645, !DIExpression(), !646)
    #dbg_value(i32 %18, !644, !DIExpression(), !646)
  %20 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %5, i32 %18, !dbg !658
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 52, !dbg !661
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !661
  %23 = lshr i32 %22, 29, !dbg !662
  %24 = and i32 %23, 1, !dbg !662
  %25 = add nuw nsw i32 %24, %17, !dbg !662
    #dbg_value(i32 %25, !645, !DIExpression(), !646)
    #dbg_value(i32 %18, !644, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !646)
  %26 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %5, i32 %18, !dbg !658
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 132, !dbg !661
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !661
  %29 = lshr i32 %28, 29, !dbg !663
  %30 = and i32 %29, 1, !dbg !663
  %31 = add nuw nsw i32 %30, %25, !dbg !663
    #dbg_value(i32 %31, !645, !DIExpression(), !646)
    #dbg_value(i32 %18, !644, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !646)
  %32 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %5, i32 %18, !dbg !658
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 212, !dbg !661
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !661
  %35 = lshr i32 %34, 29, !dbg !664
  %36 = and i32 %35, 1, !dbg !664
  %37 = add nuw nsw i32 %36, %31, !dbg !664
    #dbg_value(i32 %37, !645, !DIExpression(), !646)
    #dbg_value(i32 %18, !644, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !646)
  %38 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %5, i32 %18, !dbg !658
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 292, !dbg !661
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !661
  %41 = lshr i32 %40, 29, !dbg !665
  %42 = and i32 %41, 1, !dbg !665
  %43 = add nuw nsw i32 %42, %37, !dbg !665
    #dbg_value(i32 %43, !645, !DIExpression(), !646)
  %44 = add nuw nsw i32 %18, 4, !dbg !666
    #dbg_value(i32 %44, !644, !DIExpression(), !646)
  %45 = add i32 %19, 4, !dbg !667
  %46 = icmp eq i32 %45, %15, !dbg !667
  br i1 %46, label %47, label %16, !dbg !667, !llvm.loop !668

47:                                               ; preds = %16
  %48 = icmp eq i32 %12, 0, !dbg !657
  br i1 %48, label %66, label %49, !dbg !657

49:                                               ; preds = %47, %11
  %50 = phi i32 [ 0, %11 ], [ %43, %47 ]
  %51 = phi i32 [ 0, %11 ], [ %44, %47 ]
  %52 = icmp ne i32 %12, 0, !dbg !670
  tail call void @llvm.assume(i1 %52), !dbg !670
  br label %53, !dbg !670

53:                                               ; preds = %53, %49
  %54 = phi i32 [ %62, %53 ], [ %50, %49 ]
  %55 = phi i32 [ %63, %53 ], [ %51, %49 ]
  %56 = phi i32 [ %64, %53 ], [ 0, %49 ]
    #dbg_value(i32 %54, !645, !DIExpression(), !646)
    #dbg_value(i32 %55, !644, !DIExpression(), !646)
  %57 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %5, i32 %55, !dbg !658
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 52, !dbg !661
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !661
  %60 = lshr i32 %59, 29, !dbg !671
  %61 = and i32 %60, 1, !dbg !671
  %62 = add nuw nsw i32 %61, %54, !dbg !671
    #dbg_value(i32 %62, !645, !DIExpression(), !646)
  %63 = add nuw nsw i32 %55, 1, !dbg !672
    #dbg_value(i32 %63, !644, !DIExpression(), !646)
  %64 = add i32 %56, 1, !dbg !673
  %65 = icmp eq i32 %64, %12, !dbg !673
  br i1 %65, label %66, label %53, !dbg !673, !llvm.loop !674

66:                                               ; preds = %47, %53, %7, %0, %3
  %67 = phi i32 [ -1, %0 ], [ -1, %3 ], [ 0, %7 ], [ %43, %47 ], [ %62, %53 ], !dbg !646
  ret i32 %67, !dbg !676
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgObj_GetItemPos(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !677 {
    #dbg_value(ptr %0, !681, !DIExpression(), !684)
    #dbg_value(ptr %1, !682, !DIExpression(), !684)
    #dbg_value(i32 %2, !683, !DIExpression(), !684)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !685
  %5 = load i32, ptr %4, align 4, !dbg !685
  %6 = and i32 %5, 536870912, !dbg !687
  %7 = icmp eq i32 %6, 0, !dbg !688
  br i1 %7, label %16, label %8, !dbg !689

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !690
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !691
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !691
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !692
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !692
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !693
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !694
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %15) #19, !dbg !695
  br label %16, !dbg !696

16:                                               ; preds = %3, %8
  %17 = phi i32 [ 1, %8 ], [ 0, %3 ], !dbg !684
  ret i32 %17, !dbg !697
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_BreakObj(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !698 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !732
    #dbg_assign(i1 poison, !714, !DIExpression(), !732, ptr %4, !DIExpression(), !733)
    #dbg_value(i32 %0, !711, !DIExpression(), !733)
    #dbg_value(ptr %1, !712, !DIExpression(), !733)
    #dbg_value(ptr %2, !713, !DIExpression(), !733)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !734
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !735
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !736
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !737
    #dbg_value(ptr addrspace(271) %7, !715, !DIExpression(), !733)
  %8 = mul nsw i32 %0, 80, !dbg !738
  %9 = ptrtoint ptr addrspace(271) %7 to i32, !dbg !739
  %10 = add nsw i32 %8, %9, !dbg !740
  %11 = inttoptr i32 %10 to ptr addrspace(271), !dbg !741
    #dbg_value(ptr addrspace(271) %11, !716, !DIExpression(), !733)
    #dbg_value(ptr addrspace(271) null, !717, !DIExpression(), !733)
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !742
  %13 = and i32 %12, 1, !dbg !744
  %14 = icmp eq i32 %13, 0, !dbg !745
  br i1 %14, label %15, label %142, !dbg !746

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !747
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !748
    #dbg_value(ptr addrspace(271) %17, !718, !DIExpression(), !733)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !749
  br i1 %18, label %23, label %19, !dbg !751

19:                                               ; preds = %15
    #dbg_value(ptr addrspace(271) %17, !719, !DIExpression(), !733)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2, !dbg !752
  %21 = load i16, ptr addrspace(271) %20, align 2, !dbg !754
  %22 = and i16 %21, -2, !dbg !755
  store i16 %22, ptr addrspace(271) %20, align 2, !dbg !756
    #dbg_value(ptr addrspace(271) %17, !717, !DIExpression(), !733)
  br label %23, !dbg !757

23:                                               ; preds = %19, %15
    #dbg_value(ptr addrspace(271) %17, !717, !DIExpression(), !733)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !758
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !759
    #dbg_value(ptr addrspace(271) %25, !718, !DIExpression(), !733)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !760
  br i1 %26, label %31, label %27, !dbg !762

27:                                               ; preds = %23
    #dbg_value(ptr addrspace(271) %25, !719, !DIExpression(), !733)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 2, !dbg !763
  %29 = load i16, ptr addrspace(271) %28, align 2, !dbg !765
  %30 = and i16 %29, -2, !dbg !766
  store i16 %30, ptr addrspace(271) %28, align 2, !dbg !767
  br label %31, !dbg !768

31:                                               ; preds = %27, %23
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !769
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !770
    #dbg_value(ptr addrspace(271) %33, !718, !DIExpression(), !733)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !771
  br i1 %34, label %39, label %35, !dbg !773

35:                                               ; preds = %31
    #dbg_value(ptr addrspace(271) %33, !719, !DIExpression(), !733)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2, !dbg !774
  %37 = load i16, ptr addrspace(271) %36, align 2, !dbg !776
  %38 = and i16 %37, -2, !dbg !777
  store i16 %38, ptr addrspace(271) %36, align 2, !dbg !778
  br label %39, !dbg !779

39:                                               ; preds = %35, %31
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !780
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !781
    #dbg_value(ptr addrspace(271) %41, !718, !DIExpression(), !733)
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !782
  br i1 %42, label %47, label %43, !dbg !784

43:                                               ; preds = %39
    #dbg_value(ptr addrspace(271) %41, !719, !DIExpression(), !733)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 2, !dbg !785
  %45 = load i16, ptr addrspace(271) %44, align 2, !dbg !787
  %46 = or i16 %45, 1, !dbg !788
  store i16 %46, ptr addrspace(271) %44, align 2, !dbg !789
  br label %47, !dbg !790

47:                                               ; preds = %43, %39
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !791
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !792
    #dbg_value(ptr addrspace(271) %49, !718, !DIExpression(), !733)
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !793
  br i1 %50, label %55, label %51, !dbg !795

51:                                               ; preds = %47
    #dbg_value(ptr addrspace(271) %49, !719, !DIExpression(), !733)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 2, !dbg !796
  %53 = load i16, ptr addrspace(271) %52, align 2, !dbg !798
  %54 = or i16 %53, 1, !dbg !799
  store i16 %54, ptr addrspace(271) %52, align 2, !dbg !800
  br label %55, !dbg !801

55:                                               ; preds = %51, %47
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !802
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !803
    #dbg_value(ptr addrspace(271) %57, !718, !DIExpression(), !733)
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !804
  br i1 %58, label %63, label %59, !dbg !806

59:                                               ; preds = %55
    #dbg_value(ptr addrspace(271) %57, !719, !DIExpression(), !733)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 2, !dbg !807
  %61 = load i16, ptr addrspace(271) %60, align 2, !dbg !809
  %62 = or i16 %61, 1, !dbg !810
  store i16 %62, ptr addrspace(271) %60, align 2, !dbg !811
  br label %63, !dbg !812

63:                                               ; preds = %59, %55
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !813
  store i32 0, ptr addrspace(271) %64, align 4, !dbg !814
  store i32 3, ptr addrspace(271) %11, align 4, !dbg !815
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !816
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !817
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !818
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !819
  tail call void @Vec4_Copy(ptr noundef %67, ptr noundef %1) #19, !dbg !820
  br i1 %18, label %121, label %68, !dbg !821

68:                                               ; preds = %63
    #dbg_value(i32 0, !721, !DIExpression(), !822)
    #dbg_value(float 0.000000e+00, !724, !DIExpression(), !822)
    #dbg_value(float 0.000000e+00, !725, !DIExpression(), !822)
    #dbg_value(float 0.000000e+00, !726, !DIExpression(), !822)
    #dbg_value(float 0.000000e+00, !727, !DIExpression(), !822)
    #dbg_value(float 1.000000e+02, !728, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !823
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !823
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !824
  %72 = load i32, ptr %71, align 4, !dbg !825
  %73 = or i32 %72, %70, !dbg !826
  store i32 %73, ptr %71, align 4, !dbg !827
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !828
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !829
  %76 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !830
  store float %75, ptr %76, align 4, !dbg !831
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !832
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !832
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !833
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !833
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !834
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !834
  tail call void @Vec4_Set(ptr noundef %2, float noundef %78, float noundef %80, float noundef %82, float noundef 1.000000e+00) #19, !dbg !835
  %83 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !836
  %84 = load i32, ptr %83, align 4, !dbg !837
  %85 = add nsw i32 %84, 1, !dbg !838
  store i32 %85, ptr %83, align 4, !dbg !839
  %86 = load i32, ptr addrspace(271) %69, align 4, !dbg !840
  %87 = and i32 %86, 112, !dbg !842
  %88 = icmp eq i32 %87, 0, !dbg !843
  br i1 %88, label %121, label %89, !dbg !844

89:                                               ; preds = %68
  %90 = load float, ptr addrspace(271) %77, align 4, !dbg !845
  %91 = load float, ptr addrspace(271) %79, align 4, !dbg !847
  %92 = load float, ptr addrspace(271) %81, align 4, !dbg !848
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %90, float noundef %91, float noundef %92, float noundef 1.000000e+00) #19, !dbg !849
  %93 = load float, ptr addrspace(271) %74, align 4, !dbg !850
    #dbg_value(float %93, !731, !DIExpression(), !822)
  %94 = load i32, ptr addrspace(271) %69, align 4, !dbg !851
  %95 = and i32 %94, 64, !dbg !853
  %96 = icmp eq i32 %95, 0, !dbg !854
  br i1 %96, label %98, label %97, !dbg !855

97:                                               ; preds = %89
    #dbg_value(float 3.000000e+00, !725, !DIExpression(), !822)
    #dbg_value(float 1.000000e+00, !727, !DIExpression(), !822)
    #dbg_value(float 0x3FE6666660000000, !724, !DIExpression(), !822)
    #dbg_value(i32 1, !721, !DIExpression(), !822)
    #dbg_value(float 0x3FD3333320000000, !726, !DIExpression(), !822)
    #dbg_value(float 3.000000e+02, !728, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
  br label %98, !dbg !856

98:                                               ; preds = %97, %89
  %99 = phi float [ 0x3FE6666660000000, %97 ], [ 0.000000e+00, %89 ], !dbg !822
  %100 = phi float [ 3.000000e+00, %97 ], [ 0.000000e+00, %89 ], !dbg !822
  %101 = phi float [ 0x3FD3333320000000, %97 ], [ 0.000000e+00, %89 ], !dbg !822
  %102 = phi float [ 1.000000e+00, %97 ], [ 0.000000e+00, %89 ], !dbg !822
  %103 = phi float [ 3.000000e+02, %97 ], [ 1.000000e+02, %89 ], !dbg !822
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
    #dbg_value(float %103, !728, !DIExpression(), !822)
    #dbg_value(float %102, !727, !DIExpression(), !822)
    #dbg_value(float %101, !726, !DIExpression(), !822)
    #dbg_value(float %100, !725, !DIExpression(), !822)
    #dbg_value(float %99, !724, !DIExpression(), !822)
    #dbg_value(i32 poison, !721, !DIExpression(), !822)
  %104 = and i32 %94, 32, !dbg !858
  %105 = icmp eq i32 %104, 0, !dbg !860
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
  %106 = and i32 %94, 16, !dbg !861
  %107 = icmp eq i32 %106, 0, !dbg !863
  br i1 %105, label %108, label %109, !dbg !864

108:                                              ; preds = %98
    #dbg_value(float %103, !728, !DIExpression(), !822)
    #dbg_value(float %102, !727, !DIExpression(), !822)
    #dbg_value(float %101, !726, !DIExpression(), !822)
    #dbg_value(float %100, !725, !DIExpression(), !822)
    #dbg_value(float %99, !724, !DIExpression(), !822)
    #dbg_value(i32 poison, !721, !DIExpression(), !822)
  br i1 %107, label %111, label %112, !dbg !865

109:                                              ; preds = %98
    #dbg_value(float 1.000000e+02, !728, !DIExpression(), !822)
    #dbg_value(float 0x3FE9999980000000, !727, !DIExpression(), !822)
    #dbg_value(float 0x3FC9999980000000, !726, !DIExpression(), !822)
    #dbg_value(float 2.000000e+00, !725, !DIExpression(), !822)
    #dbg_value(float 5.000000e-01, !724, !DIExpression(), !822)
    #dbg_value(i32 1, !721, !DIExpression(), !822)
  br i1 %107, label %110, label %112, !dbg !866

110:                                              ; preds = %109
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
    #dbg_value(float 1.000000e+02, !728, !DIExpression(), !822)
    #dbg_value(float 0x3FE9999980000000, !727, !DIExpression(), !822)
    #dbg_value(float 0x3FC9999980000000, !726, !DIExpression(), !822)
    #dbg_value(float 2.000000e+00, !725, !DIExpression(), !822)
    #dbg_value(float 5.000000e-01, !724, !DIExpression(), !822)
    #dbg_value(i32 1, !721, !DIExpression(), !822)
  br label %112, !dbg !867

111:                                              ; preds = %108
    #dbg_value(float 1.000000e+03, !730, !DIExpression(), !822)
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !822)
    #dbg_value(float %103, !728, !DIExpression(), !822)
    #dbg_value(float %102, !727, !DIExpression(), !822)
    #dbg_value(float %101, !726, !DIExpression(), !822)
    #dbg_value(float %100, !725, !DIExpression(), !822)
    #dbg_value(float %99, !724, !DIExpression(), !822)
    #dbg_value(i32 poison, !721, !DIExpression(), !822)
  br i1 %96, label %121, label %112, !dbg !869

112:                                              ; preds = %110, %109, %108, %111
  %113 = phi float [ %103, %111 ], [ 1.000000e+02, %108 ], [ 1.000000e+02, %109 ], [ 1.000000e+02, %110 ]
  %114 = phi float [ %102, %111 ], [ 5.000000e-01, %108 ], [ 5.000000e-01, %109 ], [ 0x3FE9999980000000, %110 ]
  %115 = phi float [ %101, %111 ], [ 0x3FB9999980000000, %108 ], [ 0x3FB9999980000000, %109 ], [ 0x3FC9999980000000, %110 ]
  %116 = phi float [ %100, %111 ], [ 1.000000e+00, %108 ], [ 1.000000e+00, %109 ], [ 2.000000e+00, %110 ]
  %117 = phi float [ %99, %111 ], [ 0x3FD3333320000000, %108 ], [ 0x3FD3333320000000, %109 ], [ 5.000000e-01, %110 ]
  %118 = fadd float %93, %113, !dbg !870
    #dbg_value(float %118, !728, !DIExpression(), !822)
  %119 = fadd float %93, 1.500000e+03, !dbg !872
    #dbg_value(float %119, !729, !DIExpression(), !822)
  %120 = fadd float %93, 1.000000e+03, !dbg !873
    #dbg_value(float %120, !730, !DIExpression(), !822)
  call void @BtlCharApi_ShakeCamsNear(ptr noundef nonnull %4, float noundef %118, float noundef %119, float noundef %116, float noundef %117) #19, !dbg !874
  call void @BtlCharApi_RumbleNear(ptr noundef nonnull %4, float noundef %118, float noundef %120, float noundef %114, float noundef %115) #19, !dbg !875
  br label %121, !dbg !876

121:                                              ; preds = %68, %112, %111, %63
    #dbg_value(i32 0, !720, !DIExpression(), !733)
  %122 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !877
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 68, !dbg !879
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !879
  %125 = icmp eq i32 %124, 0, !dbg !880
  br i1 %125, label %142, label %126, !dbg !881

126:                                              ; preds = %121, %136
  %127 = phi ptr addrspace(271) [ %137, %136 ], [ %122, %121 ]
  %128 = phi i32 [ %138, %136 ], [ 0, %121 ]
    #dbg_value(i32 %128, !720, !DIExpression(), !733)
  %129 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %7, i32 %128, !dbg !882
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 56, !dbg !885
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !885
  %132 = icmp eq i32 %131, %0, !dbg !886
  br i1 %132, label %133, label %136, !dbg !887

133:                                              ; preds = %126
  %134 = call i32 @BtlStage_BreakObj(i32 noundef %128, ptr noundef %1, ptr noundef %2) #20, !dbg !888
  %135 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !877
  br label %136, !dbg !890

136:                                              ; preds = %126, %133
  %137 = phi ptr addrspace(271) [ %127, %126 ], [ %135, %133 ], !dbg !877
  %138 = add nuw i32 %128, 1, !dbg !891
    #dbg_value(i32 %138, !720, !DIExpression(), !733)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 68, !dbg !879
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !879
  %141 = icmp ult i32 %138, %140, !dbg !892
  br i1 %141, label %126, label %142, !dbg !893, !llvm.loop !894

142:                                              ; preds = %136, %121, %3
  %143 = phi i32 [ 0, %3 ], [ 1, %121 ], [ 1, %136 ], !dbg !733
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !897
  ret i32 %143, !dbg !898
}

; Function Attrs: noimplicitfloat
declare !dbg !899 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !902 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !903 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TerrainApplyStructures(ptr noundef %0) local_unnamed_addr #0 !dbg !904 {
  %2 = alloca [256 x i8], align 16, !DIAssignID !967
    #dbg_assign(i1 poison, !938, !DIExpression(), !967, ptr %2, !DIExpression(), !968)
    #dbg_value(ptr poison, !969, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !978)
    #dbg_value(ptr poison, !969, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !978)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !980
    #dbg_assign(i1 poison, !959, !DIExpression(), !980, ptr %3, !DIExpression(), !981)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !982
    #dbg_assign(i1 poison, !965, !DIExpression(), !982, ptr %4, !DIExpression(), !983)
    #dbg_value(ptr %0, !906, !DIExpression(), !968)
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !984
    #dbg_value(ptr addrspace(271) %5, !907, !DIExpression(), !968)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17, !dbg !985
  %6 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !986
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !988
  br i1 %7, label %321, label %8, !dbg !989

8:                                                ; preds = %1
  %9 = load i32, ptr addrspace(271) %5, align 4, !dbg !990
  %10 = icmp eq i32 %9, 0, !dbg !991
  br i1 %10, label %321, label %11, !dbg !992

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !993
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !993
  %14 = and i32 %13, 1, !dbg !994
  %15 = icmp eq i32 %14, 0, !dbg !995
  br i1 %15, label %16, label %321, !dbg !996

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 60, !dbg !997
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !998
    #dbg_value(ptr addrspace(271) %18, !936, !DIExpression(), !968)
  %19 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 256) #19, !dbg !999
    #dbg_value(i32 0, !937, !DIExpression(), !968)
  %20 = load ptr addrspace(271), ptr @gBtlStage, align 4
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 56
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1000
  %23 = icmp eq i32 %22, 0, !dbg !1001
  br i1 %23, label %61, label %30, !dbg !1002

24:                                               ; preds = %57
  %25 = icmp eq i32 %58, 0, !dbg !1003
    #dbg_value(i32 0, !937, !DIExpression(), !968)
  br i1 %25, label %61, label %26, !dbg !1004

26:                                               ; preds = %24
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %29 = getelementptr i8, ptr addrspace(271) %5, i32 -32
  br label %72, !dbg !1004

30:                                               ; preds = %16, %57
  %31 = phi i32 [ %58, %57 ], [ %22, %16 ]
  %32 = phi i32 [ %59, %57 ], [ 0, %16 ]
    #dbg_value(i32 %32, !937, !DIExpression(), !968)
  %33 = getelementptr inbounds nuw %struct.StgColZone, ptr addrspace(271) %18, i32 %32, !dbg !1005
    #dbg_value(ptr addrspace(271) %33, !942, !DIExpression(), !1006)
    #dbg_value(i32 0, !945, !DIExpression(), !1006)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 20
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1007
  %36 = icmp sgt i32 %35, 0, !dbg !1009
  br i1 %36, label %37, label %57, !dbg !1010

37:                                               ; preds = %30
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24
  br label %39, !dbg !1010

39:                                               ; preds = %37, %51
  %40 = phi i32 [ %35, %37 ], [ %52, %51 ]
  %41 = phi i32 [ 0, %37 ], [ %53, %51 ]
    #dbg_value(i32 %41, !945, !DIExpression(), !1006)
  %42 = load ptr addrspace(271), ptr addrspace(271) %38, align 8, !dbg !1011
  %43 = getelementptr inbounds nuw %struct.StgColRec, ptr addrspace(271) %42, i32 %41, !dbg !1013
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !1014
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1014
  %46 = icmp ult i32 %45, 256, !dbg !1015
  br i1 %46, label %47, label %51, !dbg !1016

47:                                               ; preds = %39
  %48 = zext nneg i32 %45 to i64, !dbg !1017
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 %48, !dbg !1017
  store i8 1, ptr %49, align 1, !dbg !1018
  %50 = load i32, ptr addrspace(271) %34, align 4, !dbg !1007
  br label %51, !dbg !1017

51:                                               ; preds = %39, %47
  %52 = phi i32 [ %40, %39 ], [ %50, %47 ], !dbg !1007
  %53 = add nuw nsw i32 %41, 1, !dbg !1019
    #dbg_value(i32 %53, !945, !DIExpression(), !1006)
  %54 = icmp slt i32 %53, %52, !dbg !1020
  br i1 %54, label %39, label %55, !dbg !1021, !llvm.loop !1022

55:                                               ; preds = %51
  %56 = load i32, ptr addrspace(271) %21, align 4, !dbg !1000
  br label %57, !dbg !1025

57:                                               ; preds = %55, %30
  %58 = phi i32 [ %56, %55 ], [ %31, %30 ], !dbg !1000
  %59 = add nuw i32 %32, 1, !dbg !1025
    #dbg_value(i32 %59, !937, !DIExpression(), !968)
  %60 = icmp ult i32 %59, %58, !dbg !1026
  br i1 %60, label %30, label %24, !dbg !1027, !llvm.loop !1028

61:                                               ; preds = %178, %16, %24
  %62 = phi ptr addrspace(271) [ %20, %16 ], [ %20, %24 ], [ %179, %178 ], !dbg !1031
    #dbg_value(i32 0, !937, !DIExpression(), !968)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 68, !dbg !1032
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1032
  %65 = icmp eq i32 %64, 0, !dbg !1033
  br i1 %65, label %321, label %66, !dbg !1034

66:                                               ; preds = %61
  %67 = icmp eq ptr %0, null
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4
  %71 = getelementptr i8, ptr addrspace(271) %5, i32 -32
  br label %184, !dbg !1034

72:                                               ; preds = %26, %178
  %73 = phi ptr addrspace(271) [ %20, %26 ], [ %179, %178 ]
  %74 = phi i32 [ 0, %26 ], [ %180, %178 ]
    #dbg_value(i32 %74, !937, !DIExpression(), !968)
  %75 = getelementptr inbounds nuw %struct.StgColZone, ptr addrspace(271) %18, i32 %74, !dbg !1035
    #dbg_value(ptr addrspace(271) %75, !946, !DIExpression(), !1036)
    #dbg_value(i32 0, !950, !DIExpression(), !1036)
    #dbg_value(i32 0, !949, !DIExpression(), !1036)
  %76 = load i32, ptr addrspace(271) %27, align 4
  %77 = icmp sgt i32 %76, 0, !dbg !1037
  br i1 %77, label %78, label %178, !dbg !1038

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 32
  %80 = load float, ptr addrspace(271) %79, align 16
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 48
  %82 = load float, ptr addrspace(271) %81, align 16
  %83 = fadd float %80, %82
  %84 = fadd float %83, 8.000000e+01
  %85 = fsub float %80, %82
  %86 = fadd float %85, -8.000000e+01
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 40
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 56
  br label %89, !dbg !1038

89:                                               ; preds = %78, %133
  %90 = phi i32 [ 0, %78 ], [ %134, %133 ]
    #dbg_value(i32 %90, !949, !DIExpression(), !1036)
  %91 = getelementptr inbounds nuw %struct.TdScar, ptr addrspace(271) %28, i32 %90, !dbg !1039
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1040
    #dbg_value(ptr %92, !977, !DIExpression(), !978)
    #dbg_value(ptr undef, !969, !DIExpression(), !978)
  %93 = load float, ptr %92, align 4, !dbg !1041
  %94 = getelementptr inbounds nuw i8, ptr %92, i64 12, !dbg !1042
  %95 = load float, ptr %94, align 4, !dbg !1042
    #dbg_value(float %93, !1043, !DIExpression(), !1049)
    #dbg_value(float %95, !1048, !DIExpression(), !1049)
  %96 = fcmp olt float %93, %95, !dbg !1051
  %97 = select i1 %96, float %93, float %95, !dbg !1052
  %98 = getelementptr inbounds nuw i8, ptr %92, i64 20, !dbg !1053
  %99 = load float, ptr %98, align 4, !dbg !1053
  %100 = fsub float %97, %99, !dbg !1054
    #dbg_value(float %100, !951, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1055)
  %101 = getelementptr inbounds nuw i8, ptr %92, i64 8, !dbg !1056
  %102 = load float, ptr %101, align 4, !dbg !1056
  %103 = getelementptr inbounds nuw i8, ptr %92, i64 16, !dbg !1057
  %104 = load float, ptr %103, align 4, !dbg !1057
    #dbg_value(float %102, !1043, !DIExpression(), !1058)
    #dbg_value(float %104, !1048, !DIExpression(), !1058)
  %105 = fcmp olt float %102, %104, !dbg !1060
  %106 = select i1 %105, float %102, float %104, !dbg !1061
  %107 = fsub float %106, %99, !dbg !1062
    #dbg_value(float %107, !951, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1055)
    #dbg_value(float %93, !1063, !DIExpression(), !1067)
    #dbg_value(float %95, !1066, !DIExpression(), !1067)
    #dbg_value(float poison, !951, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1055)
    #dbg_value(float %102, !1063, !DIExpression(), !1069)
    #dbg_value(float %104, !1066, !DIExpression(), !1069)
  %108 = fcmp ogt float %102, %104, !dbg !1071
  %109 = select i1 %108, float %102, float %104, !dbg !1072
  %110 = fadd float %99, %109, !dbg !1073
    #dbg_value(float %110, !951, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1055)
  %111 = fcmp ult float %84, %100, !dbg !1074
  br i1 %111, label %133, label %112, !dbg !1076

112:                                              ; preds = %89
  %113 = fcmp ogt float %93, %95, !dbg !1077
  %114 = select i1 %113, float %93, float %95, !dbg !1078
  %115 = fadd float %99, %114, !dbg !1079
    #dbg_value(float %115, !951, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1055)
  %116 = fcmp ugt float %86, %115, !dbg !1080
  br i1 %116, label %133, label %117, !dbg !1081

117:                                              ; preds = %112
  %118 = load float, ptr addrspace(271) %87, align 8, !dbg !1082
  %119 = load float, ptr addrspace(271) %88, align 8, !dbg !1083
  %120 = fadd float %118, %119, !dbg !1084
  %121 = fadd float %120, 8.000000e+01, !dbg !1085
  %122 = fcmp ult float %121, %107, !dbg !1086
  br i1 %122, label %133, label %123, !dbg !1087

123:                                              ; preds = %117
  %124 = fsub float %118, %119, !dbg !1088
  %125 = fadd float %124, -8.000000e+01, !dbg !1089
  %126 = fcmp ugt float %125, %110, !dbg !1090
  br i1 %126, label %133, label %127, !dbg !1091

127:                                              ; preds = %123
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 20
    #dbg_value(i32 0, !949, !DIExpression(), !1036)
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1092
  %130 = icmp sgt i32 %129, 0, !dbg !1093
  br i1 %130, label %131, label %178, !dbg !1094

131:                                              ; preds = %127
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 24
  br label %136, !dbg !1094

133:                                              ; preds = %89, %112, %117, %123
    #dbg_value(i32 0, !950, !DIExpression(), !1036)
  %134 = add nuw nsw i32 %90, 1, !dbg !1095
    #dbg_value(i32 %134, !949, !DIExpression(), !1036)
  %135 = icmp eq i32 %134, %76, !dbg !1096
  br i1 %135, label %178, label %89, !dbg !1097, !llvm.loop !1098

136:                                              ; preds = %131, %172
  %137 = phi i32 [ 0, %131 ], [ %173, %172 ]
    #dbg_value(i32 %137, !949, !DIExpression(), !1036)
  %138 = load ptr addrspace(271), ptr addrspace(271) %132, align 8, !dbg !1101
  %139 = getelementptr inbounds nuw %struct.StgColRec, ptr addrspace(271) %138, i32 %137, !dbg !1102
    #dbg_value(ptr addrspace(271) %139, !956, !DIExpression(), !981)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #17, !dbg !1103
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1104
  %141 = icmp eq i32 %140, 0, !dbg !1106
  br i1 %141, label %142, label %172, !dbg !1107

142:                                              ; preds = %136
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 4, !dbg !1108
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !1108
  %145 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1109
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 68, !dbg !1110
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1110
  %148 = icmp ult i32 %144, %147, !dbg !1111
  br i1 %148, label %149, label %172, !dbg !1112

149:                                              ; preds = %142
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 72, !dbg !1113
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 4, !dbg !1113
  %152 = getelementptr inbounds %struct.StgObj, ptr addrspace(271) %151, i32 %144, !dbg !1114
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1115
  %154 = and i32 %153, 1, !dbg !1116
  %155 = icmp eq i32 %154, 0, !dbg !1117
  br i1 %155, label %156, label %172, !dbg !1118

156:                                              ; preds = %149
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 8, !dbg !1119
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !1119
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !1121
  %160 = call i32 @Port_TerrainMeshIntersects(ptr noundef %0, ptr noundef %159) #19, !dbg !1122
  %161 = icmp eq i32 %160, 0, !dbg !1123
  br i1 %161, label %172, label %162, !dbg !1124

162:                                              ; preds = %156
  %163 = load i32, ptr addrspace(271) %27, align 4, !dbg !1125
    #dbg_value(i32 %163, !960, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !981)
  %164 = getelementptr %struct.TdScar, ptr addrspace(271) %29, i32 %163, !dbg !1126
  %165 = load float, ptr addrspace(271) %164, align 4, !dbg !1127
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 4, !dbg !1128
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !1128
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 8, !dbg !1129
  %169 = load float, ptr addrspace(271) %168, align 4, !dbg !1129
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef %165, float noundef %167, float noundef %169, float noundef 1.000000e+00) #19, !dbg !1130
  %170 = load i32, ptr addrspace(271) %143, align 4, !dbg !1131
  %171 = call i32 @BtlStage_DestroyObj(i32 noundef -1, i32 noundef %170, ptr noundef nonnull %3) #20, !dbg !1132
  br label %172, !dbg !1133

172:                                              ; preds = %156, %136, %142, %149, %162
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #17, !dbg !1133
  %173 = add nuw nsw i32 %137, 1, !dbg !1134
    #dbg_value(i32 %173, !949, !DIExpression(), !1036)
  %174 = load i32, ptr addrspace(271) %128, align 4, !dbg !1092
  %175 = icmp slt i32 %173, %174, !dbg !1135
  br i1 %175, label %136, label %176, !dbg !1136, !llvm.loop !1137

176:                                              ; preds = %172
  %177 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1140
  br label %178, !dbg !1141

178:                                              ; preds = %133, %176, %72, %127
  %179 = phi ptr addrspace(271) [ %73, %127 ], [ %177, %176 ], [ %73, %72 ], [ %73, %133 ], !dbg !1140
  %180 = add nuw i32 %74, 1, !dbg !1141
    #dbg_value(i32 %180, !937, !DIExpression(), !968)
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 56, !dbg !1142
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !1142
  %183 = icmp ult i32 %180, %182, !dbg !1143
  br i1 %183, label %72, label %61, !dbg !1144, !llvm.loop !1145

184:                                              ; preds = %66, %312
  %185 = phi i64 [ 0, %66 ], [ %313, %312 ]
  %186 = phi ptr addrspace(271) [ %62, %66 ], [ %314, %312 ]
    #dbg_value(i64 %185, !937, !DIExpression(), !968)
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 72, !dbg !1148
  %188 = load ptr addrspace(271), ptr addrspace(271) %187, align 4, !dbg !1148
  %189 = trunc nuw nsw i64 %185 to i32, !dbg !1149
  %190 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %188, i32 %189, !dbg !1149
    #dbg_value(ptr addrspace(271) %190, !961, !DIExpression(), !983)
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 12, !dbg !1150
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !1151
    #dbg_value(ptr addrspace(271) %192, !964, !DIExpression(), !983)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !1152
  %193 = getelementptr inbounds nuw i8, ptr %2, i64 %185, !dbg !1153
  %194 = load i8, ptr %193, align 1, !dbg !1153
  %195 = icmp eq i8 %194, 0, !dbg !1155
  br i1 %195, label %196, label %312, !dbg !1156

196:                                              ; preds = %184
  %197 = load i32, ptr addrspace(271) %190, align 4, !dbg !1157
  %198 = and i32 %197, 1, !dbg !1158
  %199 = icmp eq i32 %198, 0, !dbg !1159
  %200 = icmp ne ptr addrspace(271) %192, null
  %201 = select i1 %199, i1 %200, i1 false, !dbg !1160
  br i1 %201, label %202, label %312, !dbg !1160

202:                                              ; preds = %196
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 16, !dbg !1161
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !1161
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 20, !dbg !1162
  %206 = load float, ptr addrspace(271) %205, align 4, !dbg !1162
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 24, !dbg !1163
  %208 = load float, ptr addrspace(271) %207, align 4, !dbg !1163
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 12, !dbg !1164
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !1164
    #dbg_value(ptr poison, !1165, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1174)
    #dbg_value(ptr poison, !1165, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1174)
    #dbg_value(ptr %0, !1184, !DIExpression(), !1198)
    #dbg_value(float %204, !1185, !DIExpression(), !1198)
    #dbg_value(float %206, !1186, !DIExpression(), !1198)
    #dbg_value(float %208, !1187, !DIExpression(), !1198)
    #dbg_value(float %210, !1188, !DIExpression(), !1198)
  br i1 %67, label %312, label %211, !dbg !1199

211:                                              ; preds = %202
  %212 = load i32, ptr %0, align 4, !dbg !1201
  %213 = icmp eq i32 %212, 0, !dbg !1202
  br i1 %213, label %312, label %214, !dbg !1203

214:                                              ; preds = %211
  %215 = call i32 @__fpclassifyf(float noundef %210) #19, !dbg !1204
  %216 = and i32 %215, 256, !dbg !1205
  %217 = icmp ne i32 %216, 0, !dbg !1206
  %218 = fcmp olt float %210, 0.000000e+00
  %219 = or i1 %218, %217, !dbg !1207
  %220 = fcmp ogt float %210, 1.000000e+05
  %221 = or i1 %220, %219, !dbg !1207
  br i1 %221, label %312, label %222, !dbg !1207

222:                                              ; preds = %214
    #dbg_value(i32 0, !1189, !DIExpression(), !1198)
  %223 = load i32, ptr %68, align 4, !dbg !1208
  %224 = icmp sgt i32 %223, 0, !dbg !1209
  br i1 %224, label %225, label %312, !dbg !1210

225:                                              ; preds = %222, %298
  %226 = phi i64 [ %299, %298 ], [ 0, %222 ]
    #dbg_value(i64 %226, !1189, !DIExpression(), !1198)
  %227 = getelementptr inbounds nuw %struct.TdScar, ptr %69, i64 %226, !dbg !1211
    #dbg_value(ptr %227, !1190, !DIExpression(), !1212)
    #dbg_value(float %204, !1191, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1212)
    #dbg_value(float %206, !1191, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1212)
    #dbg_value(float %208, !1191, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1212)
    #dbg_value(ptr %227, !1173, !DIExpression(), !1174)
    #dbg_value(ptr undef, !1165, !DIExpression(), !1174)
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 4, !dbg !1213
  %229 = load float, ptr %228, align 4, !dbg !1213
  %230 = fsub float %206, %229, !dbg !1214
  %231 = getelementptr inbounds nuw i8, ptr %227, i64 28, !dbg !1215
  %232 = load float, ptr %231, align 4, !dbg !1215
  %233 = load float, ptr %227, align 4, !dbg !1216
  %234 = fsub float %204, %233, !dbg !1217
  %235 = fmul float %232, %234, !dbg !1218
  %236 = fsub float %230, %235, !dbg !1219
  %237 = getelementptr inbounds nuw i8, ptr %227, i64 32, !dbg !1220
  %238 = load float, ptr %237, align 4, !dbg !1220
  %239 = getelementptr inbounds nuw i8, ptr %227, i64 8, !dbg !1221
  %240 = load float, ptr %239, align 4, !dbg !1221
  %241 = fsub float %208, %240, !dbg !1222
  %242 = fmul float %238, %241, !dbg !1223
  %243 = fsub float %236, %242, !dbg !1224
    #dbg_value(float %243, !1195, !DIExpression(), !1212)
  %244 = call float @Port_fabsf(float noundef %232) #19, !dbg !1225
  %245 = fadd float %244, 1.000000e+00, !dbg !1226
  %246 = load float, ptr %237, align 4, !dbg !1227
  %247 = call float @Port_fabsf(float noundef %246) #19, !dbg !1228
  %248 = fadd float %245, %247, !dbg !1229
  %249 = fmul float %210, %248, !dbg !1230
    #dbg_value(float %249, !1196, !DIExpression(), !1212)
  %250 = fadd float %243, %249, !dbg !1231
  %251 = getelementptr inbounds nuw i8, ptr %227, i64 24, !dbg !1233
  %252 = load float, ptr %251, align 4, !dbg !1233
  %253 = fmul float %252, 0xBFC1EB8500000000, !dbg !1234
  %254 = fcmp olt float %250, %253, !dbg !1235
  %255 = fsub float %243, %249
  %256 = fcmp ogt float %255, %252
  %257 = or i1 %254, %256, !dbg !1236
  br i1 %257, label %298, label %258, !dbg !1236

258:                                              ; preds = %225
    #dbg_value(ptr %227, !1237, !DIExpression(), !1248)
    #dbg_value(float %204, !1242, !DIExpression(), !1248)
    #dbg_value(float %208, !1243, !DIExpression(), !1248)
  %259 = getelementptr inbounds nuw i8, ptr %227, i64 12, !dbg !1251
  %260 = load float, ptr %259, align 4, !dbg !1251
  %261 = load float, ptr %227, align 4, !dbg !1252
  %262 = fsub float %260, %261, !dbg !1253
    #dbg_value(float %262, !1244, !DIExpression(), !1248)
  %263 = getelementptr inbounds nuw i8, ptr %227, i64 16, !dbg !1254
  %264 = load float, ptr %263, align 4, !dbg !1254
  %265 = load float, ptr %239, align 4, !dbg !1255
  %266 = fsub float %264, %265, !dbg !1256
    #dbg_value(float %266, !1245, !DIExpression(), !1248)
  %267 = fmul float %262, %262, !dbg !1257
  %268 = fmul float %266, %266, !dbg !1258
  %269 = fadd float %267, %268, !dbg !1259
    #dbg_value(float %269, !1246, !DIExpression(), !1248)
  %270 = fcmp ogt float %269, 0x3F50624DC0000000, !dbg !1260
  br i1 %270, label %271, label %282, !dbg !1261

271:                                              ; preds = %258
  %272 = fsub float %204, %261, !dbg !1262
  %273 = fmul float %272, %262, !dbg !1263
  %274 = fsub float %208, %265, !dbg !1264
  %275 = fmul float %274, %266, !dbg !1265
  %276 = fadd float %273, %275, !dbg !1266
  %277 = fdiv float %276, %269, !dbg !1267
    #dbg_value(float %277, !1268, !DIExpression(), !1275)
    #dbg_value(float 0.000000e+00, !1273, !DIExpression(), !1275)
    #dbg_value(float 1.000000e+00, !1274, !DIExpression(), !1275)
  %278 = fcmp olt float %277, 0.000000e+00, !dbg !1277
  %279 = fcmp ogt float %277, 1.000000e+00, !dbg !1278
  %280 = select i1 %279, float 1.000000e+00, float %277, !dbg !1278
  %281 = select i1 %278, float 0.000000e+00, float %280, !dbg !1278
  br label %282, !dbg !1279

282:                                              ; preds = %271, %258
  %283 = phi float [ %281, %271 ], [ 0.000000e+00, %258 ], !dbg !1280
    #dbg_value(float %283, !1247, !DIExpression(), !1248)
  %284 = fmul float %262, %283, !dbg !1281
  %285 = fadd float %261, %284, !dbg !1282
  %286 = fsub float %204, %285, !dbg !1283
    #dbg_value(float %286, !1242, !DIExpression(), !1248)
  %287 = fmul float %266, %283, !dbg !1284
  %288 = fadd float %265, %287, !dbg !1285
  %289 = fsub float %208, %288, !dbg !1286
    #dbg_value(float %289, !1243, !DIExpression(), !1248)
  %290 = fmul float %286, %286, !dbg !1287
  %291 = fmul float %289, %289, !dbg !1288
  %292 = fadd float %290, %291, !dbg !1289
  %293 = getelementptr inbounds nuw i8, ptr %227, i64 20, !dbg !1290
  %294 = load float, ptr %293, align 4, !dbg !1290
  %295 = fadd float %210, %294, !dbg !1291
  %296 = fmul float %295, %295, !dbg !1292
  %297 = fcmp ugt float %292, %296, !dbg !1293
  br i1 %297, label %298, label %303, !dbg !1294

298:                                              ; preds = %282, %225
  %299 = add nuw nsw i64 %226, 1, !dbg !1295
    #dbg_value(i64 %299, !1189, !DIExpression(), !1198)
  %300 = load i32, ptr %68, align 4, !dbg !1208
  %301 = sext i32 %300 to i64, !dbg !1296
  %302 = icmp slt i64 %299, %301, !dbg !1296
  br i1 %302, label %225, label %312, !dbg !1297, !llvm.loop !1298

303:                                              ; preds = %282
  %304 = load i32, ptr addrspace(271) %70, align 4, !dbg !1301
    #dbg_value(i32 %304, !966, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !983)
  %305 = getelementptr %struct.TdScar, ptr addrspace(271) %71, i32 %304, !dbg !1302
  %306 = load float, ptr addrspace(271) %305, align 4, !dbg !1303
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 4, !dbg !1304
  %308 = load float, ptr addrspace(271) %307, align 4, !dbg !1304
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 8, !dbg !1305
  %310 = load float, ptr addrspace(271) %309, align 4, !dbg !1305
  call void @Vec4_Set(ptr noundef nonnull %4, float noundef %306, float noundef %308, float noundef %310, float noundef 1.000000e+00) #19, !dbg !1306
  %311 = call i32 @BtlStage_DestroyObj(i32 noundef -1, i32 noundef %189, ptr noundef nonnull %4) #20, !dbg !1307
  br label %312, !dbg !1308

312:                                              ; preds = %298, %222, %214, %211, %202, %184, %196, %303
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !1308
  %313 = add nuw nsw i64 %185, 1, !dbg !1309
    #dbg_value(i64 %313, !937, !DIExpression(), !968)
  %314 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1031
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 68, !dbg !1032
  %316 = load i32, ptr addrspace(271) %315, align 4, !dbg !1032
  %317 = zext i32 %316 to i64, !dbg !1310
  %318 = icmp samesign ult i64 %313, %317, !dbg !1310
  %319 = icmp samesign ult i64 %185, 255, !dbg !1311
  %320 = select i1 %318, i1 %319, i1 false, !dbg !1311
  br i1 %320, label %184, label %321, !dbg !1312, !llvm.loop !1313

321:                                              ; preds = %312, %61, %1, %8, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17, !dbg !1316
  ret void, !dbg !1317
}

; Function Attrs: noimplicitfloat
declare !dbg !1318 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1321 dso_local i32 @Port_TerrainMeshIntersects(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlStage_DestroyObj(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1324 {
  %4 = alloca %struct.StgBreakInfo, align 4, !DIAssignID !1382
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1382, ptr %4, !DIExpression(), !1383)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1384
    #dbg_assign(i1 poison, !1332, !DIExpression(), !1384, ptr %5, !DIExpression(), !1383)
    #dbg_value(i32 %0, !1328, !DIExpression(), !1383)
    #dbg_value(i32 %1, !1329, !DIExpression(), !1383)
    #dbg_value(ptr %2, !1330, !DIExpression(), !1383)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !1385
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17, !dbg !1386
  %6 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 32) #19, !dbg !1387
  call void @StgNav_UnblockObj(i32 noundef %1) #19, !dbg !1388
  %7 = call i32 @BtlStage_BreakObj(i32 noundef %1, ptr noundef %2, ptr noundef nonnull %4) #20, !dbg !1389
    #dbg_value(i32 %7, !1333, !DIExpression(), !1383)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !1390
  %9 = load i32, ptr %8, align 4, !dbg !1390
  %10 = icmp eq i32 %9, 0, !dbg !1392
  br i1 %10, label %16, label %11, !dbg !1393

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1394
  %13 = load float, ptr %12, align 4, !dbg !1394
  %14 = fadd float %13, 2.000000e+02, !dbg !1396
  %15 = fadd float %13, 1.500000e+03, !dbg !1397
  call void @BtlCharApi_PlaySoundAt(ptr noundef nonnull %4, i32 noundef 1, i32 noundef 8, float noundef %14, float noundef %15) #19, !dbg !1398
  br label %16, !dbg !1399

16:                                               ; preds = %11, %3
  %17 = icmp ne i32 %7, 0, !dbg !1400
  %18 = icmp sgt i32 %0, -1
  %19 = and i1 %18, %17, !dbg !1402
  br i1 %19, label %20, label %59, !dbg !1402

20:                                               ; preds = %16
  %21 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1403
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 72, !dbg !1407
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1408
    #dbg_value(ptr addrspace(271) %23, !1334, !DIExpression(), !1383)
  %24 = call ptr @Battle_GetSetup() #19, !dbg !1409
    #dbg_value(ptr addrspace(271) poison, !1335, !DIExpression(), !1383)
  %25 = call ptr @BattleResult_GetPtr() #19, !dbg !1410
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !1411
    #dbg_value(ptr addrspace(271) %26, !1350, !DIExpression(), !1383)
  %27 = call i32 @BtlCharApi_IsInputInjected(i32 noundef %0) #19, !dbg !1412
  %28 = icmp eq i32 %27, 0, !dbg !1414
  br i1 %28, label %29, label %59, !dbg !1415

29:                                               ; preds = %20
  %30 = getelementptr inbounds nuw i8, ptr %24, i64 8, !dbg !1416
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !1417
    #dbg_value(ptr addrspace(271) %31, !1335, !DIExpression(), !1383)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !1418
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1418
  %34 = icmp eq i32 %33, 0, !dbg !1421
  br i1 %34, label %59, label %35, !dbg !1422

35:                                               ; preds = %29
  %36 = getelementptr inbounds %struct.StgObj, ptr addrspace(271) %23, i32 %1, !dbg !1423
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1426
    #dbg_value(ptr %5, !681, !DIExpression(), !1427)
    #dbg_value(ptr %37, !682, !DIExpression(), !1427)
    #dbg_value(i32 %1, !683, !DIExpression(), !1427)
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 52, !dbg !1429
  %39 = load i32, ptr %38, align 4, !dbg !1429
  %40 = and i32 %39, 536870912, !dbg !1430
  %41 = icmp eq i32 %40, 0, !dbg !1431
  br i1 %41, label %59, label %42, !dbg !1432

42:                                               ; preds = %35
  %43 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1433
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !1434
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !1434
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 12, !dbg !1435
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1435
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 32, !dbg !1436
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1437
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %49) #19, !dbg !1438
  %50 = call i32 @Port_Rand() #19, !dbg !1439
  %51 = and i32 %50, 1792, !dbg !1442
  %52 = icmp eq i32 %51, 0, !dbg !1442
  br i1 %52, label %56, label %53, !dbg !1443

53:                                               ; preds = %42
  %54 = call i32 @Port_StoryDragonBallAlways() #19, !dbg !1444
  %55 = icmp eq i32 %54, 0, !dbg !1445
  br i1 %55, label %59, label %56, !dbg !1446

56:                                               ; preds = %53, %42
  %57 = load i32, ptr addrspace(271) %32, align 4, !dbg !1447
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 68, !dbg !1449
  store i32 %57, ptr addrspace(271) %58, align 4, !dbg !1450
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !1451
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 36154) #19, !dbg !1452
  call void @HudTimer_ShowMark() #19, !dbg !1453
  br label %59, !dbg !1454

59:                                               ; preds = %35, %29, %53, %56, %20, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17, !dbg !1455
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !1455
  ret i32 1, !dbg !1456
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlStage_ResetObjs(i32 noundef %0) local_unnamed_addr #7 !dbg !1457 {
    #dbg_value(i32 %0, !1461, !DIExpression(), !1467)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1468
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !1469
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1470
    #dbg_value(ptr addrspace(271) %4, !1462, !DIExpression(), !1467)
  %5 = icmp eq i32 %0, 1, !dbg !1471
    #dbg_value(i32 0, !1466, !DIExpression(), !1467)
    #dbg_value(i32 0, !1466, !DIExpression(), !1467)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 68, !dbg !1473
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1473
  %8 = icmp eq i32 %7, 0, !dbg !1473
  br i1 %5, label %10, label %9, !dbg !1474

9:                                                ; preds = %1
  br i1 %8, label %152, label %70, !dbg !1475

10:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %4, !1463, !DIExpression(), !1467)
  br i1 %8, label %152, label %11, !dbg !1477

11:                                               ; preds = %10, %61
  %12 = phi i32 [ %64, %61 ], [ 0, %10 ]
  %13 = phi ptr addrspace(271) [ %65, %61 ], [ %4, %10 ]
    #dbg_value(i32 %12, !1466, !DIExpression(), !1467)
    #dbg_value(ptr addrspace(271) %13, !1463, !DIExpression(), !1467)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !1479
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1482
    #dbg_value(ptr addrspace(271) %15, !1464, !DIExpression(), !1467)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1483
  br i1 %16, label %21, label %17, !dbg !1485

17:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %15, !1465, !DIExpression(), !1467)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2, !dbg !1486
  %19 = load i16, ptr addrspace(271) %18, align 2, !dbg !1488
  %20 = and i16 %19, -2, !dbg !1489
  store i16 %20, ptr addrspace(271) %18, align 2, !dbg !1490
  br label %21, !dbg !1491

21:                                               ; preds = %17, %11
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !1492
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1493
    #dbg_value(ptr addrspace(271) %23, !1464, !DIExpression(), !1467)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !1494
  br i1 %24, label %29, label %25, !dbg !1496

25:                                               ; preds = %21
    #dbg_value(ptr addrspace(271) %23, !1465, !DIExpression(), !1467)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2, !dbg !1497
  %27 = load i16, ptr addrspace(271) %26, align 2, !dbg !1499
  %28 = and i16 %27, -2, !dbg !1500
  store i16 %28, ptr addrspace(271) %26, align 2, !dbg !1501
  br label %29, !dbg !1502

29:                                               ; preds = %25, %21
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !1503
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !1504
    #dbg_value(ptr addrspace(271) %31, !1464, !DIExpression(), !1467)
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !1505
  br i1 %32, label %37, label %33, !dbg !1507

33:                                               ; preds = %29
    #dbg_value(ptr addrspace(271) %31, !1465, !DIExpression(), !1467)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 2, !dbg !1508
  %35 = load i16, ptr addrspace(271) %34, align 2, !dbg !1510
  %36 = and i16 %35, -2, !dbg !1511
  store i16 %36, ptr addrspace(271) %34, align 2, !dbg !1512
  br label %37, !dbg !1513

37:                                               ; preds = %33, %29
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !1514
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1515
    #dbg_value(ptr addrspace(271) %39, !1464, !DIExpression(), !1467)
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !1516
  br i1 %40, label %45, label %41, !dbg !1518

41:                                               ; preds = %37
    #dbg_value(ptr addrspace(271) %39, !1465, !DIExpression(), !1467)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 2, !dbg !1519
  %43 = load i16, ptr addrspace(271) %42, align 2, !dbg !1521
  %44 = or i16 %43, 1, !dbg !1522
  store i16 %44, ptr addrspace(271) %42, align 2, !dbg !1523
  br label %45, !dbg !1524

45:                                               ; preds = %41, %37
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !1525
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1526
    #dbg_value(ptr addrspace(271) %47, !1464, !DIExpression(), !1467)
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !1527
  br i1 %48, label %53, label %49, !dbg !1529

49:                                               ; preds = %45
    #dbg_value(ptr addrspace(271) %47, !1465, !DIExpression(), !1467)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 2, !dbg !1530
  %51 = load i16, ptr addrspace(271) %50, align 2, !dbg !1532
  %52 = or i16 %51, 1, !dbg !1533
  store i16 %52, ptr addrspace(271) %50, align 2, !dbg !1534
  br label %53, !dbg !1535

53:                                               ; preds = %49, %45
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !1536
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !1537
    #dbg_value(ptr addrspace(271) %55, !1464, !DIExpression(), !1467)
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !1538
  br i1 %56, label %61, label %57, !dbg !1540

57:                                               ; preds = %53
    #dbg_value(ptr addrspace(271) %55, !1465, !DIExpression(), !1467)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 2, !dbg !1541
  %59 = load i16, ptr addrspace(271) %58, align 2, !dbg !1543
  %60 = or i16 %59, 1, !dbg !1544
  store i16 %60, ptr addrspace(271) %58, align 2, !dbg !1545
  br label %61, !dbg !1546

61:                                               ; preds = %57, %53
  store i32 1, ptr addrspace(271) %13, align 4, !dbg !1547
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !1548
  store i32 0, ptr addrspace(271) %62, align 4, !dbg !1549
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !1550
  store i32 0, ptr addrspace(271) %63, align 4, !dbg !1551
  %64 = add nuw i32 %12, 1, !dbg !1552
    #dbg_value(i32 %64, !1466, !DIExpression(), !1467)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !1553
    #dbg_value(ptr addrspace(271) %65, !1463, !DIExpression(), !1467)
  %66 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1554
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 68, !dbg !1555
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1555
  %69 = icmp ult i32 %64, %68, !dbg !1556
  br i1 %69, label %11, label %152, !dbg !1557, !llvm.loop !1558

70:                                               ; preds = %9, %147
  %71 = phi i32 [ %148, %147 ], [ 0, %9 ]
    #dbg_value(i32 %71, !1466, !DIExpression(), !1467)
  %72 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %4, i32 %71, !dbg !1561
    #dbg_value(ptr addrspace(271) %72, !1463, !DIExpression(), !1467)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 12, !dbg !1564
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !1565
    #dbg_value(ptr addrspace(271) %74, !1464, !DIExpression(), !1467)
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !1566
  br i1 %75, label %80, label %76, !dbg !1568

76:                                               ; preds = %70
    #dbg_value(ptr addrspace(271) %74, !1465, !DIExpression(), !1467)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 2, !dbg !1569
  %78 = load i16, ptr addrspace(271) %77, align 2, !dbg !1571
  %79 = or i16 %78, 1, !dbg !1572
  store i16 %79, ptr addrspace(271) %77, align 2, !dbg !1573
  br label %80, !dbg !1574

80:                                               ; preds = %76, %70
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 20, !dbg !1575
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !1576
    #dbg_value(ptr addrspace(271) %82, !1464, !DIExpression(), !1467)
  %83 = icmp eq ptr addrspace(271) %82, null, !dbg !1577
  br i1 %83, label %88, label %84, !dbg !1579

84:                                               ; preds = %80
    #dbg_value(ptr addrspace(271) %82, !1465, !DIExpression(), !1467)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 2, !dbg !1580
  %86 = load i16, ptr addrspace(271) %85, align 2, !dbg !1582
  %87 = or i16 %86, 1, !dbg !1583
  store i16 %87, ptr addrspace(271) %85, align 2, !dbg !1584
  br label %88, !dbg !1585

88:                                               ; preds = %84, %80
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 28, !dbg !1586
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !1587
    #dbg_value(ptr addrspace(271) %90, !1464, !DIExpression(), !1467)
  %91 = icmp eq ptr addrspace(271) %90, null, !dbg !1588
  br i1 %91, label %96, label %92, !dbg !1590

92:                                               ; preds = %88
    #dbg_value(ptr addrspace(271) %90, !1465, !DIExpression(), !1467)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 2, !dbg !1591
  %94 = load i16, ptr addrspace(271) %93, align 2, !dbg !1593
  %95 = or i16 %94, 1, !dbg !1594
  store i16 %95, ptr addrspace(271) %93, align 2, !dbg !1595
  br label %96, !dbg !1596

96:                                               ; preds = %92, %88
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !1597
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !1598
    #dbg_value(ptr addrspace(271) %98, !1464, !DIExpression(), !1467)
  %99 = icmp eq ptr addrspace(271) %98, null, !dbg !1599
  br i1 %99, label %104, label %100, !dbg !1601

100:                                              ; preds = %96
    #dbg_value(ptr addrspace(271) %98, !1465, !DIExpression(), !1467)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 2, !dbg !1602
  %102 = load i16, ptr addrspace(271) %101, align 2, !dbg !1604
  %103 = and i16 %102, -2, !dbg !1605
  store i16 %103, ptr addrspace(271) %101, align 2, !dbg !1606
  br label %104, !dbg !1607

104:                                              ; preds = %100, %96
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 24, !dbg !1608
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !1609
    #dbg_value(ptr addrspace(271) %106, !1464, !DIExpression(), !1467)
  %107 = icmp eq ptr addrspace(271) %106, null, !dbg !1610
  br i1 %107, label %112, label %108, !dbg !1612

108:                                              ; preds = %104
    #dbg_value(ptr addrspace(271) %106, !1465, !DIExpression(), !1467)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 2, !dbg !1613
  %110 = load i16, ptr addrspace(271) %109, align 2, !dbg !1615
  %111 = and i16 %110, -2, !dbg !1616
  store i16 %111, ptr addrspace(271) %109, align 2, !dbg !1617
  br label %112, !dbg !1618

112:                                              ; preds = %108, %104
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 32, !dbg !1619
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !1620
    #dbg_value(ptr addrspace(271) %114, !1464, !DIExpression(), !1467)
  %115 = icmp eq ptr addrspace(271) %114, null, !dbg !1621
  br i1 %115, label %120, label %116, !dbg !1623

116:                                              ; preds = %112
    #dbg_value(ptr addrspace(271) %114, !1465, !DIExpression(), !1467)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 2, !dbg !1624
  %118 = load i16, ptr addrspace(271) %117, align 2, !dbg !1626
  %119 = and i16 %118, -2, !dbg !1627
  store i16 %119, ptr addrspace(271) %117, align 2, !dbg !1628
  br label %120, !dbg !1629

120:                                              ; preds = %116, %112
  store i32 %0, ptr addrspace(271) %72, align 4, !dbg !1630
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 48, !dbg !1631
  store i32 0, ptr addrspace(271) %121, align 4, !dbg !1632
  %122 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1633
    #dbg_value(ptr %122, !1634, !DIExpression(), !1679)
    #dbg_value(i32 %71, !1639, !DIExpression(), !1679)
  %123 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1681
    #dbg_value(ptr addrspace(271) %123, !1641, !DIExpression(), !1679)
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !1682
  br i1 %124, label %125, label %127, !dbg !1684

125:                                              ; preds = %120
  %126 = load ptr addrspace(271), ptr addrspace(271) inttoptr (i32 4 to ptr addrspace(271)), align 4, !dbg !1685
  br label %131, !dbg !1684

127:                                              ; preds = %120
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 4, !dbg !1687
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !1687
  %130 = icmp eq ptr addrspace(271) %129, null, !dbg !1688
  br i1 %130, label %147, label %131, !dbg !1689

131:                                              ; preds = %127, %125
  %132 = phi ptr addrspace(271) [ %126, %125 ], [ %129, %127 ], !dbg !1685
  %133 = shl nsw i32 %71, 6, !dbg !1690
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 12, !dbg !1691
  %135 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !1691
  %136 = ptrtoint ptr addrspace(271) %135 to i32, !dbg !1692
  %137 = add nsw i32 %133, %136, !dbg !1693
  %138 = inttoptr i32 %137 to ptr addrspace(271), !dbg !1694
    #dbg_value(ptr addrspace(271) %138, !1640, !DIExpression(), !1679)
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1695
  %140 = getelementptr inbounds nuw i8, ptr %122, i64 8, !dbg !1696
  store i32 %139, ptr %140, align 4, !dbg !1697
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 4, !dbg !1698
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !1699
  %143 = getelementptr inbounds nuw i8, ptr %122, i64 52, !dbg !1700
  store i32 %142, ptr %143, align 4, !dbg !1701
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 12, !dbg !1702
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1703
  %146 = getelementptr inbounds nuw i8, ptr %122, i64 56, !dbg !1704
  store i32 %145, ptr %146, align 4, !dbg !1705
  br label %147, !dbg !1706

147:                                              ; preds = %127, %131
  %148 = add nuw i32 %71, 1, !dbg !1707
    #dbg_value(i32 %148, !1466, !DIExpression(), !1467)
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 68, !dbg !1708
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !1708
  %151 = icmp ult i32 %148, %150, !dbg !1709
  br i1 %151, label %70, label %152, !dbg !1710, !llvm.loop !1711

152:                                              ; preds = %147, %61, %9, %10
  ret void, !dbg !1714
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgObj_LoadDef(ptr noundef writeonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !1635 {
    #dbg_value(ptr %0, !1634, !DIExpression(), !1715)
    #dbg_value(i32 %1, !1639, !DIExpression(), !1715)
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1716
    #dbg_value(ptr addrspace(271) %3, !1641, !DIExpression(), !1715)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1717
  br i1 %4, label %5, label %7, !dbg !1718

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr addrspace(271) inttoptr (i32 4 to ptr addrspace(271)), align 4, !dbg !1719
  br label %11, !dbg !1718

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1720
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1720
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1721
  br i1 %10, label %27, label %11, !dbg !1722

11:                                               ; preds = %5, %7
  %12 = phi ptr addrspace(271) [ %6, %5 ], [ %9, %7 ], !dbg !1719
  %13 = shl nsw i32 %1, 6, !dbg !1723
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !1724
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1724
  %16 = ptrtoint ptr addrspace(271) %15 to i32, !dbg !1725
  %17 = add nsw i32 %13, %16, !dbg !1726
  %18 = inttoptr i32 %17 to ptr addrspace(271), !dbg !1727
    #dbg_value(ptr addrspace(271) %18, !1640, !DIExpression(), !1715)
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1728
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1729
  store i32 %19, ptr %20, align 4, !dbg !1730
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1731
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1732
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1733
  store i32 %22, ptr %23, align 4, !dbg !1734
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !1735
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1736
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1737
  store i32 %25, ptr %26, align 4, !dbg !1738
  br label %27, !dbg !1739

27:                                               ; preds = %11, %7
  ret void, !dbg !1740
}

; Function Attrs: noimplicitfloat
declare !dbg !1741 dso_local void @StgNav_UnblockObj(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1742 dso_local void @BtlCharApi_PlaySoundAt(ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1745 dso_local ptr @Battle_GetSetup() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1824 dso_local ptr @BattleResult_GetPtr() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1829 dso_local i32 @BtlCharApi_IsInputInjected(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1832 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1833 dso_local i32 @Port_StoryDragonBallAlways() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1836 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1839 dso_local void @HudTimer_ShowMark() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_IsObjBroken(i32 noundef %0) local_unnamed_addr #9 !dbg !1840 {
    #dbg_value(i32 %0, !1842, !DIExpression(), !1843)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1844
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !1846
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1846
  %5 = getelementptr inbounds %struct.StgObj, ptr addrspace(271) %4, i32 %0, !dbg !1844
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1847
  %7 = and i32 %6, 1, !dbg !1848
  ret i32 %7, !dbg !1849
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_DamageObj(i32 noundef %0, i32 noundef %1) local_unnamed_addr #10 !dbg !1850 {
    #dbg_value(i32 %0, !1854, !DIExpression(), !1857)
    #dbg_value(i32 %1, !1855, !DIExpression(), !1857)
  %3 = mul nsw i32 %0, 80, !dbg !1858
  %4 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1859
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1860
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1860
  %7 = ptrtoint ptr addrspace(271) %6 to i32, !dbg !1861
  %8 = add nsw i32 %3, %7, !dbg !1862
  %9 = inttoptr i32 %8 to ptr addrspace(271), !dbg !1863
    #dbg_value(ptr addrspace(271) %9, !1856, !DIExpression(), !1857)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1864
  %11 = and i32 %10, 1, !dbg !1866
  %12 = icmp eq i32 %11, 0, !dbg !1867
  br i1 %12, label %13, label %19, !dbg !1868

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1869
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1870
  %16 = sub nsw i32 %15, %1, !dbg !1871
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !1872
  %17 = icmp slt i32 %16, 1, !dbg !1873
  %18 = zext i1 %17 to i32, !dbg !1874
  br label %19, !dbg !1875

19:                                               ; preds = %2, %13
  %20 = phi i32 [ %18, %13 ], [ 0, %2 ], !dbg !1857
  ret i32 %20, !dbg !1876
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlStage_GetObjType(i32 noundef %0) local_unnamed_addr #9 !dbg !1877 {
    #dbg_value(i32 %0, !1879, !DIExpression(), !1881)
  %2 = mul nsw i32 %0, 80, !dbg !1882
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1883
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !1884
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1884
  %6 = ptrtoint ptr addrspace(271) %5 to i32, !dbg !1885
  %7 = add nsw i32 %2, %6, !dbg !1886
  %8 = inttoptr i32 %7 to ptr addrspace(271), !dbg !1887
    #dbg_value(ptr addrspace(271) %8, !1880, !DIExpression(), !1881)
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1888
  %10 = and i32 %9, 1, !dbg !1890
  %11 = icmp eq i32 %10, 0, !dbg !1891
  br i1 %11, label %12, label %15, !dbg !1892

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !1893
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1894
  br label %15, !dbg !1895

15:                                               ; preds = %1, %12
  %16 = phi i32 [ %14, %12 ], [ 0, %1 ], !dbg !1881
  ret i32 %16, !dbg !1896
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_UpdateObjs() local_unnamed_addr #0 !dbg !1897 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !1923
    #dbg_assign(i1 poison, !1899, !DIExpression(), !1923, ptr %1, !DIExpression(), !1924)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1925
    #dbg_assign(i1 poison, !1900, !DIExpression(), !1925, ptr %2, !DIExpression(), !1924)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1926
    #dbg_assign(i1 poison, !1901, !DIExpression(), !1926, ptr %3, !DIExpression(), !1924)
  %4 = alloca %struct.Vec4, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #17, !dbg !1927
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17, !dbg !1928
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #17, !dbg !1929
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1930
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !1931
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1932
    #dbg_value(ptr addrspace(271) %7, !1903, !DIExpression(), !1924)
  %8 = tail call ptr @Battle_GetWork() #19, !dbg !1933
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 6640, !dbg !1935
  %10 = load i64, ptr %9, align 8, !dbg !1935
  %11 = and i64 %10, 256, !dbg !1936
  %12 = icmp eq i64 %11, 0, !dbg !1937
  br i1 %12, label %13, label %208, !dbg !1938

13:                                               ; preds = %0
    #dbg_value(float poison, !1902, !DIExpression(), !1924)
    #dbg_value(i32 0, !1906, !DIExpression(), !1924)
  %14 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1939
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 68, !dbg !1940
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1940
  %17 = icmp eq i32 %16, 0, !dbg !1941
  br i1 %17, label %208, label %18, !dbg !1942

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %21 = addrspacecast ptr %2 to ptr addrspace(271)
  br label %22, !dbg !1942

22:                                               ; preds = %18, %202
  %23 = phi i32 [ 0, %18 ], [ %203, %202 ]
    #dbg_value(i32 %23, !1906, !DIExpression(), !1924)
  %24 = getelementptr inbounds nuw %struct.StgObj, ptr addrspace(271) %7, i32 %23, !dbg !1943
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1945
  %26 = and i32 %25, 2, !dbg !1946
  %27 = icmp eq i32 %26, 0, !dbg !1947
  br i1 %27, label %202, label %28, !dbg !1948

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !1949
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1949
  %31 = icmp eq i32 %30, 0, !dbg !1951
    #dbg_value(i32 poison, !1908, !DIExpression(), !1924)
  %32 = sitofp i32 %30 to float, !dbg !1952
  %33 = fadd float %32, 2.000000e+00, !dbg !1953
  %34 = fptosi float %33 to i32, !dbg !1954
  store i32 %34, ptr addrspace(271) %29, align 4, !dbg !1955
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 44, !dbg !1956
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1956
  %37 = icmp eq i32 %36, 0, !dbg !1958
  br i1 %37, label %38, label %39, !dbg !1959

38:                                               ; preds = %28
  store i32 148, ptr addrspace(271) %35, align 4, !dbg !1960
  br label %39, !dbg !1962

39:                                               ; preds = %38, %28
  %40 = phi i32 [ 148, %38 ], [ %36, %28 ], !dbg !1963
  %41 = sitofp i32 %40 to float, !dbg !1965
  %42 = sitofp i32 %34 to float, !dbg !1966
  %43 = fcmp ugt float %41, %42, !dbg !1967
  br i1 %43, label %72, label %44, !dbg !1968

44:                                               ; preds = %39
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !1969
  %45 = and i32 %25, -3, !dbg !1971
  store i32 %45, ptr addrspace(271) %24, align 4, !dbg !1972
    #dbg_value(i32 0, !1907, !DIExpression(), !1924)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 36
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1973
  %48 = icmp eq i32 %47, 0, !dbg !1975
  br i1 %48, label %202, label %49, !dbg !1976

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40
  br label %51, !dbg !1976

51:                                               ; preds = %49, %68
  %52 = phi i32 [ %47, %49 ], [ %69, %68 ]
  %53 = phi i32 [ 0, %49 ], [ %70, %68 ]
    #dbg_value(i32 %53, !1907, !DIExpression(), !1924)
  %54 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !1977
  %55 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %54, i32 %53, !dbg !1979
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !1980
    #dbg_value(ptr addrspace(271) %56, !1904, !DIExpression(), !1924)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !1981
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !1982
    #dbg_value(ptr addrspace(271) %58, !1905, !DIExpression(), !1924)
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1983
  %60 = call i32 @StgNode_IsRigid(ptr noundef %59) #21, !dbg !1985
  %61 = icmp eq i32 %60, 0, !dbg !1986
  br i1 %61, label %68, label %62, !dbg !1987

62:                                               ; preds = %51
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 76, !dbg !1988
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1988
  %65 = icmp sgt i32 %64, -1, !dbg !1991
  br i1 %65, label %66, label %68, !dbg !1992

66:                                               ; preds = %62
  call void @StgRigid_Release(i32 noundef %64) #19, !dbg !1993
  %67 = load i32, ptr addrspace(271) %46, align 4, !dbg !1973
  br label %68, !dbg !1995

68:                                               ; preds = %51, %66, %62
  %69 = phi i32 [ %52, %51 ], [ %67, %66 ], [ %52, %62 ], !dbg !1973
  %70 = add nuw i32 %53, 1, !dbg !1996
    #dbg_value(i32 %70, !1907, !DIExpression(), !1924)
  %71 = icmp ult i32 %70, %69, !dbg !1997
  br i1 %71, label %51, label %202, !dbg !1998, !llvm.loop !1999

72:                                               ; preds = %39
  br i1 %31, label %73, label %100, !dbg !2002

73:                                               ; preds = %72
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull @D_002EC2C0) #19, !dbg !2004
    #dbg_value(i32 0, !1907, !DIExpression(), !1924)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 36
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !2006
  %76 = icmp eq i32 %75, 0, !dbg !2008
  br i1 %76, label %97, label %77, !dbg !2009

77:                                               ; preds = %73
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40
  br label %79, !dbg !2009

79:                                               ; preds = %77, %91
  %80 = phi i32 [ %75, %77 ], [ %92, %91 ]
  %81 = phi i32 [ 0, %77 ], [ %93, %91 ]
    #dbg_value(i32 %81, !1907, !DIExpression(), !1924)
  %82 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !2010
  %83 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %82, i32 %81, !dbg !2012
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !2013
    #dbg_value(ptr addrspace(271) %84, !1904, !DIExpression(), !1924)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 8, !dbg !2014
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !2014
  %87 = icmp eq ptr addrspace(271) %86, null, !dbg !2016
  br i1 %87, label %91, label %88, !dbg !2017

88:                                               ; preds = %79
  %89 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !2018
  call void @StgPart_Animate(ptr noundef %89, float noundef 0.000000e+00, ptr noundef nonnull %1) #20, !dbg !2020
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %1) #19, !dbg !2021
  %90 = load i32, ptr addrspace(271) %74, align 4, !dbg !2006
  br label %91, !dbg !2022

91:                                               ; preds = %79, %88
  %92 = phi i32 [ %80, %79 ], [ %90, %88 ], !dbg !2006
  %93 = add nuw i32 %81, 1, !dbg !2023
    #dbg_value(i32 %93, !1907, !DIExpression(), !1924)
  %94 = icmp ult i32 %93, %92, !dbg !2024
  br i1 %94, label %79, label %95, !dbg !2025, !llvm.loop !2026

95:                                               ; preds = %91
  %96 = uitofp i32 %92 to float, !dbg !2029
  br label %97, !dbg !2029

97:                                               ; preds = %95, %73
  %98 = phi float [ 0.000000e+00, %73 ], [ %96, %95 ], !dbg !2006
  %99 = fdiv float 1.000000e+00, %98, !dbg !2030
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %99) #19, !dbg !2031
  br label %100, !dbg !2032

100:                                              ; preds = %97, %72
    #dbg_value(i32 0, !1907, !DIExpression(), !1924)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 36
    #dbg_value(float poison, !1902, !DIExpression(), !1924)
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !2033
  %103 = icmp eq i32 %102, 0, !dbg !2034
  br i1 %103, label %202, label %104, !dbg !2035

104:                                              ; preds = %100
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40
  %106 = addrspacecast ptr addrspace(271) %24 to ptr
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 52
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64
  %109 = addrspacecast ptr addrspace(271) %108 to ptr
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 52
  br label %111, !dbg !2035

111:                                              ; preds = %104, %198
  %112 = phi i32 [ 0, %104 ], [ %199, %198 ]
    #dbg_value(i32 %112, !1907, !DIExpression(), !1924)
  %113 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !2036
  %114 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %113, i32 %112, !dbg !2037
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !2038
    #dbg_value(ptr addrspace(271) %115, !1904, !DIExpression(), !1924)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 8, !dbg !2039
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !2040
    #dbg_value(ptr addrspace(271) %117, !1905, !DIExpression(), !1924)
  %118 = icmp eq ptr addrspace(271) %117, null, !dbg !2041
  br i1 %118, label %198, label %119, !dbg !2043

119:                                              ; preds = %111
  br i1 %31, label %120, label %124, !dbg !2044

120:                                              ; preds = %119
  %121 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !2046
  %122 = call i32 @StgNode_IsRigid(ptr noundef %121) #21, !dbg !2047
  %123 = icmp eq i32 %122, 0, !dbg !2048
  br i1 %123, label %152, label %129, !dbg !2049

124:                                              ; preds = %119
  %125 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2050
  call void @StgPart_GetPos(ptr noundef %125, ptr noundef nonnull %2) #19, !dbg !2052
  %126 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !2046
  %127 = call i32 @StgNode_IsRigid(ptr noundef %126) #21, !dbg !2047
  %128 = icmp eq i32 %127, 0, !dbg !2053
  br i1 %128, label %152, label %148, !dbg !2054

129:                                              ; preds = %120
  %130 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2055
  call void @StgPart_Animate(ptr noundef %130, float noundef 0.000000e+00, ptr noundef nonnull %1) #20, !dbg !2056
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 12, !dbg !2057
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !2057
  %133 = call i32 @StgRigid_Create(ptr noundef nonnull %1, float noundef %132, i32 noundef 0) #19, !dbg !2058
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 76, !dbg !2059
  store i32 %133, ptr addrspace(271) %134, align 4, !dbg !2060
  %135 = icmp sgt i32 %133, -1, !dbg !2061
  br i1 %135, label %136, label %148, !dbg !2062

136:                                              ; preds = %129
    #dbg_value(ptr %106, !626, !DIExpression(), !2063)
  %137 = load i32, ptr %107, align 4, !dbg !2065
  %138 = and i32 %137, 1, !dbg !2066
  %139 = icmp eq i32 %138, 0, !dbg !2067
  br i1 %139, label %140, label %146, !dbg !2068

140:                                              ; preds = %136
  %141 = and i32 %137, 2, !dbg !2069
  %142 = icmp eq i32 %141, 0, !dbg !2070
  br i1 %142, label %143, label %146, !dbg !2071

143:                                              ; preds = %140
  %144 = lshr exact i32 %137, 1, !dbg !2072
  %145 = and i32 %144, 2, !dbg !2072
  br label %146, !dbg !2072

146:                                              ; preds = %136, %140, %143
  %147 = phi i32 [ 1, %140 ], [ 0, %136 ], [ %145, %143 ], !dbg !2073
    #dbg_value(i32 %147, !1909, !DIExpression(), !2074)
    #dbg_value(ptr addrspace(271) %108, !1921, !DIExpression(), !2074)
    #dbg_value(i32 %133, !1922, !DIExpression(), !2074)
  call void @StgRigid_Launch(i32 noundef %133, ptr noundef nonnull %109, i32 noundef %147) #19, !dbg !2075
  br label %148, !dbg !2076

148:                                              ; preds = %124, %129, %146
  %149 = addrspacecast ptr addrspace(271) %117 to ptr
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 76, !dbg !2077
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !2077
  call void @StgRigid_GetMatrix(ptr noundef %149, i32 noundef %151) #19, !dbg !2078
  br label %157, !dbg !2079

152:                                              ; preds = %120, %124
  %153 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2080
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 76, !dbg !2082
  store i32 0, ptr addrspace(271) %154, align 4, !dbg !2083
  %155 = load i32, ptr addrspace(271) %29, align 4, !dbg !2084
  %156 = sitofp i32 %155 to float, !dbg !2085
  call void @StgPart_Animate(ptr noundef %153, float noundef %156, ptr noundef nonnull %1) #20, !dbg !2086
  br label %157

157:                                              ; preds = %152, %148
  br i1 %31, label %158, label %186, !dbg !2087

158:                                              ; preds = %157
    #dbg_value(ptr %106, !596, !DIExpression(), !2089)
    #dbg_value(ptr poison, !597, !DIExpression(), !2089)
  %159 = load i32, ptr %107, align 4, !dbg !2092
    #dbg_value(i32 %159, !598, !DIExpression(), !2089)
    #dbg_value(i32 %159, !599, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !2089)
  %160 = and i32 %159, 7, !dbg !2093
    #dbg_value(i32 %160, !598, !DIExpression(), !2089)
  %161 = icmp eq i32 %160, 0, !dbg !2094
  br i1 %161, label %198, label %162, !dbg !2095

162:                                              ; preds = %158
  %163 = and i32 %159, 512, !dbg !2096
    #dbg_value(i32 %163, !599, !DIExpression(), !2089)
  %164 = icmp eq i32 %163, 0, !dbg !2097
  %165 = select i1 %164, float 1.000000e+00, float 0x3FE6666660000000
    #dbg_value(float %165, !1902, !DIExpression(), !1924)
  %166 = and i32 %159, 1, !dbg !2098
  %167 = icmp eq i32 %166, 0, !dbg !2099
  br i1 %167, label %168, label %174, !dbg !2100

168:                                              ; preds = %162
  %169 = and i32 %159, 2, !dbg !2101
  %170 = icmp eq i32 %169, 0, !dbg !2102
  br i1 %170, label %171, label %178, !dbg !2103

171:                                              ; preds = %168
    #dbg_value(float %165, !1902, !DIExpression(), !1924)
  %172 = and i32 %159, 4, !dbg !2104
  %173 = icmp eq i32 %172, 0, !dbg !2104
  br i1 %173, label %174, label %182, !dbg !2104

174:                                              ; preds = %171, %162
  %175 = and i32 %112, 3, !dbg !2105
  %176 = icmp eq i32 %175, 0, !dbg !2108
  br i1 %176, label %177, label %198, !dbg !2109

177:                                              ; preds = %174
  call void @EftGndDust_SpawnDebris(ptr noundef nonnull %1, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %165) #19, !dbg !2110
  br label %198, !dbg !2112

178:                                              ; preds = %168
  %179 = and i32 %112, 3, !dbg !2113
  %180 = icmp eq i32 %179, 0, !dbg !2115
  br i1 %180, label %181, label %198, !dbg !2116

181:                                              ; preds = %178
  call void @EftGndDust_SpawnDebris(ptr noundef nonnull %1, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %165) #19, !dbg !2117
  br label %198, !dbg !2119

182:                                              ; preds = %171
  %183 = and i32 %112, 3, !dbg !2120
  %184 = icmp eq i32 %183, 0, !dbg !2122
  br i1 %184, label %185, label %198, !dbg !2123

185:                                              ; preds = %182
  call void @EftGndDust_SpawnDebris(ptr noundef nonnull %1, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef %165) #19, !dbg !2124
  br label %198, !dbg !2126

186:                                              ; preds = %157
  %187 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !2127
  call void @StgPart_GetPos(ptr noundef %187, ptr noundef nonnull %1) #19, !dbg !2128
  %188 = load i32, ptr addrspace(271) %110, align 4, !dbg !2129
  %189 = and i32 %188, 128, !dbg !2131
  %190 = icmp eq i32 %189, 0, !dbg !2132
  br i1 %190, label %198, label %191, !dbg !2133

191:                                              ; preds = %186
  %192 = load float, ptr %19, align 4, !dbg !2134
  %193 = fcmp olt float %192, 0.000000e+00, !dbg !2137
  %194 = load float, ptr %20, align 4
  %195 = fcmp ogt float %194, 0.000000e+00
  %196 = select i1 %193, i1 %195, i1 false, !dbg !2138
  br i1 %196, label %197, label %198, !dbg !2138

197:                                              ; preds = %191
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !2139
  %p32fix.1 = addrspacecast ptr addrspace(271) %21 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !2139
  call void @EftWater_AddSplashAt(ptr dead_on_return noundef nonnull %4, float noundef 3.000000e+00) #19, !dbg !2139
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !2139
  br label %198, !dbg !2141

198:                                              ; preds = %158, %177, %174, %181, %178, %185, %182, %186, %197, %191, %111
    #dbg_value(float poison, !1902, !DIExpression(), !1924)
  %199 = add nuw i32 %112, 1, !dbg !2142
    #dbg_value(i32 %199, !1907, !DIExpression(), !1924)
  %200 = load i32, ptr addrspace(271) %101, align 4, !dbg !2033
  %201 = icmp ult i32 %199, %200, !dbg !2143
  br i1 %201, label %111, label %202, !dbg !2144, !llvm.loop !2145

202:                                              ; preds = %68, %198, %44, %100, %22
    #dbg_value(float poison, !1902, !DIExpression(), !1924)
  %203 = add nuw i32 %23, 1, !dbg !2148
    #dbg_value(i32 %203, !1906, !DIExpression(), !1924)
  %204 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1939
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 68, !dbg !1940
  %206 = load i32, ptr addrspace(271) %205, align 4, !dbg !1940
  %207 = icmp ult i32 %203, %206, !dbg !2149
  br i1 %207, label %22, label %208, !dbg !2150, !llvm.loop !2151

208:                                              ; preds = %202, %13, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #17, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #17, !dbg !2154
  ret void, !dbg !2155
}

; Function Attrs: noimplicitfloat
declare !dbg !2156 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat nounwind willreturn memory(read)
declare !dbg !2195 dso_local i32 @StgNode_IsRigid(ptr noundef) local_unnamed_addr #11

; Function Attrs: noimplicitfloat
declare !dbg !2199 dso_local void @StgRigid_Release(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2200 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2203 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2206 dso_local void @StgPart_GetPos(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2209 dso_local i32 @StgRigid_Create(ptr noundef, float noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2212 dso_local void @StgRigid_Launch(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2215 dso_local void @StgRigid_GetMatrix(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2218 dso_local void @EftGndDust_SpawnDebris(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2221 dso_local void @EftWater_AddSplashAt(ptr dead_on_return noundef, float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #12

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_RequestChange() local_unnamed_addr #0 !dbg !2224 {
  %1 = tail call i32 @BtlStage_GetChangeTarget() #19, !dbg !2225
  %2 = tail call i32 @BtlLoad_RequestStageChange(i32 noundef %1) #19, !dbg !2226
  ret void, !dbg !2227
}

; Function Attrs: noimplicitfloat
declare !dbg !2228 dso_local i32 @BtlLoad_RequestStageChange(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2229 dso_local i32 @BtlStage_GetChangeTarget() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_BindPaths() local_unnamed_addr #0 !dbg !2230 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2233
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2234
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2235
    #dbg_value(ptr addrspace(271) %3, !2232, !DIExpression(), !2236)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !2237
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2237
  %6 = and i32 %5, -4, !dbg !2238
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %6, !dbg !2239
  store ptr addrspace(271) %7, ptr @gStgPaths, align 4, !dbg !2240
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2241
  tail call void @StgPathTable_Relocate(ptr noundef %8) #19, !dbg !2242
  ret void, !dbg !2243
}

; Function Attrs: noimplicitfloat
declare !dbg !2244 dso_local void @StgPathTable_Relocate(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlStage_PathStub() local_unnamed_addr #13 !dbg !2248 {
  ret void, !dbg !2249
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlStage_ClearPaths() local_unnamed_addr #14 !dbg !2250 {
  store ptr addrspace(271) null, ptr @gStgPaths, align 4, !dbg !2251
  ret void, !dbg !2252
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlStage_GetPathCount() local_unnamed_addr #9 !dbg !2253 {
  %1 = load ptr addrspace(271), ptr @gStgPaths, align 4, !dbg !2254
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2256
  br i1 %2, label %10, label %3, !dbg !2257

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !2258
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2258
  %6 = icmp eq i32 %5, 0, !dbg !2259
  br i1 %6, label %10, label %7, !dbg !2260

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !2261
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2263
  br label %10, !dbg !2264

10:                                               ; preds = %0, %3, %7
  %11 = phi i32 [ %9, %7 ], [ 0, %3 ], [ 0, %0 ], !dbg !2265
  ret i32 %11, !dbg !2266
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetPath(i32 noundef %0) local_unnamed_addr #9 !dbg !2267 {
    #dbg_value(i32 %0, !2272, !DIExpression(), !2277)
  %2 = load ptr addrspace(271), ptr @gStgPaths, align 4, !dbg !2278
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2279
  br i1 %3, label %13, label %4, !dbg !2280

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !2281
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2282
    #dbg_value(i32 %6, !2273, !DIExpression(), !2283)
    #dbg_value(ptr addrspace(271) poison, !2276, !DIExpression(), !2283)
  %7 = icmp slt i32 %0, %6, !dbg !2284
  br i1 %7, label %8, label %13, !dbg !2286

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !2287
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2288
    #dbg_value(ptr addrspace(271) %10, !2276, !DIExpression(), !2283)
  %11 = getelementptr inbounds %struct.StgPath, ptr addrspace(271) %10, i32 %0, !dbg !2289
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2291
  br label %13

13:                                               ; preds = %4, %1, %8
  %14 = phi ptr [ %12, %8 ], [ null, %1 ], [ null, %4 ], !dbg !2277
  ret ptr %14, !dbg !2292
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetPath0() local_unnamed_addr #9 !dbg !2293 {
    #dbg_value(i32 0, !2272, !DIExpression(), !2296)
  %1 = load ptr addrspace(271), ptr @gStgPaths, align 4, !dbg !2298
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2299
  br i1 %2, label %11, label %3, !dbg !2300

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !2301
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2302
    #dbg_value(i32 %5, !2273, !DIExpression(), !2303)
    #dbg_value(ptr addrspace(271) poison, !2276, !DIExpression(), !2303)
  %6 = icmp sgt i32 %5, 0, !dbg !2304
  br i1 %6, label %7, label %11, !dbg !2305

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !2306
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2307
    #dbg_value(ptr addrspace(271) %9, !2276, !DIExpression(), !2303)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2308
  br label %11

11:                                               ; preds = %0, %3, %7
  %12 = phi ptr [ %10, %7 ], [ null, %0 ], [ null, %3 ], !dbg !2296
  ret ptr %12, !dbg !2309
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Stg_CalcYaw(float noundef %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !2310 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2320
    #dbg_assign(i1 poison, !2318, !DIExpression(), !2320, ptr %5, !DIExpression(), !2321)
    #dbg_value(float %0, !2314, !DIExpression(), !2321)
    #dbg_value(float %1, !2315, !DIExpression(), !2321)
    #dbg_value(float %2, !2316, !DIExpression(), !2321)
    #dbg_value(float %3, !2317, !DIExpression(), !2321)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17, !dbg !2322
  %6 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 16) #19, !dbg !2323
  %7 = fsub float %0, %2, !dbg !2324
  store float %7, ptr %5, align 4, !dbg !2325, !DIAssignID !2326
    #dbg_assign(float %7, !2318, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2326, ptr %5, !DIExpression(), !2321)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2327
  store float 1.000000e+00, ptr %8, align 4, !dbg !2328, !DIAssignID !2329
    #dbg_assign(float 1.000000e+00, !2318, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2329, ptr %8, !DIExpression(), !2321)
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2330
  store float 1.000000e+00, ptr %9, align 4, !dbg !2331, !DIAssignID !2332
    #dbg_assign(float 1.000000e+00, !2318, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2332, ptr %9, !DIExpression(), !2321)
  %10 = fsub float %1, %3, !dbg !2333
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2334
  store float %10, ptr %11, align 4, !dbg !2335, !DIAssignID !2336
    #dbg_assign(float %10, !2318, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2336, ptr %11, !DIExpression(), !2321)
    #dbg_value(ptr %5, !2337, !DIExpression(), !2341)
  %12 = fmul float %7, %7, !dbg !2343
  %13 = fadd float %12, 1.000000e+00, !dbg !2344
  %14 = fmul float %10, %10, !dbg !2345
  %15 = fadd float %13, %14, !dbg !2346
  %16 = call float @Port_sqrtf(float noundef %15) #19, !dbg !2347
    #dbg_value(float %16, !2340, !DIExpression(), !2341)
  %17 = fcmp ogt float %16, 0.000000e+00, !dbg !2348
  br i1 %17, label %18, label %25, !dbg !2350

18:                                               ; preds = %4
  %19 = load float, ptr %5, align 4, !dbg !2351
  %20 = fdiv float %19, %16, !dbg !2353
  %21 = load float, ptr %8, align 4, !dbg !2354
  %22 = fdiv float %21, %16, !dbg !2355
  %23 = load float, ptr %11, align 4, !dbg !2356
  %24 = fdiv float %23, %16, !dbg !2357
  br label %25, !dbg !2358

25:                                               ; preds = %4, %18
  %26 = phi float [ %20, %18 ], [ 0.000000e+00, %4 ], !dbg !2359
  %27 = phi float [ %22, %18 ], [ 0.000000e+00, %4 ], !dbg !2359
  %28 = phi float [ %24, %18 ], [ 0.000000e+00, %4 ], !dbg !2359
  store float %26, ptr %5, align 4, !dbg !2359, !DIAssignID !2360
    #dbg_assign(float %26, !2318, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2360, ptr %5, !DIExpression(), !2321)
  store float %27, ptr %8, align 4, !dbg !2359, !DIAssignID !2361
    #dbg_assign(float %27, !2318, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2361, ptr %8, !DIExpression(), !2321)
  store float %28, ptr %11, align 4, !dbg !2359, !DIAssignID !2362
    #dbg_assign(float %28, !2318, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2362, ptr %11, !DIExpression(), !2321)
  %29 = call float @Port_atan2f(float noundef %26, float noundef %28) #19, !dbg !2363
  %30 = fadd float %29, 0xC00921FB40000000, !dbg !2364
    #dbg_value(float %30, !2319, !DIExpression(), !2321)
  %31 = fcmp ogt float %30, 0x400921FB40000000, !dbg !2365
  %32 = fadd float %30, 0xC01921FB40000000, !dbg !2367
  %33 = select i1 %31, float %32, float %30, !dbg !2367
    #dbg_value(float %33, !2319, !DIExpression(), !2321)
  %34 = fcmp olt float %33, 0xC00921FB40000000, !dbg !2368
  %35 = fadd float %33, 0x401921FB40000000, !dbg !2370
  %36 = select i1 %34, float %35, float %33, !dbg !2370
    #dbg_value(float %36, !2319, !DIExpression(), !2321)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17, !dbg !2371
  ret float %36, !dbg !2372
}

; Function Attrs: noimplicitfloat
declare !dbg !2373 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlStage_BindMef() local_unnamed_addr #7 !dbg !2375 {
  %1 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2380
    #dbg_value(ptr addrspace(271) %1, !2377, !DIExpression(), !2381)
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2382
  br i1 %2, label %87, label %3, !dbg !2384

3:                                                ; preds = %0
  %4 = load i32, ptr addrspace(271) %1, align 4, !dbg !2385
  %5 = icmp eq i32 %4, 809911629, !dbg !2386
  br i1 %5, label %6, label %87, !dbg !2387

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !2388
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2388
  %9 = ptrtoint ptr addrspace(271) %8 to i32, !dbg !2390
  %10 = getelementptr inbounds i8, ptr addrspace(271) %1, i32 %9, !dbg !2391
  store ptr addrspace(271) %10, ptr addrspace(271) %7, align 4, !dbg !2392
  %11 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2393
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !2394
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2394
  %14 = ptrtoint ptr addrspace(271) %13 to i32, !dbg !2395
  %15 = getelementptr inbounds i8, ptr addrspace(271) %1, i32 %14, !dbg !2396
  store ptr addrspace(271) %15, ptr addrspace(271) %12, align 4, !dbg !2397
  %16 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2398
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 28, !dbg !2399
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !2399
  %19 = ptrtoint ptr addrspace(271) %18 to i32, !dbg !2400
  %20 = getelementptr inbounds i8, ptr addrspace(271) %1, i32 %19, !dbg !2401
  store ptr addrspace(271) %20, ptr addrspace(271) %17, align 4, !dbg !2402
    #dbg_value(i32 0, !2379, !DIExpression(), !2381)
  %21 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2403
    #dbg_value(ptr addrspace(271) poison, !2378, !DIExpression(), !2381)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !2404
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2404
  %24 = icmp sgt i32 %23, 0, !dbg !2406
  br i1 %24, label %25, label %43, !dbg !2407

25:                                               ; preds = %6
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !2408
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2409
    #dbg_value(ptr addrspace(271) %27, !2378, !DIExpression(), !2381)
  br label %28, !dbg !2410

28:                                               ; preds = %25, %28
  %29 = phi i32 [ %37, %28 ], [ 0, %25 ]
  %30 = phi ptr addrspace(271) [ %38, %28 ], [ %27, %25 ]
    #dbg_value(i32 %29, !2379, !DIExpression(), !2381)
    #dbg_value(ptr addrspace(271) %30, !2378, !DIExpression(), !2381)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !2411
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2411
  %33 = fneg float %32, !dbg !2413
  store float %33, ptr addrspace(271) %31, align 4, !dbg !2414
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !2415
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2415
  %36 = fneg float %35, !dbg !2416
  store float %36, ptr addrspace(271) %34, align 4, !dbg !2417
  %37 = add nuw nsw i32 %29, 1, !dbg !2418
    #dbg_value(i32 %37, !2379, !DIExpression(), !2381)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 48, !dbg !2419
    #dbg_value(ptr addrspace(271) %38, !2378, !DIExpression(), !2381)
  %39 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2420
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !2404
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2404
  %42 = icmp slt i32 %37, %41, !dbg !2421
  br i1 %42, label %28, label %43, !dbg !2422, !llvm.loop !2423

43:                                               ; preds = %28, %6
  %44 = phi ptr addrspace(271) [ %21, %6 ], [ %39, %28 ], !dbg !2425
    #dbg_value(ptr addrspace(271) poison, !2378, !DIExpression(), !2381)
    #dbg_value(i32 0, !2379, !DIExpression(), !2381)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !2427
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2427
  %47 = icmp sgt i32 %46, 0, !dbg !2428
  br i1 %47, label %48, label %66, !dbg !2429

48:                                               ; preds = %43
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 20, !dbg !2430
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !2431
    #dbg_value(ptr addrspace(271) %50, !2378, !DIExpression(), !2381)
  br label %51, !dbg !2432

51:                                               ; preds = %48, %51
  %52 = phi i32 [ %60, %51 ], [ 0, %48 ]
  %53 = phi ptr addrspace(271) [ %61, %51 ], [ %50, %48 ]
    #dbg_value(i32 %52, !2379, !DIExpression(), !2381)
    #dbg_value(ptr addrspace(271) %53, !2378, !DIExpression(), !2381)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !2433
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !2433
  %56 = fneg float %55, !dbg !2435
  store float %56, ptr addrspace(271) %54, align 4, !dbg !2436
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !2437
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !2437
  %59 = fneg float %58, !dbg !2438
  store float %59, ptr addrspace(271) %57, align 4, !dbg !2439
  %60 = add nuw nsw i32 %52, 1, !dbg !2440
    #dbg_value(i32 %60, !2379, !DIExpression(), !2381)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 48, !dbg !2441
    #dbg_value(ptr addrspace(271) %61, !2378, !DIExpression(), !2381)
  %62 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2425
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !2427
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2427
  %65 = icmp slt i32 %60, %64, !dbg !2442
  br i1 %65, label %51, label %66, !dbg !2443, !llvm.loop !2444

66:                                               ; preds = %51, %43
  %67 = phi ptr addrspace(271) [ %44, %43 ], [ %62, %51 ], !dbg !2446
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 28, !dbg !2448
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !2449
    #dbg_value(ptr addrspace(271) %69, !2378, !DIExpression(), !2381)
    #dbg_value(i32 0, !2379, !DIExpression(), !2381)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 24, !dbg !2450
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !2450
  %72 = icmp sgt i32 %71, 0, !dbg !2451
  br i1 %72, label %73, label %87, !dbg !2452

73:                                               ; preds = %66, %73
  %74 = phi i32 [ %82, %73 ], [ 0, %66 ]
    #dbg_value(i32 %74, !2379, !DIExpression(), !2381)
  %75 = getelementptr inbounds nuw %struct.StgMefPoint, ptr addrspace(271) %69, i32 %74, !dbg !2453
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !2455
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !2455
  %78 = fneg float %77, !dbg !2456
  store float %78, ptr addrspace(271) %76, align 4, !dbg !2457
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 8, !dbg !2458
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !2458
  %81 = fneg float %80, !dbg !2459
  store float %81, ptr addrspace(271) %79, align 4, !dbg !2460
  %82 = add nuw nsw i32 %74, 1, !dbg !2461
    #dbg_value(i32 %82, !2379, !DIExpression(), !2381)
  %83 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !2446
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 24, !dbg !2450
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !2450
  %86 = icmp slt i32 %82, %85, !dbg !2462
  br i1 %86, label %73, label %87, !dbg !2463, !llvm.loop !2464

87:                                               ; preds = %73, %66, %3, %0
  ret void, !dbg !2467
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlStage_BindData(ptr noundef writeonly captures(none) %0, ptr noundef %1) local_unnamed_addr #7 !dbg !2468 {
    #dbg_value(ptr %0, !2474, !DIExpression(), !2478)
    #dbg_value(ptr %1, !2475, !DIExpression(), !2478)
  %3 = icmp eq ptr %1, null, !dbg !2479
  br i1 %3, label %295, label %4, !dbg !2481

4:                                                ; preds = %2
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2482
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2484
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !2485
  %7 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2486
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !2487
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2488
    #dbg_value(ptr addrspace(271) %9, !2476, !DIExpression(), !2478)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2489
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2489
  %12 = ptrtoint ptr addrspace(271) %11 to i32, !dbg !2490
  %13 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %12, !dbg !2491
  store ptr addrspace(271) %13, ptr addrspace(271) %10, align 4, !dbg !2492
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !2493
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2493
  %16 = ptrtoint ptr addrspace(271) %15 to i32, !dbg !2494
  %17 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %16, !dbg !2495
  store ptr addrspace(271) %17, ptr addrspace(271) %14, align 4, !dbg !2496
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 140, !dbg !2497
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2497
  %20 = ptrtoint ptr addrspace(271) %19 to i32, !dbg !2498
  %21 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %20, !dbg !2499
  store ptr addrspace(271) %21, ptr addrspace(271) %18, align 4, !dbg !2500
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !2501
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2501
  %24 = ptrtoint ptr addrspace(271) %23 to i32, !dbg !2502
  %25 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %24, !dbg !2503
  store ptr addrspace(271) %25, ptr addrspace(271) %22, align 4, !dbg !2504
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !2505
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2505
  %28 = ptrtoint ptr addrspace(271) %27 to i32, !dbg !2506
  %29 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %28, !dbg !2507
  store ptr addrspace(271) %29, ptr addrspace(271) %26, align 4, !dbg !2508
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !2509
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2509
  %32 = ptrtoint ptr addrspace(271) %31 to i32, !dbg !2510
  %33 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %32, !dbg !2511
  store ptr addrspace(271) %33, ptr addrspace(271) %30, align 4, !dbg !2512
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !2513
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2513
  %36 = ptrtoint ptr addrspace(271) %35 to i32, !dbg !2514
  %37 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %36, !dbg !2515
  store ptr addrspace(271) %37, ptr addrspace(271) %34, align 4, !dbg !2516
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !2517
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2517
  %40 = ptrtoint ptr addrspace(271) %39 to i32, !dbg !2518
  %41 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %40, !dbg !2519
  store ptr addrspace(271) %41, ptr addrspace(271) %38, align 4, !dbg !2520
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !2521
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !2521
  %44 = ptrtoint ptr addrspace(271) %43 to i32, !dbg !2522
  %45 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %44, !dbg !2523
  store ptr addrspace(271) %45, ptr addrspace(271) %42, align 4, !dbg !2524
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !2525
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !2525
  %48 = ptrtoint ptr addrspace(271) %47 to i32, !dbg !2526
  %49 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %48, !dbg !2527
  store ptr addrspace(271) %49, ptr addrspace(271) %46, align 4, !dbg !2528
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !2529
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2529
  %52 = ptrtoint ptr addrspace(271) %51 to i32, !dbg !2530
  %53 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %52, !dbg !2531
  store ptr addrspace(271) %53, ptr addrspace(271) %50, align 4, !dbg !2532
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 148, !dbg !2533
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !2533
  %56 = ptrtoint ptr addrspace(271) %55 to i32, !dbg !2534
  %57 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %56, !dbg !2535
  store ptr addrspace(271) %57, ptr addrspace(271) %54, align 4, !dbg !2536
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 164, !dbg !2537
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2537
  %60 = ptrtoint ptr addrspace(271) %59 to i32, !dbg !2538
  %61 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %60, !dbg !2539
  store ptr addrspace(271) %61, ptr addrspace(271) %58, align 4, !dbg !2540
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 156, !dbg !2541
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !2541
  %64 = ptrtoint ptr addrspace(271) %63 to i32, !dbg !2542
  %65 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %64, !dbg !2543
  store ptr addrspace(271) %65, ptr addrspace(271) %62, align 4, !dbg !2544
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 100, !dbg !2545
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2545
  %68 = ptrtoint ptr addrspace(271) %67 to i32, !dbg !2546
  %69 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %68, !dbg !2547
  store ptr addrspace(271) %69, ptr addrspace(271) %66, align 4, !dbg !2548
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 108, !dbg !2549
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !2549
  %72 = ptrtoint ptr addrspace(271) %71 to i32, !dbg !2550
  %73 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %72, !dbg !2551
  store ptr addrspace(271) %73, ptr addrspace(271) %70, align 4, !dbg !2552
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116, !dbg !2553
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !2553
  %76 = ptrtoint ptr addrspace(271) %75 to i32, !dbg !2554
  %77 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %76, !dbg !2555
  store ptr addrspace(271) %77, ptr addrspace(271) %74, align 4, !dbg !2556
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 92, !dbg !2557
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !2557
  %80 = ptrtoint ptr addrspace(271) %79 to i32, !dbg !2558
  %81 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %80, !dbg !2559
  store ptr addrspace(271) %81, ptr addrspace(271) %78, align 4, !dbg !2560
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 124, !dbg !2561
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !2561
  %84 = ptrtoint ptr addrspace(271) %83 to i32, !dbg !2562
  %85 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %84, !dbg !2563
  store ptr addrspace(271) %85, ptr addrspace(271) %82, align 4, !dbg !2564
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 132, !dbg !2565
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !2565
  %88 = ptrtoint ptr addrspace(271) %87 to i32, !dbg !2566
  %89 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %88, !dbg !2567
  store ptr addrspace(271) %89, ptr addrspace(271) %86, align 4, !dbg !2568
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !2569
  %92 = icmp sgt i32 %91, 0, !dbg !2571
  br i1 %92, label %97, label %93, !dbg !2572

93:                                               ; preds = %97, %4
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !2573
  %96 = icmp sgt i32 %95, 0, !dbg !2575
  br i1 %96, label %116, label %112, !dbg !2576

97:                                               ; preds = %4, %97
  %98 = phi i32 [ %109, %97 ], [ 0, %4 ]
    #dbg_value(i32 %98, !2477, !DIExpression(), !2478)
  %99 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2577
  %100 = getelementptr inbounds nuw %struct.StgObjDef, ptr addrspace(271) %99, i32 %98, !dbg !2579
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 36, !dbg !2580
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !2580
  %103 = fneg float %102, !dbg !2581
  store float %103, ptr addrspace(271) %101, align 4, !dbg !2582
  %104 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2583
  %105 = getelementptr inbounds nuw %struct.StgObjDef, ptr addrspace(271) %104, i32 %98, !dbg !2584
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 40, !dbg !2585
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !2585
  %108 = fneg float %107, !dbg !2586
  store float %108, ptr addrspace(271) %106, align 4, !dbg !2587
  %109 = add nuw nsw i32 %98, 1, !dbg !2588
    #dbg_value(i32 %109, !2477, !DIExpression(), !2478)
  %110 = load i32, ptr addrspace(271) %90, align 4, !dbg !2569
  %111 = icmp slt i32 %109, %110, !dbg !2589
  br i1 %111, label %97, label %93, !dbg !2590, !llvm.loop !2591

112:                                              ; preds = %116, %93
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !2594
  %115 = icmp sgt i32 %114, 0, !dbg !2596
  br i1 %115, label %130, label %126, !dbg !2597

116:                                              ; preds = %93, %116
  %117 = phi i32 [ %123, %116 ], [ 0, %93 ]
    #dbg_value(i32 %117, !2477, !DIExpression(), !2478)
  %118 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2598
  %119 = getelementptr inbounds nuw %struct.StgEnv, ptr addrspace(271) %118, i32 %117, !dbg !2600
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 8, !dbg !2601
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !2601
  %122 = fneg float %121, !dbg !2602
  store float %122, ptr addrspace(271) %120, align 4, !dbg !2603
  %123 = add nuw nsw i32 %117, 1, !dbg !2604
    #dbg_value(i32 %123, !2477, !DIExpression(), !2478)
  %124 = load i32, ptr addrspace(271) %94, align 4, !dbg !2573
  %125 = icmp slt i32 %123, %124, !dbg !2605
  br i1 %125, label %116, label %112, !dbg !2606, !llvm.loop !2607

126:                                              ; preds = %130, %112
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !2610
  %129 = icmp sgt i32 %128, 0, !dbg !2612
  br i1 %129, label %159, label %155, !dbg !2613

130:                                              ; preds = %112, %130
  %131 = phi i32 [ %152, %130 ], [ 0, %112 ]
    #dbg_value(i32 %131, !2477, !DIExpression(), !2478)
  %132 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2614
  %133 = getelementptr inbounds nuw %struct.StgLight, ptr addrspace(271) %132, i32 %131, !dbg !2616
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 4, !dbg !2617
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !2617
  %136 = fneg float %135, !dbg !2618
  store float %136, ptr addrspace(271) %134, align 4, !dbg !2619
  %137 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2620
  %138 = getelementptr inbounds nuw %struct.StgLight, ptr addrspace(271) %137, i32 %131, !dbg !2621
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8, !dbg !2622
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !2622
  %141 = fneg float %140, !dbg !2623
  store float %141, ptr addrspace(271) %139, align 4, !dbg !2624
  %142 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2625
  %143 = getelementptr inbounds nuw %struct.StgLight, ptr addrspace(271) %142, i32 %131, !dbg !2626
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 20, !dbg !2627
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !2627
  %146 = fneg float %145, !dbg !2628
  store float %146, ptr addrspace(271) %144, align 4, !dbg !2629
  %147 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2630
  %148 = getelementptr inbounds nuw %struct.StgLight, ptr addrspace(271) %147, i32 %131, !dbg !2631
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 24, !dbg !2632
  %150 = load float, ptr addrspace(271) %149, align 4, !dbg !2632
  %151 = fneg float %150, !dbg !2633
  store float %151, ptr addrspace(271) %149, align 4, !dbg !2634
  %152 = add nuw nsw i32 %131, 1, !dbg !2635
    #dbg_value(i32 %152, !2477, !DIExpression(), !2478)
  %153 = load i32, ptr addrspace(271) %113, align 4, !dbg !2594
  %154 = icmp slt i32 %152, %153, !dbg !2636
  br i1 %154, label %130, label %126, !dbg !2637, !llvm.loop !2638

155:                                              ; preds = %159, %126
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !2641
  %158 = icmp sgt i32 %157, 0, !dbg !2643
  br i1 %158, label %178, label %174, !dbg !2644

159:                                              ; preds = %126, %159
  %160 = phi i32 [ %171, %159 ], [ 0, %126 ]
    #dbg_value(i32 %160, !2477, !DIExpression(), !2478)
  %161 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2645
  %162 = getelementptr inbounds nuw %struct.StgVec, ptr addrspace(271) %161, i32 %160, !dbg !2647
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 4, !dbg !2648
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !2648
  %165 = fneg float %164, !dbg !2649
  store float %165, ptr addrspace(271) %163, align 4, !dbg !2650
  %166 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2651
  %167 = getelementptr inbounds nuw %struct.StgVec, ptr addrspace(271) %166, i32 %160, !dbg !2652
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 8, !dbg !2653
  %169 = load float, ptr addrspace(271) %168, align 4, !dbg !2653
  %170 = fneg float %169, !dbg !2654
  store float %170, ptr addrspace(271) %168, align 4, !dbg !2655
  %171 = add nuw nsw i32 %160, 1, !dbg !2656
    #dbg_value(i32 %171, !2477, !DIExpression(), !2478)
  %172 = load i32, ptr addrspace(271) %127, align 4, !dbg !2610
  %173 = icmp slt i32 %171, %172, !dbg !2657
  br i1 %173, label %159, label %155, !dbg !2658, !llvm.loop !2659

174:                                              ; preds = %178, %155
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !2662
  %177 = icmp sgt i32 %176, 0, !dbg !2664
  br i1 %177, label %207, label %203, !dbg !2665

178:                                              ; preds = %155, %178
  %179 = phi i32 [ %200, %178 ], [ 0, %155 ]
    #dbg_value(i32 %179, !2477, !DIExpression(), !2478)
  %180 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2666
  %181 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %180, i32 %179, !dbg !2668
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 4, !dbg !2669
  %183 = load float, ptr addrspace(271) %182, align 4, !dbg !2669
  %184 = fneg float %183, !dbg !2670
  store float %184, ptr addrspace(271) %182, align 4, !dbg !2671
  %185 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2672
  %186 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %185, i32 %179, !dbg !2673
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 8, !dbg !2674
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !2674
  %189 = fneg float %188, !dbg !2675
  store float %189, ptr addrspace(271) %187, align 4, !dbg !2676
  %190 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2677
  %191 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %190, i32 %179, !dbg !2678
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 20, !dbg !2679
  %193 = load float, ptr addrspace(271) %192, align 4, !dbg !2679
  %194 = fneg float %193, !dbg !2680
  store float %194, ptr addrspace(271) %192, align 4, !dbg !2681
  %195 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2682
  %196 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %195, i32 %179, !dbg !2683
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 24, !dbg !2684
  %198 = load float, ptr addrspace(271) %197, align 4, !dbg !2684
  %199 = fneg float %198, !dbg !2685
  store float %199, ptr addrspace(271) %197, align 4, !dbg !2686
  %200 = add nuw nsw i32 %179, 1, !dbg !2687
    #dbg_value(i32 %200, !2477, !DIExpression(), !2478)
  %201 = load i32, ptr addrspace(271) %156, align 4, !dbg !2641
  %202 = icmp slt i32 %200, %201, !dbg !2688
  br i1 %202, label %178, label %174, !dbg !2689, !llvm.loop !2690

203:                                              ; preds = %207, %174
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !2693
  %206 = icmp sgt i32 %205, 0, !dbg !2695
  br i1 %206, label %236, label %232, !dbg !2696

207:                                              ; preds = %174, %207
  %208 = phi i32 [ %229, %207 ], [ 0, %174 ]
    #dbg_value(i32 %208, !2477, !DIExpression(), !2478)
  %209 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2697
  %210 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %209, i32 %208, !dbg !2699
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 4, !dbg !2700
  %212 = load float, ptr addrspace(271) %211, align 4, !dbg !2700
  %213 = fneg float %212, !dbg !2701
  store float %213, ptr addrspace(271) %211, align 4, !dbg !2702
  %214 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2703
  %215 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %214, i32 %208, !dbg !2704
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 8, !dbg !2705
  %217 = load float, ptr addrspace(271) %216, align 4, !dbg !2705
  %218 = fneg float %217, !dbg !2706
  store float %218, ptr addrspace(271) %216, align 4, !dbg !2707
  %219 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2708
  %220 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %219, i32 %208, !dbg !2709
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 20, !dbg !2710
  %222 = load float, ptr addrspace(271) %221, align 4, !dbg !2710
  %223 = fneg float %222, !dbg !2711
  store float %223, ptr addrspace(271) %221, align 4, !dbg !2712
  %224 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2713
  %225 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %224, i32 %208, !dbg !2714
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 24, !dbg !2715
  %227 = load float, ptr addrspace(271) %226, align 4, !dbg !2715
  %228 = fneg float %227, !dbg !2716
  store float %228, ptr addrspace(271) %226, align 4, !dbg !2717
  %229 = add nuw nsw i32 %208, 1, !dbg !2718
    #dbg_value(i32 %229, !2477, !DIExpression(), !2478)
  %230 = load i32, ptr addrspace(271) %175, align 4, !dbg !2662
  %231 = icmp slt i32 %229, %230, !dbg !2719
  br i1 %231, label %207, label %203, !dbg !2720, !llvm.loop !2721

232:                                              ; preds = %236, %203
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %234 = load i32, ptr addrspace(271) %233, align 4, !dbg !2724
  %235 = icmp sgt i32 %234, 0, !dbg !2726
  br i1 %235, label %265, label %261, !dbg !2727

236:                                              ; preds = %203, %236
  %237 = phi i32 [ %258, %236 ], [ 0, %203 ]
    #dbg_value(i32 %237, !2477, !DIExpression(), !2478)
  %238 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2728
  %239 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %238, i32 %237, !dbg !2730
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 4, !dbg !2731
  %241 = load float, ptr addrspace(271) %240, align 4, !dbg !2731
  %242 = fneg float %241, !dbg !2732
  store float %242, ptr addrspace(271) %240, align 4, !dbg !2733
  %243 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2734
  %244 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %243, i32 %237, !dbg !2735
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 8, !dbg !2736
  %246 = load float, ptr addrspace(271) %245, align 4, !dbg !2736
  %247 = fneg float %246, !dbg !2737
  store float %247, ptr addrspace(271) %245, align 4, !dbg !2738
  %248 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2739
  %249 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %248, i32 %237, !dbg !2740
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 20, !dbg !2741
  %251 = load float, ptr addrspace(271) %250, align 4, !dbg !2741
  %252 = fneg float %251, !dbg !2742
  store float %252, ptr addrspace(271) %250, align 4, !dbg !2743
  %253 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2744
  %254 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %253, i32 %237, !dbg !2745
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 24, !dbg !2746
  %256 = load float, ptr addrspace(271) %255, align 4, !dbg !2746
  %257 = fneg float %256, !dbg !2747
  store float %257, ptr addrspace(271) %255, align 4, !dbg !2748
  %258 = add nuw nsw i32 %237, 1, !dbg !2749
    #dbg_value(i32 %258, !2477, !DIExpression(), !2478)
  %259 = load i32, ptr addrspace(271) %204, align 4, !dbg !2693
  %260 = icmp slt i32 %258, %259, !dbg !2750
  br i1 %260, label %236, label %232, !dbg !2751, !llvm.loop !2752

261:                                              ; preds = %265, %232
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88
    #dbg_value(i32 0, !2477, !DIExpression(), !2478)
  %263 = load i32, ptr addrspace(271) %262, align 4, !dbg !2755
  %264 = icmp sgt i32 %263, 0, !dbg !2757
  br i1 %264, label %280, label %295, !dbg !2758

265:                                              ; preds = %232, %265
  %266 = phi i32 [ %277, %265 ], [ 0, %232 ]
    #dbg_value(i32 %266, !2477, !DIExpression(), !2478)
  %267 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2759
  %268 = getelementptr inbounds nuw %struct.StgRec18, ptr addrspace(271) %267, i32 %266, !dbg !2761
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 4, !dbg !2762
  %270 = load float, ptr addrspace(271) %269, align 4, !dbg !2762
  %271 = fneg float %270, !dbg !2763
  store float %271, ptr addrspace(271) %269, align 4, !dbg !2764
  %272 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2765
  %273 = getelementptr inbounds nuw %struct.StgRec18, ptr addrspace(271) %272, i32 %266, !dbg !2766
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 8, !dbg !2767
  %275 = load float, ptr addrspace(271) %274, align 4, !dbg !2767
  %276 = fneg float %275, !dbg !2768
  store float %276, ptr addrspace(271) %274, align 4, !dbg !2769
  %277 = add nuw nsw i32 %266, 1, !dbg !2770
    #dbg_value(i32 %277, !2477, !DIExpression(), !2478)
  %278 = load i32, ptr addrspace(271) %233, align 4, !dbg !2724
  %279 = icmp slt i32 %277, %278, !dbg !2771
  br i1 %279, label %265, label %261, !dbg !2772, !llvm.loop !2773

280:                                              ; preds = %261, %280
  %281 = phi i32 [ %292, %280 ], [ 0, %261 ]
    #dbg_value(i32 %281, !2477, !DIExpression(), !2478)
  %282 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !2776
  %283 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %282, i32 %281, !dbg !2778
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 4, !dbg !2779
  %285 = load float, ptr addrspace(271) %284, align 4, !dbg !2779
  %286 = fneg float %285, !dbg !2780
  store float %286, ptr addrspace(271) %284, align 4, !dbg !2781
  %287 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !2782
  %288 = getelementptr inbounds nuw %struct.StgPlace, ptr addrspace(271) %287, i32 %281, !dbg !2783
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 8, !dbg !2784
  %290 = load float, ptr addrspace(271) %289, align 4, !dbg !2784
  %291 = fneg float %290, !dbg !2785
  store float %291, ptr addrspace(271) %289, align 4, !dbg !2786
  %292 = add nuw nsw i32 %281, 1, !dbg !2787
    #dbg_value(i32 %292, !2477, !DIExpression(), !2478)
  %293 = load i32, ptr addrspace(271) %262, align 4, !dbg !2755
  %294 = icmp slt i32 %292, %293, !dbg !2788
  br i1 %294, label %280, label %295, !dbg !2789, !llvm.loop !2790

295:                                              ; preds = %280, %261, %2
  ret void, !dbg !2793
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_BindFile(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2794 {
    #dbg_value(ptr %0, !2798, !DIExpression(), !2803)
    #dbg_value(ptr addrspace(271) poison, !2799, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2803)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2804
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2804
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2806
  br i1 %4, label %5, label %33, !dbg !2807

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2808
    #dbg_value(ptr addrspace(271) %6, !2799, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2803)
    #dbg_value(ptr addrspace(271) %6, !2799, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2803)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !2809
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2811
    #dbg_value(ptr addrspace(271) %8, !2800, !DIExpression(), !2803)
  store ptr addrspace(271) null, ptr @gBtlStageFxRes, align 4, !dbg !2812
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2813
  br i1 %9, label %33, label %10, !dbg !2815

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2816
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2816
  %13 = and i32 %12, -4, !dbg !2817
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %13, !dbg !2818
    #dbg_value(ptr addrspace(271) %14, !2801, !DIExpression(), !2803)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 76, !dbg !2819
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2819
    #dbg_value(i32 %16, !2802, !DIExpression(DW_OP_constu, 2, DW_OP_shr, DW_OP_constu, 4, DW_OP_mul, DW_OP_stack_value), !2803)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !2820
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2820
  %19 = icmp eq i32 %18, %16, !dbg !2822
  br i1 %19, label %23, label %20, !dbg !2823

20:                                               ; preds = %10
  %21 = and i32 %16, -4, !dbg !2824
    #dbg_value(i32 %21, !2802, !DIExpression(), !2803)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %21, !dbg !2825
  store ptr addrspace(271) %22, ptr @gBtlStageFxRes, align 4, !dbg !2827
  br label %23, !dbg !2828

23:                                               ; preds = %20, %10
  %24 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2829
  tail call void @BtlStage_BindData(ptr noundef nonnull %0, ptr noundef %24) #20, !dbg !2830
  tail call void @BtlStage_BindMef() #20, !dbg !2831
  %25 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2832
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 36, !dbg !2834
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !2835
    #dbg_value(ptr addrspace(271) %27, !2232, !DIExpression(), !2836)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 96, !dbg !2837
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2837
  %30 = and i32 %29, -4, !dbg !2838
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 %30, !dbg !2839
  store ptr addrspace(271) %31, ptr @gStgPaths, align 4, !dbg !2840
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !2841
  tail call void @StgPathTable_Relocate(ptr noundef %32) #19, !dbg !2842
  br label %33, !dbg !2843

33:                                               ; preds = %1, %23, %5
  ret void, !dbg !2844
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStage_GetWaterLevel(ptr noundef writeonly captures(none) initializes((0, 4)) %0) local_unnamed_addr #0 !dbg !2845 {
    #dbg_value(ptr %0, !2849, !DIExpression(), !2854)
  %2 = tail call i32 @BtlStage_IsReady() #19, !dbg !2855
  %3 = icmp eq i32 %2, 0, !dbg !2856
  br i1 %3, label %22, label %4, !dbg !2857

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2858
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2859
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2860
    #dbg_value(ptr addrspace(271) %7, !2850, !DIExpression(), !2861)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2862
  br i1 %8, label %22, label %9, !dbg !2864

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !2865
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2866
    #dbg_value(ptr addrspace(271) %11, !2853, !DIExpression(), !2861)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !2867
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2867
  %14 = and i32 %13, 2, !dbg !2869
  %15 = icmp eq i32 %14, 0, !dbg !2870
  br i1 %15, label %19, label %16, !dbg !2871

16:                                               ; preds = %9
  store i32 1, ptr @gStgHasWater, align 4, !dbg !2872
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !2874
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2875
  br label %20, !dbg !2876

19:                                               ; preds = %9
  store i32 0, ptr @gStgHasWater, align 4, !dbg !2877
  br label %20

20:                                               ; preds = %16, %19
  %21 = phi float [ 0.000000e+00, %19 ], [ %18, %16 ], !dbg !2879
  store float %21, ptr @gStgWaterY, align 4, !dbg !2879
  br label %22

22:                                               ; preds = %1, %20, %4
  %23 = load float, ptr @gStgWaterY, align 4, !dbg !2854
  store float %23, ptr %0, align 4, !dbg !2854
  %24 = load i32, ptr @gStgHasWater, align 4, !dbg !2854
  ret i32 %24, !dbg !2880
}

; Function Attrs: noimplicitfloat
declare !dbg !2881 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStage_ProbeGround(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !2882 {
  %4 = alloca %struct.StgBox, align 4, !DIAssignID !2908
    #dbg_assign(i1 poison, !2890, !DIExpression(), !2908, ptr %4, !DIExpression(), !2909)
  %5 = alloca %struct.StgVec16, align 16, !DIAssignID !2910
    #dbg_assign(i1 poison, !2897, !DIExpression(), !2910, ptr %5, !DIExpression(), !2909)
    #dbg_value(i32 %0, !2887, !DIExpression(), !2909)
    #dbg_value(ptr %1, !2888, !DIExpression(), !2909)
    #dbg_value(ptr %2, !2889, !DIExpression(), !2909)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !2911
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17, !dbg !2912
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %5, ptr noundef nonnull align 16 dereferenceable(16) @__const.BtlStage_ProbeGround.ext, i64 16, i1 false), !dbg !2913, !DIAssignID !2914
    #dbg_assign(i1 poison, !2897, !DIExpression(), !2914, ptr %5, !DIExpression(), !2909)
    #dbg_value(ptr addrspace(271) poison, !2905, !DIExpression(), !2909)
  %6 = tail call i32 @BtlStage_IsReady() #19, !dbg !2915
  %7 = icmp eq i32 %6, 0, !dbg !2917
  br i1 %7, label %20, label %8, !dbg !2918

8:                                                ; preds = %3
  %9 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 48) #19, !dbg !2919
  %10 = tail call i32 @BtlStage_FindZoneNear(i32 noundef %0, ptr noundef %1) #19, !dbg !2920
    #dbg_value(i32 %10, !2907, !DIExpression(), !2909)
  %11 = load float, ptr %1, align 4, !dbg !2921
  store float %11, ptr %2, align 4, !dbg !2922
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2923
  %13 = load float, ptr %12, align 4, !dbg !2924
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2925
  store float %13, ptr %14, align 4, !dbg !2926
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2927
  %16 = load float, ptr %15, align 4, !dbg !2928
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2929
  store float %16, ptr %17, align 4, !dbg !2930
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %4, ptr noundef nonnull %1, ptr noundef nonnull %5) #19, !dbg !2931
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2932
  %19 = load float, ptr %18, align 4, !dbg !2932
  call void @StgGround_Probe(i32 noundef %10, ptr noundef nonnull %4, ptr noundef nonnull %2, float noundef %19) #19, !dbg !2933
  br label %20, !dbg !2934

20:                                               ; preds = %3, %8
  %21 = phi i32 [ %10, %8 ], [ %0, %3 ], !dbg !2909
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17, !dbg !2935
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !2935
  ret i32 %21, !dbg !2936
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #12

; Function Attrs: noimplicitfloat
declare !dbg !2937 dso_local i32 @BtlStage_FindZoneNear(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2940 dso_local void @ColBox_SetCenterHalf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2945 dso_local void @StgGround_Probe(i32 noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStage_GetStartPlace(i32 noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2948 {
  %5 = alloca %struct.StgGroundHit, align 4, !DIAssignID !2962
    #dbg_assign(i1 poison, !308, !DIExpression(), !2962, ptr %5, !DIExpression(), !2963)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2967
  %7 = alloca %struct.StgGroundHit, align 4, !DIAssignID !2968
    #dbg_assign(i1 poison, !2956, !DIExpression(), !2968, ptr %7, !DIExpression(), !2969)
    #dbg_value(i32 %0, !2952, !DIExpression(), !2969)
    #dbg_value(ptr %1, !2953, !DIExpression(), !2969)
    #dbg_value(ptr %2, !2954, !DIExpression(), !2969)
    #dbg_value(i32 %3, !2955, !DIExpression(), !2969)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #17, !dbg !2970
  %8 = tail call i32 @BtlStage_IsReady() #19, !dbg !2971
  %9 = icmp sgt i32 %0, 1, !dbg !2972
  %10 = icmp ne i32 %3, 1
  %11 = and i1 %9, %10, !dbg !2973
  %12 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2969
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !2969
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2969
  br i1 %11, label %15, label %331, !dbg !2973

15:                                               ; preds = %4
    #dbg_assign(i1 poison, !316, !DIExpression(), !2967, ptr %6, !DIExpression(), !2963)
    #dbg_value(i32 %0, !304, !DIExpression(), !2963)
    #dbg_value(ptr %1, !305, !DIExpression(), !2963)
    #dbg_value(ptr %2, !306, !DIExpression(), !2963)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 44, !dbg !2974
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2975
    #dbg_value(ptr addrspace(271) %17, !307, !DIExpression(), !2963)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17, !dbg !2976
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #17, !dbg !2977
  %18 = tail call i32 @Port_Team(i32 noundef range(i32 2, -2147483648) %0) #19, !dbg !2978
    #dbg_value(i32 %18, !317, !DIExpression(), !2963)
    #dbg_value(i32 0, !318, !DIExpression(), !2963)
    #dbg_value(i32 -2, !320, !DIExpression(), !2963)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !2979
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !2980
  %21 = load float, ptr addrspace(271) %17, align 4, !dbg !2981
  %22 = fsub float %20, %21, !dbg !2982
    #dbg_value(float %22, !322, !DIExpression(), !2963)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !2983
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !2983
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !2984
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !2984
  %27 = fsub float %24, %26, !dbg !2985
    #dbg_value(float %27, !323, !DIExpression(), !2963)
  %28 = fmul float %22, %22, !dbg !2986
  %29 = fmul float %27, %27, !dbg !2987
  %30 = fadd float %28, %29, !dbg !2988
  %31 = tail call float @Port_sqrtf(float noundef %30) #19, !dbg !2989
    #dbg_value(float %31, !324, !DIExpression(), !2963)
    #dbg_value(i32 0, !332, !DIExpression(), !2963)
    #dbg_value(i32 2, !319, !DIExpression(), !2963)
  %32 = icmp samesign ugt i32 %0, 2, !dbg !2990
  br i1 %32, label %33, label %35, !dbg !2992

33:                                               ; preds = %15
  %34 = icmp slt i32 %18, 2
  br label %39, !dbg !2992

35:                                               ; preds = %39, %15
  %36 = phi i32 [ 0, %15 ], [ %47, %39 ], !dbg !2963
    #dbg_value(i32 2, !319, !DIExpression(), !2963)
    #dbg_value(i32 0, !332, !DIExpression(), !2963)
  %37 = tail call i32 @BtlChar_GetCount() #19, !dbg !2993
  %38 = icmp sgt i32 %37, 2, !dbg !2995
  br i1 %38, label %50, label %62, !dbg !2996

39:                                               ; preds = %39, %33
  %40 = phi i32 [ 0, %33 ], [ %47, %39 ]
  %41 = phi i32 [ 2, %33 ], [ %48, %39 ]
    #dbg_value(i32 %40, !318, !DIExpression(), !2963)
    #dbg_value(i32 %41, !319, !DIExpression(), !2963)
  %42 = tail call i32 @Port_Team(i32 noundef %41) #19, !dbg !2997
  %43 = icmp eq i32 %42, %18, !dbg !2999
  %44 = icmp sgt i32 %42, 1, !dbg !2999
  %45 = select i1 %34, i1 %43, i1 %44, !dbg !2999
  %46 = zext i1 %45 to i32, !dbg !2997
  %47 = add nuw nsw i32 %40, %46, !dbg !3000
    #dbg_value(i32 %47, !318, !DIExpression(), !2963)
  %48 = add nuw nsw i32 %41, 1, !dbg !3001
    #dbg_value(i32 %48, !319, !DIExpression(), !2963)
  %49 = icmp eq i32 %48, %0, !dbg !3002
  br i1 %49, label %35, label %39, !dbg !3003, !llvm.loop !3004

50:                                               ; preds = %35, %50
  %51 = phi i32 [ %57, %50 ], [ 2, %35 ]
  %52 = phi i32 [ %56, %50 ], [ 0, %35 ]
    #dbg_value(i32 %51, !319, !DIExpression(), !2963)
    #dbg_value(i32 %52, !332, !DIExpression(), !2963)
  %53 = tail call i32 @Port_Team(i32 noundef %51) #19, !dbg !3007
  %54 = icmp sgt i32 %53, 1, !dbg !3009
  %55 = zext i1 %54 to i32, !dbg !3009
  %56 = add nuw nsw i32 %52, %55, !dbg !3010
    #dbg_value(i32 %56, !332, !DIExpression(), !2963)
  %57 = add nuw nsw i32 %51, 1, !dbg !3011
    #dbg_value(i32 %57, !319, !DIExpression(), !2963)
  %58 = tail call i32 @BtlChar_GetCount() #19, !dbg !2993
  %59 = icmp slt i32 %57, %58, !dbg !3012
  br i1 %59, label %50, label %60, !dbg !3013, !llvm.loop !3014

60:                                               ; preds = %50
  %61 = add nuw i32 %56, 1, !dbg !3017
  br label %62, !dbg !3018

62:                                               ; preds = %60, %35
  %63 = phi i32 [ 1, %35 ], [ %61, %60 ], !dbg !2963
  %64 = fcmp olt float %31, 1.000000e+00, !dbg !3018
  %65 = select i1 %64, float 1.000000e+00, float %31, !dbg !3020
    #dbg_value(float %65, !324, !DIExpression(), !2963)
  %66 = fdiv float %22, %65, !dbg !3021
    #dbg_value(float %66, !325, !DIExpression(), !2963)
  %67 = fdiv float %27, %65, !dbg !3022
    #dbg_value(float %67, !326, !DIExpression(), !2963)
  %68 = load float, ptr addrspace(271) %17, align 4, !dbg !3023
  %69 = load float, ptr addrspace(271) %19, align 4, !dbg !3024
  %70 = fadd float %68, %69, !dbg !3025
  %71 = fmul float %70, 5.000000e-01, !dbg !3026
    #dbg_value(float %71, !327, !DIExpression(), !2963)
  %72 = load float, ptr addrspace(271) %25, align 4, !dbg !3027
  %73 = load float, ptr addrspace(271) %23, align 4, !dbg !3028
  %74 = fadd float %72, %73, !dbg !3029
  %75 = fmul float %74, 5.000000e-01, !dbg !3030
    #dbg_value(float %75, !328, !DIExpression(), !2963)
  %76 = icmp slt i32 %18, 2, !dbg !3031
  %77 = select i1 %76, i32 %18, i32 0, !dbg !3032
  %78 = getelementptr inbounds %struct.StgPlace, ptr addrspace(271) %17, i32 %77, !dbg !3033
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !3034
  store float %79, ptr %6, align 4, !dbg !3035, !DIAssignID !3036
    #dbg_assign(float %79, !316, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3036, ptr %6, !DIExpression(), !2963)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !3037
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !3038
  %82 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3039
  store float %81, ptr %82, align 4, !dbg !3040, !DIAssignID !3041
    #dbg_assign(float %81, !316, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3041, ptr %82, !DIExpression(), !2963)
  %83 = tail call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3042
    #dbg_value(i32 %83, !3047, !DIExpression(), !3052)
  %84 = icmp sgt i32 %83, -1, !dbg !3053
  br i1 %84, label %85, label %98, !dbg !3054

85:                                               ; preds = %62
  %86 = tail call i32 @Battle_GetStage() #19, !dbg !3055
  %87 = icmp eq i32 %86, %83, !dbg !3056
  br i1 %87, label %88, label %98, !dbg !3057

88:                                               ; preds = %85
  %89 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3058
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !3059
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !3059
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 44, !dbg !3060
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !3060
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !3061
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !3061
  %96 = fadd float %95, -6.000000e+01, !dbg !3062
    #dbg_value(float %96, !3048, !DIExpression(), !3063)
  %97 = fcmp uge float %96, -7.000000e+02, !dbg !3064
  br i1 %97, label %98, label %99

98:                                               ; preds = %88, %85, %62
  br label %99, !dbg !3066

99:                                               ; preds = %98, %88
  %100 = phi float [ -7.000000e+02, %98 ], [ %96, %88 ], !dbg !3052
  %101 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3067
  store float %100, ptr %101, align 4, !dbg !3068, !DIAssignID !3069
    #dbg_assign(float %100, !316, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3069, ptr %101, !DIExpression(), !2963)
  %102 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3070
  store float 1.000000e+00, ptr %102, align 4, !dbg !3071, !DIAssignID !3072
    #dbg_assign(float 1.000000e+00, !316, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3072, ptr %102, !DIExpression(), !2963)
  %103 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %6, ptr noundef nonnull %5) #20, !dbg !3073
  %104 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3074
  %105 = load float, ptr %104, align 4, !dbg !3075
    #dbg_value(float %105, !329, !DIExpression(), !2963)
    #dbg_value(i32 -2, !320, !DIExpression(), !2963)
    #dbg_value(i32 0, !321, !DIExpression(), !2963)
    #dbg_value(float %71, !330, !DIExpression(), !2963)
    #dbg_value(float %75, !331, !DIExpression(), !2963)
  %106 = and i32 %36, 1
  %107 = sub nuw i32 %63, %106
  %108 = lshr i32 %107, 1
  %109 = icmp eq i32 %106, 0
  %110 = lshr i32 %36, 1
  %111 = add nuw nsw i32 %110, 1
  %112 = uitofp nneg i32 %111 to float
  %113 = add nuw nsw i32 %108, 1
  %114 = uitofp nneg i32 %113 to float
  %115 = fdiv float %112, %114
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %117 = fmul float %65, 0x3FCC28F5C0000000
  %118 = fmul float %65, 0x3FB9999980000000
  %119 = fcmp olt float %117, 2.800000e+01
  %120 = fmul float %118, 2.800000e+01
  %121 = fdiv float %120, %117
  %122 = icmp eq i32 %18, 0
  %123 = getelementptr inbounds %struct.StgPlace, ptr addrspace(271) %17, i32 %18
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 16
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 24
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %127 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %128 = zext nneg i32 %0 to i64, !dbg !3076
  %129 = select i1 %119, float %121, float %118
  %130 = select i1 %119, float 2.800000e+01, float %117
  br label %131, !dbg !3076

131:                                              ; preds = %281, %99
  %132 = phi i32 [ 0, %99 ], [ %283, %281 ]
  %133 = phi float [ %71, %99 ], [ %191, %281 ]
  %134 = phi float [ %75, %99 ], [ %190, %281 ]
    #dbg_value(i32 %132, !321, !DIExpression(), !2963)
    #dbg_value(float %133, !330, !DIExpression(), !2963)
    #dbg_value(float %134, !331, !DIExpression(), !2963)
  %135 = and i32 %132, 7, !dbg !3077
    #dbg_value(!DIArgList(i32 %135, i32 %36), !333, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !3078)
  %136 = lshr i32 %132, 3, !dbg !3079
  %137 = zext nneg i32 %136 to i64, !dbg !3080
  %138 = getelementptr inbounds nuw float, ptr @Port_StartPlace.kShrink, i64 %137, !dbg !3080
  %139 = load float, ptr %138, align 4, !dbg !3081
    #dbg_value(float %139, !336, !DIExpression(), !3078)
  br i1 %76, label %140, label %166, !dbg !3082

140:                                              ; preds = %131
  %141 = add nuw nsw i32 %135, %36, !dbg !3083
    #dbg_value(i32 %141, !333, !DIExpression(), !3078)
  %142 = lshr i32 %141, 1, !dbg !3084
  %143 = add nuw nsw i32 %142, 1, !dbg !3085
    #dbg_value(i32 %143, !337, !DIExpression(), !3086)
    #dbg_value(float %130, !340, !DIExpression(), !3086)
    #dbg_value(float %129, !341, !DIExpression(), !3086)
  %144 = and i32 %141, 1, !dbg !3087
  %145 = icmp eq i32 %144, 0, !dbg !3088
  %146 = uitofp nneg i32 %143 to float, !dbg !3089
  %147 = fneg float %146, !dbg !3090
  %148 = select i1 %145, float %146, float %147, !dbg !3090
  %149 = fmul float %130, %148, !dbg !3091
  %150 = fmul float %139, %149, !dbg !3092
    #dbg_value(float %150, !342, !DIExpression(), !3086)
  %151 = select i1 %122, float %147, float %146, !dbg !3093
  %152 = fmul float %129, %151, !dbg !3094
  %153 = fmul float %139, %152, !dbg !3095
    #dbg_value(float %153, !343, !DIExpression(), !3086)
  %154 = load float, ptr %6, align 4, !dbg !3096
  %155 = fmul float %67, %150, !dbg !3097
  %156 = fsub float %154, %155, !dbg !3098
  %157 = fmul float %66, %153, !dbg !3099
  %158 = fadd float %157, %156, !dbg !3100
  store float %158, ptr %1, align 4, !dbg !3101
  %159 = load float, ptr %82, align 4, !dbg !3102
  %160 = fmul float %66, %150, !dbg !3103
  %161 = fadd float %160, %159, !dbg !3104
  %162 = fmul float %67, %153, !dbg !3105
  %163 = fadd float %162, %161, !dbg !3106
  store float %163, ptr %116, align 4, !dbg !3107
  %164 = load float, ptr addrspace(271) %124, align 4, !dbg !3108
    #dbg_value(float %164, !330, !DIExpression(), !2963)
  %165 = load float, ptr addrspace(271) %125, align 4, !dbg !3109
    #dbg_value(float %165, !331, !DIExpression(), !2963)
  br label %189, !dbg !3110

166:                                              ; preds = %131
    #dbg_value(i32 %106, !344, !DIExpression(), !3111)
    #dbg_value(i32 %108, !346, !DIExpression(), !3111)
  %167 = uitofp nneg i32 %135 to float, !dbg !3112
  %168 = fdiv float %167, 6.000000e+00, !dbg !3113
  %169 = fadd float %115, %168, !dbg !3114
  %170 = fneg float %169, !dbg !3115
  %171 = select i1 %109, float %169, float %170, !dbg !3115
  %172 = fmul float %171, 0x400921FB40000000, !dbg !3116
    #dbg_value(float %172, !347, !DIExpression(), !3111)
  %173 = call float @Mathf_Cos(float noundef %172) #19, !dbg !3117
    #dbg_value(float %173, !348, !DIExpression(), !3111)
  %174 = call float @Mathf_Sin(float noundef %172) #19, !dbg !3118
    #dbg_value(float %174, !349, !DIExpression(), !3111)
  %175 = load float, ptr addrspace(271) %17, align 4, !dbg !3119
  %176 = fsub float %175, %71, !dbg !3120
  %177 = fmul float %139, %176, !dbg !3121
    #dbg_value(float %177, !350, !DIExpression(), !3111)
  %178 = load float, ptr addrspace(271) %25, align 4, !dbg !3122
  %179 = fsub float %178, %75, !dbg !3123
  %180 = fmul float %139, %179, !dbg !3124
    #dbg_value(float %180, !351, !DIExpression(), !3111)
  %181 = fmul float %173, %177, !dbg !3125
  %182 = fadd float %71, %181, !dbg !3126
  %183 = fmul float %174, %180, !dbg !3127
  %184 = fsub float %182, %183, !dbg !3128
  store float %184, ptr %1, align 4, !dbg !3129
  %185 = fmul float %174, %177, !dbg !3130
  %186 = fadd float %75, %185, !dbg !3131
  %187 = fmul float %173, %180, !dbg !3132
  %188 = fadd float %186, %187, !dbg !3133
  store float %188, ptr %116, align 4, !dbg !3134
  br label %189

189:                                              ; preds = %166, %140
  %190 = phi float [ %165, %140 ], [ %134, %166 ], !dbg !2963
  %191 = phi float [ %164, %140 ], [ %133, %166 ], !dbg !2963
    #dbg_value(float %191, !330, !DIExpression(), !2963)
    #dbg_value(float %190, !331, !DIExpression(), !2963)
    #dbg_value(ptr %1, !3135, !DIExpression(), !3143)
    #dbg_value(float %105, !3140, !DIExpression(), !3143)
    #dbg_value(ptr %5, !3141, !DIExpression(), !3143)
  %192 = call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3145
    #dbg_value(i32 %192, !3047, !DIExpression(), !3147)
  %193 = icmp sgt i32 %192, -1, !dbg !3148
  br i1 %193, label %194, label %207, !dbg !3149

194:                                              ; preds = %189
  %195 = call i32 @Battle_GetStage() #19, !dbg !3150
  %196 = icmp eq i32 %195, %192, !dbg !3151
  br i1 %196, label %197, label %207, !dbg !3152

197:                                              ; preds = %194
  %198 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3153
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 4, !dbg !3154
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !3154
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 44, !dbg !3155
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !3155
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 4, !dbg !3156
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !3156
  %205 = fadd float %204, -6.000000e+01, !dbg !3157
    #dbg_value(float %205, !3048, !DIExpression(), !3158)
  %206 = fcmp uge float %205, -7.000000e+02, !dbg !3159
  br i1 %206, label %207, label %208

207:                                              ; preds = %197, %194, %189
  br label %208, !dbg !3160

208:                                              ; preds = %207, %197
  %209 = phi float [ -7.000000e+02, %207 ], [ %205, %197 ], !dbg !3147
  store float %209, ptr %126, align 4, !dbg !3161
  store float 1.000000e+00, ptr %127, align 4, !dbg !3162
  %210 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %1, ptr noundef nonnull %5) #20, !dbg !3163
    #dbg_value(i32 %210, !3142, !DIExpression(), !3143)
  %211 = load float, ptr %104, align 4, !dbg !3164
  %212 = call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3166
    #dbg_value(i32 %212, !3047, !DIExpression(), !3168)
  %213 = icmp sgt i32 %212, -1, !dbg !3169
  br i1 %213, label %214, label %227, !dbg !3170

214:                                              ; preds = %208
  %215 = call i32 @Battle_GetStage() #19, !dbg !3171
  %216 = icmp eq i32 %215, %212, !dbg !3172
  br i1 %216, label %217, label %227, !dbg !3173

217:                                              ; preds = %214
  %218 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3174
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 4, !dbg !3175
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !3175
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 44, !dbg !3176
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !3176
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 4, !dbg !3177
  %224 = load float, ptr addrspace(271) %223, align 4, !dbg !3177
  %225 = fadd float %224, -6.000000e+01, !dbg !3178
    #dbg_value(float %225, !3048, !DIExpression(), !3179)
  %226 = fcmp uge float %225, -7.000000e+02, !dbg !3180
  br i1 %226, label %227, label %228

227:                                              ; preds = %217, %214, %208
  br label %228, !dbg !3181

228:                                              ; preds = %227, %217
  %229 = phi float [ -7.000000e+02, %227 ], [ %225, %217 ], !dbg !3168
  %230 = fadd float %229, 1.000000e+00, !dbg !3182
  %231 = fcmp ugt float %211, %230, !dbg !3183
  br i1 %231, label %232, label %281, !dbg !3184

232:                                              ; preds = %228
  %233 = load float, ptr %104, align 4, !dbg !3185
  %234 = fsub float %233, %105, !dbg !3186
  %235 = fcmp ogt float %234, 6.000000e+01, !dbg !3187
  %236 = fsub float %105, %233
  %237 = fcmp ogt float %236, 6.000000e+01
  %238 = or i1 %235, %237, !dbg !3188
    #dbg_value(i32 %210, !320, !DIExpression(), !2963)
    #dbg_value(i32 0, !319, !DIExpression(), !2963)
  %239 = icmp eq i32 %210, -2
  %240 = select i1 %238, i1 true, i1 %239, !dbg !3188
  br i1 %240, label %281, label %241, !dbg !3188

241:                                              ; preds = %232
  %242 = load float, ptr %116, align 4
    #dbg_value(i64 0, !319, !DIExpression(), !2963)
    #dbg_value(i32 %210, !320, !DIExpression(), !2963)
  %243 = load float, ptr %1, align 4, !dbg !3189
    #dbg_value(float poison, !352, !DIExpression(), !3190)
  %244 = load float, ptr addrspace(271) %25, align 4, !dbg !3191
  %245 = load float, ptr addrspace(271) %17, align 4, !dbg !3192
  %246 = fsub float %245, %243, !dbg !3193
    #dbg_value(float %246, !352, !DIExpression(), !3190)
  %247 = fsub float %244, %242, !dbg !3194
    #dbg_value(float %247, !355, !DIExpression(), !3190)
  %248 = fmul float %246, %246, !dbg !3195
  %249 = fmul float %247, %247, !dbg !3197
  %250 = fadd float %249, %248, !dbg !3198
  %251 = fcmp olt float %250, 4.840000e+02, !dbg !3199
    #dbg_value(i32 poison, !320, !DIExpression(), !2963)
    #dbg_value(i64 1, !319, !DIExpression(), !2963)
  br i1 %251, label %281, label %252, !dbg !3200

252:                                              ; preds = %241
    #dbg_value(i64 1, !319, !DIExpression(), !2963)
    #dbg_value(i32 poison, !320, !DIExpression(), !2963)
    #dbg_value(float poison, !352, !DIExpression(), !3190)
  %253 = load float, ptr addrspace(271) %23, align 4, !dbg !3191
  %254 = load float, ptr addrspace(271) %19, align 4, !dbg !3192
  %255 = fsub float %254, %243, !dbg !3193
    #dbg_value(float %255, !352, !DIExpression(), !3190)
  %256 = fsub float %253, %242, !dbg !3194
    #dbg_value(float %256, !355, !DIExpression(), !3190)
  %257 = fmul float %255, %255, !dbg !3195
  %258 = fmul float %256, %256, !dbg !3197
  %259 = fadd float %258, %257, !dbg !3198
  %260 = fcmp olt float %259, 4.840000e+02, !dbg !3199
  %261 = select i1 %260, i32 -2, i32 %210, !dbg !3201
    #dbg_value(i32 %261, !320, !DIExpression(), !2963)
    #dbg_value(i64 2, !319, !DIExpression(), !2963)
  %262 = icmp ne i32 %261, -2, !dbg !3202
  %263 = select i1 %32, i1 %262, i1 false, !dbg !3202
  br i1 %263, label %264, label %281, !dbg !3200

264:                                              ; preds = %252, %264
  %265 = phi i64 [ %277, %264 ], [ 2, %252 ]
    #dbg_value(i64 %265, !319, !DIExpression(), !2963)
    #dbg_value(i32 %210, !320, !DIExpression(), !2963)
    #dbg_value(float poison, !352, !DIExpression(), !3190)
  %266 = getelementptr inbounds nuw [2 x float], ptr @sPortStart, i64 %265, !dbg !3203
  %267 = getelementptr inbounds nuw i8, ptr %266, i64 4, !dbg !3204
  %268 = load float, ptr %267, align 4, !dbg !3204
  %269 = load float, ptr %266, align 8, !dbg !3203
  %270 = fsub float %269, %243, !dbg !3205
    #dbg_value(float %270, !352, !DIExpression(), !3190)
  %271 = fsub float %268, %242, !dbg !3206
    #dbg_value(float %271, !355, !DIExpression(), !3190)
  %272 = fmul float %270, %270, !dbg !3195
  %273 = fmul float %271, %271, !dbg !3197
  %274 = fadd float %273, %272, !dbg !3198
  %275 = fcmp olt float %274, 4.840000e+02, !dbg !3207
  %276 = select i1 %275, i32 -2, i32 %210, !dbg !3208
    #dbg_value(i32 %276, !320, !DIExpression(), !2963)
  %277 = add nuw nsw i64 %265, 1, !dbg !3209
    #dbg_value(i64 %277, !319, !DIExpression(), !2963)
  %278 = icmp samesign ult i64 %277, %128, !dbg !3210
  %279 = icmp ne i32 %276, -2, !dbg !3211
  %280 = select i1 %278, i1 %279, i1 false, !dbg !3211
  br i1 %280, label %264, label %281, !dbg !3212, !llvm.loop !3213

281:                                              ; preds = %264, %252, %241, %232, %228
  %282 = phi i32 [ -2, %228 ], [ -2, %232 ], [ %261, %252 ], [ -2, %241 ], [ %276, %264 ], !dbg !3078
  %283 = add nuw nsw i32 %132, 1, !dbg !3217
    #dbg_value(i32 %282, !320, !DIExpression(), !2963)
    #dbg_value(i32 %283, !321, !DIExpression(), !2963)
    #dbg_value(float %191, !330, !DIExpression(), !2963)
    #dbg_value(float %190, !331, !DIExpression(), !2963)
  %284 = icmp samesign ult i32 %132, 39, !dbg !3218
  %285 = icmp eq i32 %282, -2, !dbg !3219
  %286 = select i1 %284, i1 %285, i1 false, !dbg !3219
  br i1 %286, label %131, label %287, !dbg !3220, !llvm.loop !3221

287:                                              ; preds = %281
  br i1 %285, label %288, label %310, !dbg !3224

288:                                              ; preds = %287
  %289 = load float, ptr %6, align 4, !dbg !3226
  store float %289, ptr %1, align 4, !dbg !3228
  %290 = load float, ptr %82, align 4, !dbg !3229
  store float %290, ptr %116, align 4, !dbg !3230
  %291 = call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3231
    #dbg_value(i32 %291, !3047, !DIExpression(), !3233)
  %292 = icmp sgt i32 %291, -1, !dbg !3234
  br i1 %292, label %293, label %306, !dbg !3235

293:                                              ; preds = %288
  %294 = call i32 @Battle_GetStage() #19, !dbg !3236
  %295 = icmp eq i32 %294, %291, !dbg !3237
  br i1 %295, label %296, label %306, !dbg !3238

296:                                              ; preds = %293
  %297 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3239
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 4, !dbg !3240
  %299 = load ptr addrspace(271), ptr addrspace(271) %298, align 4, !dbg !3240
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 44, !dbg !3241
  %301 = load ptr addrspace(271), ptr addrspace(271) %300, align 4, !dbg !3241
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 4, !dbg !3242
  %303 = load float, ptr addrspace(271) %302, align 4, !dbg !3242
  %304 = fadd float %303, -6.000000e+01, !dbg !3243
    #dbg_value(float %304, !3048, !DIExpression(), !3244)
  %305 = fcmp uge float %304, -7.000000e+02, !dbg !3245
  br i1 %305, label %306, label %307

306:                                              ; preds = %296, %293, %288
  br label %307, !dbg !3246

307:                                              ; preds = %306, %296
  %308 = phi float [ -7.000000e+02, %306 ], [ %304, %296 ], !dbg !3233
  store float %308, ptr %126, align 4, !dbg !3247
  %309 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %1, ptr noundef nonnull %5) #20, !dbg !3248
    #dbg_value(i32 %309, !320, !DIExpression(), !2963)
  br label %310, !dbg !3249

310:                                              ; preds = %307, %287
  %311 = phi i32 [ %309, %307 ], [ %282, %287 ], !dbg !2963
    #dbg_value(i32 %311, !320, !DIExpression(), !2963)
  %312 = load float, ptr %104, align 4, !dbg !3250
  store float %312, ptr %126, align 4, !dbg !3251
  store float 1.000000e+00, ptr %127, align 4, !dbg !3252
  %313 = load float, ptr %1, align 4, !dbg !3253
  %314 = load float, ptr %116, align 4, !dbg !3254
  %315 = call float @Stg_CalcYaw(float noundef %313, float noundef %314, float noundef %191, float noundef %190) #20, !dbg !3255
  %316 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3256
  store float %315, ptr %316, align 4, !dbg !3257
  %317 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3258
  store float 1.000000e+00, ptr %317, align 4, !dbg !3259
  %318 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3260
  store float 0.000000e+00, ptr %318, align 4, !dbg !3261
  store float 0.000000e+00, ptr %2, align 4, !dbg !3262
  %319 = icmp samesign ult i32 %0, 16, !dbg !3263
  %320 = load float, ptr %1, align 4, !dbg !3265
  %321 = load float, ptr %116, align 4, !dbg !3266
  br i1 %319, label %322, label %325, !dbg !3267

322:                                              ; preds = %310
  %323 = getelementptr inbounds nuw [2 x float], ptr @sPortStart, i64 %128, !dbg !3268
  store float %320, ptr %323, align 8, !dbg !3270
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 4, !dbg !3271
  store float %321, ptr %324, align 4, !dbg !3272
  br label %325, !dbg !3273

325:                                              ; preds = %310, %322
  %326 = fptosi float %320 to i32, !dbg !3274
  %327 = fptosi float %321 to i32, !dbg !3275
  call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef range(i32 2, -2147483648) %0, i32 noundef %18, i32 noundef %326, i32 noundef %327) #19, !dbg !3276
  %328 = fptosi float %65 to i32, !dbg !3277
  %329 = load float, ptr %126, align 4, !dbg !3278
  %330 = fptosi float %329 to i32, !dbg !3279
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %283, i32 noundef %328, i32 noundef %330, i32 noundef %311) #19, !dbg !3280
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #17, !dbg !3281
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17, !dbg !3281
  br label %408, !dbg !3282

331:                                              ; preds = %4
    #dbg_value(ptr addrspace(271) %14, !2958, !DIExpression(), !2969)
    #dbg_value(ptr addrspace(271) poison, !2960, !DIExpression(), !2969)
    #dbg_value(ptr addrspace(271) poison, !2959, !DIExpression(), !2969)
  %332 = icmp eq i32 %3, 1, !dbg !3283
  br i1 %332, label %333, label %361, !dbg !3285

333:                                              ; preds = %331
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !3286
  %335 = load ptr addrspace(271), ptr addrspace(271) %334, align 4, !dbg !3287
    #dbg_value(ptr addrspace(271) %335, !2960, !DIExpression(), !2969)
  %336 = load float, ptr addrspace(271) %335, align 4, !dbg !3288
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 8, !dbg !3290
  %338 = load float, ptr addrspace(271) %337, align 4, !dbg !3290
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 16, !dbg !3291
  %340 = load float, ptr addrspace(271) %339, align 4, !dbg !3292
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 24, !dbg !3293
  %342 = load float, ptr addrspace(271) %341, align 4, !dbg !3293
  %343 = tail call float @Stg_CalcYaw(float noundef %336, float noundef %338, float noundef %340, float noundef %342) #20, !dbg !3294
    #dbg_value(float %343, !2961, !DIExpression(), !2969)
  %344 = load float, ptr addrspace(271) %335, align 4, !dbg !3295
  store float %344, ptr %1, align 4, !dbg !3296
  %345 = tail call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3297
    #dbg_value(i32 %345, !3047, !DIExpression(), !3299)
  %346 = icmp sgt i32 %345, -1, !dbg !3300
  br i1 %346, label %347, label %360, !dbg !3301

347:                                              ; preds = %333
  %348 = tail call i32 @Battle_GetStage() #19, !dbg !3302
  %349 = icmp eq i32 %348, %345, !dbg !3303
  br i1 %349, label %350, label %360, !dbg !3304

350:                                              ; preds = %347
  %351 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3305
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 4, !dbg !3306
  %353 = load ptr addrspace(271), ptr addrspace(271) %352, align 4, !dbg !3306
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 44, !dbg !3307
  %355 = load ptr addrspace(271), ptr addrspace(271) %354, align 4, !dbg !3307
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 4, !dbg !3308
  %357 = load float, ptr addrspace(271) %356, align 4, !dbg !3308
  %358 = fadd float %357, -6.000000e+01, !dbg !3309
    #dbg_value(float %358, !3048, !DIExpression(), !3310)
  %359 = fcmp uge float %358, -7.000000e+02, !dbg !3311
  br i1 %359, label %360, label %393

360:                                              ; preds = %350, %347, %333
  br label %393, !dbg !3312

361:                                              ; preds = %331
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 44, !dbg !3313
  %363 = load ptr addrspace(271), ptr addrspace(271) %362, align 4, !dbg !3314
    #dbg_value(ptr addrspace(271) %363, !2959, !DIExpression(), !2969)
  %364 = shl nsw i32 %0, 5, !dbg !3315
  %365 = ptrtoint ptr addrspace(271) %363 to i32, !dbg !3317
  %366 = add nsw i32 %364, %365, !dbg !3318
  %367 = inttoptr i32 %366 to ptr addrspace(271), !dbg !3319
    #dbg_value(ptr addrspace(271) %367, !2960, !DIExpression(), !2969)
  %368 = load float, ptr addrspace(271) %367, align 4, !dbg !3320
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 8, !dbg !3321
  %370 = load float, ptr addrspace(271) %369, align 4, !dbg !3321
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 16, !dbg !3322
  %372 = load float, ptr addrspace(271) %371, align 4, !dbg !3323
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 24, !dbg !3324
  %374 = load float, ptr addrspace(271) %373, align 4, !dbg !3324
  %375 = tail call float @Stg_CalcYaw(float noundef %368, float noundef %370, float noundef %372, float noundef %374) #20, !dbg !3325
    #dbg_value(float %375, !2961, !DIExpression(), !2969)
  %376 = load float, ptr addrspace(271) %367, align 4, !dbg !3326
  store float %376, ptr %1, align 4, !dbg !3327
  %377 = tail call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3328
    #dbg_value(i32 %377, !3047, !DIExpression(), !3330)
  %378 = icmp sgt i32 %377, -1, !dbg !3331
  br i1 %378, label %379, label %392, !dbg !3332

379:                                              ; preds = %361
  %380 = tail call i32 @Battle_GetStage() #19, !dbg !3333
  %381 = icmp eq i32 %380, %377, !dbg !3334
  br i1 %381, label %382, label %392, !dbg !3335

382:                                              ; preds = %379
  %383 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3336
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 4, !dbg !3337
  %385 = load ptr addrspace(271), ptr addrspace(271) %384, align 4, !dbg !3337
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 44, !dbg !3338
  %387 = load ptr addrspace(271), ptr addrspace(271) %386, align 4, !dbg !3338
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 4, !dbg !3339
  %389 = load float, ptr addrspace(271) %388, align 4, !dbg !3339
  %390 = fadd float %389, -6.000000e+01, !dbg !3340
    #dbg_value(float %390, !3048, !DIExpression(), !3341)
  %391 = fcmp uge float %390, -7.000000e+02, !dbg !3342
  br i1 %391, label %392, label %393

392:                                              ; preds = %382, %379, %361
  br label %393, !dbg !3343

393:                                              ; preds = %392, %382, %360, %350
  %394 = phi float [ %358, %350 ], [ -7.000000e+02, %360 ], [ -7.000000e+02, %392 ], [ %390, %382 ]
  %395 = phi ptr addrspace(271) [ %337, %350 ], [ %337, %360 ], [ %369, %392 ], [ %369, %382 ]
  %396 = phi float [ %343, %350 ], [ %343, %360 ], [ %375, %392 ], [ %375, %382 ], !dbg !3344
  %397 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3344
  store float %394, ptr %397, align 4, !dbg !3344
  %398 = load float, ptr addrspace(271) %395, align 4, !dbg !3344
  %399 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3344
  store float %398, ptr %399, align 4, !dbg !3344
  %400 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3344
  store float 1.000000e+00, ptr %400, align 4, !dbg !3344
    #dbg_value(float %396, !2961, !DIExpression(), !2969)
  %401 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3345
  store float %396, ptr %401, align 4, !dbg !3346
  %402 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3347
  store float 1.000000e+00, ptr %402, align 4, !dbg !3348
  %403 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3349
  store float 0.000000e+00, ptr %403, align 4, !dbg !3350
  store float 0.000000e+00, ptr %2, align 4, !dbg !3351
  %404 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %1, ptr noundef nonnull %7) #20, !dbg !3352
    #dbg_value(i32 %404, !2957, !DIExpression(), !2969)
  %405 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !3353
  %406 = load float, ptr %405, align 4, !dbg !3354
  %407 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3355
  store float %406, ptr %407, align 4, !dbg !3356
  br label %408, !dbg !3357

408:                                              ; preds = %393, %325
  %409 = phi i32 [ %311, %325 ], [ %404, %393 ], !dbg !2969
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #17, !dbg !3358
  ret i32 %409, !dbg !3359
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStage_GetPlace(ptr noundef initializes((0, 16)) %0, ptr noundef writeonly captures(none) initializes((0, 16)) %1) local_unnamed_addr #0 !dbg !3360 {
  %3 = alloca %struct.StgGroundHit, align 4, !DIAssignID !3370
    #dbg_assign(i1 poison, !3366, !DIExpression(), !3370, ptr %3, !DIExpression(), !3371)
    #dbg_value(ptr %0, !3364, !DIExpression(), !3371)
    #dbg_value(ptr %1, !3365, !DIExpression(), !3371)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #17, !dbg !3372
  %4 = tail call i32 @BtlStage_IsReady() #19, !dbg !3373
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3374
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !3375
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3375
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 60, !dbg !3376
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3377
    #dbg_value(ptr addrspace(271) %9, !3368, !DIExpression(), !3371)
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !3378
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !3379
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !3379
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !3380
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !3381
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !3382
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !3382
  %17 = tail call float @Stg_CalcYaw(float noundef %10, float noundef %12, float noundef %14, float noundef %16) #20, !dbg !3383
    #dbg_value(float %17, !3369, !DIExpression(), !3371)
  %18 = load float, ptr addrspace(271) %9, align 4, !dbg !3384
  store float %18, ptr %0, align 4, !dbg !3385
  %19 = tail call i32 @PortStages_GrandTournamentIsland() #19, !dbg !3386
    #dbg_value(i32 %19, !3047, !DIExpression(), !3388)
  %20 = icmp sgt i32 %19, -1, !dbg !3389
  br i1 %20, label %21, label %34, !dbg !3390

21:                                               ; preds = %2
  %22 = tail call i32 @Battle_GetStage() #19, !dbg !3391
  %23 = icmp eq i32 %22, %19, !dbg !3392
  br i1 %23, label %24, label %34, !dbg !3393

24:                                               ; preds = %21
  %25 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3394
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !3395
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3395
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !3396
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !3396
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !3397
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !3397
  %32 = fadd float %31, -6.000000e+01, !dbg !3398
    #dbg_value(float %32, !3048, !DIExpression(), !3399)
  %33 = fcmp uge float %32, -7.000000e+02, !dbg !3400
  br i1 %33, label %34, label %35

34:                                               ; preds = %24, %21, %2
  br label %35, !dbg !3401

35:                                               ; preds = %24, %34
  %36 = phi float [ -7.000000e+02, %34 ], [ %32, %24 ], !dbg !3388
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3402
  store float %36, ptr %37, align 4, !dbg !3403
  %38 = load float, ptr addrspace(271) %11, align 4, !dbg !3404
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3405
  store float %38, ptr %39, align 4, !dbg !3406
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3407
  store float 1.000000e+00, ptr %40, align 4, !dbg !3408
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3409
  store float 1.000000e+00, ptr %41, align 4, !dbg !3410
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3411
  store float %17, ptr %42, align 4, !dbg !3412
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3413
  store float 0.000000e+00, ptr %43, align 4, !dbg !3414
  store float 0.000000e+00, ptr %1, align 4, !dbg !3415
  %44 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %0, ptr noundef nonnull %3) #20, !dbg !3416
    #dbg_value(i32 %44, !3367, !DIExpression(), !3371)
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3417
  %46 = load float, ptr %45, align 4, !dbg !3418
  store float %46, ptr %37, align 4, !dbg !3419
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #17, !dbg !3420
  ret i32 %44, !dbg !3421
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_GetLightVecA(ptr noundef %0) local_unnamed_addr #0 !dbg !3422 {
    #dbg_value(ptr %0, !3424, !DIExpression(), !3426)
  %2 = tail call i32 @BtlStage_IsReady() #19, !dbg !3427
  %3 = icmp eq i32 %2, 0, !dbg !3429
  br i1 %3, label %4, label %5, !dbg !3430

4:                                                ; preds = %1
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull @gStgLastLightVecA) #19, !dbg !3431
  br label %19, !dbg !3433

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3434
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3435
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3435
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !3436
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3437
    #dbg_value(ptr addrspace(271) %10, !3425, !DIExpression(), !3426)
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !3438
  store float %11, ptr %0, align 4, !dbg !3439
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !3440
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !3441
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3442
  store float %13, ptr %14, align 4, !dbg !3443
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !3444
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !3445
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3446
  store float %16, ptr %17, align 4, !dbg !3447
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3448
  store float 1.000000e+00, ptr %18, align 4, !dbg !3449
  tail call void @Vec4_Copy(ptr noundef nonnull @gStgLastLightVecA, ptr noundef nonnull %0) #19, !dbg !3450
  br label %19, !dbg !3451

19:                                               ; preds = %5, %4
  ret void, !dbg !3452
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_GetLightVecB(ptr noundef %0) local_unnamed_addr #0 !dbg !3453 {
    #dbg_value(ptr %0, !3455, !DIExpression(), !3457)
  %2 = tail call i32 @BtlStage_IsReady() #19, !dbg !3458
  %3 = icmp eq i32 %2, 0, !dbg !3460
  br i1 %3, label %4, label %5, !dbg !3461

4:                                                ; preds = %1
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull @gStgLastLightVecB) #19, !dbg !3462
  br label %20, !dbg !3464

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3465
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3466
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3466
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !3467
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3468
    #dbg_value(ptr addrspace(271) %10, !3456, !DIExpression(), !3457)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !3469
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !3470
  store float %12, ptr %0, align 4, !dbg !3471
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !3472
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !3473
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3474
  store float %14, ptr %15, align 4, !dbg !3475
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !3476
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !3477
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3478
  store float %17, ptr %18, align 4, !dbg !3479
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3480
  store float 1.000000e+00, ptr %19, align 4, !dbg !3481
  tail call void @Vec4_Copy(ptr noundef nonnull @gStgLastLightVecB, ptr noundef nonnull %0) #19, !dbg !3482
  br label %20, !dbg !3483

20:                                               ; preds = %5, %4
  ret void, !dbg !3484
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetObjDef(i32 noundef %0) local_unnamed_addr #9 !dbg !3485 {
    #dbg_value(i32 %0, !3490, !DIExpression(), !3492)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3493
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3495
  br i1 %3, label %17, label %4, !dbg !3496

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !3497
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3498
    #dbg_value(ptr addrspace(271) %6, !3491, !DIExpression(), !3492)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3499
  br i1 %7, label %17, label %8, !dbg !3501

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !3502
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3502
  %11 = icmp slt i32 %0, %10, !dbg !3504
  br i1 %11, label %12, label %17, !dbg !3505

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !3506
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3506
  %15 = getelementptr inbounds %struct.StgObjDef, ptr addrspace(271) %14, i32 %0, !dbg !3507
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3508
  br label %17, !dbg !3509

17:                                               ; preds = %8, %4, %1, %12
  %18 = phi ptr [ null, %4 ], [ null, %1 ], [ %16, %12 ], [ null, %8 ], !dbg !3492
  ret ptr %18, !dbg !3510
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList40(i32 noundef %0) local_unnamed_addr #9 !dbg !3511 {
    #dbg_value(i32 %0, !3516, !DIExpression(), !3518)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3519
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3521
  br i1 %3, label %17, label %4, !dbg !3522

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !3523
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3524
    #dbg_value(ptr addrspace(271) %6, !3517, !DIExpression(), !3518)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3525
  br i1 %7, label %17, label %8, !dbg !3527

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !3528
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3528
  %11 = icmp slt i32 %0, %10, !dbg !3530
  br i1 %11, label %12, label %17, !dbg !3531

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !3532
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3532
  %15 = getelementptr inbounds %struct.StgVec, ptr addrspace(271) %14, i32 %0, !dbg !3533
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3534
  br label %17, !dbg !3535

17:                                               ; preds = %8, %4, %1, %12
  %18 = phi ptr [ null, %4 ], [ null, %1 ], [ %16, %12 ], [ null, %8 ], !dbg !3518
  ret ptr %18, !dbg !3536
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList48() local_unnamed_addr #9 !dbg !3537 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3542
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3544
  br i1 %2, label %15, label %3, !dbg !3545

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3546
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3547
    #dbg_value(ptr addrspace(271) %5, !3541, !DIExpression(), !3548)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3549
  br i1 %6, label %15, label %7, !dbg !3551

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !3552
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3552
  %10 = icmp sgt i32 %9, 0, !dbg !3554
  br i1 %10, label %11, label %15, !dbg !3555

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76, !dbg !3556
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3558
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3559
  br label %15, !dbg !3560

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3561
  ret ptr %16, !dbg !3562
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList50() local_unnamed_addr #9 !dbg !3563 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3566
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3568
  br i1 %2, label %15, label %3, !dbg !3569

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3570
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3571
    #dbg_value(ptr addrspace(271) %5, !3565, !DIExpression(), !3572)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3573
  br i1 %6, label %15, label %7, !dbg !3575

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !3576
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3576
  %10 = icmp sgt i32 %9, 0, !dbg !3578
  br i1 %10, label %11, label %15, !dbg !3579

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !3580
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3582
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3583
  br label %15, !dbg !3584

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3585
  ret ptr %16, !dbg !3586
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList90() local_unnamed_addr #9 !dbg !3587 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3590
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3592
  br i1 %2, label %15, label %3, !dbg !3593

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3594
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3595
    #dbg_value(ptr addrspace(271) %5, !3589, !DIExpression(), !3596)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3597
  br i1 %6, label %15, label %7, !dbg !3599

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !3600
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3600
  %10 = icmp sgt i32 %9, 0, !dbg !3602
  br i1 %10, label %11, label %15, !dbg !3603

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !3604
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3606
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3607
  br label %15, !dbg !3608

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3609
  ret ptr %16, !dbg !3610
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetListA0() local_unnamed_addr #9 !dbg !3611 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3614
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3616
  br i1 %2, label %15, label %3, !dbg !3617

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3618
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3619
    #dbg_value(ptr addrspace(271) %5, !3613, !DIExpression(), !3620)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3621
  br i1 %6, label %15, label %7, !dbg !3623

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 160, !dbg !3624
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3624
  %10 = icmp sgt i32 %9, 0, !dbg !3626
  br i1 %10, label %11, label %15, !dbg !3627

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !3628
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3630
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3631
  br label %15, !dbg !3632

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3633
  ret ptr %16, !dbg !3634
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList98() local_unnamed_addr #9 !dbg !3635 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3638
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3640
  br i1 %2, label %15, label %3, !dbg !3641

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3642
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3643
    #dbg_value(ptr addrspace(271) %5, !3637, !DIExpression(), !3644)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3645
  br i1 %6, label %15, label %7, !dbg !3647

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !3648
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3648
  %10 = icmp sgt i32 %9, 0, !dbg !3650
  br i1 %10, label %11, label %15, !dbg !3651

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 156, !dbg !3652
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3654
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3655
  br label %15, !dbg !3656

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3657
  ret ptr %16, !dbg !3658
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList60() local_unnamed_addr #9 !dbg !3659 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3662
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3664
  br i1 %2, label %15, label %3, !dbg !3665

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3666
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3667
    #dbg_value(ptr addrspace(271) %5, !3661, !DIExpression(), !3668)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3669
  br i1 %6, label %15, label %7, !dbg !3671

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3672
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3672
  %10 = icmp sgt i32 %9, 0, !dbg !3674
  br i1 %10, label %11, label %15, !dbg !3675

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 100, !dbg !3676
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3678
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3679
  br label %15, !dbg !3680

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3681
  ret ptr %16, !dbg !3682
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList68() local_unnamed_addr #9 !dbg !3683 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3686
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3688
  br i1 %2, label %15, label %3, !dbg !3689

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3690
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3691
    #dbg_value(ptr addrspace(271) %5, !3685, !DIExpression(), !3692)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3693
  br i1 %6, label %15, label %7, !dbg !3695

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !3696
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3696
  %10 = icmp sgt i32 %9, 0, !dbg !3698
  br i1 %10, label %11, label %15, !dbg !3699

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 108, !dbg !3700
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3702
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3703
  br label %15, !dbg !3704

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3705
  ret ptr %16, !dbg !3706
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList58() local_unnamed_addr #9 !dbg !3707 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3710
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3712
  br i1 %2, label %15, label %3, !dbg !3713

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3714
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3715
    #dbg_value(ptr addrspace(271) %5, !3709, !DIExpression(), !3716)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3717
  br i1 %6, label %15, label %7, !dbg !3719

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !3720
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3720
  %10 = icmp sgt i32 %9, 0, !dbg !3722
  br i1 %10, label %11, label %15, !dbg !3723

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 92, !dbg !3724
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3726
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3727
  br label %15, !dbg !3728

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3729
  ret ptr %16, !dbg !3730
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetLightColors() local_unnamed_addr #9 !dbg !3731 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3734
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3736
  br i1 %2, label %15, label %3, !dbg !3737

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3738
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3739
    #dbg_value(ptr addrspace(271) %5, !3733, !DIExpression(), !3740)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3741
  br i1 %6, label %15, label %7, !dbg !3743

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !3744
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3744
  %10 = icmp sgt i32 %9, 0, !dbg !3746
  br i1 %10, label %11, label %15, !dbg !3747

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 124, !dbg !3748
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3750
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3751
  br label %15, !dbg !3752

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3753
  ret ptr %16, !dbg !3754
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetList80() local_unnamed_addr #9 !dbg !3755 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !3758
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3760
  br i1 %2, label %15, label %3, !dbg !3761

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3762
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !3763
    #dbg_value(ptr addrspace(271) %5, !3757, !DIExpression(), !3764)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3765
  br i1 %6, label %15, label %7, !dbg !3767

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !3768
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3768
  %10 = icmp sgt i32 %9, 0, !dbg !3770
  br i1 %10, label %11, label %15, !dbg !3771

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !3772
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3774
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3775
  br label %15, !dbg !3776

15:                                               ; preds = %7, %3, %0, %11
  %16 = phi ptr [ null, %3 ], [ null, %0 ], [ %14, %11 ], [ null, %7 ], !dbg !3777
  ret ptr %16, !dbg !3778
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_AssistSafePoint(i32 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !3779 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3795
    #dbg_assign(i1 poison, !3785, !DIExpression(), !3795, ptr %3, !DIExpression(), !3796)
  %4 = alloca %struct.StgGroundHit, align 4, !DIAssignID !3797
    #dbg_assign(i1 poison, !3786, !DIExpression(), !3797, ptr %4, !DIExpression(), !3796)
    #dbg_value(i32 %0, !3783, !DIExpression(), !3796)
    #dbg_value(ptr %1, !3784, !DIExpression(), !3796)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #17, !dbg !3798
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !3799
  %5 = tail call i32 @BtlStage_IsReady() #19, !dbg !3800
  %6 = icmp eq i32 %5, 0, !dbg !3802
  br i1 %6, label %95, label %7, !dbg !3803

7:                                                ; preds = %2
    #dbg_value(i64 0, !3788, !DIExpression(), !3796)
  %8 = load float, ptr %1, align 4, !dbg !3804
  %9 = tail call float @llvm.fabs.f32(float %8), !dbg !3807
  %10 = fcmp ugt float %9, 1.000000e+06, !dbg !3807
    #dbg_value(i64 0, !3788, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3796)
  br i1 %10, label %95, label %11, !dbg !3807

11:                                               ; preds = %7
    #dbg_value(i64 1, !3788, !DIExpression(), !3796)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3804
  %13 = load float, ptr %12, align 4, !dbg !3804
  %14 = tail call float @llvm.fabs.f32(float %13), !dbg !3808
  %15 = fcmp ugt float %14, 1.000000e+06, !dbg !3808
    #dbg_value(i64 1, !3788, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3796)
  br i1 %15, label %95, label %16, !dbg !3808

16:                                               ; preds = %11
    #dbg_value(i64 2, !3788, !DIExpression(), !3796)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3804
  %18 = load float, ptr %17, align 4, !dbg !3804
  %19 = tail call float @llvm.fabs.f32(float %18), !dbg !3809
  %20 = fcmp ugt float %19, 1.000000e+06, !dbg !3809
    #dbg_value(i64 2, !3788, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3796)
  br i1 %20, label %95, label %21, !dbg !3809

21:                                               ; preds = %16
    #dbg_value(i64 3, !3788, !DIExpression(), !3796)
  %22 = tail call i32 @Port_FighterObjId(i32 noundef %0) #19, !dbg !3810
  %23 = tail call float @BtlCharApi_GetRadius(i32 noundef %22) #19, !dbg !3811
    #dbg_value(float %23, !3791, !DIExpression(), !3796)
  %24 = tail call float @BtlStage_GetInnerRadius() #19, !dbg !3812
  %25 = fsub float %24, %23, !dbg !3813
  %26 = fadd float %25, -1.000000e+01, !dbg !3814
    #dbg_value(float %26, !3790, !DIExpression(), !3796)
  %27 = tail call float @BtlStage_GetTop() #19, !dbg !3815
    #dbg_value(float %27, !3792, !DIExpression(), !3796)
  %28 = tail call float @BtlStage_GetBottom() #19, !dbg !3816
    #dbg_value(float %28, !3793, !DIExpression(), !3796)
  %29 = fcmp ogt float %23, 0.000000e+00, !dbg !3817
  %30 = fcmp olt float %23, 1.000000e+03
  %31 = and i1 %29, %30, !dbg !3819
  %32 = fcmp ogt float %26, 1.000000e+00
  %33 = fcmp olt float %26, 1.000000e+06
  %34 = and i1 %32, %33, !dbg !3819
  %35 = select i1 %31, i1 %34, i1 false, !dbg !3819
  %36 = fcmp olt float %27, %28
  %37 = select i1 %35, i1 %36, i1 false, !dbg !3819
  br i1 %37, label %38, label %95, !dbg !3819

38:                                               ; preds = %21
  %39 = load float, ptr %1, align 4, !dbg !3820
  %40 = fmul float %39, %39, !dbg !3821
  %41 = load float, ptr %17, align 4, !dbg !3822
  %42 = fmul float %41, %41, !dbg !3823
  %43 = fadd float %40, %42, !dbg !3824
  %44 = tail call float @Port_sqrtf(float noundef %43) #19, !dbg !3825
    #dbg_value(float %44, !3794, !DIExpression(), !3796)
  %45 = fcmp ogt float %44, %26, !dbg !3826
  %46 = load float, ptr %1, align 4, !dbg !3828
  %47 = load float, ptr %17, align 4, !dbg !3829
  br i1 %45, label %48, label %52, !dbg !3830

48:                                               ; preds = %38
  %49 = fdiv float %26, %44, !dbg !3831
  %50 = fmul float %49, %46, !dbg !3833
  store float %50, ptr %1, align 4, !dbg !3834
  %51 = fmul float %49, %47, !dbg !3835
  store float %51, ptr %17, align 4, !dbg !3836
  br label %52, !dbg !3837

52:                                               ; preds = %48, %38
  %53 = phi float [ %51, %48 ], [ %47, %38 ], !dbg !3829
  %54 = phi float [ %50, %48 ], [ %46, %38 ], !dbg !3828
  store float %54, ptr %3, align 4, !dbg !3838, !DIAssignID !3839
    #dbg_assign(float %54, !3785, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3839, ptr %3, !DIExpression(), !3796)
  %55 = load float, ptr %12, align 4, !dbg !3840
  %56 = fsub float %55, %23, !dbg !3841
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3842
  store float %56, ptr %57, align 4, !dbg !3843, !DIAssignID !3844
    #dbg_assign(float %56, !3785, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3844, ptr %57, !DIExpression(), !3796)
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3845
  store float %53, ptr %58, align 4, !dbg !3846, !DIAssignID !3847
    #dbg_assign(float %53, !3785, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3847, ptr %58, !DIExpression(), !3796)
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3848
  store float 1.000000e+00, ptr %59, align 4, !dbg !3849, !DIAssignID !3850
    #dbg_assign(float 1.000000e+00, !3785, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3850, ptr %59, !DIExpression(), !3796)
  %60 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 48) #19, !dbg !3851
  %61 = call i32 @BtlStage_ProbeGround(i32 noundef -1, ptr noundef nonnull %3, ptr noundef nonnull %4) #20, !dbg !3852
    #dbg_value(i32 %61, !3787, !DIExpression(), !3796)
  %62 = icmp slt i32 %61, -1, !dbg !3853
  br i1 %62, label %95, label %63, !dbg !3855

63:                                               ; preds = %52
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3856
  %65 = load float, ptr %64, align 4, !dbg !3856
  %66 = load float, ptr %57, align 4, !dbg !3857
  %67 = fcmp oge float %65, %66, !dbg !3858
  %68 = fadd float %28, 1.000000e+00, !dbg !3859
  %69 = fcmp ole float %65, %68, !dbg !3859
  %70 = select i1 %67, i1 %69, i1 false, !dbg !3859
    #dbg_value(i1 %70, !3789, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3796)
  %71 = fcmp ogt float %65, 0x46293E5920000000
  %72 = or i1 %71, %70, !dbg !3860
  br i1 %72, label %73, label %95, !dbg !3860

73:                                               ; preds = %63
  %74 = load float, ptr %12, align 4, !dbg !3862
  br i1 %70, label %75, label %79, !dbg !3864

75:                                               ; preds = %73
  %76 = fadd float %65, -1.000000e+00, !dbg !3866
  %77 = fcmp ogt float %74, %76, !dbg !3867
  br i1 %77, label %78, label %79, !dbg !3868

78:                                               ; preds = %75
  store float %76, ptr %12, align 4, !dbg !3869
  br label %79, !dbg !3870

79:                                               ; preds = %78, %75, %73
  %80 = phi float [ %76, %78 ], [ %74, %75 ], [ %74, %73 ], !dbg !3862
  %81 = fadd float %23, %27, !dbg !3871
  %82 = fcmp olt float %80, %81, !dbg !3872
  %83 = select i1 %82, float %81, float %80, !dbg !3873
  %84 = fsub float %28, %23, !dbg !3874
  %85 = fcmp ogt float %83, %84, !dbg !3876
  %86 = select i1 %85, float %84, float %83, !dbg !3877
  %87 = or i1 %82, %85, !dbg !3878
  br i1 %87, label %88, label %89, !dbg !3880

88:                                               ; preds = %79
  store float %86, ptr %12, align 4, !dbg !3878
  br label %89, !dbg !3878

89:                                               ; preds = %79, %88
  %90 = fadd float %65, -1.000000e+00
  %91 = fcmp ogt float %86, %90
  %92 = and i1 %70, %91, !dbg !3878
  br i1 %92, label %95, label %93, !dbg !3878

93:                                               ; preds = %89
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3881
  store float 1.000000e+00, ptr %94, align 4, !dbg !3882
  br label %95, !dbg !3883

95:                                               ; preds = %89, %7, %11, %16, %63, %52, %21, %2, %93
  %96 = phi i32 [ 0, %2 ], [ 0, %21 ], [ 0, %63 ], [ 1, %93 ], [ 0, %52 ], [ 0, %89 ], [ 0, %16 ], [ 0, %11 ], [ 0, %7 ], !dbg !3796
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !3884
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #17, !dbg !3884
  ret i32 %96, !dbg !3885
}

; Function Attrs: noimplicitfloat
declare !dbg !3886 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3889 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3890 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3891 dso_local float @BtlStage_GetTop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3892 dso_local float @BtlStage_GetBottom() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3893 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_AssistPathBlocked(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3896 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3907
    #dbg_assign(i1 poison, !3902, !DIExpression(), !3907, ptr %3, !DIExpression(), !3908)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3909
    #dbg_assign(i1 poison, !3903, !DIExpression(), !3909, ptr %4, !DIExpression(), !3908)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3910
    #dbg_assign(i1 poison, !3904, !DIExpression(), !3910, ptr %5, !DIExpression(), !3908)
  %6 = alloca float, align 4, !DIAssignID !3911
    #dbg_assign(i1 poison, !3905, !DIExpression(), !3911, ptr %6, !DIExpression(), !3908)
  %7 = alloca i32, align 4, !DIAssignID !3912
    #dbg_assign(i1 poison, !3906, !DIExpression(), !3912, ptr %7, !DIExpression(), !3908)
    #dbg_value(ptr %0, !3900, !DIExpression(), !3908)
    #dbg_value(ptr %1, !3901, !DIExpression(), !3908)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #17, !dbg !3913
  %8 = load float, ptr %0, align 4, !dbg !3914
  store float %8, ptr %3, align 4, !dbg !3915, !DIAssignID !3916
    #dbg_assign(float %8, !3902, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3916, ptr %3, !DIExpression(), !3908)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3917
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3918
  %11 = load float, ptr %10, align 4, !dbg !3918
  %12 = fadd float %11, 0xC000CCCCC0000000, !dbg !3919
  store float %12, ptr %9, align 4, !dbg !3915, !DIAssignID !3920
    #dbg_assign(float %12, !3902, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3920, ptr %9, !DIExpression(), !3908)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3917
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3921
  %15 = load float, ptr %14, align 4, !dbg !3922
  store float %15, ptr %13, align 4, !dbg !3915, !DIAssignID !3923
    #dbg_assign(float %15, !3902, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3923, ptr %13, !DIExpression(), !3908)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3917
  store float 1.000000e+00, ptr %16, align 4, !dbg !3915, !DIAssignID !3924
    #dbg_assign(float 1.000000e+00, !3902, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3924, ptr %16, !DIExpression(), !3908)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17, !dbg !3913
  %17 = load float, ptr %1, align 4, !dbg !3925
  store float %17, ptr %4, align 4, !dbg !3926, !DIAssignID !3927
    #dbg_assign(float %17, !3903, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3927, ptr %4, !DIExpression(), !3908)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3928
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3929
  %20 = load float, ptr %19, align 4, !dbg !3929
  %21 = fadd float %20, 0xC000CCCCC0000000, !dbg !3930
  store float %21, ptr %18, align 4, !dbg !3926, !DIAssignID !3931
    #dbg_assign(float %21, !3903, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3931, ptr %18, !DIExpression(), !3908)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3928
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3932
  %24 = load float, ptr %23, align 4, !dbg !3933
  store float %24, ptr %22, align 4, !dbg !3926, !DIAssignID !3934
    #dbg_assign(float %24, !3903, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3934, ptr %22, !DIExpression(), !3908)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !3928
  store float 1.000000e+00, ptr %25, align 4, !dbg !3926, !DIAssignID !3935
    #dbg_assign(float 1.000000e+00, !3903, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3935, ptr %25, !DIExpression(), !3908)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17, !dbg !3913
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #17, !dbg !3936
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #17, !dbg !3937
  %26 = call i32 @BtlCam_TraceStage(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef nonnull %7) #19, !dbg !3938
  %27 = icmp ne i32 %26, 0, !dbg !3939
  %28 = zext i1 %27 to i32, !dbg !3940
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #17, !dbg !3941
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #17, !dbg !3941
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17, !dbg !3941
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17, !dbg !3941
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #17, !dbg !3941
  ret i32 %28, !dbg !3942
}

; Function Attrs: noimplicitfloat
declare !dbg !3943 dso_local i32 @BtlCam_TraceStage(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3947 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3950 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3951 dso_local i32 @Port_Team(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3952 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3953 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3956 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3957 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3962 dso_local i32 @PortStages_GrandTournamentIsland() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3963 dso_local i32 @Battle_GetStage() local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #15

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #16

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat nosync nounwind willreturn memory(none) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree noimplicitfloat nounwind willreturn memory(read) "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #13 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #14 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #15 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #17 = { nounwind }
attributes #18 = { nobuiltin noimplicitfloat nounwind willreturn memory(none) "no-builtins" }
attributes #19 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #20 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #21 = { nobuiltin noimplicitfloat nounwind willreturn memory(read) "no-builtins" }

!llvm.dbg.cu = !{!19}
!llvm.module.flags = !{!360, !361, !362, !363, !364, !365, !366}
!llvm.ident = !{!367}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "kShrink", scope: !2, file: !3, line: 948, type: !356, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_StartPlace", scope: !3, file: !3, line: 912, type: !4, scopeLine: 912, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !303, keyInstructions: true)
!3 = !DIFile(filename: "/src/src/battle/stg_a_b.c", directory: "")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !6, !9, !9}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !11, line: 13, baseType: !12)
!11 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !11, line: 8, size: 128, elements: !13)
!13 = !{!14, !16, !17, !18}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !12, file: !11, line: 9, baseType: !15, size: 32)
!15 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !12, file: !11, line: 10, baseType: !15, size: 32, offset: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !12, file: !11, line: 11, baseType: !15, size: 32, offset: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !12, file: !11, line: 12, baseType: !15, size: 32, offset: 96)
!19 = distinct !DICompileUnit(language: DW_LANG_C89, file: !20, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !21, globals: !289, splitDebugInlining: false, nameTableKind: None)
!20 = !DIFile(filename: "/src/src/battle/stg_a_b.c", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!21 = !{!22, !23, !24, !6, !89, !79, !121, !148, !165, !166, !177, !96, !178, !190, !242, !198, !8}
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !15)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgObj", file: !26, line: 201, baseType: !27)
!26 = !DIFile(filename: "include/battle/stg_a.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgObj", file: !26, line: 187, size: 640, elements: !28)
!28 = !{!29, !30, !31, !32, !78, !81, !83, !84, !85, !86, !87, !88}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !27, file: !26, line: 188, baseType: !6, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !27, file: !26, line: 189, baseType: !6, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !27, file: !26, line: 190, baseType: !6, size: 32, offset: 64)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !27, file: !26, line: 191, baseType: !33, size: 192, offset: 96)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 192, elements: !76)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPart", file: !26, line: 180, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPart", file: !26, line: 173, size: 224, elements: !37)
!37 = !{!38, !41, !42, !43, !72, !73, !74, !75}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !36, file: !26, line: 174, baseType: !39, size: 16)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !40)
!40 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !36, file: !26, line: 175, baseType: !39, size: 16, offset: 16)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !36, file: !26, line: 176, baseType: !6, size: 32, offset: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !36, file: !26, line: 177, baseType: !44, size: 32, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNode", file: !26, line: 170, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNode", file: !26, line: 164, size: 640, elements: !47)
!47 = !{!48, !56, !57, !70, !71}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !46, file: !26, line: 165, baseType: !49, size: 512)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !11, line: 27, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !11, line: 25, size: 512, elements: !51)
!51 = !{!52}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !50, file: !11, line: 26, baseType: !53, size: 512)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 512, elements: !54)
!54 = !{!55, !55}
!55 = !DISubrange(count: 4)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !46, file: !26, line: 166, baseType: !6, size: 32, offset: 512)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !46, file: !26, line: 167, baseType: !58, size: 32, offset: 544)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgKey", file: !26, line: 161, baseType: !60)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgKey", file: !26, line: 156, size: 256, elements: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !60, file: !26, line: 157, baseType: !22, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !60, file: !26, line: 157, baseType: !22, size: 32, offset: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !60, file: !26, line: 157, baseType: !22, size: 32, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !60, file: !26, line: 158, baseType: !6, size: 32, offset: 96)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "rx", scope: !60, file: !26, line: 159, baseType: !22, size: 32, offset: 128)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "ry", scope: !60, file: !26, line: 159, baseType: !22, size: 32, offset: 160)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "rz", scope: !60, file: !26, line: 159, baseType: !22, size: 32, offset: 192)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !60, file: !26, line: 160, baseType: !6, size: 32, offset: 224)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "endFrame", scope: !46, file: !26, line: 168, baseType: !6, size: 32, offset: 576)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !46, file: !26, line: 169, baseType: !6, size: 32, offset: 608)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !36, file: !26, line: 178, baseType: !22, size: 32, offset: 96)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !36, file: !26, line: 179, baseType: !22, size: 32, offset: 128)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !36, file: !26, line: 179, baseType: !22, size: 32, offset: 160)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !36, file: !26, line: 179, baseType: !22, size: 32, offset: 192)
!76 = !{!77}
!77 = !DISubrange(count: 6)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "pieceCount", scope: !27, file: !26, line: 193, baseType: !79, size: 32, offset: 288)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !80)
!80 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !27, file: !26, line: 194, baseType: !82, size: 32, offset: 320)
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "animEnd", scope: !27, file: !26, line: 195, baseType: !6, size: 32, offset: 352)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !27, file: !26, line: 196, baseType: !6, size: 32, offset: 384)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !27, file: !26, line: 197, baseType: !6, size: 32, offset: 416)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !27, file: !26, line: 198, baseType: !6, size: 32, offset: 448)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !27, file: !26, line: 199, baseType: !6, size: 32, offset: 480)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !27, file: !26, line: 200, baseType: !10, size: 128, offset: 512)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColZone", file: !91, line: 123, baseType: !92)
!91 = !DIFile(filename: "include/battle/eft_det_b.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!92 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColZone", file: !91, line: 112, size: 512, elements: !93)
!93 = !{!94, !95, !97, !98, !100, !101, !102, !111, !112, !120}
!94 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !92, file: !91, line: 113, baseType: !6, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "mesh", scope: !92, file: !91, line: 114, baseType: !96, size: 32, offset: 32)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "nearCount", scope: !92, file: !91, line: 115, baseType: !6, size: 32, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "near", scope: !92, file: !91, line: 116, baseType: !99, size: 32, offset: 96)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !92, file: !91, line: 117, baseType: !6, size: 32, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "recCount", scope: !92, file: !91, line: 118, baseType: !6, size: 32, offset: 160)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "recs", scope: !92, file: !91, line: 119, baseType: !103, size: 32, offset: 192)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColRec", file: !91, line: 109, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColRec", file: !91, line: 104, size: 128, elements: !106)
!106 = !{!107, !108, !109, !110}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "broken", scope: !105, file: !91, line: 105, baseType: !6, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !105, file: !91, line: 106, baseType: !6, size: 32, offset: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "mesh", scope: !105, file: !91, line: 107, baseType: !96, size: 32, offset: 64)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !105, file: !91, line: 108, baseType: !6, size: 32, offset: 96)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !92, file: !91, line: 120, baseType: !6, size: 32, offset: 224)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !92, file: !91, line: 121, baseType: !113, size: 128, align: 128, offset: 256)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColVec", file: !91, line: 37, baseType: !114)
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColVec", file: !91, line: 32, size: 128, align: 128, elements: !115)
!115 = !{!116, !117, !118, !119}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !114, file: !91, line: 33, baseType: !22, size: 32)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !114, file: !91, line: 34, baseType: !22, size: 32, offset: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !114, file: !91, line: 35, baseType: !22, size: 32, offset: 64)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !114, file: !91, line: 36, baseType: !22, size: 32, offset: 96)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !92, file: !91, line: 122, baseType: !113, size: 128, align: 128, offset: 384)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRes", file: !123, line: 111, baseType: !124)
!123 = !DIFile(filename: "include/battle/battle_work.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRes", file: !123, line: 96, size: 640, elements: !125)
!125 = !{!126, !127, !128, !129, !130, !131, !132, !133, !134, !138, !139, !140, !141, !142}
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !124, file: !123, line: 97, baseType: !6, size: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !124, file: !123, line: 98, baseType: !96, size: 32, offset: 32)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !124, file: !123, line: 99, baseType: !96, size: 32, offset: 64)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !124, file: !123, line: 100, baseType: !96, size: 32, offset: 96)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !124, file: !123, line: 101, baseType: !96, size: 32, offset: 128)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "transition", scope: !124, file: !123, line: 102, baseType: !96, size: 32, offset: 160)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "sndCommon", scope: !124, file: !123, line: 103, baseType: !96, size: 32, offset: 192)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "sndStage", scope: !124, file: !123, line: 104, baseType: !96, size: 32, offset: 224)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "sndChara", scope: !124, file: !123, line: 105, baseType: !135, size: 64, offset: 256)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 64, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 2)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !124, file: !123, line: 106, baseType: !6, size: 32, offset: 320)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "stageSize", scope: !124, file: !123, line: 107, baseType: !6, size: 32, offset: 352)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !124, file: !123, line: 108, baseType: !6, size: 32, offset: 384)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "bankSize", scope: !124, file: !123, line: 109, baseType: !6, size: 32, offset: 416)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !124, file: !123, line: 110, baseType: !143, size: 192, offset: 448)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 192, elements: !146)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !145)
!145 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!146 = !{!147}
!147 = !DISubrange(count: 24)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPathTable", file: !26, line: 44, baseType: !150)
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPathTable", file: !26, line: 38, size: 160, elements: !151)
!151 = !{!152, !153, !154, !155, !164}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !150, file: !26, line: 39, baseType: !6, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !150, file: !26, line: 40, baseType: !6, size: 32, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !150, file: !26, line: 41, baseType: !6, size: 32, offset: 64)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "paths", scope: !150, file: !26, line: 42, baseType: !156, size: 32, offset: 96)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPath", file: !26, line: 36, baseType: !158)
!158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPath", file: !26, line: 31, size: 128, elements: !159)
!159 = !{!160, !161, !162, !163}
!160 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !158, file: !26, line: 32, baseType: !6, size: 32)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !158, file: !26, line: 33, baseType: !6, size: 32, offset: 32)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !158, file: !26, line: 34, baseType: !6, size: 32, offset: 64)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !158, file: !26, line: 35, baseType: !6, size: 32, offset: 96)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "relocated", scope: !150, file: !26, line: 43, baseType: !6, size: 32, offset: 128)
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 32)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMefPoint", file: !26, line: 52, baseType: !168)
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMefPoint", file: !26, line: 47, size: 384, elements: !169)
!169 = !{!170, !171, !172, !173}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !168, file: !26, line: 48, baseType: !22, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !168, file: !26, line: 49, baseType: !22, size: 32, offset: 32)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !168, file: !26, line: 50, baseType: !22, size: 32, offset: 64)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !168, file: !26, line: 51, baseType: !174, size: 288, offset: 96)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 288, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 36)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 32)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMef", file: !26, line: 64, baseType: !180)
!180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMef", file: !26, line: 55, size: 256, elements: !181)
!181 = !{!182, !183, !184, !185, !186, !187, !188, !189}
!182 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !180, file: !26, line: 56, baseType: !79, size: 32)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !180, file: !26, line: 57, baseType: !6, size: 32, offset: 32)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "count0", scope: !180, file: !26, line: 58, baseType: !6, size: 32, offset: 64)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "list0", scope: !180, file: !26, line: 59, baseType: !166, size: 32, offset: 96)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "count1", scope: !180, file: !26, line: 60, baseType: !6, size: 32, offset: 128)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "list1", scope: !180, file: !26, line: 61, baseType: !166, size: 32, offset: 160)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "count2", scope: !180, file: !26, line: 62, baseType: !6, size: 32, offset: 192)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "list2", scope: !180, file: !26, line: 63, baseType: !166, size: 32, offset: 224)
!190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !191, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgDataA", file: !26, line: 135, baseType: !192)
!192 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgDataA", file: !26, line: 112, size: 1344, elements: !193)
!193 = !{!194, !195, !196, !197, !212, !213, !222, !223, !230, !231, !240, !241, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !192, file: !26, line: 113, baseType: !6, size: 32)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !192, file: !26, line: 114, baseType: !6, size: 32, offset: 32)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "objCount", scope: !192, file: !26, line: 115, baseType: !6, size: 32, offset: 64)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "objDefs", scope: !192, file: !26, line: 115, baseType: !198, size: 32, offset: 96)
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !199, size: 32)
!199 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgObjDef", file: !26, line: 75, baseType: !200)
!200 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgObjDef", file: !26, line: 67, size: 512, elements: !201)
!201 = !{!202, !203, !204, !205, !206, !210, !211}
!202 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !200, file: !26, line: 68, baseType: !6, size: 32)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !200, file: !26, line: 69, baseType: !6, size: 32, offset: 32)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !200, file: !26, line: 70, baseType: !6, size: 32, offset: 64)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !200, file: !26, line: 71, baseType: !6, size: 32, offset: 96)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !200, file: !26, line: 72, baseType: !207, size: 128, offset: 128)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 128, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 16)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !200, file: !26, line: 73, baseType: !10, size: 128, offset: 256)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !200, file: !26, line: 74, baseType: !207, size: 128, offset: 384)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "envCount", scope: !192, file: !26, line: 116, baseType: !6, size: 32, offset: 128)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "env", scope: !192, file: !26, line: 116, baseType: !214, size: 32, offset: 160)
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 32)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgEnv", file: !26, line: 94, baseType: !216)
!216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgEnv", file: !26, line: 89, size: 128, elements: !217)
!217 = !{!218, !219, !220, !221}
!218 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !216, file: !26, line: 90, baseType: !6, size: 32)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !216, file: !26, line: 91, baseType: !6, size: 32, offset: 32)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "waterY", scope: !216, file: !26, line: 92, baseType: !22, size: 32, offset: 64)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "changeKind", scope: !216, file: !26, line: 93, baseType: !6, size: 32, offset: 96)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "lightCount", scope: !192, file: !26, line: 117, baseType: !6, size: 32, offset: 192)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !192, file: !26, line: 117, baseType: !224, size: 32, offset: 224)
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !225, size: 32)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgLight", file: !26, line: 106, baseType: !226)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgLight", file: !26, line: 103, size: 256, elements: !227)
!227 = !{!228, !229}
!228 = !DIDerivedType(tag: DW_TAG_member, name: "dirA", scope: !226, file: !26, line: 104, baseType: !10, size: 128)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !226, file: !26, line: 105, baseType: !10, size: 128, offset: 128)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "pointCount", scope: !192, file: !26, line: 118, baseType: !6, size: 32, offset: 256)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !192, file: !26, line: 118, baseType: !232, size: 32, offset: 288)
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 32)
!233 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgVec", file: !26, line: 108, baseType: !234)
!234 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgVec", file: !26, line: 108, size: 128, elements: !235)
!235 = !{!236, !237, !238, !239}
!236 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !234, file: !26, line: 108, baseType: !22, size: 32)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !234, file: !26, line: 108, baseType: !22, size: 32, offset: 32)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !234, file: !26, line: 108, baseType: !22, size: 32, offset: 64)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !234, file: !26, line: 108, baseType: !22, size: 32, offset: 96)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "startCount", scope: !192, file: !26, line: 119, baseType: !6, size: 32, offset: 320)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "starts", scope: !192, file: !26, line: 119, baseType: !242, size: 32, offset: 352)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !243, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPlace", file: !26, line: 100, baseType: !244)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPlace", file: !26, line: 97, size: 256, elements: !245)
!245 = !{!246, !247}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !244, file: !26, line: 98, baseType: !10, size: 128)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !244, file: !26, line: 99, baseType: !10, size: 128, offset: 128)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "altCount", scope: !192, file: !26, line: 120, baseType: !6, size: 32, offset: 384)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "altStarts", scope: !192, file: !26, line: 120, baseType: !242, size: 32, offset: 416)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "placeCount", scope: !192, file: !26, line: 121, baseType: !6, size: 32, offset: 448)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "places", scope: !192, file: !26, line: 121, baseType: !242, size: 32, offset: 480)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "count40", scope: !192, file: !26, line: 122, baseType: !6, size: 32, offset: 512)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "list40", scope: !192, file: !26, line: 122, baseType: !232, size: 32, offset: 544)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "count48", scope: !192, file: !26, line: 123, baseType: !6, size: 32, offset: 576)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "list48", scope: !192, file: !26, line: 123, baseType: !96, size: 32, offset: 608)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "count50", scope: !192, file: !26, line: 124, baseType: !6, size: 32, offset: 640)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "list50", scope: !192, file: !26, line: 124, baseType: !96, size: 32, offset: 672)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "count58", scope: !192, file: !26, line: 125, baseType: !6, size: 32, offset: 704)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "list58", scope: !192, file: !26, line: 125, baseType: !242, size: 32, offset: 736)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "count60", scope: !192, file: !26, line: 126, baseType: !6, size: 32, offset: 768)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "list60", scope: !192, file: !26, line: 126, baseType: !262, size: 32, offset: 800)
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRec18", file: !26, line: 109, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRec18", file: !26, line: 109, size: 192, elements: !265)
!265 = !{!266, !267, !268, !269}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !264, file: !26, line: 109, baseType: !22, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !264, file: !26, line: 109, baseType: !22, size: 32, offset: 32)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !264, file: !26, line: 109, baseType: !22, size: 32, offset: 64)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !264, file: !26, line: 109, baseType: !270, size: 96, offset: 96)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 96, elements: !271)
!271 = !{!272}
!272 = !DISubrange(count: 12)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "count68", scope: !192, file: !26, line: 127, baseType: !6, size: 32, offset: 832)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "list68", scope: !192, file: !26, line: 127, baseType: !96, size: 32, offset: 864)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "count70", scope: !192, file: !26, line: 128, baseType: !6, size: 32, offset: 896)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "list70", scope: !192, file: !26, line: 128, baseType: !96, size: 32, offset: 928)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "count78", scope: !192, file: !26, line: 129, baseType: !6, size: 32, offset: 960)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "list78", scope: !192, file: !26, line: 129, baseType: !96, size: 32, offset: 992)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "count80", scope: !192, file: !26, line: 130, baseType: !6, size: 32, offset: 1024)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "list80", scope: !192, file: !26, line: 130, baseType: !96, size: 32, offset: 1056)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "count88", scope: !192, file: !26, line: 131, baseType: !6, size: 32, offset: 1088)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "list88", scope: !192, file: !26, line: 131, baseType: !96, size: 32, offset: 1120)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "count90", scope: !192, file: !26, line: 132, baseType: !6, size: 32, offset: 1152)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "list90", scope: !192, file: !26, line: 132, baseType: !96, size: 32, offset: 1184)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "count98", scope: !192, file: !26, line: 133, baseType: !6, size: 32, offset: 1216)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "list98", scope: !192, file: !26, line: 133, baseType: !96, size: 32, offset: 1248)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "countA0", scope: !192, file: !26, line: 134, baseType: !6, size: 32, offset: 1280)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "listA0", scope: !192, file: !26, line: 134, baseType: !96, size: 32, offset: 1312)
!289 = !{!0, !290, !294, !299}
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(scope: null, file: !3, line: 1005, type: !292, isLocal: true, isDefinition: true)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !293, size: 288, elements: !175)
!293 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!294 = !DIGlobalVariableExpression(var: !295, expr: !DIExpression())
!295 = distinct !DIGlobalVariable(scope: null, file: !3, line: 1006, type: !296, isLocal: true, isDefinition: true)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !293, size: 472, elements: !297)
!297 = !{!298}
!298 = !DISubrange(count: 59)
!299 = !DIGlobalVariableExpression(var: !300, expr: !DIExpression())
!300 = distinct !DIGlobalVariable(name: "sPortStart", scope: !19, file: !3, line: 886, type: !301, isLocal: true, isDefinition: true)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1024, elements: !302)
!302 = !{!209, !137}
!303 = !{!304, !305, !306, !307, !308, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !336, !337, !340, !341, !342, !343, !344, !346, !347, !348, !349, !350, !351, !352, !355}
!304 = !DILocalVariable(name: "side", arg: 1, scope: !2, file: !3, line: 912, type: !6)
!305 = !DILocalVariable(name: "pos", arg: 2, scope: !2, file: !3, line: 912, type: !9)
!306 = !DILocalVariable(name: "rot", arg: 3, scope: !2, file: !3, line: 912, type: !9)
!307 = !DILocalVariable(name: "starts", scope: !2, file: !3, line: 913, type: !242)
!308 = !DILocalVariable(name: "hit", scope: !2, file: !3, line: 914, type: !309)
!309 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgGroundHit", file: !26, line: 250, baseType: !310)
!310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgGroundHit", file: !26, line: 247, size: 384, elements: !311)
!311 = !{!312, !313, !314, !315}
!312 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !310, file: !26, line: 248, baseType: !22, size: 32)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !310, file: !26, line: 248, baseType: !22, size: 32, offset: 32)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !310, file: !26, line: 248, baseType: !22, size: 32, offset: 64)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !310, file: !26, line: 249, baseType: !174, size: 288, offset: 96)
!316 = !DILocalVariable(name: "lead", scope: !2, file: !3, line: 915, type: !10)
!317 = !DILocalVariable(name: "team", scope: !2, file: !3, line: 916, type: !6)
!318 = !DILocalVariable(name: "same", scope: !2, file: !3, line: 916, type: !6)
!319 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 916, type: !6)
!320 = !DILocalVariable(name: "zone", scope: !2, file: !3, line: 916, type: !6)
!321 = !DILocalVariable(name: "tries", scope: !2, file: !3, line: 916, type: !6)
!322 = !DILocalVariable(name: "dx", scope: !2, file: !3, line: 917, type: !22)
!323 = !DILocalVariable(name: "dz", scope: !2, file: !3, line: 917, type: !22)
!324 = !DILocalVariable(name: "dist", scope: !2, file: !3, line: 918, type: !22)
!325 = !DILocalVariable(name: "ux", scope: !2, file: !3, line: 918, type: !22)
!326 = !DILocalVariable(name: "uz", scope: !2, file: !3, line: 918, type: !22)
!327 = !DILocalVariable(name: "cx", scope: !2, file: !3, line: 918, type: !22)
!328 = !DILocalVariable(name: "cz", scope: !2, file: !3, line: 918, type: !22)
!329 = !DILocalVariable(name: "leaderY", scope: !2, file: !3, line: 918, type: !22)
!330 = !DILocalVariable(name: "tx", scope: !2, file: !3, line: 918, type: !22)
!331 = !DILocalVariable(name: "tz", scope: !2, file: !3, line: 918, type: !22)
!332 = !DILocalVariable(name: "others", scope: !2, file: !3, line: 920, type: !6)
!333 = !DILocalVariable(name: "slot", scope: !334, file: !3, line: 949, type: !6)
!334 = distinct !DILexicalBlock(scope: !335, file: !3, line: 947, column: 56)
!335 = distinct !DILexicalBlock(scope: !2, file: !3, line: 947, column: 5)
!336 = !DILocalVariable(name: "shrink", scope: !334, file: !3, line: 950, type: !22)
!337 = !DILocalVariable(name: "row", scope: !338, file: !3, line: 953, type: !6)
!338 = distinct !DILexicalBlock(scope: !339, file: !3, line: 952, column: 23)
!339 = distinct !DILexicalBlock(scope: !334, file: !3, line: 952, column: 13)
!340 = !DILocalVariable(name: "stepSide", scope: !338, file: !3, line: 954, type: !22)
!341 = !DILocalVariable(name: "stepBack", scope: !338, file: !3, line: 954, type: !22)
!342 = !DILocalVariable(name: "out", scope: !338, file: !3, line: 955, type: !22)
!343 = !DILocalVariable(name: "back", scope: !338, file: !3, line: 955, type: !22)
!344 = !DILocalVariable(name: "half", scope: !345, file: !3, line: 971, type: !6)
!345 = distinct !DILexicalBlock(scope: !339, file: !3, line: 967, column: 16)
!346 = !DILocalVariable(name: "inHalf", scope: !345, file: !3, line: 971, type: !6)
!347 = !DILocalVariable(name: "turn", scope: !345, file: !3, line: 972, type: !22)
!348 = !DILocalVariable(name: "c", scope: !345, file: !3, line: 973, type: !22)
!349 = !DILocalVariable(name: "sn", scope: !345, file: !3, line: 973, type: !22)
!350 = !DILocalVariable(name: "vx", scope: !345, file: !3, line: 974, type: !22)
!351 = !DILocalVariable(name: "vz", scope: !345, file: !3, line: 974, type: !22)
!352 = !DILocalVariable(name: "ox", scope: !353, file: !3, line: 981, type: !22)
!353 = distinct !DILexicalBlock(scope: !354, file: !3, line: 980, column: 50)
!354 = distinct !DILexicalBlock(scope: !334, file: !3, line: 980, column: 9)
!355 = !DILocalVariable(name: "oz", scope: !353, file: !3, line: 982, type: !22)
!356 = !DICompositeType(tag: DW_TAG_array_type, baseType: !357, size: 160, elements: !358)
!357 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!358 = !{!359}
!359 = !DISubrange(count: 5)
!360 = !{i32 7, !"Dwarf Version", i32 4}
!361 = !{i32 2, !"Debug Info Version", i32 3}
!362 = !{i32 1, !"wchar_size", i32 2}
!363 = !{i32 8, !"PIC Level", i32 2}
!364 = !{i32 7, !"uwtable", i32 2}
!365 = !{i32 1, !"MaxTLSAlign", i32 65536}
!366 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!367 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!368 = distinct !DISubprogram(name: "StgPart_Animate", scope: !3, file: !3, line: 119, type: !369, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !372, keyInstructions: true)
!369 = !DISubroutineType(types: !370)
!370 = !{null, !371, !22, !9}
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!372 = !{!373, !374, !375, !376, !377, !378, !379, !380, !381}
!373 = !DILocalVariable(name: "part", arg: 1, scope: !368, file: !3, line: 119, type: !371)
!374 = !DILocalVariable(name: "frame", arg: 2, scope: !368, file: !3, line: 119, type: !22)
!375 = !DILocalVariable(name: "out", arg: 3, scope: !368, file: !3, line: 119, type: !9)
!376 = !DILocalVariable(name: "pos", scope: !368, file: !3, line: 120, type: !10)
!377 = !DILocalVariable(name: "rot", scope: !368, file: !3, line: 121, type: !10)
!378 = !DILocalVariable(name: "node", scope: !368, file: !3, line: 122, type: !44)
!379 = !DILocalVariable(name: "keys", scope: !368, file: !3, line: 123, type: !58)
!380 = !DILocalVariable(name: "i", scope: !368, file: !3, line: 124, type: !6)
!381 = !DILocalVariable(name: "t", scope: !368, file: !3, line: 125, type: !22)
!382 = distinct !DIAssignID()
!383 = !DILocation(line: 0, scope: !368)
!384 = !DILocation(line: 120, column: 5, scope: !368)
!385 = !DILocation(line: 122, column: 43, scope: !368)
!386 = !DILocation(line: 122, column: 43, scope: !368, atomGroup: 1, atomRank: 2)
!387 = !DILocation(line: 123, column: 42, scope: !368)
!388 = !DILocation(line: 123, column: 42, scope: !368, atomGroup: 2, atomRank: 2)
!389 = !DILocation(line: 128, column: 9, scope: !368)
!390 = distinct !DIAssignID()
!391 = !DILocation(line: 129, column: 20, scope: !392)
!392 = distinct !DILexicalBlock(scope: !368, file: !3, line: 129, column: 9)
!393 = !DILocation(line: 129, column: 9, scope: !392)
!394 = !DILocation(line: 129, column: 29, scope: !392, atomGroup: 5, atomRank: 2)
!395 = !DILocation(line: 129, column: 29, scope: !392, atomGroup: 5, atomRank: 1)
!396 = !DILocation(line: 141, column: 19, scope: !397, atomGroup: 95, atomRank: 1)
!397 = distinct !DILexicalBlock(scope: !368, file: !3, line: 141, column: 5)
!398 = !DILocation(line: 141, column: 5, scope: !368, atomGroup: 96, atomRank: 1)
!399 = !DILocation(line: 130, column: 17, scope: !400)
!400 = distinct !DILexicalBlock(scope: !392, file: !3, line: 129, column: 39)
!401 = !DILocation(line: 130, column: 42, scope: !400, atomGroup: 6, atomRank: 2)
!402 = !DILocation(line: 130, column: 15, scope: !400, atomGroup: 6, atomRank: 1)
!403 = distinct !DIAssignID()
!404 = !DILocation(line: 131, column: 42, scope: !400)
!405 = !DILocation(line: 131, column: 42, scope: !400, atomGroup: 7, atomRank: 2)
!406 = !DILocation(line: 131, column: 13, scope: !400)
!407 = !DILocation(line: 131, column: 15, scope: !400, atomGroup: 7, atomRank: 1)
!408 = distinct !DIAssignID()
!409 = !DILocation(line: 132, column: 42, scope: !400)
!410 = !DILocation(line: 132, column: 42, scope: !400, atomGroup: 8, atomRank: 2)
!411 = !DILocation(line: 132, column: 13, scope: !400)
!412 = !DILocation(line: 132, column: 15, scope: !400, atomGroup: 8, atomRank: 1)
!413 = distinct !DIAssignID()
!414 = !DILocation(line: 133, column: 15, scope: !400, atomGroup: 9, atomRank: 1)
!415 = distinct !DIAssignID()
!416 = !DILocation(line: 134, column: 90, scope: !400)
!417 = !DILocation(line: 134, column: 94, scope: !400)
!418 = !DILocation(line: 134, column: 110, scope: !400)
!419 = !DILocation(line: 134, column: 17, scope: !400, atomGroup: 10, atomRank: 2)
!420 = !DILocation(line: 135, column: 90, scope: !400)
!421 = !DILocation(line: 135, column: 94, scope: !400)
!422 = !DILocation(line: 135, column: 110, scope: !400)
!423 = !DILocation(line: 135, column: 17, scope: !400, atomGroup: 11, atomRank: 2)
!424 = !DILocation(line: 136, column: 90, scope: !400)
!425 = !DILocation(line: 136, column: 94, scope: !400)
!426 = !DILocation(line: 136, column: 110, scope: !400)
!427 = !DILocation(line: 136, column: 17, scope: !400, atomGroup: 12, atomRank: 2)
!428 = !DILocation(line: 139, column: 9, scope: !400, atomGroup: 14, atomRank: 1)
!429 = !DILocation(line: 141, column: 38, scope: !397, atomGroup: 50, atomRank: 2)
!430 = !DILocation(line: 141, column: 19, scope: !397, atomGroup: 16, atomRank: 1)
!431 = !DILocation(line: 141, column: 5, scope: !368, atomGroup: 17, atomRank: 1)
!432 = distinct !{!432, !433, !434}
!433 = !DILocation(line: 141, column: 5, scope: !368)
!434 = !DILocation(line: 179, column: 5, scope: !368)
!435 = !DILocation(line: 142, column: 18, scope: !436)
!436 = distinct !DILexicalBlock(scope: !437, file: !3, line: 142, column: 13)
!437 = distinct !DILexicalBlock(scope: !397, file: !3, line: 141, column: 42)
!438 = !DILocation(line: 142, column: 30, scope: !436)
!439 = !DILocation(line: 142, column: 13, scope: !436)
!440 = !DILocation(line: 142, column: 36, scope: !436, atomGroup: 18, atomRank: 2)
!441 = !DILocation(line: 142, column: 36, scope: !436, atomGroup: 18, atomRank: 1)
!442 = !DILocation(line: 143, column: 33, scope: !443, atomGroup: 19, atomRank: 2)
!443 = distinct !DILexicalBlock(scope: !436, file: !3, line: 142, column: 46)
!444 = !DILocation(line: 143, column: 19, scope: !443, atomGroup: 19, atomRank: 1)
!445 = distinct !DIAssignID()
!446 = !DILocation(line: 144, column: 33, scope: !443)
!447 = !DILocation(line: 144, column: 33, scope: !443, atomGroup: 20, atomRank: 2)
!448 = !DILocation(line: 144, column: 17, scope: !443)
!449 = !DILocation(line: 144, column: 19, scope: !443, atomGroup: 20, atomRank: 1)
!450 = distinct !DIAssignID()
!451 = !DILocation(line: 145, column: 33, scope: !443)
!452 = !DILocation(line: 145, column: 33, scope: !443, atomGroup: 21, atomRank: 2)
!453 = !DILocation(line: 145, column: 17, scope: !443)
!454 = !DILocation(line: 145, column: 19, scope: !443, atomGroup: 21, atomRank: 1)
!455 = distinct !DIAssignID()
!456 = !DILocation(line: 146, column: 19, scope: !443, atomGroup: 22, atomRank: 1)
!457 = distinct !DIAssignID()
!458 = !DILocation(line: 147, column: 81, scope: !443)
!459 = !DILocation(line: 147, column: 85, scope: !443)
!460 = !DILocation(line: 147, column: 101, scope: !443)
!461 = !DILocation(line: 147, column: 21, scope: !443, atomGroup: 23, atomRank: 2)
!462 = !DILocation(line: 148, column: 81, scope: !443)
!463 = !DILocation(line: 148, column: 85, scope: !443)
!464 = !DILocation(line: 148, column: 101, scope: !443)
!465 = !DILocation(line: 148, column: 21, scope: !443, atomGroup: 24, atomRank: 2)
!466 = !DILocation(line: 149, column: 81, scope: !443)
!467 = !DILocation(line: 149, column: 85, scope: !443)
!468 = !DILocation(line: 149, column: 101, scope: !443)
!469 = !DILocation(line: 149, column: 21, scope: !443, atomGroup: 25, atomRank: 2)
!470 = !DILocation(line: 152, column: 13, scope: !443, atomGroup: 27, atomRank: 1)
!471 = !DILocation(line: 154, column: 36, scope: !472, atomGroup: 28, atomRank: 2)
!472 = distinct !DILexicalBlock(scope: !437, file: !3, line: 154, column: 13)
!473 = !DILocation(line: 0, scope: !437)
!474 = !DILocation(line: 154, column: 44, scope: !472, atomGroup: 28, atomRank: 1)
!475 = !DILocation(line: 155, column: 24, scope: !476)
!476 = distinct !DILexicalBlock(scope: !472, file: !3, line: 154, column: 75)
!477 = !DILocation(line: 155, column: 72, scope: !476)
!478 = !DILocation(line: 155, column: 50, scope: !476, atomGroup: 30, atomRank: 2)
!479 = !DILocation(line: 156, column: 79, scope: !476)
!480 = !DILocation(line: 156, column: 82, scope: !476)
!481 = !DILocation(line: 156, column: 114, scope: !476)
!482 = !DILocation(line: 156, column: 117, scope: !476)
!483 = !DILocation(line: 156, column: 99, scope: !476)
!484 = !DILocation(line: 156, column: 135, scope: !476)
!485 = !DILocation(line: 156, column: 139, scope: !476)
!486 = !DILocation(line: 156, column: 157, scope: !476)
!487 = !DILocation(line: 156, column: 173, scope: !476)
!488 = !DILocation(line: 156, column: 21, scope: !476, atomGroup: 31, atomRank: 2)
!489 = !DILocation(line: 157, column: 79, scope: !476)
!490 = !DILocation(line: 157, column: 82, scope: !476)
!491 = !DILocation(line: 157, column: 114, scope: !476)
!492 = !DILocation(line: 157, column: 117, scope: !476)
!493 = !DILocation(line: 157, column: 99, scope: !476)
!494 = !DILocation(line: 157, column: 135, scope: !476)
!495 = !DILocation(line: 157, column: 139, scope: !476)
!496 = !DILocation(line: 157, column: 157, scope: !476)
!497 = !DILocation(line: 157, column: 173, scope: !476)
!498 = !DILocation(line: 157, column: 21, scope: !476, atomGroup: 32, atomRank: 2)
!499 = !DILocation(line: 158, column: 79, scope: !476)
!500 = !DILocation(line: 158, column: 82, scope: !476)
!501 = !DILocation(line: 158, column: 114, scope: !476)
!502 = !DILocation(line: 158, column: 117, scope: !476)
!503 = !DILocation(line: 158, column: 99, scope: !476)
!504 = !DILocation(line: 158, column: 135, scope: !476)
!505 = !DILocation(line: 158, column: 139, scope: !476)
!506 = !DILocation(line: 158, column: 157, scope: !476)
!507 = !DILocation(line: 158, column: 173, scope: !476)
!508 = !DILocation(line: 158, column: 21, scope: !476, atomGroup: 33, atomRank: 2)
!509 = !DILocation(line: 160, column: 30, scope: !476)
!510 = !DILocation(line: 160, column: 46, scope: !476)
!511 = !DILocation(line: 160, column: 32, scope: !476)
!512 = !DILocation(line: 160, column: 49, scope: !476)
!513 = !DILocation(line: 160, column: 53, scope: !476, atomGroup: 35, atomRank: 2)
!514 = !DILocation(line: 160, column: 19, scope: !476, atomGroup: 35, atomRank: 1)
!515 = distinct !DIAssignID()
!516 = !DILocation(line: 161, column: 30, scope: !476)
!517 = !DILocation(line: 161, column: 46, scope: !476)
!518 = !DILocation(line: 161, column: 32, scope: !476)
!519 = !DILocation(line: 161, column: 49, scope: !476)
!520 = !DILocation(line: 161, column: 53, scope: !476, atomGroup: 36, atomRank: 2)
!521 = !DILocation(line: 161, column: 17, scope: !476)
!522 = !DILocation(line: 161, column: 19, scope: !476, atomGroup: 36, atomRank: 1)
!523 = distinct !DIAssignID()
!524 = !DILocation(line: 162, column: 30, scope: !476)
!525 = !DILocation(line: 162, column: 46, scope: !476)
!526 = !DILocation(line: 162, column: 32, scope: !476)
!527 = !DILocation(line: 162, column: 49, scope: !476)
!528 = !DILocation(line: 162, column: 53, scope: !476, atomGroup: 37, atomRank: 2)
!529 = !DILocation(line: 162, column: 17, scope: !476)
!530 = !DILocation(line: 162, column: 19, scope: !476, atomGroup: 37, atomRank: 1)
!531 = distinct !DIAssignID()
!532 = !DILocation(line: 163, column: 19, scope: !476, atomGroup: 38, atomRank: 1)
!533 = distinct !DIAssignID()
!534 = !DILocation(line: 165, column: 13, scope: !476, atomGroup: 39, atomRank: 1)
!535 = !DILocation(line: 167, column: 19, scope: !536, atomGroup: 40, atomRank: 2)
!536 = distinct !DILexicalBlock(scope: !437, file: !3, line: 167, column: 13)
!537 = !DILocation(line: 167, column: 19, scope: !536, atomGroup: 40, atomRank: 1)
!538 = !DILocation(line: 168, column: 29, scope: !539, atomGroup: 41, atomRank: 2)
!539 = distinct !DILexicalBlock(scope: !536, file: !3, line: 167, column: 42)
!540 = !DILocation(line: 168, column: 19, scope: !539, atomGroup: 41, atomRank: 1)
!541 = distinct !DIAssignID()
!542 = !DILocation(line: 169, column: 29, scope: !539)
!543 = !DILocation(line: 169, column: 29, scope: !539, atomGroup: 42, atomRank: 2)
!544 = !DILocation(line: 169, column: 17, scope: !539)
!545 = !DILocation(line: 169, column: 19, scope: !539, atomGroup: 42, atomRank: 1)
!546 = distinct !DIAssignID()
!547 = !DILocation(line: 170, column: 29, scope: !539)
!548 = !DILocation(line: 170, column: 29, scope: !539, atomGroup: 43, atomRank: 2)
!549 = !DILocation(line: 170, column: 17, scope: !539)
!550 = !DILocation(line: 170, column: 19, scope: !539, atomGroup: 43, atomRank: 1)
!551 = distinct !DIAssignID()
!552 = !DILocation(line: 171, column: 19, scope: !539, atomGroup: 44, atomRank: 1)
!553 = distinct !DIAssignID()
!554 = !DILocation(line: 172, column: 77, scope: !539)
!555 = !DILocation(line: 172, column: 81, scope: !539)
!556 = !DILocation(line: 172, column: 97, scope: !539)
!557 = !DILocation(line: 172, column: 21, scope: !539, atomGroup: 45, atomRank: 2)
!558 = !DILocation(line: 173, column: 77, scope: !539)
!559 = !DILocation(line: 173, column: 81, scope: !539)
!560 = !DILocation(line: 173, column: 97, scope: !539)
!561 = !DILocation(line: 173, column: 21, scope: !539, atomGroup: 46, atomRank: 2)
!562 = !DILocation(line: 174, column: 77, scope: !539)
!563 = !DILocation(line: 174, column: 81, scope: !539)
!564 = !DILocation(line: 174, column: 97, scope: !539)
!565 = !DILocation(line: 174, column: 21, scope: !539, atomGroup: 47, atomRank: 2)
!566 = !DILocation(line: 177, column: 13, scope: !539, atomGroup: 49, atomRank: 1)
!567 = !DILocation(line: 180, column: 1, scope: !368)
!568 = !DILocation(line: 180, column: 1, scope: !368, atomGroup: 52, atomRank: 1)
!569 = !DISubprogram(name: "Stg_WrapRange", scope: !3, file: !3, line: 100, type: !570, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!570 = !DISubroutineType(types: !571)
!571 = !{!22, !22, !22, !22}
!572 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !3, file: !3, line: 31, type: !573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!573 = !DISubroutineType(types: !574)
!574 = !{null}
!575 = !DISubprogram(name: "StgVu_RotateX", scope: !3, file: !3, line: 93, type: !576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!576 = !DISubroutineType(types: !577)
!577 = !{null, !22}
!578 = !DISubprogram(name: "StgVu_RotateY", scope: !3, file: !3, line: 94, type: !576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!579 = !DISubprogram(name: "StgVu_RotateZ", scope: !3, file: !3, line: 92, type: !576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!580 = !DISubprogram(name: "Vu0Cur_Translate", scope: !3, file: !3, line: 32, type: !581, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!581 = !DISubroutineType(types: !582)
!582 = !{null, !9}
!583 = !DISubprogram(name: "Vu0Cur_StoreMtx", scope: !3, file: !3, line: 33, type: !584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!584 = !DISubroutineType(types: !585)
!585 = !{null, !586}
!586 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!587 = !DISubprogram(name: "Vec4_Copy", scope: !3, file: !3, line: 21, type: !588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!588 = !DISubroutineType(types: !589)
!589 = !{null, !9, !9}
!590 = distinct !DISubprogram(name: "StgObj_GetDust", scope: !3, file: !3, line: 196, type: !591, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !595, keyInstructions: true)
!591 = !DISubroutineType(types: !592)
!592 = !{!6, !593, !594}
!593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!595 = !{!596, !597, !598, !599}
!596 = !DILocalVariable(name: "obj", arg: 1, scope: !590, file: !3, line: 196, type: !593)
!597 = !DILocalVariable(name: "scale", arg: 2, scope: !590, file: !3, line: 196, type: !594)
!598 = !DILocalVariable(name: "type", scope: !590, file: !3, line: 197, type: !6)
!599 = !DILocalVariable(name: "small", scope: !590, file: !3, line: 198, type: !6)
!600 = !DILocation(line: 0, scope: !590)
!601 = !DILocation(line: 197, column: 21, scope: !590)
!602 = !DILocation(line: 197, column: 21, scope: !590, atomGroup: 1, atomRank: 2)
!603 = !DILocation(line: 200, column: 10, scope: !590, atomGroup: 3, atomRank: 2)
!604 = !DILocation(line: 201, column: 14, scope: !605, atomGroup: 4, atomRank: 2)
!605 = distinct !DILexicalBlock(scope: !590, file: !3, line: 201, column: 9)
!606 = !DILocation(line: 201, column: 14, scope: !605, atomGroup: 4, atomRank: 1)
!607 = !DILocation(line: 198, column: 22, scope: !590, atomGroup: 2, atomRank: 2)
!608 = !DILocation(line: 204, column: 9, scope: !609, atomGroup: 6, atomRank: 2)
!609 = distinct !DILexicalBlock(scope: !590, file: !3, line: 204, column: 9)
!610 = !DILocation(line: 0, scope: !609)
!611 = !DILocation(line: 209, column: 16, scope: !612)
!612 = distinct !DILexicalBlock(scope: !590, file: !3, line: 209, column: 9)
!613 = !DILocation(line: 209, column: 21, scope: !612)
!614 = !DILocation(line: 209, column: 21, scope: !612, atomGroup: 9, atomRank: 2)
!615 = !DILocation(line: 209, column: 21, scope: !612, atomGroup: 9, atomRank: 1)
!616 = !DILocation(line: 209, column: 58, scope: !617)
!617 = distinct !DILexicalBlock(scope: !590, file: !3, line: 209, column: 46)
!618 = !DILocation(line: 209, column: 58, scope: !617, atomGroup: 11, atomRank: 2)
!619 = !DILocation(line: 209, column: 58, scope: !617, atomGroup: 11, atomRank: 1)
!620 = !DILocation(line: 209, scope: !590, atomGroup: 14, atomRank: 1)
!621 = !DILocation(line: 210, column: 1, scope: !590, atomGroup: 16, atomRank: 1)
!622 = distinct !DISubprogram(name: "StgObj_GetMaterial", scope: !3, file: !3, line: 213, type: !623, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !625, keyInstructions: true)
!623 = !DISubroutineType(types: !624)
!624 = !{!6, !593}
!625 = !{!626}
!626 = !DILocalVariable(name: "obj", arg: 1, scope: !622, file: !3, line: 213, type: !593)
!627 = !DILocation(line: 0, scope: !622)
!628 = !DILocation(line: 214, column: 16, scope: !629)
!629 = distinct !DILexicalBlock(scope: !622, file: !3, line: 214, column: 9)
!630 = !DILocation(line: 214, column: 21, scope: !629)
!631 = !DILocation(line: 214, column: 21, scope: !629, atomGroup: 1, atomRank: 2)
!632 = !DILocation(line: 214, column: 21, scope: !629, atomGroup: 1, atomRank: 1)
!633 = !DILocation(line: 214, column: 58, scope: !634)
!634 = distinct !DILexicalBlock(scope: !622, file: !3, line: 214, column: 46)
!635 = !DILocation(line: 214, column: 58, scope: !634, atomGroup: 3, atomRank: 2)
!636 = !DILocation(line: 214, column: 58, scope: !634, atomGroup: 3, atomRank: 1)
!637 = !DILocation(line: 214, scope: !622, atomGroup: 6, atomRank: 1)
!638 = !DILocation(line: 214, scope: !622, atomGroup: 2, atomRank: 1)
!639 = !DILocation(line: 215, column: 1, scope: !622, atomGroup: 8, atomRank: 1)
!640 = distinct !DISubprogram(name: "BtlStage_CountItemHolders", scope: !3, file: !3, line: 220, type: !641, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !643, keyInstructions: true)
!641 = !DISubroutineType(types: !642)
!642 = !{!6}
!643 = !{!644, !645}
!644 = !DILocalVariable(name: "i", scope: !640, file: !3, line: 221, type: !6)
!645 = !DILocalVariable(name: "n", scope: !640, file: !3, line: 221, type: !6)
!646 = !DILocation(line: 0, scope: !640)
!647 = !DILocation(line: 223, column: 9, scope: !648)
!648 = distinct !DILexicalBlock(scope: !640, file: !3, line: 223, column: 9)
!649 = !DILocation(line: 223, column: 19, scope: !648, atomGroup: 2, atomRank: 2)
!650 = !DILocation(line: 223, column: 24, scope: !648, atomGroup: 2, atomRank: 1)
!651 = !DILocation(line: 223, column: 38, scope: !648)
!652 = !DILocation(line: 223, column: 43, scope: !648, atomGroup: 3, atomRank: 2)
!653 = !DILocation(line: 223, column: 24, scope: !648, atomGroup: 3, atomRank: 1)
!654 = !DILocation(line: 226, column: 19, scope: !655, atomGroup: 97, atomRank: 1)
!655 = distinct !DILexicalBlock(scope: !640, file: !3, line: 226, column: 5)
!656 = !DILocation(line: 226, column: 5, scope: !640, atomGroup: 98, atomRank: 1)
!657 = !DILocation(line: 226, column: 5, scope: !640)
!658 = !DILocation(line: 227, column: 13, scope: !659)
!659 = distinct !DILexicalBlock(scope: !660, file: !3, line: 227, column: 13)
!660 = distinct !DILexicalBlock(scope: !655, file: !3, line: 226, column: 47)
!661 = !DILocation(line: 227, column: 32, scope: !659)
!662 = !DILocation(line: 227, column: 37, scope: !659, atomGroup: 8, atomRank: 1)
!663 = !DILocation(line: 227, column: 37, scope: !659, atomGroup: 190, atomRank: 1)
!664 = !DILocation(line: 227, column: 37, scope: !659, atomGroup: 194, atomRank: 1)
!665 = !DILocation(line: 227, column: 37, scope: !659, atomGroup: 198, atomRank: 1)
!666 = !DILocation(line: 226, column: 43, scope: !655, atomGroup: 199, atomRank: 2)
!667 = !DILocation(line: 226, column: 5, scope: !640, atomGroup: 201, atomRank: 1)
!668 = distinct !{!668, !657, !669}
!669 = !DILocation(line: 230, column: 5, scope: !640)
!670 = !DILocation(line: 226, column: 5, scope: !640, atomGroup: 7, atomRank: 1)
!671 = !DILocation(line: 227, column: 37, scope: !659, atomGroup: 186, atomRank: 1)
!672 = !DILocation(line: 226, column: 43, scope: !655, atomGroup: 187, atomRank: 2)
!673 = !DILocation(line: 226, column: 5, scope: !640, atomGroup: 189, atomRank: 1)
!674 = distinct !{!674, !675}
!675 = !{!"llvm.loop.unroll.disable"}
!676 = !DILocation(line: 232, column: 1, scope: !640, atomGroup: 13, atomRank: 1)
!677 = distinct !DISubprogram(name: "StgObj_GetItemPos", scope: !3, file: !3, line: 235, type: !678, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !680, keyInstructions: true)
!678 = !DISubroutineType(types: !679)
!679 = !{!6, !9, !593, !6}
!680 = !{!681, !682, !683}
!681 = !DILocalVariable(name: "out", arg: 1, scope: !677, file: !3, line: 235, type: !9)
!682 = !DILocalVariable(name: "obj", arg: 2, scope: !677, file: !3, line: 235, type: !593)
!683 = !DILocalVariable(name: "idx", arg: 3, scope: !677, file: !3, line: 235, type: !6)
!684 = !DILocation(line: 0, scope: !677)
!685 = !DILocation(line: 236, column: 16, scope: !686)
!686 = distinct !DILexicalBlock(scope: !677, file: !3, line: 236, column: 9)
!687 = !DILocation(line: 236, column: 21, scope: !686)
!688 = !DILocation(line: 236, column: 21, scope: !686, atomGroup: 1, atomRank: 2)
!689 = !DILocation(line: 236, column: 9, scope: !686, atomGroup: 1, atomRank: 1)
!690 = !DILocation(line: 239, column: 21, scope: !677)
!691 = !DILocation(line: 239, column: 32, scope: !677)
!692 = !DILocation(line: 239, column: 38, scope: !677)
!693 = !DILocation(line: 239, column: 47, scope: !677)
!694 = !DILocation(line: 239, column: 20, scope: !677)
!695 = !DILocation(line: 239, column: 5, scope: !677)
!696 = !DILocation(line: 240, column: 5, scope: !677, atomGroup: 3, atomRank: 1)
!697 = !DILocation(line: 241, column: 1, scope: !677, atomGroup: 4, atomRank: 1)
!698 = distinct !DISubprogram(name: "BtlStage_BreakObj", scope: !3, file: !3, line: 260, type: !699, scopeLine: 260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !710, keyInstructions: true)
!699 = !DISubroutineType(types: !700)
!700 = !{!6, !6, !9, !701}
!701 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !702, size: 64)
!702 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgBreakInfo", file: !26, line: 226, baseType: !703)
!703 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgBreakInfo", file: !26, line: 220, size: 256, elements: !704)
!704 = !{!705, !706, !707, !708, !709}
!705 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !703, file: !26, line: 221, baseType: !10, size: 128)
!706 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !703, file: !26, line: 222, baseType: !22, size: 32, offset: 128)
!707 = !DIDerivedType(tag: DW_TAG_member, name: "types", scope: !703, file: !26, line: 223, baseType: !6, size: 32, offset: 160)
!708 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !703, file: !26, line: 224, baseType: !6, size: 32, offset: 192)
!709 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !703, file: !26, line: 225, baseType: !6, size: 32, offset: 224)
!710 = !{!711, !712, !713, !714, !715, !716, !717, !718, !719, !720, !721, !724, !725, !726, !727, !728, !729, !730, !731}
!711 = !DILocalVariable(name: "idx", arg: 1, scope: !698, file: !3, line: 260, type: !6)
!712 = !DILocalVariable(name: "hitPos", arg: 2, scope: !698, file: !3, line: 260, type: !9)
!713 = !DILocalVariable(name: "info", arg: 3, scope: !698, file: !3, line: 260, type: !701)
!714 = !DILocalVariable(name: "pos", scope: !698, file: !3, line: 261, type: !10)
!715 = !DILocalVariable(name: "objs", scope: !698, file: !3, line: 262, type: !24)
!716 = !DILocalVariable(name: "obj", scope: !698, file: !3, line: 263, type: !24)
!717 = !DILocalVariable(name: "part", scope: !698, file: !3, line: 264, type: !34)
!718 = !DILocalVariable(name: "p", scope: !698, file: !3, line: 265, type: !34)
!719 = !DILocalVariable(name: "q", scope: !698, file: !3, line: 266, type: !34)
!720 = !DILocalVariable(name: "i", scope: !698, file: !3, line: 267, type: !79)
!721 = !DILocalVariable(name: "shake", scope: !722, file: !3, line: 291, type: !6)
!722 = distinct !DILexicalBlock(scope: !723, file: !3, line: 287, column: 20)
!723 = distinct !DILexicalBlock(scope: !698, file: !3, line: 287, column: 9)
!724 = !DILocalVariable(name: "time", scope: !722, file: !3, line: 292, type: !22)
!725 = !DILocalVariable(name: "power", scope: !722, file: !3, line: 293, type: !22)
!726 = !DILocalVariable(name: "rumbleTime", scope: !722, file: !3, line: 294, type: !22)
!727 = !DILocalVariable(name: "rumblePower", scope: !722, file: !3, line: 295, type: !22)
!728 = !DILocalVariable(name: "near", scope: !722, file: !3, line: 296, type: !22)
!729 = !DILocalVariable(name: "far", scope: !722, file: !3, line: 297, type: !22)
!730 = !DILocalVariable(name: "rumbleFar", scope: !722, file: !3, line: 298, type: !22)
!731 = !DILocalVariable(name: "r", scope: !722, file: !3, line: 299, type: !22)
!732 = distinct !DIAssignID()
!733 = !DILocation(line: 0, scope: !698)
!734 = !DILocation(line: 261, column: 5, scope: !698)
!735 = !DILocation(line: 262, column: 36, scope: !698)
!736 = !DILocation(line: 262, column: 47, scope: !698)
!737 = !DILocation(line: 262, column: 47, scope: !698, atomGroup: 1, atomRank: 2)
!738 = !DILocation(line: 263, column: 66, scope: !698)
!739 = !DILocation(line: 263, column: 90, scope: !698)
!740 = !DILocation(line: 263, column: 88, scope: !698, atomGroup: 2, atomRank: 3)
!741 = !DILocation(line: 263, column: 35, scope: !698, atomGroup: 2, atomRank: 2)
!742 = !DILocation(line: 269, column: 14, scope: !743)
!743 = distinct !DILexicalBlock(scope: !698, file: !3, line: 269, column: 9)
!744 = !DILocation(line: 269, column: 20, scope: !743)
!745 = !DILocation(line: 269, column: 20, scope: !743, atomGroup: 4, atomRank: 2)
!746 = !DILocation(line: 269, column: 20, scope: !743, atomGroup: 4, atomRank: 1)
!747 = !DILocation(line: 272, column: 14, scope: !698)
!748 = !DILocation(line: 272, column: 9, scope: !698, atomGroup: 6, atomRank: 2)
!749 = !DILocation(line: 273, column: 11, scope: !750, atomGroup: 7, atomRank: 2)
!750 = distinct !DILexicalBlock(scope: !698, file: !3, line: 273, column: 9)
!751 = !DILocation(line: 273, column: 11, scope: !750, atomGroup: 7, atomRank: 1)
!752 = !DILocation(line: 275, column: 12, scope: !753)
!753 = distinct !DILexicalBlock(scope: !750, file: !3, line: 273, column: 17)
!754 = !DILocation(line: 275, column: 18, scope: !753)
!755 = !DILocation(line: 275, column: 18, scope: !753, atomGroup: 9, atomRank: 3)
!756 = !DILocation(line: 275, column: 18, scope: !753, atomGroup: 9, atomRank: 1)
!757 = !DILocation(line: 277, column: 5, scope: !753)
!758 = !DILocation(line: 278, column: 10, scope: !698)
!759 = !DILocation(line: 278, column: 10, scope: !698, atomGroup: 11, atomRank: 2)
!760 = !DILocation(line: 278, column: 32, scope: !761, atomGroup: 12, atomRank: 2)
!761 = distinct !DILexicalBlock(scope: !698, file: !3, line: 278, column: 30)
!762 = !DILocation(line: 278, column: 32, scope: !761, atomGroup: 12, atomRank: 1)
!763 = !DILocation(line: 278, column: 50, scope: !764)
!764 = distinct !DILexicalBlock(scope: !761, file: !3, line: 278, column: 38)
!765 = !DILocation(line: 278, column: 56, scope: !764)
!766 = !DILocation(line: 278, column: 56, scope: !764, atomGroup: 14, atomRank: 3)
!767 = !DILocation(line: 278, column: 56, scope: !764, atomGroup: 14, atomRank: 1)
!768 = !DILocation(line: 278, column: 63, scope: !764)
!769 = !DILocation(line: 279, column: 10, scope: !698)
!770 = !DILocation(line: 279, column: 10, scope: !698, atomGroup: 15, atomRank: 2)
!771 = !DILocation(line: 279, column: 32, scope: !772, atomGroup: 16, atomRank: 2)
!772 = distinct !DILexicalBlock(scope: !698, file: !3, line: 279, column: 30)
!773 = !DILocation(line: 279, column: 32, scope: !772, atomGroup: 16, atomRank: 1)
!774 = !DILocation(line: 279, column: 50, scope: !775)
!775 = distinct !DILexicalBlock(scope: !772, file: !3, line: 279, column: 38)
!776 = !DILocation(line: 279, column: 56, scope: !775)
!777 = !DILocation(line: 279, column: 56, scope: !775, atomGroup: 18, atomRank: 3)
!778 = !DILocation(line: 279, column: 56, scope: !775, atomGroup: 18, atomRank: 1)
!779 = !DILocation(line: 279, column: 63, scope: !775)
!780 = !DILocation(line: 280, column: 10, scope: !698)
!781 = !DILocation(line: 280, column: 10, scope: !698, atomGroup: 19, atomRank: 2)
!782 = !DILocation(line: 280, column: 32, scope: !783, atomGroup: 20, atomRank: 2)
!783 = distinct !DILexicalBlock(scope: !698, file: !3, line: 280, column: 30)
!784 = !DILocation(line: 280, column: 32, scope: !783, atomGroup: 20, atomRank: 1)
!785 = !DILocation(line: 280, column: 50, scope: !786)
!786 = distinct !DILexicalBlock(scope: !783, file: !3, line: 280, column: 38)
!787 = !DILocation(line: 280, column: 56, scope: !786)
!788 = !DILocation(line: 280, column: 56, scope: !786, atomGroup: 22, atomRank: 3)
!789 = !DILocation(line: 280, column: 56, scope: !786, atomGroup: 22, atomRank: 1)
!790 = !DILocation(line: 280, column: 62, scope: !786)
!791 = !DILocation(line: 281, column: 10, scope: !698)
!792 = !DILocation(line: 281, column: 10, scope: !698, atomGroup: 23, atomRank: 2)
!793 = !DILocation(line: 281, column: 32, scope: !794, atomGroup: 24, atomRank: 2)
!794 = distinct !DILexicalBlock(scope: !698, file: !3, line: 281, column: 30)
!795 = !DILocation(line: 281, column: 32, scope: !794, atomGroup: 24, atomRank: 1)
!796 = !DILocation(line: 281, column: 50, scope: !797)
!797 = distinct !DILexicalBlock(scope: !794, file: !3, line: 281, column: 38)
!798 = !DILocation(line: 281, column: 56, scope: !797)
!799 = !DILocation(line: 281, column: 56, scope: !797, atomGroup: 26, atomRank: 3)
!800 = !DILocation(line: 281, column: 56, scope: !797, atomGroup: 26, atomRank: 1)
!801 = !DILocation(line: 281, column: 62, scope: !797)
!802 = !DILocation(line: 282, column: 10, scope: !698)
!803 = !DILocation(line: 282, column: 10, scope: !698, atomGroup: 27, atomRank: 2)
!804 = !DILocation(line: 282, column: 32, scope: !805, atomGroup: 28, atomRank: 2)
!805 = distinct !DILexicalBlock(scope: !698, file: !3, line: 282, column: 30)
!806 = !DILocation(line: 282, column: 32, scope: !805, atomGroup: 28, atomRank: 1)
!807 = !DILocation(line: 282, column: 50, scope: !808)
!808 = distinct !DILexicalBlock(scope: !805, file: !3, line: 282, column: 38)
!809 = !DILocation(line: 282, column: 56, scope: !808)
!810 = !DILocation(line: 282, column: 56, scope: !808, atomGroup: 30, atomRank: 3)
!811 = !DILocation(line: 282, column: 56, scope: !808, atomGroup: 30, atomRank: 1)
!812 = !DILocation(line: 282, column: 62, scope: !808)
!813 = !DILocation(line: 283, column: 10, scope: !698)
!814 = !DILocation(line: 283, column: 13, scope: !698, atomGroup: 31, atomRank: 1)
!815 = !DILocation(line: 284, column: 16, scope: !698, atomGroup: 32, atomRank: 1)
!816 = !DILocation(line: 285, column: 10, scope: !698)
!817 = !DILocation(line: 285, column: 16, scope: !698, atomGroup: 33, atomRank: 1)
!818 = !DILocation(line: 286, column: 21, scope: !698)
!819 = !DILocation(line: 286, column: 15, scope: !698)
!820 = !DILocation(line: 286, column: 5, scope: !698)
!821 = !DILocation(line: 287, column: 14, scope: !723, atomGroup: 34, atomRank: 1)
!822 = !DILocation(line: 0, scope: !722)
!823 = !DILocation(line: 301, column: 29, scope: !722)
!824 = !DILocation(line: 301, column: 15, scope: !722)
!825 = !DILocation(line: 301, column: 21, scope: !722)
!826 = !DILocation(line: 301, column: 21, scope: !722, atomGroup: 43, atomRank: 2)
!827 = !DILocation(line: 301, column: 21, scope: !722, atomGroup: 43, atomRank: 1)
!828 = !DILocation(line: 302, column: 30, scope: !722)
!829 = !DILocation(line: 302, column: 30, scope: !722, atomGroup: 44, atomRank: 2)
!830 = !DILocation(line: 302, column: 15, scope: !722)
!831 = !DILocation(line: 302, column: 22, scope: !722, atomGroup: 44, atomRank: 1)
!832 = !DILocation(line: 303, column: 36, scope: !722)
!833 = !DILocation(line: 303, column: 45, scope: !722)
!834 = !DILocation(line: 303, column: 54, scope: !722)
!835 = !DILocation(line: 303, column: 9, scope: !722)
!836 = !DILocation(line: 304, column: 15, scope: !722)
!837 = !DILocation(line: 304, column: 20, scope: !722)
!838 = !DILocation(line: 304, column: 20, scope: !722, atomGroup: 45, atomRank: 2)
!839 = !DILocation(line: 304, column: 20, scope: !722, atomGroup: 45, atomRank: 1)
!840 = !DILocation(line: 305, column: 18, scope: !841)
!841 = distinct !DILexicalBlock(scope: !722, file: !3, line: 305, column: 13)
!842 = !DILocation(line: 305, column: 23, scope: !841)
!843 = !DILocation(line: 305, column: 23, scope: !841, atomGroup: 46, atomRank: 2)
!844 = !DILocation(line: 305, column: 23, scope: !841, atomGroup: 46, atomRank: 1)
!845 = !DILocation(line: 306, column: 34, scope: !846)
!846 = distinct !DILexicalBlock(scope: !841, file: !3, line: 305, column: 47)
!847 = !DILocation(line: 306, column: 43, scope: !846)
!848 = !DILocation(line: 306, column: 52, scope: !846)
!849 = !DILocation(line: 306, column: 13, scope: !846)
!850 = !DILocation(line: 307, column: 23, scope: !846, atomGroup: 47, atomRank: 2)
!851 = !DILocation(line: 308, column: 22, scope: !852)
!852 = distinct !DILexicalBlock(scope: !846, file: !3, line: 308, column: 17)
!853 = !DILocation(line: 308, column: 27, scope: !852)
!854 = !DILocation(line: 308, column: 27, scope: !852, atomGroup: 48, atomRank: 2)
!855 = !DILocation(line: 308, column: 27, scope: !852, atomGroup: 48, atomRank: 1)
!856 = !DILocation(line: 317, column: 13, scope: !857)
!857 = distinct !DILexicalBlock(scope: !852, file: !3, line: 308, column: 35)
!858 = !DILocation(line: 318, column: 27, scope: !859)
!859 = distinct !DILexicalBlock(scope: !846, file: !3, line: 318, column: 17)
!860 = !DILocation(line: 318, column: 27, scope: !859, atomGroup: 57, atomRank: 2)
!861 = !DILocation(line: 328, column: 27, scope: !862)
!862 = distinct !DILexicalBlock(scope: !846, file: !3, line: 328, column: 17)
!863 = !DILocation(line: 328, column: 27, scope: !862, atomGroup: 66, atomRank: 2)
!864 = !DILocation(line: 318, column: 27, scope: !859, atomGroup: 57, atomRank: 1)
!865 = !DILocation(line: 328, column: 27, scope: !862, atomGroup: 66, atomRank: 1)
!866 = !DILocation(line: 328, column: 27, scope: !862, atomGroup: 102, atomRank: 1)
!867 = !DILocation(line: 338, column: 17, scope: !868, atomGroup: 103, atomRank: 1)
!868 = distinct !DILexicalBlock(scope: !846, file: !3, line: 338, column: 17)
!869 = !DILocation(line: 338, column: 17, scope: !868, atomGroup: 75, atomRank: 1)
!870 = !DILocation(line: 339, column: 22, scope: !871, atomGroup: 76, atomRank: 2)
!871 = distinct !DILexicalBlock(scope: !868, file: !3, line: 338, column: 24)
!872 = !DILocation(line: 340, column: 21, scope: !871, atomGroup: 77, atomRank: 2)
!873 = !DILocation(line: 341, column: 27, scope: !871, atomGroup: 78, atomRank: 2)
!874 = !DILocation(line: 342, column: 17, scope: !871)
!875 = !DILocation(line: 343, column: 17, scope: !871)
!876 = !DILocation(line: 344, column: 13, scope: !871)
!877 = !DILocation(line: 347, column: 21, scope: !878)
!878 = distinct !DILexicalBlock(scope: !698, file: !3, line: 347, column: 5)
!879 = !DILocation(line: 347, column: 32, scope: !878)
!880 = !DILocation(line: 347, column: 19, scope: !878, atomGroup: 100, atomRank: 1)
!881 = !DILocation(line: 347, column: 5, scope: !698, atomGroup: 101, atomRank: 1)
!882 = !DILocation(line: 348, column: 13, scope: !883)
!883 = distinct !DILexicalBlock(scope: !884, file: !3, line: 348, column: 13)
!884 = distinct !DILexicalBlock(scope: !878, file: !3, line: 347, column: 47)
!885 = !DILocation(line: 348, column: 21, scope: !883)
!886 = !DILocation(line: 348, column: 28, scope: !883, atomGroup: 82, atomRank: 2)
!887 = !DILocation(line: 348, column: 28, scope: !883, atomGroup: 82, atomRank: 1)
!888 = !DILocation(line: 349, column: 13, scope: !889)
!889 = distinct !DILexicalBlock(scope: !883, file: !3, line: 348, column: 36)
!890 = !DILocation(line: 350, column: 9, scope: !889)
!891 = !DILocation(line: 347, column: 43, scope: !878, atomGroup: 83, atomRank: 2)
!892 = !DILocation(line: 347, column: 19, scope: !878, atomGroup: 80, atomRank: 1)
!893 = !DILocation(line: 347, column: 5, scope: !698, atomGroup: 81, atomRank: 1)
!894 = distinct !{!894, !895, !896}
!895 = !DILocation(line: 347, column: 5, scope: !698)
!896 = !DILocation(line: 351, column: 5, scope: !698)
!897 = !DILocation(line: 353, column: 1, scope: !698)
!898 = !DILocation(line: 353, column: 1, scope: !698, atomGroup: 86, atomRank: 1)
!899 = !DISubprogram(name: "Vec4_Set", scope: !3, file: !3, line: 20, type: !900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!900 = !DISubroutineType(types: !901)
!901 = !{null, !9, !22, !22, !22, !22}
!902 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !3, file: !3, line: 39, type: !900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!903 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !3, file: !3, line: 38, type: !900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!904 = distinct !DISubprogram(name: "Port_TerrainApplyStructures", scope: !3, file: !3, line: 362, type: !584, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !905, keyInstructions: true)
!905 = !{!906, !907, !936, !937, !938, !942, !945, !946, !949, !950, !951, !956, !959, !960, !961, !964, !965, !966}
!906 = !DILocalVariable(name: "state", arg: 1, scope: !904, file: !3, line: 362, type: !586)
!907 = !DILocalVariable(name: "t", scope: !904, file: !3, line: 363, type: !908)
!908 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !909, size: 32)
!909 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdState", file: !910, line: 27, baseType: !911)
!910 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!911 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !910, line: 27, size: 24704, elements: !912)
!912 = !{!913, !914, !915, !916, !917}
!913 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !911, file: !910, line: 27, baseType: !8, size: 32)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !911, file: !910, line: 27, baseType: !8, size: 32, offset: 32)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !911, file: !910, line: 27, baseType: !8, size: 32, offset: 64)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !911, file: !910, line: 27, baseType: !8, size: 32, offset: 96)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "scars", scope: !911, file: !910, line: 27, baseType: !918, size: 24576, offset: 128)
!918 = !DICompositeType(tag: DW_TAG_array_type, baseType: !919, size: 24576, elements: !934)
!919 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdScar", file: !910, line: 26, baseType: !920)
!920 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !910, line: 26, size: 384, elements: !921)
!921 = !{!922, !923, !924, !925, !926, !927, !928, !929, !930, !931, !932, !933}
!922 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !920, file: !910, line: 26, baseType: !15, size: 32)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 32)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 64)
!925 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 96)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 128)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 160)
!928 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 192)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 224)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !920, file: !910, line: 26, baseType: !15, size: 32, offset: 256)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !920, file: !910, line: 26, baseType: !8, size: 32, offset: 288)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !920, file: !910, line: 26, baseType: !8, size: 32, offset: 320)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !920, file: !910, line: 26, baseType: !8, size: 32, offset: 352)
!934 = !{!935}
!935 = !DISubrange(count: 64)
!936 = !DILocalVariable(name: "zones", scope: !904, file: !3, line: 363, type: !89)
!937 = !DILocalVariable(name: "zi", scope: !904, file: !3, line: 363, type: !79)
!938 = !DILocalVariable(name: "hasRecord", scope: !904, file: !3, line: 363, type: !939)
!939 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 2048, elements: !940)
!940 = !{!941}
!941 = !DISubrange(count: 256)
!942 = !DILocalVariable(name: "z", scope: !943, file: !3, line: 367, type: !89)
!943 = distinct !DILexicalBlock(scope: !944, file: !3, line: 367, column: 40)
!944 = distinct !DILexicalBlock(scope: !904, file: !3, line: 367, column: 2)
!945 = !DILocalVariable(name: "k", scope: !943, file: !3, line: 367, type: !8)
!946 = !DILocalVariable(name: "z", scope: !947, file: !3, line: 368, type: !89)
!947 = distinct !DILexicalBlock(scope: !948, file: !3, line: 368, column: 40)
!948 = distinct !DILexicalBlock(scope: !904, file: !3, line: 368, column: 2)
!949 = !DILocalVariable(name: "k", scope: !947, file: !3, line: 368, type: !8)
!950 = !DILocalVariable(name: "near", scope: !947, file: !3, line: 368, type: !8)
!951 = !DILocalVariable(name: "b", scope: !952, file: !3, line: 369, type: !954)
!952 = distinct !DILexicalBlock(scope: !953, file: !3, line: 369, column: 25)
!953 = distinct !DILexicalBlock(scope: !947, file: !3, line: 369, column: 2)
!954 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 128, elements: !955)
!955 = !{!55}
!956 = !DILocalVariable(name: "rec", scope: !957, file: !3, line: 371, type: !103)
!957 = distinct !DILexicalBlock(scope: !958, file: !3, line: 371, column: 28)
!958 = distinct !DILexicalBlock(scope: !947, file: !3, line: 371, column: 2)
!959 = !DILocalVariable(name: "hit", scope: !957, file: !3, line: 371, type: !10)
!960 = !DILocalVariable(name: "sc", scope: !957, file: !3, line: 371, type: !8)
!961 = !DILocalVariable(name: "o", scope: !962, file: !3, line: 378, type: !24)
!962 = distinct !DILexicalBlock(scope: !963, file: !3, line: 378, column: 47)
!963 = distinct !DILexicalBlock(scope: !904, file: !3, line: 378, column: 2)
!964 = !DILocalVariable(name: "p", scope: !962, file: !3, line: 378, type: !34)
!965 = !DILocalVariable(name: "hit", scope: !962, file: !3, line: 378, type: !10)
!966 = !DILocalVariable(name: "sc", scope: !962, file: !3, line: 378, type: !8)
!967 = distinct !DIAssignID()
!968 = !DILocation(line: 0, scope: !904)
!969 = !DILocalVariable(name: "b", arg: 2, scope: !970, file: !910, line: 43, type: !975)
!970 = distinct !DISubprogram(name: "td_bounds", scope: !910, file: !910, line: 43, type: !971, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !976, keyInstructions: true)
!971 = !DISubroutineType(types: !972)
!972 = !{null, !973, !975}
!973 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !974, size: 64)
!974 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !919)
!975 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!976 = !{!977, !969}
!977 = !DILocalVariable(name: "s", arg: 1, scope: !970, file: !910, line: 43, type: !973)
!978 = !DILocation(line: 0, scope: !970, inlinedAt: !979)
!979 = distinct !DILocation(line: 369, column: 37, scope: !952)
!980 = distinct !DIAssignID()
!981 = !DILocation(line: 0, scope: !957)
!982 = distinct !DIAssignID()
!983 = !DILocation(line: 0, scope: !962)
!984 = !DILocation(line: 363, column: 28, scope: !904, atomGroup: 1, atomRank: 2)
!985 = !DILocation(line: 363, column: 74, scope: !904)
!986 = !DILocation(line: 364, column: 6, scope: !987)
!987 = distinct !DILexicalBlock(scope: !904, file: !3, line: 364, column: 5)
!988 = !DILocation(line: 364, column: 6, scope: !987, atomGroup: 2, atomRank: 2)
!989 = !DILocation(line: 364, column: 15, scope: !987, atomGroup: 2, atomRank: 1)
!990 = !DILocation(line: 364, column: 21, scope: !987)
!991 = !DILocation(line: 364, column: 18, scope: !987, atomGroup: 3, atomRank: 2)
!992 = !DILocation(line: 364, column: 28, scope: !987, atomGroup: 3, atomRank: 1)
!993 = !DILocation(line: 364, column: 41, scope: !987)
!994 = !DILocation(line: 364, column: 46, scope: !987)
!995 = !DILocation(line: 364, column: 46, scope: !987, atomGroup: 4, atomRank: 2)
!996 = !DILocation(line: 364, column: 28, scope: !987, atomGroup: 4, atomRank: 1)
!997 = !DILocation(line: 365, column: 48, scope: !904)
!998 = !DILocation(line: 365, column: 48, scope: !904, atomGroup: 6, atomRank: 2)
!999 = !DILocation(line: 366, column: 2, scope: !904)
!1000 = !DILocation(line: 367, column: 25, scope: !944)
!1001 = !DILocation(line: 367, column: 13, scope: !944, atomGroup: 111, atomRank: 1)
!1002 = !DILocation(line: 367, column: 2, scope: !904, atomGroup: 112, atomRank: 1)
!1003 = !DILocation(line: 368, column: 13, scope: !948, atomGroup: 117, atomRank: 1)
!1004 = !DILocation(line: 368, column: 2, scope: !904, atomGroup: 118, atomRank: 1)
!1005 = !DILocation(line: 367, column: 75, scope: !943, atomGroup: 10, atomRank: 2)
!1006 = !DILocation(line: 0, scope: !943)
!1007 = !DILocation(line: 367, column: 98, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !943, file: !3, line: 367, column: 85)
!1009 = !DILocation(line: 367, column: 94, scope: !1008, atomGroup: 109, atomRank: 1)
!1010 = !DILocation(line: 367, column: 85, scope: !943, atomGroup: 110, atomRank: 1)
!1011 = !DILocation(line: 367, column: 122, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !3, line: 367, column: 114)
!1013 = !DILocation(line: 367, column: 119, scope: !1012)
!1014 = !DILocation(line: 367, column: 130, scope: !1012)
!1015 = !DILocation(line: 367, column: 133, scope: !1012, atomGroup: 14, atomRank: 2)
!1016 = !DILocation(line: 367, column: 133, scope: !1012, atomGroup: 14, atomRank: 1)
!1017 = !DILocation(line: 367, column: 138, scope: !1012)
!1018 = !DILocation(line: 367, column: 163, scope: !1012, atomGroup: 15, atomRank: 1)
!1019 = !DILocation(line: 367, column: 108, scope: !1008, atomGroup: 16, atomRank: 2)
!1020 = !DILocation(line: 367, column: 94, scope: !1008, atomGroup: 12, atomRank: 1)
!1021 = !DILocation(line: 367, column: 85, scope: !943, atomGroup: 13, atomRank: 1)
!1022 = distinct !{!1022, !1023, !1024}
!1023 = !DILocation(line: 367, column: 85, scope: !943)
!1024 = !DILocation(line: 367, column: 164, scope: !943)
!1025 = !DILocation(line: 367, column: 37, scope: !944, atomGroup: 18, atomRank: 2)
!1026 = !DILocation(line: 367, column: 13, scope: !944, atomGroup: 8, atomRank: 1)
!1027 = !DILocation(line: 367, column: 2, scope: !904, atomGroup: 9, atomRank: 1)
!1028 = distinct !{!1028, !1029, !1030}
!1029 = !DILocation(line: 367, column: 2, scope: !904)
!1030 = !DILocation(line: 367, column: 166, scope: !904)
!1031 = !DILocation(line: 378, column: 14, scope: !963)
!1032 = !DILocation(line: 378, column: 25, scope: !963)
!1033 = !DILocation(line: 378, column: 13, scope: !963, atomGroup: 119, atomRank: 2)
!1034 = !DILocation(line: 378, column: 2, scope: !904, atomGroup: 120, atomRank: 1)
!1035 = !DILocation(line: 368, column: 75, scope: !947, atomGroup: 23, atomRank: 2)
!1036 = !DILocation(line: 0, scope: !947)
!1037 = !DILocation(line: 369, column: 11, scope: !953, atomGroup: 113, atomRank: 1)
!1038 = !DILocation(line: 369, column: 2, scope: !947, atomGroup: 114, atomRank: 1)
!1039 = !DILocation(line: 369, column: 55, scope: !952)
!1040 = !DILocation(line: 369, column: 47, scope: !952)
!1041 = !DILocation(line: 44, column: 17, scope: !970, inlinedAt: !979)
!1042 = !DILocation(line: 44, column: 23, scope: !970, inlinedAt: !979)
!1043 = !DILocalVariable(name: "a", arg: 1, scope: !1044, file: !910, line: 34, type: !15)
!1044 = distinct !DISubprogram(name: "td_min", scope: !910, file: !910, line: 34, type: !1045, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1047, keyInstructions: true)
!1045 = !DISubroutineType(types: !1046)
!1046 = !{!15, !15, !15}
!1047 = !{!1043, !1048}
!1048 = !DILocalVariable(name: "b", arg: 2, scope: !1044, file: !910, line: 34, type: !15)
!1049 = !DILocation(line: 0, scope: !1044, inlinedAt: !1050)
!1050 = distinct !DILocation(line: 44, column: 7, scope: !970, inlinedAt: !979)
!1051 = !DILocation(line: 34, column: 46, scope: !1044, inlinedAt: !1050, atomGroup: 2, atomRank: 2)
!1052 = !DILocation(line: 34, column: 45, scope: !1044, inlinedAt: !1050, atomGroup: 2, atomRank: 1)
!1053 = !DILocation(line: 44, column: 30, scope: !970, inlinedAt: !979)
!1054 = !DILocation(line: 44, column: 26, scope: !970, inlinedAt: !979, atomGroup: 1, atomRank: 2)
!1055 = !DILocation(line: 0, scope: !952)
!1056 = !DILocation(line: 44, column: 47, scope: !970, inlinedAt: !979)
!1057 = !DILocation(line: 44, column: 53, scope: !970, inlinedAt: !979)
!1058 = !DILocation(line: 0, scope: !1044, inlinedAt: !1059)
!1059 = distinct !DILocation(line: 44, column: 37, scope: !970, inlinedAt: !979)
!1060 = !DILocation(line: 34, column: 46, scope: !1044, inlinedAt: !1059, atomGroup: 2, atomRank: 2)
!1061 = !DILocation(line: 34, column: 45, scope: !1044, inlinedAt: !1059, atomGroup: 2, atomRank: 1)
!1062 = !DILocation(line: 44, column: 56, scope: !970, inlinedAt: !979, atomGroup: 2, atomRank: 2)
!1063 = !DILocalVariable(name: "a", arg: 1, scope: !1064, file: !910, line: 35, type: !15)
!1064 = distinct !DISubprogram(name: "td_max", scope: !910, file: !910, line: 35, type: !1045, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1065, keyInstructions: true)
!1065 = !{!1063, !1066}
!1066 = !DILocalVariable(name: "b", arg: 2, scope: !1064, file: !910, line: 35, type: !15)
!1067 = !DILocation(line: 0, scope: !1064, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 44, column: 67, scope: !970, inlinedAt: !979)
!1069 = !DILocation(line: 0, scope: !1064, inlinedAt: !1070)
!1070 = distinct !DILocation(line: 44, column: 97, scope: !970, inlinedAt: !979)
!1071 = !DILocation(line: 35, column: 46, scope: !1064, inlinedAt: !1070, atomGroup: 2, atomRank: 2)
!1072 = !DILocation(line: 35, column: 45, scope: !1064, inlinedAt: !1070, atomGroup: 2, atomRank: 1)
!1073 = !DILocation(line: 44, column: 116, scope: !970, inlinedAt: !979, atomGroup: 4, atomRank: 2)
!1074 = !DILocation(line: 369, column: 88, scope: !1075, atomGroup: 28, atomRank: 2)
!1075 = distinct !DILexicalBlock(scope: !952, file: !3, line: 369, column: 64)
!1076 = !DILocation(line: 369, column: 94, scope: !1075, atomGroup: 28, atomRank: 1)
!1077 = !DILocation(line: 35, column: 46, scope: !1064, inlinedAt: !1068, atomGroup: 2, atomRank: 2)
!1078 = !DILocation(line: 35, column: 45, scope: !1064, inlinedAt: !1068, atomGroup: 2, atomRank: 1)
!1079 = !DILocation(line: 44, column: 86, scope: !970, inlinedAt: !979, atomGroup: 3, atomRank: 2)
!1080 = !DILocation(line: 369, column: 120, scope: !1075, atomGroup: 29, atomRank: 2)
!1081 = !DILocation(line: 369, column: 126, scope: !1075, atomGroup: 29, atomRank: 1)
!1082 = !DILocation(line: 369, column: 138, scope: !1075)
!1083 = !DILocation(line: 369, column: 148, scope: !1075)
!1084 = !DILocation(line: 369, column: 139, scope: !1075)
!1085 = !DILocation(line: 369, column: 149, scope: !1075)
!1086 = !DILocation(line: 369, column: 152, scope: !1075, atomGroup: 30, atomRank: 2)
!1087 = !DILocation(line: 369, column: 158, scope: !1075, atomGroup: 30, atomRank: 1)
!1088 = !DILocation(line: 369, column: 171, scope: !1075)
!1089 = !DILocation(line: 369, column: 181, scope: !1075)
!1090 = !DILocation(line: 369, column: 184, scope: !1075, atomGroup: 31, atomRank: 2)
!1091 = !DILocation(line: 369, column: 158, scope: !1075, atomGroup: 31, atomRank: 1)
!1092 = !DILocation(line: 371, column: 15, scope: !958)
!1093 = !DILocation(line: 371, column: 11, scope: !958, atomGroup: 115, atomRank: 1)
!1094 = !DILocation(line: 371, column: 2, scope: !947, atomGroup: 116, atomRank: 1)
!1095 = !DILocation(line: 369, column: 22, scope: !953, atomGroup: 34, atomRank: 2)
!1096 = !DILocation(line: 369, column: 11, scope: !953, atomGroup: 26, atomRank: 1)
!1097 = !DILocation(line: 369, column: 2, scope: !947, atomGroup: 27, atomRank: 1)
!1098 = distinct !{!1098, !1099, !1100}
!1099 = !DILocation(line: 369, column: 2, scope: !947)
!1100 = !DILocation(line: 369, column: 206, scope: !947)
!1101 = !DILocation(line: 371, column: 62, scope: !957)
!1102 = !DILocation(line: 371, column: 66, scope: !957, atomGroup: 41, atomRank: 2)
!1103 = !DILocation(line: 371, column: 69, scope: !957)
!1104 = !DILocation(line: 372, column: 10, scope: !1105)
!1105 = distinct !DILexicalBlock(scope: !957, file: !3, line: 372, column: 5)
!1106 = !DILocation(line: 372, column: 5, scope: !1105, atomGroup: 42, atomRank: 2)
!1107 = !DILocation(line: 372, column: 16, scope: !1105, atomGroup: 42, atomRank: 1)
!1108 = !DILocation(line: 372, column: 28, scope: !1105)
!1109 = !DILocation(line: 372, column: 33, scope: !1105)
!1110 = !DILocation(line: 372, column: 44, scope: !1105)
!1111 = !DILocation(line: 372, column: 31, scope: !1105, atomGroup: 43, atomRank: 2)
!1112 = !DILocation(line: 372, column: 52, scope: !1105, atomGroup: 43, atomRank: 1)
!1113 = !DILocation(line: 372, column: 65, scope: !1105)
!1114 = !DILocation(line: 372, column: 54, scope: !1105)
!1115 = !DILocation(line: 372, column: 80, scope: !1105)
!1116 = !DILocation(line: 372, column: 85, scope: !1105)
!1117 = !DILocation(line: 372, column: 85, scope: !1105, atomGroup: 44, atomRank: 2)
!1118 = !DILocation(line: 372, column: 52, scope: !1105, atomGroup: 44, atomRank: 1)
!1119 = !DILocation(line: 373, column: 40, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !957, file: !3, line: 373, column: 5)
!1121 = !DILocation(line: 373, column: 35, scope: !1120)
!1122 = !DILocation(line: 373, column: 6, scope: !1120)
!1123 = !DILocation(line: 373, column: 6, scope: !1120, atomGroup: 46, atomRank: 2)
!1124 = !DILocation(line: 373, column: 5, scope: !1120, atomGroup: 46, atomRank: 1)
!1125 = !DILocation(line: 374, column: 8, scope: !957)
!1126 = !DILocation(line: 374, column: 30, scope: !957)
!1127 = !DILocation(line: 374, column: 43, scope: !957)
!1128 = !DILocation(line: 374, column: 59, scope: !957)
!1129 = !DILocation(line: 374, column: 75, scope: !957)
!1130 = !DILocation(line: 374, column: 16, scope: !957)
!1131 = !DILocation(line: 375, column: 30, scope: !957)
!1132 = !DILocation(line: 375, column: 2, scope: !957)
!1133 = !DILocation(line: 376, column: 2, scope: !958)
!1134 = !DILocation(line: 371, column: 25, scope: !958, atomGroup: 49, atomRank: 2)
!1135 = !DILocation(line: 371, column: 11, scope: !958, atomGroup: 39, atomRank: 1)
!1136 = !DILocation(line: 371, column: 2, scope: !947, atomGroup: 40, atomRank: 1)
!1137 = distinct !{!1137, !1138, !1139}
!1138 = !DILocation(line: 371, column: 2, scope: !947)
!1139 = !DILocation(line: 376, column: 2, scope: !947)
!1140 = !DILocation(line: 368, column: 14, scope: !948)
!1141 = !DILocation(line: 368, column: 37, scope: !948, atomGroup: 51, atomRank: 2)
!1142 = !DILocation(line: 368, column: 25, scope: !948)
!1143 = !DILocation(line: 368, column: 13, scope: !948, atomGroup: 21, atomRank: 1)
!1144 = !DILocation(line: 368, column: 2, scope: !904, atomGroup: 22, atomRank: 1)
!1145 = distinct !{!1145, !1146, !1147}
!1146 = !DILocation(line: 368, column: 2, scope: !904)
!1147 = !DILocation(line: 376, column: 3, scope: !904)
!1148 = !DILocation(line: 378, column: 84, scope: !962)
!1149 = !DILocation(line: 378, column: 88, scope: !962, atomGroup: 56, atomRank: 2)
!1150 = !DILocation(line: 378, column: 121, scope: !962)
!1151 = !DILocation(line: 378, column: 118, scope: !962, atomGroup: 57, atomRank: 2)
!1152 = !DILocation(line: 378, column: 130, scope: !962)
!1153 = !DILocation(line: 379, column: 5, scope: !1154)
!1154 = distinct !DILexicalBlock(scope: !962, file: !3, line: 379, column: 5)
!1155 = !DILocation(line: 379, column: 5, scope: !1154, atomGroup: 58, atomRank: 2)
!1156 = !DILocation(line: 379, column: 18, scope: !1154, atomGroup: 58, atomRank: 1)
!1157 = !DILocation(line: 379, column: 23, scope: !1154)
!1158 = !DILocation(line: 379, column: 28, scope: !1154)
!1159 = !DILocation(line: 379, column: 28, scope: !1154, atomGroup: 59, atomRank: 2)
!1160 = !DILocation(line: 379, column: 30, scope: !1154, atomGroup: 59, atomRank: 1)
!1161 = !DILocation(line: 379, column: 52, scope: !1154)
!1162 = !DILocation(line: 379, column: 57, scope: !1154)
!1163 = !DILocation(line: 379, column: 62, scope: !1154)
!1164 = !DILocation(line: 379, column: 67, scope: !1154)
!1165 = !DILocalVariable(name: "v", arg: 2, scope: !1166, file: !1167, line: 6, type: !1170)
!1166 = distinct !DISubprogram(name: "ts_plane", scope: !1167, file: !1167, line: 6, type: !1168, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1172, keyInstructions: true)
!1167 = !DIFile(filename: "port/include/mod_terrain_structure.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!1168 = !DISubroutineType(types: !1169)
!1169 = !{!15, !973, !1170}
!1170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1171, size: 64)
!1171 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!1172 = !{!1173, !1165}
!1173 = !DILocalVariable(name: "s", arg: 1, scope: !1166, file: !1167, line: 6, type: !973)
!1174 = !DILocation(line: 0, scope: !1166, inlinedAt: !1175)
!1175 = distinct !DILocation(line: 15, column: 579, scope: !1176, inlinedAt: !1197)
!1176 = distinct !DILexicalBlock(scope: !1177, file: !1167, line: 15, column: 526)
!1177 = distinct !DILexicalBlock(scope: !1178, file: !1167, line: 15, column: 503)
!1178 = distinct !DISubprogram(name: "TS_Bounds", scope: !1167, file: !1167, line: 15, type: !1179, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1183, keyInstructions: true)
!1179 = !DISubroutineType(types: !1180)
!1180 = !{!8, !1181, !15, !15, !15, !15}
!1181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1182, size: 64)
!1182 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !909)
!1183 = !{!1184, !1185, !1186, !1187, !1188, !1189, !1190, !1191, !1195, !1196}
!1184 = !DILocalVariable(name: "t", arg: 1, scope: !1178, file: !1167, line: 15, type: !1181)
!1185 = !DILocalVariable(name: "x", arg: 2, scope: !1178, file: !1167, line: 15, type: !15)
!1186 = !DILocalVariable(name: "y", arg: 3, scope: !1178, file: !1167, line: 15, type: !15)
!1187 = !DILocalVariable(name: "z", arg: 4, scope: !1178, file: !1167, line: 15, type: !15)
!1188 = !DILocalVariable(name: "radius", arg: 5, scope: !1178, file: !1167, line: 15, type: !15)
!1189 = !DILocalVariable(name: "i", scope: !1178, file: !1167, line: 15, type: !8)
!1190 = !DILocalVariable(name: "s", scope: !1176, file: !1167, line: 15, type: !973)
!1191 = !DILocalVariable(name: "point", scope: !1176, file: !1167, line: 15, type: !1192)
!1192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !1193)
!1193 = !{!1194}
!1194 = !DISubrange(count: 3)
!1195 = !DILocalVariable(name: "dy", scope: !1176, file: !1167, line: 15, type: !15)
!1196 = !DILocalVariable(name: "slack", scope: !1176, file: !1167, line: 15, type: !15)
!1197 = distinct !DILocation(line: 379, column: 37, scope: !1154)
!1198 = !DILocation(line: 0, scope: !1178, inlinedAt: !1197)
!1199 = !DILocation(line: 15, column: 87, scope: !1200, inlinedAt: !1197, atomGroup: 1, atomRank: 1)
!1200 = distinct !DILexicalBlock(scope: !1178, file: !1167, line: 15, column: 85)
!1201 = !DILocation(line: 15, column: 93, scope: !1200, inlinedAt: !1197)
!1202 = !DILocation(line: 15, column: 90, scope: !1200, inlinedAt: !1197, atomGroup: 2, atomRank: 2)
!1203 = !DILocation(line: 15, column: 100, scope: !1200, inlinedAt: !1197, atomGroup: 2, atomRank: 1)
!1204 = !DILocation(line: 15, column: 294, scope: !1200, inlinedAt: !1197)
!1205 = !DILocation(line: 15, column: 453, scope: !1200, inlinedAt: !1197)
!1206 = !DILocation(line: 15, column: 463, scope: !1200, inlinedAt: !1197, atomGroup: 3, atomRank: 2)
!1207 = !DILocation(line: 15, column: 468, scope: !1200, inlinedAt: !1197, atomGroup: 3, atomRank: 1)
!1208 = !DILocation(line: 15, column: 516, scope: !1177, inlinedAt: !1197)
!1209 = !DILocation(line: 15, column: 512, scope: !1177, inlinedAt: !1197, atomGroup: 105, atomRank: 1)
!1210 = !DILocation(line: 15, column: 503, scope: !1178, inlinedAt: !1197, atomGroup: 106, atomRank: 1)
!1211 = !DILocation(line: 15, column: 550, scope: !1176, inlinedAt: !1197, atomGroup: 10, atomRank: 2)
!1212 = !DILocation(line: 0, scope: !1176, inlinedAt: !1197)
!1213 = !DILocation(line: 6, column: 68, scope: !1166, inlinedAt: !1175)
!1214 = !DILocation(line: 6, column: 64, scope: !1166, inlinedAt: !1175)
!1215 = !DILocation(line: 6, column: 74, scope: !1166, inlinedAt: !1175)
!1216 = !DILocation(line: 6, column: 86, scope: !1166, inlinedAt: !1175)
!1217 = !DILocation(line: 6, column: 82, scope: !1166, inlinedAt: !1175)
!1218 = !DILocation(line: 6, column: 76, scope: !1166, inlinedAt: !1175)
!1219 = !DILocation(line: 6, column: 70, scope: !1166, inlinedAt: !1175)
!1220 = !DILocation(line: 6, column: 93, scope: !1166, inlinedAt: !1175)
!1221 = !DILocation(line: 6, column: 105, scope: !1166, inlinedAt: !1175)
!1222 = !DILocation(line: 6, column: 101, scope: !1166, inlinedAt: !1175)
!1223 = !DILocation(line: 6, column: 95, scope: !1166, inlinedAt: !1175)
!1224 = !DILocation(line: 6, column: 89, scope: !1166, inlinedAt: !1175, atomGroup: 1, atomRank: 2)
!1225 = !DILocation(line: 15, column: 613, scope: !1176, inlinedAt: !1197)
!1226 = !DILocation(line: 15, column: 612, scope: !1176, inlinedAt: !1197)
!1227 = !DILocation(line: 15, column: 645, scope: !1176, inlinedAt: !1197)
!1228 = !DILocation(line: 15, column: 631, scope: !1176, inlinedAt: !1197)
!1229 = !DILocation(line: 15, column: 630, scope: !1176, inlinedAt: !1197)
!1230 = !DILocation(line: 15, column: 609, scope: !1176, inlinedAt: !1197, atomGroup: 13, atomRank: 2)
!1231 = !DILocation(line: 15, column: 655, scope: !1232, inlinedAt: !1197)
!1232 = distinct !DILexicalBlock(scope: !1176, file: !1167, line: 15, column: 653)
!1233 = !DILocation(line: 15, column: 680, scope: !1232, inlinedAt: !1197)
!1234 = !DILocation(line: 15, column: 676, scope: !1232, inlinedAt: !1197)
!1235 = !DILocation(line: 15, column: 661, scope: !1232, inlinedAt: !1197, atomGroup: 14, atomRank: 2)
!1236 = !DILocation(line: 15, column: 685, scope: !1232, inlinedAt: !1197, atomGroup: 14, atomRank: 1)
!1237 = !DILocalVariable(name: "s", arg: 1, scope: !1238, file: !910, line: 39, type: !973)
!1238 = distinct !DISubprogram(name: "td_dist2", scope: !910, file: !910, line: 39, type: !1239, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1241, keyInstructions: true)
!1239 = !DISubroutineType(types: !1240)
!1240 = !{!15, !973, !15, !15}
!1241 = !{!1237, !1242, !1243, !1244, !1245, !1246, !1247}
!1242 = !DILocalVariable(name: "x", arg: 2, scope: !1238, file: !910, line: 39, type: !15)
!1243 = !DILocalVariable(name: "z", arg: 3, scope: !1238, file: !910, line: 39, type: !15)
!1244 = !DILocalVariable(name: "dx", scope: !1238, file: !910, line: 40, type: !15)
!1245 = !DILocalVariable(name: "dz", scope: !1238, file: !910, line: 40, type: !15)
!1246 = !DILocalVariable(name: "l", scope: !1238, file: !910, line: 40, type: !15)
!1247 = !DILocalVariable(name: "t", scope: !1238, file: !910, line: 40, type: !15)
!1248 = !DILocation(line: 0, scope: !1238, inlinedAt: !1249)
!1249 = distinct !DILocation(line: 15, column: 717, scope: !1250, inlinedAt: !1197)
!1250 = distinct !DILexicalBlock(scope: !1176, file: !1167, line: 15, column: 717)
!1251 = !DILocation(line: 40, column: 14, scope: !1238, inlinedAt: !1249)
!1252 = !DILocation(line: 40, column: 20, scope: !1238, inlinedAt: !1249)
!1253 = !DILocation(line: 40, column: 16, scope: !1238, inlinedAt: !1249, atomGroup: 1, atomRank: 2)
!1254 = !DILocation(line: 40, column: 29, scope: !1238, inlinedAt: !1249)
!1255 = !DILocation(line: 40, column: 35, scope: !1238, inlinedAt: !1249)
!1256 = !DILocation(line: 40, column: 31, scope: !1238, inlinedAt: !1249, atomGroup: 2, atomRank: 2)
!1257 = !DILocation(line: 40, column: 42, scope: !1238, inlinedAt: !1249)
!1258 = !DILocation(line: 40, column: 48, scope: !1238, inlinedAt: !1249)
!1259 = !DILocation(line: 40, column: 45, scope: !1238, inlinedAt: !1249, atomGroup: 3, atomRank: 2)
!1260 = !DILocation(line: 40, column: 55, scope: !1238, inlinedAt: !1249, atomGroup: 5, atomRank: 2)
!1261 = !DILocation(line: 40, column: 54, scope: !1238, inlinedAt: !1249, atomGroup: 5, atomRank: 1)
!1262 = !DILocation(line: 40, column: 82, scope: !1238, inlinedAt: !1249)
!1263 = !DILocation(line: 40, column: 89, scope: !1238, inlinedAt: !1249)
!1264 = !DILocation(line: 40, column: 95, scope: !1238, inlinedAt: !1249)
!1265 = !DILocation(line: 40, column: 102, scope: !1238, inlinedAt: !1249)
!1266 = !DILocation(line: 40, column: 92, scope: !1238, inlinedAt: !1249)
!1267 = !DILocation(line: 40, column: 106, scope: !1238, inlinedAt: !1249)
!1268 = !DILocalVariable(name: "a", arg: 1, scope: !1269, file: !910, line: 36, type: !15)
!1269 = distinct !DISubprogram(name: "td_clamp", scope: !910, file: !910, line: 36, type: !1270, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1272, keyInstructions: true)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{!15, !15, !15, !15}
!1272 = !{!1268, !1273, !1274}
!1273 = !DILocalVariable(name: "l", arg: 2, scope: !1269, file: !910, line: 36, type: !15)
!1274 = !DILocalVariable(name: "h", arg: 3, scope: !1269, file: !910, line: 36, type: !15)
!1275 = !DILocation(line: 0, scope: !1269, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 40, column: 70, scope: !1238, inlinedAt: !1249)
!1277 = !DILocation(line: 36, column: 56, scope: !1269, inlinedAt: !1276, atomGroup: 2, atomRank: 2)
!1278 = !DILocation(line: 36, column: 55, scope: !1269, inlinedAt: !1276, atomGroup: 2, atomRank: 1)
!1279 = !DILocation(line: 40, column: 54, scope: !1238, inlinedAt: !1249)
!1280 = !DILocation(line: 40, column: 54, scope: !1238, inlinedAt: !1249, atomGroup: 4, atomRank: 2)
!1281 = !DILocation(line: 41, column: 12, scope: !1238, inlinedAt: !1249)
!1282 = !DILocation(line: 41, column: 10, scope: !1238, inlinedAt: !1249)
!1283 = !DILocation(line: 41, column: 3, scope: !1238, inlinedAt: !1249, atomGroup: 6, atomRank: 2)
!1284 = !DILocation(line: 41, column: 26, scope: !1238, inlinedAt: !1249)
!1285 = !DILocation(line: 41, column: 24, scope: !1238, inlinedAt: !1249)
!1286 = !DILocation(line: 41, column: 17, scope: !1238, inlinedAt: !1249, atomGroup: 7, atomRank: 2)
!1287 = !DILocation(line: 41, column: 38, scope: !1238, inlinedAt: !1249)
!1288 = !DILocation(line: 41, column: 42, scope: !1238, inlinedAt: !1249)
!1289 = !DILocation(line: 41, column: 40, scope: !1238, inlinedAt: !1249, atomGroup: 9, atomRank: 2)
!1290 = !DILocation(line: 15, column: 738, scope: !1250, inlinedAt: !1197)
!1291 = !DILocation(line: 15, column: 739, scope: !1250, inlinedAt: !1197)
!1292 = !DILocation(line: 15, column: 747, scope: !1250, inlinedAt: !1197)
!1293 = !DILocation(line: 15, column: 732, scope: !1250, inlinedAt: !1197, atomGroup: 17, atomRank: 2)
!1294 = !DILocation(line: 15, scope: !1177, inlinedAt: !1197, atomGroup: 18, atomRank: 1)
!1295 = !DILocation(line: 15, column: 523, scope: !1177, inlinedAt: !1197, atomGroup: 19, atomRank: 2)
!1296 = !DILocation(line: 15, column: 512, scope: !1177, inlinedAt: !1197, atomGroup: 8, atomRank: 1)
!1297 = !DILocation(line: 15, column: 503, scope: !1178, inlinedAt: !1197, atomGroup: 9, atomRank: 1)
!1298 = distinct !{!1298, !1299, !1300}
!1299 = !DILocation(line: 15, column: 503, scope: !1178, inlinedAt: !1197)
!1300 = !DILocation(line: 15, column: 771, scope: !1178, inlinedAt: !1197)
!1301 = !DILocation(line: 380, column: 8, scope: !962)
!1302 = !DILocation(line: 380, column: 30, scope: !962)
!1303 = !DILocation(line: 380, column: 43, scope: !962)
!1304 = !DILocation(line: 380, column: 59, scope: !962)
!1305 = !DILocation(line: 380, column: 75, scope: !962)
!1306 = !DILocation(line: 380, column: 16, scope: !962)
!1307 = !DILocation(line: 380, column: 81, scope: !962)
!1308 = !DILocation(line: 381, column: 2, scope: !963)
!1309 = !DILocation(line: 378, column: 44, scope: !963, atomGroup: 64, atomRank: 2)
!1310 = !DILocation(line: 378, column: 13, scope: !963, atomGroup: 54, atomRank: 2)
!1311 = !DILocation(line: 378, column: 33, scope: !963, atomGroup: 54, atomRank: 1)
!1312 = !DILocation(line: 378, column: 2, scope: !904, atomGroup: 55, atomRank: 1)
!1313 = distinct !{!1313, !1314, !1315}
!1314 = !DILocation(line: 378, column: 2, scope: !904)
!1315 = !DILocation(line: 381, column: 2, scope: !904)
!1316 = !DILocation(line: 382, column: 1, scope: !904)
!1317 = !DILocation(line: 382, column: 1, scope: !904, atomGroup: 66, atomRank: 1)
!1318 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 15, type: !1319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1319 = !DISubroutineType(types: !1320)
!1320 = !{!586, !586, !6, !79}
!1321 = !DISubprogram(name: "Port_TerrainMeshIntersects", scope: !3, file: !3, line: 363, type: !1322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1322 = !DISubroutineType(types: !1323)
!1323 = !{!8, !586, !586}
!1324 = distinct !DISubprogram(name: "BtlStage_DestroyObj", scope: !3, file: !3, line: 425, type: !1325, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1327, keyInstructions: true)
!1325 = !DISubroutineType(types: !1326)
!1326 = !{!6, !6, !6, !9}
!1327 = !{!1328, !1329, !1330, !1331, !1332, !1333, !1334, !1335, !1350}
!1328 = !DILocalVariable(name: "objId", arg: 1, scope: !1324, file: !3, line: 425, type: !6)
!1329 = !DILocalVariable(name: "idx", arg: 2, scope: !1324, file: !3, line: 425, type: !6)
!1330 = !DILocalVariable(name: "hitPos", arg: 3, scope: !1324, file: !3, line: 425, type: !9)
!1331 = !DILocalVariable(name: "info", scope: !1324, file: !3, line: 426, type: !702)
!1332 = !DILocalVariable(name: "itemPos", scope: !1324, file: !3, line: 427, type: !10)
!1333 = !DILocalVariable(name: "broke", scope: !1324, file: !3, line: 428, type: !6)
!1334 = !DILocalVariable(name: "objs", scope: !1324, file: !3, line: 429, type: !24)
!1335 = !DILocalVariable(name: "rule", scope: !1324, file: !3, line: 430, type: !1336)
!1336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1337, size: 32)
!1337 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1338, line: 189, baseType: !1339)
!1338 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!1339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1338, line: 179, size: 288, elements: !1340)
!1340 = !{!1341, !1342, !1343, !1344, !1345, !1346, !1347, !1348, !1349}
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1339, file: !1338, line: 180, baseType: !6, size: 32)
!1342 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1339, file: !1338, line: 181, baseType: !6, size: 32, offset: 32)
!1343 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1339, file: !1338, line: 182, baseType: !6, size: 32, offset: 64)
!1344 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1339, file: !1338, line: 183, baseType: !6, size: 32, offset: 96)
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1339, file: !1338, line: 184, baseType: !6, size: 32, offset: 128)
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1339, file: !1338, line: 185, baseType: !6, size: 32, offset: 160)
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1339, file: !1338, line: 186, baseType: !6, size: 32, offset: 192)
!1348 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1339, file: !1338, line: 187, baseType: !6, size: 32, offset: 224)
!1349 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1339, file: !1338, line: 188, baseType: !6, size: 32, offset: 256)
!1350 = !DILocalVariable(name: "result", scope: !1324, file: !3, line: 431, type: !1351)
!1351 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1352, size: 32)
!1352 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1338, line: 233, baseType: !1353)
!1353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1338, line: 221, size: 576, elements: !1354)
!1354 = !{!1355, !1356, !1357, !1358, !1359, !1362, !1363, !1365, !1366, !1368, !1381}
!1355 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1353, file: !1338, line: 222, baseType: !6, size: 32)
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1353, file: !1338, line: 223, baseType: !6, size: 32, offset: 32)
!1357 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1353, file: !1338, line: 224, baseType: !6, size: 32, offset: 64)
!1358 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1353, file: !1338, line: 225, baseType: !6, size: 32, offset: 96)
!1359 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1353, file: !1338, line: 226, baseType: !1360, size: 64, offset: 128)
!1360 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !1361)
!1361 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1362 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1353, file: !1338, line: 227, baseType: !6, size: 32, offset: 192)
!1363 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1353, file: !1338, line: 228, baseType: !1364, size: 64, offset: 224)
!1364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !136)
!1365 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1353, file: !1338, line: 229, baseType: !1364, size: 64, offset: 288)
!1366 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1353, file: !1338, line: 230, baseType: !1367, size: 64, offset: 352)
!1367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !136)
!1368 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1353, file: !1338, line: 231, baseType: !1369, size: 128, offset: 416)
!1369 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1338, line: 124, baseType: !1370)
!1370 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1338, line: 116, size: 128, elements: !1371)
!1371 = !{!1372, !1373, !1376, !1377, !1378, !1379, !1380}
!1372 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1370, file: !1338, line: 117, baseType: !79, size: 32)
!1373 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1370, file: !1338, line: 118, baseType: !1374, size: 16, offset: 32)
!1374 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !7, line: 15, baseType: !1375)
!1375 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1376 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1370, file: !1338, line: 119, baseType: !1374, size: 16, offset: 48)
!1377 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1370, file: !1338, line: 120, baseType: !1374, size: 16, offset: 64)
!1378 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1370, file: !1338, line: 121, baseType: !1374, size: 16, offset: 80)
!1379 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1370, file: !1338, line: 122, baseType: !1374, size: 16, offset: 96)
!1380 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1370, file: !1338, line: 123, baseType: !1374, size: 16, offset: 112)
!1381 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1353, file: !1338, line: 232, baseType: !6, size: 32, offset: 544)
!1382 = distinct !DIAssignID()
!1383 = !DILocation(line: 0, scope: !1324)
!1384 = distinct !DIAssignID()
!1385 = !DILocation(line: 426, column: 5, scope: !1324)
!1386 = !DILocation(line: 427, column: 5, scope: !1324)
!1387 = !DILocation(line: 433, column: 5, scope: !1324)
!1388 = !DILocation(line: 434, column: 5, scope: !1324)
!1389 = !DILocation(line: 435, column: 13, scope: !1324, atomGroup: 1, atomRank: 2)
!1390 = !DILocation(line: 436, column: 14, scope: !1391)
!1391 = distinct !DILexicalBlock(scope: !1324, file: !3, line: 436, column: 9)
!1392 = !DILocation(line: 436, column: 20, scope: !1391, atomGroup: 2, atomRank: 2)
!1393 = !DILocation(line: 436, column: 20, scope: !1391, atomGroup: 2, atomRank: 1)
!1394 = !DILocation(line: 437, column: 54, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1391, file: !3, line: 436, column: 26)
!1396 = !DILocation(line: 437, column: 61, scope: !1395)
!1397 = !DILocation(line: 437, column: 90, scope: !1395)
!1398 = !DILocation(line: 437, column: 9, scope: !1395)
!1399 = !DILocation(line: 438, column: 5, scope: !1395)
!1400 = !DILocation(line: 439, column: 15, scope: !1401, atomGroup: 3, atomRank: 2)
!1401 = distinct !DILexicalBlock(scope: !1324, file: !3, line: 439, column: 9)
!1402 = !DILocation(line: 439, column: 15, scope: !1401, atomGroup: 3, atomRank: 1)
!1403 = !DILocation(line: 441, column: 20, scope: !1404)
!1404 = distinct !DILexicalBlock(scope: !1405, file: !3, line: 440, column: 25)
!1405 = distinct !DILexicalBlock(scope: !1406, file: !3, line: 440, column: 13)
!1406 = distinct !DILexicalBlock(scope: !1401, file: !3, line: 439, column: 21)
!1407 = !DILocation(line: 441, column: 31, scope: !1404)
!1408 = !DILocation(line: 441, column: 31, scope: !1404, atomGroup: 5, atomRank: 2)
!1409 = !DILocation(line: 442, column: 21, scope: !1404)
!1410 = !DILocation(line: 443, column: 22, scope: !1404, atomGroup: 7, atomRank: 3)
!1411 = !DILocation(line: 443, column: 22, scope: !1404, atomGroup: 7, atomRank: 2)
!1412 = !DILocation(line: 444, column: 18, scope: !1413)
!1413 = distinct !DILexicalBlock(scope: !1404, file: !3, line: 444, column: 17)
!1414 = !DILocation(line: 444, column: 18, scope: !1413, atomGroup: 8, atomRank: 2)
!1415 = !DILocation(line: 444, column: 17, scope: !1413, atomGroup: 8, atomRank: 1)
!1416 = !DILocation(line: 442, column: 40, scope: !1404, atomGroup: 6, atomRank: 3)
!1417 = !DILocation(line: 442, column: 20, scope: !1404, atomGroup: 6, atomRank: 2)
!1418 = !DILocation(line: 445, column: 27, scope: !1419)
!1419 = distinct !DILexicalBlock(scope: !1420, file: !3, line: 445, column: 21)
!1420 = distinct !DILexicalBlock(scope: !1413, file: !3, line: 444, column: 53)
!1421 = !DILocation(line: 445, column: 33, scope: !1419, atomGroup: 9, atomRank: 2)
!1422 = !DILocation(line: 445, column: 33, scope: !1419, atomGroup: 9, atomRank: 1)
!1423 = !DILocation(line: 446, column: 54, scope: !1424)
!1424 = distinct !DILexicalBlock(scope: !1425, file: !3, line: 446, column: 25)
!1425 = distinct !DILexicalBlock(scope: !1419, file: !3, line: 445, column: 39)
!1426 = !DILocation(line: 446, column: 53, scope: !1424)
!1427 = !DILocation(line: 0, scope: !677, inlinedAt: !1428)
!1428 = distinct !DILocation(line: 446, column: 25, scope: !1424)
!1429 = !DILocation(line: 236, column: 16, scope: !686, inlinedAt: !1428)
!1430 = !DILocation(line: 236, column: 21, scope: !686, inlinedAt: !1428)
!1431 = !DILocation(line: 236, column: 21, scope: !686, inlinedAt: !1428, atomGroup: 1, atomRank: 2)
!1432 = !DILocation(line: 236, column: 9, scope: !686, inlinedAt: !1428, atomGroup: 1, atomRank: 1)
!1433 = !DILocation(line: 239, column: 21, scope: !677, inlinedAt: !1428)
!1434 = !DILocation(line: 239, column: 32, scope: !677, inlinedAt: !1428)
!1435 = !DILocation(line: 239, column: 38, scope: !677, inlinedAt: !1428)
!1436 = !DILocation(line: 239, column: 47, scope: !677, inlinedAt: !1428)
!1437 = !DILocation(line: 239, column: 20, scope: !677, inlinedAt: !1428)
!1438 = !DILocation(line: 239, column: 5, scope: !677, inlinedAt: !1428)
!1439 = !DILocation(line: 451, column: 31, scope: !1440)
!1440 = distinct !DILexicalBlock(scope: !1441, file: !3, line: 451, column: 29)
!1441 = distinct !DILexicalBlock(scope: !1424, file: !3, line: 446, column: 71)
!1442 = !DILocation(line: 451, column: 54, scope: !1440, atomGroup: 11, atomRank: 2)
!1443 = !DILocation(line: 451, column: 59, scope: !1440, atomGroup: 11, atomRank: 1)
!1444 = !DILocation(line: 451, column: 62, scope: !1440)
!1445 = !DILocation(line: 451, column: 62, scope: !1440, atomGroup: 12, atomRank: 2)
!1446 = !DILocation(line: 451, column: 59, scope: !1440, atomGroup: 12, atomRank: 1)
!1447 = !DILocation(line: 455, column: 51, scope: !1448, atomGroup: 13, atomRank: 2)
!1448 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 451, column: 92)
!1449 = !DILocation(line: 455, column: 37, scope: !1448)
!1450 = !DILocation(line: 455, column: 43, scope: !1448, atomGroup: 13, atomRank: 1)
!1451 = !DILocation(line: 456, column: 41, scope: !1448, atomGroup: 14, atomRank: 1)
!1452 = !DILocation(line: 457, column: 29, scope: !1448)
!1453 = !DILocation(line: 458, column: 29, scope: !1448)
!1454 = !DILocation(line: 459, column: 25, scope: !1448)
!1455 = !DILocation(line: 466, column: 1, scope: !1324)
!1456 = !DILocation(line: 465, column: 5, scope: !1324, atomGroup: 16, atomRank: 1)
!1457 = distinct !DISubprogram(name: "BtlStage_ResetObjs", scope: !3, file: !3, line: 387, type: !1458, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1460, keyInstructions: true)
!1458 = !DISubroutineType(types: !1459)
!1459 = !{null, !6}
!1460 = !{!1461, !1462, !1463, !1464, !1465, !1466}
!1461 = !DILocalVariable(name: "broken", arg: 1, scope: !1457, file: !3, line: 387, type: !6)
!1462 = !DILocalVariable(name: "objs", scope: !1457, file: !3, line: 388, type: !24)
!1463 = !DILocalVariable(name: "obj", scope: !1457, file: !3, line: 389, type: !24)
!1464 = !DILocalVariable(name: "p", scope: !1457, file: !3, line: 390, type: !34)
!1465 = !DILocalVariable(name: "q", scope: !1457, file: !3, line: 391, type: !34)
!1466 = !DILocalVariable(name: "i", scope: !1457, file: !3, line: 392, type: !79)
!1467 = !DILocation(line: 0, scope: !1457)
!1468 = !DILocation(line: 388, column: 36, scope: !1457)
!1469 = !DILocation(line: 388, column: 47, scope: !1457)
!1470 = !DILocation(line: 388, column: 47, scope: !1457, atomGroup: 1, atomRank: 2)
!1471 = !DILocation(line: 394, column: 16, scope: !1472, atomGroup: 2, atomRank: 2)
!1472 = distinct !DILexicalBlock(scope: !1457, file: !3, line: 394, column: 9)
!1473 = !DILocation(line: 0, scope: !1472)
!1474 = !DILocation(line: 394, column: 16, scope: !1472, atomGroup: 2, atomRank: 1)
!1475 = !DILocation(line: 408, column: 9, scope: !1476, atomGroup: 122, atomRank: 1)
!1476 = distinct !DILexicalBlock(scope: !1472, file: !3, line: 407, column: 12)
!1477 = !DILocation(line: 396, column: 9, scope: !1478, atomGroup: 124, atomRank: 1)
!1478 = distinct !DILexicalBlock(scope: !1472, file: !3, line: 394, column: 22)
!1479 = !DILocation(line: 397, column: 23, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 396, column: 58)
!1481 = distinct !DILexicalBlock(scope: !1478, file: !3, line: 396, column: 9)
!1482 = !DILocation(line: 397, column: 18, scope: !1480, atomGroup: 7, atomRank: 2)
!1483 = !DILocation(line: 397, column: 40, scope: !1484, atomGroup: 8, atomRank: 2)
!1484 = distinct !DILexicalBlock(scope: !1480, file: !3, line: 397, column: 38)
!1485 = !DILocation(line: 397, column: 40, scope: !1484, atomGroup: 8, atomRank: 1)
!1486 = !DILocation(line: 397, column: 58, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1484, file: !3, line: 397, column: 46)
!1488 = !DILocation(line: 397, column: 64, scope: !1487)
!1489 = !DILocation(line: 397, column: 64, scope: !1487, atomGroup: 10, atomRank: 3)
!1490 = !DILocation(line: 397, column: 64, scope: !1487, atomGroup: 10, atomRank: 1)
!1491 = !DILocation(line: 397, column: 71, scope: !1487)
!1492 = !DILocation(line: 398, column: 18, scope: !1480)
!1493 = !DILocation(line: 398, column: 18, scope: !1480, atomGroup: 11, atomRank: 2)
!1494 = !DILocation(line: 398, column: 40, scope: !1495, atomGroup: 12, atomRank: 2)
!1495 = distinct !DILexicalBlock(scope: !1480, file: !3, line: 398, column: 38)
!1496 = !DILocation(line: 398, column: 40, scope: !1495, atomGroup: 12, atomRank: 1)
!1497 = !DILocation(line: 398, column: 58, scope: !1498)
!1498 = distinct !DILexicalBlock(scope: !1495, file: !3, line: 398, column: 46)
!1499 = !DILocation(line: 398, column: 64, scope: !1498)
!1500 = !DILocation(line: 398, column: 64, scope: !1498, atomGroup: 14, atomRank: 3)
!1501 = !DILocation(line: 398, column: 64, scope: !1498, atomGroup: 14, atomRank: 1)
!1502 = !DILocation(line: 398, column: 71, scope: !1498)
!1503 = !DILocation(line: 399, column: 18, scope: !1480)
!1504 = !DILocation(line: 399, column: 18, scope: !1480, atomGroup: 15, atomRank: 2)
!1505 = !DILocation(line: 399, column: 40, scope: !1506, atomGroup: 16, atomRank: 2)
!1506 = distinct !DILexicalBlock(scope: !1480, file: !3, line: 399, column: 38)
!1507 = !DILocation(line: 399, column: 40, scope: !1506, atomGroup: 16, atomRank: 1)
!1508 = !DILocation(line: 399, column: 58, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1506, file: !3, line: 399, column: 46)
!1510 = !DILocation(line: 399, column: 64, scope: !1509)
!1511 = !DILocation(line: 399, column: 64, scope: !1509, atomGroup: 18, atomRank: 3)
!1512 = !DILocation(line: 399, column: 64, scope: !1509, atomGroup: 18, atomRank: 1)
!1513 = !DILocation(line: 399, column: 71, scope: !1509)
!1514 = !DILocation(line: 400, column: 18, scope: !1480)
!1515 = !DILocation(line: 400, column: 18, scope: !1480, atomGroup: 19, atomRank: 2)
!1516 = !DILocation(line: 400, column: 40, scope: !1517, atomGroup: 20, atomRank: 2)
!1517 = distinct !DILexicalBlock(scope: !1480, file: !3, line: 400, column: 38)
!1518 = !DILocation(line: 400, column: 40, scope: !1517, atomGroup: 20, atomRank: 1)
!1519 = !DILocation(line: 400, column: 58, scope: !1520)
!1520 = distinct !DILexicalBlock(scope: !1517, file: !3, line: 400, column: 46)
!1521 = !DILocation(line: 400, column: 64, scope: !1520)
!1522 = !DILocation(line: 400, column: 64, scope: !1520, atomGroup: 22, atomRank: 3)
!1523 = !DILocation(line: 400, column: 64, scope: !1520, atomGroup: 22, atomRank: 1)
!1524 = !DILocation(line: 400, column: 70, scope: !1520)
!1525 = !DILocation(line: 401, column: 18, scope: !1480)
!1526 = !DILocation(line: 401, column: 18, scope: !1480, atomGroup: 23, atomRank: 2)
!1527 = !DILocation(line: 401, column: 40, scope: !1528, atomGroup: 24, atomRank: 2)
!1528 = distinct !DILexicalBlock(scope: !1480, file: !3, line: 401, column: 38)
!1529 = !DILocation(line: 401, column: 40, scope: !1528, atomGroup: 24, atomRank: 1)
!1530 = !DILocation(line: 401, column: 58, scope: !1531)
!1531 = distinct !DILexicalBlock(scope: !1528, file: !3, line: 401, column: 46)
!1532 = !DILocation(line: 401, column: 64, scope: !1531)
!1533 = !DILocation(line: 401, column: 64, scope: !1531, atomGroup: 26, atomRank: 3)
!1534 = !DILocation(line: 401, column: 64, scope: !1531, atomGroup: 26, atomRank: 1)
!1535 = !DILocation(line: 401, column: 70, scope: !1531)
!1536 = !DILocation(line: 402, column: 18, scope: !1480)
!1537 = !DILocation(line: 402, column: 18, scope: !1480, atomGroup: 27, atomRank: 2)
!1538 = !DILocation(line: 402, column: 40, scope: !1539, atomGroup: 28, atomRank: 2)
!1539 = distinct !DILexicalBlock(scope: !1480, file: !3, line: 402, column: 38)
!1540 = !DILocation(line: 402, column: 40, scope: !1539, atomGroup: 28, atomRank: 1)
!1541 = !DILocation(line: 402, column: 58, scope: !1542)
!1542 = distinct !DILexicalBlock(scope: !1539, file: !3, line: 402, column: 46)
!1543 = !DILocation(line: 402, column: 64, scope: !1542)
!1544 = !DILocation(line: 402, column: 64, scope: !1542, atomGroup: 30, atomRank: 3)
!1545 = !DILocation(line: 402, column: 64, scope: !1542, atomGroup: 30, atomRank: 1)
!1546 = !DILocation(line: 402, column: 70, scope: !1542)
!1547 = !DILocation(line: 403, column: 24, scope: !1480, atomGroup: 31, atomRank: 1)
!1548 = !DILocation(line: 404, column: 18, scope: !1480)
!1549 = !DILocation(line: 404, column: 24, scope: !1480, atomGroup: 32, atomRank: 1)
!1550 = !DILocation(line: 405, column: 18, scope: !1480)
!1551 = !DILocation(line: 405, column: 21, scope: !1480, atomGroup: 33, atomRank: 1)
!1552 = !DILocation(line: 396, column: 47, scope: !1481, atomGroup: 34, atomRank: 2)
!1553 = !DILocation(line: 396, column: 54, scope: !1481, atomGroup: 35, atomRank: 2)
!1554 = !DILocation(line: 396, column: 25, scope: !1481)
!1555 = !DILocation(line: 396, column: 36, scope: !1481)
!1556 = !DILocation(line: 396, column: 23, scope: !1481, atomGroup: 5, atomRank: 1)
!1557 = !DILocation(line: 396, column: 9, scope: !1478, atomGroup: 6, atomRank: 1)
!1558 = distinct !{!1558, !1559, !1560}
!1559 = !DILocation(line: 396, column: 9, scope: !1478)
!1560 = !DILocation(line: 406, column: 9, scope: !1478)
!1561 = !DILocation(line: 409, column: 20, scope: !1562, atomGroup: 40, atomRank: 2)
!1562 = distinct !DILexicalBlock(scope: !1563, file: !3, line: 408, column: 51)
!1563 = distinct !DILexicalBlock(scope: !1476, file: !3, line: 408, column: 9)
!1564 = !DILocation(line: 410, column: 23, scope: !1562)
!1565 = !DILocation(line: 410, column: 18, scope: !1562, atomGroup: 41, atomRank: 2)
!1566 = !DILocation(line: 410, column: 40, scope: !1567, atomGroup: 42, atomRank: 2)
!1567 = distinct !DILexicalBlock(scope: !1562, file: !3, line: 410, column: 38)
!1568 = !DILocation(line: 410, column: 40, scope: !1567, atomGroup: 42, atomRank: 1)
!1569 = !DILocation(line: 410, column: 58, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1567, file: !3, line: 410, column: 46)
!1571 = !DILocation(line: 410, column: 64, scope: !1570)
!1572 = !DILocation(line: 410, column: 64, scope: !1570, atomGroup: 44, atomRank: 3)
!1573 = !DILocation(line: 410, column: 64, scope: !1570, atomGroup: 44, atomRank: 1)
!1574 = !DILocation(line: 410, column: 70, scope: !1570)
!1575 = !DILocation(line: 411, column: 18, scope: !1562)
!1576 = !DILocation(line: 411, column: 18, scope: !1562, atomGroup: 45, atomRank: 2)
!1577 = !DILocation(line: 411, column: 40, scope: !1578, atomGroup: 46, atomRank: 2)
!1578 = distinct !DILexicalBlock(scope: !1562, file: !3, line: 411, column: 38)
!1579 = !DILocation(line: 411, column: 40, scope: !1578, atomGroup: 46, atomRank: 1)
!1580 = !DILocation(line: 411, column: 58, scope: !1581)
!1581 = distinct !DILexicalBlock(scope: !1578, file: !3, line: 411, column: 46)
!1582 = !DILocation(line: 411, column: 64, scope: !1581)
!1583 = !DILocation(line: 411, column: 64, scope: !1581, atomGroup: 48, atomRank: 3)
!1584 = !DILocation(line: 411, column: 64, scope: !1581, atomGroup: 48, atomRank: 1)
!1585 = !DILocation(line: 411, column: 70, scope: !1581)
!1586 = !DILocation(line: 412, column: 18, scope: !1562)
!1587 = !DILocation(line: 412, column: 18, scope: !1562, atomGroup: 49, atomRank: 2)
!1588 = !DILocation(line: 412, column: 40, scope: !1589, atomGroup: 50, atomRank: 2)
!1589 = distinct !DILexicalBlock(scope: !1562, file: !3, line: 412, column: 38)
!1590 = !DILocation(line: 412, column: 40, scope: !1589, atomGroup: 50, atomRank: 1)
!1591 = !DILocation(line: 412, column: 58, scope: !1592)
!1592 = distinct !DILexicalBlock(scope: !1589, file: !3, line: 412, column: 46)
!1593 = !DILocation(line: 412, column: 64, scope: !1592)
!1594 = !DILocation(line: 412, column: 64, scope: !1592, atomGroup: 52, atomRank: 3)
!1595 = !DILocation(line: 412, column: 64, scope: !1592, atomGroup: 52, atomRank: 1)
!1596 = !DILocation(line: 412, column: 70, scope: !1592)
!1597 = !DILocation(line: 413, column: 18, scope: !1562)
!1598 = !DILocation(line: 413, column: 18, scope: !1562, atomGroup: 53, atomRank: 2)
!1599 = !DILocation(line: 413, column: 40, scope: !1600, atomGroup: 54, atomRank: 2)
!1600 = distinct !DILexicalBlock(scope: !1562, file: !3, line: 413, column: 38)
!1601 = !DILocation(line: 413, column: 40, scope: !1600, atomGroup: 54, atomRank: 1)
!1602 = !DILocation(line: 413, column: 58, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1600, file: !3, line: 413, column: 46)
!1604 = !DILocation(line: 413, column: 64, scope: !1603)
!1605 = !DILocation(line: 413, column: 64, scope: !1603, atomGroup: 56, atomRank: 3)
!1606 = !DILocation(line: 413, column: 64, scope: !1603, atomGroup: 56, atomRank: 1)
!1607 = !DILocation(line: 413, column: 71, scope: !1603)
!1608 = !DILocation(line: 414, column: 18, scope: !1562)
!1609 = !DILocation(line: 414, column: 18, scope: !1562, atomGroup: 57, atomRank: 2)
!1610 = !DILocation(line: 414, column: 40, scope: !1611, atomGroup: 58, atomRank: 2)
!1611 = distinct !DILexicalBlock(scope: !1562, file: !3, line: 414, column: 38)
!1612 = !DILocation(line: 414, column: 40, scope: !1611, atomGroup: 58, atomRank: 1)
!1613 = !DILocation(line: 414, column: 58, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1611, file: !3, line: 414, column: 46)
!1615 = !DILocation(line: 414, column: 64, scope: !1614)
!1616 = !DILocation(line: 414, column: 64, scope: !1614, atomGroup: 60, atomRank: 3)
!1617 = !DILocation(line: 414, column: 64, scope: !1614, atomGroup: 60, atomRank: 1)
!1618 = !DILocation(line: 414, column: 71, scope: !1614)
!1619 = !DILocation(line: 415, column: 18, scope: !1562)
!1620 = !DILocation(line: 415, column: 18, scope: !1562, atomGroup: 61, atomRank: 2)
!1621 = !DILocation(line: 415, column: 40, scope: !1622, atomGroup: 62, atomRank: 2)
!1622 = distinct !DILexicalBlock(scope: !1562, file: !3, line: 415, column: 38)
!1623 = !DILocation(line: 415, column: 40, scope: !1622, atomGroup: 62, atomRank: 1)
!1624 = !DILocation(line: 415, column: 58, scope: !1625)
!1625 = distinct !DILexicalBlock(scope: !1622, file: !3, line: 415, column: 46)
!1626 = !DILocation(line: 415, column: 64, scope: !1625)
!1627 = !DILocation(line: 415, column: 64, scope: !1625, atomGroup: 64, atomRank: 3)
!1628 = !DILocation(line: 415, column: 64, scope: !1625, atomGroup: 64, atomRank: 1)
!1629 = !DILocation(line: 415, column: 71, scope: !1625)
!1630 = !DILocation(line: 416, column: 24, scope: !1562, atomGroup: 65, atomRank: 1)
!1631 = !DILocation(line: 417, column: 18, scope: !1562)
!1632 = !DILocation(line: 417, column: 24, scope: !1562, atomGroup: 66, atomRank: 1)
!1633 = !DILocation(line: 418, column: 28, scope: !1562)
!1634 = !DILocalVariable(name: "obj", arg: 1, scope: !1635, file: !3, line: 1111, type: !593)
!1635 = distinct !DISubprogram(name: "StgObj_LoadDef", scope: !3, file: !3, line: 1111, type: !1636, scopeLine: 1111, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1638, keyInstructions: true)
!1636 = !DISubroutineType(types: !1637)
!1637 = !{null, !593, !6}
!1638 = !{!1634, !1639, !1640, !1641}
!1639 = !DILocalVariable(name: "idx", arg: 2, scope: !1635, file: !3, line: 1111, type: !6)
!1640 = !DILocalVariable(name: "def", scope: !1635, file: !3, line: 1112, type: !198)
!1641 = !DILocalVariable(name: "stg", scope: !1635, file: !3, line: 1114, type: !1642)
!1642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1643, size: 32)
!1643 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStage", file: !26, line: 217, baseType: !1644)
!1644 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStage", file: !26, line: 204, size: 608, elements: !1645)
!1645 = !{!1646, !1647, !1648, !1649, !1650, !1651, !1652, !1656, !1657, !1669, !1677, !1678}
!1646 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1644, file: !26, line: 205, baseType: !6, size: 32)
!1647 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1644, file: !26, line: 206, baseType: !190, size: 32, offset: 32)
!1648 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1644, file: !26, line: 207, baseType: !6, size: 32, offset: 64)
!1649 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1644, file: !26, line: 208, baseType: !6, size: 32, offset: 96)
!1650 = !DIDerivedType(tag: DW_TAG_member, name: "timerCount", scope: !1644, file: !26, line: 209, baseType: !79, size: 32, offset: 128)
!1651 = !DIDerivedType(tag: DW_TAG_member, name: "timers", scope: !1644, file: !26, line: 210, baseType: !96, size: 32, offset: 160)
!1652 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1644, file: !26, line: 211, baseType: !1653, size: 256, offset: 192)
!1653 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 256, elements: !1654)
!1654 = !{!1655}
!1655 = !DISubrange(count: 32)
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "zoneCount", scope: !1644, file: !26, line: 212, baseType: !79, size: 32, offset: 448)
!1657 = !DIDerivedType(tag: DW_TAG_member, name: "zones", scope: !1644, file: !26, line: 213, baseType: !1658, size: 32, offset: 480)
!1658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1659, size: 32)
!1659 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgZone", file: !26, line: 146, baseType: !1660)
!1660 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgZone", file: !26, line: 138, size: 512, elements: !1661)
!1661 = !{!1662, !1663, !1664, !1665, !1666, !1667, !1668}
!1662 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !1660, file: !26, line: 139, baseType: !6, size: 32)
!1663 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1660, file: !26, line: 140, baseType: !6, size: 32, offset: 32)
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "nearCount", scope: !1660, file: !26, line: 141, baseType: !6, size: 32, offset: 64)
!1665 = !DIDerivedType(tag: DW_TAG_member, name: "near", scope: !1660, file: !26, line: 142, baseType: !99, size: 32, offset: 96)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1660, file: !26, line: 143, baseType: !207, size: 128, offset: 128)
!1667 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !1660, file: !26, line: 144, baseType: !10, size: 128, offset: 256)
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !1660, file: !26, line: 145, baseType: !10, size: 128, offset: 384)
!1669 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !1644, file: !26, line: 214, baseType: !1670, size: 32, offset: 512)
!1670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1671, size: 32)
!1671 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgBounds", file: !26, line: 153, baseType: !1672)
!1672 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgBounds", file: !26, line: 149, size: 96, elements: !1673)
!1673 = !{!1674, !1675, !1676}
!1674 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !1672, file: !26, line: 150, baseType: !22, size: 32)
!1675 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !1672, file: !26, line: 151, baseType: !22, size: 32, offset: 32)
!1676 = !DIDerivedType(tag: DW_TAG_member, name: "bottom", scope: !1672, file: !26, line: 152, baseType: !22, size: 32, offset: 64)
!1677 = !DIDerivedType(tag: DW_TAG_member, name: "objCount", scope: !1644, file: !26, line: 215, baseType: !79, size: 32, offset: 544)
!1678 = !DIDerivedType(tag: DW_TAG_member, name: "objs", scope: !1644, file: !26, line: 216, baseType: !24, size: 32, offset: 576)
!1679 = !DILocation(line: 0, scope: !1635, inlinedAt: !1680)
!1680 = distinct !DILocation(line: 418, column: 13, scope: !1562)
!1681 = !DILocation(line: 1114, column: 37, scope: !1635, inlinedAt: !1680, atomGroup: 1, atomRank: 2)
!1682 = !DILocation(line: 1116, column: 13, scope: !1683, inlinedAt: !1680, atomGroup: 2, atomRank: 2)
!1683 = distinct !DILexicalBlock(scope: !1635, file: !3, line: 1116, column: 9)
!1684 = !DILocation(line: 1116, column: 18, scope: !1683, inlinedAt: !1680, atomGroup: 2, atomRank: 1)
!1685 = !DILocation(line: 1117, column: 86, scope: !1686, inlinedAt: !1680)
!1686 = distinct !DILexicalBlock(scope: !1683, file: !3, line: 1116, column: 37)
!1687 = !DILocation(line: 1116, column: 26, scope: !1683, inlinedAt: !1680)
!1688 = !DILocation(line: 1116, column: 31, scope: !1683, inlinedAt: !1680, atomGroup: 3, atomRank: 2)
!1689 = !DILocation(line: 1116, column: 18, scope: !1683, inlinedAt: !1680, atomGroup: 3, atomRank: 1)
!1690 = !DILocation(line: 1117, column: 49, scope: !1686, inlinedAt: !1680)
!1691 = !DILocation(line: 1117, column: 92, scope: !1686, inlinedAt: !1680)
!1692 = !DILocation(line: 1117, column: 76, scope: !1686, inlinedAt: !1680)
!1693 = !DILocation(line: 1117, column: 74, scope: !1686, inlinedAt: !1680, atomGroup: 4, atomRank: 3)
!1694 = !DILocation(line: 1117, column: 15, scope: !1686, inlinedAt: !1680, atomGroup: 4, atomRank: 2)
!1695 = !DILocation(line: 1118, column: 24, scope: !1686, inlinedAt: !1680, atomGroup: 5, atomRank: 2)
!1696 = !DILocation(line: 1118, column: 14, scope: !1686, inlinedAt: !1680)
!1697 = !DILocation(line: 1118, column: 17, scope: !1686, inlinedAt: !1680, atomGroup: 5, atomRank: 1)
!1698 = !DILocation(line: 1119, column: 26, scope: !1686, inlinedAt: !1680)
!1699 = !DILocation(line: 1119, column: 26, scope: !1686, inlinedAt: !1680, atomGroup: 6, atomRank: 2)
!1700 = !DILocation(line: 1119, column: 14, scope: !1686, inlinedAt: !1680)
!1701 = !DILocation(line: 1119, column: 19, scope: !1686, inlinedAt: !1680, atomGroup: 6, atomRank: 1)
!1702 = !DILocation(line: 1120, column: 28, scope: !1686, inlinedAt: !1680)
!1703 = !DILocation(line: 1120, column: 28, scope: !1686, inlinedAt: !1680, atomGroup: 7, atomRank: 2)
!1704 = !DILocation(line: 1120, column: 14, scope: !1686, inlinedAt: !1680)
!1705 = !DILocation(line: 1120, column: 21, scope: !1686, inlinedAt: !1680, atomGroup: 7, atomRank: 1)
!1706 = !DILocation(line: 1121, column: 5, scope: !1686, inlinedAt: !1680)
!1707 = !DILocation(line: 408, column: 47, scope: !1563, atomGroup: 67, atomRank: 2)
!1708 = !DILocation(line: 408, column: 36, scope: !1563)
!1709 = !DILocation(line: 408, column: 23, scope: !1563, atomGroup: 38, atomRank: 1)
!1710 = !DILocation(line: 408, column: 9, scope: !1476, atomGroup: 39, atomRank: 1)
!1711 = distinct !{!1711, !1712, !1713}
!1712 = !DILocation(line: 408, column: 9, scope: !1476)
!1713 = !DILocation(line: 419, column: 9, scope: !1476)
!1714 = !DILocation(line: 421, column: 1, scope: !1457, atomGroup: 69, atomRank: 1)
!1715 = !DILocation(line: 0, scope: !1635)
!1716 = !DILocation(line: 1114, column: 37, scope: !1635, atomGroup: 1, atomRank: 2)
!1717 = !DILocation(line: 1116, column: 13, scope: !1683, atomGroup: 2, atomRank: 2)
!1718 = !DILocation(line: 1116, column: 18, scope: !1683, atomGroup: 2, atomRank: 1)
!1719 = !DILocation(line: 1117, column: 86, scope: !1686)
!1720 = !DILocation(line: 1116, column: 26, scope: !1683)
!1721 = !DILocation(line: 1116, column: 31, scope: !1683, atomGroup: 3, atomRank: 2)
!1722 = !DILocation(line: 1116, column: 18, scope: !1683, atomGroup: 3, atomRank: 1)
!1723 = !DILocation(line: 1117, column: 49, scope: !1686)
!1724 = !DILocation(line: 1117, column: 92, scope: !1686)
!1725 = !DILocation(line: 1117, column: 76, scope: !1686)
!1726 = !DILocation(line: 1117, column: 74, scope: !1686, atomGroup: 4, atomRank: 3)
!1727 = !DILocation(line: 1117, column: 15, scope: !1686, atomGroup: 4, atomRank: 2)
!1728 = !DILocation(line: 1118, column: 24, scope: !1686, atomGroup: 5, atomRank: 2)
!1729 = !DILocation(line: 1118, column: 14, scope: !1686)
!1730 = !DILocation(line: 1118, column: 17, scope: !1686, atomGroup: 5, atomRank: 1)
!1731 = !DILocation(line: 1119, column: 26, scope: !1686)
!1732 = !DILocation(line: 1119, column: 26, scope: !1686, atomGroup: 6, atomRank: 2)
!1733 = !DILocation(line: 1119, column: 14, scope: !1686)
!1734 = !DILocation(line: 1119, column: 19, scope: !1686, atomGroup: 6, atomRank: 1)
!1735 = !DILocation(line: 1120, column: 28, scope: !1686)
!1736 = !DILocation(line: 1120, column: 28, scope: !1686, atomGroup: 7, atomRank: 2)
!1737 = !DILocation(line: 1120, column: 14, scope: !1686)
!1738 = !DILocation(line: 1120, column: 21, scope: !1686, atomGroup: 7, atomRank: 1)
!1739 = !DILocation(line: 1121, column: 5, scope: !1686)
!1740 = !DILocation(line: 1122, column: 1, scope: !1635, atomGroup: 8, atomRank: 1)
!1741 = !DISubprogram(name: "StgNav_UnblockObj", scope: !91, file: !91, line: 423, type: !1458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1742 = !DISubprogram(name: "BtlCharApi_PlaySoundAt", scope: !3, file: !3, line: 37, type: !1743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1743 = !DISubroutineType(types: !1744)
!1744 = !{null, !9, !6, !6, !22, !22}
!1745 = !DISubprogram(name: "Battle_GetSetup", scope: !1338, file: !1338, line: 264, type: !1746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1746 = !DISubroutineType(types: !1747)
!1747 = !{!1748}
!1748 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1749, size: 64)
!1749 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1338, line: 210, baseType: !1750)
!1750 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1338, line: 201, size: 11584, elements: !1751)
!1751 = !{!1752, !1754, !1755, !1756, !1768, !1769, !1822, !1823}
!1752 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1750, file: !1338, line: 202, baseType: !1753, size: 32)
!1753 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 32, elements: !955)
!1754 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1750, file: !1338, line: 203, baseType: !6, size: 32, offset: 32)
!1755 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1750, file: !1338, line: 204, baseType: !1337, size: 288, offset: 64)
!1756 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1750, file: !1338, line: 205, baseType: !1757, size: 1152, offset: 352)
!1757 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1338, line: 198, baseType: !1758)
!1758 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1338, line: 192, size: 1152, elements: !1759)
!1759 = !{!1760, !1761, !1762, !1763, !1764}
!1760 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1758, file: !1338, line: 193, baseType: !6, size: 32)
!1761 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1758, file: !1338, line: 194, baseType: !1364, size: 64, offset: 32)
!1762 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1758, file: !1338, line: 195, baseType: !1364, size: 64, offset: 96)
!1763 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1758, file: !1338, line: 196, baseType: !6, size: 32, offset: 160)
!1764 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1758, file: !1338, line: 197, baseType: !1765, size: 960, offset: 192)
!1765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 960, elements: !1766)
!1766 = !{!1767}
!1767 = !DISubrange(count: 120)
!1768 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1750, file: !1338, line: 206, baseType: !6, size: 32, offset: 1504)
!1769 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1750, file: !1338, line: 207, baseType: !1770, size: 9984, offset: 1536)
!1770 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1771, size: 9984, elements: !136)
!1771 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1338, line: 176, baseType: !1772)
!1772 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1338, line: 162, size: 4992, elements: !1773)
!1773 = !{!1774, !1775, !1800, !1801, !1802, !1803, !1804, !1805, !1806, !1812, !1819, !1820, !1821}
!1774 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1772, file: !1338, line: 163, baseType: !6, size: 32)
!1775 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1772, file: !1338, line: 164, baseType: !1776, size: 4000, offset: 32)
!1776 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1777, size: 4000, elements: !358)
!1777 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1338, line: 147, baseType: !1778)
!1778 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1338, line: 132, size: 800, elements: !1779)
!1779 = !{!1780, !1781, !1782, !1783, !1784, !1785, !1793, !1795, !1796, !1798, !1799}
!1780 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1778, file: !1338, line: 133, baseType: !6, size: 32)
!1781 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1778, file: !1338, line: 134, baseType: !6, size: 32, offset: 32)
!1782 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1778, file: !1338, line: 135, baseType: !6, size: 32, offset: 64)
!1783 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1778, file: !1338, line: 136, baseType: !6, size: 32, offset: 96)
!1784 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1778, file: !1338, line: 137, baseType: !22, size: 32, offset: 128)
!1785 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1778, file: !1338, line: 138, baseType: !1786, size: 128, offset: 160)
!1786 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1338, line: 129, baseType: !1787)
!1787 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1338, line: 127, size: 128, elements: !1788)
!1788 = !{!1789}
!1789 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1787, file: !1338, line: 128, baseType: !1790, size: 128)
!1790 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 128, elements: !1791)
!1791 = !{!1792}
!1792 = !DISubrange(count: 8)
!1793 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1778, file: !1338, line: 139, baseType: !1794, size: 256, offset: 288)
!1794 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 256, elements: !1791)
!1795 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1778, file: !1338, line: 141, baseType: !6, size: 32, offset: 544)
!1796 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1778, file: !1338, line: 143, baseType: !1797, size: 128, offset: 576)
!1797 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !955)
!1798 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1778, file: !1338, line: 144, baseType: !96, size: 32, offset: 704)
!1799 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1778, file: !1338, line: 146, baseType: !135, size: 64, offset: 736)
!1800 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1772, file: !1338, line: 165, baseType: !6, size: 32, offset: 4032)
!1801 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1772, file: !1338, line: 166, baseType: !6, size: 32, offset: 4064)
!1802 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1772, file: !1338, line: 167, baseType: !6, size: 32, offset: 4096)
!1803 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1772, file: !1338, line: 168, baseType: !6, size: 32, offset: 4128)
!1804 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1772, file: !1338, line: 169, baseType: !6, size: 32, offset: 4160)
!1805 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1772, file: !1338, line: 170, baseType: !6, size: 32, offset: 4192)
!1806 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1772, file: !1338, line: 171, baseType: !1807, size: 512, offset: 4224)
!1807 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1338, line: 159, baseType: !1808)
!1808 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1338, line: 157, size: 512, elements: !1809)
!1809 = !{!1810}
!1810 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1808, file: !1338, line: 158, baseType: !1811, size: 512)
!1811 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1360, size: 512, elements: !1791)
!1812 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1772, file: !1338, line: 172, baseType: !1813, size: 96, offset: 4736)
!1813 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1338, line: 154, baseType: !1814)
!1814 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1338, line: 150, size: 96, elements: !1815)
!1815 = !{!1816, !1817, !1818}
!1816 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1814, file: !1338, line: 151, baseType: !6, size: 32)
!1817 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1814, file: !1338, line: 152, baseType: !6, size: 32, offset: 32)
!1818 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1814, file: !1338, line: 153, baseType: !6, size: 32, offset: 64)
!1819 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1772, file: !1338, line: 173, baseType: !1813, size: 96, offset: 4832)
!1820 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1772, file: !1338, line: 174, baseType: !6, size: 32, offset: 4928)
!1821 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1772, file: !1338, line: 175, baseType: !6, size: 32, offset: 4960)
!1822 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1750, file: !1338, line: 208, baseType: !6, size: 32, offset: 11520)
!1823 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1750, file: !1338, line: 209, baseType: !6, size: 32, offset: 11552)
!1824 = !DISubprogram(name: "BattleResult_GetPtr", scope: !1825, file: !1825, line: 101, type: !1826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1825 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!1826 = !DISubroutineType(types: !1827)
!1827 = !{!1828}
!1828 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1352, size: 64)
!1829 = !DISubprogram(name: "BtlCharApi_IsInputInjected", scope: !3, file: !3, line: 40, type: !1830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1830 = !DISubroutineType(types: !1831)
!1831 = !{!6, !6}
!1832 = !DISubprogram(name: "Port_Rand", scope: !3, file: !3, line: 16, type: !641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1833 = !DISubprogram(name: "Port_StoryDragonBallAlways", scope: !3, file: !3, line: 450, type: !1834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1834 = !DISubroutineType(types: !1835)
!1835 = !{!8}
!1836 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !3, file: !3, line: 36, type: !1837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1837 = !DISubroutineType(types: !1838)
!1838 = !{null, !6, !6}
!1839 = !DISubprogram(name: "HudTimer_ShowMark", scope: !3, file: !3, line: 63, type: !573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1840 = distinct !DISubprogram(name: "BtlStage_IsObjBroken", scope: !3, file: !3, line: 469, type: !1830, scopeLine: 469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1841, keyInstructions: true)
!1841 = !{!1842}
!1842 = !DILocalVariable(name: "idx", arg: 1, scope: !1840, file: !3, line: 469, type: !6)
!1843 = !DILocation(line: 0, scope: !1840)
!1844 = !DILocation(line: 470, column: 9, scope: !1845)
!1845 = distinct !DILexicalBlock(scope: !1840, file: !3, line: 470, column: 9)
!1846 = !DILocation(line: 470, column: 20, scope: !1845)
!1847 = !DILocation(line: 470, column: 30, scope: !1845)
!1848 = !DILocation(line: 470, column: 36, scope: !1845)
!1849 = !DILocation(line: 474, column: 1, scope: !1840, atomGroup: 4, atomRank: 1)
!1850 = distinct !DISubprogram(name: "BtlStage_DamageObj", scope: !3, file: !3, line: 477, type: !1851, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1853, keyInstructions: true)
!1851 = !DISubroutineType(types: !1852)
!1852 = !{!6, !6, !6}
!1853 = !{!1854, !1855, !1856}
!1854 = !DILocalVariable(name: "idx", arg: 1, scope: !1850, file: !3, line: 477, type: !6)
!1855 = !DILocalVariable(name: "damage", arg: 2, scope: !1850, file: !3, line: 477, type: !6)
!1856 = !DILocalVariable(name: "obj", scope: !1850, file: !3, line: 478, type: !24)
!1857 = !DILocation(line: 0, scope: !1850)
!1858 = !DILocation(line: 478, column: 66, scope: !1850)
!1859 = !DILocation(line: 478, column: 95, scope: !1850)
!1860 = !DILocation(line: 478, column: 106, scope: !1850)
!1861 = !DILocation(line: 478, column: 90, scope: !1850)
!1862 = !DILocation(line: 478, column: 88, scope: !1850, atomGroup: 1, atomRank: 3)
!1863 = !DILocation(line: 478, column: 35, scope: !1850, atomGroup: 1, atomRank: 2)
!1864 = !DILocation(line: 480, column: 14, scope: !1865)
!1865 = distinct !DILexicalBlock(scope: !1850, file: !3, line: 480, column: 9)
!1866 = !DILocation(line: 480, column: 20, scope: !1865)
!1867 = !DILocation(line: 480, column: 20, scope: !1865, atomGroup: 2, atomRank: 2)
!1868 = !DILocation(line: 480, column: 20, scope: !1865, atomGroup: 2, atomRank: 1)
!1869 = !DILocation(line: 483, column: 10, scope: !1850)
!1870 = !DILocation(line: 483, column: 13, scope: !1850)
!1871 = !DILocation(line: 483, column: 13, scope: !1850, atomGroup: 4, atomRank: 2)
!1872 = !DILocation(line: 483, column: 13, scope: !1850, atomGroup: 4, atomRank: 1)
!1873 = !DILocation(line: 484, column: 20, scope: !1850, atomGroup: 5, atomRank: 3)
!1874 = !DILocation(line: 484, column: 20, scope: !1850, atomGroup: 5, atomRank: 2)
!1875 = !DILocation(line: 484, column: 5, scope: !1850, atomGroup: 5, atomRank: 1)
!1876 = !DILocation(line: 485, column: 1, scope: !1850, atomGroup: 6, atomRank: 1)
!1877 = distinct !DISubprogram(name: "BtlStage_GetObjType", scope: !3, file: !3, line: 488, type: !1830, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1878, keyInstructions: true)
!1878 = !{!1879, !1880}
!1879 = !DILocalVariable(name: "idx", arg: 1, scope: !1877, file: !3, line: 488, type: !6)
!1880 = !DILocalVariable(name: "obj", scope: !1877, file: !3, line: 489, type: !24)
!1881 = !DILocation(line: 0, scope: !1877)
!1882 = !DILocation(line: 489, column: 66, scope: !1877)
!1883 = !DILocation(line: 489, column: 95, scope: !1877)
!1884 = !DILocation(line: 489, column: 106, scope: !1877)
!1885 = !DILocation(line: 489, column: 90, scope: !1877)
!1886 = !DILocation(line: 489, column: 88, scope: !1877, atomGroup: 1, atomRank: 3)
!1887 = !DILocation(line: 489, column: 35, scope: !1877, atomGroup: 1, atomRank: 2)
!1888 = !DILocation(line: 491, column: 14, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1877, file: !3, line: 491, column: 9)
!1890 = !DILocation(line: 491, column: 20, scope: !1889)
!1891 = !DILocation(line: 491, column: 20, scope: !1889, atomGroup: 2, atomRank: 2)
!1892 = !DILocation(line: 491, column: 20, scope: !1889, atomGroup: 2, atomRank: 1)
!1893 = !DILocation(line: 494, column: 17, scope: !1877)
!1894 = !DILocation(line: 494, column: 17, scope: !1877, atomGroup: 4, atomRank: 2)
!1895 = !DILocation(line: 494, column: 5, scope: !1877, atomGroup: 4, atomRank: 1)
!1896 = !DILocation(line: 495, column: 1, scope: !1877, atomGroup: 5, atomRank: 1)
!1897 = distinct !DISubprogram(name: "BtlStage_UpdateObjs", scope: !3, file: !3, line: 502, type: !573, scopeLine: 502, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !1898, keyInstructions: true)
!1898 = !{!1899, !1900, !1901, !1902, !1903, !1904, !1905, !1906, !1907, !1908, !1909, !1921, !1922}
!1899 = !DILocalVariable(name: "pos", scope: !1897, file: !3, line: 503, type: !10)
!1900 = !DILocalVariable(name: "prev", scope: !1897, file: !3, line: 504, type: !10)
!1901 = !DILocalVariable(name: "center", scope: !1897, file: !3, line: 505, type: !10)
!1902 = !DILocalVariable(name: "scale", scope: !1897, file: !3, line: 506, type: !22)
!1903 = !DILocalVariable(name: "objs", scope: !1897, file: !3, line: 507, type: !24)
!1904 = !DILocalVariable(name: "part", scope: !1897, file: !3, line: 508, type: !34)
!1905 = !DILocalVariable(name: "node", scope: !1897, file: !3, line: 509, type: !44)
!1906 = !DILocalVariable(name: "i", scope: !1897, file: !3, line: 510, type: !79)
!1907 = !DILocalVariable(name: "j", scope: !1897, file: !3, line: 511, type: !79)
!1908 = !DILocalVariable(name: "first", scope: !1897, file: !3, line: 512, type: !6)
!1909 = !DILocalVariable(name: "__r2l1", scope: !1910, file: !3, line: 569, type: !6)
!1910 = distinct !DILexicalBlock(scope: !1911, file: !3, line: 569, column: 26)
!1911 = distinct !DILexicalBlock(scope: !1912, file: !3, line: 568, column: 42)
!1912 = distinct !DILexicalBlock(scope: !1913, file: !3, line: 568, column: 25)
!1913 = distinct !DILexicalBlock(scope: !1914, file: !3, line: 565, column: 28)
!1914 = distinct !DILexicalBlock(scope: !1915, file: !3, line: 565, column: 21)
!1915 = distinct !DILexicalBlock(scope: !1916, file: !3, line: 564, column: 40)
!1916 = distinct !DILexicalBlock(scope: !1917, file: !3, line: 564, column: 17)
!1917 = distinct !DILexicalBlock(scope: !1918, file: !3, line: 555, column: 50)
!1918 = distinct !DILexicalBlock(scope: !1919, file: !3, line: 555, column: 9)
!1919 = distinct !DILexicalBlock(scope: !1920, file: !3, line: 517, column: 47)
!1920 = distinct !DILexicalBlock(scope: !1897, file: !3, line: 517, column: 5)
!1921 = !DILocalVariable(name: "__r2l2", scope: !1910, file: !3, line: 569, type: !23)
!1922 = !DILocalVariable(name: "__r2l3", scope: !1910, file: !3, line: 569, type: !6)
!1923 = distinct !DIAssignID()
!1924 = !DILocation(line: 0, scope: !1897)
!1925 = distinct !DIAssignID()
!1926 = distinct !DIAssignID()
!1927 = !DILocation(line: 503, column: 5, scope: !1897)
!1928 = !DILocation(line: 504, column: 5, scope: !1897)
!1929 = !DILocation(line: 505, column: 5, scope: !1897)
!1930 = !DILocation(line: 507, column: 36, scope: !1897)
!1931 = !DILocation(line: 507, column: 47, scope: !1897)
!1932 = !DILocation(line: 507, column: 47, scope: !1897, atomGroup: 1, atomRank: 2)
!1933 = !DILocation(line: 514, column: 9, scope: !1934)
!1934 = distinct !DILexicalBlock(scope: !1897, file: !3, line: 514, column: 9)
!1935 = !DILocation(line: 514, column: 27, scope: !1934)
!1936 = !DILocation(line: 514, column: 33, scope: !1934)
!1937 = !DILocation(line: 514, column: 33, scope: !1934, atomGroup: 2, atomRank: 2)
!1938 = !DILocation(line: 514, column: 33, scope: !1934, atomGroup: 2, atomRank: 1)
!1939 = !DILocation(line: 517, column: 21, scope: !1920)
!1940 = !DILocation(line: 517, column: 32, scope: !1920)
!1941 = !DILocation(line: 517, column: 19, scope: !1920, atomGroup: 132, atomRank: 1)
!1942 = !DILocation(line: 517, column: 5, scope: !1897, atomGroup: 133, atomRank: 1)
!1943 = !DILocation(line: 518, column: 15, scope: !1944)
!1944 = distinct !DILexicalBlock(scope: !1919, file: !3, line: 518, column: 13)
!1945 = !DILocation(line: 518, column: 23, scope: !1944)
!1946 = !DILocation(line: 518, column: 29, scope: !1944)
!1947 = !DILocation(line: 518, column: 29, scope: !1944, atomGroup: 7, atomRank: 2)
!1948 = !DILocation(line: 518, column: 13, scope: !1944, atomGroup: 7, atomRank: 1)
!1949 = !DILocation(line: 521, column: 26, scope: !1950)
!1950 = distinct !DILexicalBlock(scope: !1919, file: !3, line: 521, column: 13)
!1951 = !DILocation(line: 521, column: 32, scope: !1950, atomGroup: 9, atomRank: 2)
!1952 = !DILocation(line: 526, column: 25, scope: !1919)
!1953 = !DILocation(line: 526, column: 44, scope: !1919, atomGroup: 12, atomRank: 3)
!1954 = !DILocation(line: 526, column: 25, scope: !1919, atomGroup: 12, atomRank: 2)
!1955 = !DILocation(line: 526, column: 23, scope: !1919, atomGroup: 12, atomRank: 1)
!1956 = !DILocation(line: 527, column: 21, scope: !1957)
!1957 = distinct !DILexicalBlock(scope: !1919, file: !3, line: 527, column: 13)
!1958 = !DILocation(line: 527, column: 29, scope: !1957, atomGroup: 13, atomRank: 2)
!1959 = !DILocation(line: 527, column: 29, scope: !1957, atomGroup: 13, atomRank: 1)
!1960 = !DILocation(line: 528, column: 29, scope: !1961, atomGroup: 14, atomRank: 1)
!1961 = distinct !DILexicalBlock(scope: !1957, file: !3, line: 527, column: 35)
!1962 = !DILocation(line: 529, column: 9, scope: !1961)
!1963 = !DILocation(line: 530, column: 26, scope: !1964)
!1964 = distinct !DILexicalBlock(scope: !1919, file: !3, line: 530, column: 13)
!1965 = !DILocation(line: 530, column: 13, scope: !1964)
!1966 = !DILocation(line: 530, column: 37, scope: !1964)
!1967 = !DILocation(line: 530, column: 34, scope: !1964, atomGroup: 15, atomRank: 2)
!1968 = !DILocation(line: 530, column: 34, scope: !1964, atomGroup: 15, atomRank: 1)
!1969 = !DILocation(line: 531, column: 27, scope: !1970, atomGroup: 16, atomRank: 1)
!1970 = distinct !DILexicalBlock(scope: !1964, file: !3, line: 530, column: 57)
!1971 = !DILocation(line: 532, column: 27, scope: !1970, atomGroup: 17, atomRank: 2)
!1972 = !DILocation(line: 532, column: 27, scope: !1970, atomGroup: 17, atomRank: 1)
!1973 = !DILocation(line: 533, column: 37, scope: !1974)
!1974 = distinct !DILexicalBlock(scope: !1970, file: !3, line: 533, column: 13)
!1975 = !DILocation(line: 533, column: 27, scope: !1974, atomGroup: 126, atomRank: 1)
!1976 = !DILocation(line: 533, column: 13, scope: !1970, atomGroup: 127, atomRank: 1)
!1977 = !DILocation(line: 534, column: 32, scope: !1978)
!1978 = distinct !DILexicalBlock(scope: !1974, file: !3, line: 533, column: 54)
!1979 = !DILocation(line: 534, column: 24, scope: !1978)
!1980 = !DILocation(line: 534, column: 24, scope: !1978, atomGroup: 21, atomRank: 2)
!1981 = !DILocation(line: 535, column: 30, scope: !1978)
!1982 = !DILocation(line: 535, column: 30, scope: !1978, atomGroup: 22, atomRank: 2)
!1983 = !DILocation(line: 536, column: 37, scope: !1984)
!1984 = distinct !DILexicalBlock(scope: !1978, file: !3, line: 536, column: 21)
!1985 = !DILocation(line: 536, column: 21, scope: !1984)
!1986 = !DILocation(line: 536, column: 21, scope: !1984, atomGroup: 23, atomRank: 2)
!1987 = !DILocation(line: 536, column: 21, scope: !1984, atomGroup: 23, atomRank: 1)
!1988 = !DILocation(line: 537, column: 31, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1990, file: !3, line: 537, column: 25)
!1990 = distinct !DILexicalBlock(scope: !1984, file: !3, line: 536, column: 44)
!1991 = !DILocation(line: 537, column: 36, scope: !1989, atomGroup: 24, atomRank: 2)
!1992 = !DILocation(line: 537, column: 36, scope: !1989, atomGroup: 24, atomRank: 1)
!1993 = !DILocation(line: 538, column: 25, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1989, file: !3, line: 537, column: 42)
!1995 = !DILocation(line: 539, column: 21, scope: !1994)
!1996 = !DILocation(line: 533, column: 50, scope: !1974, atomGroup: 25, atomRank: 2)
!1997 = !DILocation(line: 533, column: 27, scope: !1974, atomGroup: 19, atomRank: 1)
!1998 = !DILocation(line: 533, column: 13, scope: !1970, atomGroup: 20, atomRank: 1)
!1999 = distinct !{!1999, !2000, !2001}
!2000 = !DILocation(line: 533, column: 13, scope: !1970)
!2001 = !DILocation(line: 541, column: 13, scope: !1970)
!2002 = !DILocation(line: 544, column: 13, scope: !2003, atomGroup: 28, atomRank: 1)
!2003 = distinct !DILexicalBlock(scope: !1919, file: !3, line: 544, column: 13)
!2004 = !DILocation(line: 545, column: 13, scope: !2005)
!2005 = distinct !DILexicalBlock(scope: !2003, file: !3, line: 544, column: 20)
!2006 = !DILocation(line: 546, column: 37, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !2005, file: !3, line: 546, column: 13)
!2008 = !DILocation(line: 546, column: 27, scope: !2007, atomGroup: 128, atomRank: 1)
!2009 = !DILocation(line: 546, column: 13, scope: !2005, atomGroup: 129, atomRank: 1)
!2010 = !DILocation(line: 547, column: 32, scope: !2011)
!2011 = distinct !DILexicalBlock(scope: !2007, file: !3, line: 546, column: 54)
!2012 = !DILocation(line: 547, column: 24, scope: !2011)
!2013 = !DILocation(line: 547, column: 24, scope: !2011, atomGroup: 32, atomRank: 2)
!2014 = !DILocation(line: 548, column: 27, scope: !2015)
!2015 = distinct !DILexicalBlock(scope: !2011, file: !3, line: 548, column: 21)
!2016 = !DILocation(line: 548, column: 32, scope: !2015, atomGroup: 33, atomRank: 2)
!2017 = !DILocation(line: 548, column: 32, scope: !2015, atomGroup: 33, atomRank: 1)
!2018 = !DILocation(line: 549, column: 37, scope: !2019)
!2019 = distinct !DILexicalBlock(scope: !2015, file: !3, line: 548, column: 38)
!2020 = !DILocation(line: 549, column: 21, scope: !2019)
!2021 = !DILocation(line: 550, column: 21, scope: !2019)
!2022 = !DILocation(line: 551, column: 17, scope: !2019)
!2023 = !DILocation(line: 546, column: 50, scope: !2007, atomGroup: 34, atomRank: 2)
!2024 = !DILocation(line: 546, column: 27, scope: !2007, atomGroup: 30, atomRank: 1)
!2025 = !DILocation(line: 546, column: 13, scope: !2005, atomGroup: 31, atomRank: 1)
!2026 = distinct !{!2026, !2027, !2028}
!2027 = !DILocation(line: 546, column: 13, scope: !2005)
!2028 = !DILocation(line: 552, column: 13, scope: !2005)
!2029 = !DILocation(line: 553, column: 58, scope: !2005)
!2030 = !DILocation(line: 553, column: 56, scope: !2005)
!2031 = !DILocation(line: 553, column: 13, scope: !2005)
!2032 = !DILocation(line: 554, column: 9, scope: !2005)
!2033 = !DILocation(line: 555, column: 33, scope: !1918)
!2034 = !DILocation(line: 555, column: 23, scope: !1918, atomGroup: 130, atomRank: 1)
!2035 = !DILocation(line: 555, column: 9, scope: !1919, atomGroup: 131, atomRank: 1)
!2036 = !DILocation(line: 556, column: 28, scope: !1917)
!2037 = !DILocation(line: 556, column: 20, scope: !1917)
!2038 = !DILocation(line: 556, column: 20, scope: !1917, atomGroup: 39, atomRank: 2)
!2039 = !DILocation(line: 557, column: 26, scope: !1917)
!2040 = !DILocation(line: 557, column: 26, scope: !1917, atomGroup: 40, atomRank: 2)
!2041 = !DILocation(line: 558, column: 22, scope: !2042, atomGroup: 41, atomRank: 2)
!2042 = distinct !DILexicalBlock(scope: !1917, file: !3, line: 558, column: 17)
!2043 = !DILocation(line: 558, column: 22, scope: !2042, atomGroup: 41, atomRank: 1)
!2044 = !DILocation(line: 561, column: 17, scope: !2045, atomGroup: 43, atomRank: 1)
!2045 = distinct !DILexicalBlock(scope: !1917, file: !3, line: 561, column: 17)
!2046 = !DILocation(line: 564, column: 33, scope: !1916)
!2047 = !DILocation(line: 564, column: 17, scope: !1916)
!2048 = !DILocation(line: 564, column: 17, scope: !1916, atomGroup: 44, atomRank: 2)
!2049 = !DILocation(line: 564, column: 17, scope: !1916, atomGroup: 44, atomRank: 1)
!2050 = !DILocation(line: 562, column: 32, scope: !2051)
!2051 = distinct !DILexicalBlock(scope: !2045, file: !3, line: 561, column: 25)
!2052 = !DILocation(line: 562, column: 17, scope: !2051)
!2053 = !DILocation(line: 564, column: 17, scope: !1916, atomGroup: 125, atomRank: 2)
!2054 = !DILocation(line: 564, column: 17, scope: !1916, atomGroup: 125, atomRank: 1)
!2055 = !DILocation(line: 566, column: 37, scope: !1913)
!2056 = !DILocation(line: 566, column: 21, scope: !1913)
!2057 = !DILocation(line: 567, column: 62, scope: !1913)
!2058 = !DILocation(line: 567, column: 34, scope: !1913, atomGroup: 46, atomRank: 2)
!2059 = !DILocation(line: 567, column: 27, scope: !1913)
!2060 = !DILocation(line: 567, column: 32, scope: !1913, atomGroup: 46, atomRank: 1)
!2061 = !DILocation(line: 568, column: 36, scope: !1912, atomGroup: 47, atomRank: 2)
!2062 = !DILocation(line: 568, column: 36, scope: !1912, atomGroup: 47, atomRank: 1)
!2063 = !DILocation(line: 0, scope: !622, inlinedAt: !2064)
!2064 = distinct !DILocation(line: 569, column: 50, scope: !1910)
!2065 = !DILocation(line: 214, column: 16, scope: !629, inlinedAt: !2064)
!2066 = !DILocation(line: 214, column: 21, scope: !629, inlinedAt: !2064)
!2067 = !DILocation(line: 214, column: 21, scope: !629, inlinedAt: !2064, atomGroup: 1, atomRank: 2)
!2068 = !DILocation(line: 214, column: 21, scope: !629, inlinedAt: !2064, atomGroup: 1, atomRank: 1)
!2069 = !DILocation(line: 214, column: 58, scope: !634, inlinedAt: !2064)
!2070 = !DILocation(line: 214, column: 58, scope: !634, inlinedAt: !2064, atomGroup: 3, atomRank: 2)
!2071 = !DILocation(line: 214, column: 58, scope: !634, inlinedAt: !2064, atomGroup: 3, atomRank: 1)
!2072 = !DILocation(line: 214, scope: !622, inlinedAt: !2064, atomGroup: 6, atomRank: 1)
!2073 = !DILocation(line: 214, scope: !622, inlinedAt: !2064, atomGroup: 2, atomRank: 1)
!2074 = !DILocation(line: 0, scope: !1910)
!2075 = !DILocation(line: 569, column: 156, scope: !1910)
!2076 = !DILocation(line: 570, column: 21, scope: !1911)
!2077 = !DILocation(line: 572, column: 48, scope: !1915)
!2078 = !DILocation(line: 572, column: 17, scope: !1915)
!2079 = !DILocation(line: 573, column: 13, scope: !1915)
!2080 = !DILocation(line: 575, column: 33, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !1916, file: !3, line: 573, column: 20)
!2082 = !DILocation(line: 574, column: 23, scope: !2081)
!2083 = !DILocation(line: 574, column: 28, scope: !2081, atomGroup: 51, atomRank: 1)
!2084 = !DILocation(line: 575, column: 52, scope: !2081)
!2085 = !DILocation(line: 575, column: 39, scope: !2081)
!2086 = !DILocation(line: 575, column: 17, scope: !2081)
!2087 = !DILocation(line: 577, column: 17, scope: !2088, atomGroup: 52, atomRank: 1)
!2088 = distinct !DILexicalBlock(scope: !1917, file: !3, line: 577, column: 17)
!2089 = !DILocation(line: 0, scope: !590, inlinedAt: !2090)
!2090 = distinct !DILocation(line: 578, column: 25, scope: !2091)
!2091 = distinct !DILexicalBlock(scope: !2088, file: !3, line: 577, column: 24)
!2092 = !DILocation(line: 197, column: 21, scope: !590, inlinedAt: !2090, atomGroup: 1, atomRank: 2)
!2093 = !DILocation(line: 200, column: 10, scope: !590, inlinedAt: !2090, atomGroup: 3, atomRank: 2)
!2094 = !DILocation(line: 201, column: 14, scope: !605, inlinedAt: !2090, atomGroup: 4, atomRank: 2)
!2095 = !DILocation(line: 201, column: 14, scope: !605, inlinedAt: !2090, atomGroup: 4, atomRank: 1)
!2096 = !DILocation(line: 198, column: 22, scope: !590, inlinedAt: !2090, atomGroup: 2, atomRank: 2)
!2097 = !DILocation(line: 204, column: 9, scope: !609, inlinedAt: !2090, atomGroup: 6, atomRank: 2)
!2098 = !DILocation(line: 209, column: 21, scope: !612, inlinedAt: !2090)
!2099 = !DILocation(line: 209, column: 21, scope: !612, inlinedAt: !2090, atomGroup: 9, atomRank: 2)
!2100 = !DILocation(line: 209, column: 21, scope: !612, inlinedAt: !2090, atomGroup: 9, atomRank: 1)
!2101 = !DILocation(line: 209, column: 58, scope: !617, inlinedAt: !2090)
!2102 = !DILocation(line: 209, column: 58, scope: !617, inlinedAt: !2090, atomGroup: 11, atomRank: 2)
!2103 = !DILocation(line: 209, column: 58, scope: !617, inlinedAt: !2090, atomGroup: 11, atomRank: 1)
!2104 = !DILocation(line: 578, column: 17, scope: !2091, atomGroup: 53, atomRank: 1)
!2105 = !DILocation(line: 580, column: 28, scope: !2106)
!2106 = distinct !DILexicalBlock(scope: !2107, file: !3, line: 580, column: 25)
!2107 = distinct !DILexicalBlock(scope: !2091, file: !3, line: 578, column: 59)
!2108 = !DILocation(line: 580, column: 33, scope: !2106, atomGroup: 54, atomRank: 2)
!2109 = !DILocation(line: 580, column: 33, scope: !2106, atomGroup: 54, atomRank: 1)
!2110 = !DILocation(line: 581, column: 25, scope: !2111)
!2111 = distinct !DILexicalBlock(scope: !2106, file: !3, line: 580, column: 39)
!2112 = !DILocation(line: 582, column: 21, scope: !2111)
!2113 = !DILocation(line: 585, column: 28, scope: !2114)
!2114 = distinct !DILexicalBlock(scope: !2107, file: !3, line: 585, column: 25)
!2115 = !DILocation(line: 585, column: 33, scope: !2114, atomGroup: 56, atomRank: 2)
!2116 = !DILocation(line: 585, column: 33, scope: !2114, atomGroup: 56, atomRank: 1)
!2117 = !DILocation(line: 586, column: 25, scope: !2118)
!2118 = distinct !DILexicalBlock(scope: !2114, file: !3, line: 585, column: 39)
!2119 = !DILocation(line: 587, column: 21, scope: !2118)
!2120 = !DILocation(line: 590, column: 28, scope: !2121)
!2121 = distinct !DILexicalBlock(scope: !2107, file: !3, line: 590, column: 25)
!2122 = !DILocation(line: 590, column: 33, scope: !2121, atomGroup: 58, atomRank: 2)
!2123 = !DILocation(line: 590, column: 33, scope: !2121, atomGroup: 58, atomRank: 1)
!2124 = !DILocation(line: 591, column: 25, scope: !2125)
!2125 = distinct !DILexicalBlock(scope: !2121, file: !3, line: 590, column: 39)
!2126 = !DILocation(line: 592, column: 21, scope: !2125)
!2127 = !DILocation(line: 599, column: 28, scope: !1917)
!2128 = !DILocation(line: 599, column: 13, scope: !1917)
!2129 = !DILocation(line: 600, column: 25, scope: !2130)
!2130 = distinct !DILexicalBlock(scope: !1917, file: !3, line: 600, column: 17)
!2131 = !DILocation(line: 600, column: 30, scope: !2130)
!2132 = !DILocation(line: 600, column: 30, scope: !2130, atomGroup: 62, atomRank: 2)
!2133 = !DILocation(line: 600, column: 30, scope: !2130, atomGroup: 62, atomRank: 1)
!2134 = !DILocation(line: 601, column: 26, scope: !2135)
!2135 = distinct !DILexicalBlock(scope: !2136, file: !3, line: 601, column: 21)
!2136 = distinct !DILexicalBlock(scope: !2130, file: !3, line: 600, column: 38)
!2137 = !DILocation(line: 601, column: 28, scope: !2135, atomGroup: 63, atomRank: 2)
!2138 = !DILocation(line: 601, column: 37, scope: !2135, atomGroup: 63, atomRank: 1)
!2139 = !DILocation(line: 602, column: 21, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2135, file: !3, line: 601, column: 56)
!2141 = !DILocation(line: 603, column: 17, scope: !2140)
!2142 = !DILocation(line: 555, column: 46, scope: !1918, atomGroup: 65, atomRank: 2)
!2143 = !DILocation(line: 555, column: 23, scope: !1918, atomGroup: 37, atomRank: 1)
!2144 = !DILocation(line: 555, column: 9, scope: !1919, atomGroup: 38, atomRank: 1)
!2145 = distinct !{!2145, !2146, !2147}
!2146 = !DILocation(line: 555, column: 9, scope: !1919)
!2147 = !DILocation(line: 605, column: 9, scope: !1919)
!2148 = !DILocation(line: 517, column: 43, scope: !1920, atomGroup: 67, atomRank: 2)
!2149 = !DILocation(line: 517, column: 19, scope: !1920, atomGroup: 5, atomRank: 1)
!2150 = !DILocation(line: 517, column: 5, scope: !1897, atomGroup: 6, atomRank: 1)
!2151 = distinct !{!2151, !2152, !2153}
!2152 = !DILocation(line: 517, column: 5, scope: !1897)
!2153 = !DILocation(line: 606, column: 5, scope: !1897)
!2154 = !DILocation(line: 607, column: 1, scope: !1897)
!2155 = !DILocation(line: 607, column: 1, scope: !1897, atomGroup: 69, atomRank: 1)
!2156 = !DISubprogram(name: "Battle_GetWork", scope: !1338, file: !1338, line: 263, type: !2157, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2157 = !DISubroutineType(types: !2158)
!2158 = !{!2159}
!2159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2160, size: 64)
!2160 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1338, line: 260, baseType: !2161)
!2161 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1338, line: 252, size: 53248, elements: !2162)
!2162 = !{!2163, !2164, !2174, !2175, !2192, !2193, !2194}
!2163 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !2161, file: !1338, line: 253, baseType: !1749, size: 11584)
!2164 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !2161, file: !1338, line: 254, baseType: !2165, size: 40064, offset: 11584)
!2165 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1338, line: 217, baseType: !2166)
!2166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1338, line: 213, size: 40064, elements: !2167)
!2167 = !{!2168, !2169, !2170}
!2168 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !2166, file: !1338, line: 214, baseType: !6, size: 32)
!2169 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2166, file: !1338, line: 215, baseType: !6, size: 32, offset: 32)
!2170 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !2166, file: !1338, line: 216, baseType: !2171, size: 40000, offset: 64)
!2171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1777, size: 40000, elements: !2172)
!2172 = !{!2173}
!2173 = !DISubrange(count: 50)
!2174 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !2161, file: !1338, line: 255, baseType: !1352, size: 576, offset: 51648)
!2175 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !2161, file: !1338, line: 256, baseType: !2176, size: 896, offset: 52224)
!2176 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1338, line: 249, baseType: !2177)
!2177 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1338, line: 243, size: 896, elements: !2178)
!2178 = !{!2179, !2180, !2181, !2190, !2191}
!2179 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !2177, file: !1338, line: 244, baseType: !6, size: 32)
!2180 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !2177, file: !1338, line: 245, baseType: !6, size: 32, offset: 32)
!2181 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !2177, file: !1338, line: 246, baseType: !2182, size: 768, offset: 64)
!2182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2183, size: 768, elements: !136)
!2183 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1338, line: 240, baseType: !2184)
!2184 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1338, line: 236, size: 384, elements: !2185)
!2185 = !{!2186, !2188, !2189}
!2186 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !2184, file: !1338, line: 237, baseType: !2187, size: 128)
!2187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1360, size: 128, elements: !136)
!2188 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !2184, file: !1338, line: 238, baseType: !2187, size: 128, offset: 128)
!2189 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !2184, file: !1338, line: 239, baseType: !2187, size: 128, offset: 256)
!2190 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !2177, file: !1338, line: 247, baseType: !6, size: 32, offset: 832)
!2191 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !2177, file: !1338, line: 248, baseType: !6, size: 32, offset: 864)
!2192 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2161, file: !1338, line: 257, baseType: !1360, size: 64, offset: 53120)
!2193 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !2161, file: !1338, line: 258, baseType: !6, size: 32, offset: 53184)
!2194 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !2161, file: !1338, line: 259, baseType: !6, size: 32, offset: 53216)
!2195 = !DISubprogram(name: "StgNode_IsRigid", scope: !3, file: !3, line: 101, type: !2196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2196 = !DISubroutineType(types: !2197)
!2197 = !{!6, !2198}
!2198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!2199 = !DISubprogram(name: "StgRigid_Release", scope: !3, file: !3, line: 54, type: !1458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2200 = !DISubprogram(name: "Vec4_Add", scope: !3, file: !3, line: 22, type: !2201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2201 = !DISubroutineType(types: !2202)
!2202 = !{null, !9, !9, !9}
!2203 = !DISubprogram(name: "Vec3_Scale", scope: !3, file: !3, line: 24, type: !2204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2204 = !DISubroutineType(types: !2205)
!2205 = !{null, !9, !9, !22}
!2206 = !DISubprogram(name: "StgPart_GetPos", scope: !26, file: !26, line: 321, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2207 = !DISubroutineType(types: !2208)
!2208 = !{null, !371, !9}
!2209 = !DISubprogram(name: "StgRigid_Create", scope: !3, file: !3, line: 52, type: !2210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2210 = !DISubroutineType(types: !2211)
!2211 = !{!6, !9, !22, !6}
!2212 = !DISubprogram(name: "StgRigid_Launch", scope: !3, file: !3, line: 53, type: !2213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2213 = !DISubroutineType(types: !2214)
!2214 = !{null, !6, !9, !6}
!2215 = !DISubprogram(name: "StgRigid_GetMatrix", scope: !3, file: !3, line: 55, type: !2216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2216 = !DISubroutineType(types: !2217)
!2217 = !{null, !2198, !6}
!2218 = !DISubprogram(name: "EftGndDust_SpawnDebris", scope: !3, file: !3, line: 64, type: !2219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2219 = !DISubroutineType(types: !2220)
!2220 = !{null, !9, !22, !22, !22}
!2221 = !DISubprogram(name: "EftWater_AddSplashAt", scope: !3, file: !3, line: 66, type: !2222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2222 = !DISubroutineType(types: !2223)
!2223 = !{null, !10, !22}
!2224 = distinct !DISubprogram(name: "BtlStage_RequestChange", scope: !3, file: !3, line: 610, type: !573, scopeLine: 610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, keyInstructions: true)
!2225 = !DILocation(line: 611, column: 32, scope: !2224)
!2226 = !DILocation(line: 611, column: 5, scope: !2224)
!2227 = !DILocation(line: 612, column: 1, scope: !2224, atomGroup: 1, atomRank: 1)
!2228 = !DISubprogram(name: "BtlLoad_RequestStageChange", scope: !123, file: !123, line: 191, type: !1830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2229 = !DISubprogram(name: "BtlStage_GetChangeTarget", scope: !3, file: !3, line: 59, type: !641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2230 = distinct !DISubprogram(name: "BtlStage_BindPaths", scope: !3, file: !3, line: 615, type: !573, scopeLine: 615, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2231, keyInstructions: true)
!2231 = !{!2232}
!2232 = !DILocalVariable(name: "file", scope: !2230, file: !3, line: 616, type: !177)
!2233 = !DILocation(line: 616, column: 62, scope: !2230)
!2234 = !DILocation(line: 616, column: 82, scope: !2230)
!2235 = !DILocation(line: 616, column: 82, scope: !2230, atomGroup: 1, atomRank: 2)
!2236 = !DILocation(line: 0, scope: !2230)
!2237 = !DILocation(line: 618, column: 57, scope: !2230)
!2238 = !DILocation(line: 618, column: 97, scope: !2230)
!2239 = !DILocation(line: 618, column: 55, scope: !2230, atomGroup: 2, atomRank: 2)
!2240 = !DILocation(line: 618, column: 15, scope: !2230, atomGroup: 2, atomRank: 1)
!2241 = !DILocation(line: 619, column: 27, scope: !2230)
!2242 = !DILocation(line: 619, column: 5, scope: !2230)
!2243 = !DILocation(line: 620, column: 1, scope: !2230, atomGroup: 3, atomRank: 1)
!2244 = !DISubprogram(name: "StgPathTable_Relocate", scope: !26, file: !26, line: 276, type: !2245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2245 = !DISubroutineType(types: !2246)
!2246 = !{null, !2247}
!2247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!2248 = distinct !DISubprogram(name: "BtlStage_PathStub", scope: !3, file: !3, line: 623, type: !573, scopeLine: 623, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, keyInstructions: true)
!2249 = !DILocation(line: 624, column: 1, scope: !2248, atomGroup: 1, atomRank: 1)
!2250 = distinct !DISubprogram(name: "BtlStage_ClearPaths", scope: !3, file: !3, line: 627, type: !573, scopeLine: 627, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, keyInstructions: true)
!2251 = !DILocation(line: 628, column: 15, scope: !2250, atomGroup: 1, atomRank: 1)
!2252 = !DILocation(line: 629, column: 1, scope: !2250, atomGroup: 2, atomRank: 1)
!2253 = distinct !DISubprogram(name: "BtlStage_GetPathCount", scope: !3, file: !3, line: 632, type: !641, scopeLine: 632, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, keyInstructions: true)
!2254 = !DILocation(line: 633, column: 9, scope: !2255)
!2255 = distinct !DILexicalBlock(scope: !2253, file: !3, line: 633, column: 9)
!2256 = !DILocation(line: 633, column: 19, scope: !2255, atomGroup: 1, atomRank: 2)
!2257 = !DILocation(line: 633, column: 24, scope: !2255, atomGroup: 1, atomRank: 1)
!2258 = !DILocation(line: 633, column: 38, scope: !2255)
!2259 = !DILocation(line: 633, column: 48, scope: !2255, atomGroup: 2, atomRank: 2)
!2260 = !DILocation(line: 633, column: 24, scope: !2255, atomGroup: 2, atomRank: 1)
!2261 = !DILocation(line: 634, column: 27, scope: !2262)
!2262 = distinct !DILexicalBlock(scope: !2255, file: !3, line: 633, column: 54)
!2263 = !DILocation(line: 634, column: 27, scope: !2262, atomGroup: 3, atomRank: 2)
!2264 = !DILocation(line: 634, column: 9, scope: !2262, atomGroup: 3, atomRank: 1)
!2265 = !DILocation(line: 0, scope: !2253)
!2266 = !DILocation(line: 637, column: 1, scope: !2253, atomGroup: 5, atomRank: 1)
!2267 = distinct !DISubprogram(name: "BtlStage_GetPath", scope: !3, file: !3, line: 640, type: !2268, scopeLine: 640, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2271, keyInstructions: true)
!2268 = !DISubroutineType(types: !2269)
!2269 = !{!2270, !6}
!2270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!2271 = !{!2272, !2273, !2276}
!2272 = !DILocalVariable(name: "n", arg: 1, scope: !2267, file: !3, line: 640, type: !6)
!2273 = !DILocalVariable(name: "count", scope: !2274, file: !3, line: 642, type: !6)
!2274 = distinct !DILexicalBlock(scope: !2275, file: !3, line: 641, column: 25)
!2275 = distinct !DILexicalBlock(scope: !2267, file: !3, line: 641, column: 9)
!2276 = !DILocalVariable(name: "paths", scope: !2274, file: !3, line: 643, type: !156)
!2277 = !DILocation(line: 0, scope: !2267)
!2278 = !DILocation(line: 641, column: 9, scope: !2275)
!2279 = !DILocation(line: 641, column: 19, scope: !2275, atomGroup: 1, atomRank: 2)
!2280 = !DILocation(line: 641, column: 19, scope: !2275, atomGroup: 1, atomRank: 1)
!2281 = !DILocation(line: 642, column: 32, scope: !2274)
!2282 = !DILocation(line: 642, column: 32, scope: !2274, atomGroup: 2, atomRank: 2)
!2283 = !DILocation(line: 0, scope: !2274)
!2284 = !DILocation(line: 645, column: 15, scope: !2285, atomGroup: 4, atomRank: 2)
!2285 = distinct !DILexicalBlock(scope: !2274, file: !3, line: 645, column: 13)
!2286 = !DILocation(line: 645, column: 15, scope: !2285, atomGroup: 4, atomRank: 1)
!2287 = !DILocation(line: 643, column: 53, scope: !2274)
!2288 = !DILocation(line: 643, column: 53, scope: !2274, atomGroup: 3, atomRank: 2)
!2289 = !DILocation(line: 646, column: 21, scope: !2290, atomGroup: 5, atomRank: 3)
!2290 = distinct !DILexicalBlock(scope: !2285, file: !3, line: 645, column: 24)
!2291 = !DILocation(line: 646, column: 20, scope: !2290, atomGroup: 5, atomRank: 2)
!2292 = !DILocation(line: 650, column: 1, scope: !2267, atomGroup: 7, atomRank: 1)
!2293 = distinct !DISubprogram(name: "BtlStage_GetPath0", scope: !3, file: !3, line: 653, type: !2294, scopeLine: 653, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, keyInstructions: true)
!2294 = !DISubroutineType(types: !2295)
!2295 = !{!2270}
!2296 = !DILocation(line: 0, scope: !2267, inlinedAt: !2297)
!2297 = distinct !DILocation(line: 654, column: 12, scope: !2293)
!2298 = !DILocation(line: 641, column: 9, scope: !2275, inlinedAt: !2297)
!2299 = !DILocation(line: 641, column: 19, scope: !2275, inlinedAt: !2297, atomGroup: 1, atomRank: 2)
!2300 = !DILocation(line: 641, column: 19, scope: !2275, inlinedAt: !2297, atomGroup: 1, atomRank: 1)
!2301 = !DILocation(line: 642, column: 32, scope: !2274, inlinedAt: !2297)
!2302 = !DILocation(line: 642, column: 32, scope: !2274, inlinedAt: !2297, atomGroup: 2, atomRank: 2)
!2303 = !DILocation(line: 0, scope: !2274, inlinedAt: !2297)
!2304 = !DILocation(line: 645, column: 15, scope: !2285, inlinedAt: !2297, atomGroup: 4, atomRank: 2)
!2305 = !DILocation(line: 645, column: 15, scope: !2285, inlinedAt: !2297, atomGroup: 4, atomRank: 1)
!2306 = !DILocation(line: 643, column: 53, scope: !2274, inlinedAt: !2297)
!2307 = !DILocation(line: 643, column: 53, scope: !2274, inlinedAt: !2297, atomGroup: 3, atomRank: 2)
!2308 = !DILocation(line: 646, column: 20, scope: !2290, inlinedAt: !2297, atomGroup: 5, atomRank: 2)
!2309 = !DILocation(line: 654, column: 5, scope: !2293, atomGroup: 1, atomRank: 1)
!2310 = distinct !DISubprogram(name: "Stg_CalcYaw", scope: !3, file: !3, line: 672, type: !2311, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2313, keyInstructions: true)
!2311 = !DISubroutineType(types: !2312)
!2312 = !{!22, !22, !22, !22, !22}
!2313 = !{!2314, !2315, !2316, !2317, !2318, !2319}
!2314 = !DILocalVariable(name: "x0", arg: 1, scope: !2310, file: !3, line: 672, type: !22)
!2315 = !DILocalVariable(name: "z0", arg: 2, scope: !2310, file: !3, line: 672, type: !22)
!2316 = !DILocalVariable(name: "x1", arg: 3, scope: !2310, file: !3, line: 672, type: !22)
!2317 = !DILocalVariable(name: "z1", arg: 4, scope: !2310, file: !3, line: 672, type: !22)
!2318 = !DILocalVariable(name: "d", scope: !2310, file: !3, line: 673, type: !10)
!2319 = !DILocalVariable(name: "a", scope: !2310, file: !3, line: 674, type: !22)
!2320 = distinct !DIAssignID()
!2321 = !DILocation(line: 0, scope: !2310)
!2322 = !DILocation(line: 673, column: 5, scope: !2310)
!2323 = !DILocation(line: 676, column: 5, scope: !2310)
!2324 = !DILocation(line: 677, column: 14, scope: !2310, atomGroup: 1, atomRank: 2)
!2325 = !DILocation(line: 677, column: 9, scope: !2310, atomGroup: 1, atomRank: 1)
!2326 = distinct !DIAssignID()
!2327 = !DILocation(line: 678, column: 7, scope: !2310)
!2328 = !DILocation(line: 678, column: 9, scope: !2310, atomGroup: 2, atomRank: 1)
!2329 = distinct !DIAssignID()
!2330 = !DILocation(line: 679, column: 7, scope: !2310)
!2331 = !DILocation(line: 679, column: 9, scope: !2310, atomGroup: 3, atomRank: 1)
!2332 = distinct !DIAssignID()
!2333 = !DILocation(line: 680, column: 14, scope: !2310, atomGroup: 4, atomRank: 2)
!2334 = !DILocation(line: 680, column: 7, scope: !2310)
!2335 = !DILocation(line: 680, column: 9, scope: !2310, atomGroup: 4, atomRank: 1)
!2336 = distinct !DIAssignID()
!2337 = !DILocalVariable(name: "v", arg: 1, scope: !2338, file: !3, line: 657, type: !9)
!2338 = distinct !DISubprogram(name: "Stg_Normalize", scope: !3, file: !3, line: 657, type: !581, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2339, keyInstructions: true)
!2339 = !{!2337, !2340}
!2340 = !DILocalVariable(name: "len", scope: !2338, file: !3, line: 658, type: !22)
!2341 = !DILocation(line: 0, scope: !2338, inlinedAt: !2342)
!2342 = distinct !DILocation(line: 681, column: 5, scope: !2310)
!2343 = !DILocation(line: 658, column: 31, scope: !2338, inlinedAt: !2342)
!2344 = !DILocation(line: 658, column: 38, scope: !2338, inlinedAt: !2342)
!2345 = !DILocation(line: 658, column: 59, scope: !2338, inlinedAt: !2342)
!2346 = !DILocation(line: 658, column: 52, scope: !2338, inlinedAt: !2342)
!2347 = !DILocation(line: 658, column: 15, scope: !2338, inlinedAt: !2342, atomGroup: 1, atomRank: 2)
!2348 = !DILocation(line: 660, column: 13, scope: !2349, inlinedAt: !2342, atomGroup: 2, atomRank: 2)
!2349 = distinct !DILexicalBlock(scope: !2338, file: !3, line: 660, column: 9)
!2350 = !DILocation(line: 660, column: 13, scope: !2349, inlinedAt: !2342, atomGroup: 2, atomRank: 1)
!2351 = !DILocation(line: 661, column: 14, scope: !2352, inlinedAt: !2342)
!2352 = distinct !DILexicalBlock(scope: !2349, file: !3, line: 660, column: 23)
!2353 = !DILocation(line: 661, column: 14, scope: !2352, inlinedAt: !2342, atomGroup: 3, atomRank: 2)
!2354 = !DILocation(line: 662, column: 14, scope: !2352, inlinedAt: !2342)
!2355 = !DILocation(line: 662, column: 14, scope: !2352, inlinedAt: !2342, atomGroup: 4, atomRank: 2)
!2356 = !DILocation(line: 663, column: 14, scope: !2352, inlinedAt: !2342)
!2357 = !DILocation(line: 663, column: 14, scope: !2352, inlinedAt: !2342, atomGroup: 5, atomRank: 2)
!2358 = !DILocation(line: 664, column: 5, scope: !2352, inlinedAt: !2342)
!2359 = !DILocation(line: 0, scope: !2349, inlinedAt: !2342)
!2360 = distinct !DIAssignID()
!2361 = distinct !DIAssignID()
!2362 = distinct !DIAssignID()
!2363 = !DILocation(line: 682, column: 9, scope: !2310)
!2364 = !DILocation(line: 682, column: 31, scope: !2310, atomGroup: 5, atomRank: 2)
!2365 = !DILocation(line: 683, column: 11, scope: !2366, atomGroup: 6, atomRank: 2)
!2366 = distinct !DILexicalBlock(scope: !2310, file: !3, line: 683, column: 9)
!2367 = !DILocation(line: 683, column: 11, scope: !2366, atomGroup: 6, atomRank: 1)
!2368 = !DILocation(line: 686, column: 11, scope: !2369, atomGroup: 8, atomRank: 2)
!2369 = distinct !DILexicalBlock(scope: !2310, file: !3, line: 686, column: 9)
!2370 = !DILocation(line: 686, column: 11, scope: !2369, atomGroup: 8, atomRank: 1)
!2371 = !DILocation(line: 690, column: 1, scope: !2310)
!2372 = !DILocation(line: 689, column: 5, scope: !2310, atomGroup: 11, atomRank: 1)
!2373 = !DISubprogram(name: "Port_atan2f", scope: !2374, file: !2374, line: 671, type: !1045, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2374 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!2375 = distinct !DISubprogram(name: "BtlStage_BindMef", scope: !3, file: !3, line: 693, type: !573, scopeLine: 693, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2376, keyInstructions: true)
!2376 = !{!2377, !2378, !2379}
!2377 = !DILocalVariable(name: "m", scope: !2375, file: !3, line: 694, type: !178)
!2378 = !DILocalVariable(name: "p", scope: !2375, file: !3, line: 695, type: !166)
!2379 = !DILocalVariable(name: "i", scope: !2375, file: !3, line: 696, type: !6)
!2380 = !DILocation(line: 694, column: 33, scope: !2375, atomGroup: 1, atomRank: 2)
!2381 = !DILocation(line: 0, scope: !2375)
!2382 = !DILocation(line: 698, column: 11, scope: !2383, atomGroup: 2, atomRank: 2)
!2383 = distinct !DILexicalBlock(scope: !2375, file: !3, line: 698, column: 9)
!2384 = !DILocation(line: 698, column: 16, scope: !2383, atomGroup: 2, atomRank: 1)
!2385 = !DILocation(line: 698, column: 22, scope: !2383)
!2386 = !DILocation(line: 698, column: 28, scope: !2383, atomGroup: 3, atomRank: 2)
!2387 = !DILocation(line: 698, column: 16, scope: !2383, atomGroup: 3, atomRank: 1)
!2388 = !DILocation(line: 699, column: 86, scope: !2389)
!2389 = distinct !DILexicalBlock(scope: !2383, file: !3, line: 698, column: 43)
!2390 = !DILocation(line: 699, column: 78, scope: !2389)
!2391 = !DILocation(line: 699, column: 76, scope: !2389, atomGroup: 4, atomRank: 2)
!2392 = !DILocation(line: 699, column: 18, scope: !2389, atomGroup: 4, atomRank: 1)
!2393 = !DILocation(line: 700, column: 96, scope: !2389)
!2394 = !DILocation(line: 700, column: 112, scope: !2389)
!2395 = !DILocation(line: 700, column: 91, scope: !2389)
!2396 = !DILocation(line: 700, column: 89, scope: !2389, atomGroup: 5, atomRank: 2)
!2397 = !DILocation(line: 700, column: 31, scope: !2389, atomGroup: 5, atomRank: 1)
!2398 = !DILocation(line: 701, column: 96, scope: !2389)
!2399 = !DILocation(line: 701, column: 112, scope: !2389)
!2400 = !DILocation(line: 701, column: 91, scope: !2389)
!2401 = !DILocation(line: 701, column: 89, scope: !2389, atomGroup: 6, atomRank: 2)
!2402 = !DILocation(line: 701, column: 31, scope: !2389, atomGroup: 6, atomRank: 1)
!2403 = !DILocation(line: 702, column: 25, scope: !2389)
!2404 = !DILocation(line: 702, column: 68, scope: !2405)
!2405 = distinct !DILexicalBlock(scope: !2389, file: !3, line: 702, column: 9)
!2406 = !DILocation(line: 702, column: 50, scope: !2405, atomGroup: 134, atomRank: 1)
!2407 = !DILocation(line: 702, column: 9, scope: !2389, atomGroup: 135, atomRank: 1)
!2408 = !DILocation(line: 702, column: 41, scope: !2389)
!2409 = !DILocation(line: 702, column: 41, scope: !2389, atomGroup: 8, atomRank: 2)
!2410 = !DILocation(line: 702, column: 9, scope: !2389)
!2411 = !DILocation(line: 703, column: 24, scope: !2412)
!2412 = distinct !DILexicalBlock(scope: !2405, file: !3, line: 702, column: 86)
!2413 = !DILocation(line: 703, column: 20, scope: !2412, atomGroup: 11, atomRank: 2)
!2414 = !DILocation(line: 703, column: 18, scope: !2412, atomGroup: 11, atomRank: 1)
!2415 = !DILocation(line: 704, column: 24, scope: !2412)
!2416 = !DILocation(line: 704, column: 20, scope: !2412, atomGroup: 12, atomRank: 2)
!2417 = !DILocation(line: 704, column: 18, scope: !2412, atomGroup: 12, atomRank: 1)
!2418 = !DILocation(line: 702, column: 77, scope: !2405, atomGroup: 13, atomRank: 2)
!2419 = !DILocation(line: 702, column: 82, scope: !2405, atomGroup: 14, atomRank: 2)
!2420 = !DILocation(line: 702, column: 52, scope: !2405)
!2421 = !DILocation(line: 702, column: 50, scope: !2405, atomGroup: 9, atomRank: 1)
!2422 = !DILocation(line: 702, column: 9, scope: !2389, atomGroup: 10, atomRank: 1)
!2423 = distinct !{!2423, !2410, !2424}
!2424 = !DILocation(line: 705, column: 9, scope: !2389)
!2425 = !DILocation(line: 706, column: 52, scope: !2426)
!2426 = distinct !DILexicalBlock(scope: !2389, file: !3, line: 706, column: 9)
!2427 = !DILocation(line: 706, column: 68, scope: !2426)
!2428 = !DILocation(line: 706, column: 50, scope: !2426, atomGroup: 136, atomRank: 1)
!2429 = !DILocation(line: 706, column: 9, scope: !2389, atomGroup: 137, atomRank: 1)
!2430 = !DILocation(line: 706, column: 41, scope: !2389)
!2431 = !DILocation(line: 706, column: 41, scope: !2389, atomGroup: 17, atomRank: 2)
!2432 = !DILocation(line: 706, column: 9, scope: !2389)
!2433 = !DILocation(line: 707, column: 24, scope: !2434)
!2434 = distinct !DILexicalBlock(scope: !2426, file: !3, line: 706, column: 86)
!2435 = !DILocation(line: 707, column: 20, scope: !2434, atomGroup: 20, atomRank: 2)
!2436 = !DILocation(line: 707, column: 18, scope: !2434, atomGroup: 20, atomRank: 1)
!2437 = !DILocation(line: 708, column: 24, scope: !2434)
!2438 = !DILocation(line: 708, column: 20, scope: !2434, atomGroup: 21, atomRank: 2)
!2439 = !DILocation(line: 708, column: 18, scope: !2434, atomGroup: 21, atomRank: 1)
!2440 = !DILocation(line: 706, column: 77, scope: !2426, atomGroup: 22, atomRank: 2)
!2441 = !DILocation(line: 706, column: 82, scope: !2426, atomGroup: 23, atomRank: 2)
!2442 = !DILocation(line: 706, column: 50, scope: !2426, atomGroup: 18, atomRank: 1)
!2443 = !DILocation(line: 706, column: 9, scope: !2389, atomGroup: 19, atomRank: 1)
!2444 = distinct !{!2444, !2432, !2445}
!2445 = !DILocation(line: 709, column: 9, scope: !2389)
!2446 = !DILocation(line: 711, column: 25, scope: !2447)
!2447 = distinct !DILexicalBlock(scope: !2389, file: !3, line: 711, column: 9)
!2448 = !DILocation(line: 710, column: 29, scope: !2389)
!2449 = !DILocation(line: 710, column: 29, scope: !2389, atomGroup: 25, atomRank: 2)
!2450 = !DILocation(line: 711, column: 41, scope: !2447)
!2451 = !DILocation(line: 711, column: 23, scope: !2447, atomGroup: 138, atomRank: 1)
!2452 = !DILocation(line: 711, column: 9, scope: !2389, atomGroup: 139, atomRank: 1)
!2453 = !DILocation(line: 712, column: 23, scope: !2454)
!2454 = distinct !DILexicalBlock(scope: !2447, file: !3, line: 711, column: 54)
!2455 = !DILocation(line: 712, column: 28, scope: !2454)
!2456 = !DILocation(line: 712, column: 22, scope: !2454, atomGroup: 29, atomRank: 2)
!2457 = !DILocation(line: 712, column: 20, scope: !2454, atomGroup: 29, atomRank: 1)
!2458 = !DILocation(line: 713, column: 28, scope: !2454)
!2459 = !DILocation(line: 713, column: 22, scope: !2454, atomGroup: 30, atomRank: 2)
!2460 = !DILocation(line: 713, column: 20, scope: !2454, atomGroup: 30, atomRank: 1)
!2461 = !DILocation(line: 711, column: 50, scope: !2447, atomGroup: 31, atomRank: 2)
!2462 = !DILocation(line: 711, column: 23, scope: !2447, atomGroup: 27, atomRank: 1)
!2463 = !DILocation(line: 711, column: 9, scope: !2389, atomGroup: 28, atomRank: 1)
!2464 = distinct !{!2464, !2465, !2466}
!2465 = !DILocation(line: 711, column: 9, scope: !2389)
!2466 = !DILocation(line: 714, column: 9, scope: !2389)
!2467 = !DILocation(line: 716, column: 1, scope: !2375, atomGroup: 33, atomRank: 1)
!2468 = distinct !DISubprogram(name: "BtlStage_BindData", scope: !3, file: !3, line: 721, type: !2469, scopeLine: 721, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2473, keyInstructions: true)
!2469 = !DISubroutineType(types: !2470)
!2470 = !{null, !2471, !2472}
!2471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1643, size: 64)
!2472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !191, size: 64)
!2473 = !{!2474, !2475, !2476, !2477}
!2474 = !DILocalVariable(name: "stage", arg: 1, scope: !2468, file: !3, line: 721, type: !2471)
!2475 = !DILocalVariable(name: "base", arg: 2, scope: !2468, file: !3, line: 721, type: !2472)
!2476 = !DILocalVariable(name: "d", scope: !2468, file: !3, line: 722, type: !190)
!2477 = !DILocalVariable(name: "i", scope: !2468, file: !3, line: 723, type: !6)
!2478 = !DILocation(line: 0, scope: !2468)
!2479 = !DILocation(line: 725, column: 14, scope: !2480, atomGroup: 1, atomRank: 2)
!2480 = distinct !DILexicalBlock(scope: !2468, file: !3, line: 725, column: 9)
!2481 = !DILocation(line: 725, column: 14, scope: !2480, atomGroup: 1, atomRank: 1)
!2482 = !DILocation(line: 726, column: 23, scope: !2483, atomGroup: 2, atomRank: 2)
!2483 = distinct !DILexicalBlock(scope: !2480, file: !3, line: 725, column: 20)
!2484 = !DILocation(line: 726, column: 16, scope: !2483)
!2485 = !DILocation(line: 726, column: 21, scope: !2483, atomGroup: 2, atomRank: 1)
!2486 = !DILocation(line: 727, column: 13, scope: !2483)
!2487 = !DILocation(line: 727, column: 24, scope: !2483)
!2488 = !DILocation(line: 727, column: 24, scope: !2483, atomGroup: 3, atomRank: 2)
!2489 = !DILocation(line: 728, column: 84, scope: !2483)
!2490 = !DILocation(line: 728, column: 76, scope: !2483)
!2491 = !DILocation(line: 728, column: 74, scope: !2483, atomGroup: 4, atomRank: 2)
!2492 = !DILocation(line: 728, column: 20, scope: !2483, atomGroup: 4, atomRank: 1)
!2493 = !DILocation(line: 729, column: 80, scope: !2483)
!2494 = !DILocation(line: 729, column: 72, scope: !2483)
!2495 = !DILocation(line: 729, column: 70, scope: !2483, atomGroup: 5, atomRank: 2)
!2496 = !DILocation(line: 729, column: 16, scope: !2483, atomGroup: 5, atomRank: 1)
!2497 = !DILocation(line: 730, column: 83, scope: !2483)
!2498 = !DILocation(line: 730, column: 75, scope: !2483)
!2499 = !DILocation(line: 730, column: 73, scope: !2483, atomGroup: 6, atomRank: 2)
!2500 = !DILocation(line: 730, column: 19, scope: !2483, atomGroup: 6, atomRank: 1)
!2501 = !DILocation(line: 731, column: 82, scope: !2483)
!2502 = !DILocation(line: 731, column: 74, scope: !2483)
!2503 = !DILocation(line: 731, column: 72, scope: !2483, atomGroup: 7, atomRank: 2)
!2504 = !DILocation(line: 731, column: 18, scope: !2483, atomGroup: 7, atomRank: 1)
!2505 = !DILocation(line: 732, column: 83, scope: !2483)
!2506 = !DILocation(line: 732, column: 75, scope: !2483)
!2507 = !DILocation(line: 732, column: 73, scope: !2483, atomGroup: 8, atomRank: 2)
!2508 = !DILocation(line: 732, column: 19, scope: !2483, atomGroup: 8, atomRank: 1)
!2509 = !DILocation(line: 733, column: 83, scope: !2483)
!2510 = !DILocation(line: 733, column: 75, scope: !2483)
!2511 = !DILocation(line: 733, column: 73, scope: !2483, atomGroup: 9, atomRank: 2)
!2512 = !DILocation(line: 733, column: 19, scope: !2483, atomGroup: 9, atomRank: 1)
!2513 = !DILocation(line: 734, column: 86, scope: !2483)
!2514 = !DILocation(line: 734, column: 78, scope: !2483)
!2515 = !DILocation(line: 734, column: 76, scope: !2483, atomGroup: 10, atomRank: 2)
!2516 = !DILocation(line: 734, column: 22, scope: !2483, atomGroup: 10, atomRank: 1)
!2517 = !DILocation(line: 735, column: 83, scope: !2483)
!2518 = !DILocation(line: 735, column: 75, scope: !2483)
!2519 = !DILocation(line: 735, column: 73, scope: !2483, atomGroup: 11, atomRank: 2)
!2520 = !DILocation(line: 735, column: 19, scope: !2483, atomGroup: 11, atomRank: 1)
!2521 = !DILocation(line: 736, column: 83, scope: !2483)
!2522 = !DILocation(line: 736, column: 75, scope: !2483)
!2523 = !DILocation(line: 736, column: 73, scope: !2483, atomGroup: 12, atomRank: 2)
!2524 = !DILocation(line: 736, column: 19, scope: !2483, atomGroup: 12, atomRank: 1)
!2525 = !DILocation(line: 737, column: 83, scope: !2483)
!2526 = !DILocation(line: 737, column: 75, scope: !2483)
!2527 = !DILocation(line: 737, column: 73, scope: !2483, atomGroup: 13, atomRank: 2)
!2528 = !DILocation(line: 737, column: 19, scope: !2483, atomGroup: 13, atomRank: 1)
!2529 = !DILocation(line: 738, column: 83, scope: !2483)
!2530 = !DILocation(line: 738, column: 75, scope: !2483)
!2531 = !DILocation(line: 738, column: 73, scope: !2483, atomGroup: 14, atomRank: 2)
!2532 = !DILocation(line: 738, column: 19, scope: !2483, atomGroup: 14, atomRank: 1)
!2533 = !DILocation(line: 739, column: 83, scope: !2483)
!2534 = !DILocation(line: 739, column: 75, scope: !2483)
!2535 = !DILocation(line: 739, column: 73, scope: !2483, atomGroup: 15, atomRank: 2)
!2536 = !DILocation(line: 739, column: 19, scope: !2483, atomGroup: 15, atomRank: 1)
!2537 = !DILocation(line: 740, column: 83, scope: !2483)
!2538 = !DILocation(line: 740, column: 75, scope: !2483)
!2539 = !DILocation(line: 740, column: 73, scope: !2483, atomGroup: 16, atomRank: 2)
!2540 = !DILocation(line: 740, column: 19, scope: !2483, atomGroup: 16, atomRank: 1)
!2541 = !DILocation(line: 741, column: 83, scope: !2483)
!2542 = !DILocation(line: 741, column: 75, scope: !2483)
!2543 = !DILocation(line: 741, column: 73, scope: !2483, atomGroup: 17, atomRank: 2)
!2544 = !DILocation(line: 741, column: 19, scope: !2483, atomGroup: 17, atomRank: 1)
!2545 = !DILocation(line: 742, column: 83, scope: !2483)
!2546 = !DILocation(line: 742, column: 75, scope: !2483)
!2547 = !DILocation(line: 742, column: 73, scope: !2483, atomGroup: 18, atomRank: 2)
!2548 = !DILocation(line: 742, column: 19, scope: !2483, atomGroup: 18, atomRank: 1)
!2549 = !DILocation(line: 743, column: 83, scope: !2483)
!2550 = !DILocation(line: 743, column: 75, scope: !2483)
!2551 = !DILocation(line: 743, column: 73, scope: !2483, atomGroup: 19, atomRank: 2)
!2552 = !DILocation(line: 743, column: 19, scope: !2483, atomGroup: 19, atomRank: 1)
!2553 = !DILocation(line: 744, column: 83, scope: !2483)
!2554 = !DILocation(line: 744, column: 75, scope: !2483)
!2555 = !DILocation(line: 744, column: 73, scope: !2483, atomGroup: 20, atomRank: 2)
!2556 = !DILocation(line: 744, column: 19, scope: !2483, atomGroup: 20, atomRank: 1)
!2557 = !DILocation(line: 745, column: 83, scope: !2483)
!2558 = !DILocation(line: 745, column: 75, scope: !2483)
!2559 = !DILocation(line: 745, column: 73, scope: !2483, atomGroup: 21, atomRank: 2)
!2560 = !DILocation(line: 745, column: 19, scope: !2483, atomGroup: 21, atomRank: 1)
!2561 = !DILocation(line: 746, column: 83, scope: !2483)
!2562 = !DILocation(line: 746, column: 75, scope: !2483)
!2563 = !DILocation(line: 746, column: 73, scope: !2483, atomGroup: 22, atomRank: 2)
!2564 = !DILocation(line: 746, column: 19, scope: !2483, atomGroup: 22, atomRank: 1)
!2565 = !DILocation(line: 747, column: 83, scope: !2483)
!2566 = !DILocation(line: 747, column: 75, scope: !2483)
!2567 = !DILocation(line: 747, column: 73, scope: !2483, atomGroup: 23, atomRank: 2)
!2568 = !DILocation(line: 747, column: 19, scope: !2483, atomGroup: 23, atomRank: 1)
!2569 = !DILocation(line: 748, column: 28, scope: !2570)
!2570 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 748, column: 9)
!2571 = !DILocation(line: 748, column: 23, scope: !2570, atomGroup: 140, atomRank: 1)
!2572 = !DILocation(line: 748, column: 9, scope: !2483, atomGroup: 141, atomRank: 1)
!2573 = !DILocation(line: 752, column: 28, scope: !2574)
!2574 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 752, column: 9)
!2575 = !DILocation(line: 752, column: 23, scope: !2574, atomGroup: 142, atomRank: 1)
!2576 = !DILocation(line: 752, column: 9, scope: !2483, atomGroup: 143, atomRank: 1)
!2577 = !DILocation(line: 749, column: 39, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2570, file: !3, line: 748, column: 43)
!2579 = !DILocation(line: 749, column: 36, scope: !2578)
!2580 = !DILocation(line: 749, column: 54, scope: !2578)
!2581 = !DILocation(line: 749, column: 35, scope: !2578, atomGroup: 27, atomRank: 2)
!2582 = !DILocation(line: 749, column: 33, scope: !2578, atomGroup: 27, atomRank: 1)
!2583 = !DILocation(line: 750, column: 39, scope: !2578)
!2584 = !DILocation(line: 750, column: 36, scope: !2578)
!2585 = !DILocation(line: 750, column: 54, scope: !2578)
!2586 = !DILocation(line: 750, column: 35, scope: !2578, atomGroup: 28, atomRank: 2)
!2587 = !DILocation(line: 750, column: 33, scope: !2578, atomGroup: 28, atomRank: 1)
!2588 = !DILocation(line: 748, column: 39, scope: !2570, atomGroup: 29, atomRank: 2)
!2589 = !DILocation(line: 748, column: 23, scope: !2570, atomGroup: 25, atomRank: 1)
!2590 = !DILocation(line: 748, column: 9, scope: !2483, atomGroup: 26, atomRank: 1)
!2591 = distinct !{!2591, !2592, !2593}
!2592 = !DILocation(line: 748, column: 9, scope: !2483)
!2593 = !DILocation(line: 751, column: 9, scope: !2483)
!2594 = !DILocation(line: 755, column: 28, scope: !2595)
!2595 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 755, column: 9)
!2596 = !DILocation(line: 755, column: 23, scope: !2595, atomGroup: 144, atomRank: 1)
!2597 = !DILocation(line: 755, column: 9, scope: !2483, atomGroup: 145, atomRank: 1)
!2598 = !DILocation(line: 753, column: 36, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2574, file: !3, line: 752, column: 43)
!2600 = !DILocation(line: 753, column: 33, scope: !2599)
!2601 = !DILocation(line: 753, column: 43, scope: !2599)
!2602 = !DILocation(line: 753, column: 32, scope: !2599, atomGroup: 34, atomRank: 2)
!2603 = !DILocation(line: 753, column: 30, scope: !2599, atomGroup: 34, atomRank: 1)
!2604 = !DILocation(line: 752, column: 39, scope: !2574, atomGroup: 35, atomRank: 2)
!2605 = !DILocation(line: 752, column: 23, scope: !2574, atomGroup: 32, atomRank: 1)
!2606 = !DILocation(line: 752, column: 9, scope: !2483, atomGroup: 33, atomRank: 1)
!2607 = distinct !{!2607, !2608, !2609}
!2608 = !DILocation(line: 752, column: 9, scope: !2483)
!2609 = !DILocation(line: 754, column: 9, scope: !2483)
!2610 = !DILocation(line: 761, column: 28, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 761, column: 9)
!2612 = !DILocation(line: 761, column: 23, scope: !2611, atomGroup: 146, atomRank: 1)
!2613 = !DILocation(line: 761, column: 9, scope: !2483, atomGroup: 147, atomRank: 1)
!2614 = !DILocation(line: 756, column: 38, scope: !2615)
!2615 = distinct !DILexicalBlock(scope: !2595, file: !3, line: 755, column: 45)
!2616 = !DILocation(line: 756, column: 35, scope: !2615)
!2617 = !DILocation(line: 756, column: 52, scope: !2615)
!2618 = !DILocation(line: 756, column: 34, scope: !2615, atomGroup: 40, atomRank: 2)
!2619 = !DILocation(line: 756, column: 32, scope: !2615, atomGroup: 40, atomRank: 1)
!2620 = !DILocation(line: 757, column: 38, scope: !2615)
!2621 = !DILocation(line: 757, column: 35, scope: !2615)
!2622 = !DILocation(line: 757, column: 52, scope: !2615)
!2623 = !DILocation(line: 757, column: 34, scope: !2615, atomGroup: 41, atomRank: 2)
!2624 = !DILocation(line: 757, column: 32, scope: !2615, atomGroup: 41, atomRank: 1)
!2625 = !DILocation(line: 758, column: 37, scope: !2615)
!2626 = !DILocation(line: 758, column: 34, scope: !2615)
!2627 = !DILocation(line: 758, column: 50, scope: !2615)
!2628 = !DILocation(line: 758, column: 33, scope: !2615, atomGroup: 42, atomRank: 2)
!2629 = !DILocation(line: 758, column: 31, scope: !2615, atomGroup: 42, atomRank: 1)
!2630 = !DILocation(line: 759, column: 37, scope: !2615)
!2631 = !DILocation(line: 759, column: 34, scope: !2615)
!2632 = !DILocation(line: 759, column: 50, scope: !2615)
!2633 = !DILocation(line: 759, column: 33, scope: !2615, atomGroup: 43, atomRank: 2)
!2634 = !DILocation(line: 759, column: 31, scope: !2615, atomGroup: 43, atomRank: 1)
!2635 = !DILocation(line: 755, column: 41, scope: !2595, atomGroup: 44, atomRank: 2)
!2636 = !DILocation(line: 755, column: 23, scope: !2595, atomGroup: 38, atomRank: 1)
!2637 = !DILocation(line: 755, column: 9, scope: !2483, atomGroup: 39, atomRank: 1)
!2638 = distinct !{!2638, !2639, !2640}
!2639 = !DILocation(line: 755, column: 9, scope: !2483)
!2640 = !DILocation(line: 760, column: 9, scope: !2483)
!2641 = !DILocation(line: 765, column: 28, scope: !2642)
!2642 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 765, column: 9)
!2643 = !DILocation(line: 765, column: 23, scope: !2642, atomGroup: 148, atomRank: 1)
!2644 = !DILocation(line: 765, column: 9, scope: !2483, atomGroup: 149, atomRank: 1)
!2645 = !DILocation(line: 762, column: 34, scope: !2646)
!2646 = distinct !DILexicalBlock(scope: !2611, file: !3, line: 761, column: 45)
!2647 = !DILocation(line: 762, column: 31, scope: !2646)
!2648 = !DILocation(line: 762, column: 44, scope: !2646)
!2649 = !DILocation(line: 762, column: 30, scope: !2646, atomGroup: 49, atomRank: 2)
!2650 = !DILocation(line: 762, column: 28, scope: !2646, atomGroup: 49, atomRank: 1)
!2651 = !DILocation(line: 763, column: 34, scope: !2646)
!2652 = !DILocation(line: 763, column: 31, scope: !2646)
!2653 = !DILocation(line: 763, column: 44, scope: !2646)
!2654 = !DILocation(line: 763, column: 30, scope: !2646, atomGroup: 50, atomRank: 2)
!2655 = !DILocation(line: 763, column: 28, scope: !2646, atomGroup: 50, atomRank: 1)
!2656 = !DILocation(line: 761, column: 41, scope: !2611, atomGroup: 51, atomRank: 2)
!2657 = !DILocation(line: 761, column: 23, scope: !2611, atomGroup: 47, atomRank: 1)
!2658 = !DILocation(line: 761, column: 9, scope: !2483, atomGroup: 48, atomRank: 1)
!2659 = distinct !{!2659, !2660, !2661}
!2660 = !DILocation(line: 761, column: 9, scope: !2483)
!2661 = !DILocation(line: 764, column: 9, scope: !2483)
!2662 = !DILocation(line: 771, column: 28, scope: !2663)
!2663 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 771, column: 9)
!2664 = !DILocation(line: 771, column: 23, scope: !2663, atomGroup: 150, atomRank: 1)
!2665 = !DILocation(line: 771, column: 9, scope: !2483, atomGroup: 151, atomRank: 1)
!2666 = !DILocation(line: 766, column: 38, scope: !2667)
!2667 = distinct !DILexicalBlock(scope: !2642, file: !3, line: 765, column: 45)
!2668 = !DILocation(line: 766, column: 35, scope: !2667)
!2669 = !DILocation(line: 766, column: 52, scope: !2667)
!2670 = !DILocation(line: 766, column: 34, scope: !2667, atomGroup: 56, atomRank: 2)
!2671 = !DILocation(line: 766, column: 32, scope: !2667, atomGroup: 56, atomRank: 1)
!2672 = !DILocation(line: 767, column: 38, scope: !2667)
!2673 = !DILocation(line: 767, column: 35, scope: !2667)
!2674 = !DILocation(line: 767, column: 52, scope: !2667)
!2675 = !DILocation(line: 767, column: 34, scope: !2667, atomGroup: 57, atomRank: 2)
!2676 = !DILocation(line: 767, column: 32, scope: !2667, atomGroup: 57, atomRank: 1)
!2677 = !DILocation(line: 768, column: 41, scope: !2667)
!2678 = !DILocation(line: 768, column: 38, scope: !2667)
!2679 = !DILocation(line: 768, column: 58, scope: !2667)
!2680 = !DILocation(line: 768, column: 37, scope: !2667, atomGroup: 58, atomRank: 2)
!2681 = !DILocation(line: 768, column: 35, scope: !2667, atomGroup: 58, atomRank: 1)
!2682 = !DILocation(line: 769, column: 41, scope: !2667)
!2683 = !DILocation(line: 769, column: 38, scope: !2667)
!2684 = !DILocation(line: 769, column: 58, scope: !2667)
!2685 = !DILocation(line: 769, column: 37, scope: !2667, atomGroup: 59, atomRank: 2)
!2686 = !DILocation(line: 769, column: 35, scope: !2667, atomGroup: 59, atomRank: 1)
!2687 = !DILocation(line: 765, column: 41, scope: !2642, atomGroup: 60, atomRank: 2)
!2688 = !DILocation(line: 765, column: 23, scope: !2642, atomGroup: 54, atomRank: 1)
!2689 = !DILocation(line: 765, column: 9, scope: !2483, atomGroup: 55, atomRank: 1)
!2690 = distinct !{!2690, !2691, !2692}
!2691 = !DILocation(line: 765, column: 9, scope: !2483)
!2692 = !DILocation(line: 770, column: 9, scope: !2483)
!2693 = !DILocation(line: 777, column: 28, scope: !2694)
!2694 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 777, column: 9)
!2695 = !DILocation(line: 777, column: 23, scope: !2694, atomGroup: 152, atomRank: 1)
!2696 = !DILocation(line: 777, column: 9, scope: !2483, atomGroup: 153, atomRank: 1)
!2697 = !DILocation(line: 772, column: 41, scope: !2698)
!2698 = distinct !DILexicalBlock(scope: !2663, file: !3, line: 771, column: 43)
!2699 = !DILocation(line: 772, column: 38, scope: !2698)
!2700 = !DILocation(line: 772, column: 58, scope: !2698)
!2701 = !DILocation(line: 772, column: 37, scope: !2698, atomGroup: 65, atomRank: 2)
!2702 = !DILocation(line: 772, column: 35, scope: !2698, atomGroup: 65, atomRank: 1)
!2703 = !DILocation(line: 773, column: 41, scope: !2698)
!2704 = !DILocation(line: 773, column: 38, scope: !2698)
!2705 = !DILocation(line: 773, column: 58, scope: !2698)
!2706 = !DILocation(line: 773, column: 37, scope: !2698, atomGroup: 66, atomRank: 2)
!2707 = !DILocation(line: 773, column: 35, scope: !2698, atomGroup: 66, atomRank: 1)
!2708 = !DILocation(line: 774, column: 44, scope: !2698)
!2709 = !DILocation(line: 774, column: 41, scope: !2698)
!2710 = !DILocation(line: 774, column: 64, scope: !2698)
!2711 = !DILocation(line: 774, column: 40, scope: !2698, atomGroup: 67, atomRank: 2)
!2712 = !DILocation(line: 774, column: 38, scope: !2698, atomGroup: 67, atomRank: 1)
!2713 = !DILocation(line: 775, column: 44, scope: !2698)
!2714 = !DILocation(line: 775, column: 41, scope: !2698)
!2715 = !DILocation(line: 775, column: 64, scope: !2698)
!2716 = !DILocation(line: 775, column: 40, scope: !2698, atomGroup: 68, atomRank: 2)
!2717 = !DILocation(line: 775, column: 38, scope: !2698, atomGroup: 68, atomRank: 1)
!2718 = !DILocation(line: 771, column: 39, scope: !2663, atomGroup: 69, atomRank: 2)
!2719 = !DILocation(line: 771, column: 23, scope: !2663, atomGroup: 63, atomRank: 1)
!2720 = !DILocation(line: 771, column: 9, scope: !2483, atomGroup: 64, atomRank: 1)
!2721 = distinct !{!2721, !2722, !2723}
!2722 = !DILocation(line: 771, column: 9, scope: !2483)
!2723 = !DILocation(line: 776, column: 9, scope: !2483)
!2724 = !DILocation(line: 783, column: 28, scope: !2725)
!2725 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 783, column: 9)
!2726 = !DILocation(line: 783, column: 23, scope: !2725, atomGroup: 154, atomRank: 1)
!2727 = !DILocation(line: 783, column: 9, scope: !2483, atomGroup: 155, atomRank: 1)
!2728 = !DILocation(line: 778, column: 38, scope: !2729)
!2729 = distinct !DILexicalBlock(scope: !2694, file: !3, line: 777, column: 45)
!2730 = !DILocation(line: 778, column: 35, scope: !2729)
!2731 = !DILocation(line: 778, column: 52, scope: !2729)
!2732 = !DILocation(line: 778, column: 34, scope: !2729, atomGroup: 74, atomRank: 2)
!2733 = !DILocation(line: 778, column: 32, scope: !2729, atomGroup: 74, atomRank: 1)
!2734 = !DILocation(line: 779, column: 38, scope: !2729)
!2735 = !DILocation(line: 779, column: 35, scope: !2729)
!2736 = !DILocation(line: 779, column: 52, scope: !2729)
!2737 = !DILocation(line: 779, column: 34, scope: !2729, atomGroup: 75, atomRank: 2)
!2738 = !DILocation(line: 779, column: 32, scope: !2729, atomGroup: 75, atomRank: 1)
!2739 = !DILocation(line: 780, column: 41, scope: !2729)
!2740 = !DILocation(line: 780, column: 38, scope: !2729)
!2741 = !DILocation(line: 780, column: 58, scope: !2729)
!2742 = !DILocation(line: 780, column: 37, scope: !2729, atomGroup: 76, atomRank: 2)
!2743 = !DILocation(line: 780, column: 35, scope: !2729, atomGroup: 76, atomRank: 1)
!2744 = !DILocation(line: 781, column: 41, scope: !2729)
!2745 = !DILocation(line: 781, column: 38, scope: !2729)
!2746 = !DILocation(line: 781, column: 58, scope: !2729)
!2747 = !DILocation(line: 781, column: 37, scope: !2729, atomGroup: 77, atomRank: 2)
!2748 = !DILocation(line: 781, column: 35, scope: !2729, atomGroup: 77, atomRank: 1)
!2749 = !DILocation(line: 777, column: 41, scope: !2694, atomGroup: 78, atomRank: 2)
!2750 = !DILocation(line: 777, column: 23, scope: !2694, atomGroup: 72, atomRank: 1)
!2751 = !DILocation(line: 777, column: 9, scope: !2483, atomGroup: 73, atomRank: 1)
!2752 = distinct !{!2752, !2753, !2754}
!2753 = !DILocation(line: 777, column: 9, scope: !2483)
!2754 = !DILocation(line: 782, column: 9, scope: !2483)
!2755 = !DILocation(line: 787, column: 28, scope: !2756)
!2756 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 787, column: 9)
!2757 = !DILocation(line: 787, column: 23, scope: !2756, atomGroup: 156, atomRank: 1)
!2758 = !DILocation(line: 787, column: 9, scope: !2483, atomGroup: 157, atomRank: 1)
!2759 = !DILocation(line: 784, column: 34, scope: !2760)
!2760 = distinct !DILexicalBlock(scope: !2725, file: !3, line: 783, column: 42)
!2761 = !DILocation(line: 784, column: 31, scope: !2760)
!2762 = !DILocation(line: 784, column: 44, scope: !2760)
!2763 = !DILocation(line: 784, column: 30, scope: !2760, atomGroup: 83, atomRank: 2)
!2764 = !DILocation(line: 784, column: 28, scope: !2760, atomGroup: 83, atomRank: 1)
!2765 = !DILocation(line: 785, column: 34, scope: !2760)
!2766 = !DILocation(line: 785, column: 31, scope: !2760)
!2767 = !DILocation(line: 785, column: 44, scope: !2760)
!2768 = !DILocation(line: 785, column: 30, scope: !2760, atomGroup: 84, atomRank: 2)
!2769 = !DILocation(line: 785, column: 28, scope: !2760, atomGroup: 84, atomRank: 1)
!2770 = !DILocation(line: 783, column: 38, scope: !2725, atomGroup: 85, atomRank: 2)
!2771 = !DILocation(line: 783, column: 23, scope: !2725, atomGroup: 81, atomRank: 1)
!2772 = !DILocation(line: 783, column: 9, scope: !2483, atomGroup: 82, atomRank: 1)
!2773 = distinct !{!2773, !2774, !2775}
!2774 = !DILocation(line: 783, column: 9, scope: !2483)
!2775 = !DILocation(line: 786, column: 9, scope: !2483)
!2776 = !DILocation(line: 788, column: 38, scope: !2777)
!2777 = distinct !DILexicalBlock(scope: !2756, file: !3, line: 787, column: 42)
!2778 = !DILocation(line: 788, column: 35, scope: !2777)
!2779 = !DILocation(line: 788, column: 52, scope: !2777)
!2780 = !DILocation(line: 788, column: 34, scope: !2777, atomGroup: 90, atomRank: 2)
!2781 = !DILocation(line: 788, column: 32, scope: !2777, atomGroup: 90, atomRank: 1)
!2782 = !DILocation(line: 789, column: 38, scope: !2777)
!2783 = !DILocation(line: 789, column: 35, scope: !2777)
!2784 = !DILocation(line: 789, column: 52, scope: !2777)
!2785 = !DILocation(line: 789, column: 34, scope: !2777, atomGroup: 91, atomRank: 2)
!2786 = !DILocation(line: 789, column: 32, scope: !2777, atomGroup: 91, atomRank: 1)
!2787 = !DILocation(line: 787, column: 38, scope: !2756, atomGroup: 92, atomRank: 2)
!2788 = !DILocation(line: 787, column: 23, scope: !2756, atomGroup: 88, atomRank: 1)
!2789 = !DILocation(line: 787, column: 9, scope: !2483, atomGroup: 89, atomRank: 1)
!2790 = distinct !{!2790, !2791, !2792}
!2791 = !DILocation(line: 787, column: 9, scope: !2483)
!2792 = !DILocation(line: 790, column: 9, scope: !2483)
!2793 = !DILocation(line: 792, column: 1, scope: !2468, atomGroup: 94, atomRank: 1)
!2794 = distinct !DISubprogram(name: "BtlStage_BindFile", scope: !3, file: !3, line: 795, type: !2795, scopeLine: 795, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2797, keyInstructions: true)
!2795 = !DISubroutineType(types: !2796)
!2796 = !{null, !2471}
!2797 = !{!2798, !2799, !2800, !2801, !2802}
!2798 = !DILocalVariable(name: "stage", arg: 1, scope: !2794, file: !3, line: 795, type: !2471)
!2799 = !DILocalVariable(name: "res", scope: !2794, file: !3, line: 796, type: !121)
!2800 = !DILocalVariable(name: "file", scope: !2794, file: !3, line: 797, type: !165)
!2801 = !DILocalVariable(name: "data", scope: !2794, file: !3, line: 798, type: !177)
!2802 = !DILocalVariable(name: "ofs", scope: !2794, file: !3, line: 799, type: !79)
!2803 = !DILocation(line: 0, scope: !2794)
!2804 = !DILocation(line: 801, column: 16, scope: !2805)
!2805 = distinct !DILexicalBlock(scope: !2794, file: !3, line: 801, column: 9)
!2806 = !DILocation(line: 801, column: 21, scope: !2805, atomGroup: 2, atomRank: 2)
!2807 = !DILocation(line: 801, column: 21, scope: !2805, atomGroup: 2, atomRank: 1)
!2808 = !DILocation(line: 796, column: 68, scope: !2794)
!2809 = !DILocation(line: 802, column: 21, scope: !2810)
!2810 = distinct !DILexicalBlock(scope: !2805, file: !3, line: 801, column: 27)
!2811 = !DILocation(line: 802, column: 21, scope: !2810, atomGroup: 3, atomRank: 2)
!2812 = !DILocation(line: 803, column: 24, scope: !2810, atomGroup: 4, atomRank: 1)
!2813 = !DILocation(line: 804, column: 18, scope: !2814, atomGroup: 5, atomRank: 2)
!2814 = distinct !DILexicalBlock(scope: !2810, file: !3, line: 804, column: 13)
!2815 = !DILocation(line: 804, column: 18, scope: !2814, atomGroup: 5, atomRank: 1)
!2816 = !DILocation(line: 807, column: 45, scope: !2810)
!2817 = !DILocation(line: 807, column: 57, scope: !2810)
!2818 = !DILocation(line: 807, column: 43, scope: !2810, atomGroup: 7, atomRank: 2)
!2819 = !DILocation(line: 808, column: 15, scope: !2810)
!2820 = !DILocation(line: 809, column: 13, scope: !2821)
!2821 = distinct !DILexicalBlock(scope: !2810, file: !3, line: 809, column: 13)
!2822 = !DILocation(line: 809, column: 24, scope: !2821, atomGroup: 9, atomRank: 2)
!2823 = !DILocation(line: 809, column: 24, scope: !2821, atomGroup: 9, atomRank: 1)
!2824 = !DILocation(line: 808, column: 30, scope: !2810, atomGroup: 8, atomRank: 2)
!2825 = !DILocation(line: 810, column: 84, scope: !2826, atomGroup: 10, atomRank: 2)
!2826 = distinct !DILexicalBlock(scope: !2821, file: !3, line: 809, column: 39)
!2827 = !DILocation(line: 810, column: 28, scope: !2826, atomGroup: 10, atomRank: 1)
!2828 = !DILocation(line: 811, column: 9, scope: !2826)
!2829 = !DILocation(line: 812, column: 34, scope: !2810)
!2830 = !DILocation(line: 812, column: 9, scope: !2810)
!2831 = !DILocation(line: 813, column: 9, scope: !2810)
!2832 = !DILocation(line: 616, column: 62, scope: !2230, inlinedAt: !2833)
!2833 = distinct !DILocation(line: 814, column: 9, scope: !2810)
!2834 = !DILocation(line: 616, column: 82, scope: !2230, inlinedAt: !2833)
!2835 = !DILocation(line: 616, column: 82, scope: !2230, inlinedAt: !2833, atomGroup: 1, atomRank: 2)
!2836 = !DILocation(line: 0, scope: !2230, inlinedAt: !2833)
!2837 = !DILocation(line: 618, column: 57, scope: !2230, inlinedAt: !2833)
!2838 = !DILocation(line: 618, column: 97, scope: !2230, inlinedAt: !2833)
!2839 = !DILocation(line: 618, column: 55, scope: !2230, inlinedAt: !2833, atomGroup: 2, atomRank: 2)
!2840 = !DILocation(line: 618, column: 15, scope: !2230, inlinedAt: !2833, atomGroup: 2, atomRank: 1)
!2841 = !DILocation(line: 619, column: 27, scope: !2230, inlinedAt: !2833)
!2842 = !DILocation(line: 619, column: 5, scope: !2230, inlinedAt: !2833)
!2843 = !DILocation(line: 815, column: 5, scope: !2810)
!2844 = !DILocation(line: 816, column: 1, scope: !2794, atomGroup: 11, atomRank: 1)
!2845 = distinct !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !3, file: !3, line: 820, type: !2846, scopeLine: 820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2848, keyInstructions: true)
!2846 = !DISubroutineType(types: !2847)
!2847 = !{!6, !594}
!2848 = !{!2849, !2850, !2853}
!2849 = !DILocalVariable(name: "level", arg: 1, scope: !2845, file: !3, line: 820, type: !594)
!2850 = !DILocalVariable(name: "d", scope: !2851, file: !3, line: 822, type: !190)
!2851 = distinct !DILexicalBlock(scope: !2852, file: !3, line: 821, column: 29)
!2852 = distinct !DILexicalBlock(scope: !2845, file: !3, line: 821, column: 9)
!2853 = !DILocalVariable(name: "env", scope: !2851, file: !3, line: 823, type: !214)
!2854 = !DILocation(line: 0, scope: !2845)
!2855 = !DILocation(line: 821, column: 9, scope: !2852)
!2856 = !DILocation(line: 821, column: 9, scope: !2852, atomGroup: 1, atomRank: 2)
!2857 = !DILocation(line: 821, column: 9, scope: !2852, atomGroup: 1, atomRank: 1)
!2858 = !DILocation(line: 822, column: 39, scope: !2851)
!2859 = !DILocation(line: 822, column: 50, scope: !2851)
!2860 = !DILocation(line: 822, column: 50, scope: !2851, atomGroup: 2, atomRank: 2)
!2861 = !DILocation(line: 0, scope: !2851)
!2862 = !DILocation(line: 825, column: 15, scope: !2863, atomGroup: 3, atomRank: 2)
!2863 = distinct !DILexicalBlock(scope: !2851, file: !3, line: 825, column: 13)
!2864 = !DILocation(line: 825, column: 15, scope: !2863, atomGroup: 3, atomRank: 1)
!2865 = !DILocation(line: 829, column: 18, scope: !2851)
!2866 = !DILocation(line: 829, column: 18, scope: !2851, atomGroup: 6, atomRank: 2)
!2867 = !DILocation(line: 830, column: 18, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2851, file: !3, line: 830, column: 13)
!2869 = !DILocation(line: 830, column: 24, scope: !2868)
!2870 = !DILocation(line: 830, column: 24, scope: !2868, atomGroup: 7, atomRank: 2)
!2871 = !DILocation(line: 830, column: 24, scope: !2868, atomGroup: 7, atomRank: 1)
!2872 = !DILocation(line: 831, column: 26, scope: !2873, atomGroup: 8, atomRank: 1)
!2873 = distinct !DILexicalBlock(scope: !2868, file: !3, line: 830, column: 29)
!2874 = !DILocation(line: 832, column: 31, scope: !2873)
!2875 = !DILocation(line: 832, column: 31, scope: !2873, atomGroup: 9, atomRank: 2)
!2876 = !DILocation(line: 833, column: 9, scope: !2873)
!2877 = !DILocation(line: 834, column: 26, scope: !2878, atomGroup: 10, atomRank: 1)
!2878 = distinct !DILexicalBlock(scope: !2868, file: !3, line: 833, column: 16)
!2879 = !DILocation(line: 0, scope: !2868)
!2880 = !DILocation(line: 840, column: 1, scope: !2845, atomGroup: 14, atomRank: 1)
!2881 = !DISubprogram(name: "BtlStage_IsReady", scope: !26, file: !26, line: 279, type: !641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2882 = distinct !DISubprogram(name: "BtlStage_ProbeGround", scope: !3, file: !3, line: 844, type: !2883, scopeLine: 844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2886, keyInstructions: true)
!2883 = !DISubroutineType(types: !2884)
!2884 = !{!6, !6, !9, !2885}
!2885 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !309, size: 64)
!2886 = !{!2887, !2888, !2889, !2890, !2897, !2905, !2907}
!2887 = !DILocalVariable(name: "zone", arg: 1, scope: !2882, file: !3, line: 844, type: !6)
!2888 = !DILocalVariable(name: "pos", arg: 2, scope: !2882, file: !3, line: 844, type: !9)
!2889 = !DILocalVariable(name: "out", arg: 3, scope: !2882, file: !3, line: 844, type: !2885)
!2890 = !DILocalVariable(name: "box", scope: !2882, file: !3, line: 845, type: !2891)
!2891 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgBox", file: !26, line: 244, baseType: !2892)
!2892 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgBox", file: !26, line: 241, size: 192, elements: !2893)
!2893 = !{!2894, !2896}
!2894 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !2892, file: !26, line: 242, baseType: !2895, size: 96)
!2895 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !1193)
!2896 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !2892, file: !26, line: 243, baseType: !2895, size: 96, offset: 96)
!2897 = !DILocalVariable(name: "ext", scope: !2882, file: !3, line: 846, type: !2898)
!2898 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgVec16", file: !26, line: 238, baseType: !2899)
!2899 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgVec16", file: !26, line: 236, size: 128, align: 128, elements: !2900)
!2900 = !{!2901, !2902, !2903, !2904}
!2901 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2899, file: !26, line: 237, baseType: !22, size: 32)
!2902 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2899, file: !26, line: 237, baseType: !22, size: 32, offset: 32)
!2903 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2899, file: !26, line: 237, baseType: !22, size: 32, offset: 64)
!2904 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2899, file: !26, line: 237, baseType: !22, size: 32, offset: 96)
!2905 = !DILocalVariable(name: "e", scope: !2882, file: !3, line: 847, type: !2906)
!2906 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2898, size: 32)
!2907 = !DILocalVariable(name: "r", scope: !2882, file: !3, line: 848, type: !6)
!2908 = distinct !DIAssignID()
!2909 = !DILocation(line: 0, scope: !2882)
!2910 = distinct !DIAssignID()
!2911 = !DILocation(line: 845, column: 5, scope: !2882)
!2912 = !DILocation(line: 846, column: 5, scope: !2882)
!2913 = !DILocation(line: 846, column: 14, scope: !2882, atomGroup: 1, atomRank: 1)
!2914 = distinct !DIAssignID()
!2915 = !DILocation(line: 850, column: 10, scope: !2916)
!2916 = distinct !DILexicalBlock(scope: !2882, file: !3, line: 850, column: 9)
!2917 = !DILocation(line: 850, column: 10, scope: !2916, atomGroup: 3, atomRank: 2)
!2918 = !DILocation(line: 850, column: 9, scope: !2916, atomGroup: 3, atomRank: 1)
!2919 = !DILocation(line: 853, column: 5, scope: !2882)
!2920 = !DILocation(line: 854, column: 9, scope: !2882, atomGroup: 5, atomRank: 2)
!2921 = !DILocation(line: 855, column: 19, scope: !2882, atomGroup: 6, atomRank: 2)
!2922 = !DILocation(line: 855, column: 12, scope: !2882, atomGroup: 6, atomRank: 1)
!2923 = !DILocation(line: 856, column: 19, scope: !2882)
!2924 = !DILocation(line: 856, column: 19, scope: !2882, atomGroup: 7, atomRank: 2)
!2925 = !DILocation(line: 856, column: 10, scope: !2882)
!2926 = !DILocation(line: 856, column: 12, scope: !2882, atomGroup: 7, atomRank: 1)
!2927 = !DILocation(line: 857, column: 19, scope: !2882)
!2928 = !DILocation(line: 857, column: 19, scope: !2882, atomGroup: 8, atomRank: 2)
!2929 = !DILocation(line: 857, column: 10, scope: !2882)
!2930 = !DILocation(line: 857, column: 12, scope: !2882, atomGroup: 8, atomRank: 1)
!2931 = !DILocation(line: 858, column: 5, scope: !2882)
!2932 = !DILocation(line: 859, column: 35, scope: !2882)
!2933 = !DILocation(line: 859, column: 5, scope: !2882)
!2934 = !DILocation(line: 860, column: 5, scope: !2882, atomGroup: 9, atomRank: 1)
!2935 = !DILocation(line: 861, column: 1, scope: !2882)
!2936 = !DILocation(line: 861, column: 1, scope: !2882, atomGroup: 10, atomRank: 1)
!2937 = !DISubprogram(name: "BtlStage_FindZoneNear", scope: !26, file: !26, line: 295, type: !2938, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2938 = !DISubroutineType(types: !2939)
!2939 = !{!6, !6, !9}
!2940 = !DISubprogram(name: "ColBox_SetCenterHalf", scope: !3, file: !3, line: 56, type: !2941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2941 = !DISubroutineType(types: !2942)
!2942 = !{null, !2943, !9, !2944}
!2943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2891, size: 64)
!2944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2898, size: 64)
!2945 = !DISubprogram(name: "StgGround_Probe", scope: !3, file: !3, line: 61, type: !2946, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2946 = !DISubroutineType(types: !2947)
!2947 = !{null, !6, !2943, !2885, !22}
!2948 = distinct !DISubprogram(name: "BtlStage_GetStartPlace", scope: !3, file: !3, line: 1014, type: !2949, scopeLine: 1014, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !2951, keyInstructions: true)
!2949 = !DISubroutineType(types: !2950)
!2950 = !{!6, !6, !9, !9, !6}
!2951 = !{!2952, !2953, !2954, !2955, !2956, !2957, !2958, !2959, !2960, !2961}
!2952 = !DILocalVariable(name: "side", arg: 1, scope: !2948, file: !3, line: 1014, type: !6)
!2953 = !DILocalVariable(name: "pos", arg: 2, scope: !2948, file: !3, line: 1014, type: !9)
!2954 = !DILocalVariable(name: "rot", arg: 3, scope: !2948, file: !3, line: 1014, type: !9)
!2955 = !DILocalVariable(name: "alt", arg: 4, scope: !2948, file: !3, line: 1014, type: !6)
!2956 = !DILocalVariable(name: "hit", scope: !2948, file: !3, line: 1015, type: !309)
!2957 = !DILocalVariable(name: "zone", scope: !2948, file: !3, line: 1016, type: !6)
!2958 = !DILocalVariable(name: "d", scope: !2948, file: !3, line: 1017, type: !190)
!2959 = !DILocalVariable(name: "starts", scope: !2948, file: !3, line: 1018, type: !242)
!2960 = !DILocalVariable(name: "p", scope: !2948, file: !3, line: 1019, type: !242)
!2961 = !DILocalVariable(name: "yaw", scope: !2948, file: !3, line: 1020, type: !22)
!2962 = distinct !DIAssignID()
!2963 = !DILocation(line: 0, scope: !2, inlinedAt: !2964)
!2964 = distinct !DILocation(line: 1025, column: 16, scope: !2965)
!2965 = distinct !DILexicalBlock(scope: !2966, file: !3, line: 1024, column: 32)
!2966 = distinct !DILexicalBlock(scope: !2948, file: !3, line: 1024, column: 9)
!2967 = distinct !DIAssignID()
!2968 = distinct !DIAssignID()
!2969 = !DILocation(line: 0, scope: !2948)
!2970 = !DILocation(line: 1015, column: 5, scope: !2948)
!2971 = !DILocation(line: 1022, column: 5, scope: !2948)
!2972 = !DILocation(line: 1024, column: 14, scope: !2966, atomGroup: 1, atomRank: 2)
!2973 = !DILocation(line: 1024, column: 19, scope: !2966, atomGroup: 1, atomRank: 1)
!2974 = !DILocation(line: 913, column: 57, scope: !2, inlinedAt: !2964)
!2975 = !DILocation(line: 913, column: 57, scope: !2, inlinedAt: !2964, atomGroup: 1, atomRank: 2)
!2976 = !DILocation(line: 914, column: 5, scope: !2, inlinedAt: !2964)
!2977 = !DILocation(line: 915, column: 5, scope: !2, inlinedAt: !2964)
!2978 = !DILocation(line: 916, column: 16, scope: !2, inlinedAt: !2964, atomGroup: 2, atomRank: 2)
!2979 = !DILocation(line: 917, column: 14, scope: !2, inlinedAt: !2964)
!2980 = !DILocation(line: 917, column: 28, scope: !2, inlinedAt: !2964)
!2981 = !DILocation(line: 917, column: 46, scope: !2, inlinedAt: !2964)
!2982 = !DILocation(line: 917, column: 30, scope: !2, inlinedAt: !2964, atomGroup: 5, atomRank: 2)
!2983 = !DILocation(line: 917, column: 68, scope: !2, inlinedAt: !2964)
!2984 = !DILocation(line: 917, column: 86, scope: !2, inlinedAt: !2964)
!2985 = !DILocation(line: 917, column: 70, scope: !2, inlinedAt: !2964, atomGroup: 6, atomRank: 2)
!2986 = !DILocation(line: 918, column: 30, scope: !2, inlinedAt: !2964)
!2987 = !DILocation(line: 918, column: 40, scope: !2, inlinedAt: !2964)
!2988 = !DILocation(line: 918, column: 35, scope: !2, inlinedAt: !2964)
!2989 = !DILocation(line: 918, column: 16, scope: !2, inlinedAt: !2964, atomGroup: 7, atomRank: 2)
!2990 = !DILocation(line: 922, column: 19, scope: !2991, inlinedAt: !2964, atomGroup: 159, atomRank: 1)
!2991 = distinct !DILexicalBlock(scope: !2, file: !3, line: 922, column: 5)
!2992 = !DILocation(line: 922, column: 5, scope: !2, inlinedAt: !2964, atomGroup: 160, atomRank: 1)
!2993 = !DILocation(line: 925, column: 21, scope: !2994, inlinedAt: !2964)
!2994 = distinct !DILexicalBlock(scope: !2, file: !3, line: 925, column: 5)
!2995 = !DILocation(line: 925, column: 19, scope: !2994, inlinedAt: !2964, atomGroup: 161, atomRank: 1)
!2996 = !DILocation(line: 925, column: 5, scope: !2, inlinedAt: !2964, atomGroup: 162, atomRank: 1)
!2997 = !DILocation(line: 923, scope: !2998, inlinedAt: !2964)
!2998 = distinct !DILexicalBlock(scope: !2991, file: !3, line: 922, column: 32)
!2999 = !DILocation(line: 923, column: 17, scope: !2998, inlinedAt: !2964, atomGroup: 13, atomRank: 1)
!3000 = !DILocation(line: 923, column: 14, scope: !2998, inlinedAt: !2964, atomGroup: 12, atomRank: 2)
!3001 = !DILocation(line: 922, column: 28, scope: !2991, inlinedAt: !2964, atomGroup: 14, atomRank: 2)
!3002 = !DILocation(line: 922, column: 19, scope: !2991, inlinedAt: !2964, atomGroup: 10, atomRank: 1)
!3003 = !DILocation(line: 922, column: 5, scope: !2, inlinedAt: !2964, atomGroup: 11, atomRank: 1)
!3004 = distinct !{!3004, !3005, !3006}
!3005 = !DILocation(line: 922, column: 5, scope: !2, inlinedAt: !2964)
!3006 = !DILocation(line: 924, column: 5, scope: !2, inlinedAt: !2964)
!3007 = !DILocation(line: 926, column: 19, scope: !3008, inlinedAt: !2964)
!3008 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 925, column: 46)
!3009 = !DILocation(line: 926, column: 32, scope: !3008, inlinedAt: !2964)
!3010 = !DILocation(line: 926, column: 16, scope: !3008, inlinedAt: !2964, atomGroup: 19, atomRank: 2)
!3011 = !DILocation(line: 925, column: 42, scope: !2994, inlinedAt: !2964, atomGroup: 20, atomRank: 2)
!3012 = !DILocation(line: 925, column: 19, scope: !2994, inlinedAt: !2964, atomGroup: 17, atomRank: 1)
!3013 = !DILocation(line: 925, column: 5, scope: !2, inlinedAt: !2964, atomGroup: 18, atomRank: 1)
!3014 = distinct !{!3014, !3015, !3016}
!3015 = !DILocation(line: 925, column: 5, scope: !2, inlinedAt: !2964)
!3016 = !DILocation(line: 927, column: 5, scope: !2, inlinedAt: !2964)
!3017 = !DILocation(line: 947, column: 10, scope: !2, inlinedAt: !2964)
!3018 = !DILocation(line: 928, column: 14, scope: !3019, inlinedAt: !2964, atomGroup: 22, atomRank: 2)
!3019 = distinct !DILexicalBlock(scope: !2, file: !3, line: 928, column: 9)
!3020 = !DILocation(line: 928, column: 14, scope: !3019, inlinedAt: !2964, atomGroup: 22, atomRank: 1)
!3021 = !DILocation(line: 931, column: 13, scope: !2, inlinedAt: !2964, atomGroup: 24, atomRank: 2)
!3022 = !DILocation(line: 932, column: 13, scope: !2, inlinedAt: !2964, atomGroup: 25, atomRank: 2)
!3023 = !DILocation(line: 933, column: 25, scope: !2, inlinedAt: !2964)
!3024 = !DILocation(line: 933, column: 43, scope: !2, inlinedAt: !2964)
!3025 = !DILocation(line: 933, column: 27, scope: !2, inlinedAt: !2964)
!3026 = !DILocation(line: 933, column: 46, scope: !2, inlinedAt: !2964, atomGroup: 26, atomRank: 2)
!3027 = !DILocation(line: 934, column: 25, scope: !2, inlinedAt: !2964)
!3028 = !DILocation(line: 934, column: 43, scope: !2, inlinedAt: !2964)
!3029 = !DILocation(line: 934, column: 27, scope: !2, inlinedAt: !2964)
!3030 = !DILocation(line: 934, column: 46, scope: !2, inlinedAt: !2964, atomGroup: 27, atomRank: 2)
!3031 = !DILocation(line: 935, column: 26, scope: !2, inlinedAt: !2964, atomGroup: 29, atomRank: 2)
!3032 = !DILocation(line: 935, column: 21, scope: !2, inlinedAt: !2964, atomGroup: 29, atomRank: 1)
!3033 = !DILocation(line: 935, column: 14, scope: !2, inlinedAt: !2964)
!3034 = !DILocation(line: 935, column: 46, scope: !2, inlinedAt: !2964, atomGroup: 28, atomRank: 2)
!3035 = !DILocation(line: 935, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 28, atomRank: 1)
!3036 = distinct !DIAssignID()
!3037 = !DILocation(line: 936, column: 46, scope: !2, inlinedAt: !2964)
!3038 = !DILocation(line: 936, column: 46, scope: !2, inlinedAt: !2964, atomGroup: 30, atomRank: 2)
!3039 = !DILocation(line: 936, column: 10, scope: !2, inlinedAt: !2964)
!3040 = !DILocation(line: 936, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 30, atomRank: 1)
!3041 = distinct !DIAssignID()
!3042 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3051, atomGroup: 1, atomRank: 2)
!3043 = distinct !DISubprogram(name: "IslandStartRayY", scope: !3, file: !3, line: 889, type: !3044, scopeLine: 889, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3046, keyInstructions: true)
!3044 = !DISubroutineType(types: !3045)
!3045 = !{!22}
!3046 = !{!3047, !3048}
!3047 = !DILocalVariable(name: "island", scope: !3043, file: !3, line: 891, type: !8)
!3048 = !DILocalVariable(name: "y", scope: !3049, file: !3, line: 893, type: !22)
!3049 = distinct !DILexicalBlock(scope: !3050, file: !3, line: 892, column: 53)
!3050 = distinct !DILexicalBlock(scope: !3043, file: !3, line: 892, column: 9)
!3051 = distinct !DILocation(line: 937, column: 14, scope: !2, inlinedAt: !2964)
!3052 = !DILocation(line: 0, scope: !3043, inlinedAt: !3051)
!3053 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3051, atomGroup: 2, atomRank: 2)
!3054 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3051, atomGroup: 2, atomRank: 1)
!3055 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3051)
!3056 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3051, atomGroup: 3, atomRank: 2)
!3057 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3051, atomGroup: 3, atomRank: 1)
!3058 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3051)
!3059 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3051)
!3060 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3051)
!3061 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3051)
!3062 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3051, atomGroup: 4, atomRank: 2)
!3063 = !DILocation(line: 0, scope: !3049, inlinedAt: !3051)
!3064 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3051, atomGroup: 5, atomRank: 2)
!3065 = distinct !DILexicalBlock(scope: !3049, file: !3, line: 894, column: 13)
!3066 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3051, atomGroup: 7, atomRank: 1)
!3067 = !DILocation(line: 937, column: 10, scope: !2, inlinedAt: !2964)
!3068 = !DILocation(line: 937, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 32, atomRank: 1)
!3069 = distinct !DIAssignID()
!3070 = !DILocation(line: 938, column: 10, scope: !2, inlinedAt: !2964)
!3071 = !DILocation(line: 938, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 33, atomRank: 1)
!3072 = distinct !DIAssignID()
!3073 = !DILocation(line: 939, column: 5, scope: !2, inlinedAt: !2964)
!3074 = !DILocation(line: 940, column: 19, scope: !2, inlinedAt: !2964)
!3075 = !DILocation(line: 940, column: 19, scope: !2, inlinedAt: !2964, atomGroup: 34, atomRank: 2)
!3076 = !DILocation(line: 947, column: 5, scope: !2, inlinedAt: !2964, atomGroup: 166, atomRank: 1)
!3077 = !DILocation(line: 949, column: 33, scope: !334, inlinedAt: !2964)
!3078 = !DILocation(line: 0, scope: !334, inlinedAt: !2964)
!3079 = !DILocation(line: 950, column: 36, scope: !334, inlinedAt: !2964)
!3080 = !DILocation(line: 950, column: 22, scope: !334, inlinedAt: !2964)
!3081 = !DILocation(line: 950, column: 22, scope: !334, inlinedAt: !2964, atomGroup: 41, atomRank: 2)
!3082 = !DILocation(line: 952, column: 18, scope: !339, inlinedAt: !2964, atomGroup: 42, atomRank: 1)
!3083 = !DILocation(line: 949, column: 25, scope: !334, inlinedAt: !2964, atomGroup: 40, atomRank: 2)
!3084 = !DILocation(line: 953, column: 28, scope: !338, inlinedAt: !2964)
!3085 = !DILocation(line: 953, column: 32, scope: !338, inlinedAt: !2964, atomGroup: 43, atomRank: 2)
!3086 = !DILocation(line: 0, scope: !338, inlinedAt: !2964)
!3087 = !DILocation(line: 961, column: 25, scope: !338, inlinedAt: !2964)
!3088 = !DILocation(line: 961, column: 29, scope: !338, inlinedAt: !2964)
!3089 = !DILocation(line: 961, column: 72, scope: !338, inlinedAt: !2964)
!3090 = !DILocation(line: 961, column: 70, scope: !338, inlinedAt: !2964)
!3091 = !DILocation(line: 961, column: 81, scope: !338, inlinedAt: !2964)
!3092 = !DILocation(line: 961, column: 92, scope: !338, inlinedAt: !2964, atomGroup: 49, atomRank: 2)
!3093 = !DILocation(line: 962, column: 67, scope: !338, inlinedAt: !2964)
!3094 = !DILocation(line: 962, column: 78, scope: !338, inlinedAt: !2964)
!3095 = !DILocation(line: 962, column: 89, scope: !338, inlinedAt: !2964, atomGroup: 50, atomRank: 2)
!3096 = !DILocation(line: 963, column: 27, scope: !338, inlinedAt: !2964)
!3097 = !DILocation(line: 963, column: 34, scope: !338, inlinedAt: !2964)
!3098 = !DILocation(line: 963, column: 29, scope: !338, inlinedAt: !2964)
!3099 = !DILocation(line: 963, column: 45, scope: !338, inlinedAt: !2964)
!3100 = !DILocation(line: 963, column: 40, scope: !338, inlinedAt: !2964, atomGroup: 51, atomRank: 2)
!3101 = !DILocation(line: 963, column: 20, scope: !338, inlinedAt: !2964, atomGroup: 51, atomRank: 1)
!3102 = !DILocation(line: 964, column: 27, scope: !338, inlinedAt: !2964)
!3103 = !DILocation(line: 964, column: 34, scope: !338, inlinedAt: !2964)
!3104 = !DILocation(line: 964, column: 29, scope: !338, inlinedAt: !2964)
!3105 = !DILocation(line: 964, column: 45, scope: !338, inlinedAt: !2964)
!3106 = !DILocation(line: 964, column: 40, scope: !338, inlinedAt: !2964, atomGroup: 52, atomRank: 2)
!3107 = !DILocation(line: 964, column: 20, scope: !338, inlinedAt: !2964, atomGroup: 52, atomRank: 1)
!3108 = !DILocation(line: 965, column: 38, scope: !338, inlinedAt: !2964, atomGroup: 53, atomRank: 2)
!3109 = !DILocation(line: 966, column: 38, scope: !338, inlinedAt: !2964, atomGroup: 54, atomRank: 2)
!3110 = !DILocation(line: 967, column: 9, scope: !338, inlinedAt: !2964)
!3111 = !DILocation(line: 0, scope: !345, inlinedAt: !2964)
!3112 = !DILocation(line: 972, column: 111, scope: !345, inlinedAt: !2964)
!3113 = !DILocation(line: 972, column: 130, scope: !345, inlinedAt: !2964)
!3114 = !DILocation(line: 972, column: 109, scope: !345, inlinedAt: !2964)
!3115 = !DILocation(line: 972, column: 66, scope: !345, inlinedAt: !2964)
!3116 = !DILocation(line: 972, column: 147, scope: !345, inlinedAt: !2964, atomGroup: 57, atomRank: 2)
!3117 = !DILocation(line: 973, column: 21, scope: !345, inlinedAt: !2964, atomGroup: 58, atomRank: 2)
!3118 = !DILocation(line: 973, column: 43, scope: !345, inlinedAt: !2964, atomGroup: 59, atomRank: 2)
!3119 = !DILocation(line: 974, column: 37, scope: !345, inlinedAt: !2964)
!3120 = !DILocation(line: 974, column: 39, scope: !345, inlinedAt: !2964)
!3121 = !DILocation(line: 974, column: 45, scope: !345, inlinedAt: !2964, atomGroup: 60, atomRank: 2)
!3122 = !DILocation(line: 974, column: 75, scope: !345, inlinedAt: !2964)
!3123 = !DILocation(line: 974, column: 77, scope: !345, inlinedAt: !2964)
!3124 = !DILocation(line: 974, column: 83, scope: !345, inlinedAt: !2964, atomGroup: 61, atomRank: 2)
!3125 = !DILocation(line: 976, column: 30, scope: !345, inlinedAt: !2964)
!3126 = !DILocation(line: 976, column: 25, scope: !345, inlinedAt: !2964)
!3127 = !DILocation(line: 976, column: 39, scope: !345, inlinedAt: !2964)
!3128 = !DILocation(line: 976, column: 34, scope: !345, inlinedAt: !2964, atomGroup: 62, atomRank: 2)
!3129 = !DILocation(line: 976, column: 20, scope: !345, inlinedAt: !2964, atomGroup: 62, atomRank: 1)
!3130 = !DILocation(line: 977, column: 30, scope: !345, inlinedAt: !2964)
!3131 = !DILocation(line: 977, column: 25, scope: !345, inlinedAt: !2964)
!3132 = !DILocation(line: 977, column: 40, scope: !345, inlinedAt: !2964)
!3133 = !DILocation(line: 977, column: 35, scope: !345, inlinedAt: !2964, atomGroup: 63, atomRank: 2)
!3134 = !DILocation(line: 977, column: 20, scope: !345, inlinedAt: !2964, atomGroup: 63, atomRank: 1)
!3135 = !DILocalVariable(name: "pos", arg: 1, scope: !3136, file: !3, line: 898, type: !9)
!3136 = distinct !DISubprogram(name: "Port_StartGround", scope: !3, file: !3, line: 898, type: !3137, scopeLine: 898, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3139, keyInstructions: true)
!3137 = !DISubroutineType(types: !3138)
!3138 = !{!6, !9, !22, !2885}
!3139 = !{!3135, !3140, !3141, !3142}
!3140 = !DILocalVariable(name: "leaderY", arg: 2, scope: !3136, file: !3, line: 898, type: !22)
!3141 = !DILocalVariable(name: "hit", arg: 3, scope: !3136, file: !3, line: 898, type: !2885)
!3142 = !DILocalVariable(name: "zone", scope: !3136, file: !3, line: 899, type: !6)
!3143 = !DILocation(line: 0, scope: !3136, inlinedAt: !3144)
!3144 = distinct !DILocation(line: 979, column: 16, scope: !334, inlinedAt: !2964)
!3145 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3146, atomGroup: 1, atomRank: 2)
!3146 = distinct !DILocation(line: 901, column: 14, scope: !3136, inlinedAt: !3144)
!3147 = !DILocation(line: 0, scope: !3043, inlinedAt: !3146)
!3148 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3146, atomGroup: 2, atomRank: 2)
!3149 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3146, atomGroup: 2, atomRank: 1)
!3150 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3146)
!3151 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3146, atomGroup: 3, atomRank: 2)
!3152 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3146, atomGroup: 3, atomRank: 1)
!3153 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3146)
!3154 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3146)
!3155 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3146)
!3156 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3146)
!3157 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3146, atomGroup: 4, atomRank: 2)
!3158 = !DILocation(line: 0, scope: !3049, inlinedAt: !3146)
!3159 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3146, atomGroup: 5, atomRank: 2)
!3160 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3146, atomGroup: 7, atomRank: 1)
!3161 = !DILocation(line: 901, column: 12, scope: !3136, inlinedAt: !3144, atomGroup: 1, atomRank: 1)
!3162 = !DILocation(line: 902, column: 12, scope: !3136, inlinedAt: !3144, atomGroup: 2, atomRank: 1)
!3163 = !DILocation(line: 903, column: 12, scope: !3136, inlinedAt: !3144, atomGroup: 3, atomRank: 2)
!3164 = !DILocation(line: 906, column: 14, scope: !3165, inlinedAt: !3144)
!3165 = distinct !DILexicalBlock(scope: !3136, file: !3, line: 906, column: 9)
!3166 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3167, atomGroup: 1, atomRank: 2)
!3167 = distinct !DILocation(line: 906, column: 19, scope: !3165, inlinedAt: !3144)
!3168 = !DILocation(line: 0, scope: !3043, inlinedAt: !3167)
!3169 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3167, atomGroup: 2, atomRank: 2)
!3170 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3167, atomGroup: 2, atomRank: 1)
!3171 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3167)
!3172 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3167, atomGroup: 3, atomRank: 2)
!3173 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3167, atomGroup: 3, atomRank: 1)
!3174 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3167)
!3175 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3167)
!3176 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3167)
!3177 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3167)
!3178 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3167, atomGroup: 4, atomRank: 2)
!3179 = !DILocation(line: 0, scope: !3049, inlinedAt: !3167)
!3180 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3167, atomGroup: 5, atomRank: 2)
!3181 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3167, atomGroup: 7, atomRank: 1)
!3182 = !DILocation(line: 906, column: 37, scope: !3165, inlinedAt: !3144)
!3183 = !DILocation(line: 906, column: 16, scope: !3165, inlinedAt: !3144, atomGroup: 4, atomRank: 2)
!3184 = !DILocation(line: 906, column: 44, scope: !3165, inlinedAt: !3144, atomGroup: 4, atomRank: 1)
!3185 = !DILocation(line: 906, column: 52, scope: !3165, inlinedAt: !3144)
!3186 = !DILocation(line: 906, column: 54, scope: !3165, inlinedAt: !3144)
!3187 = !DILocation(line: 906, column: 64, scope: !3165, inlinedAt: !3144, atomGroup: 5, atomRank: 2)
!3188 = !DILocation(line: 906, column: 80, scope: !3165, inlinedAt: !3144, atomGroup: 5, atomRank: 1)
!3189 = !DILocation(line: 981, column: 74, scope: !353, inlinedAt: !2964)
!3190 = !DILocation(line: 0, scope: !353, inlinedAt: !2964)
!3191 = !DILocation(line: 982, column: 45, scope: !353, inlinedAt: !2964)
!3192 = !DILocation(line: 981, column: 45, scope: !353, inlinedAt: !2964)
!3193 = !DILocation(line: 981, column: 67, scope: !353, inlinedAt: !2964, atomGroup: 169, atomRank: 2)
!3194 = !DILocation(line: 982, column: 67, scope: !353, inlinedAt: !2964, atomGroup: 170, atomRank: 2)
!3195 = !DILocation(line: 984, column: 20, scope: !3196, inlinedAt: !2964)
!3196 = distinct !DILexicalBlock(scope: !353, file: !3, line: 984, column: 17)
!3197 = !DILocation(line: 984, column: 30, scope: !3196, inlinedAt: !2964)
!3198 = !DILocation(line: 984, column: 25, scope: !3196, inlinedAt: !2964)
!3199 = !DILocation(line: 984, column: 35, scope: !3196, inlinedAt: !2964, atomGroup: 171, atomRank: 2)
!3200 = !DILocation(line: 980, column: 9, scope: !334, inlinedAt: !2964, atomGroup: 174, atomRank: 1)
!3201 = !DILocation(line: 984, column: 35, scope: !3196, inlinedAt: !2964, atomGroup: 171, atomRank: 1)
!3202 = !DILocation(line: 980, column: 30, scope: !354, inlinedAt: !2964, atomGroup: 173, atomRank: 1)
!3203 = !DILocation(line: 981, column: 49, scope: !353, inlinedAt: !2964)
!3204 = !DILocation(line: 982, column: 49, scope: !353, inlinedAt: !2964)
!3205 = !DILocation(line: 981, column: 67, scope: !353, inlinedAt: !2964, atomGroup: 68, atomRank: 2)
!3206 = !DILocation(line: 982, column: 67, scope: !353, inlinedAt: !2964, atomGroup: 70, atomRank: 2)
!3207 = !DILocation(line: 984, column: 35, scope: !3196, inlinedAt: !2964, atomGroup: 72, atomRank: 2)
!3208 = !DILocation(line: 984, column: 35, scope: !3196, inlinedAt: !2964, atomGroup: 72, atomRank: 1)
!3209 = !DILocation(line: 980, column: 46, scope: !354, inlinedAt: !2964, atomGroup: 74, atomRank: 2)
!3210 = !DILocation(line: 980, column: 23, scope: !354, inlinedAt: !2964, atomGroup: 66, atomRank: 2)
!3211 = !DILocation(line: 980, column: 30, scope: !354, inlinedAt: !2964, atomGroup: 66, atomRank: 1)
!3212 = !DILocation(line: 980, column: 9, scope: !334, inlinedAt: !2964, atomGroup: 67, atomRank: 1)
!3213 = distinct !{!3213, !3214, !3215, !3216}
!3214 = !DILocation(line: 980, column: 9, scope: !334, inlinedAt: !2964)
!3215 = !DILocation(line: 987, column: 9, scope: !334, inlinedAt: !2964)
!3216 = !{!"llvm.loop.peeled.count", i32 2}
!3217 = !DILocation(line: 947, column: 52, scope: !335, inlinedAt: !2964, atomGroup: 76, atomRank: 2)
!3218 = !DILocation(line: 947, column: 27, scope: !335, inlinedAt: !2964, atomGroup: 38, atomRank: 2)
!3219 = !DILocation(line: 947, column: 32, scope: !335, inlinedAt: !2964, atomGroup: 38, atomRank: 1)
!3220 = !DILocation(line: 947, column: 5, scope: !2, inlinedAt: !2964, atomGroup: 39, atomRank: 1)
!3221 = distinct !{!3221, !3222, !3223}
!3222 = !DILocation(line: 947, column: 5, scope: !2, inlinedAt: !2964)
!3223 = !DILocation(line: 988, column: 5, scope: !2, inlinedAt: !2964)
!3224 = !DILocation(line: 989, column: 14, scope: !3225, inlinedAt: !2964, atomGroup: 78, atomRank: 1)
!3225 = distinct !DILexicalBlock(scope: !2, file: !3, line: 989, column: 9)
!3226 = !DILocation(line: 990, column: 23, scope: !3227, inlinedAt: !2964, atomGroup: 79, atomRank: 2)
!3227 = distinct !DILexicalBlock(scope: !3225, file: !3, line: 989, column: 21)
!3228 = !DILocation(line: 990, column: 16, scope: !3227, inlinedAt: !2964, atomGroup: 79, atomRank: 1)
!3229 = !DILocation(line: 991, column: 23, scope: !3227, inlinedAt: !2964, atomGroup: 80, atomRank: 2)
!3230 = !DILocation(line: 991, column: 16, scope: !3227, inlinedAt: !2964, atomGroup: 80, atomRank: 1)
!3231 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3232, atomGroup: 1, atomRank: 2)
!3232 = distinct !DILocation(line: 992, column: 18, scope: !3227, inlinedAt: !2964)
!3233 = !DILocation(line: 0, scope: !3043, inlinedAt: !3232)
!3234 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3232, atomGroup: 2, atomRank: 2)
!3235 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3232, atomGroup: 2, atomRank: 1)
!3236 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3232)
!3237 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3232, atomGroup: 3, atomRank: 2)
!3238 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3232, atomGroup: 3, atomRank: 1)
!3239 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3232)
!3240 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3232)
!3241 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3232)
!3242 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3232)
!3243 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3232, atomGroup: 4, atomRank: 2)
!3244 = !DILocation(line: 0, scope: !3049, inlinedAt: !3232)
!3245 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3232, atomGroup: 5, atomRank: 2)
!3246 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3232, atomGroup: 7, atomRank: 1)
!3247 = !DILocation(line: 992, column: 16, scope: !3227, inlinedAt: !2964, atomGroup: 81, atomRank: 1)
!3248 = !DILocation(line: 993, column: 16, scope: !3227, inlinedAt: !2964, atomGroup: 82, atomRank: 2)
!3249 = !DILocation(line: 994, column: 5, scope: !3227, inlinedAt: !2964)
!3250 = !DILocation(line: 995, column: 18, scope: !2, inlinedAt: !2964, atomGroup: 83, atomRank: 2)
!3251 = !DILocation(line: 995, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 83, atomRank: 1)
!3252 = !DILocation(line: 996, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 84, atomRank: 1)
!3253 = !DILocation(line: 997, column: 31, scope: !2, inlinedAt: !2964)
!3254 = !DILocation(line: 997, column: 39, scope: !2, inlinedAt: !2964)
!3255 = !DILocation(line: 997, column: 14, scope: !2, inlinedAt: !2964, atomGroup: 85, atomRank: 2)
!3256 = !DILocation(line: 997, column: 10, scope: !2, inlinedAt: !2964)
!3257 = !DILocation(line: 997, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 85, atomRank: 1)
!3258 = !DILocation(line: 998, column: 10, scope: !2, inlinedAt: !2964)
!3259 = !DILocation(line: 998, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 86, atomRank: 1)
!3260 = !DILocation(line: 999, column: 10, scope: !2, inlinedAt: !2964)
!3261 = !DILocation(line: 999, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 87, atomRank: 1)
!3262 = !DILocation(line: 1000, column: 12, scope: !2, inlinedAt: !2964, atomGroup: 88, atomRank: 1)
!3263 = !DILocation(line: 1001, column: 19, scope: !3264, inlinedAt: !2964, atomGroup: 89, atomRank: 2)
!3264 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1001, column: 9)
!3265 = !DILocation(line: 1005, column: 76, scope: !2, inlinedAt: !2964)
!3266 = !DILocation(line: 1005, column: 89, scope: !2, inlinedAt: !2964)
!3267 = !DILocation(line: 1001, column: 19, scope: !3264, inlinedAt: !2964, atomGroup: 89, atomRank: 1)
!3268 = !DILocation(line: 1002, column: 9, scope: !3269, inlinedAt: !2964)
!3269 = distinct !DILexicalBlock(scope: !3264, file: !3, line: 1001, column: 25)
!3270 = !DILocation(line: 1002, column: 29, scope: !3269, inlinedAt: !2964, atomGroup: 90, atomRank: 1)
!3271 = !DILocation(line: 1003, column: 9, scope: !3269, inlinedAt: !2964)
!3272 = !DILocation(line: 1003, column: 29, scope: !3269, inlinedAt: !2964, atomGroup: 91, atomRank: 1)
!3273 = !DILocation(line: 1004, column: 5, scope: !3269, inlinedAt: !2964)
!3274 = !DILocation(line: 1005, column: 66, scope: !2, inlinedAt: !2964)
!3275 = !DILocation(line: 1005, column: 79, scope: !2, inlinedAt: !2964)
!3276 = !DILocation(line: 1005, column: 5, scope: !2, inlinedAt: !2964)
!3277 = !DILocation(line: 1006, column: 84, scope: !2, inlinedAt: !2964)
!3278 = !DILocation(line: 1006, column: 105, scope: !2, inlinedAt: !2964)
!3279 = !DILocation(line: 1006, column: 95, scope: !2, inlinedAt: !2964)
!3280 = !DILocation(line: 1006, column: 5, scope: !2, inlinedAt: !2964)
!3281 = !DILocation(line: 1008, column: 1, scope: !2, inlinedAt: !2964)
!3282 = !DILocation(line: 1025, column: 9, scope: !2965, atomGroup: 3, atomRank: 1)
!3283 = !DILocation(line: 1031, column: 13, scope: !3284, atomGroup: 7, atomRank: 2)
!3284 = distinct !DILexicalBlock(scope: !2948, file: !3, line: 1031, column: 9)
!3285 = !DILocation(line: 1031, column: 13, scope: !3284, atomGroup: 7, atomRank: 1)
!3286 = !DILocation(line: 1029, column: 12, scope: !2948)
!3287 = !DILocation(line: 1029, column: 12, scope: !2948, atomGroup: 5, atomRank: 2)
!3288 = !DILocation(line: 1032, column: 34, scope: !3289)
!3289 = distinct !DILexicalBlock(scope: !3284, file: !3, line: 1031, column: 19)
!3290 = !DILocation(line: 1032, column: 44, scope: !3289)
!3291 = !DILocation(line: 1032, column: 50, scope: !3289)
!3292 = !DILocation(line: 1032, column: 57, scope: !3289)
!3293 = !DILocation(line: 1032, column: 70, scope: !3289)
!3294 = !DILocation(line: 1032, column: 15, scope: !3289, atomGroup: 8, atomRank: 2)
!3295 = !DILocation(line: 1033, column: 25, scope: !3289, atomGroup: 9, atomRank: 2)
!3296 = !DILocation(line: 1033, column: 16, scope: !3289, atomGroup: 9, atomRank: 1)
!3297 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3298, atomGroup: 1, atomRank: 2)
!3298 = distinct !DILocation(line: 1034, column: 18, scope: !3289)
!3299 = !DILocation(line: 0, scope: !3043, inlinedAt: !3298)
!3300 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3298, atomGroup: 2, atomRank: 2)
!3301 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3298, atomGroup: 2, atomRank: 1)
!3302 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3298)
!3303 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3298, atomGroup: 3, atomRank: 2)
!3304 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3298, atomGroup: 3, atomRank: 1)
!3305 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3298)
!3306 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3298)
!3307 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3298)
!3308 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3298)
!3309 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3298, atomGroup: 4, atomRank: 2)
!3310 = !DILocation(line: 0, scope: !3049, inlinedAt: !3298)
!3311 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3298, atomGroup: 5, atomRank: 2)
!3312 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3298, atomGroup: 7, atomRank: 1)
!3313 = !DILocation(line: 1030, column: 17, scope: !2948)
!3314 = !DILocation(line: 1030, column: 17, scope: !2948, atomGroup: 6, atomRank: 2)
!3315 = !DILocation(line: 1038, column: 47, scope: !3316)
!3316 = distinct !DILexicalBlock(scope: !3284, file: !3, line: 1037, column: 12)
!3317 = !DILocation(line: 1038, column: 73, scope: !3316)
!3318 = !DILocation(line: 1038, column: 71, scope: !3316, atomGroup: 13, atomRank: 3)
!3319 = !DILocation(line: 1038, column: 13, scope: !3316, atomGroup: 13, atomRank: 2)
!3320 = !DILocation(line: 1039, column: 34, scope: !3316)
!3321 = !DILocation(line: 1039, column: 44, scope: !3316)
!3322 = !DILocation(line: 1039, column: 50, scope: !3316)
!3323 = !DILocation(line: 1039, column: 57, scope: !3316)
!3324 = !DILocation(line: 1039, column: 70, scope: !3316)
!3325 = !DILocation(line: 1039, column: 15, scope: !3316, atomGroup: 14, atomRank: 2)
!3326 = !DILocation(line: 1040, column: 25, scope: !3316, atomGroup: 15, atomRank: 2)
!3327 = !DILocation(line: 1040, column: 16, scope: !3316, atomGroup: 15, atomRank: 1)
!3328 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3329, atomGroup: 1, atomRank: 2)
!3329 = distinct !DILocation(line: 1041, column: 18, scope: !3316)
!3330 = !DILocation(line: 0, scope: !3043, inlinedAt: !3329)
!3331 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3329, atomGroup: 2, atomRank: 2)
!3332 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3329, atomGroup: 2, atomRank: 1)
!3333 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3329)
!3334 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3329, atomGroup: 3, atomRank: 2)
!3335 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3329, atomGroup: 3, atomRank: 1)
!3336 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3329)
!3337 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3329)
!3338 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3329)
!3339 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3329)
!3340 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3329, atomGroup: 4, atomRank: 2)
!3341 = !DILocation(line: 0, scope: !3049, inlinedAt: !3329)
!3342 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3329, atomGroup: 5, atomRank: 2)
!3343 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3329, atomGroup: 7, atomRank: 1)
!3344 = !DILocation(line: 0, scope: !3284)
!3345 = !DILocation(line: 1045, column: 10, scope: !2948)
!3346 = !DILocation(line: 1045, column: 12, scope: !2948, atomGroup: 19, atomRank: 1)
!3347 = !DILocation(line: 1046, column: 10, scope: !2948)
!3348 = !DILocation(line: 1046, column: 12, scope: !2948, atomGroup: 20, atomRank: 1)
!3349 = !DILocation(line: 1047, column: 10, scope: !2948)
!3350 = !DILocation(line: 1047, column: 12, scope: !2948, atomGroup: 21, atomRank: 1)
!3351 = !DILocation(line: 1048, column: 12, scope: !2948, atomGroup: 22, atomRank: 1)
!3352 = !DILocation(line: 1049, column: 12, scope: !2948, atomGroup: 23, atomRank: 2)
!3353 = !DILocation(line: 1050, column: 18, scope: !2948)
!3354 = !DILocation(line: 1050, column: 18, scope: !2948, atomGroup: 24, atomRank: 2)
!3355 = !DILocation(line: 1050, column: 10, scope: !2948)
!3356 = !DILocation(line: 1050, column: 12, scope: !2948, atomGroup: 24, atomRank: 1)
!3357 = !DILocation(line: 1051, column: 5, scope: !2948, atomGroup: 25, atomRank: 1)
!3358 = !DILocation(line: 1052, column: 1, scope: !2948)
!3359 = !DILocation(line: 1052, column: 1, scope: !2948, atomGroup: 26, atomRank: 1)
!3360 = distinct !DISubprogram(name: "BtlStage_GetPlace", scope: !3, file: !3, line: 1056, type: !3361, scopeLine: 1056, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3363, keyInstructions: true)
!3361 = !DISubroutineType(types: !3362)
!3362 = !{!6, !9, !9}
!3363 = !{!3364, !3365, !3366, !3367, !3368, !3369}
!3364 = !DILocalVariable(name: "pos", arg: 1, scope: !3360, file: !3, line: 1056, type: !9)
!3365 = !DILocalVariable(name: "rot", arg: 2, scope: !3360, file: !3, line: 1056, type: !9)
!3366 = !DILocalVariable(name: "hit", scope: !3360, file: !3, line: 1057, type: !309)
!3367 = !DILocalVariable(name: "zone", scope: !3360, file: !3, line: 1058, type: !6)
!3368 = !DILocalVariable(name: "p", scope: !3360, file: !3, line: 1059, type: !242)
!3369 = !DILocalVariable(name: "yaw", scope: !3360, file: !3, line: 1060, type: !22)
!3370 = distinct !DIAssignID()
!3371 = !DILocation(line: 0, scope: !3360)
!3372 = !DILocation(line: 1057, column: 5, scope: !3360)
!3373 = !DILocation(line: 1062, column: 5, scope: !3360)
!3374 = !DILocation(line: 1063, column: 9, scope: !3360)
!3375 = !DILocation(line: 1063, column: 20, scope: !3360)
!3376 = !DILocation(line: 1063, column: 26, scope: !3360)
!3377 = !DILocation(line: 1063, column: 26, scope: !3360, atomGroup: 1, atomRank: 2)
!3378 = !DILocation(line: 1064, column: 30, scope: !3360)
!3379 = !DILocation(line: 1064, column: 40, scope: !3360)
!3380 = !DILocation(line: 1064, column: 46, scope: !3360)
!3381 = !DILocation(line: 1064, column: 53, scope: !3360)
!3382 = !DILocation(line: 1064, column: 66, scope: !3360)
!3383 = !DILocation(line: 1064, column: 11, scope: !3360, atomGroup: 2, atomRank: 2)
!3384 = !DILocation(line: 1065, column: 21, scope: !3360, atomGroup: 3, atomRank: 2)
!3385 = !DILocation(line: 1065, column: 12, scope: !3360, atomGroup: 3, atomRank: 1)
!3386 = !DILocation(line: 891, column: 18, scope: !3043, inlinedAt: !3387, atomGroup: 1, atomRank: 2)
!3387 = distinct !DILocation(line: 1066, column: 14, scope: !3360)
!3388 = !DILocation(line: 0, scope: !3043, inlinedAt: !3387)
!3389 = !DILocation(line: 892, column: 16, scope: !3050, inlinedAt: !3387, atomGroup: 2, atomRank: 2)
!3390 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3387, atomGroup: 2, atomRank: 1)
!3391 = !DILocation(line: 892, column: 24, scope: !3050, inlinedAt: !3387)
!3392 = !DILocation(line: 892, column: 42, scope: !3050, inlinedAt: !3387, atomGroup: 3, atomRank: 2)
!3393 = !DILocation(line: 892, column: 21, scope: !3050, inlinedAt: !3387, atomGroup: 3, atomRank: 1)
!3394 = !DILocation(line: 893, column: 17, scope: !3049, inlinedAt: !3387)
!3395 = !DILocation(line: 893, column: 28, scope: !3049, inlinedAt: !3387)
!3396 = !DILocation(line: 893, column: 34, scope: !3049, inlinedAt: !3387)
!3397 = !DILocation(line: 893, column: 48, scope: !3049, inlinedAt: !3387)
!3398 = !DILocation(line: 893, column: 50, scope: !3049, inlinedAt: !3387, atomGroup: 4, atomRank: 2)
!3399 = !DILocation(line: 0, scope: !3049, inlinedAt: !3387)
!3400 = !DILocation(line: 894, column: 15, scope: !3065, inlinedAt: !3387, atomGroup: 5, atomRank: 2)
!3401 = !DILocation(line: 896, column: 5, scope: !3043, inlinedAt: !3387, atomGroup: 7, atomRank: 1)
!3402 = !DILocation(line: 1066, column: 10, scope: !3360)
!3403 = !DILocation(line: 1066, column: 12, scope: !3360, atomGroup: 4, atomRank: 1)
!3404 = !DILocation(line: 1067, column: 21, scope: !3360, atomGroup: 5, atomRank: 2)
!3405 = !DILocation(line: 1067, column: 10, scope: !3360)
!3406 = !DILocation(line: 1067, column: 12, scope: !3360, atomGroup: 5, atomRank: 1)
!3407 = !DILocation(line: 1068, column: 10, scope: !3360)
!3408 = !DILocation(line: 1068, column: 12, scope: !3360, atomGroup: 6, atomRank: 1)
!3409 = !DILocation(line: 1069, column: 10, scope: !3360)
!3410 = !DILocation(line: 1069, column: 12, scope: !3360, atomGroup: 7, atomRank: 1)
!3411 = !DILocation(line: 1070, column: 10, scope: !3360)
!3412 = !DILocation(line: 1070, column: 12, scope: !3360, atomGroup: 8, atomRank: 1)
!3413 = !DILocation(line: 1071, column: 10, scope: !3360)
!3414 = !DILocation(line: 1071, column: 12, scope: !3360, atomGroup: 9, atomRank: 1)
!3415 = !DILocation(line: 1072, column: 12, scope: !3360, atomGroup: 10, atomRank: 1)
!3416 = !DILocation(line: 1073, column: 12, scope: !3360, atomGroup: 11, atomRank: 2)
!3417 = !DILocation(line: 1074, column: 18, scope: !3360)
!3418 = !DILocation(line: 1074, column: 18, scope: !3360, atomGroup: 12, atomRank: 2)
!3419 = !DILocation(line: 1074, column: 12, scope: !3360, atomGroup: 12, atomRank: 1)
!3420 = !DILocation(line: 1076, column: 1, scope: !3360)
!3421 = !DILocation(line: 1075, column: 5, scope: !3360, atomGroup: 14, atomRank: 1)
!3422 = distinct !DISubprogram(name: "BtlStage_GetLightVecA", scope: !3, file: !3, line: 1079, type: !581, scopeLine: 1079, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3423, keyInstructions: true)
!3423 = !{!3424, !3425}
!3424 = !DILocalVariable(name: "out", arg: 1, scope: !3422, file: !3, line: 1079, type: !9)
!3425 = !DILocalVariable(name: "l", scope: !3422, file: !3, line: 1080, type: !224)
!3426 = !DILocation(line: 0, scope: !3422)
!3427 = !DILocation(line: 1082, column: 10, scope: !3428)
!3428 = distinct !DILexicalBlock(scope: !3422, file: !3, line: 1082, column: 9)
!3429 = !DILocation(line: 1082, column: 10, scope: !3428, atomGroup: 1, atomRank: 2)
!3430 = !DILocation(line: 1082, column: 9, scope: !3428, atomGroup: 1, atomRank: 1)
!3431 = !DILocation(line: 1083, column: 9, scope: !3432)
!3432 = distinct !DILexicalBlock(scope: !3428, file: !3, line: 1082, column: 30)
!3433 = !DILocation(line: 1084, column: 9, scope: !3432, atomGroup: 2, atomRank: 1)
!3434 = !DILocation(line: 1086, column: 9, scope: !3422)
!3435 = !DILocation(line: 1086, column: 20, scope: !3422)
!3436 = !DILocation(line: 1086, column: 26, scope: !3422)
!3437 = !DILocation(line: 1086, column: 26, scope: !3422, atomGroup: 3, atomRank: 2)
!3438 = !DILocation(line: 1087, column: 22, scope: !3422, atomGroup: 4, atomRank: 2)
!3439 = !DILocation(line: 1087, column: 12, scope: !3422, atomGroup: 4, atomRank: 1)
!3440 = !DILocation(line: 1088, column: 22, scope: !3422)
!3441 = !DILocation(line: 1088, column: 22, scope: !3422, atomGroup: 5, atomRank: 2)
!3442 = !DILocation(line: 1088, column: 10, scope: !3422)
!3443 = !DILocation(line: 1088, column: 12, scope: !3422, atomGroup: 5, atomRank: 1)
!3444 = !DILocation(line: 1089, column: 22, scope: !3422)
!3445 = !DILocation(line: 1089, column: 22, scope: !3422, atomGroup: 6, atomRank: 2)
!3446 = !DILocation(line: 1089, column: 10, scope: !3422)
!3447 = !DILocation(line: 1089, column: 12, scope: !3422, atomGroup: 6, atomRank: 1)
!3448 = !DILocation(line: 1090, column: 10, scope: !3422)
!3449 = !DILocation(line: 1090, column: 12, scope: !3422, atomGroup: 7, atomRank: 1)
!3450 = !DILocation(line: 1091, column: 5, scope: !3422)
!3451 = !DILocation(line: 1092, column: 1, scope: !3422)
!3452 = !DILocation(line: 1092, column: 1, scope: !3422, atomGroup: 8, atomRank: 1)
!3453 = distinct !DISubprogram(name: "BtlStage_GetLightVecB", scope: !3, file: !3, line: 1095, type: !581, scopeLine: 1095, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3454, keyInstructions: true)
!3454 = !{!3455, !3456}
!3455 = !DILocalVariable(name: "out", arg: 1, scope: !3453, file: !3, line: 1095, type: !9)
!3456 = !DILocalVariable(name: "l", scope: !3453, file: !3, line: 1096, type: !224)
!3457 = !DILocation(line: 0, scope: !3453)
!3458 = !DILocation(line: 1098, column: 10, scope: !3459)
!3459 = distinct !DILexicalBlock(scope: !3453, file: !3, line: 1098, column: 9)
!3460 = !DILocation(line: 1098, column: 10, scope: !3459, atomGroup: 1, atomRank: 2)
!3461 = !DILocation(line: 1098, column: 9, scope: !3459, atomGroup: 1, atomRank: 1)
!3462 = !DILocation(line: 1099, column: 9, scope: !3463)
!3463 = distinct !DILexicalBlock(scope: !3459, file: !3, line: 1098, column: 30)
!3464 = !DILocation(line: 1100, column: 9, scope: !3463, atomGroup: 2, atomRank: 1)
!3465 = !DILocation(line: 1102, column: 9, scope: !3453)
!3466 = !DILocation(line: 1102, column: 20, scope: !3453)
!3467 = !DILocation(line: 1102, column: 26, scope: !3453)
!3468 = !DILocation(line: 1102, column: 26, scope: !3453, atomGroup: 3, atomRank: 2)
!3469 = !DILocation(line: 1103, column: 17, scope: !3453)
!3470 = !DILocation(line: 1103, column: 21, scope: !3453, atomGroup: 4, atomRank: 2)
!3471 = !DILocation(line: 1103, column: 12, scope: !3453, atomGroup: 4, atomRank: 1)
!3472 = !DILocation(line: 1104, column: 21, scope: !3453)
!3473 = !DILocation(line: 1104, column: 21, scope: !3453, atomGroup: 5, atomRank: 2)
!3474 = !DILocation(line: 1104, column: 10, scope: !3453)
!3475 = !DILocation(line: 1104, column: 12, scope: !3453, atomGroup: 5, atomRank: 1)
!3476 = !DILocation(line: 1105, column: 21, scope: !3453)
!3477 = !DILocation(line: 1105, column: 21, scope: !3453, atomGroup: 6, atomRank: 2)
!3478 = !DILocation(line: 1105, column: 10, scope: !3453)
!3479 = !DILocation(line: 1105, column: 12, scope: !3453, atomGroup: 6, atomRank: 1)
!3480 = !DILocation(line: 1106, column: 10, scope: !3453)
!3481 = !DILocation(line: 1106, column: 12, scope: !3453, atomGroup: 7, atomRank: 1)
!3482 = !DILocation(line: 1107, column: 5, scope: !3453)
!3483 = !DILocation(line: 1108, column: 1, scope: !3453)
!3484 = !DILocation(line: 1108, column: 1, scope: !3453, atomGroup: 8, atomRank: 1)
!3485 = distinct !DISubprogram(name: "BtlStage_GetObjDef", scope: !3, file: !3, line: 1125, type: !3486, scopeLine: 1125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3489, keyInstructions: true)
!3486 = !DISubroutineType(types: !3487)
!3487 = !{!3488, !6}
!3488 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !199, size: 64)
!3489 = !{!3490, !3491}
!3490 = !DILocalVariable(name: "idx", arg: 1, scope: !3485, file: !3, line: 1125, type: !6)
!3491 = !DILocalVariable(name: "d", scope: !3485, file: !3, line: 1126, type: !190)
!3492 = !DILocation(line: 0, scope: !3485)
!3493 = !DILocation(line: 1128, column: 9, scope: !3494)
!3494 = distinct !DILexicalBlock(scope: !3485, file: !3, line: 1128, column: 9)
!3495 = !DILocation(line: 1128, column: 19, scope: !3494, atomGroup: 1, atomRank: 2)
!3496 = !DILocation(line: 1128, column: 19, scope: !3494, atomGroup: 1, atomRank: 1)
!3497 = !DILocation(line: 1131, column: 20, scope: !3485)
!3498 = !DILocation(line: 1131, column: 20, scope: !3485, atomGroup: 3, atomRank: 2)
!3499 = !DILocation(line: 1132, column: 11, scope: !3500, atomGroup: 4, atomRank: 2)
!3500 = distinct !DILexicalBlock(scope: !3485, file: !3, line: 1132, column: 9)
!3501 = !DILocation(line: 1132, column: 11, scope: !3500, atomGroup: 4, atomRank: 1)
!3502 = !DILocation(line: 1135, column: 20, scope: !3503)
!3503 = distinct !DILexicalBlock(scope: !3485, file: !3, line: 1135, column: 9)
!3504 = !DILocation(line: 1135, column: 15, scope: !3503, atomGroup: 6, atomRank: 2)
!3505 = !DILocation(line: 1135, column: 9, scope: !3503, atomGroup: 6, atomRank: 1)
!3506 = !DILocation(line: 1138, column: 16, scope: !3485)
!3507 = !DILocation(line: 1138, column: 13, scope: !3485, atomGroup: 8, atomRank: 3)
!3508 = !DILocation(line: 1138, column: 12, scope: !3485, atomGroup: 8, atomRank: 2)
!3509 = !DILocation(line: 1138, column: 5, scope: !3485, atomGroup: 8, atomRank: 1)
!3510 = !DILocation(line: 1139, column: 1, scope: !3485, atomGroup: 9, atomRank: 1)
!3511 = distinct !DISubprogram(name: "BtlStage_GetList40", scope: !3, file: !3, line: 1142, type: !3512, scopeLine: 1142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3515, keyInstructions: true)
!3512 = !DISubroutineType(types: !3513)
!3513 = !{!3514, !6}
!3514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 64)
!3515 = !{!3516, !3517}
!3516 = !DILocalVariable(name: "idx", arg: 1, scope: !3511, file: !3, line: 1142, type: !6)
!3517 = !DILocalVariable(name: "d", scope: !3511, file: !3, line: 1143, type: !190)
!3518 = !DILocation(line: 0, scope: !3511)
!3519 = !DILocation(line: 1145, column: 9, scope: !3520)
!3520 = distinct !DILexicalBlock(scope: !3511, file: !3, line: 1145, column: 9)
!3521 = !DILocation(line: 1145, column: 19, scope: !3520, atomGroup: 1, atomRank: 2)
!3522 = !DILocation(line: 1145, column: 19, scope: !3520, atomGroup: 1, atomRank: 1)
!3523 = !DILocation(line: 1148, column: 20, scope: !3511)
!3524 = !DILocation(line: 1148, column: 20, scope: !3511, atomGroup: 3, atomRank: 2)
!3525 = !DILocation(line: 1149, column: 11, scope: !3526, atomGroup: 4, atomRank: 2)
!3526 = distinct !DILexicalBlock(scope: !3511, file: !3, line: 1149, column: 9)
!3527 = !DILocation(line: 1149, column: 11, scope: !3526, atomGroup: 4, atomRank: 1)
!3528 = !DILocation(line: 1152, column: 20, scope: !3529)
!3529 = distinct !DILexicalBlock(scope: !3511, file: !3, line: 1152, column: 9)
!3530 = !DILocation(line: 1152, column: 15, scope: !3529, atomGroup: 6, atomRank: 2)
!3531 = !DILocation(line: 1152, column: 9, scope: !3529, atomGroup: 6, atomRank: 1)
!3532 = !DILocation(line: 1155, column: 16, scope: !3511)
!3533 = !DILocation(line: 1155, column: 13, scope: !3511, atomGroup: 8, atomRank: 3)
!3534 = !DILocation(line: 1155, column: 12, scope: !3511, atomGroup: 8, atomRank: 2)
!3535 = !DILocation(line: 1155, column: 5, scope: !3511, atomGroup: 8, atomRank: 1)
!3536 = !DILocation(line: 1156, column: 1, scope: !3511, atomGroup: 9, atomRank: 1)
!3537 = distinct !DISubprogram(name: "BtlStage_GetList48", scope: !3, file: !3, line: 1166, type: !3538, scopeLine: 1166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3540, keyInstructions: true)
!3538 = !DISubroutineType(types: !3539)
!3539 = !{!586}
!3540 = !{!3541}
!3541 = !DILocalVariable(name: "d", scope: !3537, file: !3, line: 1166, type: !190)
!3542 = !DILocation(line: 1166, column: 67, scope: !3543)
!3543 = distinct !DILexicalBlock(scope: !3537, file: !3, line: 1166, column: 67)
!3544 = !DILocation(line: 1166, column: 77, scope: !3543, atomGroup: 1, atomRank: 2)
!3545 = !DILocation(line: 1166, column: 77, scope: !3543, atomGroup: 1, atomRank: 1)
!3546 = !DILocation(line: 1166, column: 112, scope: !3537)
!3547 = !DILocation(line: 1166, column: 112, scope: !3537, atomGroup: 3, atomRank: 2)
!3548 = !DILocation(line: 0, scope: !3537)
!3549 = !DILocation(line: 1166, column: 124, scope: !3550, atomGroup: 4, atomRank: 2)
!3550 = distinct !DILexicalBlock(scope: !3537, file: !3, line: 1166, column: 122)
!3551 = !DILocation(line: 1166, column: 124, scope: !3550, atomGroup: 4, atomRank: 1)
!3552 = !DILocation(line: 1166, column: 151, scope: !3553)
!3553 = distinct !DILexicalBlock(scope: !3537, file: !3, line: 1166, column: 148)
!3554 = !DILocation(line: 1166, column: 159, scope: !3553, atomGroup: 6, atomRank: 2)
!3555 = !DILocation(line: 1166, column: 159, scope: !3553, atomGroup: 6, atomRank: 1)
!3556 = !DILocation(line: 1166, column: 176, scope: !3557)
!3557 = distinct !DILexicalBlock(scope: !3553, file: !3, line: 1166, column: 164)
!3558 = !DILocation(line: 1166, column: 176, scope: !3557, atomGroup: 7, atomRank: 3)
!3559 = !DILocation(line: 1166, column: 173, scope: !3557, atomGroup: 7, atomRank: 2)
!3560 = !DILocation(line: 1166, column: 166, scope: !3557, atomGroup: 7, atomRank: 1)
!3561 = !DILocation(line: 1166, scope: !3537, atomGroup: 2, atomRank: 1)
!3562 = !DILocation(line: 1166, column: 196, scope: !3537, atomGroup: 9, atomRank: 1)
!3563 = distinct !DISubprogram(name: "BtlStage_GetList50", scope: !3, file: !3, line: 1167, type: !3538, scopeLine: 1167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3564, keyInstructions: true)
!3564 = !{!3565}
!3565 = !DILocalVariable(name: "d", scope: !3563, file: !3, line: 1167, type: !190)
!3566 = !DILocation(line: 1167, column: 67, scope: !3567)
!3567 = distinct !DILexicalBlock(scope: !3563, file: !3, line: 1167, column: 67)
!3568 = !DILocation(line: 1167, column: 77, scope: !3567, atomGroup: 1, atomRank: 2)
!3569 = !DILocation(line: 1167, column: 77, scope: !3567, atomGroup: 1, atomRank: 1)
!3570 = !DILocation(line: 1167, column: 112, scope: !3563)
!3571 = !DILocation(line: 1167, column: 112, scope: !3563, atomGroup: 3, atomRank: 2)
!3572 = !DILocation(line: 0, scope: !3563)
!3573 = !DILocation(line: 1167, column: 124, scope: !3574, atomGroup: 4, atomRank: 2)
!3574 = distinct !DILexicalBlock(scope: !3563, file: !3, line: 1167, column: 122)
!3575 = !DILocation(line: 1167, column: 124, scope: !3574, atomGroup: 4, atomRank: 1)
!3576 = !DILocation(line: 1167, column: 151, scope: !3577)
!3577 = distinct !DILexicalBlock(scope: !3563, file: !3, line: 1167, column: 148)
!3578 = !DILocation(line: 1167, column: 159, scope: !3577, atomGroup: 6, atomRank: 2)
!3579 = !DILocation(line: 1167, column: 159, scope: !3577, atomGroup: 6, atomRank: 1)
!3580 = !DILocation(line: 1167, column: 176, scope: !3581)
!3581 = distinct !DILexicalBlock(scope: !3577, file: !3, line: 1167, column: 164)
!3582 = !DILocation(line: 1167, column: 176, scope: !3581, atomGroup: 7, atomRank: 3)
!3583 = !DILocation(line: 1167, column: 173, scope: !3581, atomGroup: 7, atomRank: 2)
!3584 = !DILocation(line: 1167, column: 166, scope: !3581, atomGroup: 7, atomRank: 1)
!3585 = !DILocation(line: 1167, scope: !3563, atomGroup: 2, atomRank: 1)
!3586 = !DILocation(line: 1167, column: 196, scope: !3563, atomGroup: 9, atomRank: 1)
!3587 = distinct !DISubprogram(name: "BtlStage_GetList90", scope: !3, file: !3, line: 1168, type: !3538, scopeLine: 1168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3588, keyInstructions: true)
!3588 = !{!3589}
!3589 = !DILocalVariable(name: "d", scope: !3587, file: !3, line: 1168, type: !190)
!3590 = !DILocation(line: 1168, column: 67, scope: !3591)
!3591 = distinct !DILexicalBlock(scope: !3587, file: !3, line: 1168, column: 67)
!3592 = !DILocation(line: 1168, column: 77, scope: !3591, atomGroup: 1, atomRank: 2)
!3593 = !DILocation(line: 1168, column: 77, scope: !3591, atomGroup: 1, atomRank: 1)
!3594 = !DILocation(line: 1168, column: 112, scope: !3587)
!3595 = !DILocation(line: 1168, column: 112, scope: !3587, atomGroup: 3, atomRank: 2)
!3596 = !DILocation(line: 0, scope: !3587)
!3597 = !DILocation(line: 1168, column: 124, scope: !3598, atomGroup: 4, atomRank: 2)
!3598 = distinct !DILexicalBlock(scope: !3587, file: !3, line: 1168, column: 122)
!3599 = !DILocation(line: 1168, column: 124, scope: !3598, atomGroup: 4, atomRank: 1)
!3600 = !DILocation(line: 1168, column: 151, scope: !3601)
!3601 = distinct !DILexicalBlock(scope: !3587, file: !3, line: 1168, column: 148)
!3602 = !DILocation(line: 1168, column: 159, scope: !3601, atomGroup: 6, atomRank: 2)
!3603 = !DILocation(line: 1168, column: 159, scope: !3601, atomGroup: 6, atomRank: 1)
!3604 = !DILocation(line: 1168, column: 176, scope: !3605)
!3605 = distinct !DILexicalBlock(scope: !3601, file: !3, line: 1168, column: 164)
!3606 = !DILocation(line: 1168, column: 176, scope: !3605, atomGroup: 7, atomRank: 3)
!3607 = !DILocation(line: 1168, column: 173, scope: !3605, atomGroup: 7, atomRank: 2)
!3608 = !DILocation(line: 1168, column: 166, scope: !3605, atomGroup: 7, atomRank: 1)
!3609 = !DILocation(line: 1168, scope: !3587, atomGroup: 2, atomRank: 1)
!3610 = !DILocation(line: 1168, column: 196, scope: !3587, atomGroup: 9, atomRank: 1)
!3611 = distinct !DISubprogram(name: "BtlStage_GetListA0", scope: !3, file: !3, line: 1169, type: !3538, scopeLine: 1169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3612, keyInstructions: true)
!3612 = !{!3613}
!3613 = !DILocalVariable(name: "d", scope: !3611, file: !3, line: 1169, type: !190)
!3614 = !DILocation(line: 1169, column: 67, scope: !3615)
!3615 = distinct !DILexicalBlock(scope: !3611, file: !3, line: 1169, column: 67)
!3616 = !DILocation(line: 1169, column: 77, scope: !3615, atomGroup: 1, atomRank: 2)
!3617 = !DILocation(line: 1169, column: 77, scope: !3615, atomGroup: 1, atomRank: 1)
!3618 = !DILocation(line: 1169, column: 112, scope: !3611)
!3619 = !DILocation(line: 1169, column: 112, scope: !3611, atomGroup: 3, atomRank: 2)
!3620 = !DILocation(line: 0, scope: !3611)
!3621 = !DILocation(line: 1169, column: 124, scope: !3622, atomGroup: 4, atomRank: 2)
!3622 = distinct !DILexicalBlock(scope: !3611, file: !3, line: 1169, column: 122)
!3623 = !DILocation(line: 1169, column: 124, scope: !3622, atomGroup: 4, atomRank: 1)
!3624 = !DILocation(line: 1169, column: 151, scope: !3625)
!3625 = distinct !DILexicalBlock(scope: !3611, file: !3, line: 1169, column: 148)
!3626 = !DILocation(line: 1169, column: 159, scope: !3625, atomGroup: 6, atomRank: 2)
!3627 = !DILocation(line: 1169, column: 159, scope: !3625, atomGroup: 6, atomRank: 1)
!3628 = !DILocation(line: 1169, column: 176, scope: !3629)
!3629 = distinct !DILexicalBlock(scope: !3625, file: !3, line: 1169, column: 164)
!3630 = !DILocation(line: 1169, column: 176, scope: !3629, atomGroup: 7, atomRank: 3)
!3631 = !DILocation(line: 1169, column: 173, scope: !3629, atomGroup: 7, atomRank: 2)
!3632 = !DILocation(line: 1169, column: 166, scope: !3629, atomGroup: 7, atomRank: 1)
!3633 = !DILocation(line: 1169, scope: !3611, atomGroup: 2, atomRank: 1)
!3634 = !DILocation(line: 1169, column: 196, scope: !3611, atomGroup: 9, atomRank: 1)
!3635 = distinct !DISubprogram(name: "BtlStage_GetList98", scope: !3, file: !3, line: 1170, type: !3538, scopeLine: 1170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3636, keyInstructions: true)
!3636 = !{!3637}
!3637 = !DILocalVariable(name: "d", scope: !3635, file: !3, line: 1170, type: !190)
!3638 = !DILocation(line: 1170, column: 67, scope: !3639)
!3639 = distinct !DILexicalBlock(scope: !3635, file: !3, line: 1170, column: 67)
!3640 = !DILocation(line: 1170, column: 77, scope: !3639, atomGroup: 1, atomRank: 2)
!3641 = !DILocation(line: 1170, column: 77, scope: !3639, atomGroup: 1, atomRank: 1)
!3642 = !DILocation(line: 1170, column: 112, scope: !3635)
!3643 = !DILocation(line: 1170, column: 112, scope: !3635, atomGroup: 3, atomRank: 2)
!3644 = !DILocation(line: 0, scope: !3635)
!3645 = !DILocation(line: 1170, column: 124, scope: !3646, atomGroup: 4, atomRank: 2)
!3646 = distinct !DILexicalBlock(scope: !3635, file: !3, line: 1170, column: 122)
!3647 = !DILocation(line: 1170, column: 124, scope: !3646, atomGroup: 4, atomRank: 1)
!3648 = !DILocation(line: 1170, column: 151, scope: !3649)
!3649 = distinct !DILexicalBlock(scope: !3635, file: !3, line: 1170, column: 148)
!3650 = !DILocation(line: 1170, column: 159, scope: !3649, atomGroup: 6, atomRank: 2)
!3651 = !DILocation(line: 1170, column: 159, scope: !3649, atomGroup: 6, atomRank: 1)
!3652 = !DILocation(line: 1170, column: 176, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !3649, file: !3, line: 1170, column: 164)
!3654 = !DILocation(line: 1170, column: 176, scope: !3653, atomGroup: 7, atomRank: 3)
!3655 = !DILocation(line: 1170, column: 173, scope: !3653, atomGroup: 7, atomRank: 2)
!3656 = !DILocation(line: 1170, column: 166, scope: !3653, atomGroup: 7, atomRank: 1)
!3657 = !DILocation(line: 1170, scope: !3635, atomGroup: 2, atomRank: 1)
!3658 = !DILocation(line: 1170, column: 196, scope: !3635, atomGroup: 9, atomRank: 1)
!3659 = distinct !DISubprogram(name: "BtlStage_GetList60", scope: !3, file: !3, line: 1171, type: !3538, scopeLine: 1171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3660, keyInstructions: true)
!3660 = !{!3661}
!3661 = !DILocalVariable(name: "d", scope: !3659, file: !3, line: 1171, type: !190)
!3662 = !DILocation(line: 1171, column: 67, scope: !3663)
!3663 = distinct !DILexicalBlock(scope: !3659, file: !3, line: 1171, column: 67)
!3664 = !DILocation(line: 1171, column: 77, scope: !3663, atomGroup: 1, atomRank: 2)
!3665 = !DILocation(line: 1171, column: 77, scope: !3663, atomGroup: 1, atomRank: 1)
!3666 = !DILocation(line: 1171, column: 112, scope: !3659)
!3667 = !DILocation(line: 1171, column: 112, scope: !3659, atomGroup: 3, atomRank: 2)
!3668 = !DILocation(line: 0, scope: !3659)
!3669 = !DILocation(line: 1171, column: 124, scope: !3670, atomGroup: 4, atomRank: 2)
!3670 = distinct !DILexicalBlock(scope: !3659, file: !3, line: 1171, column: 122)
!3671 = !DILocation(line: 1171, column: 124, scope: !3670, atomGroup: 4, atomRank: 1)
!3672 = !DILocation(line: 1171, column: 151, scope: !3673)
!3673 = distinct !DILexicalBlock(scope: !3659, file: !3, line: 1171, column: 148)
!3674 = !DILocation(line: 1171, column: 159, scope: !3673, atomGroup: 6, atomRank: 2)
!3675 = !DILocation(line: 1171, column: 159, scope: !3673, atomGroup: 6, atomRank: 1)
!3676 = !DILocation(line: 1171, column: 176, scope: !3677)
!3677 = distinct !DILexicalBlock(scope: !3673, file: !3, line: 1171, column: 164)
!3678 = !DILocation(line: 1171, column: 176, scope: !3677, atomGroup: 7, atomRank: 3)
!3679 = !DILocation(line: 1171, column: 173, scope: !3677, atomGroup: 7, atomRank: 2)
!3680 = !DILocation(line: 1171, column: 166, scope: !3677, atomGroup: 7, atomRank: 1)
!3681 = !DILocation(line: 1171, scope: !3659, atomGroup: 2, atomRank: 1)
!3682 = !DILocation(line: 1171, column: 196, scope: !3659, atomGroup: 9, atomRank: 1)
!3683 = distinct !DISubprogram(name: "BtlStage_GetList68", scope: !3, file: !3, line: 1172, type: !3538, scopeLine: 1172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3684, keyInstructions: true)
!3684 = !{!3685}
!3685 = !DILocalVariable(name: "d", scope: !3683, file: !3, line: 1172, type: !190)
!3686 = !DILocation(line: 1172, column: 67, scope: !3687)
!3687 = distinct !DILexicalBlock(scope: !3683, file: !3, line: 1172, column: 67)
!3688 = !DILocation(line: 1172, column: 77, scope: !3687, atomGroup: 1, atomRank: 2)
!3689 = !DILocation(line: 1172, column: 77, scope: !3687, atomGroup: 1, atomRank: 1)
!3690 = !DILocation(line: 1172, column: 112, scope: !3683)
!3691 = !DILocation(line: 1172, column: 112, scope: !3683, atomGroup: 3, atomRank: 2)
!3692 = !DILocation(line: 0, scope: !3683)
!3693 = !DILocation(line: 1172, column: 124, scope: !3694, atomGroup: 4, atomRank: 2)
!3694 = distinct !DILexicalBlock(scope: !3683, file: !3, line: 1172, column: 122)
!3695 = !DILocation(line: 1172, column: 124, scope: !3694, atomGroup: 4, atomRank: 1)
!3696 = !DILocation(line: 1172, column: 151, scope: !3697)
!3697 = distinct !DILexicalBlock(scope: !3683, file: !3, line: 1172, column: 148)
!3698 = !DILocation(line: 1172, column: 159, scope: !3697, atomGroup: 6, atomRank: 2)
!3699 = !DILocation(line: 1172, column: 159, scope: !3697, atomGroup: 6, atomRank: 1)
!3700 = !DILocation(line: 1172, column: 176, scope: !3701)
!3701 = distinct !DILexicalBlock(scope: !3697, file: !3, line: 1172, column: 164)
!3702 = !DILocation(line: 1172, column: 176, scope: !3701, atomGroup: 7, atomRank: 3)
!3703 = !DILocation(line: 1172, column: 173, scope: !3701, atomGroup: 7, atomRank: 2)
!3704 = !DILocation(line: 1172, column: 166, scope: !3701, atomGroup: 7, atomRank: 1)
!3705 = !DILocation(line: 1172, scope: !3683, atomGroup: 2, atomRank: 1)
!3706 = !DILocation(line: 1172, column: 196, scope: !3683, atomGroup: 9, atomRank: 1)
!3707 = distinct !DISubprogram(name: "BtlStage_GetList58", scope: !3, file: !3, line: 1173, type: !3538, scopeLine: 1173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3708, keyInstructions: true)
!3708 = !{!3709}
!3709 = !DILocalVariable(name: "d", scope: !3707, file: !3, line: 1173, type: !190)
!3710 = !DILocation(line: 1173, column: 67, scope: !3711)
!3711 = distinct !DILexicalBlock(scope: !3707, file: !3, line: 1173, column: 67)
!3712 = !DILocation(line: 1173, column: 77, scope: !3711, atomGroup: 1, atomRank: 2)
!3713 = !DILocation(line: 1173, column: 77, scope: !3711, atomGroup: 1, atomRank: 1)
!3714 = !DILocation(line: 1173, column: 112, scope: !3707)
!3715 = !DILocation(line: 1173, column: 112, scope: !3707, atomGroup: 3, atomRank: 2)
!3716 = !DILocation(line: 0, scope: !3707)
!3717 = !DILocation(line: 1173, column: 124, scope: !3718, atomGroup: 4, atomRank: 2)
!3718 = distinct !DILexicalBlock(scope: !3707, file: !3, line: 1173, column: 122)
!3719 = !DILocation(line: 1173, column: 124, scope: !3718, atomGroup: 4, atomRank: 1)
!3720 = !DILocation(line: 1173, column: 151, scope: !3721)
!3721 = distinct !DILexicalBlock(scope: !3707, file: !3, line: 1173, column: 148)
!3722 = !DILocation(line: 1173, column: 159, scope: !3721, atomGroup: 6, atomRank: 2)
!3723 = !DILocation(line: 1173, column: 159, scope: !3721, atomGroup: 6, atomRank: 1)
!3724 = !DILocation(line: 1173, column: 176, scope: !3725)
!3725 = distinct !DILexicalBlock(scope: !3721, file: !3, line: 1173, column: 164)
!3726 = !DILocation(line: 1173, column: 176, scope: !3725, atomGroup: 7, atomRank: 3)
!3727 = !DILocation(line: 1173, column: 173, scope: !3725, atomGroup: 7, atomRank: 2)
!3728 = !DILocation(line: 1173, column: 166, scope: !3725, atomGroup: 7, atomRank: 1)
!3729 = !DILocation(line: 1173, scope: !3707, atomGroup: 2, atomRank: 1)
!3730 = !DILocation(line: 1173, column: 196, scope: !3707, atomGroup: 9, atomRank: 1)
!3731 = distinct !DISubprogram(name: "BtlStage_GetLightColors", scope: !3, file: !3, line: 1174, type: !3538, scopeLine: 1174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3732, keyInstructions: true)
!3732 = !{!3733}
!3733 = !DILocalVariable(name: "d", scope: !3731, file: !3, line: 1174, type: !190)
!3734 = !DILocation(line: 1174, column: 72, scope: !3735)
!3735 = distinct !DILexicalBlock(scope: !3731, file: !3, line: 1174, column: 72)
!3736 = !DILocation(line: 1174, column: 82, scope: !3735, atomGroup: 1, atomRank: 2)
!3737 = !DILocation(line: 1174, column: 82, scope: !3735, atomGroup: 1, atomRank: 1)
!3738 = !DILocation(line: 1174, column: 117, scope: !3731)
!3739 = !DILocation(line: 1174, column: 117, scope: !3731, atomGroup: 3, atomRank: 2)
!3740 = !DILocation(line: 0, scope: !3731)
!3741 = !DILocation(line: 1174, column: 129, scope: !3742, atomGroup: 4, atomRank: 2)
!3742 = distinct !DILexicalBlock(scope: !3731, file: !3, line: 1174, column: 127)
!3743 = !DILocation(line: 1174, column: 129, scope: !3742, atomGroup: 4, atomRank: 1)
!3744 = !DILocation(line: 1174, column: 156, scope: !3745)
!3745 = distinct !DILexicalBlock(scope: !3731, file: !3, line: 1174, column: 153)
!3746 = !DILocation(line: 1174, column: 164, scope: !3745, atomGroup: 6, atomRank: 2)
!3747 = !DILocation(line: 1174, column: 164, scope: !3745, atomGroup: 6, atomRank: 1)
!3748 = !DILocation(line: 1174, column: 181, scope: !3749)
!3749 = distinct !DILexicalBlock(scope: !3745, file: !3, line: 1174, column: 169)
!3750 = !DILocation(line: 1174, column: 181, scope: !3749, atomGroup: 7, atomRank: 3)
!3751 = !DILocation(line: 1174, column: 178, scope: !3749, atomGroup: 7, atomRank: 2)
!3752 = !DILocation(line: 1174, column: 171, scope: !3749, atomGroup: 7, atomRank: 1)
!3753 = !DILocation(line: 1174, scope: !3731, atomGroup: 2, atomRank: 1)
!3754 = !DILocation(line: 1174, column: 201, scope: !3731, atomGroup: 9, atomRank: 1)
!3755 = distinct !DISubprogram(name: "BtlStage_GetList80", scope: !3, file: !3, line: 1175, type: !3538, scopeLine: 1175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3756, keyInstructions: true)
!3756 = !{!3757}
!3757 = !DILocalVariable(name: "d", scope: !3755, file: !3, line: 1175, type: !190)
!3758 = !DILocation(line: 1175, column: 67, scope: !3759)
!3759 = distinct !DILexicalBlock(scope: !3755, file: !3, line: 1175, column: 67)
!3760 = !DILocation(line: 1175, column: 77, scope: !3759, atomGroup: 1, atomRank: 2)
!3761 = !DILocation(line: 1175, column: 77, scope: !3759, atomGroup: 1, atomRank: 1)
!3762 = !DILocation(line: 1175, column: 112, scope: !3755)
!3763 = !DILocation(line: 1175, column: 112, scope: !3755, atomGroup: 3, atomRank: 2)
!3764 = !DILocation(line: 0, scope: !3755)
!3765 = !DILocation(line: 1175, column: 124, scope: !3766, atomGroup: 4, atomRank: 2)
!3766 = distinct !DILexicalBlock(scope: !3755, file: !3, line: 1175, column: 122)
!3767 = !DILocation(line: 1175, column: 124, scope: !3766, atomGroup: 4, atomRank: 1)
!3768 = !DILocation(line: 1175, column: 151, scope: !3769)
!3769 = distinct !DILexicalBlock(scope: !3755, file: !3, line: 1175, column: 148)
!3770 = !DILocation(line: 1175, column: 159, scope: !3769, atomGroup: 6, atomRank: 2)
!3771 = !DILocation(line: 1175, column: 159, scope: !3769, atomGroup: 6, atomRank: 1)
!3772 = !DILocation(line: 1175, column: 176, scope: !3773)
!3773 = distinct !DILexicalBlock(scope: !3769, file: !3, line: 1175, column: 164)
!3774 = !DILocation(line: 1175, column: 176, scope: !3773, atomGroup: 7, atomRank: 3)
!3775 = !DILocation(line: 1175, column: 173, scope: !3773, atomGroup: 7, atomRank: 2)
!3776 = !DILocation(line: 1175, column: 166, scope: !3773, atomGroup: 7, atomRank: 1)
!3777 = !DILocation(line: 1175, scope: !3755, atomGroup: 2, atomRank: 1)
!3778 = !DILocation(line: 1175, column: 196, scope: !3755, atomGroup: 9, atomRank: 1)
!3779 = distinct !DISubprogram(name: "Port_AssistSafePoint", scope: !3, file: !3, line: 1179, type: !3780, scopeLine: 1179, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3782, keyInstructions: true)
!3780 = !DISubroutineType(types: !3781)
!3781 = !{!6, !6, !594}
!3782 = !{!3783, !3784, !3785, !3786, !3787, !3788, !3789, !3790, !3791, !3792, !3793, !3794}
!3783 = !DILocalVariable(name: "who", arg: 1, scope: !3779, file: !3, line: 1179, type: !6)
!3784 = !DILocalVariable(name: "point", arg: 2, scope: !3779, file: !3, line: 1179, type: !594)
!3785 = !DILocalVariable(name: "probe", scope: !3779, file: !3, line: 1180, type: !10)
!3786 = !DILocalVariable(name: "hit", scope: !3779, file: !3, line: 1180, type: !309)
!3787 = !DILocalVariable(name: "zone", scope: !3779, file: !3, line: 1180, type: !6)
!3788 = !DILocalVariable(name: "j", scope: !3779, file: !3, line: 1180, type: !6)
!3789 = !DILocalVariable(name: "hasFloor", scope: !3779, file: !3, line: 1180, type: !6)
!3790 = !DILocalVariable(name: "radius", scope: !3779, file: !3, line: 1180, type: !22)
!3791 = !DILocalVariable(name: "body", scope: !3779, file: !3, line: 1180, type: !22)
!3792 = !DILocalVariable(name: "top", scope: !3779, file: !3, line: 1180, type: !22)
!3793 = !DILocalVariable(name: "bottom", scope: !3779, file: !3, line: 1180, type: !22)
!3794 = !DILocalVariable(name: "len", scope: !3779, file: !3, line: 1180, type: !22)
!3795 = distinct !DIAssignID()
!3796 = !DILocation(line: 0, scope: !3779)
!3797 = distinct !DIAssignID()
!3798 = !DILocation(line: 1180, column: 2, scope: !3779)
!3799 = !DILocation(line: 1180, column: 13, scope: !3779)
!3800 = !DILocation(line: 1182, column: 6, scope: !3801)
!3801 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1182, column: 5)
!3802 = !DILocation(line: 1182, column: 6, scope: !3801, atomGroup: 1, atomRank: 2)
!3803 = !DILocation(line: 1182, column: 5, scope: !3801, atomGroup: 1, atomRank: 1)
!3804 = !DILocation(line: 1183, column: 23, scope: !3805)
!3805 = distinct !DILexicalBlock(scope: !3806, file: !3, line: 1183, column: 21)
!3806 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1183, column: 2)
!3807 = !DILocation(line: 1183, column: 41, scope: !3805, atomGroup: 6, atomRank: 1)
!3808 = !DILocation(line: 1183, column: 41, scope: !3805, atomGroup: 178, atomRank: 1)
!3809 = !DILocation(line: 1183, column: 41, scope: !3805, atomGroup: 182, atomRank: 1)
!3810 = !DILocation(line: 1184, column: 28, scope: !3779)
!3811 = !DILocation(line: 1184, column: 7, scope: !3779, atomGroup: 11, atomRank: 2)
!3812 = !DILocation(line: 1184, column: 59, scope: !3779)
!3813 = !DILocation(line: 1184, column: 84, scope: !3779)
!3814 = !DILocation(line: 1184, column: 89, scope: !3779, atomGroup: 12, atomRank: 2)
!3815 = !DILocation(line: 1184, column: 97, scope: !3779, atomGroup: 13, atomRank: 2)
!3816 = !DILocation(line: 1184, column: 122, scope: !3779, atomGroup: 14, atomRank: 2)
!3817 = !DILocation(line: 1185, column: 11, scope: !3818, atomGroup: 15, atomRank: 2)
!3818 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1185, column: 5)
!3819 = !DILocation(line: 1185, column: 13, scope: !3818, atomGroup: 15, atomRank: 1)
!3820 = !DILocation(line: 1186, column: 17, scope: !3779)
!3821 = !DILocation(line: 1186, column: 25, scope: !3779)
!3822 = !DILocation(line: 1186, column: 35, scope: !3779)
!3823 = !DILocation(line: 1186, column: 43, scope: !3779)
!3824 = !DILocation(line: 1186, column: 34, scope: !3779)
!3825 = !DILocation(line: 1186, column: 6, scope: !3779, atomGroup: 21, atomRank: 2)
!3826 = !DILocation(line: 1186, column: 60, scope: !3827, atomGroup: 22, atomRank: 2)
!3827 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1186, column: 57)
!3828 = !DILocation(line: 1187, column: 10, scope: !3779, atomGroup: 25, atomRank: 2)
!3829 = !DILocation(line: 1187, column: 49, scope: !3779, atomGroup: 27, atomRank: 2)
!3830 = !DILocation(line: 1186, column: 60, scope: !3827, atomGroup: 22, atomRank: 1)
!3831 = !DILocation(line: 1186, column: 85, scope: !3832)
!3832 = distinct !DILexicalBlock(scope: !3827, file: !3, line: 1186, column: 68)
!3833 = !DILocation(line: 1186, column: 77, scope: !3832, atomGroup: 23, atomRank: 2)
!3834 = !DILocation(line: 1186, column: 77, scope: !3832, atomGroup: 23, atomRank: 1)
!3835 = !DILocation(line: 1186, column: 98, scope: !3832, atomGroup: 24, atomRank: 2)
!3836 = !DILocation(line: 1186, column: 98, scope: !3832, atomGroup: 24, atomRank: 1)
!3837 = !DILocation(line: 1186, column: 111, scope: !3832)
!3838 = !DILocation(line: 1187, column: 9, scope: !3779, atomGroup: 25, atomRank: 1)
!3839 = distinct !DIAssignID()
!3840 = !DILocation(line: 1187, column: 27, scope: !3779)
!3841 = !DILocation(line: 1187, column: 35, scope: !3779, atomGroup: 26, atomRank: 2)
!3842 = !DILocation(line: 1187, column: 25, scope: !3779)
!3843 = !DILocation(line: 1187, column: 26, scope: !3779, atomGroup: 26, atomRank: 1)
!3844 = distinct !DIAssignID()
!3845 = !DILocation(line: 1187, column: 47, scope: !3779)
!3846 = !DILocation(line: 1187, column: 48, scope: !3779, atomGroup: 27, atomRank: 1)
!3847 = distinct !DIAssignID()
!3848 = !DILocation(line: 1187, column: 64, scope: !3779)
!3849 = !DILocation(line: 1187, column: 65, scope: !3779, atomGroup: 28, atomRank: 1)
!3850 = distinct !DIAssignID()
!3851 = !DILocation(line: 1187, column: 68, scope: !3779)
!3852 = !DILocation(line: 1188, column: 7, scope: !3779, atomGroup: 29, atomRank: 2)
!3853 = !DILocation(line: 1189, column: 9, scope: !3854, atomGroup: 30, atomRank: 2)
!3854 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1189, column: 5)
!3855 = !DILocation(line: 1189, column: 9, scope: !3854, atomGroup: 30, atomRank: 1)
!3856 = !DILocation(line: 1191, column: 15, scope: !3779)
!3857 = !DILocation(line: 1191, column: 24, scope: !3779)
!3858 = !DILocation(line: 1191, column: 16, scope: !3779, atomGroup: 33, atomRank: 2)
!3859 = !DILocation(line: 1191, column: 25, scope: !3779, atomGroup: 33, atomRank: 1)
!3860 = !DILocation(line: 1192, column: 14, scope: !3861, atomGroup: 34, atomRank: 1)
!3861 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1192, column: 5)
!3862 = !DILocation(line: 1194, column: 5, scope: !3863)
!3863 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1194, column: 5)
!3864 = !DILocation(line: 1193, column: 13, scope: !3865, atomGroup: 37, atomRank: 1)
!3865 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1193, column: 5)
!3866 = !DILocation(line: 1193, column: 29, scope: !3865)
!3867 = !DILocation(line: 1193, column: 23, scope: !3865, atomGroup: 38, atomRank: 2)
!3868 = !DILocation(line: 1193, column: 13, scope: !3865, atomGroup: 38, atomRank: 1)
!3869 = !DILocation(line: 1193, column: 40, scope: !3865, atomGroup: 39, atomRank: 1)
!3870 = !DILocation(line: 1193, column: 32, scope: !3865)
!3871 = !DILocation(line: 1194, column: 17, scope: !3863)
!3872 = !DILocation(line: 1194, column: 13, scope: !3863, atomGroup: 40, atomRank: 2)
!3873 = !DILocation(line: 1194, column: 13, scope: !3863, atomGroup: 40, atomRank: 1)
!3874 = !DILocation(line: 1195, column: 20, scope: !3875)
!3875 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1195, column: 5)
!3876 = !DILocation(line: 1195, column: 13, scope: !3875, atomGroup: 42, atomRank: 2)
!3877 = !DILocation(line: 1195, column: 13, scope: !3875, atomGroup: 42, atomRank: 1)
!3878 = !DILocation(line: 1196, column: 13, scope: !3879, atomGroup: 44, atomRank: 1)
!3879 = distinct !DILexicalBlock(scope: !3779, file: !3, line: 1196, column: 5)
!3880 = !DILocation(line: 1196, column: 13, scope: !3879)
!3881 = !DILocation(line: 1196, column: 41, scope: !3779)
!3882 = !DILocation(line: 1196, column: 49, scope: !3779, atomGroup: 47, atomRank: 1)
!3883 = !DILocation(line: 1196, column: 52, scope: !3779, atomGroup: 48, atomRank: 1)
!3884 = !DILocation(line: 1197, column: 1, scope: !3779)
!3885 = !DILocation(line: 1197, column: 1, scope: !3779, atomGroup: 49, atomRank: 1)
!3886 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !3, file: !3, line: 1181, type: !3887, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3887 = !DISubroutineType(types: !3888)
!3888 = !{!22, !6}
!3889 = !DISubprogram(name: "Port_FighterObjId", scope: !3, file: !3, line: 1181, type: !1830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3890 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !26, file: !26, line: 291, type: !3044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3891 = !DISubprogram(name: "BtlStage_GetTop", scope: !26, file: !26, line: 292, type: !3044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3892 = !DISubprogram(name: "BtlStage_GetBottom", scope: !26, file: !26, line: 293, type: !3044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3893 = !DISubprogram(name: "Port_sqrtf", scope: !2374, file: !2374, line: 891, type: !3894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3894 = !DISubroutineType(types: !3895)
!3895 = !{!15, !15}
!3896 = distinct !DISubprogram(name: "Port_AssistPathBlocked", scope: !3, file: !3, line: 1198, type: !3897, scopeLine: 1198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !3899, keyInstructions: true)
!3897 = !DISubroutineType(types: !3898)
!3898 = !{!6, !1170, !1170}
!3899 = !{!3900, !3901, !3902, !3903, !3904, !3905, !3906}
!3900 = !DILocalVariable(name: "from", arg: 1, scope: !3896, file: !3, line: 1198, type: !1170)
!3901 = !DILocalVariable(name: "to", arg: 2, scope: !3896, file: !3, line: 1198, type: !1170)
!3902 = !DILocalVariable(name: "a", scope: !3896, file: !3, line: 1200, type: !10)
!3903 = !DILocalVariable(name: "b", scope: !3896, file: !3, line: 1200, type: !10)
!3904 = !DILocalVariable(name: "hit", scope: !3896, file: !3, line: 1200, type: !10)
!3905 = !DILocalVariable(name: "fraction", scope: !3896, file: !3, line: 1200, type: !22)
!3906 = !DILocalVariable(name: "object", scope: !3896, file: !3, line: 1200, type: !6)
!3907 = distinct !DIAssignID()
!3908 = !DILocation(line: 0, scope: !3896)
!3909 = distinct !DIAssignID()
!3910 = distinct !DIAssignID()
!3911 = distinct !DIAssignID()
!3912 = distinct !DIAssignID()
!3913 = !DILocation(line: 1200, column: 2, scope: !3896)
!3914 = !DILocation(line: 1200, column: 10, scope: !3896, atomGroup: 1, atomRank: 2)
!3915 = !DILocation(line: 1200, column: 9, scope: !3896, atomGroup: 1, atomRank: 1)
!3916 = distinct !DIAssignID()
!3917 = !DILocation(line: 1200, column: 9, scope: !3896)
!3918 = !DILocation(line: 1200, column: 18, scope: !3896)
!3919 = !DILocation(line: 1200, column: 25, scope: !3896, atomGroup: 1, atomRank: 2)
!3920 = distinct !DIAssignID()
!3921 = !DILocation(line: 1200, column: 40, scope: !3896)
!3922 = !DILocation(line: 1200, column: 40, scope: !3896, atomGroup: 1, atomRank: 2)
!3923 = distinct !DIAssignID()
!3924 = distinct !DIAssignID()
!3925 = !DILocation(line: 1200, column: 54, scope: !3896, atomGroup: 2, atomRank: 2)
!3926 = !DILocation(line: 1200, column: 53, scope: !3896, atomGroup: 2, atomRank: 1)
!3927 = distinct !DIAssignID()
!3928 = !DILocation(line: 1200, column: 53, scope: !3896)
!3929 = !DILocation(line: 1200, column: 60, scope: !3896)
!3930 = !DILocation(line: 1200, column: 65, scope: !3896, atomGroup: 2, atomRank: 2)
!3931 = distinct !DIAssignID()
!3932 = !DILocation(line: 1200, column: 80, scope: !3896)
!3933 = !DILocation(line: 1200, column: 80, scope: !3896, atomGroup: 2, atomRank: 2)
!3934 = distinct !DIAssignID()
!3935 = distinct !DIAssignID()
!3936 = !DILocation(line: 1200, column: 93, scope: !3896)
!3937 = !DILocation(line: 1200, column: 106, scope: !3896)
!3938 = !DILocation(line: 1202, column: 9, scope: !3896)
!3939 = !DILocation(line: 1202, column: 56, scope: !3896, atomGroup: 4, atomRank: 3)
!3940 = !DILocation(line: 1202, column: 56, scope: !3896, atomGroup: 4, atomRank: 2)
!3941 = !DILocation(line: 1203, column: 1, scope: !3896)
!3942 = !DILocation(line: 1202, column: 2, scope: !3896, atomGroup: 4, atomRank: 1)
!3943 = !DISubprogram(name: "BtlCam_TraceStage", scope: !3, file: !3, line: 1201, type: !3944, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3944 = !DISubroutineType(types: !3945)
!3945 = !{!6, !9, !9, !9, !594, !3946}
!3946 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!3947 = !DISubprogram(name: "__fpclassifyf", scope: !2374, file: !2374, line: 398, type: !3948, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3948 = !DISubroutineType(types: !3949)
!3949 = !{!8, !15}
!3950 = !DISubprogram(name: "Port_fabsf", scope: !2374, file: !2374, line: 192, type: !3894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3951 = !DISubprogram(name: "Port_Team", scope: !3, file: !3, line: 877, type: !1830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3952 = !DISubprogram(name: "BtlChar_GetCount", scope: !3, file: !3, line: 878, type: !641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3953 = !DISubprogram(name: "Mathf_Cos", scope: !3, file: !3, line: 881, type: !3954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3954 = !DISubroutineType(types: !3955)
!3955 = !{!22, !22}
!3956 = !DISubprogram(name: "Mathf_Sin", scope: !3, file: !3, line: 880, type: !3954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3957 = !DISubprogram(name: "Port_Dbg3", scope: !3, file: !3, line: 879, type: !3958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3958 = !DISubroutineType(types: !3959)
!3959 = !{null, !3960, !8, !8, !8, !8}
!3960 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3961, size: 64)
!3961 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !293)
!3962 = !DISubprogram(name: "PortStages_GrandTournamentIsland", scope: !3, file: !3, line: 890, type: !1834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3963 = !DISubprogram(name: "Battle_GetStage", scope: !3, file: !3, line: 890, type: !641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

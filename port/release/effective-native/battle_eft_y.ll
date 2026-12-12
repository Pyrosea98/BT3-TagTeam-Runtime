; ModuleID = '/src/src/battle/eft_y.c'
source_filename = "/src/src/battle/eft_y.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%union.EftYVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }
%union.EftYUv = type { %struct.anon.2 }
%struct.anon.2 = type { float, float }
%struct.EftYClipVtx = type { [48 x i8] }
%struct.EftYTex = type { i64, i64 }
%struct.EftYScr = type { i32, i32, i32, i32 }
%struct.EftYCol = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftQuad = type { %union.EftYVec, %union.EftYVec, %union.EftYVec, %union.EftYVec, %union.EftYVec, %union.EftYVec3, float, %union.EftYVec3, float, %union.EftYVec3, float, [4 x %union.EftYVec], [4 x %union.EftYUv], %union.EftYVec3, float, float, float, %union.EftYVec3, float, float, [2 x float], float, float, float, %union.EftYVec3, float, float, float, float, float, [2 x float], float, float, float, float, float, float, float, i32, i8, [3 x i8], i32, i32, [12 x i8] }
%union.EftYVec3 = type { %struct.anon.0 }
%struct.anon.0 = type { float, float, float }
%union.EftYPair = type { %struct.anon.1 }
%struct.anon.1 = type { float, float }
%struct.EftQuadArg = type { i32, i32, i32, i32, %union.EftYVec, %union.EftYVec, float, float, i32, i32 }

@__const.EftQuad_DrawAllSprite.tbl = private unnamed_addr constant [4 x [4 x i8]] [[4 x i8] c"\00\01\02\03", [4 x i8] c"\01\00\03\02", [4 x i8] c"\02\03\00\01", [4 x i8] c"\03\02\01\00"], align 16
@gEftQuadMgr = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftQuadClass = external global [6 x i32], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_StepAll(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !94 {
  %2 = alloca %union.EftYVec, align 16, !DIAssignID !410
    #dbg_assign(i1 poison, !388, !DIExpression(), !410, ptr %2, !DIExpression(), !411)
  %3 = alloca %union.EftYVec, align 16
  %4 = alloca %union.EftYVec, align 16
    #dbg_value(ptr %0, !387, !DIExpression(), !411)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !412
  %5 = load ptr addrspace(271), ptr %0, align 16, !dbg !413
    #dbg_value(ptr addrspace(271) %5, !389, !DIExpression(), !411)
    #dbg_value(float 0.000000e+00, !393, !DIExpression(), !411)
    #dbg_value(float 1.000000e+00, !394, !DIExpression(), !411)
  %6 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #12, !dbg !414
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !415
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !417
  %9 = load float, ptr %8, align 4, !dbg !417
  %10 = fcmp olt float %9, -1.000000e+00, !dbg !418
  br i1 %10, label %13, label %11, !dbg !419

11:                                               ; preds = %1
  %12 = fcmp ogt float %9, 1.000000e+00, !dbg !420
  br i1 %12, label %13, label %15, !dbg !422

13:                                               ; preds = %11, %1
  %14 = phi float [ -1.000000e+00, %1 ], [ 1.000000e+00, %11 ]
  store float %14, ptr %8, align 4, !dbg !411
  br label %15, !dbg !423

15:                                               ; preds = %13, %11
  %16 = phi float [ %9, %11 ], [ %14, %13 ], !dbg !424
  %17 = fneg float %16, !dbg !423
  %18 = call float @Mathf_Asin(float noundef %17) #12, !dbg !425
  %19 = call float @EftMath_WrapAngle(float noundef %18) #12, !dbg !426
    #dbg_value(float %19, !390, !DIExpression(), !411)
  %20 = load float, ptr %7, align 16, !dbg !427
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !428
  %22 = load float, ptr %21, align 8, !dbg !428
  %23 = call float @Port_atan2f(float noundef %20, float noundef %22) #12, !dbg !429
  %24 = call float @EftMath_WrapAngle(float noundef %23) #12, !dbg !430
    #dbg_value(float %24, !391, !DIExpression(), !411)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 968, !dbg !431
  %26 = load ptr addrspace(271), ptr %25, align 8, !dbg !432
    #dbg_value(ptr addrspace(271) %26, !392, !DIExpression(), !411)
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !433
  br i1 %27, label %477, label %28, !dbg !434

28:                                               ; preds = %15
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 544
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 564
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 536
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 540
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 964
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 956
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 120
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 577
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 92
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 972
  br label %40, !dbg !434

40:                                               ; preds = %28, %473
  %41 = phi ptr addrspace(271) [ %26, %28 ], [ %475, %473 ]
    #dbg_value(ptr addrspace(271) %41, !392, !DIExpression(), !411)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 340, !dbg !435
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !435
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 336, !dbg !436
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !436
  %46 = fcmp ult float %43, %45, !dbg !437
  %47 = fdiv float %43, %45, !dbg !438
  %48 = select i1 %46, float %47, float 1.000000e+00, !dbg !438
    #dbg_value(float %48, !395, !DIExpression(), !439)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 356, !dbg !440
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !440
  %51 = and i32 %50, 16, !dbg !441
  %52 = icmp eq i32 %51, 0, !dbg !442
  br i1 %52, label %53, label %419, !dbg !443

53:                                               ; preds = %40
    #dbg_value(float 0.000000e+00, !398, !DIExpression(), !444)
    #dbg_value(float 1.000000e+00, !401, !DIExpression(), !444)
  %54 = and i32 %50, 2048, !dbg !445
  %55 = icmp eq i32 %54, 0, !dbg !447
  br i1 %55, label %87, label %56, !dbg !448

56:                                               ; preds = %53
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 280, !dbg !449
  %58 = load float, ptr addrspace(271) %57, align 8, !dbg !449
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 284, !dbg !451
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !451
  %61 = fdiv float %58, %60, !dbg !452
  %62 = fcmp olt float %61, 0.000000e+00, !dbg !453
  br i1 %62, label %66, label %63, !dbg !454

63:                                               ; preds = %56
  %64 = fcmp ogt float %61, 1.000000e+00, !dbg !455
  br i1 %64, label %66, label %65, !dbg !456

65:                                               ; preds = %63
  br label %66, !dbg !457

66:                                               ; preds = %65, %63, %56
  %67 = phi float [ 0.000000e+00, %56 ], [ %61, %65 ], [ 1.000000e+00, %63 ], !dbg !458
    #dbg_value(float %67, !398, !DIExpression(), !444)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 276, !dbg !459
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !459
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 244, !dbg !460
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !460
  %72 = fmul float %67, %71, !dbg !461
  %73 = fadd float %69, %72, !dbg !462
    #dbg_value(float %73, !401, !DIExpression(), !444)
  %74 = and i32 %50, 4096, !dbg !463
  %75 = icmp eq i32 %74, 0, !dbg !465
  %76 = select i1 %75, float 1.000000e+00, float -1.000000e+00, !dbg !466
  %77 = fadd float %76, %58, !dbg !466
  store float %77, ptr addrspace(271) %57, align 8, !dbg !467
  %78 = fcmp olt float %77, 0.000000e+00, !dbg !468
  br i1 %78, label %84, label %79, !dbg !470

79:                                               ; preds = %66
  %80 = fcmp ugt float %60, %77, !dbg !471
  br i1 %80, label %87, label %81, !dbg !472

81:                                               ; preds = %79
  %82 = fcmp olt float %60, %77, !dbg !473
  %83 = select i1 %82, float %60, float %77, !dbg !475
  br label %84, !dbg !475

84:                                               ; preds = %66, %81
  %85 = phi float [ %83, %81 ], [ 0.000000e+00, %66 ], !dbg !476
  store float %85, ptr addrspace(271) %57, align 8, !dbg !477
  %86 = xor i32 %50, 4096, !dbg !478
  store i32 %86, ptr addrspace(271) %49, align 4, !dbg !479
  br label %87, !dbg !480

87:                                               ; preds = %79, %84, %53
  %88 = phi float [ %73, %84 ], [ %73, %79 ], [ 1.000000e+00, %53 ], !dbg !444
    #dbg_value(float %88, !401, !DIExpression(), !444)
  %89 = load float, ptr addrspace(271) %29, align 4, !dbg !481
  %90 = fcmp olt float %48, %89, !dbg !483
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 264, !dbg !484
  %92 = load float, ptr addrspace(271) %91, align 8, !dbg !484
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 316, !dbg !484
  %94 = select i1 %90, i32 268, i32 272
  %95 = select i1 %90, i32 320, i32 324
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 %94, !dbg !484
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !484
  %98 = fadd float %97, %92, !dbg !484
  store float %98, ptr addrspace(271) %91, align 8, !dbg !484
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 %95, !dbg !484
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !484
  %101 = load float, ptr addrspace(271) %93, align 4, !dbg !484
  %102 = fadd float %100, %101, !dbg !484
  store float %102, ptr addrspace(271) %93, align 4, !dbg !484
  %103 = fcmp olt float %98, 0.000000e+00, !dbg !485
  br i1 %103, label %104, label %106, !dbg !487

104:                                              ; preds = %87
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 264, !dbg !488
  store float 0.000000e+00, ptr addrspace(271) %105, align 8, !dbg !489
  br label %106, !dbg !491

106:                                              ; preds = %104, %87
  %107 = phi float [ 0.000000e+00, %104 ], [ %98, %87 ]
  %108 = fcmp olt float %102, 0.000000e+00, !dbg !492
  br i1 %108, label %109, label %111, !dbg !494

109:                                              ; preds = %106
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 316, !dbg !495
  store float 0.000000e+00, ptr addrspace(271) %110, align 4, !dbg !496
  br label %111, !dbg !498

111:                                              ; preds = %109, %106
  %112 = phi float [ 0.000000e+00, %109 ], [ %102, %106 ], !dbg !499
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 312, !dbg !500
  %114 = load float, ptr addrspace(271) %113, align 8, !dbg !500
  %115 = fmul float %114, %112, !dbg !501
  %116 = fmul float %88, %115, !dbg !502
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 308, !dbg !503
  store float %116, ptr addrspace(271) %117, align 4, !dbg !504
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 260, !dbg !505
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !505
  %120 = fmul float %119, %107, !dbg !506
    #dbg_value(float %120, !402, !DIExpression(), !444)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 224, !dbg !507
  %122 = load float, ptr addrspace(271) %121, align 16, !dbg !508
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 112, !dbg !509
  %124 = load float, ptr addrspace(271) %123, align 16, !dbg !510
  %125 = fadd float %122, %124, !dbg !511
  store float %125, ptr addrspace(271) %123, align 16, !dbg !512
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 228, !dbg !513
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !513
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 116, !dbg !514
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !515
  %130 = fadd float %127, %129, !dbg !516
  store float %130, ptr addrspace(271) %128, align 4, !dbg !517
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 232, !dbg !518
  %132 = load float, ptr addrspace(271) %131, align 8, !dbg !518
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 120, !dbg !519
  %134 = load float, ptr addrspace(271) %133, align 8, !dbg !520
  %135 = fadd float %132, %134, !dbg !521
  store float %135, ptr addrspace(271) %133, align 8, !dbg !522
  %136 = call float @EftMath_WrapAngle(float noundef %125) #12, !dbg !523
  store float %136, ptr addrspace(271) %123, align 16, !dbg !524
  %137 = load float, ptr addrspace(271) %128, align 4, !dbg !525
  %138 = call float @EftMath_WrapAngle(float noundef %137) #12, !dbg !526
  store float %138, ptr addrspace(271) %128, align 4, !dbg !527
  %139 = load float, ptr addrspace(271) %133, align 8, !dbg !528
  %140 = call float @EftMath_WrapAngle(float noundef %139) #12, !dbg !529
  store float %140, ptr addrspace(271) %133, align 8, !dbg !530
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 32, !dbg !531
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !532
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 48, !dbg !533
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !534
  call void @Vec3_Add(ptr noundef %142, ptr noundef %142, ptr noundef %144) #12, !dbg !535
  call void @Vec3_Scale(ptr noundef nonnull %2, ptr noundef %142, float noundef %120) #12, !dbg !536
  %145 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !537
  call void @Vec3_Add(ptr noundef %145, ptr noundef %145, ptr noundef nonnull %2) #12, !dbg !538
    #dbg_value(float 1.000000e+00, !403, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !539)
    #dbg_value(float 1.000000e+00, !403, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !539)
    #dbg_value(float 1.000000e+00, !403, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !539)
    #dbg_value(float 0.000000e+00, !405, !DIExpression(), !539)
  %146 = load i32, ptr addrspace(271) %30, align 4, !dbg !540
  %147 = and i32 %146, 128, !dbg !542
  %148 = icmp eq i32 %147, 0, !dbg !543
  br i1 %148, label %149, label %151, !dbg !544

149:                                              ; preds = %111
  %150 = load i32, ptr addrspace(271) %49, align 4, !dbg !545
  br label %225, !dbg !544

151:                                              ; preds = %111
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 304, !dbg !547
  %153 = load float, ptr addrspace(271) %152, align 16, !dbg !547
  %154 = fcmp ogt float %153, 0.000000e+00, !dbg !550
  br i1 %154, label %155, label %163, !dbg !551

155:                                              ; preds = %151
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 300, !dbg !552
  %157 = load float, ptr addrspace(271) %156, align 4, !dbg !552
  %158 = fdiv float %157, %153, !dbg !554
  %159 = fcmp olt float %158, 0.000000e+00, !dbg !555
  br i1 %159, label %163, label %160, !dbg !556

160:                                              ; preds = %155
  %161 = fcmp ogt float %158, 1.000000e+00, !dbg !557
  br i1 %161, label %163, label %162, !dbg !558

162:                                              ; preds = %160
  br label %163, !dbg !559

163:                                              ; preds = %151, %155, %160, %162
  %164 = phi float [ 1.000000e+00, %160 ], [ 0.000000e+00, %155 ], [ %158, %162 ], [ 1.000000e+00, %151 ], !dbg !560
    #dbg_value(float %164, !405, !DIExpression(), !539)
  %165 = load i32, ptr addrspace(271) %49, align 4, !dbg !561
  %166 = and i32 %165, 65536, !dbg !563
  %167 = icmp eq i32 %166, 0, !dbg !564
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 288, !dbg !565
  %169 = load float, ptr addrspace(271) %168, align 16, !dbg !565
  br i1 %167, label %175, label %170, !dbg !566

170:                                              ; preds = %163
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 248, !dbg !567
  %172 = load float, ptr addrspace(271) %171, align 8, !dbg !569
  %173 = fmul float %164, %172, !dbg !570
  %174 = fadd float %169, %173, !dbg !571
    #dbg_value(float %174, !403, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !539)
  br label %175, !dbg !572

175:                                              ; preds = %163, %170
  %176 = phi float [ %174, %170 ], [ %169, %163 ], !dbg !565
    #dbg_value(float %176, !403, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !539)
  %177 = and i32 %165, 131072, !dbg !573
  %178 = icmp eq i32 %177, 0, !dbg !575
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 292, !dbg !576
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !576
  br i1 %178, label %186, label %181, !dbg !577

181:                                              ; preds = %175
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 252, !dbg !578
  %183 = load float, ptr addrspace(271) %182, align 4, !dbg !578
  %184 = fmul float %164, %183, !dbg !580
  %185 = fadd float %180, %184, !dbg !581
    #dbg_value(float %185, !403, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !539)
  br label %186, !dbg !582

186:                                              ; preds = %175, %181
  %187 = phi float [ %185, %181 ], [ %180, %175 ], !dbg !576
    #dbg_value(float %187, !403, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !539)
  %188 = and i32 %165, 262144, !dbg !583
  %189 = icmp eq i32 %188, 0, !dbg !585
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 296, !dbg !586
  %191 = load float, ptr addrspace(271) %190, align 8, !dbg !586
  br i1 %189, label %197, label %192, !dbg !587

192:                                              ; preds = %186
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 256, !dbg !588
  %194 = load float, ptr addrspace(271) %193, align 8, !dbg !588
  %195 = fmul float %164, %194, !dbg !590
  %196 = fadd float %191, %195, !dbg !591
    #dbg_value(float %196, !403, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !539)
  br label %197, !dbg !592

197:                                              ; preds = %186, %192
  %198 = phi float [ %196, %192 ], [ %191, %186 ], !dbg !586
    #dbg_value(float %198, !403, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !539)
  %199 = fcmp olt float %176, 0.000000e+00, !dbg !593
  %200 = fcmp ogt float %176, 1.000000e+00, !dbg !594
  %201 = select i1 %200, float 1.000000e+00, float %176, !dbg !594
  %202 = select i1 %199, float 0.000000e+00, float %201, !dbg !594
    #dbg_value(float %202, !403, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !539)
  %203 = fcmp olt float %187, 0.000000e+00, !dbg !595
  %204 = fcmp ogt float %187, 1.000000e+00, !dbg !596
  %205 = select i1 %204, float 1.000000e+00, float %187, !dbg !596
  %206 = select i1 %203, float 0.000000e+00, float %205, !dbg !596
    #dbg_value(float %206, !403, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !539)
  %207 = fcmp olt float %198, 0.000000e+00, !dbg !597
  %208 = fcmp ogt float %198, 1.000000e+00, !dbg !598
  %209 = select i1 %208, float 1.000000e+00, float %198, !dbg !598
  %210 = select i1 %207, float 0.000000e+00, float %209, !dbg !598
    #dbg_value(float %210, !403, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !539)
  %211 = and i32 %165, 524288, !dbg !599
  %212 = icmp eq i32 %211, 0, !dbg !601
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 300, !dbg !602
  %214 = load float, ptr addrspace(271) %213, align 4, !dbg !602
  br i1 %212, label %215, label %220, !dbg !603

215:                                              ; preds = %197
  %216 = fadd float %214, 1.000000e+00, !dbg !604
  store float %216, ptr addrspace(271) %213, align 4, !dbg !606
  %217 = fcmp ugt float %153, %216, !dbg !607
  br i1 %217, label %225, label %218, !dbg !609

218:                                              ; preds = %215
  store float %153, ptr addrspace(271) %213, align 4, !dbg !610
  %219 = or disjoint i32 %165, 524288, !dbg !612
  store i32 %219, ptr addrspace(271) %49, align 4, !dbg !613
  br label %225, !dbg !614

220:                                              ; preds = %197
  %221 = fadd float %214, -1.000000e+00, !dbg !615
  store float %221, ptr addrspace(271) %213, align 4, !dbg !617
  %222 = fcmp ugt float %221, 0.000000e+00, !dbg !618
  br i1 %222, label %225, label %223, !dbg !620

223:                                              ; preds = %220
  store float 0.000000e+00, ptr addrspace(271) %213, align 4, !dbg !621
  %224 = and i32 %165, -524289, !dbg !623
  store i32 %224, ptr addrspace(271) %49, align 4, !dbg !624
  br label %225, !dbg !625

225:                                              ; preds = %149, %218, %215, %223, %220
  %226 = phi i32 [ %224, %223 ], [ %165, %220 ], [ %219, %218 ], [ %165, %215 ], [ %150, %149 ], !dbg !545
  %227 = phi float [ %210, %223 ], [ %210, %220 ], [ %210, %218 ], [ %210, %215 ], [ 1.000000e+00, %149 ], !dbg !539
  %228 = phi float [ %206, %223 ], [ %206, %220 ], [ %206, %218 ], [ %206, %215 ], [ 1.000000e+00, %149 ], !dbg !539
  %229 = phi float [ %202, %223 ], [ %202, %220 ], [ %202, %218 ], [ %202, %215 ], [ 1.000000e+00, %149 ], !dbg !539
    #dbg_value(float %229, !403, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !539)
    #dbg_value(float %228, !403, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !539)
    #dbg_value(float %227, !403, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !539)
    #dbg_value(float 0.000000e+00, !406, !DIExpression(), !539)
  %230 = and i32 %226, 64, !dbg !626
  %231 = icmp eq i32 %230, 0, !dbg !627
  br i1 %231, label %232, label %277, !dbg !628

232:                                              ; preds = %225
  %233 = and i32 %226, 32768, !dbg !629
  %234 = icmp eq i32 %233, 0, !dbg !632
  br i1 %234, label %253, label %235, !dbg !633

235:                                              ; preds = %232
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 348, !dbg !634
  %237 = load float, ptr addrspace(271) %236, align 4, !dbg !634
  %238 = fcmp ole float %237, %48, !dbg !637
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 352
  %240 = load float, ptr addrspace(271) %239, align 16, !dbg !638
  %241 = fcmp olt float %48, %240
  %242 = select i1 %238, i1 %241, i1 false, !dbg !639
  br i1 %242, label %243, label %250, !dbg !639

243:                                              ; preds = %235
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 332, !dbg !640
  %245 = load float, ptr addrspace(271) %244, align 4, !dbg !640
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 328, !dbg !642
  %247 = load float, ptr addrspace(271) %246, align 8, !dbg !642
  %248 = fdiv float %245, %247, !dbg !643
    #dbg_value(float %248, !406, !DIExpression(), !539)
  %249 = fadd float %245, 1.000000e+00, !dbg !644
  store float %249, ptr addrspace(271) %244, align 4, !dbg !645
  br label %253, !dbg !646

250:                                              ; preds = %235
  %251 = fcmp ugt float %240, %48, !dbg !647
  br i1 %251, label %253, label %252, !dbg !649

252:                                              ; preds = %250
    #dbg_value(float 1.000000e+00, !406, !DIExpression(), !539)
  br label %253, !dbg !650

253:                                              ; preds = %232, %243, %252, %250
  %254 = phi float [ %248, %243 ], [ 1.000000e+00, %252 ], [ 0.000000e+00, %250 ], [ %48, %232 ], !dbg !539
    #dbg_value(float %254, !406, !DIExpression(), !539)
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 96, !dbg !652
  %256 = load float, ptr addrspace(271) %255, align 16, !dbg !653
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 80, !dbg !654
  %258 = load float, ptr addrspace(271) %257, align 16, !dbg !655
  %259 = fmul float %254, %258, !dbg !656
  %260 = fadd float %256, %259, !dbg !657
  %261 = fmul float %229, %260, !dbg !658
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 64, !dbg !659
  store float %261, ptr addrspace(271) %262, align 16, !dbg !660
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 100, !dbg !661
  %264 = load float, ptr addrspace(271) %263, align 4, !dbg !661
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 84, !dbg !662
  %266 = load float, ptr addrspace(271) %265, align 4, !dbg !662
  %267 = fmul float %254, %266, !dbg !663
  %268 = fadd float %264, %267, !dbg !664
  %269 = fmul float %228, %268, !dbg !665
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 68, !dbg !666
  store float %269, ptr addrspace(271) %270, align 4, !dbg !667
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 104, !dbg !668
  %272 = load float, ptr addrspace(271) %271, align 8, !dbg !668
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 88, !dbg !669
  %274 = load float, ptr addrspace(271) %273, align 8, !dbg !669
  %275 = fmul float %254, %274, !dbg !670
  %276 = fadd float %272, %275, !dbg !671
  br label %292, !dbg !672

277:                                              ; preds = %225
  %278 = load i32, ptr addrspace(271) %30, align 4, !dbg !673
  %279 = and i32 %278, 128, !dbg !675
  %280 = icmp eq i32 %279, 0, !dbg !676
  br i1 %280, label %296, label %281, !dbg !677

281:                                              ; preds = %277
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 96, !dbg !678
  %283 = load float, ptr addrspace(271) %282, align 16, !dbg !680
  %284 = fmul float %229, %283, !dbg !681
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 64, !dbg !682
  store float %284, ptr addrspace(271) %285, align 16, !dbg !683
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 100, !dbg !684
  %287 = load float, ptr addrspace(271) %286, align 4, !dbg !684
  %288 = fmul float %228, %287, !dbg !685
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 68, !dbg !686
  store float %288, ptr addrspace(271) %289, align 4, !dbg !687
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 104, !dbg !688
  %291 = load float, ptr addrspace(271) %290, align 8, !dbg !688
  br label %292, !dbg !689

292:                                              ; preds = %253, %281
  %293 = phi float [ %291, %281 ], [ %276, %253 ]
  %294 = fmul float %227, %293, !dbg !690
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 72, !dbg !690
  store float %294, ptr addrspace(271) %295, align 8, !dbg !690
  br label %296, !dbg !691

296:                                              ; preds = %292, %277
  %297 = load float, ptr addrspace(271) %31, align 4, !dbg !691
  %298 = fcmp olt float %48, %297, !dbg !693
  br i1 %298, label %299, label %308, !dbg !694

299:                                              ; preds = %296
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 236, !dbg !695
  %301 = load float, ptr addrspace(271) %300, align 4, !dbg !695
  %302 = fcmp ogt float %301, 0.000000e+00, !dbg !696
  br i1 %302, label %303, label %308, !dbg !697

303:                                              ; preds = %299
  %304 = load float, ptr addrspace(271) %42, align 4, !dbg !698
  %305 = fdiv float %304, %301, !dbg !700
    #dbg_value(float %305, !393, !DIExpression(), !411)
  %306 = fcmp ogt float %305, 1.000000e+00, !dbg !701
  br i1 %306, label %307, label %308, !dbg !703

307:                                              ; preds = %303
    #dbg_value(float 1.000000e+00, !393, !DIExpression(), !411)
  br label %308, !dbg !704

308:                                              ; preds = %296, %299, %303, %307
  %309 = phi float [ 1.000000e+00, %307 ], [ %305, %303 ], [ 1.000000e+00, %299 ], [ 1.000000e+00, %296 ], !dbg !706
    #dbg_value(float %309, !393, !DIExpression(), !411)
  %310 = load float, ptr addrspace(271) %32, align 4, !dbg !707
  %311 = fcmp ugt float %310, %48, !dbg !709
  br i1 %311, label %325, label %312, !dbg !710

312:                                              ; preds = %308
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 240, !dbg !711
  %314 = load float, ptr addrspace(271) %313, align 16, !dbg !711
  %315 = fcmp ogt float %314, 0.000000e+00, !dbg !712
  br i1 %315, label %316, label %325, !dbg !713

316:                                              ; preds = %312
  %317 = load float, ptr addrspace(271) %42, align 4, !dbg !714
  %318 = load float, ptr addrspace(271) %44, align 16, !dbg !716
  %319 = fsub float %318, %314, !dbg !717
  %320 = fsub float %317, %319, !dbg !718
  %321 = fdiv float %320, %314, !dbg !719
  %322 = fsub float 1.000000e+00, %321, !dbg !720
    #dbg_value(float %322, !393, !DIExpression(), !411)
  %323 = fcmp olt float %322, 0.000000e+00, !dbg !721
  br i1 %323, label %324, label %325, !dbg !723

324:                                              ; preds = %316
    #dbg_value(float 0.000000e+00, !393, !DIExpression(), !411)
  br label %325, !dbg !724

325:                                              ; preds = %316, %324, %312, %308
  %326 = phi float [ 0.000000e+00, %324 ], [ %322, %316 ], [ %309, %312 ], [ %309, %308 ], !dbg !444
    #dbg_value(float %326, !393, !DIExpression(), !411)
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 108, !dbg !726
  %328 = load float, ptr addrspace(271) %327, align 4, !dbg !726
  %329 = fmul float %326, %328, !dbg !727
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 64, !dbg !728
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 76, !dbg !729
  store float %329, ptr addrspace(271) %331, align 4, !dbg !730
  %332 = addrspacecast ptr addrspace(271) %330 to ptr, !dbg !731
  call void @Vec4_Clamp(ptr noundef %332, ptr noundef %332, float noundef 0.000000e+00, float noundef 2.550000e+02) #12, !dbg !732
  %333 = load i32, ptr %33, align 4, !dbg !733
  %334 = and i32 %333, 1024, !dbg !734
  %335 = icmp eq i32 %334, 0, !dbg !735
  br i1 %335, label %336, label %338, !dbg !736

336:                                              ; preds = %325
  %337 = load float, ptr addrspace(271) %42, align 4, !dbg !737
  br label %411, !dbg !736

338:                                              ; preds = %325
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 344, !dbg !738
  %340 = load float, ptr addrspace(271) %339, align 8, !dbg !739
  %341 = fptoui float %340 to i32, !dbg !740
  %342 = trunc i32 %341 to i8, !dbg !741
    #dbg_value(i8 %342, !407, !DIExpression(), !742)
  %343 = and i32 %341, 255, !dbg !743
  %344 = load i8, ptr %34, align 4, !dbg !745
  %345 = zext i8 %344 to i32, !dbg !746
  %346 = icmp samesign ult i32 %343, %345, !dbg !747
  %347 = select i1 %346, i8 %342, i8 0, !dbg !748
    #dbg_value(i8 %347, !407, !DIExpression(), !742)
  %348 = load i32, ptr addrspace(271) %30, align 4, !dbg !749
  %349 = and i32 %348, 4, !dbg !751
  %350 = icmp eq i32 %349, 0, !dbg !752
  br i1 %350, label %372, label %351, !dbg !753

351:                                              ; preds = %338
  %352 = load float, ptr addrspace(271) %131, align 8, !dbg !754
  %353 = fcmp olt float %352, 0.000000e+00, !dbg !755
  br i1 %353, label %354, label %372, !dbg !756

354:                                              ; preds = %351
  %355 = zext i8 %347 to i64, !dbg !757
  %356 = getelementptr inbounds nuw [4 x float], ptr %35, i64 %355, !dbg !757
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 8, !dbg !757
  %358 = load float, ptr %357, align 8, !dbg !759
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 192, !dbg !760
  store float %358, ptr addrspace(271) %359, align 16, !dbg !761
  %360 = getelementptr inbounds nuw i8, ptr %356, i64 4, !dbg !762
  %361 = load float, ptr %360, align 4, !dbg !763
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 196, !dbg !764
  store float %361, ptr addrspace(271) %362, align 4, !dbg !765
  %363 = load float, ptr %356, align 8, !dbg !766
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 200, !dbg !767
  store float %363, ptr addrspace(271) %364, align 8, !dbg !768
  %365 = load float, ptr %360, align 4, !dbg !769
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 204, !dbg !770
  store float %365, ptr addrspace(271) %366, align 4, !dbg !771
  %367 = load float, ptr %357, align 8, !dbg !772
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 208, !dbg !773
  store float %367, ptr addrspace(271) %368, align 16, !dbg !774
  %369 = getelementptr inbounds nuw i8, ptr %356, i64 12, !dbg !775
  %370 = load float, ptr %369, align 4, !dbg !776
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 212, !dbg !777
  store float %370, ptr addrspace(271) %371, align 4, !dbg !778
  br label %390, !dbg !779

372:                                              ; preds = %351, %338
  %373 = zext i8 %347 to i64, !dbg !780
  %374 = getelementptr inbounds nuw [4 x float], ptr %35, i64 %373, !dbg !780
  %375 = load float, ptr %374, align 8, !dbg !782
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 192, !dbg !783
  store float %375, ptr addrspace(271) %376, align 16, !dbg !784
  %377 = getelementptr inbounds nuw i8, ptr %374, i64 4, !dbg !785
  %378 = load float, ptr %377, align 4, !dbg !786
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 196, !dbg !787
  store float %378, ptr addrspace(271) %379, align 4, !dbg !788
  %380 = getelementptr inbounds nuw i8, ptr %374, i64 8, !dbg !789
  %381 = load float, ptr %380, align 8, !dbg !790
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 200, !dbg !791
  store float %381, ptr addrspace(271) %382, align 8, !dbg !792
  %383 = load float, ptr %377, align 4, !dbg !793
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 204, !dbg !794
  store float %383, ptr addrspace(271) %384, align 4, !dbg !795
  %385 = load float, ptr %374, align 8, !dbg !796
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 208, !dbg !797
  store float %385, ptr addrspace(271) %386, align 16, !dbg !798
  %387 = getelementptr inbounds nuw i8, ptr %374, i64 12, !dbg !799
  %388 = load float, ptr %387, align 4, !dbg !800
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 212, !dbg !801
  store float %388, ptr addrspace(271) %389, align 4, !dbg !802
  br label %390

390:                                              ; preds = %372, %354
  %391 = phi ptr [ %380, %372 ], [ %356, %354 ]
  %392 = phi ptr [ %387, %372 ], [ %369, %354 ]
  %393 = load float, ptr %391, align 8, !dbg !803
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 216, !dbg !803
  store float %393, ptr addrspace(271) %394, align 8, !dbg !803
  %395 = load float, ptr %392, align 4, !dbg !803
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 220, !dbg !803
  store float %395, ptr addrspace(271) %396, align 4, !dbg !803
  %397 = load float, ptr addrspace(271) %42, align 4, !dbg !804
  %398 = fptosi float %397 to i32, !dbg !806
  %399 = load i8, ptr addrspace(271) %36, align 1, !dbg !807
  %400 = zext i8 %399 to i32, !dbg !808
  %401 = srem i32 %398, %400, !dbg !809
  %402 = icmp eq i32 %401, 0, !dbg !810
  br i1 %402, label %403, label %411, !dbg !811

403:                                              ; preds = %390
  %404 = fadd float %340, 1.000000e+00, !dbg !812
  store float %404, ptr addrspace(271) %339, align 8, !dbg !814
  %405 = fptoui float %404 to i32, !dbg !815
  %406 = and i32 %405, 255, !dbg !817
  %407 = load i8, ptr %34, align 4, !dbg !818
  %408 = zext i8 %407 to i32, !dbg !819
  %409 = icmp samesign ult i32 %406, %408, !dbg !820
  %410 = select i1 %409, float %404, float 0.000000e+00, !dbg !821
  store float %410, ptr addrspace(271) %339, align 8, !dbg !822
  br label %411, !dbg !821

411:                                              ; preds = %336, %403, %390
  %412 = phi float [ %337, %336 ], [ %397, %403 ], [ %397, %390 ], !dbg !737
  %413 = fadd float %412, 1.000000e+00, !dbg !823
  store float %413, ptr addrspace(271) %42, align 4, !dbg !824
  %414 = load float, ptr addrspace(271) %44, align 16, !dbg !825
  %415 = fcmp ugt float %414, %413, !dbg !827
  br i1 %415, label %419, label %416, !dbg !828

416:                                              ; preds = %411
  %417 = load i32, ptr addrspace(271) %49, align 4, !dbg !829
  %418 = or i32 %417, 16, !dbg !831
  store i32 %418, ptr addrspace(271) %49, align 4, !dbg !832
  br label %419, !dbg !833

419:                                              ; preds = %411, %416, %40
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 76, !dbg !834
  %421 = load float, ptr addrspace(271) %420, align 4, !dbg !834
  %422 = fcmp ugt float %421, 0.000000e+00, !dbg !836
  br i1 %422, label %423, label %427, !dbg !837

423:                                              ; preds = %419
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 308, !dbg !838
  %425 = load float, ptr addrspace(271) %424, align 4, !dbg !838
  %426 = fcmp ugt float %425, 0.000000e+00, !dbg !839
  br i1 %426, label %430, label %427, !dbg !840

427:                                              ; preds = %423, %419
  %428 = load i32, ptr addrspace(271) %49, align 4, !dbg !841
  %429 = and i32 %428, -513, !dbg !843
  br label %442, !dbg !844

430:                                              ; preds = %423
  call void @Vu0Cur_Push() #12, !dbg !845
  call void @Vu0Cur_LoadIdentity() #12, !dbg !847
  %431 = load float, ptr %37, align 4, !dbg !848
  call void @Vu0Cur_ScaleDiagUniform(float noundef %431) #12, !dbg !849
  %432 = load i32, ptr %33, align 4, !dbg !850
  %433 = and i32 %432, 256, !dbg !852
  %434 = icmp eq i32 %433, 0, !dbg !853
  %435 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !854
  br i1 %434, label %438, label %436, !dbg !855

436:                                              ; preds = %430
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !856
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !858
  %p32fix.1 = addrspacecast ptr addrspace(271) %437 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !858
  call void @EftQuad_BuildCorners(ptr noundef %435, ptr noundef nonnull %0, ptr dead_on_return noundef nonnull %3, float noundef %19, float noundef %24) #13, !dbg !858
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !858
  br label %439, !dbg !859

438:                                              ; preds = %430
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !860
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) %38, i64 16, i1 false), !dbg !860
  call void @EftQuad_BuildCorners(ptr noundef %435, ptr noundef nonnull %0, ptr dead_on_return noundef nonnull %4, float noundef %19, float noundef %24) #13, !dbg !860
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !860
  br label %439

439:                                              ; preds = %438, %436
  call void @Vu0Cur_Pop() #12, !dbg !862
  %440 = load i32, ptr addrspace(271) %49, align 4, !dbg !863
  %441 = or i32 %440, 512, !dbg !864
  br label %442

442:                                              ; preds = %439, %427
  %443 = phi i32 [ %441, %439 ], [ %429, %427 ], !dbg !865
  store i32 %443, ptr addrspace(271) %49, align 4, !dbg !865
  %444 = and i32 %443, 16, !dbg !866
  %445 = icmp eq i32 %444, 0, !dbg !868
  br i1 %445, label %446, label %450, !dbg !869

446:                                              ; preds = %442
  %447 = load i32, ptr %33, align 4, !dbg !870
  %448 = and i32 %447, 32, !dbg !871
  %449 = icmp eq i32 %448, 0, !dbg !872
  br i1 %449, label %473, label %450, !dbg !873

450:                                              ; preds = %446, %442
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !874
    #dbg_value(ptr %25, !876, !DIExpression(), !888)
    #dbg_value(ptr %39, !883, !DIExpression(), !888)
    #dbg_value(ptr poison, !884, !DIExpression(), !888)
  %451 = load ptr addrspace(271), ptr %25, align 4, !dbg !890
    #dbg_value(ptr addrspace(271) %451, !886, !DIExpression(), !888)
  %452 = icmp eq ptr addrspace(271) %451, null, !dbg !891
  br i1 %452, label %473, label %453, !dbg !893

453:                                              ; preds = %450
  %454 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !894
    #dbg_value(ptr %454, !884, !DIExpression(), !888)
  %455 = getelementptr inbounds nuw i8, ptr %454, i64 368, !dbg !895
  %456 = load ptr addrspace(271), ptr %455, align 16, !dbg !896
    #dbg_value(ptr addrspace(271) %456, !885, !DIExpression(), !888)
  %457 = icmp eq ptr addrspace(271) %456, null, !dbg !897
  %458 = getelementptr inbounds nuw i8, ptr %454, i64 364, !dbg !899
  %459 = load ptr addrspace(271), ptr %458, align 4, !dbg !899
  br i1 %457, label %460, label %466, !dbg !900

460:                                              ; preds = %453
  %461 = addrspacecast ptr addrspace(271) %459 to ptr, !dbg !901
    #dbg_value(ptr %461, !884, !DIExpression(), !888)
  %462 = icmp eq ptr %461, null, !dbg !903
  br i1 %462, label %463, label %464, !dbg !905

463:                                              ; preds = %460
  store ptr addrspace(271) null, ptr %25, align 4, !dbg !906
  store ptr addrspace(271) null, ptr %39, align 4, !dbg !908
  br label %473, !dbg !909

464:                                              ; preds = %460
  store ptr addrspace(271) %459, ptr %25, align 4, !dbg !910
  %465 = getelementptr inbounds nuw i8, ptr %461, i64 368, !dbg !912
  store ptr addrspace(271) null, ptr %465, align 16, !dbg !913
  br label %473

466:                                              ; preds = %453
    #dbg_value(ptr addrspace(271) %459, !886, !DIExpression(), !888)
  %467 = icmp eq ptr addrspace(271) %459, null, !dbg !914
  br i1 %467, label %468, label %470, !dbg !917

468:                                              ; preds = %466
  store ptr addrspace(271) %456, ptr %39, align 4, !dbg !918
  %469 = getelementptr inbounds nuw i8, ptr addrspace(271) %456, i32 364, !dbg !920
  store ptr addrspace(271) null, ptr addrspace(271) %469, align 4, !dbg !921
  br label %473, !dbg !922

470:                                              ; preds = %466
    #dbg_value(ptr addrspace(271) %459, !887, !DIExpression(), !888)
    #dbg_value(ptr addrspace(271) %456, !886, !DIExpression(), !888)
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %459, i32 368, !dbg !923
  store ptr addrspace(271) %456, ptr addrspace(271) %471, align 16, !dbg !925
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %456, i32 364, !dbg !926
  store ptr addrspace(271) %459, ptr addrspace(271) %472, align 4, !dbg !927
  br label %473

473:                                              ; preds = %470, %468, %464, %463, %450, %446
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 364, !dbg !928
  %475 = load ptr addrspace(271), ptr addrspace(271) %474, align 4, !dbg !929
    #dbg_value(ptr addrspace(271) %475, !392, !DIExpression(), !411)
  %476 = icmp eq ptr addrspace(271) %475, null, !dbg !930
  br i1 %476, label %477, label %40, !dbg !931, !llvm.loop !932

477:                                              ; preds = %473, %15
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !935
  ret void, !dbg !936
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !937 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !941 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !944 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !945 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !948 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !955 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !958 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !961 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local void @Vu0Cur_ScaleDiagUniform(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_BuildCorners(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr dead_on_return noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !965 {
  %6 = alloca %union.EftYVec, align 16, !DIAssignID !978
    #dbg_assign(i1 poison, !974, !DIExpression(), !978, ptr %6, !DIExpression(), !979)
    #dbg_value(ptr %0, !969, !DIExpression(), !979)
    #dbg_value(ptr %1, !970, !DIExpression(), !979)
    #dbg_value(ptr %2, !971, !DIExpression(DW_OP_deref), !979)
    #dbg_value(float %3, !972, !DIExpression(), !979)
    #dbg_value(float %4, !973, !DIExpression(), !979)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !980
  %7 = load ptr addrspace(271), ptr %1, align 16, !dbg !981
    #dbg_value(ptr addrspace(271) %7, !975, !DIExpression(), !979)
  %8 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 16) #12, !dbg !982
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !983
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !984
  %11 = load float, ptr %10, align 8, !dbg !984
  call void @Vu0Cur_RotateZ(float noundef %11) #12, !dbg !985
  %12 = load float, ptr %9, align 16, !dbg !986
  call void @Vu0Cur_RotateX(float noundef %12) #12, !dbg !987
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !988
  %14 = load float, ptr %13, align 4, !dbg !988
  call void @Vu0Cur_RotateY(float noundef %14) #12, !dbg !989
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !990
  %16 = load float, ptr %15, align 4, !dbg !990
  call void @Vec3_Scale(ptr noundef nonnull %6, ptr noundef %0, float noundef %16) #12, !dbg !991
  call void @Vu0Cur_Translate(ptr noundef nonnull %6) #12, !dbg !992
  call void @Vu0Cur_RotateX(float noundef %3) #12, !dbg !993
  call void @Vu0Cur_RotateY(float noundef %4) #12, !dbg !994
  call void @Vu0Cur_Translate(ptr noundef %2) #12, !dbg !995
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 564, !dbg !996
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !996
  %19 = and i32 %18, 64, !dbg !998
  %20 = icmp eq i32 %19, 0, !dbg !999
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !1000
  %22 = load float, ptr %21, align 4, !dbg !1000
  %23 = fmul float %22, 5.000000e-01, !dbg !1001
  %24 = select i1 %20, float %22, float %23, !dbg !1001
    #dbg_value(float %24, !976, !DIExpression(), !979)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1002
  %26 = fneg float %24, !dbg !1003
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %26, float noundef %26, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1004
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1005
  call void @Vec4_Set(ptr noundef nonnull %27, float noundef %24, float noundef %26, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1006
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1007
  call void @Vec4_Set(ptr noundef nonnull %28, float noundef %26, float noundef %24, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1008
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1009
  call void @Vec4_Set(ptr noundef nonnull %29, float noundef %24, float noundef %24, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1010
    #dbg_value(i32 0, !977, !DIExpression(), !979)
    #dbg_value(i64 0, !977, !DIExpression(), !979)
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %25, ptr noundef nonnull %25) #12, !dbg !1011
    #dbg_value(i64 1, !977, !DIExpression(), !979)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1014
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %30, ptr noundef nonnull %30) #12, !dbg !1011
    #dbg_value(i64 2, !977, !DIExpression(), !979)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1014
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %31, ptr noundef nonnull %31) #12, !dbg !1011
    #dbg_value(i64 3, !977, !DIExpression(), !979)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1014
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %32, ptr noundef nonnull %32) #12, !dbg !1011
    #dbg_value(i64 4, !977, !DIExpression(), !979)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1015
  ret void, !dbg !1016
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1017 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_ListRemove(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #4 !dbg !877 {
    #dbg_value(ptr %0, !876, !DIExpression(), !1018)
    #dbg_value(ptr %1, !883, !DIExpression(), !1018)
    #dbg_value(ptr %2, !884, !DIExpression(), !1018)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !1019
    #dbg_value(ptr addrspace(271) %4, !886, !DIExpression(), !1018)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1020
  br i1 %5, label %25, label %6, !dbg !1021

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 368, !dbg !1022
  %8 = load ptr addrspace(271), ptr %7, align 16, !dbg !1023
    #dbg_value(ptr addrspace(271) %8, !885, !DIExpression(), !1018)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1024
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 364, !dbg !1025
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1025
  br i1 %9, label %12, label %18, !dbg !1026

12:                                               ; preds = %6
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1027
    #dbg_value(ptr %13, !884, !DIExpression(), !1018)
  %14 = icmp eq ptr %13, null, !dbg !1028
  br i1 %14, label %15, label %16, !dbg !1029

15:                                               ; preds = %12
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !1030
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !1031
  br label %25, !dbg !1032

16:                                               ; preds = %12
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !1033
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 368, !dbg !1034
  store ptr addrspace(271) null, ptr %17, align 16, !dbg !1035
  br label %25

18:                                               ; preds = %6
    #dbg_value(ptr addrspace(271) %11, !886, !DIExpression(), !1018)
  %19 = icmp eq ptr addrspace(271) %11, null, !dbg !1036
  br i1 %19, label %20, label %22, !dbg !1037

20:                                               ; preds = %18
  store ptr addrspace(271) %8, ptr %1, align 4, !dbg !1038
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 364, !dbg !1039
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !1040
  br label %25, !dbg !1041

22:                                               ; preds = %18
    #dbg_value(ptr addrspace(271) %11, !887, !DIExpression(), !1018)
    #dbg_value(ptr addrspace(271) %8, !886, !DIExpression(), !1018)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 368, !dbg !1042
  store ptr addrspace(271) %8, ptr addrspace(271) %23, align 16, !dbg !1043
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 364, !dbg !1044
  store ptr addrspace(271) %11, ptr addrspace(271) %24, align 4, !dbg !1045
  br label %25

25:                                               ; preds = %16, %15, %22, %20, %3
  ret void, !dbg !1046
}

; Function Attrs: noimplicitfloat
declare !dbg !1047 dso_local void @Vu0Cur_RotateZ(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1048 dso_local void @Vu0Cur_RotateX(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1049 dso_local void @Vu0Cur_RotateY(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1050 dso_local void @Vu0Cur_Translate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1053 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1056 dso_local void @Vu0Cur_MulVec4(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_DrawAllFacing(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1059 {
  %3 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1075
    #dbg_assign(i1 poison, !1065, !DIExpression(), !1075, ptr %3, !DIExpression(), !1076)
  %4 = alloca %union.EftYVec, align 16, !DIAssignID !1077
    #dbg_assign(i1 poison, !1066, !DIExpression(), !1077, ptr %4, !DIExpression(), !1076)
  %5 = alloca %union.EftYVec, align 16, !DIAssignID !1078
    #dbg_assign(i1 poison, !1067, !DIExpression(), !1078, ptr %5, !DIExpression(), !1076)
  %6 = alloca %union.EftYVec, align 16, !DIAssignID !1079
    #dbg_assign(i1 poison, !1068, !DIExpression(), !1079, ptr %6, !DIExpression(), !1076)
  %7 = alloca %union.EftYVec, align 16
  %8 = alloca %union.EftYVec, align 16
  %9 = alloca %union.EftYVec, align 16
  %10 = alloca %union.EftYVec, align 16
  %11 = alloca %union.EftYVec, align 16
  %12 = alloca %union.EftYVec, align 16
    #dbg_value(ptr %0, !1063, !DIExpression(), !1076)
    #dbg_value(i32 %1, !1064, !DIExpression(), !1076)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1080
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1081
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1082
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1083
  %13 = load ptr addrspace(271), ptr %0, align 16, !dbg !1084
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 564, !dbg !1086
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1086
  %16 = and i32 %15, 64, !dbg !1087
  %17 = icmp eq i32 %16, 0, !dbg !1088
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 968, !dbg !1089
  %19 = load ptr addrspace(271), ptr %18, align 8, !dbg !1089
    #dbg_value(ptr addrspace(271) %19, !1072, !DIExpression(), !1076)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1089
  br i1 %17, label %21, label %63, !dbg !1090

21:                                               ; preds = %2
  br i1 %20, label %138, label %22, !dbg !1091

22:                                               ; preds = %21
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 964
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %25, !dbg !1091

25:                                               ; preds = %22, %59
  %26 = phi ptr addrspace(271) [ %19, %22 ], [ %61, %59 ]
    #dbg_value(ptr addrspace(271) %26, !1072, !DIExpression(), !1076)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 356, !dbg !1093
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1093
  %29 = and i32 %28, 512, !dbg !1097
  %30 = icmp eq i32 %29, 0, !dbg !1098
  br i1 %30, label %59, label %31, !dbg !1099

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 192, !dbg !1100
  %33 = load float, ptr addrspace(271) %32, align 16, !dbg !1102
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 196, !dbg !1103
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1103
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 200, !dbg !1104
  %37 = load float, ptr addrspace(271) %36, align 8, !dbg !1105
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 204, !dbg !1106
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !1106
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef %33, float noundef %35, float noundef %37, float noundef %39) #12, !dbg !1107
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 208, !dbg !1108
  %41 = load float, ptr addrspace(271) %40, align 16, !dbg !1109
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 212, !dbg !1110
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1110
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 216, !dbg !1111
  %45 = load float, ptr addrspace(271) %44, align 8, !dbg !1112
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 220, !dbg !1113
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1113
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %41, float noundef %43, float noundef %45, float noundef %47) #12, !dbg !1114
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 128, !dbg !1115
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1116
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 64, !dbg !1117
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 360, !dbg !1118
  %52 = load i8, ptr addrspace(271) %51, align 8, !dbg !1118
  %53 = zext i8 %52 to i32, !dbg !1119
  %54 = load i32, ptr %23, align 4, !dbg !1120
  %55 = lshr i32 %54, 7, !dbg !1121
  %56 = and i32 %55, 1, !dbg !1121
  %57 = load ptr addrspace(271), ptr %24, align 8, !dbg !1122
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1123
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1124
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !1124
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1124
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %6, i64 16, i1 false), !dbg !1124
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1124
  %p32fix.2 = addrspacecast ptr addrspace(271) %50 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !1124
  call void @EftQuad_DrawFacing(ptr noundef %49, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9, i32 noundef %1, i32 noundef %53, i32 poison, i32 noundef %56, ptr noundef %58) #13, !dbg !1124
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1124
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1124
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1124
  br label %59, !dbg !1125

59:                                               ; preds = %25, %31
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 364, !dbg !1126
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !1127
    #dbg_value(ptr addrspace(271) %61, !1072, !DIExpression(), !1076)
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !1128
  br i1 %62, label %138, label %25, !dbg !1129, !llvm.loop !1130

63:                                               ; preds = %2
  br i1 %20, label %138, label %64, !dbg !1133

64:                                               ; preds = %63
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 964
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %67 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %68 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 48
  br label %70, !dbg !1133

70:                                               ; preds = %64, %134
  %71 = phi ptr addrspace(271) [ %19, %64 ], [ %136, %134 ]
    #dbg_value(ptr addrspace(271) %71, !1072, !DIExpression(), !1076)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 356, !dbg !1135
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1135
  %74 = and i32 %73, 512, !dbg !1139
  %75 = icmp eq i32 %74, 0, !dbg !1140
  br i1 %75, label %134, label %76, !dbg !1141

76:                                               ; preds = %70
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 128
    #dbg_value(i32 0, !1073, !DIExpression(), !1076)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 192
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 360
  %81 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1142
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 144
  %83 = addrspacecast ptr addrspace(271) %82 to ptr
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 160
  %85 = addrspacecast ptr addrspace(271) %84 to ptr
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 176
  %87 = addrspacecast ptr addrspace(271) %86 to ptr
  br label %88, !dbg !1148

88:                                               ; preds = %76, %88
  %89 = phi i64 [ 0, %76 ], [ %132, %88 ]
    #dbg_value(i64 %89, !1073, !DIExpression(), !1076)
  %90 = trunc nuw nsw i64 %89 to i32, !dbg !1149
  %91 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %77, i32 %90, !dbg !1149
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1150
  %93 = trunc i64 %89 to i32, !dbg !1151
  %94 = sub i32 3, %93, !dbg !1151
  %95 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %77, i32 %94, !dbg !1151
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1152
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %92, ptr noundef %96) #12, !dbg !1153
    #dbg_value(i64 0, !1074, !DIExpression(), !1076)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %81, float noundef 5.000000e-01) #12, !dbg !1154
    #dbg_value(i64 1, !1074, !DIExpression(), !1076)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %67, ptr noundef nonnull %4, ptr noundef %83, float noundef 5.000000e-01) #12, !dbg !1154
    #dbg_value(i64 2, !1074, !DIExpression(), !1076)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %68, ptr noundef nonnull %4, ptr noundef %85, float noundef 5.000000e-01) #12, !dbg !1154
    #dbg_value(i64 3, !1074, !DIExpression(), !1076)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %69, ptr noundef nonnull %4, ptr noundef %87, float noundef 5.000000e-01) #12, !dbg !1154
    #dbg_value(i64 4, !1074, !DIExpression(), !1076)
  %97 = getelementptr inbounds nuw [4 x i8], ptr @__const.EftQuad_DrawAllSprite.tbl, i64 %89, !dbg !1155
  %98 = load i8, ptr %97, align 4, !dbg !1155
  %99 = zext i8 %98 to i32, !dbg !1156
  %100 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %99, !dbg !1156
  %101 = load float, ptr addrspace(271) %100, align 8, !dbg !1156
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !1157
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !1157
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 1, !dbg !1158
  %105 = load i8, ptr %104, align 1, !dbg !1158
  %106 = zext i8 %105 to i32, !dbg !1159
  %107 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %106, !dbg !1159
  %108 = load float, ptr addrspace(271) %107, align 8, !dbg !1159
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !1160
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1160
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef %101, float noundef %103, float noundef %108, float noundef %110) #12, !dbg !1161
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 2, !dbg !1162
  %112 = load i8, ptr %111, align 2, !dbg !1162
  %113 = zext i8 %112 to i32, !dbg !1163
  %114 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %113, !dbg !1163
  %115 = load float, ptr addrspace(271) %114, align 8, !dbg !1163
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 4, !dbg !1164
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !1164
  %118 = getelementptr inbounds nuw i8, ptr %97, i64 3, !dbg !1165
  %119 = load i8, ptr %118, align 1, !dbg !1165
  %120 = zext i8 %119 to i32, !dbg !1166
  %121 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %120, !dbg !1166
  %122 = load float, ptr addrspace(271) %121, align 8, !dbg !1166
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !1167
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !1167
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %115, float noundef %117, float noundef %122, float noundef %124) #12, !dbg !1168
  %125 = load i8, ptr addrspace(271) %80, align 8, !dbg !1169
  %126 = zext i8 %125 to i32, !dbg !1170
  %127 = load i32, ptr %65, align 4, !dbg !1171
  %128 = lshr i32 %127, 7, !dbg !1172
  %129 = and i32 %128, 1, !dbg !1172
  %130 = load ptr addrspace(271), ptr %66, align 8, !dbg !1173
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !1174
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1175
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !1175
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1175
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 16 dereferenceable(16) %6, i64 16, i1 false), !dbg !1175
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1175
  %p32fix.3 = addrspacecast ptr addrspace(271) %79 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !1175
  call void @EftQuad_DrawFacing(ptr noundef nonnull %3, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12, i32 noundef %1, i32 noundef %126, i32 poison, i32 noundef %129, ptr noundef %131) #13, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1175
  %132 = add nuw nsw i64 %89, 1, !dbg !1176
    #dbg_value(i64 %132, !1073, !DIExpression(), !1076)
  %133 = icmp eq i64 %132, 4, !dbg !1177
  br i1 %133, label %134, label %88, !dbg !1178, !llvm.loop !1179

134:                                              ; preds = %88, %70
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 364, !dbg !1182
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !1183
    #dbg_value(ptr addrspace(271) %136, !1072, !DIExpression(), !1076)
  %137 = icmp eq ptr addrspace(271) %136, null, !dbg !1184
  br i1 %137, label %138, label %70, !dbg !1185, !llvm.loop !1186

138:                                              ; preds = %134, %59, %63, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1189
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1189
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1189
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1189
  ret void, !dbg !1190
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_DrawFacing(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 %6, i32 noundef %7, ptr noundef readonly captures(none) %8) local_unnamed_addr #0 !dbg !1191 {
  %10 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1218
    #dbg_assign(i1 poison, !1205, !DIExpression(), !1218, ptr %10, !DIExpression(), !1219)
  %11 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1220
    #dbg_assign(i1 poison, !1206, !DIExpression(), !1220, ptr %11, !DIExpression(), !1219)
  %12 = alloca [9 x %struct.EftYClipVtx], align 16, !DIAssignID !1221
    #dbg_assign(i1 poison, !1207, !DIExpression(), !1221, ptr %12, !DIExpression(), !1219)
    #dbg_value(ptr %0, !1196, !DIExpression(), !1219)
    #dbg_value(ptr %1, !1197, !DIExpression(DW_OP_deref), !1219)
    #dbg_value(ptr %2, !1198, !DIExpression(DW_OP_deref), !1219)
    #dbg_value(ptr %3, !1199, !DIExpression(DW_OP_deref), !1219)
    #dbg_value(i32 %4, !1200, !DIExpression(), !1219)
    #dbg_value(i32 %5, !1201, !DIExpression(), !1219)
    #dbg_value(i32 poison, !1202, !DIExpression(), !1219)
    #dbg_value(i32 %7, !1203, !DIExpression(), !1219)
    #dbg_value(ptr %8, !1204, !DIExpression(), !1219)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1222
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1223
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1224
  %13 = load float, ptr %1, align 16, !dbg !1225
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1226
  %15 = load float, ptr %14, align 4, !dbg !1226
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef %13, float noundef %15, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1227
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !1228
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1229
  %18 = load float, ptr %17, align 8, !dbg !1229
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1230
  %20 = load float, ptr %19, align 4, !dbg !1230
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %18, float noundef %20, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1231
  %21 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !1232
  %22 = load float, ptr %2, align 16, !dbg !1233
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1234
  %24 = load float, ptr %23, align 4, !dbg !1234
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %22, float noundef %24, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1235
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1236
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1237
  %27 = load float, ptr %26, align 8, !dbg !1237
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1238
  %29 = load float, ptr %28, align 4, !dbg !1238
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %27, float noundef %29, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1239
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef %0) #12, !dbg !1240
  %30 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1241
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1242
  call void @Vec4_Copy(ptr noundef nonnull %30, ptr noundef nonnull %31) #12, !dbg !1243
  %32 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1244
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1245
  call void @Vec4_Copy(ptr noundef nonnull %32, ptr noundef nonnull %33) #12, !dbg !1246
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !1247
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1248
  call void @Vec4_Copy(ptr noundef nonnull %34, ptr noundef nonnull %35) #12, !dbg !1249
  call void @ClipVtx_Set(ptr noundef nonnull %12, ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef %3) #12, !dbg !1250
  %36 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !1251
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %30, ptr noundef nonnull %16, ptr noundef %3) #12, !dbg !1252
  %37 = getelementptr inbounds nuw i8, ptr %12, i64 96, !dbg !1253
  call void @ClipVtx_Set(ptr noundef nonnull %37, ptr noundef nonnull %32, ptr noundef nonnull %21, ptr noundef %3) #12, !dbg !1254
  %38 = sext i32 %5 to i64, !dbg !1255
  %39 = getelementptr inbounds %struct.EftYTex, ptr %8, i64 %38, !dbg !1255
  %40 = load i64, ptr %39, align 8, !dbg !1256
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %12, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %7, i32 noundef 0, i64 noundef %40, float noundef 2.000000e+00) #12, !dbg !1257
  call void @ClipVtx_Set(ptr noundef nonnull %12, ptr noundef nonnull %30, ptr noundef nonnull %16, ptr noundef %3) #12, !dbg !1258
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %32, ptr noundef nonnull %21, ptr noundef %3) #12, !dbg !1259
  call void @ClipVtx_Set(ptr noundef nonnull %37, ptr noundef nonnull %34, ptr noundef nonnull %25, ptr noundef %3) #12, !dbg !1260
  %41 = load i64, ptr %39, align 8, !dbg !1261
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %12, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %7, i32 noundef 0, i64 noundef %41, float noundef 2.000000e+00) #12, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1263
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1263
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1263
  ret void, !dbg !1264
}

; Function Attrs: noimplicitfloat
declare !dbg !1265 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1266 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_DrawAllSprite(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1269 {
  %3 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1281
    #dbg_assign(i1 poison, !1273, !DIExpression(), !1281, ptr %3, !DIExpression(), !1282)
  %4 = alloca %union.EftYVec, align 16, !DIAssignID !1283
    #dbg_assign(i1 poison, !1274, !DIExpression(), !1283, ptr %4, !DIExpression(), !1282)
  %5 = alloca %union.EftYVec, align 16, !DIAssignID !1284
    #dbg_assign(i1 poison, !1275, !DIExpression(), !1284, ptr %5, !DIExpression(), !1282)
  %6 = alloca %union.EftYVec, align 16, !DIAssignID !1285
    #dbg_assign(i1 poison, !1276, !DIExpression(), !1285, ptr %6, !DIExpression(), !1282)
  %7 = alloca %union.EftYVec, align 16
  %8 = alloca %union.EftYVec, align 16
  %9 = alloca %union.EftYVec, align 16
  %10 = alloca %union.EftYVec, align 16
  %11 = alloca %union.EftYVec, align 16
  %12 = alloca %union.EftYVec, align 16
    #dbg_value(ptr %0, !1271, !DIExpression(), !1282)
    #dbg_value(i32 %1, !1272, !DIExpression(), !1282)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1286
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1287
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1288
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1289
  %13 = load ptr addrspace(271), ptr %0, align 16, !dbg !1290
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 564, !dbg !1292
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1292
  %16 = and i32 %15, 64, !dbg !1293
  %17 = icmp eq i32 %16, 0, !dbg !1294
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 968, !dbg !1295
  %19 = load ptr addrspace(271), ptr %18, align 8, !dbg !1295
    #dbg_value(ptr addrspace(271) %19, !1278, !DIExpression(), !1282)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1295
  br i1 %17, label %21, label %63, !dbg !1296

21:                                               ; preds = %2
  br i1 %20, label %138, label %22, !dbg !1297

22:                                               ; preds = %21
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 964
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %25, !dbg !1297

25:                                               ; preds = %22, %59
  %26 = phi ptr addrspace(271) [ %19, %22 ], [ %61, %59 ]
    #dbg_value(ptr addrspace(271) %26, !1278, !DIExpression(), !1282)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 356, !dbg !1299
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1299
  %29 = and i32 %28, 512, !dbg !1303
  %30 = icmp eq i32 %29, 0, !dbg !1304
  br i1 %30, label %59, label %31, !dbg !1305

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 192, !dbg !1306
  %33 = load float, ptr addrspace(271) %32, align 16, !dbg !1308
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 196, !dbg !1309
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1309
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 200, !dbg !1310
  %37 = load float, ptr addrspace(271) %36, align 8, !dbg !1311
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 204, !dbg !1312
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !1312
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef %33, float noundef %35, float noundef %37, float noundef %39) #12, !dbg !1313
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 208, !dbg !1314
  %41 = load float, ptr addrspace(271) %40, align 16, !dbg !1315
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 212, !dbg !1316
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1316
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 216, !dbg !1317
  %45 = load float, ptr addrspace(271) %44, align 8, !dbg !1318
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 220, !dbg !1319
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1319
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %41, float noundef %43, float noundef %45, float noundef %47) #12, !dbg !1320
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 128, !dbg !1321
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1322
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 64, !dbg !1323
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 360, !dbg !1324
  %52 = load i8, ptr addrspace(271) %51, align 8, !dbg !1324
  %53 = zext i8 %52 to i32, !dbg !1325
  %54 = load i32, ptr %23, align 4, !dbg !1326
  %55 = lshr i32 %54, 7, !dbg !1327
  %56 = and i32 %55, 1, !dbg !1327
  %57 = load ptr addrspace(271), ptr %24, align 8, !dbg !1328
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1329
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1330
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !1330
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1330
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) %6, i64 16, i1 false), !dbg !1330
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1330
  %p32fix.4 = addrspacecast ptr addrspace(271) %50 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %9, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !1330
  call void @EftQuad_DrawSprite(ptr noundef %49, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9, i32 noundef %1, i32 noundef %53, i32 noundef %56, ptr noundef %58) #13, !dbg !1330
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1330
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1330
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1330
  br label %59, !dbg !1331

59:                                               ; preds = %25, %31
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 364, !dbg !1332
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !1333
    #dbg_value(ptr addrspace(271) %61, !1278, !DIExpression(), !1282)
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !1334
  br i1 %62, label %138, label %25, !dbg !1335, !llvm.loop !1336

63:                                               ; preds = %2
  br i1 %20, label %138, label %64, !dbg !1339

64:                                               ; preds = %63
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 964
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %67 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %68 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 48
  br label %70, !dbg !1339

70:                                               ; preds = %64, %134
  %71 = phi ptr addrspace(271) [ %19, %64 ], [ %136, %134 ]
    #dbg_value(ptr addrspace(271) %71, !1278, !DIExpression(), !1282)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 356, !dbg !1341
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1341
  %74 = and i32 %73, 512, !dbg !1345
  %75 = icmp eq i32 %74, 0, !dbg !1346
  br i1 %75, label %134, label %76, !dbg !1347

76:                                               ; preds = %70
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 128
    #dbg_value(i32 0, !1279, !DIExpression(), !1282)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 192
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 360
  %81 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1348
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 144
  %83 = addrspacecast ptr addrspace(271) %82 to ptr
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 160
  %85 = addrspacecast ptr addrspace(271) %84 to ptr
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 176
  %87 = addrspacecast ptr addrspace(271) %86 to ptr
  br label %88, !dbg !1354

88:                                               ; preds = %76, %88
  %89 = phi i64 [ 0, %76 ], [ %132, %88 ]
    #dbg_value(i64 %89, !1279, !DIExpression(), !1282)
  %90 = trunc nuw nsw i64 %89 to i32, !dbg !1355
  %91 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %77, i32 %90, !dbg !1355
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !1356
  %93 = trunc i64 %89 to i32, !dbg !1357
  %94 = sub i32 3, %93, !dbg !1357
  %95 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %77, i32 %94, !dbg !1357
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1358
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %92, ptr noundef %96) #12, !dbg !1359
    #dbg_value(i64 0, !1280, !DIExpression(), !1282)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %81, float noundef 5.000000e-01) #12, !dbg !1360
    #dbg_value(i64 1, !1280, !DIExpression(), !1282)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %67, ptr noundef nonnull %4, ptr noundef %83, float noundef 5.000000e-01) #12, !dbg !1360
    #dbg_value(i64 2, !1280, !DIExpression(), !1282)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %68, ptr noundef nonnull %4, ptr noundef %85, float noundef 5.000000e-01) #12, !dbg !1360
    #dbg_value(i64 3, !1280, !DIExpression(), !1282)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %69, ptr noundef nonnull %4, ptr noundef %87, float noundef 5.000000e-01) #12, !dbg !1360
    #dbg_value(i64 4, !1280, !DIExpression(), !1282)
  %97 = getelementptr inbounds nuw [4 x i8], ptr @__const.EftQuad_DrawAllSprite.tbl, i64 %89, !dbg !1361
  %98 = load i8, ptr %97, align 4, !dbg !1361
  %99 = zext i8 %98 to i32, !dbg !1362
  %100 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %99, !dbg !1362
  %101 = load float, ptr addrspace(271) %100, align 8, !dbg !1362
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !1363
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !1363
  %104 = getelementptr inbounds nuw i8, ptr %97, i64 1, !dbg !1364
  %105 = load i8, ptr %104, align 1, !dbg !1364
  %106 = zext i8 %105 to i32, !dbg !1365
  %107 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %106, !dbg !1365
  %108 = load float, ptr addrspace(271) %107, align 8, !dbg !1365
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !1366
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1366
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef %101, float noundef %103, float noundef %108, float noundef %110) #12, !dbg !1367
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 2, !dbg !1368
  %112 = load i8, ptr %111, align 2, !dbg !1368
  %113 = zext i8 %112 to i32, !dbg !1369
  %114 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %113, !dbg !1369
  %115 = load float, ptr addrspace(271) %114, align 8, !dbg !1369
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 4, !dbg !1370
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !1370
  %118 = getelementptr inbounds nuw i8, ptr %97, i64 3, !dbg !1371
  %119 = load i8, ptr %118, align 1, !dbg !1371
  %120 = zext i8 %119 to i32, !dbg !1372
  %121 = getelementptr inbounds nuw %union.EftYUv, ptr addrspace(271) %78, i32 %120, !dbg !1372
  %122 = load float, ptr addrspace(271) %121, align 8, !dbg !1372
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !1373
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !1373
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %115, float noundef %117, float noundef %122, float noundef %124) #12, !dbg !1374
  %125 = load i8, ptr addrspace(271) %80, align 8, !dbg !1375
  %126 = zext i8 %125 to i32, !dbg !1376
  %127 = load i32, ptr %65, align 4, !dbg !1377
  %128 = lshr i32 %127, 7, !dbg !1378
  %129 = and i32 %128, 1, !dbg !1378
  %130 = load ptr addrspace(271), ptr %66, align 8, !dbg !1379
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !1380
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1381
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %10, ptr noundef nonnull align 16 dereferenceable(16) %5, i64 16, i1 false), !dbg !1381
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1381
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 16 dereferenceable(16) %6, i64 16, i1 false), !dbg !1381
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1381
  %p32fix.5 = addrspacecast ptr addrspace(271) %79 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !1381
  call void @EftQuad_DrawSprite(ptr noundef nonnull %3, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12, i32 noundef %1, i32 noundef %126, i32 noundef %129, ptr noundef %131) #13, !dbg !1381
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1381
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1381
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1381
  %132 = add nuw nsw i64 %89, 1, !dbg !1382
    #dbg_value(i64 %132, !1279, !DIExpression(), !1282)
  %133 = icmp eq i64 %132, 4, !dbg !1383
  br i1 %133, label %134, label %88, !dbg !1384, !llvm.loop !1385

134:                                              ; preds = %88, %70
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 364, !dbg !1388
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !1389
    #dbg_value(ptr addrspace(271) %136, !1278, !DIExpression(), !1282)
  %137 = icmp eq ptr addrspace(271) %136, null, !dbg !1390
  br i1 %137, label %138, label %70, !dbg !1391, !llvm.loop !1392

138:                                              ; preds = %134, %59, %63, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1395
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1395
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1395
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1395
  ret void, !dbg !1396
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_DrawSprite(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef readonly captures(none) %7) local_unnamed_addr #0 !dbg !1397 {
  %9 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1440
    #dbg_assign(i1 poison, !1409, !DIExpression(), !1440, ptr %9, !DIExpression(), !1441)
  %10 = alloca [4 x %union.EftYVec], align 16, !DIAssignID !1442
    #dbg_assign(i1 poison, !1410, !DIExpression(), !1442, ptr %10, !DIExpression(), !1441)
  %11 = alloca [4 x %struct.EftYScr], align 16, !DIAssignID !1443
    #dbg_assign(i1 poison, !1411, !DIExpression(), !1443, ptr %11, !DIExpression(), !1441)
  %12 = alloca %struct.EftYCol, align 4, !DIAssignID !1444
    #dbg_assign(i1 poison, !1420, !DIExpression(), !1444, ptr %12, !DIExpression(), !1441)
    #dbg_value(ptr %0, !1401, !DIExpression(), !1441)
    #dbg_value(ptr %1, !1402, !DIExpression(DW_OP_deref), !1441)
    #dbg_value(ptr %2, !1403, !DIExpression(DW_OP_deref), !1441)
    #dbg_value(ptr %3, !1404, !DIExpression(DW_OP_deref), !1441)
    #dbg_value(i32 %4, !1405, !DIExpression(), !1441)
    #dbg_value(i32 %5, !1406, !DIExpression(), !1441)
    #dbg_value(i32 %6, !1407, !DIExpression(), !1441)
    #dbg_value(ptr %7, !1408, !DIExpression(), !1441)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1445
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1446
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1447
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1448
    #dbg_value(i32 1, !1438, !DIExpression(), !1441)
  %13 = load float, ptr %1, align 16, !dbg !1449
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1450
  %15 = load float, ptr %14, align 4, !dbg !1450
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef %13, float noundef %15, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1451
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !1452
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1453
  %18 = load float, ptr %17, align 8, !dbg !1453
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1454
  %20 = load float, ptr %19, align 4, !dbg !1454
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %18, float noundef %20, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1455
  %21 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !1456
  %22 = load float, ptr %2, align 16, !dbg !1457
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1458
  %24 = load float, ptr %23, align 4, !dbg !1458
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %22, float noundef %24, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1459
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !1460
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1461
  %27 = load float, ptr %26, align 8, !dbg !1461
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1462
  %29 = load float, ptr %28, align 4, !dbg !1462
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %27, float noundef %29, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !1463
  %30 = call i32 @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %11, ptr noundef nonnull %10, ptr noundef %0, ptr noundef nonnull %9, i32 noundef 4) #12, !dbg !1464
  %31 = icmp eq i32 %30, 0, !dbg !1466
  br i1 %31, label %228, label %32, !dbg !1467

32:                                               ; preds = %8
  %33 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !1468
    #dbg_value(ptr addrspace(271) %33, !1428, !DIExpression(), !1441)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 144, !dbg !1470
  store ptr addrspace(271) %34, ptr @gOtCur, align 4, !dbg !1471
  %35 = icmp eq ptr addrspace(271) %33, null, !dbg !1472
  br i1 %35, label %228, label %36, !dbg !1474

36:                                               ; preds = %32
  %37 = icmp sgt i32 %4, 1, !dbg !1475
    #dbg_value(i1 %37, !1437, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1441)
  %38 = select i1 %37, i64 604, i64 92, !dbg !1477
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !1478
  store i64 %38, ptr addrspace(271) %39, align 8, !dbg !1479
  store i32 536870920, ptr addrspace(271) %33, align 8, !dbg !1480
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !1481
  store i32 268435456, ptr addrspace(271) %40, align 8, !dbg !1482
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !1483
  store i32 1342177288, ptr addrspace(271) %41, align 4, !dbg !1484
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !1485
  store i64 -2017612633061949439, ptr addrspace(271) %42, align 8, !dbg !1486
  %43 = select i1 %37, i64 18599481537995120, i64 18599481537995104, !dbg !1487
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !1488
  store i64 %43, ptr addrspace(271) %44, align 8, !dbg !1489
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !1490
  store ptr addrspace(271) null, ptr addrspace(271) %45, align 4, !dbg !1491
  %46 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !1492
  %47 = load i32, ptr %46, align 8, !dbg !1492
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !1493
  %49 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !1494
  %50 = load i32, ptr %49, align 8, !dbg !1494
  %51 = add nsw i32 %50, %47, !dbg !1495
  %52 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !1496
  %53 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !1497
  %54 = load i32, ptr %53, align 8, !dbg !1497
  %55 = add nsw i32 %51, %54, !dbg !1498
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1499
  %57 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !1500
  %58 = load i32, ptr %57, align 8, !dbg !1500
  %59 = add nsw i32 %55, %58, !dbg !1501
  %60 = ashr i32 %59, 10, !dbg !1502
    #dbg_value(i32 %60, !1436, !DIExpression(), !1441)
  %61 = icmp eq i32 %6, 0, !dbg !1503
  br i1 %61, label %63, label %62, !dbg !1505

62:                                               ; preds = %36
  store i32 16777215, ptr %46, align 8, !dbg !1506, !DIAssignID !1508
    #dbg_assign(i32 16777215, !1411, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1508, ptr %46, !DIExpression(), !1441)
  store i32 16777215, ptr %49, align 8, !dbg !1509, !DIAssignID !1510
    #dbg_assign(i32 16777215, !1411, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1510, ptr %49, !DIExpression(), !1441)
  store i32 16777215, ptr %53, align 8, !dbg !1511, !DIAssignID !1512
    #dbg_assign(i32 16777215, !1411, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1512, ptr %53, !DIExpression(), !1441)
  store i32 16777215, ptr %57, align 8, !dbg !1513, !DIAssignID !1514
    #dbg_assign(i32 16777215, !1411, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1514, ptr %57, !DIExpression(), !1441)
  br label %63, !dbg !1515

63:                                               ; preds = %62, %36
  call void @Vec4_ToInt(ptr noundef nonnull %12, ptr noundef %3) #12, !dbg !1516
  %64 = load i32, ptr %12, align 4, !dbg !1517
  %65 = trunc i32 %64 to i8, !dbg !1518
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !1519
  store i8 %65, ptr addrspace(271) %66, align 8, !dbg !1520
  %67 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1521
  %68 = load i32, ptr %67, align 4, !dbg !1522
  %69 = trunc i32 %68 to i8, !dbg !1523
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 49, !dbg !1524
  store i8 %69, ptr addrspace(271) %70, align 1, !dbg !1525
  %71 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1526
  %72 = load i32, ptr %71, align 4, !dbg !1527
  %73 = trunc i32 %72 to i8, !dbg !1528
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 50, !dbg !1529
  store i8 %73, ptr addrspace(271) %74, align 2, !dbg !1530
  %75 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1531
  %76 = load i32, ptr %75, align 4, !dbg !1532
  %77 = trunc i32 %76 to i8, !dbg !1533
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 51, !dbg !1534
  store i8 %77, ptr addrspace(271) %78, align 1, !dbg !1535
  %79 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !1536
  %80 = load float, ptr %79, align 8, !dbg !1537
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 52, !dbg !1538
  store float %80, ptr addrspace(271) %81, align 4, !dbg !1539
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 72, !dbg !1540
  store i8 %65, ptr addrspace(271) %82, align 8, !dbg !1541
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 73, !dbg !1542
  store i8 %69, ptr addrspace(271) %83, align 1, !dbg !1543
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 74, !dbg !1544
  store i8 %73, ptr addrspace(271) %84, align 2, !dbg !1545
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 75, !dbg !1546
  store i8 %77, ptr addrspace(271) %85, align 1, !dbg !1547
  %86 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !1548
  %87 = getelementptr inbounds nuw i8, ptr %10, i64 24, !dbg !1549
  %88 = load float, ptr %87, align 8, !dbg !1550
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 76, !dbg !1551
  store float %88, ptr addrspace(271) %89, align 4, !dbg !1552
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 96, !dbg !1553
  store i8 %65, ptr addrspace(271) %90, align 8, !dbg !1554
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 97, !dbg !1555
  store i8 %69, ptr addrspace(271) %91, align 1, !dbg !1556
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 98, !dbg !1557
  store i8 %73, ptr addrspace(271) %92, align 2, !dbg !1558
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 99, !dbg !1559
  store i8 %77, ptr addrspace(271) %93, align 1, !dbg !1560
  %94 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !1561
  %95 = getelementptr inbounds nuw i8, ptr %10, i64 40, !dbg !1562
  %96 = load float, ptr %95, align 8, !dbg !1563
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 100, !dbg !1564
  store float %96, ptr addrspace(271) %97, align 4, !dbg !1565
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 120, !dbg !1566
  store i8 %65, ptr addrspace(271) %98, align 8, !dbg !1567
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 121, !dbg !1568
  store i8 %69, ptr addrspace(271) %99, align 1, !dbg !1569
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 122, !dbg !1570
  store i8 %73, ptr addrspace(271) %100, align 2, !dbg !1571
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 123, !dbg !1572
  store i8 %77, ptr addrspace(271) %101, align 1, !dbg !1573
  %102 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !1574
  %103 = getelementptr inbounds nuw i8, ptr %10, i64 56, !dbg !1575
  %104 = load float, ptr %103, align 8, !dbg !1576
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 124, !dbg !1577
  store float %104, ptr addrspace(271) %105, align 4, !dbg !1578
  %106 = load float, ptr %10, align 16, !dbg !1579
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 56, !dbg !1580
  store float %106, ptr addrspace(271) %107, align 8, !dbg !1581
  %108 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !1582
  %109 = load float, ptr %108, align 4, !dbg !1583
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 60, !dbg !1584
  store float %109, ptr addrspace(271) %110, align 4, !dbg !1585
  %111 = load float, ptr %86, align 16, !dbg !1586
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 80, !dbg !1587
  store float %111, ptr addrspace(271) %112, align 8, !dbg !1588
  %113 = getelementptr inbounds nuw i8, ptr %10, i64 20, !dbg !1589
  %114 = load float, ptr %113, align 4, !dbg !1590
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 84, !dbg !1591
  store float %114, ptr addrspace(271) %115, align 4, !dbg !1592
  %116 = load float, ptr %94, align 16, !dbg !1593
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 104, !dbg !1594
  store float %116, ptr addrspace(271) %117, align 8, !dbg !1595
  %118 = getelementptr inbounds nuw i8, ptr %10, i64 36, !dbg !1596
  %119 = load float, ptr %118, align 4, !dbg !1597
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 108, !dbg !1598
  store float %119, ptr addrspace(271) %120, align 4, !dbg !1599
  %121 = load float, ptr %102, align 16, !dbg !1600
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 128, !dbg !1601
  store float %121, ptr addrspace(271) %122, align 8, !dbg !1602
  %123 = getelementptr inbounds nuw i8, ptr %10, i64 52, !dbg !1603
  %124 = load float, ptr %123, align 4, !dbg !1604
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 132, !dbg !1605
  store float %124, ptr addrspace(271) %125, align 4, !dbg !1606
  %126 = load i32, ptr %11, align 16, !dbg !1607
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !1608
  %128 = load i64, ptr addrspace(271) %127, align 8, !dbg !1609
  %129 = and i32 %126, 65535, !dbg !1609
  %130 = zext nneg i32 %129 to i64, !dbg !1609
  %131 = and i64 %128, -65536, !dbg !1609
  %132 = or disjoint i64 %131, %130, !dbg !1610
  store i64 %132, ptr addrspace(271) %127, align 8, !dbg !1611
  %133 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1612
  %134 = load i32, ptr %133, align 4, !dbg !1612
  %135 = shl i32 %134, 16, !dbg !1613
  %136 = zext i32 %135 to i64, !dbg !1613
  %137 = and i64 %132, -4294901761, !dbg !1613
  %138 = or disjoint i64 %137, %136, !dbg !1614
  store i64 %138, ptr addrspace(271) %127, align 8, !dbg !1615
  %139 = load i32, ptr %46, align 8, !dbg !1616
  %140 = and i32 %139, 16777215, !dbg !1617
  %141 = zext nneg i32 %140 to i64, !dbg !1617
  %142 = shl nuw nsw i64 %141, 32, !dbg !1617
  %143 = and i64 %138, 4294967295, !dbg !1617
  %144 = or disjoint i64 %142, %143, !dbg !1618
  %145 = or disjoint i64 %144, -72057594037927936, !dbg !1619
  store i64 %145, ptr addrspace(271) %127, align 8, !dbg !1620
  %146 = load i32, ptr %48, align 16, !dbg !1621
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 88, !dbg !1622
  %148 = load i64, ptr addrspace(271) %147, align 8, !dbg !1623
  %149 = and i32 %146, 65535, !dbg !1623
  %150 = zext nneg i32 %149 to i64, !dbg !1623
  %151 = and i64 %148, -65536, !dbg !1623
  %152 = or disjoint i64 %151, %150, !dbg !1624
  store i64 %152, ptr addrspace(271) %147, align 8, !dbg !1625
  %153 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !1626
  %154 = load i32, ptr %153, align 4, !dbg !1626
  %155 = shl i32 %154, 16, !dbg !1627
  %156 = zext i32 %155 to i64, !dbg !1627
  %157 = and i64 %152, -4294901761, !dbg !1627
  %158 = or disjoint i64 %157, %156, !dbg !1628
  store i64 %158, ptr addrspace(271) %147, align 8, !dbg !1629
  %159 = load i32, ptr %49, align 8, !dbg !1630
  %160 = and i32 %159, 16777215, !dbg !1631
  %161 = zext nneg i32 %160 to i64, !dbg !1631
  %162 = shl nuw nsw i64 %161, 32, !dbg !1631
  %163 = and i64 %158, 4294967295, !dbg !1631
  %164 = or disjoint i64 %162, %163, !dbg !1632
  %165 = or disjoint i64 %164, -72057594037927936, !dbg !1633
  store i64 %165, ptr addrspace(271) %147, align 8, !dbg !1634
  %166 = load i32, ptr %52, align 16, !dbg !1635
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !1636
  %168 = load i64, ptr addrspace(271) %167, align 8, !dbg !1637
  %169 = and i32 %166, 65535, !dbg !1637
  %170 = zext nneg i32 %169 to i64, !dbg !1637
  %171 = and i64 %168, -65536, !dbg !1637
  %172 = or disjoint i64 %171, %170, !dbg !1638
  store i64 %172, ptr addrspace(271) %167, align 8, !dbg !1639
  %173 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !1640
  %174 = load i32, ptr %173, align 4, !dbg !1640
  %175 = shl i32 %174, 16, !dbg !1641
  %176 = zext i32 %175 to i64, !dbg !1641
  %177 = and i64 %172, -4294901761, !dbg !1641
  %178 = or disjoint i64 %177, %176, !dbg !1642
  store i64 %178, ptr addrspace(271) %167, align 8, !dbg !1643
  %179 = load i32, ptr %53, align 8, !dbg !1644
  %180 = and i32 %179, 16777215, !dbg !1645
  %181 = zext nneg i32 %180 to i64, !dbg !1645
  %182 = shl nuw nsw i64 %181, 32, !dbg !1645
  %183 = and i64 %178, 4294967295, !dbg !1645
  %184 = or disjoint i64 %182, %183, !dbg !1646
  %185 = or disjoint i64 %184, -72057594037927936, !dbg !1647
  store i64 %185, ptr addrspace(271) %167, align 8, !dbg !1648
  %186 = load i32, ptr %56, align 16, !dbg !1649
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 136, !dbg !1650
  %188 = load i64, ptr addrspace(271) %187, align 8, !dbg !1651
  %189 = and i32 %186, 65535, !dbg !1651
  %190 = zext nneg i32 %189 to i64, !dbg !1651
  %191 = and i64 %188, -65536, !dbg !1651
  %192 = or disjoint i64 %191, %190, !dbg !1652
  store i64 %192, ptr addrspace(271) %187, align 8, !dbg !1653
  %193 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !1654
  %194 = load i32, ptr %193, align 4, !dbg !1654
  %195 = shl i32 %194, 16, !dbg !1655
  %196 = zext i32 %195 to i64, !dbg !1655
  %197 = and i64 %192, -4294901761, !dbg !1655
  %198 = or disjoint i64 %197, %196, !dbg !1656
  store i64 %198, ptr addrspace(271) %187, align 8, !dbg !1657
  %199 = load i32, ptr %57, align 8, !dbg !1658
  %200 = and i32 %199, 16777215, !dbg !1659
  %201 = zext nneg i32 %200 to i64, !dbg !1659
  %202 = shl nuw nsw i64 %201, 32, !dbg !1659
  %203 = and i64 %198, 4294967295, !dbg !1659
  %204 = or disjoint i64 %202, %203, !dbg !1660
  %205 = or disjoint i64 %204, -72057594037927936, !dbg !1661
  store i64 %205, ptr addrspace(271) %187, align 8, !dbg !1662
  %206 = sext i32 %5 to i64, !dbg !1663
  %207 = getelementptr inbounds %struct.EftYTex, ptr %7, i64 %206, !dbg !1663
  %208 = load i64, ptr %207, align 8, !dbg !1664
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 40, !dbg !1665
  store i64 %208, ptr addrspace(271) %209, align 8, !dbg !1666
    #dbg_value(i32 %4, !1439, !DIExpression(), !1441)
  %210 = add nsw i32 %4, -2
  %211 = select i1 %37, i32 %210, i32 %4, !dbg !1667
    #dbg_value(i32 %211, !1439, !DIExpression(), !1441)
  %212 = icmp slt i32 %60, 0, !dbg !1669
  br i1 %212, label %213, label %215, !dbg !1671

213:                                              ; preds = %63
  %214 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1672
    #dbg_value(ptr addrspace(271) %224, !1429, !DIExpression(), !1441)
  br label %222, !dbg !1674

215:                                              ; preds = %63
  %216 = icmp samesign ugt i32 %60, 4095, !dbg !1675
  %217 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1677
    #dbg_value(ptr addrspace(271) %224, !1429, !DIExpression(), !1441)
    #dbg_value(ptr addrspace(271) %224, !1429, !DIExpression(), !1441)
  br i1 %216, label %218, label %220, !dbg !1678

218:                                              ; preds = %215
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 65520, !dbg !1679
  br label %222, !dbg !1681

220:                                              ; preds = %215
  %221 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %217, i32 %60, !dbg !1682
  br label %222

222:                                              ; preds = %218, %220, %213
  %223 = phi ptr addrspace(271) [ %219, %218 ], [ %221, %220 ], [ %214, %213 ]
  %224 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %223, i32 %211, !dbg !1684
    #dbg_value(ptr addrspace(271) %224, !1429, !DIExpression(), !1441)
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 4, !dbg !1685
  %226 = load ptr addrspace(271), ptr addrspace(271) %225, align 4, !dbg !1685
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 4, !dbg !1686
  store ptr addrspace(271) %33, ptr addrspace(271) %227, align 4, !dbg !1687
  store ptr addrspace(271) %33, ptr addrspace(271) %225, align 4, !dbg !1688
  br label %228, !dbg !1689

228:                                              ; preds = %32, %222, %8
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1690
  ret void, !dbg !1691
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftQuad_Emit(ptr noundef %0) local_unnamed_addr #0 !dbg !1692 {
    #dbg_value(ptr %0, !1696, !DIExpression(), !1699)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !1700
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 76800, !dbg !1702
  %4 = load i32, ptr addrspace(271) %3, align 16, !dbg !1702
  %5 = icmp sgt i32 %4, 199, !dbg !1703
  br i1 %5, label %6, label %10, !dbg !1704

6:                                                ; preds = %1
  store i32 0, ptr addrspace(271) %3, align 16, !dbg !1705
  %7 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !1707
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 76800
  %9 = load i32, ptr addrspace(271) %8, align 16, !dbg !1708
  br label %10, !dbg !1709

10:                                               ; preds = %6, %1
  %11 = phi i32 [ %9, %6 ], [ %4, %1 ], !dbg !1708
  %12 = phi ptr addrspace(271) [ %7, %6 ], [ %2, %1 ], !dbg !1707
  %13 = trunc i32 %11 to i8, !dbg !1710
    #dbg_value(i8 %13, !1697, !DIExpression(), !1699)
  br label %14, !dbg !1711

14:                                               ; preds = %48, %10
  %15 = phi ptr addrspace(271) [ %12, %10 ], [ %49, %48 ]
  %16 = phi i8 [ %13, %10 ], [ %21, %48 ], !dbg !1699
    #dbg_value(i8 %16, !1697, !DIExpression(), !1699)
  %17 = zext i8 %16 to i32, !dbg !1712
  %18 = getelementptr inbounds nuw %struct.EftQuad, ptr addrspace(271) %15, i32 %17, !dbg !1712
    #dbg_value(ptr addrspace(271) %18, !1698, !DIExpression(), !1699)
  %19 = add i8 %16, 1, !dbg !1714
    #dbg_value(i8 %19, !1697, !DIExpression(), !1699)
  %20 = icmp ugt i8 %19, -57, !dbg !1715
  %21 = select i1 %20, i8 0, i8 %19, !dbg !1717
    #dbg_value(i8 %21, !1697, !DIExpression(), !1699)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 356, !dbg !1718
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1718
  %24 = icmp eq i32 %23, 0, !dbg !1720
  br i1 %24, label %25, label %48, !dbg !1721

25:                                               ; preds = %14
  %26 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1722
  %27 = tail call i32 @EftQuad_InitQuad(ptr noundef %26, ptr noundef %0) #12, !dbg !1723
  %28 = icmp eq i32 %27, 0, !dbg !1724
  br i1 %28, label %29, label %31, !dbg !1725

29:                                               ; preds = %25
  %30 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !1726
  br label %48, !dbg !1725

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 356
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1727
  %34 = or i32 %33, 1, !dbg !1729
  store i32 %34, ptr addrspace(271) %32, align 4, !dbg !1730
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 968, !dbg !1731
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 972, !dbg !1732
    #dbg_value(ptr %35, !1733, !DIExpression(), !1738)
    #dbg_value(ptr %36, !1736, !DIExpression(), !1738)
    #dbg_value(ptr %26, !1737, !DIExpression(), !1738)
  %37 = load ptr addrspace(271), ptr %35, align 4, !dbg !1740
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !1742
  br i1 %38, label %39, label %40, !dbg !1743

39:                                               ; preds = %31
  store ptr addrspace(271) %18, ptr %35, align 4, !dbg !1744
  br label %44, !dbg !1746

40:                                               ; preds = %31
  %41 = load ptr addrspace(271), ptr %36, align 4, !dbg !1747
  %42 = getelementptr inbounds nuw i8, ptr %26, i64 368, !dbg !1749
  store ptr addrspace(271) %41, ptr %42, align 16, !dbg !1750
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 364, !dbg !1751
  store ptr addrspace(271) %18, ptr addrspace(271) %43, align 4, !dbg !1752
  br label %44

44:                                               ; preds = %39, %40
  store ptr addrspace(271) %18, ptr %36, align 4, !dbg !1753
  %45 = zext i8 %21 to i32, !dbg !1754
  %46 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !1755
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 76800, !dbg !1756
  store i32 %45, ptr addrspace(271) %47, align 16, !dbg !1757
  br label %54, !dbg !1758

48:                                               ; preds = %29, %14
  %49 = phi ptr addrspace(271) [ %30, %29 ], [ %15, %14 ], !dbg !1726
  %50 = zext i8 %21 to i32, !dbg !1759
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 76800, !dbg !1760
  %52 = load i32, ptr addrspace(271) %51, align 16, !dbg !1760
  %53 = icmp eq i32 %52, %50, !dbg !1761
  br i1 %53, label %54, label %14, !dbg !1762, !llvm.loop !1763

54:                                               ; preds = %48, %44
  %55 = phi i32 [ 1, %44 ], [ 0, %48 ], !dbg !1699
  ret i32 %55, !dbg !1765
}

; Function Attrs: noimplicitfloat
declare !dbg !1766 dso_local i32 @EftQuad_InitQuad(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_ListAppend(ptr noundef captures(none) %0, ptr noundef captures(none) %1, ptr noundef %2) local_unnamed_addr #4 !dbg !1734 {
    #dbg_value(ptr %0, !1733, !DIExpression(), !1769)
    #dbg_value(ptr %1, !1736, !DIExpression(), !1769)
    #dbg_value(ptr %2, !1737, !DIExpression(), !1769)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !1770
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1771
  br i1 %5, label %6, label %8, !dbg !1772

6:                                                ; preds = %3
  %7 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1773
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !1774
  br label %13, !dbg !1775

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr %1, align 4, !dbg !1776
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 368, !dbg !1777
  store ptr addrspace(271) %9, ptr %10, align 16, !dbg !1778
  %11 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1779
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 364, !dbg !1780
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !1781
  br label %13

13:                                               ; preds = %8, %6
  %14 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1782
  store ptr addrspace(271) %14, ptr %1, align 4, !dbg !1782
  ret void, !dbg !1783
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_CalcKeyDeltas(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1784 {
    #dbg_value(ptr %0, !1799, !DIExpression(), !1805)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1806
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1807
    #dbg_value(ptr addrspace(271) %3, !1800, !DIExpression(), !1805)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 16, !dbg !1808
    #dbg_value(ptr addrspace(271) %4, !1802, !DIExpression(), !1805)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1809
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1810
    #dbg_value(ptr addrspace(271) %6, !1803, !DIExpression(), !1805)
    #dbg_value(i8 0, !1804, !DIExpression(), !1805)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !1811
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1811
  %9 = fcmp ugt float %8, 0.000000e+00, !dbg !1813
  br i1 %9, label %10, label %13, !dbg !1814

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 664
  %12 = load float, ptr addrspace(271) %11, align 8, !dbg !1815
  br label %22, !dbg !1814

13:                                               ; preds = %1
    #dbg_value(i8 1, !1804, !DIExpression(), !1805)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 528, !dbg !1817
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1817
  %16 = fmul float %15, 3.000000e+01, !dbg !1819
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 660, !dbg !1820
  store float %16, ptr addrspace(271) %17, align 4, !dbg !1821
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 532, !dbg !1822
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1822
  %20 = fmul float %16, %19, !dbg !1823
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 664, !dbg !1824
  store float %20, ptr addrspace(271) %21, align 8, !dbg !1825
  br label %22, !dbg !1826

22:                                               ; preds = %10, %13
  %23 = phi float [ %20, %13 ], [ %12, %10 ], !dbg !1815
  %24 = phi i32 [ 1, %13 ], [ 0, %10 ], !dbg !1805
    #dbg_value(i32 %24, !1804, !DIExpression(), !1805)
  %25 = fcmp ugt float %23, %8, !dbg !1827
  br i1 %25, label %33, label %26, !dbg !1828

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !1829
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1829
  %29 = and i32 %28, 16384, !dbg !1830
  %30 = icmp eq i32 %29, 0, !dbg !1831
  br i1 %30, label %31, label %33, !dbg !1832

31:                                               ; preds = %26
  %32 = or disjoint i32 %28, 16384, !dbg !1833
  store i32 %32, ptr addrspace(271) %27, align 4, !dbg !1835
    #dbg_value(i8 2, !1804, !DIExpression(), !1805)
  br label %37, !dbg !1836

33:                                               ; preds = %26, %22
    #dbg_value(i32 %24, !1804, !DIExpression(), !1805)
  %34 = add nsw i32 %24, -1, !dbg !1838
  %35 = and i32 %34, 255, !dbg !1839
  %36 = icmp samesign ult i32 %35, 127, !dbg !1840
  br i1 %36, label %37, label %414, !dbg !1841

37:                                               ; preds = %31, %33
  %38 = phi i32 [ 1, %31 ], [ %34, %33 ]
  %39 = phi i32 [ 2, %31 ], [ %24, %33 ]
  %40 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %4, i32 %39, !dbg !1842
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !1842
  %42 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %4, i32 %38, !dbg !1844
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1844
  %44 = fsub float %41, %43, !dbg !1845
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 376, !dbg !1846
  store float %44, ptr addrspace(271) %45, align 8, !dbg !1847
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !1848
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1848
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !1849
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !1849
  %50 = fsub float %47, %49, !dbg !1850
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 380, !dbg !1851
  store float %50, ptr addrspace(271) %51, align 4, !dbg !1852
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !1853
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !1853
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !1854
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !1854
  %56 = fsub float %53, %55, !dbg !1855
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !1856
  store float %56, ptr addrspace(271) %57, align 8, !dbg !1857
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1858
  %59 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %58, i32 %39, !dbg !1859
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !1859
  %61 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %58, i32 %38, !dbg !1860
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !1860
  %63 = fsub float %60, %62, !dbg !1861
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 388, !dbg !1862
  store float %63, ptr addrspace(271) %64, align 4, !dbg !1863
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1864
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !1864
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !1865
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1865
  %69 = fsub float %66, %68, !dbg !1866
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 392, !dbg !1867
  store float %69, ptr addrspace(271) %70, align 8, !dbg !1868
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 8, !dbg !1869
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !1869
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !1870
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !1870
  %75 = fsub float %72, %74, !dbg !1871
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 396, !dbg !1872
  store float %75, ptr addrspace(271) %76, align 4, !dbg !1873
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !1874
  %78 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %77, i32 %39, !dbg !1875
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !1875
  %80 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %77, i32 %38, !dbg !1876
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !1876
  %82 = fsub float %79, %81, !dbg !1877
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 400, !dbg !1878
  store float %82, ptr addrspace(271) %83, align 8, !dbg !1879
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !1880
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !1880
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !1881
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !1881
  %88 = fsub float %85, %87, !dbg !1882
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 404, !dbg !1883
  store float %88, ptr addrspace(271) %89, align 4, !dbg !1884
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !1885
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !1885
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !1886
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !1886
  %94 = fsub float %91, %93, !dbg !1887
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 408, !dbg !1888
  store float %94, ptr addrspace(271) %95, align 8, !dbg !1889
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !1890
  %97 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %96, i32 %39, !dbg !1891
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !1891
  %99 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %96, i32 %38, !dbg !1892
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !1892
  %101 = fsub float %98, %100, !dbg !1893
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 412, !dbg !1894
  store float %101, ptr addrspace(271) %102, align 4, !dbg !1895
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 4, !dbg !1896
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !1896
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4, !dbg !1897
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !1897
  %107 = fsub float %104, %106, !dbg !1898
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 416, !dbg !1899
  store float %107, ptr addrspace(271) %108, align 8, !dbg !1900
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 8, !dbg !1901
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1901
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 8, !dbg !1902
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !1902
  %113 = fsub float %110, %112, !dbg !1903
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 420, !dbg !1904
  store float %113, ptr addrspace(271) %114, align 4, !dbg !1905
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 396, !dbg !1906
  %116 = getelementptr inbounds nuw float, ptr addrspace(271) %115, i32 %39, !dbg !1907
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !1907
  %118 = getelementptr inbounds float, ptr addrspace(271) %115, i32 %38, !dbg !1908
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !1908
  %120 = fsub float %117, %119, !dbg !1909
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 424, !dbg !1910
  store float %120, ptr addrspace(271) %121, align 8, !dbg !1911
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 408, !dbg !1912
  %123 = getelementptr inbounds nuw float, ptr addrspace(271) %122, i32 %39, !dbg !1913
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !1913
  %125 = getelementptr inbounds float, ptr addrspace(271) %122, i32 %38, !dbg !1914
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !1914
  %127 = fsub float %124, %126, !dbg !1915
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 428, !dbg !1916
  store float %127, ptr addrspace(271) %128, align 4, !dbg !1917
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 420, !dbg !1918
  %130 = getelementptr inbounds nuw float, ptr addrspace(271) %129, i32 %39, !dbg !1919
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !1919
  %132 = getelementptr inbounds float, ptr addrspace(271) %129, i32 %38, !dbg !1920
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !1920
  %134 = fsub float %131, %133, !dbg !1921
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 432, !dbg !1922
  store float %134, ptr addrspace(271) %135, align 8, !dbg !1923
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 444, !dbg !1924
  %137 = getelementptr inbounds nuw float, ptr addrspace(271) %136, i32 %39, !dbg !1925
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !1925
  %139 = getelementptr inbounds float, ptr addrspace(271) %136, i32 %38, !dbg !1926
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1926
  %141 = fsub float %138, %140, !dbg !1927
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 440, !dbg !1928
  store float %141, ptr addrspace(271) %142, align 8, !dbg !1929
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 468, !dbg !1930
  %144 = getelementptr inbounds nuw float, ptr addrspace(271) %143, i32 %39, !dbg !1931
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !1931
  %146 = getelementptr inbounds float, ptr addrspace(271) %143, i32 %38, !dbg !1932
  %147 = load float, ptr addrspace(271) %146, align 4, !dbg !1932
  %148 = fsub float %145, %147, !dbg !1933
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 448, !dbg !1934
  store float %148, ptr addrspace(271) %149, align 8, !dbg !1935
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 432, !dbg !1936
  %151 = getelementptr inbounds nuw float, ptr addrspace(271) %150, i32 %39, !dbg !1937
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !1937
  %153 = getelementptr inbounds float, ptr addrspace(271) %150, i32 %38, !dbg !1938
  %154 = load float, ptr addrspace(271) %153, align 4, !dbg !1938
  %155 = fsub float %152, %154, !dbg !1939
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 436, !dbg !1940
  store float %155, ptr addrspace(271) %156, align 4, !dbg !1941
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 456, !dbg !1942
  %158 = getelementptr inbounds nuw float, ptr addrspace(271) %157, i32 %39, !dbg !1943
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !1943
  %160 = getelementptr inbounds float, ptr addrspace(271) %157, i32 %38, !dbg !1944
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !1944
  %162 = fsub float %159, %161, !dbg !1945
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 444, !dbg !1946
  store float %162, ptr addrspace(271) %163, align 4, !dbg !1947
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 480, !dbg !1948
  %165 = getelementptr inbounds nuw float, ptr addrspace(271) %164, i32 %39, !dbg !1949
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !1949
  %167 = getelementptr inbounds float, ptr addrspace(271) %164, i32 %38, !dbg !1950
  %168 = load float, ptr addrspace(271) %167, align 4, !dbg !1950
  %169 = fsub float %166, %168, !dbg !1951
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 452, !dbg !1952
  store float %169, ptr addrspace(271) %170, align 4, !dbg !1953
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 492, !dbg !1954
  %172 = getelementptr inbounds nuw float, ptr addrspace(271) %171, i32 %39, !dbg !1955
  %173 = load float, ptr addrspace(271) %172, align 4, !dbg !1955
  %174 = getelementptr inbounds float, ptr addrspace(271) %171, i32 %38, !dbg !1956
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !1956
  %176 = fsub float %173, %175, !dbg !1957
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 456, !dbg !1958
  store float %176, ptr addrspace(271) %177, align 8, !dbg !1959
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 504, !dbg !1960
  %179 = getelementptr inbounds nuw float, ptr addrspace(271) %178, i32 %39, !dbg !1961
  %180 = load float, ptr addrspace(271) %179, align 4, !dbg !1961
  %181 = getelementptr inbounds float, ptr addrspace(271) %178, i32 %38, !dbg !1962
  %182 = load float, ptr addrspace(271) %181, align 4, !dbg !1962
  %183 = fsub float %180, %182, !dbg !1963
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 460, !dbg !1964
  store float %183, ptr addrspace(271) %184, align 4, !dbg !1965
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 516, !dbg !1966
  %186 = getelementptr inbounds nuw float, ptr addrspace(271) %185, i32 %39, !dbg !1967
  %187 = load float, ptr addrspace(271) %186, align 4, !dbg !1967
  %188 = getelementptr inbounds float, ptr addrspace(271) %185, i32 %38, !dbg !1968
  %189 = load float, ptr addrspace(271) %188, align 4, !dbg !1968
  %190 = fsub float %187, %189, !dbg !1969
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 464, !dbg !1970
  store float %190, ptr addrspace(271) %191, align 8, !dbg !1971
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 568, !dbg !1972
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 %39, !dbg !1973
  %194 = load i8, ptr addrspace(271) %193, align 1, !dbg !1973
  %195 = zext i8 %194 to i32, !dbg !1973
  %196 = getelementptr inbounds i8, ptr addrspace(271) %192, i32 %38, !dbg !1974
  %197 = load i8, ptr addrspace(271) %196, align 1, !dbg !1974
  %198 = zext i8 %197 to i32, !dbg !1974
  %199 = sub nsw i32 %195, %198, !dbg !1975
  %200 = sitofp i32 %199 to float, !dbg !1976
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 468, !dbg !1977
  store float %200, ptr addrspace(271) %201, align 4, !dbg !1978
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 571, !dbg !1979
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 %39, !dbg !1980
  %204 = load i8, ptr addrspace(271) %203, align 1, !dbg !1980
  %205 = zext i8 %204 to i32, !dbg !1980
  %206 = getelementptr inbounds i8, ptr addrspace(271) %202, i32 %38, !dbg !1981
  %207 = load i8, ptr addrspace(271) %206, align 1, !dbg !1981
  %208 = zext i8 %207 to i32, !dbg !1981
  %209 = sub nsw i32 %205, %208, !dbg !1982
  %210 = sitofp i32 %209 to float, !dbg !1983
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 472, !dbg !1984
  store float %210, ptr addrspace(271) %211, align 8, !dbg !1985
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !1986
  %213 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %212, i32 %39, !dbg !1987
  %214 = load float, ptr addrspace(271) %213, align 4, !dbg !1987
  %215 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %212, i32 %38, !dbg !1988
  %216 = load float, ptr addrspace(271) %215, align 4, !dbg !1988
  %217 = fsub float %214, %216, !dbg !1989
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 476, !dbg !1990
  store float %217, ptr addrspace(271) %218, align 4, !dbg !1991
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4, !dbg !1992
  %220 = load float, ptr addrspace(271) %219, align 4, !dbg !1992
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 4, !dbg !1993
  %222 = load float, ptr addrspace(271) %221, align 4, !dbg !1993
  %223 = fsub float %220, %222, !dbg !1994
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 480, !dbg !1995
  store float %223, ptr addrspace(271) %224, align 8, !dbg !1996
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 8, !dbg !1997
  %226 = load float, ptr addrspace(271) %225, align 4, !dbg !1997
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 8, !dbg !1998
  %228 = load float, ptr addrspace(271) %227, align 4, !dbg !1998
  %229 = fsub float %226, %228, !dbg !1999
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 484, !dbg !2000
  store float %229, ptr addrspace(271) %230, align 4, !dbg !2001
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !2002
  %232 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %231, i32 %39, !dbg !2003
  %233 = load float, ptr addrspace(271) %232, align 4, !dbg !2003
  %234 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %231, i32 %38, !dbg !2004
  %235 = load float, ptr addrspace(271) %234, align 4, !dbg !2004
  %236 = fsub float %233, %235, !dbg !2005
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 488, !dbg !2006
  store float %236, ptr addrspace(271) %237, align 8, !dbg !2007
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 4, !dbg !2008
  %239 = load float, ptr addrspace(271) %238, align 4, !dbg !2008
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4, !dbg !2009
  %241 = load float, ptr addrspace(271) %240, align 4, !dbg !2009
  %242 = fsub float %239, %241, !dbg !2010
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 492, !dbg !2011
  store float %242, ptr addrspace(271) %243, align 4, !dbg !2012
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 8, !dbg !2013
  %245 = load float, ptr addrspace(271) %244, align 4, !dbg !2013
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 8, !dbg !2014
  %247 = load float, ptr addrspace(271) %246, align 4, !dbg !2014
  %248 = fsub float %245, %247, !dbg !2015
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 496, !dbg !2016
  store float %248, ptr addrspace(271) %249, align 8, !dbg !2017
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 216, !dbg !2018
  %251 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %250, i32 %39, !dbg !2019
  %252 = load float, ptr addrspace(271) %251, align 4, !dbg !2019
  %253 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %250, i32 %38, !dbg !2020
  %254 = load float, ptr addrspace(271) %253, align 4, !dbg !2020
  %255 = fsub float %252, %254, !dbg !2021
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 500, !dbg !2022
  store float %255, ptr addrspace(271) %256, align 4, !dbg !2023
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 4, !dbg !2024
  %258 = load float, ptr addrspace(271) %257, align 4, !dbg !2024
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 4, !dbg !2025
  %260 = load float, ptr addrspace(271) %259, align 4, !dbg !2025
  %261 = fsub float %258, %260, !dbg !2026
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 504, !dbg !2027
  store float %261, ptr addrspace(271) %262, align 8, !dbg !2028
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 8, !dbg !2029
  %264 = load float, ptr addrspace(271) %263, align 4, !dbg !2029
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 8, !dbg !2030
  %266 = load float, ptr addrspace(271) %265, align 4, !dbg !2030
  %267 = fsub float %264, %266, !dbg !2031
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 508, !dbg !2032
  store float %267, ptr addrspace(271) %268, align 4, !dbg !2033
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !2034
  %270 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %269, i32 %39, !dbg !2035
  %271 = load float, ptr addrspace(271) %270, align 4, !dbg !2035
  %272 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %269, i32 %38, !dbg !2036
  %273 = load float, ptr addrspace(271) %272, align 4, !dbg !2036
  %274 = fsub float %271, %273, !dbg !2037
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !2038
  store float %274, ptr addrspace(271) %275, align 8, !dbg !2039
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 4, !dbg !2040
  %277 = load float, ptr addrspace(271) %276, align 4, !dbg !2040
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 4, !dbg !2041
  %279 = load float, ptr addrspace(271) %278, align 4, !dbg !2041
  %280 = fsub float %277, %279, !dbg !2042
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 516, !dbg !2043
  store float %280, ptr addrspace(271) %281, align 4, !dbg !2044
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 8, !dbg !2045
  %283 = load float, ptr addrspace(271) %282, align 4, !dbg !2045
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 8, !dbg !2046
  %285 = load float, ptr addrspace(271) %284, align 4, !dbg !2046
  %286 = fsub float %283, %285, !dbg !2047
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 520, !dbg !2048
  store float %286, ptr addrspace(271) %287, align 8, !dbg !2049
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !2050
  %289 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %288, i32 %39, !dbg !2051
  %290 = load float, ptr addrspace(271) %289, align 4, !dbg !2051
  %291 = getelementptr inbounds %union.EftYVec3, ptr addrspace(271) %288, i32 %38, !dbg !2052
  %292 = load float, ptr addrspace(271) %291, align 4, !dbg !2052
  %293 = fsub float %290, %292, !dbg !2053
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 524, !dbg !2054
  store float %293, ptr addrspace(271) %294, align 4, !dbg !2055
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 4, !dbg !2056
  %296 = load float, ptr addrspace(271) %295, align 4, !dbg !2056
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 4, !dbg !2057
  %298 = load float, ptr addrspace(271) %297, align 4, !dbg !2057
  %299 = fsub float %296, %298, !dbg !2058
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 528, !dbg !2059
  store float %299, ptr addrspace(271) %300, align 8, !dbg !2060
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 8, !dbg !2061
  %302 = load float, ptr addrspace(271) %301, align 4, !dbg !2061
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 8, !dbg !2062
  %304 = load float, ptr addrspace(271) %303, align 4, !dbg !2062
  %305 = fsub float %302, %304, !dbg !2063
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 532, !dbg !2064
  store float %305, ptr addrspace(271) %306, align 4, !dbg !2065
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 360, !dbg !2066
  %308 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %307, i32 %39, !dbg !2067
  %309 = load float, ptr addrspace(271) %308, align 4, !dbg !2067
  %310 = getelementptr inbounds %union.EftYPair, ptr addrspace(271) %307, i32 %38, !dbg !2068
  %311 = load float, ptr addrspace(271) %310, align 4, !dbg !2068
  %312 = fsub float %309, %311, !dbg !2069
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 536, !dbg !2070
  store float %312, ptr addrspace(271) %313, align 8, !dbg !2071
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 4, !dbg !2072
  %315 = load float, ptr addrspace(271) %314, align 4, !dbg !2072
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 4, !dbg !2073
  %317 = load float, ptr addrspace(271) %316, align 4, !dbg !2073
  %318 = fsub float %315, %317, !dbg !2074
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 540, !dbg !2075
  store float %318, ptr addrspace(271) %319, align 4, !dbg !2076
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !2077
  %321 = getelementptr inbounds nuw float, ptr addrspace(271) %320, i32 %39, !dbg !2078
  %322 = load float, ptr addrspace(271) %321, align 4, !dbg !2078
  %323 = getelementptr inbounds float, ptr addrspace(271) %320, i32 %38, !dbg !2079
  %324 = load float, ptr addrspace(271) %323, align 4, !dbg !2079
  %325 = fsub float %322, %324, !dbg !2080
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 544, !dbg !2081
  store float %325, ptr addrspace(271) %326, align 8, !dbg !2082
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 560, !dbg !2083
  %328 = addrspacecast ptr addrspace(271) %327 to ptr, !dbg !2084
  %329 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %6, i32 %39, !dbg !2085
  %330 = addrspacecast ptr addrspace(271) %329 to ptr, !dbg !2086
  %331 = getelementptr inbounds %union.EftYVec, ptr addrspace(271) %6, i32 %38, !dbg !2087
  %332 = addrspacecast ptr addrspace(271) %331 to ptr, !dbg !2088
  tail call void @Vec4_Sub(ptr noundef %328, ptr noundef %330, ptr noundef %332) #12, !dbg !2089
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 576, !dbg !2090
  %334 = addrspacecast ptr addrspace(271) %333 to ptr, !dbg !2091
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !2092
  %336 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %335, i32 %39, !dbg !2093
  %337 = addrspacecast ptr addrspace(271) %336 to ptr, !dbg !2094
  %338 = getelementptr inbounds %union.EftYVec, ptr addrspace(271) %335, i32 %38, !dbg !2095
  %339 = addrspacecast ptr addrspace(271) %338 to ptr, !dbg !2096
  tail call void @Vec4_Sub(ptr noundef %334, ptr noundef %337, ptr noundef %339) #12, !dbg !2097
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 592, !dbg !2098
  %341 = addrspacecast ptr addrspace(271) %340 to ptr, !dbg !2099
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !2100
  %343 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %342, i32 %39, !dbg !2101
  %344 = addrspacecast ptr addrspace(271) %343 to ptr, !dbg !2102
  %345 = getelementptr inbounds %union.EftYVec, ptr addrspace(271) %342, i32 %38, !dbg !2103
  %346 = addrspacecast ptr addrspace(271) %345 to ptr, !dbg !2104
  tail call void @Vec4_Sub(ptr noundef %341, ptr noundef %344, ptr noundef %346) #12, !dbg !2105
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 608, !dbg !2106
  %348 = addrspacecast ptr addrspace(271) %347 to ptr, !dbg !2107
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !2108
  %350 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %349, i32 %39, !dbg !2109
  %351 = addrspacecast ptr addrspace(271) %350 to ptr, !dbg !2110
  %352 = getelementptr inbounds %union.EftYVec, ptr addrspace(271) %349, i32 %38, !dbg !2111
  %353 = addrspacecast ptr addrspace(271) %352 to ptr, !dbg !2112
  tail call void @Vec4_Sub(ptr noundef %348, ptr noundef %351, ptr noundef %353) #12, !dbg !2113
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !2114
  %355 = getelementptr inbounds nuw float, ptr addrspace(271) %354, i32 %39, !dbg !2115
  %356 = load float, ptr addrspace(271) %355, align 4, !dbg !2115
  %357 = getelementptr inbounds float, ptr addrspace(271) %354, i32 %38, !dbg !2116
  %358 = load float, ptr addrspace(271) %357, align 4, !dbg !2116
  %359 = fsub float %356, %358, !dbg !2117
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 624, !dbg !2118
  store float %359, ptr addrspace(271) %360, align 8, !dbg !2119
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 204, !dbg !2120
  %362 = getelementptr inbounds nuw float, ptr addrspace(271) %361, i32 %39, !dbg !2121
  %363 = load float, ptr addrspace(271) %362, align 4, !dbg !2121
  %364 = getelementptr inbounds float, ptr addrspace(271) %361, i32 %38, !dbg !2122
  %365 = load float, ptr addrspace(271) %364, align 4, !dbg !2122
  %366 = fsub float %363, %365, !dbg !2123
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 628, !dbg !2124
  store float %366, ptr addrspace(271) %367, align 4, !dbg !2125
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 216, !dbg !2126
  %369 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %368, i32 %39, !dbg !2127
  %370 = load float, ptr addrspace(271) %369, align 8, !dbg !2127
  %371 = getelementptr inbounds %union.EftYPair, ptr addrspace(271) %368, i32 %38, !dbg !2128
  %372 = load float, ptr addrspace(271) %371, align 8, !dbg !2128
  %373 = fsub float %370, %372, !dbg !2129
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 632, !dbg !2130
  store float %373, ptr addrspace(271) %374, align 8, !dbg !2131
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !2132
  %376 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %375, i32 %39, !dbg !2133
  %377 = load float, ptr addrspace(271) %376, align 8, !dbg !2133
  %378 = getelementptr inbounds %union.EftYPair, ptr addrspace(271) %375, i32 %38, !dbg !2134
  %379 = load float, ptr addrspace(271) %378, align 8, !dbg !2134
  %380 = fsub float %377, %379, !dbg !2135
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 636, !dbg !2136
  store float %380, ptr addrspace(271) %381, align 4, !dbg !2137
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 264, !dbg !2138
  %383 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %382, i32 %39, !dbg !2139
  %384 = load float, ptr addrspace(271) %383, align 8, !dbg !2139
  %385 = getelementptr inbounds %union.EftYPair, ptr addrspace(271) %382, i32 %38, !dbg !2140
  %386 = load float, ptr addrspace(271) %385, align 8, !dbg !2140
  %387 = fsub float %384, %386, !dbg !2141
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 640, !dbg !2142
  store float %387, ptr addrspace(271) %388, align 8, !dbg !2143
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 4, !dbg !2144
  %390 = load float, ptr addrspace(271) %389, align 4, !dbg !2144
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 4, !dbg !2145
  %392 = load float, ptr addrspace(271) %391, align 4, !dbg !2145
  %393 = fsub float %390, %392, !dbg !2146
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 644, !dbg !2147
  store float %393, ptr addrspace(271) %394, align 4, !dbg !2148
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 4, !dbg !2149
  %396 = load float, ptr addrspace(271) %395, align 4, !dbg !2149
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 4, !dbg !2150
  %398 = load float, ptr addrspace(271) %397, align 4, !dbg !2150
  %399 = fsub float %396, %398, !dbg !2151
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 648, !dbg !2152
  store float %399, ptr addrspace(271) %400, align 8, !dbg !2153
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 4, !dbg !2154
  %402 = load float, ptr addrspace(271) %401, align 4, !dbg !2154
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 4, !dbg !2155
  %404 = load float, ptr addrspace(271) %403, align 4, !dbg !2155
  %405 = fsub float %402, %404, !dbg !2156
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 652, !dbg !2157
  store float %405, ptr addrspace(271) %406, align 4, !dbg !2158
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 288, !dbg !2159
  %408 = getelementptr inbounds nuw float, ptr addrspace(271) %407, i32 %39, !dbg !2160
  %409 = load float, ptr addrspace(271) %408, align 4, !dbg !2160
  %410 = getelementptr inbounds float, ptr addrspace(271) %407, i32 %38, !dbg !2161
  %411 = load float, ptr addrspace(271) %410, align 4, !dbg !2161
  %412 = fsub float %409, %411, !dbg !2162
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 656, !dbg !2163
  store float %412, ptr addrspace(271) %413, align 8, !dbg !2164
  br label %414, !dbg !2165

414:                                              ; preds = %37, %33
  ret void, !dbg !2166
}

; Function Attrs: noimplicitfloat
declare !dbg !2167 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Animate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2168 {
  %2 = alloca %union.EftYVec, align 16, !DIAssignID !2177
    #dbg_assign(i1 poison, !2171, !DIExpression(), !2177, ptr %2, !DIExpression(), !2178)
    #dbg_value(ptr %0, !2170, !DIExpression(), !2178)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2179
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2180
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2181
    #dbg_value(ptr addrspace(271) %4, !2173, !DIExpression(), !2178)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !2182
    #dbg_value(ptr addrspace(271) %5, !2174, !DIExpression(), !2178)
    #dbg_value(i32 0, !2172, !DIExpression(), !2178)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2183
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2184
    #dbg_value(ptr addrspace(271) %7, !2175, !DIExpression(), !2178)
  %8 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #12, !dbg !2185
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 964, !dbg !2186
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2186
  %11 = and i32 %10, 16384, !dbg !2188
  %12 = icmp eq i32 %11, 0, !dbg !2189
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !2190
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !2190
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 664, !dbg !2190
  %16 = load float, ptr addrspace(271) %15, align 8, !dbg !2190
  br i1 %12, label %17, label %19, !dbg !2191

17:                                               ; preds = %1
  %18 = fdiv float %14, %16, !dbg !2192
    #dbg_value(float %18, !2176, !DIExpression(), !2178)
  br label %25, !dbg !2194

19:                                               ; preds = %1
    #dbg_value(i32 1, !2172, !DIExpression(), !2178)
  %20 = fsub float %14, %16, !dbg !2195
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 660, !dbg !2197
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2197
  %23 = fsub float %22, %16, !dbg !2198
  %24 = fdiv float %20, %23, !dbg !2199
    #dbg_value(float %24, !2176, !DIExpression(), !2178)
  br label %25

25:                                               ; preds = %19, %17
  %26 = phi i32 [ 1, %19 ], [ 0, %17 ], !dbg !2178
  %27 = phi float [ %24, %19 ], [ %18, %17 ], !dbg !2190
    #dbg_value(float %27, !2176, !DIExpression(), !2178)
    #dbg_value(i64 poison, !2172, !DIExpression(), !2178)
  %28 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %5, i32 %26, !dbg !2200
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2200
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 376, !dbg !2201
  %31 = load float, ptr addrspace(271) %30, align 8, !dbg !2202
  %32 = fmul float %27, %31, !dbg !2203
  %33 = fadd float %29, %32, !dbg !2204
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 668, !dbg !2205
  store float %33, ptr addrspace(271) %34, align 4, !dbg !2206
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !2207
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2207
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !2208
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !2208
  %39 = fmul float %27, %38, !dbg !2209
  %40 = fadd float %36, %39, !dbg !2210
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 672, !dbg !2211
  store float %40, ptr addrspace(271) %41, align 8, !dbg !2212
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !2213
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !2213
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !2214
  %45 = load float, ptr addrspace(271) %44, align 8, !dbg !2214
  %46 = fmul float %27, %45, !dbg !2215
  %47 = fadd float %43, %46, !dbg !2216
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 676, !dbg !2217
  store float %47, ptr addrspace(271) %48, align 4, !dbg !2218
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !2219
  %50 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %49, i32 %26, !dbg !2220
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !2220
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 388, !dbg !2221
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !2222
  %54 = fmul float %27, %53, !dbg !2223
  %55 = fadd float %51, %54, !dbg !2224
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 680, !dbg !2225
  store float %55, ptr addrspace(271) %56, align 8, !dbg !2226
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !2227
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !2227
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !2228
  %60 = load float, ptr addrspace(271) %59, align 8, !dbg !2228
  %61 = fmul float %27, %60, !dbg !2229
  %62 = fadd float %58, %61, !dbg !2230
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 684, !dbg !2231
  store float %62, ptr addrspace(271) %63, align 4, !dbg !2232
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8, !dbg !2233
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !2233
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 396, !dbg !2234
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !2234
  %68 = fmul float %27, %67, !dbg !2235
  %69 = fadd float %65, %68, !dbg !2236
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 688, !dbg !2237
  store float %69, ptr addrspace(271) %70, align 8, !dbg !2238
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !2239
  %72 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %71, i32 %26, !dbg !2240
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !2240
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 400, !dbg !2241
  %75 = load float, ptr addrspace(271) %74, align 8, !dbg !2242
  %76 = fmul float %27, %75, !dbg !2243
  %77 = fadd float %73, %76, !dbg !2244
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 692, !dbg !2245
  store float %77, ptr addrspace(271) %78, align 4, !dbg !2246
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 4, !dbg !2247
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !2247
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 404, !dbg !2248
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !2248
  %83 = fmul float %27, %82, !dbg !2249
  %84 = fadd float %80, %83, !dbg !2250
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 696, !dbg !2251
  store float %84, ptr addrspace(271) %85, align 8, !dbg !2252
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !2253
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !2253
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 408, !dbg !2254
  %89 = load float, ptr addrspace(271) %88, align 8, !dbg !2254
  %90 = fmul float %27, %89, !dbg !2255
  %91 = fadd float %87, %90, !dbg !2256
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 700, !dbg !2257
  store float %91, ptr addrspace(271) %92, align 4, !dbg !2258
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 108, !dbg !2259
  %94 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %93, i32 %26, !dbg !2260
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !2260
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 412, !dbg !2261
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !2262
  %98 = fmul float %27, %97, !dbg !2263
  %99 = fadd float %95, %98, !dbg !2264
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 704, !dbg !2265
  store float %99, ptr addrspace(271) %100, align 8, !dbg !2266
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 4, !dbg !2267
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !2267
  %103 = fadd float %98, %102, !dbg !2268
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 708, !dbg !2269
  store float %103, ptr addrspace(271) %104, align 4, !dbg !2270
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 8, !dbg !2271
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !2271
  %107 = fadd float %98, %106, !dbg !2272
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 712, !dbg !2273
  store float %107, ptr addrspace(271) %108, align 8, !dbg !2274
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 420, !dbg !2275
  %110 = getelementptr inbounds nuw float, ptr addrspace(271) %109, i32 %26, !dbg !2276
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !2276
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 432, !dbg !2277
  %113 = load float, ptr addrspace(271) %112, align 8, !dbg !2277
  %114 = fmul float %27, %113, !dbg !2278
  %115 = fadd float %111, %114, !dbg !2279
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 724, !dbg !2280
  store float %115, ptr addrspace(271) %116, align 4, !dbg !2281
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 444, !dbg !2282
  %118 = getelementptr inbounds nuw float, ptr addrspace(271) %117, i32 %26, !dbg !2283
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !2283
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 440, !dbg !2284
  %121 = load float, ptr addrspace(271) %120, align 8, !dbg !2284
  %122 = fmul float %27, %121, !dbg !2285
  %123 = fadd float %119, %122, !dbg !2286
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 732, !dbg !2287
  store float %123, ptr addrspace(271) %124, align 4, !dbg !2288
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 468, !dbg !2289
  %126 = getelementptr inbounds nuw float, ptr addrspace(271) %125, i32 %26, !dbg !2290
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !2290
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 448, !dbg !2291
  %129 = load float, ptr addrspace(271) %128, align 8, !dbg !2291
  %130 = fmul float %27, %129, !dbg !2292
  %131 = fadd float %127, %130, !dbg !2293
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 740, !dbg !2294
  store float %131, ptr addrspace(271) %132, align 4, !dbg !2295
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 432, !dbg !2296
  %134 = getelementptr inbounds nuw float, ptr addrspace(271) %133, i32 %26, !dbg !2297
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !2297
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 436, !dbg !2298
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !2298
  %138 = fmul float %27, %137, !dbg !2299
  %139 = fadd float %135, %138, !dbg !2300
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 728, !dbg !2301
  store float %139, ptr addrspace(271) %140, align 8, !dbg !2302
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 456, !dbg !2303
  %142 = getelementptr inbounds nuw float, ptr addrspace(271) %141, i32 %26, !dbg !2304
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !2304
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 444, !dbg !2305
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !2305
  %146 = fmul float %27, %145, !dbg !2306
  %147 = fadd float %143, %146, !dbg !2307
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 736, !dbg !2308
  store float %147, ptr addrspace(271) %148, align 8, !dbg !2309
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 480, !dbg !2310
  %150 = getelementptr inbounds nuw float, ptr addrspace(271) %149, i32 %26, !dbg !2311
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !2311
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 452, !dbg !2312
  %153 = load float, ptr addrspace(271) %152, align 4, !dbg !2312
  %154 = fmul float %27, %153, !dbg !2313
  %155 = fadd float %151, %154, !dbg !2314
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 744, !dbg !2315
  store float %155, ptr addrspace(271) %156, align 8, !dbg !2316
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !2317
  %158 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %157, i32 %26, !dbg !2318
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !2318
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 476, !dbg !2319
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !2320
  %162 = fmul float %27, %161, !dbg !2321
  %163 = fadd float %159, %162, !dbg !2322
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 760, !dbg !2323
  store float %163, ptr addrspace(271) %164, align 8, !dbg !2324
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 4, !dbg !2325
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !2325
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 480, !dbg !2326
  %168 = load float, ptr addrspace(271) %167, align 8, !dbg !2326
  %169 = fmul float %27, %168, !dbg !2327
  %170 = fadd float %166, %169, !dbg !2328
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 764, !dbg !2329
  store float %170, ptr addrspace(271) %171, align 4, !dbg !2330
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 8, !dbg !2331
  %173 = load float, ptr addrspace(271) %172, align 4, !dbg !2331
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 484, !dbg !2332
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !2332
  %176 = fmul float %27, %175, !dbg !2333
  %177 = fadd float %173, %176, !dbg !2334
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 768, !dbg !2335
  store float %177, ptr addrspace(271) %178, align 8, !dbg !2336
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 180, !dbg !2337
  %180 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %179, i32 %26, !dbg !2338
  %181 = load float, ptr addrspace(271) %180, align 4, !dbg !2338
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 488, !dbg !2339
  %183 = load float, ptr addrspace(271) %182, align 8, !dbg !2340
  %184 = fmul float %27, %183, !dbg !2341
  %185 = fadd float %181, %184, !dbg !2342
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 772, !dbg !2343
  store float %185, ptr addrspace(271) %186, align 4, !dbg !2344
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 4, !dbg !2345
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !2345
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 492, !dbg !2346
  %190 = load float, ptr addrspace(271) %189, align 4, !dbg !2346
  %191 = fmul float %27, %190, !dbg !2347
  %192 = fadd float %188, %191, !dbg !2348
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 776, !dbg !2349
  store float %192, ptr addrspace(271) %193, align 8, !dbg !2350
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 8, !dbg !2351
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !2351
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 496, !dbg !2352
  %197 = load float, ptr addrspace(271) %196, align 8, !dbg !2352
  %198 = fmul float %27, %197, !dbg !2353
  %199 = fadd float %195, %198, !dbg !2354
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 780, !dbg !2355
  store float %199, ptr addrspace(271) %200, align 4, !dbg !2356
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216, !dbg !2357
  %202 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %201, i32 %26, !dbg !2358
  %203 = load float, ptr addrspace(271) %202, align 4, !dbg !2358
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 500, !dbg !2359
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !2360
  %206 = fmul float %27, %205, !dbg !2361
  %207 = fadd float %203, %206, !dbg !2362
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 784, !dbg !2363
  store float %207, ptr addrspace(271) %208, align 8, !dbg !2364
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 4, !dbg !2365
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !2365
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 504, !dbg !2366
  %212 = load float, ptr addrspace(271) %211, align 8, !dbg !2366
  %213 = fmul float %27, %212, !dbg !2367
  %214 = fadd float %210, %213, !dbg !2368
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 788, !dbg !2369
  store float %214, ptr addrspace(271) %215, align 4, !dbg !2370
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 8, !dbg !2371
  %217 = load float, ptr addrspace(271) %216, align 4, !dbg !2371
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 508, !dbg !2372
  %219 = load float, ptr addrspace(271) %218, align 4, !dbg !2372
  %220 = fmul float %27, %219, !dbg !2373
  %221 = fadd float %217, %220, !dbg !2374
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 792, !dbg !2375
  store float %221, ptr addrspace(271) %222, align 8, !dbg !2376
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !2377
  %224 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %223, i32 %26, !dbg !2378
  %225 = load float, ptr addrspace(271) %224, align 4, !dbg !2378
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 512, !dbg !2379
  %227 = load float, ptr addrspace(271) %226, align 8, !dbg !2380
  %228 = fmul float %27, %227, !dbg !2381
  %229 = fadd float %225, %228, !dbg !2382
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 808, !dbg !2383
  store float %229, ptr addrspace(271) %230, align 8, !dbg !2384
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 4, !dbg !2385
  %232 = load float, ptr addrspace(271) %231, align 4, !dbg !2385
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 516, !dbg !2386
  %234 = load float, ptr addrspace(271) %233, align 4, !dbg !2386
  %235 = fmul float %27, %234, !dbg !2387
  %236 = fadd float %232, %235, !dbg !2388
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 812, !dbg !2389
  store float %236, ptr addrspace(271) %237, align 4, !dbg !2390
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 8, !dbg !2391
  %239 = load float, ptr addrspace(271) %238, align 4, !dbg !2391
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 520, !dbg !2392
  %241 = load float, ptr addrspace(271) %240, align 8, !dbg !2392
  %242 = fmul float %27, %241, !dbg !2393
  %243 = fadd float %239, %242, !dbg !2394
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 816, !dbg !2395
  store float %243, ptr addrspace(271) %244, align 8, !dbg !2396
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 324, !dbg !2397
  %246 = getelementptr inbounds nuw %union.EftYVec3, ptr addrspace(271) %245, i32 %26, !dbg !2398
  %247 = load float, ptr addrspace(271) %246, align 4, !dbg !2398
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 524, !dbg !2399
  %249 = load float, ptr addrspace(271) %248, align 4, !dbg !2400
  %250 = fmul float %27, %249, !dbg !2401
  %251 = fadd float %247, %250, !dbg !2402
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 820, !dbg !2403
  store float %251, ptr addrspace(271) %252, align 4, !dbg !2404
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 4, !dbg !2405
  %254 = load float, ptr addrspace(271) %253, align 4, !dbg !2405
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 528, !dbg !2406
  %256 = load float, ptr addrspace(271) %255, align 8, !dbg !2406
  %257 = fmul float %27, %256, !dbg !2407
  %258 = fadd float %254, %257, !dbg !2408
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 824, !dbg !2409
  store float %258, ptr addrspace(271) %259, align 8, !dbg !2410
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 8, !dbg !2411
  %261 = load float, ptr addrspace(271) %260, align 4, !dbg !2411
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 532, !dbg !2412
  %263 = load float, ptr addrspace(271) %262, align 4, !dbg !2412
  %264 = fmul float %27, %263, !dbg !2413
  %265 = fadd float %261, %264, !dbg !2414
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 828, !dbg !2415
  store float %265, ptr addrspace(271) %266, align 4, !dbg !2416
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 360, !dbg !2417
  %268 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %267, i32 %26, !dbg !2418
  %269 = load float, ptr addrspace(271) %268, align 4, !dbg !2418
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 536, !dbg !2419
  %271 = load float, ptr addrspace(271) %270, align 8, !dbg !2420
  %272 = fmul float %27, %271, !dbg !2421
  %273 = fadd float %269, %272, !dbg !2422
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 832, !dbg !2423
  store float %273, ptr addrspace(271) %274, align 8, !dbg !2424
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 4, !dbg !2425
  %276 = load float, ptr addrspace(271) %275, align 4, !dbg !2425
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 540, !dbg !2426
  %278 = load float, ptr addrspace(271) %277, align 4, !dbg !2426
  %279 = fmul float %27, %278, !dbg !2427
  %280 = fadd float %276, %279, !dbg !2428
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 836, !dbg !2429
  store float %280, ptr addrspace(271) %281, align 4, !dbg !2430
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384, !dbg !2431
  %283 = getelementptr inbounds nuw float, ptr addrspace(271) %282, i32 %26, !dbg !2432
  %284 = load float, ptr addrspace(271) %283, align 4, !dbg !2432
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 544, !dbg !2433
  %286 = load float, ptr addrspace(271) %285, align 8, !dbg !2433
  %287 = fmul float %27, %286, !dbg !2434
  %288 = fadd float %284, %287, !dbg !2435
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 840, !dbg !2436
  store float %288, ptr addrspace(271) %289, align 8, !dbg !2437
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 396, !dbg !2438
  %291 = getelementptr inbounds nuw float, ptr addrspace(271) %290, i32 %26, !dbg !2439
  %292 = load float, ptr addrspace(271) %291, align 4, !dbg !2439
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 424, !dbg !2440
  %294 = load float, ptr addrspace(271) %293, align 8, !dbg !2440
  %295 = fmul float %27, %294, !dbg !2441
  %296 = fadd float %292, %295, !dbg !2442
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 716, !dbg !2443
  store float %296, ptr addrspace(271) %297, align 4, !dbg !2444
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 408, !dbg !2445
  %299 = getelementptr inbounds nuw float, ptr addrspace(271) %298, i32 %26, !dbg !2446
  %300 = load float, ptr addrspace(271) %299, align 4, !dbg !2446
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 428, !dbg !2447
  %302 = load float, ptr addrspace(271) %301, align 4, !dbg !2447
  %303 = fmul float %27, %302, !dbg !2448
  %304 = fadd float %300, %303, !dbg !2449
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 720, !dbg !2450
  store float %304, ptr addrspace(271) %305, align 8, !dbg !2451
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 492, !dbg !2452
  %307 = getelementptr inbounds nuw float, ptr addrspace(271) %306, i32 %26, !dbg !2453
  %308 = load float, ptr addrspace(271) %307, align 4, !dbg !2453
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 456, !dbg !2454
  %310 = load float, ptr addrspace(271) %309, align 8, !dbg !2454
  %311 = fmul float %27, %310, !dbg !2455
  %312 = fadd float %308, %311, !dbg !2456
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 748, !dbg !2457
  store float %312, ptr addrspace(271) %313, align 4, !dbg !2458
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 504, !dbg !2459
  %315 = getelementptr inbounds nuw float, ptr addrspace(271) %314, i32 %26, !dbg !2460
  %316 = load float, ptr addrspace(271) %315, align 4, !dbg !2460
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 460, !dbg !2461
  %318 = load float, ptr addrspace(271) %317, align 4, !dbg !2461
  %319 = fmul float %27, %318, !dbg !2462
  %320 = fadd float %316, %319, !dbg !2463
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 752, !dbg !2464
  store float %320, ptr addrspace(271) %321, align 8, !dbg !2465
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 571, !dbg !2466
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 %26, !dbg !2467
  %324 = load i8, ptr addrspace(271) %323, align 1, !dbg !2467
  %325 = uitofp i8 %324 to float, !dbg !2467
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 472, !dbg !2468
  %327 = load float, ptr addrspace(271) %326, align 8, !dbg !2468
  %328 = fmul float %27, %327, !dbg !2469
  %329 = fadd float %328, %325, !dbg !2470
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 952, !dbg !2471
  store float %329, ptr addrspace(271) %330, align 8, !dbg !2472
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 568, !dbg !2473
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 %26, !dbg !2474
  %333 = load i8, ptr addrspace(271) %332, align 1, !dbg !2474
  %334 = uitofp i8 %333 to float, !dbg !2474
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 468, !dbg !2475
  %336 = load float, ptr addrspace(271) %335, align 4, !dbg !2475
  %337 = fmul float %27, %336, !dbg !2476
  %338 = fadd float %337, %334, !dbg !2477
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 948, !dbg !2478
  store float %338, ptr addrspace(271) %339, align 4, !dbg !2479
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 516, !dbg !2480
  %341 = getelementptr inbounds nuw float, ptr addrspace(271) %340, i32 %26, !dbg !2481
  %342 = load float, ptr addrspace(271) %341, align 4, !dbg !2481
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 464, !dbg !2482
  %344 = load float, ptr addrspace(271) %343, align 8, !dbg !2482
  %345 = fmul float %27, %344, !dbg !2483
  %346 = fadd float %342, %345, !dbg !2484
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 756, !dbg !2485
  store float %346, ptr addrspace(271) %347, align 4, !dbg !2486
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 192, !dbg !2487
  %349 = getelementptr inbounds nuw float, ptr addrspace(271) %348, i32 %26, !dbg !2488
  %350 = load float, ptr addrspace(271) %349, align 4, !dbg !2488
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 624, !dbg !2489
  %352 = load float, ptr addrspace(271) %351, align 8, !dbg !2489
  %353 = fmul float %27, %352, !dbg !2490
  %354 = fadd float %350, %353, !dbg !2491
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 912, !dbg !2492
  store float %354, ptr addrspace(271) %355, align 8, !dbg !2493
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 204, !dbg !2494
  %357 = getelementptr inbounds nuw float, ptr addrspace(271) %356, i32 %26, !dbg !2495
  %358 = load float, ptr addrspace(271) %357, align 4, !dbg !2495
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 628, !dbg !2496
  %360 = load float, ptr addrspace(271) %359, align 4, !dbg !2496
  %361 = fmul float %27, %360, !dbg !2497
  %362 = fadd float %358, %361, !dbg !2498
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 916, !dbg !2499
  store float %362, ptr addrspace(271) %363, align 4, !dbg !2500
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 216, !dbg !2501
  %365 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %364, i32 %26, !dbg !2502
  %366 = load float, ptr addrspace(271) %365, align 8, !dbg !2502
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 632, !dbg !2503
  %368 = load float, ptr addrspace(271) %367, align 8, !dbg !2503
  %369 = fmul float %27, %368, !dbg !2504
  %370 = fadd float %366, %369, !dbg !2505
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 920, !dbg !2506
  store float %370, ptr addrspace(271) %371, align 8, !dbg !2507
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 240, !dbg !2508
  %373 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %372, i32 %26, !dbg !2509
  %374 = load float, ptr addrspace(271) %373, align 8, !dbg !2509
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 636, !dbg !2510
  %376 = load float, ptr addrspace(271) %375, align 4, !dbg !2510
  %377 = fmul float %27, %376, !dbg !2511
  %378 = fadd float %374, %377, !dbg !2512
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 924, !dbg !2513
  store float %378, ptr addrspace(271) %379, align 4, !dbg !2514
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 264, !dbg !2515
  %381 = getelementptr inbounds nuw %union.EftYPair, ptr addrspace(271) %380, i32 %26, !dbg !2516
  %382 = load float, ptr addrspace(271) %381, align 8, !dbg !2516
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 640, !dbg !2517
  %384 = load float, ptr addrspace(271) %383, align 8, !dbg !2517
  %385 = fmul float %27, %384, !dbg !2518
  %386 = fadd float %382, %385, !dbg !2519
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 928, !dbg !2520
  store float %386, ptr addrspace(271) %387, align 8, !dbg !2521
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 4, !dbg !2522
  %389 = load float, ptr addrspace(271) %388, align 4, !dbg !2522
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 644, !dbg !2523
  %391 = load float, ptr addrspace(271) %390, align 4, !dbg !2523
  %392 = fmul float %27, %391, !dbg !2524
  %393 = fadd float %389, %392, !dbg !2525
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 932, !dbg !2526
  store float %393, ptr addrspace(271) %394, align 4, !dbg !2527
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 4, !dbg !2528
  %396 = load float, ptr addrspace(271) %395, align 4, !dbg !2528
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 648, !dbg !2529
  %398 = load float, ptr addrspace(271) %397, align 8, !dbg !2529
  %399 = fmul float %27, %398, !dbg !2530
  %400 = fadd float %396, %399, !dbg !2531
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 936, !dbg !2532
  store float %400, ptr addrspace(271) %401, align 8, !dbg !2533
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 4, !dbg !2534
  %403 = load float, ptr addrspace(271) %402, align 4, !dbg !2534
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 652, !dbg !2535
  %405 = load float, ptr addrspace(271) %404, align 4, !dbg !2535
  %406 = fmul float %27, %405, !dbg !2536
  %407 = fadd float %403, %406, !dbg !2537
  %408 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 940, !dbg !2538
  store float %407, ptr addrspace(271) %408, align 4, !dbg !2539
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !2540
  %410 = getelementptr inbounds nuw float, ptr addrspace(271) %409, i32 %26, !dbg !2541
  %411 = load float, ptr addrspace(271) %410, align 4, !dbg !2541
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 656, !dbg !2542
  %413 = load float, ptr addrspace(271) %412, align 8, !dbg !2542
  %414 = fmul float %27, %413, !dbg !2543
  %415 = fadd float %411, %414, !dbg !2544
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 944, !dbg !2545
  store float %415, ptr addrspace(271) %416, align 8, !dbg !2546
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 560, !dbg !2547
  %418 = addrspacecast ptr addrspace(271) %417 to ptr, !dbg !2548
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %418, float noundef %27) #12, !dbg !2549
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 848, !dbg !2550
  %420 = addrspacecast ptr addrspace(271) %419 to ptr, !dbg !2551
  %421 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %7, i32 %26, !dbg !2552
  %422 = addrspacecast ptr addrspace(271) %421 to ptr, !dbg !2553
  call void @Vec4_Add(ptr noundef %420, ptr noundef %422, ptr noundef nonnull %2) #12, !dbg !2554
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 576, !dbg !2555
  %424 = addrspacecast ptr addrspace(271) %423 to ptr, !dbg !2556
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %424, float noundef %27) #12, !dbg !2557
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 864, !dbg !2558
  %426 = addrspacecast ptr addrspace(271) %425 to ptr, !dbg !2559
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !2560
  %428 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %427, i32 %26, !dbg !2561
  %429 = addrspacecast ptr addrspace(271) %428 to ptr, !dbg !2562
  call void @Vec4_Add(ptr noundef %426, ptr noundef %429, ptr noundef nonnull %2) #12, !dbg !2563
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 592, !dbg !2564
  %431 = addrspacecast ptr addrspace(271) %430 to ptr, !dbg !2565
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %431, float noundef %27) #12, !dbg !2566
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 880, !dbg !2567
  %433 = addrspacecast ptr addrspace(271) %432 to ptr, !dbg !2568
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96, !dbg !2569
  %435 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %434, i32 %26, !dbg !2570
  %436 = addrspacecast ptr addrspace(271) %435 to ptr, !dbg !2571
  call void @Vec4_Add(ptr noundef %433, ptr noundef %436, ptr noundef nonnull %2) #12, !dbg !2572
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 608, !dbg !2573
  %438 = addrspacecast ptr addrspace(271) %437 to ptr, !dbg !2574
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef %438, float noundef %27) #12, !dbg !2575
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 896, !dbg !2576
  %440 = addrspacecast ptr addrspace(271) %439 to ptr, !dbg !2577
  %441 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !2578
  %442 = getelementptr inbounds nuw %union.EftYVec, ptr addrspace(271) %441, i32 %26, !dbg !2579
  %443 = addrspacecast ptr addrspace(271) %442 to ptr, !dbg !2580
  call void @Vec4_Add(ptr noundef %440, ptr noundef %443, ptr noundef nonnull %2) #12, !dbg !2581
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2582
  ret void, !dbg !2583
}

; Function Attrs: noimplicitfloat
declare !dbg !2584 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2585 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2586 dso_local i32 @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2590 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2594 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2595 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2599 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @EftQuad_SetSheet(ptr noundef writeonly captures(none) initializes((956, 957)) %0, i8 noundef %1, i8 noundef %2) local_unnamed_addr #5 !dbg !2602 {
    #dbg_value(ptr %0, !2606, !DIExpression(), !2613)
    #dbg_value(i8 %1, !2607, !DIExpression(), !2613)
    #dbg_value(i8 %2, !2608, !DIExpression(), !2613)
  %4 = icmp eq i8 %1, 0, !dbg !2614
  br i1 %4, label %8, label %5, !dbg !2616

5:                                                ; preds = %3
  %6 = tail call i8 @llvm.umin.i8(i8 %1, i8 4), !dbg !2617
    #dbg_value(i8 %6, !2607, !DIExpression(), !2613)
  %7 = zext nneg i8 %6 to i32, !dbg !2619
  br label %8

8:                                                ; preds = %3, %5
  %9 = phi i32 [ %7, %5 ], [ 1, %3 ], !dbg !2620
    #dbg_value(i32 %9, !2607, !DIExpression(), !2613)
  %10 = icmp eq i8 %2, 0, !dbg !2621
  br i1 %10, label %14, label %11, !dbg !2623

11:                                               ; preds = %8
  %12 = tail call i8 @llvm.umin.i8(i8 %2, i8 4), !dbg !2624
    #dbg_value(i8 %12, !2608, !DIExpression(), !2613)
  %13 = zext nneg i8 %12 to i32, !dbg !2626
  br label %14

14:                                               ; preds = %8, %11
  %15 = phi i32 [ %13, %11 ], [ 1, %8 ], !dbg !2627
    #dbg_value(i32 %15, !2608, !DIExpression(), !2613)
  %16 = uitofp nneg i32 %9 to float, !dbg !2619
  %17 = fdiv float 1.000000e+00, %16, !dbg !2628
    #dbg_value(float %17, !2609, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2613)
  %18 = uitofp nneg i32 %15 to float, !dbg !2626
  %19 = fdiv float 1.000000e+00, %18, !dbg !2629
    #dbg_value(float %19, !2609, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2613)
  %20 = mul nuw nsw i32 %15, %9, !dbg !2630
  %21 = trunc nuw nsw i32 %20 to i8, !dbg !2631
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 956, !dbg !2632
  store i8 %21, ptr %22, align 4, !dbg !2633
    #dbg_value(i32 0, !2612, !DIExpression(), !2613)
    #dbg_value(i32 0, !2611, !DIExpression(), !2613)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 120
    #dbg_value(i32 0, !2612, !DIExpression(), !2613)
    #dbg_value(i32 0, !2611, !DIExpression(), !2613)
  %24 = and i32 %9, 1
  %25 = icmp eq i32 %9, 1
  %26 = and i32 %9, 126
  %27 = icmp eq i32 %24, 0
  %28 = icmp ne i32 %24, 0
  br label %29, !dbg !2634

29:                                               ; preds = %14, %73
  %30 = phi i64 [ 0, %14 ], [ %74, %73 ]
  %31 = phi i32 [ 0, %14 ], [ %75, %73 ]
    #dbg_value(i32 poison, !2612, !DIExpression(), !2613)
    #dbg_value(i32 %31, !2611, !DIExpression(), !2613)
  %32 = uitofp nneg i32 %31 to float
  %33 = fmul float %19, %32
  %34 = fadd float %19, %33
    #dbg_value(i32 poison, !2612, !DIExpression(), !2613)
    #dbg_value(i32 0, !2610, !DIExpression(), !2613)
  %35 = shl i64 %30, 32, !dbg !2635
  %36 = ashr exact i64 %35, 32, !dbg !2635
  br i1 %25, label %62, label %37, !dbg !2638

37:                                               ; preds = %29, %37
  %38 = phi i64 [ %57, %37 ], [ %36, %29 ]
  %39 = phi i32 [ %58, %37 ], [ 0, %29 ]
  %40 = phi i32 [ %59, %37 ], [ 0, %29 ]
    #dbg_value(i64 %38, !2612, !DIExpression(), !2613)
    #dbg_value(i32 %39, !2610, !DIExpression(), !2613)
  %41 = uitofp nneg i32 %39 to float, !dbg !2639
  %42 = fmul float %17, %41, !dbg !2642
  %43 = getelementptr inbounds [4 x float], ptr %23, i64 %38, !dbg !2643
  store float %42, ptr %43, align 8, !dbg !2644
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 4, !dbg !2645
  store float %33, ptr %44, align 4, !dbg !2646
  %45 = fadd float %17, %42, !dbg !2647
  %46 = getelementptr inbounds nuw i8, ptr %43, i64 8, !dbg !2648
  store float %45, ptr %46, align 8, !dbg !2649
  %47 = getelementptr inbounds nuw i8, ptr %43, i64 12, !dbg !2650
  store float %34, ptr %47, align 4, !dbg !2651
    #dbg_value(i64 %38, !2612, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2613)
  %48 = or disjoint i32 %39, 1, !dbg !2652
    #dbg_value(i32 %48, !2610, !DIExpression(), !2613)
  %49 = uitofp nneg i32 %48 to float, !dbg !2639
  %50 = fmul float %17, %49, !dbg !2653
  %51 = getelementptr [4 x float], ptr %23, i64 %38, !dbg !2643
  %52 = getelementptr i8, ptr %51, i64 16, !dbg !2643
  store float %50, ptr %52, align 8, !dbg !2654
  %53 = getelementptr i8, ptr %51, i64 20, !dbg !2645
  store float %33, ptr %53, align 4, !dbg !2655
  %54 = fadd float %17, %50, !dbg !2656
  %55 = getelementptr i8, ptr %51, i64 24, !dbg !2648
  store float %54, ptr %55, align 8, !dbg !2657
  %56 = getelementptr i8, ptr %51, i64 28, !dbg !2650
  store float %34, ptr %56, align 4, !dbg !2658
  %57 = add nsw i64 %38, 2, !dbg !2659
    #dbg_value(i64 %57, !2612, !DIExpression(), !2613)
  %58 = add nuw nsw i32 %39, 2, !dbg !2660
    #dbg_value(i32 %58, !2610, !DIExpression(), !2613)
  %59 = add i32 %40, 2, !dbg !2661
  %60 = icmp eq i32 %59, %26, !dbg !2661
  br i1 %60, label %61, label %37, !dbg !2661, !llvm.loop !2662

61:                                               ; preds = %37
  br i1 %27, label %73, label %62, !dbg !2638

62:                                               ; preds = %61, %29
  %63 = phi i64 [ %36, %29 ], [ %57, %61 ]
  %64 = phi i32 [ 0, %29 ], [ %58, %61 ]
  tail call void @llvm.assume(i1 %28), !dbg !2664
    #dbg_value(i64 %63, !2612, !DIExpression(), !2613)
    #dbg_value(i32 %64, !2610, !DIExpression(), !2613)
  %65 = uitofp nneg i32 %64 to float, !dbg !2639
  %66 = fmul float %17, %65, !dbg !2665
  %67 = getelementptr inbounds [4 x float], ptr %23, i64 %63, !dbg !2643
  store float %66, ptr %67, align 8, !dbg !2666
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 4, !dbg !2645
  store float %33, ptr %68, align 4, !dbg !2667
  %69 = fadd float %17, %66, !dbg !2668
  %70 = getelementptr inbounds nuw i8, ptr %67, i64 8, !dbg !2648
  store float %69, ptr %70, align 8, !dbg !2669
  %71 = getelementptr inbounds nuw i8, ptr %67, i64 12, !dbg !2650
  store float %34, ptr %71, align 4, !dbg !2670
  %72 = add nsw i64 %63, 1, !dbg !2671
    #dbg_value(i64 %72, !2612, !DIExpression(), !2613)
    #dbg_value(i32 %64, !2610, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2613)
  br label %73, !dbg !2672

73:                                               ; preds = %61, %62
  %74 = phi i64 [ %57, %61 ], [ %72, %62 ], !dbg !2673
  %75 = add nuw nsw i32 %31, 1, !dbg !2672
    #dbg_value(i64 %74, !2612, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2613)
    #dbg_value(i32 %75, !2611, !DIExpression(), !2613)
  %76 = icmp eq i32 %75, %15, !dbg !2674
  br i1 %76, label %77, label %29, !dbg !2675, !llvm.loop !2676

77:                                               ; preds = %73
  ret void, !dbg !2679
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftQuad_SetTex(ptr noundef writeonly captures(none) initializes((8, 12), (16, 48), (958, 960)) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #6 !dbg !2680 {
    #dbg_value(ptr %0, !2684, !DIExpression(), !2688)
    #dbg_value(ptr %1, !2685, !DIExpression(), !2688)
    #dbg_value(i32 %2, !2686, !DIExpression(), !2688)
    #dbg_value(i32 %3, !2687, !DIExpression(), !2688)
  %5 = trunc i32 %3 to i8, !dbg !2689
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 959, !dbg !2690
  store i8 %5, ptr %6, align 1, !dbg !2691
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2692
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2693
  store ptr addrspace(271) %7, ptr %8, align 8, !dbg !2694
  %9 = trunc i32 %2 to i8, !dbg !2695
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 958, !dbg !2696
  store i8 %9, ptr %10, align 2, !dbg !2697
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2698
  %12 = sext i32 %2 to i64, !dbg !2699
  %13 = getelementptr inbounds %struct.EftYTex, ptr %1, i64 %12, !dbg !2699
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %13, i64 16, i1 false), !dbg !2700
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2701
  %15 = sext i32 %3 to i64, !dbg !2702
  %16 = getelementptr inbounds %struct.EftYTex, ptr %1, i64 %15, !dbg !2702
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %14, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !dbg !2703
  ret void, !dbg !2704
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_LoadTex(ptr noundef %0, ptr noundef captures(address_is_null) %1) local_unnamed_addr #0 !dbg !2705 {
    #dbg_value(ptr %0, !2709, !DIExpression(), !2714)
    #dbg_value(ptr %1, !2710, !DIExpression(), !2714)
  %3 = icmp eq ptr %1, null, !dbg !2715
  br i1 %3, label %28, label %4, !dbg !2716

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !2717
  %6 = load i32, ptr %5, align 4, !dbg !2717
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 958, !dbg !2718
  %8 = load i8, ptr %7, align 2, !dbg !2718
  %9 = zext nneg i8 %8 to i32, !dbg !2719
  %10 = shl nuw i32 1, %9, !dbg !2720
  %11 = and i32 %10, %6, !dbg !2721
  %12 = icmp eq i32 %11, 0, !dbg !2722
  br i1 %12, label %13, label %28, !dbg !2723

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2724
  %15 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %14, i32 noundef 1, i32 noundef 0) #12, !dbg !2725
    #dbg_value(i64 %15, !2711, !DIExpression(), !2726)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2727
  %17 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %16) #12, !dbg !2728
  %18 = shl i64 %17, 37, !dbg !2729
  %19 = or i64 %18, %15, !dbg !2730
    #dbg_value(i64 %19, !2711, !DIExpression(), !2726)
  %20 = load i8, ptr %7, align 2, !dbg !2731
  %21 = zext i8 %20 to i64, !dbg !2732
  %22 = getelementptr inbounds nuw %struct.EftYTex, ptr %1, i64 %21, !dbg !2732
  store i64 %19, ptr %22, align 8, !dbg !2733
  %23 = load i8, ptr %7, align 2, !dbg !2734
  %24 = zext nneg i8 %23 to i32, !dbg !2735
  %25 = shl nuw i32 1, %24, !dbg !2736
  %26 = load i32, ptr %5, align 4, !dbg !2737
  %27 = or i32 %25, %26, !dbg !2738
  store i32 %27, ptr %5, align 4, !dbg !2739
  br label %28, !dbg !2740

28:                                               ; preds = %13, %4, %2
  ret void, !dbg !2741
}

; Function Attrs: noimplicitfloat
declare !dbg !2742 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2746 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_SetLastKey(ptr noundef initializes((668, 796), (808, 844)) %0) local_unnamed_addr #0 !dbg !2749 {
    #dbg_value(ptr %0, !2751, !DIExpression(), !2754)
  %2 = load ptr addrspace(271), ptr %0, align 16, !dbg !2755
    #dbg_value(ptr addrspace(271) %2, !2752, !DIExpression(), !2754)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2756
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2757
    #dbg_value(ptr addrspace(271) %4, !2753, !DIExpression(), !2754)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !2758
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !2759
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 668, !dbg !2760
  store float %6, ptr %7, align 4, !dbg !2761
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 28, !dbg !2762
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2763
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 672, !dbg !2764
  store float %9, ptr %10, align 16, !dbg !2765
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !2766
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !2767
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 676, !dbg !2768
  store float %12, ptr %13, align 4, !dbg !2769
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 60, !dbg !2770
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !2771
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 680, !dbg !2772
  store float %15, ptr %16, align 8, !dbg !2773
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !2774
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2775
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 684, !dbg !2776
  store float %18, ptr %19, align 4, !dbg !2777
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 68, !dbg !2778
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2779
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 688, !dbg !2780
  store float %21, ptr %22, align 16, !dbg !2781
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !2782
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !2783
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 692, !dbg !2784
  store float %24, ptr %25, align 4, !dbg !2785
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 100, !dbg !2786
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !2787
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 696, !dbg !2788
  store float %27, ptr %28, align 8, !dbg !2789
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !2790
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !2791
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 700, !dbg !2792
  store float %30, ptr %31, align 4, !dbg !2793
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 132, !dbg !2794
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !2795
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 704, !dbg !2796
  store float %33, ptr %34, align 16, !dbg !2797
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !2798
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2799
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 708, !dbg !2800
  store float %36, ptr %37, align 4, !dbg !2801
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 140, !dbg !2802
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !2803
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 712, !dbg !2804
  store float %39, ptr %40, align 8, !dbg !2805
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 428, !dbg !2806
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !2807
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 724, !dbg !2808
  store float %42, ptr %43, align 4, !dbg !2809
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 452, !dbg !2810
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !2811
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !2812
  store float %45, ptr %46, align 4, !dbg !2813
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 476, !dbg !2814
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !2815
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 740, !dbg !2816
  store float %48, ptr %49, align 4, !dbg !2817
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 440, !dbg !2818
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !2819
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 728, !dbg !2820
  store float %51, ptr %52, align 8, !dbg !2821
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 464, !dbg !2822
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !2823
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !2824
  store float %54, ptr %55, align 16, !dbg !2825
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 488, !dbg !2826
  %57 = load float, ptr addrspace(271) %56, align 4, !dbg !2827
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !2828
  store float %57, ptr %58, align 8, !dbg !2829
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !2830
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !2831
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 760, !dbg !2832
  store float %60, ptr %61, align 8, !dbg !2833
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 172, !dbg !2834
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !2835
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 764, !dbg !2836
  store float %63, ptr %64, align 4, !dbg !2837
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !2838
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !2839
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 768, !dbg !2840
  store float %66, ptr %67, align 16, !dbg !2841
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 204, !dbg !2842
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !2843
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 772, !dbg !2844
  store float %69, ptr %70, align 4, !dbg !2845
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 208, !dbg !2846
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !2847
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 776, !dbg !2848
  store float %72, ptr %73, align 8, !dbg !2849
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 212, !dbg !2850
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !2851
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 780, !dbg !2852
  store float %75, ptr %76, align 4, !dbg !2853
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 240, !dbg !2854
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2855
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 784, !dbg !2856
  store float %78, ptr %79, align 16, !dbg !2857
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 244, !dbg !2858
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !2859
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 788, !dbg !2860
  store float %81, ptr %82, align 4, !dbg !2861
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 248, !dbg !2862
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !2863
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 792, !dbg !2864
  store float %84, ptr %85, align 8, !dbg !2865
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 312, !dbg !2866
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !2867
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 808, !dbg !2868
  store float %87, ptr %88, align 8, !dbg !2869
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 316, !dbg !2870
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !2871
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 812, !dbg !2872
  store float %90, ptr %91, align 4, !dbg !2873
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 320, !dbg !2874
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !2875
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 816, !dbg !2876
  store float %93, ptr %94, align 16, !dbg !2877
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 348, !dbg !2878
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !2879
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 820, !dbg !2880
  store float %96, ptr %97, align 4, !dbg !2881
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 352, !dbg !2882
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !2883
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 824, !dbg !2884
  store float %99, ptr %100, align 8, !dbg !2885
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 356, !dbg !2886
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !2887
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 828, !dbg !2888
  store float %102, ptr %103, align 4, !dbg !2889
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 376, !dbg !2890
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !2891
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 832, !dbg !2892
  store float %105, ptr %106, align 16, !dbg !2893
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 380, !dbg !2894
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2895
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 836, !dbg !2896
  store float %108, ptr %109, align 4, !dbg !2897
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 392, !dbg !2898
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !2899
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 840, !dbg !2900
  store float %111, ptr %112, align 8, !dbg !2901
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 404, !dbg !2902
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !2903
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 716, !dbg !2904
  store float %114, ptr %115, align 4, !dbg !2905
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 416, !dbg !2906
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !2907
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 720, !dbg !2908
  store float %117, ptr %118, align 16, !dbg !2909
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 500, !dbg !2910
  %120 = load float, ptr addrspace(271) %119, align 4, !dbg !2911
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !2912
  store float %120, ptr %121, align 4, !dbg !2913
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 512, !dbg !2914
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !2915
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 752, !dbg !2916
  store float %123, ptr %124, align 16, !dbg !2917
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 524, !dbg !2918
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !2919
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 756, !dbg !2920
  store float %126, ptr %127, align 4, !dbg !2921
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 848, !dbg !2922
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2923
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !2924
  tail call void @Vec4_Copy(ptr noundef nonnull %128, ptr noundef %130) #12, !dbg !2925
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 864, !dbg !2926
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2927
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !2928
  tail call void @Vec4_Copy(ptr noundef nonnull %131, ptr noundef %133) #12, !dbg !2929
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 880, !dbg !2930
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2931
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !2932
  tail call void @Vec4_Copy(ptr noundef nonnull %134, ptr noundef %136) #12, !dbg !2933
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 896, !dbg !2934
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 176, !dbg !2935
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !2936
  tail call void @Vec4_Copy(ptr noundef nonnull %137, ptr noundef %139) #12, !dbg !2937
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 200, !dbg !2938
  %141 = load float, ptr addrspace(271) %140, align 8, !dbg !2939
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 912, !dbg !2940
  store float %141, ptr %142, align 16, !dbg !2941
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 212, !dbg !2942
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !2943
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !2944
  store float %144, ptr %145, align 4, !dbg !2945
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !2946
  %147 = load float, ptr addrspace(271) %146, align 8, !dbg !2947
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 920, !dbg !2948
  store float %147, ptr %148, align 8, !dbg !2949
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 256, !dbg !2950
  %150 = load float, ptr addrspace(271) %149, align 16, !dbg !2951
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !2952
  store float %150, ptr %151, align 4, !dbg !2953
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !2954
  %153 = load float, ptr addrspace(271) %152, align 8, !dbg !2955
  %154 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !2956
  store float %153, ptr %154, align 16, !dbg !2957
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 236, !dbg !2958
  %156 = load float, ptr addrspace(271) %155, align 4, !dbg !2959
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 932, !dbg !2960
  store float %156, ptr %157, align 4, !dbg !2961
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 260, !dbg !2962
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !2963
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 936, !dbg !2964
  store float %159, ptr %160, align 8, !dbg !2965
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 284, !dbg !2966
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !2967
  %163 = getelementptr inbounds nuw i8, ptr %0, i64 940, !dbg !2968
  store float %162, ptr %163, align 4, !dbg !2969
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !2970
  %165 = load float, ptr addrspace(271) %164, align 8, !dbg !2971
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 944, !dbg !2972
  store float %165, ptr %166, align 16, !dbg !2973
  ret void, !dbg !2974
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftQuad_CreateEx(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr dead_on_return noundef readonly captures(none) %3, ptr dead_on_return noundef readonly captures(none) %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !2975 {
  %8 = alloca %struct.EftQuadArg, align 16, !DIAssignID !3002
    #dbg_assign(i1 poison, !2988, !DIExpression(), !3002, ptr %8, !DIExpression(), !3003)
    #dbg_value(ptr %0, !2981, !DIExpression(), !3003)
    #dbg_value(ptr %1, !2982, !DIExpression(), !3003)
    #dbg_value(ptr %2, !2983, !DIExpression(), !3003)
    #dbg_value(ptr %3, !2984, !DIExpression(DW_OP_deref), !3003)
    #dbg_value(ptr %4, !2985, !DIExpression(DW_OP_deref), !3003)
    #dbg_value(float %5, !2986, !DIExpression(), !3003)
    #dbg_value(float %6, !2987, !DIExpression(), !3003)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3004
  %9 = call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i32 noundef 64) #12, !dbg !3005
  %10 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3006
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3008
  %12 = icmp eq ptr %0, null
  %13 = or i1 %12, %11, !dbg !3009
  %14 = icmp eq ptr %1, null
  %15 = or i1 %14, %13, !dbg !3009
  br i1 %15, label %30, label %16, !dbg !3009

16:                                               ; preds = %7
  %17 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3010
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !3011
  store ptr addrspace(271) %17, ptr %18, align 8, !dbg !3012, !DIAssignID !3013
    #dbg_assign(ptr addrspace(271) %17, !2988, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3013, ptr %18, !DIExpression(), !3003)
  %19 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3014
  store ptr addrspace(271) %19, ptr %8, align 16, !dbg !3015, !DIAssignID !3016
    #dbg_assign(ptr addrspace(271) %19, !2988, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3016, ptr %8, !DIExpression(), !3003)
  %20 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3017
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !3018
  store ptr addrspace(271) %20, ptr %21, align 4, !dbg !3019, !DIAssignID !3020
    #dbg_assign(ptr addrspace(271) %20, !2988, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3020, ptr %21, !DIExpression(), !3003)
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !3021
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %22, ptr noundef nonnull align 16 dereferenceable(16) %3, i64 16, i1 false), !dbg !3022, !DIAssignID !3023
    #dbg_assign(i1 poison, !2988, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !3023, ptr %22, !DIExpression(), !3003)
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !3024
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %23, ptr noundef nonnull align 16 dereferenceable(16) %4, i64 16, i1 false), !dbg !3025, !DIAssignID !3026
    #dbg_assign(i1 poison, !2988, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !3026, ptr %23, !DIExpression(), !3003)
  %24 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !3027
  store float %5, ptr %24, align 16, !dbg !3028, !DIAssignID !3029
    #dbg_assign(float %5, !2988, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3029, ptr %24, !DIExpression(), !3003)
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 52, !dbg !3030
  store float %6, ptr %25, align 4, !dbg !3031, !DIAssignID !3032
    #dbg_assign(float %6, !2988, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3032, ptr %25, !DIExpression(), !3003)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 76804, !dbg !3033
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3033
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !3034
  %29 = call ptr @BtlTaskList_AddTail(ptr noundef %28, ptr noundef nonnull @gEftQuadClass, ptr noundef nonnull %8) #12, !dbg !3035
  br label %30, !dbg !3036

30:                                               ; preds = %7, %16
  %31 = phi ptr [ %29, %16 ], [ null, %7 ], !dbg !3003
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !3037
  ret ptr %31, !dbg !3038
}

; Function Attrs: noimplicitfloat
declare !dbg !3039 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftQuad_Create(ptr noundef %0) local_unnamed_addr #0 !dbg !3042 {
    #dbg_value(ptr %0, !3047, !DIExpression(), !3048)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3049
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3051
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3052
  br i1 %5, label %11, label %6, !dbg !3052

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 76804, !dbg !3053
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3053
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3054
  %10 = tail call ptr @BtlTaskList_AddTail(ptr noundef %9, ptr noundef nonnull @gEftQuadClass, ptr noundef nonnull %0) #12, !dbg !3055
  br label %11, !dbg !3056

11:                                               ; preds = %1, %6
  %12 = phi ptr [ %10, %6 ], [ null, %1 ], !dbg !3048
  ret ptr %12, !dbg !3057
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_StopAlias(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3058 {
    #dbg_value(ptr %0, !3060, !DIExpression(), !3061)
    #dbg_value(ptr %0, !3062, !DIExpression(), !3067)
    #dbg_value(i32 1, !3066, !DIExpression(), !3067)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3069
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3071
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3072
  br i1 %5, label %35, label %6, !dbg !3072

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3073
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3074
    #dbg_value(ptr addrspace(271) %8, !3065, !DIExpression(), !3067)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3075
  br i1 %9, label %35, label %10, !dbg !3077

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 964, !dbg !3078
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3078
  %13 = and i32 %12, 1, !dbg !3080
  %14 = icmp eq i32 %13, 0, !dbg !3081
  br i1 %14, label %35, label %15, !dbg !3082

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 108, !dbg !3083
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !3083
  %18 = fcmp ogt float %17, 0.000000e+00, !dbg !3085
  br i1 %18, label %19, label %24, !dbg !3086

19:                                               ; preds = %15
  %20 = or i32 %12, 4, !dbg !3087
  store i32 %20, ptr addrspace(271) %11, align 4, !dbg !3089
    #dbg_value(i32 poison, !3066, !DIExpression(), !3067)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !3090
  %22 = load float, ptr addrspace(271) %21, align 16, !dbg !3090
  %23 = fcmp ogt float %22, 0.000000e+00, !dbg !3092
  br i1 %23, label %28, label %35, !dbg !3093

24:                                               ; preds = %15
    #dbg_value(i32 poison, !3066, !DIExpression(), !3067)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !3090
  %26 = load float, ptr addrspace(271) %25, align 16, !dbg !3090
  %27 = fcmp ogt float %26, 0.000000e+00, !dbg !3094
  br i1 %27, label %28, label %31, !dbg !3095

28:                                               ; preds = %24, %19
  %29 = phi i32 [ %12, %24 ], [ %20, %19 ]
  %30 = or i32 %29, 8, !dbg !3096
    #dbg_value(i32 0, !3066, !DIExpression(), !3067)
  br label %33, !dbg !3098

31:                                               ; preds = %24
  %32 = or i32 %12, 2, !dbg !3100
  br label %33, !dbg !3102

33:                                               ; preds = %31, %28
  %34 = phi i32 [ %30, %28 ], [ %32, %31 ]
  store i32 %34, ptr addrspace(271) %11, align 4, !dbg !3067
  br label %35, !dbg !3103

35:                                               ; preds = %1, %6, %10, %19, %33
  ret void, !dbg !3104
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3063 {
    #dbg_value(ptr %0, !3062, !DIExpression(), !3105)
    #dbg_value(i32 1, !3066, !DIExpression(), !3105)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3106
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3107
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3108
  br i1 %5, label %35, label %6, !dbg !3108

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3109
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3110
    #dbg_value(ptr addrspace(271) %8, !3065, !DIExpression(), !3105)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3111
  br i1 %9, label %35, label %10, !dbg !3112

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 964, !dbg !3113
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3113
  %13 = and i32 %12, 1, !dbg !3114
  %14 = icmp eq i32 %13, 0, !dbg !3115
  br i1 %14, label %35, label %15, !dbg !3116

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 108, !dbg !3117
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !3117
  %18 = fcmp ogt float %17, 0.000000e+00, !dbg !3118
  br i1 %18, label %19, label %24, !dbg !3119

19:                                               ; preds = %15
  %20 = or i32 %12, 4, !dbg !3120
  store i32 %20, ptr addrspace(271) %11, align 4, !dbg !3121
    #dbg_value(i32 poison, !3066, !DIExpression(), !3105)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !3122
  %22 = load float, ptr addrspace(271) %21, align 16, !dbg !3122
  %23 = fcmp ogt float %22, 0.000000e+00, !dbg !3123
  br i1 %23, label %28, label %35, !dbg !3124

24:                                               ; preds = %15
    #dbg_value(i32 poison, !3066, !DIExpression(), !3105)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !3122
  %26 = load float, ptr addrspace(271) %25, align 16, !dbg !3122
  %27 = fcmp ogt float %26, 0.000000e+00, !dbg !3125
  br i1 %27, label %28, label %31, !dbg !3126

28:                                               ; preds = %24, %19
  %29 = phi i32 [ %12, %24 ], [ %20, %19 ]
  %30 = or i32 %29, 8, !dbg !3127
    #dbg_value(i32 0, !3066, !DIExpression(), !3105)
  br label %33, !dbg !3128

31:                                               ; preds = %24
  %32 = or i32 %12, 2, !dbg !3129
  br label %33, !dbg !3130

33:                                               ; preds = %31, %28
  %34 = phi i32 [ %30, %28 ], [ %32, %31 ]
  store i32 %34, ptr addrspace(271) %11, align 4, !dbg !3105
  br label %35, !dbg !3131

35:                                               ; preds = %33, %19, %10, %6, %1
  ret void, !dbg !3131
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetFade(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3132 {
    #dbg_value(ptr %0, !3136, !DIExpression(), !3142)
    #dbg_value(i32 %1, !3137, !DIExpression(), !3142)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3143
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3145
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3146
  br i1 %6, label %20, label %7, !dbg !3146

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3147
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3148
    #dbg_value(ptr addrspace(271) %9, !3138, !DIExpression(), !3142)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3149
  br i1 %10, label %20, label %11, !dbg !3151

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3152
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3152
  %14 = and i32 %13, 1, !dbg !3153
  %15 = icmp eq i32 %14, 0, !dbg !3154
  br i1 %15, label %20, label %16, !dbg !3155

16:                                               ; preds = %11
  %17 = sitofp i32 %1 to float, !dbg !3156
    #dbg_value(float %17, !3139, !DIExpression(), !3157)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !3158
  store float %17, ptr addrspace(271) %18, align 16, !dbg !3159
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116, !dbg !3160
  store float %17, ptr addrspace(271) %19, align 4, !dbg !3161
  br label %20, !dbg !3162

20:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3163
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_SetPosDir(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2) local_unnamed_addr #0 !dbg !3164 {
    #dbg_value(ptr %0, !3168, !DIExpression(), !3172)
    #dbg_value(ptr %1, !3169, !DIExpression(DW_OP_deref), !3172)
    #dbg_value(ptr %2, !3170, !DIExpression(DW_OP_deref), !3172)
  %4 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3173
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3175
  %6 = icmp eq ptr %0, null
  %7 = or i1 %6, %5, !dbg !3176
  br i1 %7, label %22, label %8, !dbg !3176

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3177
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !3178
    #dbg_value(ptr addrspace(271) %10, !3171, !DIExpression(), !3172)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3179
  br i1 %11, label %22, label %12, !dbg !3181

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 964, !dbg !3182
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3182
  %15 = and i32 %14, 1, !dbg !3184
  %16 = icmp eq i32 %15, 0, !dbg !3185
  br i1 %16, label %22, label %17, !dbg !3186

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !3187
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3189
  tail call void @Vec3_Copy(ptr noundef %19, ptr noundef %1) #12, !dbg !3190
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !3191
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3192
  tail call void @Vec3_Copy(ptr noundef %21, ptr noundef %2) #12, !dbg !3193
  tail call void @Vec3_Normalize(ptr noundef %21, ptr noundef %21) #12, !dbg !3194
  br label %22, !dbg !3195

22:                                               ; preds = %12, %17, %8, %3
  ret void, !dbg !3196
}

; Function Attrs: noimplicitfloat
declare !dbg !3197 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3198 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3199 {
    #dbg_value(ptr %0, !3201, !DIExpression(), !3203)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3204
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3206
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3207
  br i1 %5, label %17, label %6, !dbg !3207

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3208
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3209
    #dbg_value(ptr addrspace(271) %8, !3202, !DIExpression(), !3203)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3210
  br i1 %9, label %17, label %10, !dbg !3212

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 964, !dbg !3213
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3213
  %13 = and i32 %12, 1, !dbg !3215
  %14 = icmp eq i32 %13, 0, !dbg !3216
  br i1 %14, label %17, label %15, !dbg !3217

15:                                               ; preds = %10
  %16 = or i32 %12, 34, !dbg !3218
  store i32 %16, ptr addrspace(271) %11, align 4, !dbg !3220
  br label %17, !dbg !3221

17:                                               ; preds = %10, %15, %6, %1
  ret void, !dbg !3222
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !3223 {
    #dbg_value(ptr %0, !3227, !DIExpression(), !3230)
    #dbg_value(ptr %1, !3228, !DIExpression(DW_OP_deref), !3230)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3231
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3233
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3234
  br i1 %6, label %19, label %7, !dbg !3234

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3235
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3236
    #dbg_value(ptr addrspace(271) %9, !3229, !DIExpression(), !3230)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3237
  br i1 %10, label %19, label %11, !dbg !3239

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3240
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3240
  %14 = and i32 %13, 1, !dbg !3242
  %15 = icmp eq i32 %14, 0, !dbg !3243
  br i1 %15, label %19, label %16, !dbg !3244

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !3245
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3247
  tail call void @Vec3_Copy(ptr noundef %18, ptr noundef %1) #12, !dbg !3248
  br label %19, !dbg !3249

19:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3250
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_Warp(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !3251 {
  %3 = alloca %union.EftYVec, align 16
  %4 = alloca %union.EftYVec, align 16
    #dbg_value(ptr %0, !3253, !DIExpression(), !3259)
    #dbg_value(ptr %1, !3254, !DIExpression(DW_OP_deref), !3259)
  %5 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3260
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3262
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !3263
  br i1 %8, label %53, label %9, !dbg !3263

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3264
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3265
    #dbg_value(ptr addrspace(271) %11, !3255, !DIExpression(), !3259)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3266
  br i1 %12, label %53, label %13, !dbg !3268

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 964, !dbg !3269
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3269
  %16 = and i32 %15, 1, !dbg !3271
  %17 = icmp eq i32 %16, 0, !dbg !3272
  br i1 %17, label %53, label %18, !dbg !3273

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !3274
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 68, !dbg !3276
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !3276
  %22 = fneg float %21, !dbg !3277
  %23 = tail call float @Mathf_Asin(float noundef %22) #12, !dbg !3278
  %24 = tail call float @EftMath_WrapAngle(float noundef %23) #12, !dbg !3279
    #dbg_value(float %24, !3257, !DIExpression(), !3259)
  %25 = load float, ptr addrspace(271) %19, align 16, !dbg !3280
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 72, !dbg !3281
  %27 = load float, ptr addrspace(271) %26, align 8, !dbg !3281
  %28 = tail call float @Port_atan2f(float noundef %25, float noundef %27) #12, !dbg !3282
  %29 = tail call float @EftMath_WrapAngle(float noundef %28) #12, !dbg !3283
    #dbg_value(float %29, !3258, !DIExpression(), !3259)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !3284
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !3285
  tail call void @Vec3_Copy(ptr noundef %31, ptr noundef %1) #12, !dbg !3286
  tail call void @Vu0Cur_Push() #12, !dbg !3287
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 968, !dbg !3288
    #dbg_value(ptr addrspace(271) poison, !3256, !DIExpression(), !3259)
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 8, !dbg !3289
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !3290
  br i1 %34, label %52, label %35, !dbg !3292

35:                                               ; preds = %18
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 92
  %37 = addrspacecast ptr addrspace(271) %11 to ptr
  br label %38, !dbg !3292

38:                                               ; preds = %35, %48
  %39 = phi ptr addrspace(271) [ %33, %35 ], [ %50, %48 ]
  call void @Vu0Cur_LoadIdentity() #12, !dbg !3293
  %40 = load float, ptr addrspace(271) %36, align 4, !dbg !3295
  call void @Vu0Cur_ScaleDiagUniform(float noundef %40) #12, !dbg !3296
  %41 = load i32, ptr addrspace(271) %14, align 4, !dbg !3297
  %42 = and i32 %41, 256, !dbg !3299
  %43 = icmp eq i32 %42, 0, !dbg !3300
  %44 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !3301
  br i1 %43, label %47, label %45, !dbg !3302

45:                                               ; preds = %38
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !3303
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3305
  %p32fix.6 = addrspacecast ptr addrspace(271) %46 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %3, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !3305
  call void @EftQuad_BuildCorners(ptr noundef %44, ptr noundef %37, ptr dead_on_return noundef nonnull %3, float noundef %24, float noundef %29) #13, !dbg !3305
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3305
  br label %48, !dbg !3306

47:                                               ; preds = %38
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3307
  %p32fix.7 = addrspacecast ptr addrspace(271) %30 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !3307
  call void @EftQuad_BuildCorners(ptr noundef %44, ptr noundef %37, ptr dead_on_return noundef nonnull %4, float noundef %24, float noundef %29) #13, !dbg !3307
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !3307
  br label %48

48:                                               ; preds = %45, %47
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 364, !dbg !3309
    #dbg_value(ptr addrspace(271) poison, !3256, !DIExpression(), !3259)
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !3310
    #dbg_value(ptr addrspace(271) %50, !3256, !DIExpression(), !3259)
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !3311
  br i1 %51, label %52, label %38, !dbg !3312, !llvm.loop !3313

52:                                               ; preds = %48, %18
  call void @Vu0Cur_Pop() #12, !dbg !3316
  br label %53, !dbg !3317

53:                                               ; preds = %13, %52, %9, %2
  ret void, !dbg !3318
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftQuad_SetDir(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !3319 {
    #dbg_value(ptr %0, !3321, !DIExpression(), !3324)
    #dbg_value(ptr %1, !3322, !DIExpression(DW_OP_deref), !3324)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3325
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3327
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3328
  br i1 %6, label %19, label %7, !dbg !3328

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3329
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3330
    #dbg_value(ptr addrspace(271) %9, !3323, !DIExpression(), !3324)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3331
  br i1 %10, label %19, label %11, !dbg !3333

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3334
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3334
  %14 = and i32 %13, 1, !dbg !3336
  %15 = icmp eq i32 %14, 0, !dbg !3337
  br i1 %15, label %19, label %16, !dbg !3338

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !3339
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3341
  tail call void @Vec3_Copy(ptr noundef %18, ptr noundef %1) #12, !dbg !3342
  tail call void @Vec3_Normalize(ptr noundef %18, ptr noundef %18) #12, !dbg !3343
  br label %19, !dbg !3344

19:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3345
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !3346 {
    #dbg_value(ptr %0, !3350, !DIExpression(), !3353)
    #dbg_value(float %1, !3351, !DIExpression(), !3353)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3354
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3356
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3357
  br i1 %6, label %18, label %7, !dbg !3357

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3358
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3359
    #dbg_value(ptr addrspace(271) %9, !3352, !DIExpression(), !3353)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3360
  br i1 %10, label %18, label %11, !dbg !3362

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3363
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3363
  %14 = and i32 %13, 1, !dbg !3365
  %15 = icmp eq i32 %14, 0, !dbg !3366
  br i1 %15, label %18, label %16, !dbg !3367

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 92, !dbg !3368
  store float %1, ptr addrspace(271) %17, align 4, !dbg !3370
  br label %18, !dbg !3371

18:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3372
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetLife(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !3373 {
    #dbg_value(ptr %0, !3375, !DIExpression(), !3378)
    #dbg_value(float %1, !3376, !DIExpression(), !3378)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3379
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3381
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3382
  br i1 %6, label %19, label %7, !dbg !3382

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3383
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3384
    #dbg_value(ptr addrspace(271) %9, !3377, !DIExpression(), !3378)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3385
  br i1 %10, label %19, label %11, !dbg !3387

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3388
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3388
  %14 = and i32 %13, 1, !dbg !3390
  %15 = icmp eq i32 %14, 0, !dbg !3391
  br i1 %15, label %19, label %16, !dbg !3392

16:                                               ; preds = %11
  %17 = fmul float %1, 3.000000e+01, !dbg !3393
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !3395
  store float %17, ptr addrspace(271) %18, align 16, !dbg !3396
  br label %19, !dbg !3397

19:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3398
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetTexTable(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1) local_unnamed_addr #7 !dbg !3399 {
    #dbg_value(ptr %0, !3403, !DIExpression(), !3406)
    #dbg_value(ptr %1, !3404, !DIExpression(), !3406)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3407
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3409
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3410
  %7 = icmp eq ptr %1, null
  %8 = or i1 %7, %6, !dbg !3410
  br i1 %8, label %21, label %9, !dbg !3410

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3411
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3412
    #dbg_value(ptr addrspace(271) %11, !3405, !DIExpression(), !3406)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3413
  br i1 %12, label %21, label %13, !dbg !3415

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 964, !dbg !3416
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3416
  %16 = and i32 %15, 1, !dbg !3418
  %17 = icmp eq i32 %16, 0, !dbg !3419
  br i1 %17, label %21, label %18, !dbg !3420

18:                                               ; preds = %13
  %19 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3421
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !3423
  store ptr addrspace(271) %19, ptr addrspace(271) %20, align 8, !dbg !3424
  br label %21, !dbg !3425

21:                                               ; preds = %13, %18, %9, %2
  ret void, !dbg !3426
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetTexPair(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #7 !dbg !3427 {
    #dbg_value(ptr %0, !3431, !DIExpression(), !3436)
    #dbg_value(ptr %1, !3432, !DIExpression(), !3436)
    #dbg_value(i32 %2, !3433, !DIExpression(), !3436)
    #dbg_value(i32 %3, !3434, !DIExpression(), !3436)
  %5 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3437
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3439
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !3440
  %9 = icmp eq ptr %1, null
  %10 = or i1 %9, %8, !dbg !3440
  br i1 %10, label %34, label %11, !dbg !3440

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3441
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3442
    #dbg_value(ptr addrspace(271) %13, !3435, !DIExpression(), !3436)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3443
  br i1 %14, label %34, label %15, !dbg !3445

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 964, !dbg !3446
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3446
  %18 = and i32 %17, 1, !dbg !3448
  %19 = icmp eq i32 %18, 0, !dbg !3449
  br i1 %19, label %34, label %20, !dbg !3450

20:                                               ; preds = %15
  %21 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3451
    #dbg_value(ptr %21, !2684, !DIExpression(), !3452)
    #dbg_value(ptr %1, !2685, !DIExpression(), !3452)
    #dbg_value(i32 %2, !2686, !DIExpression(), !3452)
    #dbg_value(i32 %3, !2687, !DIExpression(), !3452)
  %22 = trunc i32 %3 to i8, !dbg !3454
  %23 = getelementptr inbounds nuw i8, ptr %21, i64 959, !dbg !3455
  store i8 %22, ptr %23, align 1, !dbg !3456
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3457
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !3458
  store ptr addrspace(271) %24, ptr %25, align 8, !dbg !3459
  %26 = trunc i32 %2 to i8, !dbg !3460
  %27 = getelementptr inbounds nuw i8, ptr %21, i64 958, !dbg !3461
  store i8 %26, ptr %27, align 2, !dbg !3462
  %28 = getelementptr inbounds nuw i8, ptr %21, i64 16, !dbg !3463
  %29 = sext i32 %2 to i64, !dbg !3464
  %30 = getelementptr inbounds %struct.EftYTex, ptr %1, i64 %29, !dbg !3464
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %28, ptr noundef nonnull align 8 dereferenceable(16) %30, i64 16, i1 false), !dbg !3465
  %31 = getelementptr inbounds nuw i8, ptr %21, i64 32, !dbg !3466
  %32 = sext i32 %3 to i64, !dbg !3467
  %33 = getelementptr inbounds %struct.EftYTex, ptr %1, i64 %32, !dbg !3467
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %31, ptr noundef nonnull align 8 dereferenceable(16) %33, i64 16, i1 false), !dbg !3468
  br label %34, !dbg !3469

34:                                               ; preds = %15, %11, %4, %20
  ret void, !dbg !3470
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3471 {
    #dbg_value(ptr %0, !3473, !DIExpression(), !3476)
    #dbg_value(i32 %1, !3474, !DIExpression(), !3476)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3477
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3479
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3480
  br i1 %6, label %19, label %7, !dbg !3480

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3481
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3482
    #dbg_value(ptr addrspace(271) %9, !3475, !DIExpression(), !3476)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3483
  br i1 %10, label %19, label %11, !dbg !3485

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3486
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3486
  %14 = and i32 %13, 1, !dbg !3488
  %15 = icmp eq i32 %14, 0, !dbg !3489
  br i1 %15, label %19, label %16, !dbg !3490

16:                                               ; preds = %11
  %17 = sitofp i32 %1 to float, !dbg !3491
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !3493
  store float %17, ptr addrspace(271) %18, align 8, !dbg !3494
  br label %19, !dbg !3495

19:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3496
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetStopDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3497 {
    #dbg_value(ptr %0, !3499, !DIExpression(), !3502)
    #dbg_value(i32 %1, !3500, !DIExpression(), !3502)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3503
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3505
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3506
  br i1 %6, label %19, label %7, !dbg !3506

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3507
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3508
    #dbg_value(ptr addrspace(271) %9, !3501, !DIExpression(), !3502)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3509
  br i1 %10, label %19, label %11, !dbg !3511

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3512
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3512
  %14 = and i32 %13, 1, !dbg !3514
  %15 = icmp eq i32 %14, 0, !dbg !3515
  br i1 %15, label %19, label %16, !dbg !3516

16:                                               ; preds = %11
  %17 = sitofp i32 %1 to float, !dbg !3517
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 108, !dbg !3519
  store float %17, ptr addrspace(271) %18, align 4, !dbg !3520
  br label %19, !dbg !3521

19:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3522
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftQuad_SetViewOnly(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !3523 {
    #dbg_value(ptr %0, !3527, !DIExpression(), !3529)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3530
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3532
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3533
  br i1 %5, label %17, label %6, !dbg !3533

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3534
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3535
    #dbg_value(ptr addrspace(271) %8, !3528, !DIExpression(), !3529)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3536
  br i1 %9, label %17, label %10, !dbg !3538

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 964, !dbg !3539
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3539
  %13 = and i32 %12, 1, !dbg !3541
  %14 = icmp eq i32 %13, 0, !dbg !3542
  br i1 %14, label %17, label %15, !dbg !3543

15:                                               ; preds = %10
  %16 = or i32 %12, 128, !dbg !3544
  store i32 %16, ptr addrspace(271) %11, align 4, !dbg !3545
  br label %17, !dbg !3546

17:                                               ; preds = %10, %6, %1, %15
  %18 = phi i32 [ 0, %6 ], [ 0, %1 ], [ 0, %10 ], [ 1, %15 ], !dbg !3529
  ret i32 %18, !dbg !3547
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftQuad_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !3548 {
    #dbg_value(ptr %0, !3550, !DIExpression(), !3552)
  %2 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3553
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3555
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3556
  br i1 %5, label %14, label %6, !dbg !3556

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3557
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3558
    #dbg_value(ptr addrspace(271) %8, !3551, !DIExpression(), !3552)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3559
  br i1 %9, label %14, label %10, !dbg !3561

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 964, !dbg !3562
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3562
  %13 = and i32 %12, 1, !dbg !3564
  br label %14, !dbg !3552

14:                                               ; preds = %10, %6, %1
  %15 = phi i32 [ 0, %6 ], [ 0, %1 ], [ %13, %10 ], !dbg !3552
  ret i32 %15, !dbg !3565
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetOwnOrigin(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3566 {
    #dbg_value(ptr %0, !3568, !DIExpression(), !3571)
    #dbg_value(i32 %1, !3569, !DIExpression(), !3571)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3572
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3574
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3575
  br i1 %6, label %21, label %7, !dbg !3575

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3576
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3577
    #dbg_value(ptr addrspace(271) %9, !3570, !DIExpression(), !3571)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3578
  br i1 %10, label %21, label %11, !dbg !3580

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3581
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3581
  %14 = and i32 %13, 1, !dbg !3583
  %15 = icmp eq i32 %14, 0, !dbg !3584
  br i1 %15, label %21, label %16, !dbg !3585

16:                                               ; preds = %11
  %17 = icmp eq i32 %1, 0, !dbg !3586
  %18 = and i32 %13, -257, !dbg !3589
  %19 = select i1 %17, i32 0, i32 256, !dbg !3589
  %20 = or disjoint i32 %18, %19, !dbg !3589
  store i32 %20, ptr addrspace(271) %12, align 4, !dbg !3590
  br label %21, !dbg !3591

21:                                               ; preds = %16, %11, %7, %2
  ret void, !dbg !3591
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftQuad_SetCut(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3592 {
    #dbg_value(ptr %0, !3594, !DIExpression(), !3597)
    #dbg_value(i32 %1, !3595, !DIExpression(), !3597)
  %3 = load ptr addrspace(271), ptr @gEftQuadMgr, align 4, !dbg !3598
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3600
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !3601
  br i1 %6, label %19, label %7, !dbg !3601

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3602
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !3603
    #dbg_value(ptr addrspace(271) %9, !3596, !DIExpression(), !3597)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3604
  br i1 %10, label %19, label %11, !dbg !3606

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 964, !dbg !3607
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !3607
  %14 = and i32 %13, 1, !dbg !3609
  %15 = icmp eq i32 %14, 0, !dbg !3610
  br i1 %15, label %19, label %16, !dbg !3611

16:                                               ; preds = %11
  %17 = trunc i32 %1 to i8, !dbg !3612
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 960, !dbg !3614
  store i8 %17, ptr addrspace(271) %18, align 16, !dbg !3615
  br label %19, !dbg !3616

19:                                               ; preds = %11, %16, %7, %2
  ret void, !dbg !3617
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.umin.i8(i8, i8) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!86, !87, !88, !89, !90, !91, !92}
!llvm.ident = !{!93}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_y.c", directory: "/src")
!2 = !{!3, !6, !8, !10, !28, !70, !38, !71}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !7)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !9)
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYVec", file: !12, line: 33, baseType: !13)
!12 = !DIFile(filename: "include/battle/eft_y.h", directory: "/src")
!13 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftYVec", file: !12, line: 25, size: 128, align: 128, elements: !14)
!14 = !{!15, !24}
!15 = !DIDerivedType(tag: DW_TAG_member, scope: !13, file: !12, line: 26, baseType: !16, size: 128)
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !13, file: !12, line: 26, size: 128, elements: !17)
!17 = !{!18, !21, !22, !23}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !16, file: !12, line: 27, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !20)
!20 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !16, file: !12, line: 28, baseType: !19, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !16, file: !12, line: 29, baseType: !19, size: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !16, file: !12, line: 30, baseType: !19, size: 32, offset: 96)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !13, file: !12, line: 32, baseType: !25, size: 128)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 4)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYStripPkt", file: !12, line: 425, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYStripPkt", file: !12, line: 411, size: 1152, elements: !31)
!31 = !{!32, !33, !35, !36, !37, !40, !41, !42, !43}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !30, file: !12, line: 412, baseType: !3, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !30, file: !12, line: 413, baseType: !34, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !30, file: !12, line: 414, baseType: !3, size: 32, offset: 64)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !30, file: !12, line: 415, baseType: !3, size: 32, offset: 96)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !30, file: !12, line: 416, baseType: !38, size: 64, offset: 128)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !39)
!39 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !30, file: !12, line: 417, baseType: !38, size: 64, offset: 192)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !30, file: !12, line: 418, baseType: !38, size: 64, offset: 256)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !30, file: !12, line: 419, baseType: !38, size: 64, offset: 320)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !30, file: !12, line: 424, baseType: !44, size: 768, offset: 384)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 768, elements: !26)
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !30, file: !12, line: 420, size: 192, elements: !46)
!46 = !{!47, !56, !62}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !45, file: !12, line: 421, baseType: !48, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYRgbaq", file: !12, line: 396, baseType: !49)
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYRgbaq", file: !12, line: 390, size: 64, elements: !50)
!50 = !{!51, !52, !53, !54, !55}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !49, file: !12, line: 391, baseType: !8, size: 8)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !49, file: !12, line: 392, baseType: !8, size: 8, offset: 8)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !49, file: !12, line: 393, baseType: !8, size: 8, offset: 16)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !49, file: !12, line: 394, baseType: !8, size: 8, offset: 24)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !49, file: !12, line: 395, baseType: !19, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !45, file: !12, line: 422, baseType: !57, size: 64, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYSt", file: !12, line: 401, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYSt", file: !12, line: 398, size: 64, elements: !59)
!59 = !{!60, !61}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !58, file: !12, line: 399, baseType: !19, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !58, file: !12, line: 400, baseType: !19, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !45, file: !12, line: 423, baseType: !63, size: 64, offset: 128)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYXyzf", file: !12, line: 408, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYXyzf", file: !12, line: 403, size: 64, elements: !65)
!65 = !{!66, !67, !68, !69}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !64, file: !12, line: 404, baseType: !38, size: 16, flags: DIFlagBitField, extraData: i64 0)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !64, file: !12, line: 405, baseType: !38, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !64, file: !12, line: 406, baseType: !38, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !64, file: !12, line: 407, baseType: !38, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !73, line: 24, baseType: !74)
!73 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !73, line: 19, size: 128, elements: !75)
!75 = !{!76, !79, !80, !82}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !74, file: !73, line: 20, baseType: !77, size: 16)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !78)
!78 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !74, file: !73, line: 21, baseType: !77, size: 16, offset: 16)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !74, file: !73, line: 22, baseType: !81, size: 32, offset: 32)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !74, file: !73, line: 23, baseType: !83, size: 64, offset: 64)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 2)
!86 = !{i32 7, !"Dwarf Version", i32 4}
!87 = !{i32 2, !"Debug Info Version", i32 3}
!88 = !{i32 1, !"wchar_size", i32 2}
!89 = !{i32 8, !"PIC Level", i32 2}
!90 = !{i32 7, !"uwtable", i32 2}
!91 = !{i32 1, !"MaxTLSAlign", i32 65536}
!92 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!93 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!94 = distinct !DISubprogram(name: "EftQuad_StepAll", scope: !95, file: !95, line: 66, type: !96, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !386, keyInstructions: true)
!95 = !DIFile(filename: "src/battle/eft_y.c", directory: "/src")
!96 = !DISubroutineType(types: !97)
!97 = !{null, !98}
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuadWork", file: !12, line: 353, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuadWork", file: !12, line: 322, size: 7808, elements: !101)
!101 = !{!102, !172, !188, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !220, !269, !270, !271, !314, !315, !316, !317, !318, !319, !320, !321, !385}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !100, file: !12, line: 323, baseType: !103, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuadDef", file: !12, line: 137, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuadDef", file: !12, line: 100, size: 4640, elements: !106)
!106 = !{!107, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !164, !165, !167, !168, !169, !170, !171}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !105, file: !12, line: 101, baseType: !108, size: 288)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !109, size: 288, elements: !120)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYVec3", file: !12, line: 40, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftYVec3", file: !12, line: 35, size: 96, elements: !111)
!111 = !{!112, !118}
!112 = !DIDerivedType(tag: DW_TAG_member, scope: !110, file: !12, line: 36, baseType: !113, size: 96)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !110, file: !12, line: 36, size: 96, elements: !114)
!114 = !{!115, !116, !117}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !113, file: !12, line: 37, baseType: !19, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !113, file: !12, line: 37, baseType: !19, size: 32, offset: 32)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !113, file: !12, line: 37, baseType: !19, size: 32, offset: 64)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !110, file: !12, line: 39, baseType: !119, size: 96)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 3)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !105, file: !12, line: 102, baseType: !108, size: 288, offset: 288)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !105, file: !12, line: 103, baseType: !108, size: 288, offset: 576)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !105, file: !12, line: 104, baseType: !108, size: 288, offset: 864)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !105, file: !12, line: 105, baseType: !108, size: 288, offset: 1152)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !105, file: !12, line: 106, baseType: !108, size: 288, offset: 1440)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !105, file: !12, line: 107, baseType: !108, size: 288, offset: 1728)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !105, file: !12, line: 108, baseType: !108, size: 288, offset: 2016)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !105, file: !12, line: 109, baseType: !108, size: 288, offset: 2304)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "j", scope: !105, file: !12, line: 110, baseType: !108, size: 288, offset: 2592)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "k", scope: !105, file: !12, line: 111, baseType: !132, size: 192, offset: 2880)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 192, elements: !120)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYPair", file: !12, line: 47, baseType: !134)
!134 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftYPair", file: !12, line: 42, size: 64, elements: !135)
!135 = !{!136, !141}
!136 = !DIDerivedType(tag: DW_TAG_member, scope: !134, file: !12, line: 43, baseType: !137, size: 64)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !134, file: !12, line: 43, size: 64, elements: !138)
!138 = !{!139, !140}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !137, file: !12, line: 44, baseType: !19, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !137, file: !12, line: 44, baseType: !19, size: 32, offset: 32)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !134, file: !12, line: 46, baseType: !142, size: 64)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !84)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "l", scope: !105, file: !12, line: 112, baseType: !119, size: 96, offset: 3072)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !105, file: !12, line: 113, baseType: !119, size: 96, offset: 3168)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !105, file: !12, line: 114, baseType: !119, size: 96, offset: 3264)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "o", scope: !105, file: !12, line: 115, baseType: !119, size: 96, offset: 3360)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !105, file: !12, line: 116, baseType: !119, size: 96, offset: 3456)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !105, file: !12, line: 117, baseType: !119, size: 96, offset: 3552)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !105, file: !12, line: 118, baseType: !119, size: 96, offset: 3648)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !105, file: !12, line: 119, baseType: !119, size: 96, offset: 3744)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !105, file: !12, line: 120, baseType: !119, size: 96, offset: 3840)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !105, file: !12, line: 121, baseType: !119, size: 96, offset: 3936)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !105, file: !12, line: 122, baseType: !119, size: 96, offset: 4032)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !105, file: !12, line: 123, baseType: !119, size: 96, offset: 4128)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !105, file: !12, line: 124, baseType: !19, size: 32, offset: 4224)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !105, file: !12, line: 125, baseType: !19, size: 32, offset: 4256)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "fadeInEnd", scope: !105, file: !12, line: 126, baseType: !19, size: 32, offset: 4288)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOutStart", scope: !105, file: !12, line: 127, baseType: !19, size: 32, offset: 4320)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "speedSplit", scope: !105, file: !12, line: 128, baseType: !19, size: 32, offset: 4352)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk224", scope: !105, file: !12, line: 129, baseType: !161, size: 128, offset: 4384)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 16)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !105, file: !12, line: 130, baseType: !6, size: 32, offset: 4512)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !105, file: !12, line: 131, baseType: !166, size: 24, offset: 4544)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 24, elements: !120)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !105, file: !12, line: 132, baseType: !166, size: 24, offset: 4568)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !105, file: !12, line: 133, baseType: !8, size: 8, offset: 4592)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !105, file: !12, line: 134, baseType: !8, size: 8, offset: 4600)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !105, file: !12, line: 135, baseType: !8, size: 8, offset: 4608)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "frameStep", scope: !105, file: !12, line: 136, baseType: !8, size: 8, offset: 4616)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !100, file: !12, line: 324, baseType: !173, size: 32, offset: 32)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 32)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuadDef2", file: !12, line: 151, baseType: !175)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuadDef2", file: !12, line: 140, size: 2432, elements: !176)
!176 = !{!177, !179, !180, !181, !182, !183, !184, !185, !186, !187}
!177 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !175, file: !12, line: 141, baseType: !178, size: 384, align: 128)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 384, align: 128, elements: !120)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !175, file: !12, line: 142, baseType: !178, size: 384, align: 128, offset: 384)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "v2", scope: !175, file: !12, line: 143, baseType: !178, size: 384, align: 128, offset: 768)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "v3", scope: !175, file: !12, line: 144, baseType: !178, size: 384, align: 128, offset: 1152)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "c0", scope: !175, file: !12, line: 145, baseType: !119, size: 96, offset: 1536)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "c1", scope: !175, file: !12, line: 146, baseType: !119, size: 96, offset: 1632)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "p0", scope: !175, file: !12, line: 147, baseType: !132, size: 192, offset: 1728)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "p1", scope: !175, file: !12, line: 148, baseType: !132, size: 192, offset: 1920)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "p2", scope: !175, file: !12, line: 149, baseType: !132, size: 192, offset: 2112)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !175, file: !12, line: 150, baseType: !119, size: 96, offset: 2304)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !100, file: !12, line: 325, baseType: !189, size: 32, offset: 64)
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 32)
!190 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYTex8", file: !12, line: 72, baseType: !191)
!191 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYTex8", file: !12, line: 68, size: 1088, elements: !192)
!192 = !{!193, !202, !203}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !191, file: !12, line: 69, baseType: !194, size: 1024)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !195, size: 1024, elements: !200)
!195 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYTex", file: !12, line: 65, baseType: !196)
!196 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYTex", file: !12, line: 62, size: 128, elements: !197)
!197 = !{!198, !199}
!198 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !196, file: !12, line: 63, baseType: !38, size: 64)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !196, file: !12, line: 64, baseType: !38, size: 64, offset: 64)
!200 = !{!201}
!201 = !DISubrange(count: 8)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !191, file: !12, line: 70, baseType: !6, size: 32, offset: 1024)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !191, file: !12, line: 71, baseType: !3, size: 32, offset: 1056)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !100, file: !12, line: 326, baseType: !6, size: 32, offset: 96)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !100, file: !12, line: 327, baseType: !195, size: 128, offset: 128)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "tex1", scope: !100, file: !12, line: 328, baseType: !195, size: 128, offset: 256)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !100, file: !12, line: 329, baseType: !11, size: 128, align: 128, offset: 384)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !100, file: !12, line: 330, baseType: !11, size: 128, align: 128, offset: 512)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !100, file: !12, line: 331, baseType: !109, size: 96, offset: 640)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !100, file: !12, line: 332, baseType: !19, size: 32, offset: 736)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !100, file: !12, line: 333, baseType: !19, size: 32, offset: 768)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !100, file: !12, line: 334, baseType: !19, size: 32, offset: 800)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !100, file: !12, line: 335, baseType: !19, size: 32, offset: 832)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !100, file: !12, line: 336, baseType: !19, size: 32, offset: 864)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !100, file: !12, line: 337, baseType: !19, size: 32, offset: 896)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLeft", scope: !100, file: !12, line: 338, baseType: !19, size: 32, offset: 928)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !100, file: !12, line: 339, baseType: !218, size: 2048, offset: 960)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2048, elements: !219)
!219 = !{!163, !27}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !100, file: !12, line: 340, baseType: !221, size: 2272, offset: 3008)
!221 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuadDelta", file: !12, line: 276, baseType: !222)
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuadDelta", file: !12, line: 237, size: 2272, elements: !223)
!223 = !{!224, !225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !222, file: !12, line: 238, baseType: !109, size: 96)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !222, file: !12, line: 239, baseType: !109, size: 96, offset: 96)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !222, file: !12, line: 240, baseType: !109, size: 96, offset: 192)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !222, file: !12, line: 241, baseType: !109, size: 96, offset: 288)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !222, file: !12, line: 242, baseType: !19, size: 32, offset: 384)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !222, file: !12, line: 243, baseType: !19, size: 32, offset: 416)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "o", scope: !222, file: !12, line: 244, baseType: !19, size: 32, offset: 448)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !222, file: !12, line: 245, baseType: !19, size: 32, offset: 480)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !222, file: !12, line: 246, baseType: !19, size: 32, offset: 512)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !222, file: !12, line: 247, baseType: !19, size: 32, offset: 544)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !222, file: !12, line: 248, baseType: !19, size: 32, offset: 576)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !222, file: !12, line: 249, baseType: !19, size: 32, offset: 608)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !222, file: !12, line: 250, baseType: !19, size: 32, offset: 640)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !222, file: !12, line: 251, baseType: !19, size: 32, offset: 672)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !222, file: !12, line: 252, baseType: !19, size: 32, offset: 704)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !222, file: !12, line: 253, baseType: !19, size: 32, offset: 736)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !222, file: !12, line: 254, baseType: !19, size: 32, offset: 768)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !222, file: !12, line: 255, baseType: !109, size: 96, offset: 800)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !222, file: !12, line: 256, baseType: !109, size: 96, offset: 896)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !222, file: !12, line: 257, baseType: !109, size: 96, offset: 992)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !222, file: !12, line: 258, baseType: !109, size: 96, offset: 1088)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "j", scope: !222, file: !12, line: 259, baseType: !109, size: 96, offset: 1184)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "k", scope: !222, file: !12, line: 260, baseType: !133, size: 64, offset: 1280)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "l", scope: !222, file: !12, line: 261, baseType: !19, size: 32, offset: 1344)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk224", scope: !222, file: !12, line: 262, baseType: !119, size: 96, offset: 1376)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !222, file: !12, line: 263, baseType: !250, size: 128, offset: 1472)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYVecU", file: !12, line: 52, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYVecU", file: !12, line: 50, size: 128, elements: !252)
!252 = !{!253, !254, !255, !256}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !251, file: !12, line: 51, baseType: !19, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !251, file: !12, line: 51, baseType: !19, size: 32, offset: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !251, file: !12, line: 51, baseType: !19, size: 32, offset: 64)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !251, file: !12, line: 51, baseType: !19, size: 32, offset: 96)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !222, file: !12, line: 264, baseType: !250, size: 128, offset: 1600)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "v2", scope: !222, file: !12, line: 265, baseType: !250, size: 128, offset: 1728)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "v3", scope: !222, file: !12, line: 266, baseType: !250, size: 128, offset: 1856)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "c0", scope: !222, file: !12, line: 267, baseType: !19, size: 32, offset: 1984)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "c1", scope: !222, file: !12, line: 268, baseType: !19, size: 32, offset: 2016)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "p0a", scope: !222, file: !12, line: 269, baseType: !19, size: 32, offset: 2048)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "p1a", scope: !222, file: !12, line: 270, baseType: !19, size: 32, offset: 2080)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "p2a", scope: !222, file: !12, line: 271, baseType: !19, size: 32, offset: 2112)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "p0b", scope: !222, file: !12, line: 272, baseType: !19, size: 32, offset: 2144)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "p1b", scope: !222, file: !12, line: 273, baseType: !19, size: 32, offset: 2176)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "p2b", scope: !222, file: !12, line: 274, baseType: !19, size: 32, offset: 2208)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "e2", scope: !222, file: !12, line: 275, baseType: !19, size: 32, offset: 2240)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "animEnd", scope: !100, file: !12, line: 341, baseType: !19, size: 32, offset: 5280)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "animSplit", scope: !100, file: !12, line: 342, baseType: !19, size: 32, offset: 5312)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !100, file: !12, line: 343, baseType: !272, size: 2304, offset: 5344)
!272 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuadCur", file: !12, line: 319, baseType: !273)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuadCur", file: !12, line: 279, size: 2304, elements: !274)
!274 = !{!275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !273, file: !12, line: 280, baseType: !109, size: 96)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !273, file: !12, line: 281, baseType: !109, size: 96, offset: 96)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !273, file: !12, line: 282, baseType: !109, size: 96, offset: 192)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !273, file: !12, line: 283, baseType: !109, size: 96, offset: 288)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !273, file: !12, line: 284, baseType: !19, size: 32, offset: 384)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !273, file: !12, line: 285, baseType: !19, size: 32, offset: 416)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "o", scope: !273, file: !12, line: 286, baseType: !19, size: 32, offset: 448)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !273, file: !12, line: 287, baseType: !19, size: 32, offset: 480)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !273, file: !12, line: 288, baseType: !19, size: 32, offset: 512)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !273, file: !12, line: 289, baseType: !19, size: 32, offset: 544)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !273, file: !12, line: 290, baseType: !19, size: 32, offset: 576)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !273, file: !12, line: 291, baseType: !19, size: 32, offset: 608)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !273, file: !12, line: 292, baseType: !19, size: 32, offset: 640)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !273, file: !12, line: 293, baseType: !19, size: 32, offset: 672)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !273, file: !12, line: 294, baseType: !19, size: 32, offset: 704)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !273, file: !12, line: 295, baseType: !109, size: 96, offset: 736)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !273, file: !12, line: 296, baseType: !109, size: 96, offset: 832)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !273, file: !12, line: 297, baseType: !109, size: 96, offset: 928)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !273, file: !12, line: 298, baseType: !109, size: 96, offset: 1024)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !273, file: !12, line: 299, baseType: !109, size: 96, offset: 1120)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "j", scope: !273, file: !12, line: 300, baseType: !109, size: 96, offset: 1216)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "k", scope: !273, file: !12, line: 301, baseType: !133, size: 64, offset: 1312)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "l", scope: !273, file: !12, line: 302, baseType: !19, size: 32, offset: 1376)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "unk34C", scope: !273, file: !12, line: 303, baseType: !19, size: 32, offset: 1408)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !273, file: !12, line: 304, baseType: !250, size: 128, offset: 1440)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !273, file: !12, line: 305, baseType: !250, size: 128, offset: 1568)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "v2", scope: !273, file: !12, line: 306, baseType: !250, size: 128, offset: 1696)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "v3", scope: !273, file: !12, line: 307, baseType: !250, size: 128, offset: 1824)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "c0", scope: !273, file: !12, line: 308, baseType: !19, size: 32, offset: 1952)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "c1", scope: !273, file: !12, line: 309, baseType: !19, size: 32, offset: 1984)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "p0a", scope: !273, file: !12, line: 310, baseType: !19, size: 32, offset: 2016)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "p1a", scope: !273, file: !12, line: 311, baseType: !19, size: 32, offset: 2048)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "p2a", scope: !273, file: !12, line: 312, baseType: !19, size: 32, offset: 2080)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "p0b", scope: !273, file: !12, line: 313, baseType: !19, size: 32, offset: 2112)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "p1b", scope: !273, file: !12, line: 314, baseType: !19, size: 32, offset: 2144)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "p2b", scope: !273, file: !12, line: 315, baseType: !19, size: 32, offset: 2176)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "e2", scope: !273, file: !12, line: 316, baseType: !19, size: 32, offset: 2208)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "interval", scope: !273, file: !12, line: 317, baseType: !19, size: 32, offset: 2240)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !273, file: !12, line: 318, baseType: !19, size: 32, offset: 2272)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !100, file: !12, line: 344, baseType: !8, size: 8, offset: 7648)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !100, file: !12, line: 345, baseType: !8, size: 8, offset: 7656)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !100, file: !12, line: 346, baseType: !8, size: 8, offset: 7664)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !100, file: !12, line: 347, baseType: !8, size: 8, offset: 7672)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !100, file: !12, line: 348, baseType: !8, size: 8, offset: 7680)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C1", scope: !100, file: !12, line: 349, baseType: !166, size: 24, offset: 7688)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !100, file: !12, line: 350, baseType: !6, size: 32, offset: 7712)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !100, file: !12, line: 351, baseType: !322, size: 32, offset: 7744)
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !323, size: 32)
!323 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuad", file: !12, line: 212, baseType: !324)
!324 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuad", file: !12, line: 167, size: 3072, elements: !325)
!325 = !{!326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !339, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !380, !381}
!326 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !324, file: !12, line: 168, baseType: !11, size: 128, align: 128)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !324, file: !12, line: 169, baseType: !11, size: 128, align: 128, offset: 128)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !324, file: !12, line: 170, baseType: !11, size: 128, align: 128, offset: 256)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !324, file: !12, line: 171, baseType: !11, size: 128, align: 128, offset: 384)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !324, file: !12, line: 172, baseType: !11, size: 128, align: 128, offset: 512)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "colorRamp", scope: !324, file: !12, line: 173, baseType: !109, size: 96, offset: 640)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !324, file: !12, line: 174, baseType: !19, size: 32, offset: 736)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "colorBase", scope: !324, file: !12, line: 175, baseType: !109, size: 96, offset: 768)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "alphaBase", scope: !324, file: !12, line: 176, baseType: !19, size: 32, offset: 864)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !324, file: !12, line: 177, baseType: !109, size: 96, offset: 896)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !324, file: !12, line: 178, baseType: !19, size: 32, offset: 992)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "corner", scope: !324, file: !12, line: 179, baseType: !338, size: 512, align: 128, offset: 1024)
!338 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 512, align: 128, elements: !26)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !324, file: !12, line: 180, baseType: !340, size: 256, offset: 1536)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !341, size: 256, elements: !26)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYUv", file: !12, line: 59, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftYUv", file: !12, line: 54, size: 64, elements: !343)
!343 = !{!344, !349}
!344 = !DIDerivedType(tag: DW_TAG_member, scope: !342, file: !12, line: 55, baseType: !345, size: 64)
!345 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !342, file: !12, line: 55, size: 64, elements: !346)
!346 = !{!347, !348}
!347 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !345, file: !12, line: 56, baseType: !19, size: 32)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !345, file: !12, line: 56, baseType: !19, size: 32, offset: 32)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !342, file: !12, line: 58, baseType: !142, size: 64)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "rotVel", scope: !324, file: !12, line: 181, baseType: !109, size: 96, offset: 1792)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !324, file: !12, line: 182, baseType: !19, size: 32, offset: 1888)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !324, file: !12, line: 183, baseType: !19, size: 32, offset: 1920)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "sizeOscAmp", scope: !324, file: !12, line: 184, baseType: !19, size: 32, offset: 1952)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "colorOscAmp", scope: !324, file: !12, line: 185, baseType: !109, size: 96, offset: 1984)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !324, file: !12, line: 186, baseType: !19, size: 32, offset: 2080)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "speedMul", scope: !324, file: !12, line: 187, baseType: !19, size: 32, offset: 2112)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "speedStep", scope: !324, file: !12, line: 188, baseType: !142, size: 64, offset: 2144)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "sizeOscBase", scope: !324, file: !12, line: 189, baseType: !19, size: 32, offset: 2208)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "sizeOscTime", scope: !324, file: !12, line: 190, baseType: !19, size: 32, offset: 2240)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "sizeOscPeriod", scope: !324, file: !12, line: 191, baseType: !19, size: 32, offset: 2272)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "colorMul", scope: !324, file: !12, line: 192, baseType: !109, size: 96, offset: 2304)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "colorOscTime", scope: !324, file: !12, line: 193, baseType: !19, size: 32, offset: 2400)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "colorOscPeriod", scope: !324, file: !12, line: 194, baseType: !19, size: 32, offset: 2432)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "halfSize", scope: !324, file: !12, line: 195, baseType: !19, size: 32, offset: 2464)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !324, file: !12, line: 196, baseType: !19, size: 32, offset: 2496)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "sizeMul", scope: !324, file: !12, line: 197, baseType: !19, size: 32, offset: 2528)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "sizeStep", scope: !324, file: !12, line: 198, baseType: !142, size: 64, offset: 2560)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "rampLen", scope: !324, file: !12, line: 199, baseType: !19, size: 32, offset: 2624)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "rampTime", scope: !324, file: !12, line: 200, baseType: !19, size: 32, offset: 2656)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !324, file: !12, line: 201, baseType: !19, size: 32, offset: 2688)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !324, file: !12, line: 202, baseType: !19, size: 32, offset: 2720)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !324, file: !12, line: 203, baseType: !19, size: 32, offset: 2752)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "rampStart", scope: !324, file: !12, line: 204, baseType: !19, size: 32, offset: 2784)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "rampEnd", scope: !324, file: !12, line: 205, baseType: !19, size: 32, offset: 2816)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !324, file: !12, line: 206, baseType: !6, size: 32, offset: 2848)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !324, file: !12, line: 207, baseType: !8, size: 8, offset: 2880)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unk169", scope: !324, file: !12, line: 208, baseType: !166, size: 24, offset: 2888)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !324, file: !12, line: 209, baseType: !379, size: 32, offset: 2912)
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 32)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !324, file: !12, line: 210, baseType: !379, size: 32, offset: 2944)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk174", scope: !324, file: !12, line: 211, baseType: !382, size: 96, offset: 2976)
!382 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !383)
!383 = !{!384}
!384 = !DISubrange(count: 12)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !100, file: !12, line: 352, baseType: !322, size: 32, offset: 7776)
!386 = !{!387, !388, !389, !390, !391, !392, !393, !394, !395, !398, !401, !402, !403, !405, !406, !407}
!387 = !DILocalVariable(name: "w", arg: 1, scope: !94, file: !95, line: 66, type: !98)
!388 = !DILocalVariable(name: "step", scope: !94, file: !95, line: 67, type: !11)
!389 = !DILocalVariable(name: "def", scope: !94, file: !95, line: 68, type: !103)
!390 = !DILocalVariable(name: "pitch", scope: !94, file: !95, line: 69, type: !19)
!391 = !DILocalVariable(name: "yaw", scope: !94, file: !95, line: 70, type: !19)
!392 = !DILocalVariable(name: "q", scope: !94, file: !95, line: 71, type: !322)
!393 = !DILocalVariable(name: "fade", scope: !94, file: !95, line: 72, type: !19)
!394 = !DILocalVariable(name: "alpha", scope: !94, file: !95, line: 73, type: !19)
!395 = !DILocalVariable(name: "t", scope: !396, file: !95, line: 85, type: !19)
!396 = distinct !DILexicalBlock(scope: !397, file: !95, line: 84, column: 44)
!397 = distinct !DILexicalBlock(scope: !94, file: !95, line: 84, column: 5)
!398 = !DILocalVariable(name: "s", scope: !399, file: !95, line: 88, type: !19)
!399 = distinct !DILexicalBlock(scope: !400, file: !95, line: 87, column: 36)
!400 = distinct !DILexicalBlock(scope: !396, file: !95, line: 87, column: 13)
!401 = !DILocalVariable(name: "osc", scope: !399, file: !95, line: 89, type: !19)
!402 = !DILocalVariable(name: "speed", scope: !399, file: !95, line: 90, type: !19)
!403 = !DILocalVariable(name: "mul", scope: !404, file: !95, line: 130, type: !119)
!404 = distinct !DILexicalBlock(scope: !399, file: !95, line: 129, column: 13)
!405 = !DILocalVariable(name: "u", scope: !404, file: !95, line: 131, type: !19)
!406 = !DILocalVariable(name: "r", scope: !404, file: !95, line: 132, type: !19)
!407 = !DILocalVariable(name: "frame", scope: !408, file: !95, line: 210, type: !8)
!408 = distinct !DILexicalBlock(scope: !409, file: !95, line: 209, column: 36)
!409 = distinct !DILexicalBlock(scope: !399, file: !95, line: 209, column: 17)
!410 = distinct !DIAssignID()
!411 = !DILocation(line: 0, scope: !94)
!412 = !DILocation(line: 67, column: 5, scope: !94)
!413 = !DILocation(line: 68, column: 42, scope: !94, atomGroup: 1, atomRank: 2)
!414 = !DILocation(line: 75, column: 5, scope: !94)
!415 = !DILocation(line: 76, column: 12, scope: !416)
!416 = distinct !DILexicalBlock(scope: !94, file: !95, line: 76, column: 9)
!417 = !DILocation(line: 76, column: 16, scope: !416)
!418 = !DILocation(line: 76, column: 18, scope: !416, atomGroup: 4, atomRank: 2)
!419 = !DILocation(line: 76, column: 18, scope: !416, atomGroup: 4, atomRank: 1)
!420 = !DILocation(line: 79, column: 23, scope: !421, atomGroup: 6, atomRank: 2)
!421 = distinct !DILexicalBlock(scope: !94, file: !95, line: 79, column: 9)
!422 = !DILocation(line: 79, column: 23, scope: !421, atomGroup: 6, atomRank: 1)
!423 = !DILocation(line: 82, column: 42, scope: !94)
!424 = !DILocation(line: 82, column: 50, scope: !94)
!425 = !DILocation(line: 82, column: 31, scope: !94)
!426 = !DILocation(line: 82, column: 13, scope: !94, atomGroup: 8, atomRank: 2)
!427 = !DILocation(line: 83, column: 48, scope: !94)
!428 = !DILocation(line: 83, column: 58, scope: !94)
!429 = !DILocation(line: 83, column: 29, scope: !94)
!430 = !DILocation(line: 83, column: 11, scope: !94, atomGroup: 9, atomRank: 2)
!431 = !DILocation(line: 84, column: 17, scope: !94)
!432 = !DILocation(line: 84, column: 17, scope: !94, atomGroup: 10, atomRank: 2)
!433 = !DILocation(line: 84, column: 25, scope: !397, atomGroup: 165, atomRank: 1)
!434 = !DILocation(line: 84, column: 5, scope: !94, atomGroup: 166, atomRank: 1)
!435 = !DILocation(line: 85, column: 21, scope: !396)
!436 = !DILocation(line: 85, column: 31, scope: !396)
!437 = !DILocation(line: 85, column: 25, scope: !396, atomGroup: 14, atomRank: 2)
!438 = !DILocation(line: 85, column: 17, scope: !396, atomGroup: 14, atomRank: 1)
!439 = !DILocation(line: 0, scope: !396)
!440 = !DILocation(line: 87, column: 18, scope: !400)
!441 = !DILocation(line: 87, column: 24, scope: !400)
!442 = !DILocation(line: 87, column: 24, scope: !400, atomGroup: 15, atomRank: 2)
!443 = !DILocation(line: 87, column: 13, scope: !400, atomGroup: 15, atomRank: 1)
!444 = !DILocation(line: 0, scope: !399)
!445 = !DILocation(line: 92, column: 26, scope: !446)
!446 = distinct !DILexicalBlock(scope: !399, file: !95, line: 92, column: 17)
!447 = !DILocation(line: 92, column: 26, scope: !446, atomGroup: 18, atomRank: 2)
!448 = !DILocation(line: 92, column: 26, scope: !446, atomGroup: 18, atomRank: 1)
!449 = !DILocation(line: 93, column: 27, scope: !450)
!450 = distinct !DILexicalBlock(scope: !446, file: !95, line: 92, column: 37)
!451 = !DILocation(line: 93, column: 44, scope: !450)
!452 = !DILocation(line: 93, column: 39, scope: !450)
!453 = !DILocation(line: 93, column: 59, scope: !450, atomGroup: 20, atomRank: 2)
!454 = !DILocation(line: 93, column: 22, scope: !450, atomGroup: 20, atomRank: 1)
!455 = !DILocation(line: 93, column: 96, scope: !450, atomGroup: 21, atomRank: 2)
!456 = !DILocation(line: 93, column: 81, scope: !450, atomGroup: 21, atomRank: 1)
!457 = !DILocation(line: 93, column: 81, scope: !450)
!458 = !DILocation(line: 93, column: 22, scope: !450, atomGroup: 19, atomRank: 2)
!459 = !DILocation(line: 94, column: 26, scope: !450)
!460 = !DILocation(line: 94, column: 43, scope: !450)
!461 = !DILocation(line: 94, column: 54, scope: !450)
!462 = !DILocation(line: 94, column: 38, scope: !450, atomGroup: 22, atomRank: 2)
!463 = !DILocation(line: 95, column: 32, scope: !464)
!464 = distinct !DILexicalBlock(scope: !450, file: !95, line: 95, column: 21)
!465 = !DILocation(line: 95, column: 32, scope: !464, atomGroup: 23, atomRank: 2)
!466 = !DILocation(line: 95, column: 21, scope: !464, atomGroup: 23, atomRank: 1)
!467 = !DILocation(line: 0, scope: !464)
!468 = !DILocation(line: 100, column: 36, scope: !469, atomGroup: 26, atomRank: 2)
!469 = distinct !DILexicalBlock(scope: !450, file: !95, line: 100, column: 21)
!470 = !DILocation(line: 100, column: 45, scope: !469, atomGroup: 26, atomRank: 1)
!471 = !DILocation(line: 100, column: 65, scope: !469, atomGroup: 27, atomRank: 2)
!472 = !DILocation(line: 100, column: 45, scope: !469, atomGroup: 27, atomRank: 1)
!473 = !DILocation(line: 101, column: 99, scope: !474, atomGroup: 30, atomRank: 2)
!474 = distinct !DILexicalBlock(scope: !469, file: !95, line: 100, column: 84)
!475 = !DILocation(line: 101, column: 79, scope: !474)
!476 = !DILocation(line: 101, column: 39, scope: !474, atomGroup: 28, atomRank: 2)
!477 = !DILocation(line: 101, column: 36, scope: !474, atomGroup: 28, atomRank: 1)
!478 = !DILocation(line: 102, column: 30, scope: !474, atomGroup: 31, atomRank: 2)
!479 = !DILocation(line: 102, column: 30, scope: !474, atomGroup: 31, atomRank: 1)
!480 = !DILocation(line: 103, column: 17, scope: !474)
!481 = !DILocation(line: 105, column: 26, scope: !482)
!482 = distinct !DILexicalBlock(scope: !399, file: !95, line: 105, column: 17)
!483 = !DILocation(line: 105, column: 19, scope: !482, atomGroup: 32, atomRank: 2)
!484 = !DILocation(line: 0, scope: !482)
!485 = !DILocation(line: 112, column: 29, scope: !486, atomGroup: 37, atomRank: 2)
!486 = distinct !DILexicalBlock(scope: !399, file: !95, line: 112, column: 17)
!487 = !DILocation(line: 112, column: 29, scope: !486, atomGroup: 37, atomRank: 1)
!488 = !DILocation(line: 112, column: 20, scope: !486)
!489 = !DILocation(line: 113, column: 29, scope: !490, atomGroup: 38, atomRank: 1)
!490 = distinct !DILexicalBlock(scope: !486, file: !95, line: 112, column: 39)
!491 = !DILocation(line: 114, column: 13, scope: !490)
!492 = !DILocation(line: 115, column: 28, scope: !493, atomGroup: 39, atomRank: 2)
!493 = distinct !DILexicalBlock(scope: !399, file: !95, line: 115, column: 17)
!494 = !DILocation(line: 115, column: 28, scope: !493, atomGroup: 39, atomRank: 1)
!495 = !DILocation(line: 115, column: 20, scope: !493)
!496 = !DILocation(line: 116, column: 28, scope: !497, atomGroup: 40, atomRank: 1)
!497 = distinct !DILexicalBlock(scope: !493, file: !95, line: 115, column: 38)
!498 = !DILocation(line: 117, column: 13, scope: !497)
!499 = !DILocation(line: 118, column: 40, scope: !399)
!500 = !DILocation(line: 118, column: 30, scope: !399)
!501 = !DILocation(line: 118, column: 35, scope: !399)
!502 = !DILocation(line: 118, column: 48, scope: !399, atomGroup: 41, atomRank: 2)
!503 = !DILocation(line: 118, column: 16, scope: !399)
!504 = !DILocation(line: 118, column: 25, scope: !399, atomGroup: 41, atomRank: 1)
!505 = !DILocation(line: 119, column: 24, scope: !399)
!506 = !DILocation(line: 119, column: 30, scope: !399, atomGroup: 42, atomRank: 2)
!507 = !DILocation(line: 120, column: 31, scope: !399)
!508 = !DILocation(line: 120, column: 28, scope: !399)
!509 = !DILocation(line: 120, column: 16, scope: !399)
!510 = !DILocation(line: 120, column: 25, scope: !399)
!511 = !DILocation(line: 120, column: 25, scope: !399, atomGroup: 43, atomRank: 2)
!512 = !DILocation(line: 120, column: 25, scope: !399, atomGroup: 43, atomRank: 1)
!513 = !DILocation(line: 121, column: 28, scope: !399)
!514 = !DILocation(line: 121, column: 13, scope: !399)
!515 = !DILocation(line: 121, column: 25, scope: !399)
!516 = !DILocation(line: 121, column: 25, scope: !399, atomGroup: 44, atomRank: 2)
!517 = !DILocation(line: 121, column: 25, scope: !399, atomGroup: 44, atomRank: 1)
!518 = !DILocation(line: 122, column: 28, scope: !399)
!519 = !DILocation(line: 122, column: 13, scope: !399)
!520 = !DILocation(line: 122, column: 25, scope: !399)
!521 = !DILocation(line: 122, column: 25, scope: !399, atomGroup: 45, atomRank: 2)
!522 = !DILocation(line: 122, column: 25, scope: !399, atomGroup: 45, atomRank: 1)
!523 = !DILocation(line: 123, column: 27, scope: !399, atomGroup: 46, atomRank: 2)
!524 = !DILocation(line: 123, column: 25, scope: !399, atomGroup: 46, atomRank: 1)
!525 = !DILocation(line: 124, column: 45, scope: !399)
!526 = !DILocation(line: 124, column: 27, scope: !399, atomGroup: 47, atomRank: 2)
!527 = !DILocation(line: 124, column: 25, scope: !399, atomGroup: 47, atomRank: 1)
!528 = !DILocation(line: 125, column: 45, scope: !399)
!529 = !DILocation(line: 125, column: 27, scope: !399, atomGroup: 48, atomRank: 2)
!530 = !DILocation(line: 125, column: 25, scope: !399, atomGroup: 48, atomRank: 1)
!531 = !DILocation(line: 126, column: 26, scope: !399)
!532 = !DILocation(line: 126, column: 22, scope: !399)
!533 = !DILocation(line: 126, column: 44, scope: !399)
!534 = !DILocation(line: 126, column: 40, scope: !399)
!535 = !DILocation(line: 126, column: 13, scope: !399)
!536 = !DILocation(line: 127, column: 13, scope: !399)
!537 = !DILocation(line: 128, column: 22, scope: !399)
!538 = !DILocation(line: 128, column: 13, scope: !399)
!539 = !DILocation(line: 0, scope: !404)
!540 = !DILocation(line: 134, column: 26, scope: !541)
!541 = distinct !DILexicalBlock(scope: !404, file: !95, line: 134, column: 21)
!542 = !DILocation(line: 134, column: 32, scope: !541)
!543 = !DILocation(line: 134, column: 32, scope: !541, atomGroup: 51, atomRank: 2)
!544 = !DILocation(line: 134, column: 32, scope: !541, atomGroup: 51, atomRank: 1)
!545 = !DILocation(line: 173, column: 26, scope: !546)
!546 = distinct !DILexicalBlock(scope: !404, file: !95, line: 173, column: 21)
!547 = !DILocation(line: 135, column: 37, scope: !548)
!548 = distinct !DILexicalBlock(scope: !549, file: !95, line: 135, column: 25)
!549 = distinct !DILexicalBlock(scope: !541, file: !95, line: 134, column: 40)
!550 = !DILocation(line: 135, column: 32, scope: !548, atomGroup: 52, atomRank: 2)
!551 = !DILocation(line: 135, column: 32, scope: !548, atomGroup: 52, atomRank: 1)
!552 = !DILocation(line: 136, column: 35, scope: !553)
!553 = distinct !DILexicalBlock(scope: !548, file: !95, line: 135, column: 53)
!554 = !DILocation(line: 136, column: 48, scope: !553)
!555 = !DILocation(line: 136, column: 69, scope: !553, atomGroup: 54, atomRank: 2)
!556 = !DILocation(line: 136, column: 30, scope: !553, atomGroup: 54, atomRank: 1)
!557 = !DILocation(line: 136, column: 106, scope: !553, atomGroup: 55, atomRank: 2)
!558 = !DILocation(line: 136, column: 91, scope: !553, atomGroup: 55, atomRank: 1)
!559 = !DILocation(line: 136, column: 91, scope: !553)
!560 = !DILocation(line: 0, scope: !548)
!561 = !DILocation(line: 140, column: 28, scope: !562)
!562 = distinct !DILexicalBlock(scope: !549, file: !95, line: 140, column: 25)
!563 = !DILocation(line: 140, column: 34, scope: !562)
!564 = !DILocation(line: 140, column: 34, scope: !562, atomGroup: 57, atomRank: 2)
!565 = !DILocation(line: 0, scope: !562)
!566 = !DILocation(line: 140, column: 34, scope: !562, atomGroup: 57, atomRank: 1)
!567 = !DILocation(line: 141, column: 56, scope: !568)
!568 = distinct !DILexicalBlock(scope: !562, file: !95, line: 140, column: 45)
!569 = !DILocation(line: 141, column: 53, scope: !568)
!570 = !DILocation(line: 141, column: 73, scope: !568)
!571 = !DILocation(line: 141, column: 51, scope: !568, atomGroup: 58, atomRank: 2)
!572 = !DILocation(line: 142, column: 21, scope: !568)
!573 = !DILocation(line: 145, column: 34, scope: !574)
!574 = distinct !DILexicalBlock(scope: !549, file: !95, line: 145, column: 25)
!575 = !DILocation(line: 145, column: 34, scope: !574, atomGroup: 60, atomRank: 2)
!576 = !DILocation(line: 0, scope: !574)
!577 = !DILocation(line: 145, column: 34, scope: !574, atomGroup: 60, atomRank: 1)
!578 = !DILocation(line: 146, column: 53, scope: !579)
!579 = distinct !DILexicalBlock(scope: !574, file: !95, line: 145, column: 45)
!580 = !DILocation(line: 146, column: 73, scope: !579)
!581 = !DILocation(line: 146, column: 51, scope: !579, atomGroup: 61, atomRank: 2)
!582 = !DILocation(line: 147, column: 21, scope: !579)
!583 = !DILocation(line: 150, column: 34, scope: !584)
!584 = distinct !DILexicalBlock(scope: !549, file: !95, line: 150, column: 25)
!585 = !DILocation(line: 150, column: 34, scope: !584, atomGroup: 63, atomRank: 2)
!586 = !DILocation(line: 0, scope: !584)
!587 = !DILocation(line: 150, column: 34, scope: !584, atomGroup: 63, atomRank: 1)
!588 = !DILocation(line: 151, column: 53, scope: !589)
!589 = distinct !DILexicalBlock(scope: !584, file: !95, line: 150, column: 45)
!590 = !DILocation(line: 151, column: 73, scope: !589)
!591 = !DILocation(line: 151, column: 51, scope: !589, atomGroup: 64, atomRank: 2)
!592 = !DILocation(line: 152, column: 21, scope: !589)
!593 = !DILocation(line: 155, column: 41, scope: !549, atomGroup: 67, atomRank: 2)
!594 = !DILocation(line: 155, column: 31, scope: !549, atomGroup: 67, atomRank: 1)
!595 = !DILocation(line: 156, column: 41, scope: !549, atomGroup: 70, atomRank: 2)
!596 = !DILocation(line: 156, column: 31, scope: !549, atomGroup: 70, atomRank: 1)
!597 = !DILocation(line: 157, column: 41, scope: !549, atomGroup: 73, atomRank: 2)
!598 = !DILocation(line: 157, column: 31, scope: !549, atomGroup: 73, atomRank: 1)
!599 = !DILocation(line: 158, column: 36, scope: !600)
!600 = distinct !DILexicalBlock(scope: !549, file: !95, line: 158, column: 25)
!601 = !DILocation(line: 158, column: 36, scope: !600, atomGroup: 75, atomRank: 2)
!602 = !DILocation(line: 0, scope: !600)
!603 = !DILocation(line: 158, column: 25, scope: !600, atomGroup: 75, atomRank: 1)
!604 = !DILocation(line: 159, column: 59, scope: !605, atomGroup: 76, atomRank: 2)
!605 = distinct !DILexicalBlock(scope: !600, file: !95, line: 158, column: 48)
!606 = !DILocation(line: 159, column: 41, scope: !605, atomGroup: 76, atomRank: 1)
!607 = !DILocation(line: 160, column: 47, scope: !608, atomGroup: 77, atomRank: 2)
!608 = distinct !DILexicalBlock(scope: !605, file: !95, line: 160, column: 29)
!609 = !DILocation(line: 160, column: 47, scope: !608, atomGroup: 77, atomRank: 1)
!610 = !DILocation(line: 161, column: 45, scope: !611, atomGroup: 78, atomRank: 1)
!611 = distinct !DILexicalBlock(scope: !608, file: !95, line: 160, column: 67)
!612 = !DILocation(line: 162, column: 38, scope: !611, atomGroup: 79, atomRank: 2)
!613 = !DILocation(line: 162, column: 38, scope: !611, atomGroup: 79, atomRank: 1)
!614 = !DILocation(line: 163, column: 25, scope: !611)
!615 = !DILocation(line: 165, column: 59, scope: !616, atomGroup: 80, atomRank: 2)
!616 = distinct !DILexicalBlock(scope: !600, file: !95, line: 164, column: 28)
!617 = !DILocation(line: 165, column: 41, scope: !616, atomGroup: 80, atomRank: 1)
!618 = !DILocation(line: 166, column: 45, scope: !619, atomGroup: 81, atomRank: 2)
!619 = distinct !DILexicalBlock(scope: !616, file: !95, line: 166, column: 29)
!620 = !DILocation(line: 166, column: 45, scope: !619, atomGroup: 81, atomRank: 1)
!621 = !DILocation(line: 167, column: 45, scope: !622, atomGroup: 82, atomRank: 1)
!622 = distinct !DILexicalBlock(scope: !619, file: !95, line: 166, column: 56)
!623 = !DILocation(line: 168, column: 38, scope: !622, atomGroup: 83, atomRank: 2)
!624 = !DILocation(line: 168, column: 38, scope: !622, atomGroup: 83, atomRank: 1)
!625 = !DILocation(line: 169, column: 25, scope: !622)
!626 = !DILocation(line: 173, column: 32, scope: !546)
!627 = !DILocation(line: 173, column: 32, scope: !546, atomGroup: 85, atomRank: 2)
!628 = !DILocation(line: 173, column: 21, scope: !546, atomGroup: 85, atomRank: 1)
!629 = !DILocation(line: 174, column: 34, scope: !630)
!630 = distinct !DILexicalBlock(scope: !631, file: !95, line: 174, column: 25)
!631 = distinct !DILexicalBlock(scope: !546, file: !95, line: 173, column: 44)
!632 = !DILocation(line: 174, column: 34, scope: !630, atomGroup: 86, atomRank: 2)
!633 = !DILocation(line: 174, column: 34, scope: !630, atomGroup: 86, atomRank: 1)
!634 = !DILocation(line: 175, column: 32, scope: !635)
!635 = distinct !DILexicalBlock(scope: !636, file: !95, line: 175, column: 29)
!636 = distinct !DILexicalBlock(scope: !630, file: !95, line: 174, column: 45)
!637 = !DILocation(line: 175, column: 42, scope: !635, atomGroup: 87, atomRank: 2)
!638 = !DILocation(line: 0, scope: !635)
!639 = !DILocation(line: 175, column: 47, scope: !635, atomGroup: 87, atomRank: 1)
!640 = !DILocation(line: 176, column: 36, scope: !641)
!641 = distinct !DILexicalBlock(scope: !635, file: !95, line: 175, column: 66)
!642 = !DILocation(line: 176, column: 50, scope: !641)
!643 = !DILocation(line: 176, column: 45, scope: !641, atomGroup: 89, atomRank: 2)
!644 = !DILocation(line: 177, column: 41, scope: !641, atomGroup: 90, atomRank: 2)
!645 = !DILocation(line: 177, column: 41, scope: !641, atomGroup: 90, atomRank: 1)
!646 = !DILocation(line: 178, column: 25, scope: !641)
!647 = !DILocation(line: 178, column: 47, scope: !648, atomGroup: 91, atomRank: 2)
!648 = distinct !DILexicalBlock(scope: !635, file: !95, line: 178, column: 36)
!649 = !DILocation(line: 178, column: 47, scope: !648, atomGroup: 91, atomRank: 1)
!650 = !DILocation(line: 180, column: 25, scope: !651)
!651 = distinct !DILexicalBlock(scope: !648, file: !95, line: 178, column: 53)
!652 = !DILocation(line: 184, column: 41, scope: !631)
!653 = !DILocation(line: 184, column: 38, scope: !631)
!654 = !DILocation(line: 184, column: 61, scope: !631)
!655 = !DILocation(line: 184, column: 58, scope: !631)
!656 = !DILocation(line: 184, column: 76, scope: !631)
!657 = !DILocation(line: 184, column: 56, scope: !631)
!658 = !DILocation(line: 184, column: 81, scope: !631, atomGroup: 94, atomRank: 2)
!659 = !DILocation(line: 184, column: 24, scope: !631)
!660 = !DILocation(line: 184, column: 35, scope: !631, atomGroup: 94, atomRank: 1)
!661 = !DILocation(line: 185, column: 38, scope: !631)
!662 = !DILocation(line: 185, column: 58, scope: !631)
!663 = !DILocation(line: 185, column: 76, scope: !631)
!664 = !DILocation(line: 185, column: 56, scope: !631)
!665 = !DILocation(line: 185, column: 81, scope: !631, atomGroup: 95, atomRank: 2)
!666 = !DILocation(line: 185, column: 21, scope: !631)
!667 = !DILocation(line: 185, column: 35, scope: !631, atomGroup: 95, atomRank: 1)
!668 = !DILocation(line: 186, column: 38, scope: !631)
!669 = !DILocation(line: 186, column: 58, scope: !631)
!670 = !DILocation(line: 186, column: 76, scope: !631)
!671 = !DILocation(line: 186, column: 56, scope: !631)
!672 = !DILocation(line: 187, column: 17, scope: !631)
!673 = !DILocation(line: 187, column: 33, scope: !674)
!674 = distinct !DILexicalBlock(scope: !546, file: !95, line: 187, column: 28)
!675 = !DILocation(line: 187, column: 39, scope: !674)
!676 = !DILocation(line: 187, column: 39, scope: !674, atomGroup: 97, atomRank: 2)
!677 = !DILocation(line: 187, column: 39, scope: !674, atomGroup: 97, atomRank: 1)
!678 = !DILocation(line: 188, column: 40, scope: !679)
!679 = distinct !DILexicalBlock(scope: !674, file: !95, line: 187, column: 47)
!680 = !DILocation(line: 188, column: 37, scope: !679)
!681 = !DILocation(line: 188, column: 55, scope: !679, atomGroup: 98, atomRank: 2)
!682 = !DILocation(line: 188, column: 24, scope: !679)
!683 = !DILocation(line: 188, column: 35, scope: !679, atomGroup: 98, atomRank: 1)
!684 = !DILocation(line: 189, column: 37, scope: !679)
!685 = !DILocation(line: 189, column: 55, scope: !679, atomGroup: 99, atomRank: 2)
!686 = !DILocation(line: 189, column: 21, scope: !679)
!687 = !DILocation(line: 189, column: 35, scope: !679, atomGroup: 99, atomRank: 1)
!688 = !DILocation(line: 190, column: 37, scope: !679)
!689 = !DILocation(line: 191, column: 17, scope: !679)
!690 = !DILocation(line: 0, scope: !546)
!691 = !DILocation(line: 193, column: 26, scope: !692)
!692 = distinct !DILexicalBlock(scope: !399, file: !95, line: 193, column: 17)
!693 = !DILocation(line: 193, column: 19, scope: !692, atomGroup: 101, atomRank: 2)
!694 = !DILocation(line: 193, column: 36, scope: !692, atomGroup: 101, atomRank: 1)
!695 = !DILocation(line: 193, column: 51, scope: !692)
!696 = !DILocation(line: 193, column: 46, scope: !692, atomGroup: 102, atomRank: 2)
!697 = !DILocation(line: 193, column: 36, scope: !692, atomGroup: 102, atomRank: 1)
!698 = !DILocation(line: 194, column: 27, scope: !699)
!699 = distinct !DILexicalBlock(scope: !692, file: !95, line: 193, column: 59)
!700 = !DILocation(line: 194, column: 31, scope: !699, atomGroup: 103, atomRank: 2)
!701 = !DILocation(line: 195, column: 35, scope: !702, atomGroup: 104, atomRank: 2)
!702 = distinct !DILexicalBlock(scope: !699, file: !95, line: 195, column: 21)
!703 = !DILocation(line: 195, column: 35, scope: !702, atomGroup: 104, atomRank: 1)
!704 = !DILocation(line: 197, column: 17, scope: !705)
!705 = distinct !DILexicalBlock(scope: !702, file: !95, line: 195, column: 43)
!706 = !DILocation(line: 0, scope: !692)
!707 = !DILocation(line: 201, column: 22, scope: !708)
!708 = distinct !DILexicalBlock(scope: !399, file: !95, line: 201, column: 17)
!709 = !DILocation(line: 201, column: 35, scope: !708, atomGroup: 107, atomRank: 2)
!710 = !DILocation(line: 201, column: 40, scope: !708, atomGroup: 107, atomRank: 1)
!711 = !DILocation(line: 201, column: 55, scope: !708)
!712 = !DILocation(line: 201, column: 50, scope: !708, atomGroup: 108, atomRank: 2)
!713 = !DILocation(line: 201, column: 40, scope: !708, atomGroup: 108, atomRank: 1)
!714 = !DILocation(line: 202, column: 44, scope: !715)
!715 = distinct !DILexicalBlock(scope: !708, file: !95, line: 201, column: 64)
!716 = !DILocation(line: 202, column: 54, scope: !715)
!717 = !DILocation(line: 202, column: 59, scope: !715)
!718 = !DILocation(line: 202, column: 48, scope: !715)
!719 = !DILocation(line: 202, column: 74, scope: !715)
!720 = !DILocation(line: 202, column: 38, scope: !715, atomGroup: 109, atomRank: 2)
!721 = !DILocation(line: 203, column: 26, scope: !722, atomGroup: 110, atomRank: 2)
!722 = distinct !DILexicalBlock(scope: !715, file: !95, line: 203, column: 21)
!723 = !DILocation(line: 203, column: 26, scope: !722, atomGroup: 110, atomRank: 1)
!724 = !DILocation(line: 205, column: 17, scope: !725)
!725 = distinct !DILexicalBlock(scope: !722, file: !95, line: 203, column: 36)
!726 = !DILocation(line: 207, column: 29, scope: !399)
!727 = !DILocation(line: 207, column: 39, scope: !399)
!728 = !DILocation(line: 207, column: 16, scope: !399)
!729 = !DILocation(line: 207, column: 22, scope: !399)
!730 = !DILocation(line: 207, column: 24, scope: !399, atomGroup: 112, atomRank: 1)
!731 = !DILocation(line: 208, column: 24, scope: !399)
!732 = !DILocation(line: 208, column: 13, scope: !399)
!733 = !DILocation(line: 209, column: 20, scope: !409)
!734 = !DILocation(line: 209, column: 26, scope: !409)
!735 = !DILocation(line: 209, column: 26, scope: !409, atomGroup: 113, atomRank: 2)
!736 = !DILocation(line: 209, column: 26, scope: !409, atomGroup: 113, atomRank: 1)
!737 = !DILocation(line: 241, column: 20, scope: !399)
!738 = !DILocation(line: 210, column: 36, scope: !408)
!739 = !DILocation(line: 210, column: 36, scope: !408, atomGroup: 114, atomRank: 4)
!740 = !DILocation(line: 210, column: 28, scope: !408, atomGroup: 114, atomRank: 3)
!741 = !DILocation(line: 210, column: 28, scope: !408, atomGroup: 114, atomRank: 2)
!742 = !DILocation(line: 0, scope: !408)
!743 = !DILocation(line: 212, column: 21, scope: !744)
!744 = distinct !DILexicalBlock(scope: !408, file: !95, line: 212, column: 21)
!745 = !DILocation(line: 212, column: 33, scope: !744)
!746 = !DILocation(line: 212, column: 30, scope: !744)
!747 = !DILocation(line: 212, column: 27, scope: !744, atomGroup: 115, atomRank: 2)
!748 = !DILocation(line: 212, column: 27, scope: !744, atomGroup: 115, atomRank: 1)
!749 = !DILocation(line: 215, column: 27, scope: !750)
!750 = distinct !DILexicalBlock(scope: !408, file: !95, line: 215, column: 21)
!751 = !DILocation(line: 215, column: 33, scope: !750)
!752 = !DILocation(line: 215, column: 33, scope: !750, atomGroup: 117, atomRank: 2)
!753 = !DILocation(line: 215, column: 41, scope: !750, atomGroup: 117, atomRank: 1)
!754 = !DILocation(line: 215, column: 44, scope: !750)
!755 = !DILocation(line: 215, column: 59, scope: !750, atomGroup: 118, atomRank: 2)
!756 = !DILocation(line: 215, column: 41, scope: !750, atomGroup: 118, atomRank: 1)
!757 = !DILocation(line: 216, column: 34, scope: !758)
!758 = distinct !DILexicalBlock(scope: !750, file: !95, line: 215, column: 69)
!759 = !DILocation(line: 216, column: 34, scope: !758, atomGroup: 119, atomRank: 2)
!760 = !DILocation(line: 216, column: 24, scope: !758)
!761 = !DILocation(line: 216, column: 32, scope: !758, atomGroup: 119, atomRank: 1)
!762 = !DILocation(line: 217, column: 34, scope: !758)
!763 = !DILocation(line: 217, column: 34, scope: !758, atomGroup: 120, atomRank: 2)
!764 = !DILocation(line: 217, column: 30, scope: !758)
!765 = !DILocation(line: 217, column: 32, scope: !758, atomGroup: 120, atomRank: 1)
!766 = !DILocation(line: 218, column: 34, scope: !758, atomGroup: 121, atomRank: 2)
!767 = !DILocation(line: 218, column: 21, scope: !758)
!768 = !DILocation(line: 218, column: 32, scope: !758, atomGroup: 121, atomRank: 1)
!769 = !DILocation(line: 219, column: 34, scope: !758, atomGroup: 122, atomRank: 2)
!770 = !DILocation(line: 219, column: 30, scope: !758)
!771 = !DILocation(line: 219, column: 32, scope: !758, atomGroup: 122, atomRank: 1)
!772 = !DILocation(line: 220, column: 34, scope: !758, atomGroup: 123, atomRank: 2)
!773 = !DILocation(line: 220, column: 21, scope: !758)
!774 = !DILocation(line: 220, column: 32, scope: !758, atomGroup: 123, atomRank: 1)
!775 = !DILocation(line: 221, column: 34, scope: !758)
!776 = !DILocation(line: 221, column: 34, scope: !758, atomGroup: 124, atomRank: 2)
!777 = !DILocation(line: 221, column: 30, scope: !758)
!778 = !DILocation(line: 221, column: 32, scope: !758, atomGroup: 124, atomRank: 1)
!779 = !DILocation(line: 224, column: 17, scope: !758)
!780 = !DILocation(line: 225, column: 34, scope: !781)
!781 = distinct !DILexicalBlock(scope: !750, file: !95, line: 224, column: 24)
!782 = !DILocation(line: 225, column: 34, scope: !781, atomGroup: 127, atomRank: 2)
!783 = !DILocation(line: 225, column: 24, scope: !781)
!784 = !DILocation(line: 225, column: 32, scope: !781, atomGroup: 127, atomRank: 1)
!785 = !DILocation(line: 226, column: 34, scope: !781)
!786 = !DILocation(line: 226, column: 34, scope: !781, atomGroup: 128, atomRank: 2)
!787 = !DILocation(line: 226, column: 30, scope: !781)
!788 = !DILocation(line: 226, column: 32, scope: !781, atomGroup: 128, atomRank: 1)
!789 = !DILocation(line: 227, column: 34, scope: !781)
!790 = !DILocation(line: 227, column: 34, scope: !781, atomGroup: 129, atomRank: 2)
!791 = !DILocation(line: 227, column: 21, scope: !781)
!792 = !DILocation(line: 227, column: 32, scope: !781, atomGroup: 129, atomRank: 1)
!793 = !DILocation(line: 228, column: 34, scope: !781, atomGroup: 130, atomRank: 2)
!794 = !DILocation(line: 228, column: 30, scope: !781)
!795 = !DILocation(line: 228, column: 32, scope: !781, atomGroup: 130, atomRank: 1)
!796 = !DILocation(line: 229, column: 34, scope: !781, atomGroup: 131, atomRank: 2)
!797 = !DILocation(line: 229, column: 21, scope: !781)
!798 = !DILocation(line: 229, column: 32, scope: !781, atomGroup: 131, atomRank: 1)
!799 = !DILocation(line: 230, column: 34, scope: !781)
!800 = !DILocation(line: 230, column: 34, scope: !781, atomGroup: 132, atomRank: 2)
!801 = !DILocation(line: 230, column: 30, scope: !781)
!802 = !DILocation(line: 230, column: 32, scope: !781, atomGroup: 132, atomRank: 1)
!803 = !DILocation(line: 0, scope: !750)
!804 = !DILocation(line: 234, column: 29, scope: !805)
!805 = distinct !DILexicalBlock(scope: !408, file: !95, line: 234, column: 21)
!806 = !DILocation(line: 234, column: 21, scope: !805)
!807 = !DILocation(line: 234, column: 40, scope: !805)
!808 = !DILocation(line: 234, column: 35, scope: !805)
!809 = !DILocation(line: 234, column: 33, scope: !805)
!810 = !DILocation(line: 234, column: 50, scope: !805, atomGroup: 135, atomRank: 2)
!811 = !DILocation(line: 234, column: 50, scope: !805, atomGroup: 135, atomRank: 1)
!812 = !DILocation(line: 235, column: 30, scope: !813, atomGroup: 136, atomRank: 2)
!813 = distinct !DILexicalBlock(scope: !805, file: !95, line: 234, column: 56)
!814 = !DILocation(line: 235, column: 30, scope: !813, atomGroup: 136, atomRank: 1)
!815 = !DILocation(line: 236, column: 29, scope: !816)
!816 = distinct !DILexicalBlock(scope: !813, file: !95, line: 236, column: 25)
!817 = !DILocation(line: 236, column: 25, scope: !816)
!818 = !DILocation(line: 236, column: 49, scope: !816)
!819 = !DILocation(line: 236, column: 46, scope: !816)
!820 = !DILocation(line: 236, column: 43, scope: !816, atomGroup: 137, atomRank: 2)
!821 = !DILocation(line: 236, column: 43, scope: !816, atomGroup: 137, atomRank: 1)
!822 = !DILocation(line: 0, scope: !816)
!823 = !DILocation(line: 241, column: 20, scope: !399, atomGroup: 139, atomRank: 2)
!824 = !DILocation(line: 241, column: 20, scope: !399, atomGroup: 139, atomRank: 1)
!825 = !DILocation(line: 242, column: 20, scope: !826)
!826 = distinct !DILexicalBlock(scope: !399, file: !95, line: 242, column: 17)
!827 = !DILocation(line: 242, column: 25, scope: !826, atomGroup: 140, atomRank: 2)
!828 = !DILocation(line: 242, column: 25, scope: !826, atomGroup: 140, atomRank: 1)
!829 = !DILocation(line: 243, column: 26, scope: !830)
!830 = distinct !DILexicalBlock(scope: !826, file: !95, line: 242, column: 36)
!831 = !DILocation(line: 243, column: 26, scope: !830, atomGroup: 141, atomRank: 2)
!832 = !DILocation(line: 243, column: 26, scope: !830, atomGroup: 141, atomRank: 1)
!833 = !DILocation(line: 244, column: 13, scope: !830)
!834 = !DILocation(line: 246, column: 22, scope: !835)
!835 = distinct !DILexicalBlock(scope: !396, file: !95, line: 246, column: 13)
!836 = !DILocation(line: 246, column: 24, scope: !835, atomGroup: 142, atomRank: 2)
!837 = !DILocation(line: 246, column: 34, scope: !835, atomGroup: 142, atomRank: 1)
!838 = !DILocation(line: 246, column: 40, scope: !835)
!839 = !DILocation(line: 246, column: 49, scope: !835, atomGroup: 143, atomRank: 2)
!840 = !DILocation(line: 246, column: 34, scope: !835, atomGroup: 143, atomRank: 1)
!841 = !DILocation(line: 247, column: 22, scope: !842)
!842 = distinct !DILexicalBlock(scope: !835, file: !95, line: 246, column: 60)
!843 = !DILocation(line: 247, column: 22, scope: !842, atomGroup: 144, atomRank: 2)
!844 = !DILocation(line: 248, column: 9, scope: !842)
!845 = !DILocation(line: 249, column: 13, scope: !846)
!846 = distinct !DILexicalBlock(scope: !835, file: !95, line: 248, column: 16)
!847 = !DILocation(line: 250, column: 13, scope: !846)
!848 = !DILocation(line: 251, column: 40, scope: !846)
!849 = !DILocation(line: 251, column: 13, scope: !846)
!850 = !DILocation(line: 252, column: 20, scope: !851)
!851 = distinct !DILexicalBlock(scope: !846, file: !95, line: 252, column: 17)
!852 = !DILocation(line: 252, column: 26, scope: !851)
!853 = !DILocation(line: 252, column: 26, scope: !851, atomGroup: 145, atomRank: 2)
!854 = !DILocation(line: 0, scope: !851)
!855 = !DILocation(line: 252, column: 26, scope: !851, atomGroup: 145, atomRank: 1)
!856 = !DILocation(line: 253, column: 47, scope: !857)
!857 = distinct !DILexicalBlock(scope: !851, file: !95, line: 252, column: 36)
!858 = !DILocation(line: 253, column: 17, scope: !857)
!859 = !DILocation(line: 254, column: 13, scope: !857)
!860 = !DILocation(line: 255, column: 17, scope: !861)
!861 = distinct !DILexicalBlock(scope: !851, file: !95, line: 254, column: 20)
!862 = !DILocation(line: 257, column: 13, scope: !846)
!863 = !DILocation(line: 258, column: 22, scope: !846)
!864 = !DILocation(line: 258, column: 22, scope: !846, atomGroup: 146, atomRank: 2)
!865 = !DILocation(line: 0, scope: !835)
!866 = !DILocation(line: 260, column: 23, scope: !867)
!867 = distinct !DILexicalBlock(scope: !396, file: !95, line: 260, column: 13)
!868 = !DILocation(line: 260, column: 23, scope: !867, atomGroup: 147, atomRank: 2)
!869 = !DILocation(line: 260, column: 34, scope: !867, atomGroup: 147, atomRank: 1)
!870 = !DILocation(line: 260, column: 41, scope: !867)
!871 = !DILocation(line: 260, column: 47, scope: !867)
!872 = !DILocation(line: 260, column: 47, scope: !867, atomGroup: 148, atomRank: 2)
!873 = !DILocation(line: 260, column: 34, scope: !867, atomGroup: 148, atomRank: 1)
!874 = !DILocation(line: 261, column: 22, scope: !875, atomGroup: 149, atomRank: 1)
!875 = distinct !DILexicalBlock(scope: !867, file: !95, line: 260, column: 58)
!876 = !DILocalVariable(name: "head", arg: 1, scope: !877, file: !95, line: 411, type: !880)
!877 = distinct !DISubprogram(name: "EftQuad_ListRemove", scope: !95, file: !95, line: 411, type: !878, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !882, keyInstructions: true)
!878 = !DISubroutineType(types: !879)
!879 = !{null, !880, !880, !881}
!880 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !322, size: 64)
!881 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !323, size: 64)
!882 = !{!876, !883, !884, !885, !886, !887}
!883 = !DILocalVariable(name: "tail", arg: 2, scope: !877, file: !95, line: 411, type: !880)
!884 = !DILocalVariable(name: "p", arg: 3, scope: !877, file: !95, line: 411, type: !881)
!885 = !DILocalVariable(name: "prev", scope: !877, file: !95, line: 412, type: !322)
!886 = !DILocalVariable(name: "a", scope: !877, file: !95, line: 413, type: !322)
!887 = !DILocalVariable(name: "b", scope: !877, file: !95, line: 414, type: !322)
!888 = !DILocation(line: 0, scope: !877, inlinedAt: !889)
!889 = distinct !DILocation(line: 262, column: 13, scope: !875)
!890 = !DILocation(line: 416, column: 9, scope: !877, inlinedAt: !889, atomGroup: 1, atomRank: 2)
!891 = !DILocation(line: 417, column: 11, scope: !892, inlinedAt: !889, atomGroup: 2, atomRank: 2)
!892 = distinct !DILexicalBlock(scope: !877, file: !95, line: 417, column: 9)
!893 = !DILocation(line: 417, column: 11, scope: !892, inlinedAt: !889, atomGroup: 2, atomRank: 1)
!894 = !DILocation(line: 262, column: 52, scope: !875)
!895 = !DILocation(line: 420, column: 15, scope: !877, inlinedAt: !889)
!896 = !DILocation(line: 420, column: 15, scope: !877, inlinedAt: !889, atomGroup: 4, atomRank: 2)
!897 = !DILocation(line: 421, column: 14, scope: !898, inlinedAt: !889, atomGroup: 5, atomRank: 2)
!898 = distinct !DILexicalBlock(scope: !877, file: !95, line: 421, column: 9)
!899 = !DILocation(line: 0, scope: !898, inlinedAt: !889)
!900 = !DILocation(line: 421, column: 14, scope: !898, inlinedAt: !889, atomGroup: 5, atomRank: 1)
!901 = !DILocation(line: 422, column: 13, scope: !902, inlinedAt: !889, atomGroup: 6, atomRank: 2)
!902 = distinct !DILexicalBlock(scope: !898, file: !95, line: 421, column: 20)
!903 = !DILocation(line: 423, column: 15, scope: !904, inlinedAt: !889, atomGroup: 7, atomRank: 2)
!904 = distinct !DILexicalBlock(scope: !902, file: !95, line: 423, column: 13)
!905 = !DILocation(line: 423, column: 15, scope: !904, inlinedAt: !889, atomGroup: 7, atomRank: 1)
!906 = !DILocation(line: 424, column: 19, scope: !907, inlinedAt: !889, atomGroup: 8, atomRank: 1)
!907 = distinct !DILexicalBlock(scope: !904, file: !95, line: 423, column: 21)
!908 = !DILocation(line: 425, column: 19, scope: !907, inlinedAt: !889, atomGroup: 9, atomRank: 1)
!909 = !DILocation(line: 426, column: 9, scope: !907, inlinedAt: !889)
!910 = !DILocation(line: 427, column: 19, scope: !911, inlinedAt: !889, atomGroup: 10, atomRank: 1)
!911 = distinct !DILexicalBlock(scope: !904, file: !95, line: 426, column: 16)
!912 = !DILocation(line: 428, column: 16, scope: !911, inlinedAt: !889)
!913 = !DILocation(line: 428, column: 21, scope: !911, inlinedAt: !889, atomGroup: 11, atomRank: 1)
!914 = !DILocation(line: 432, column: 15, scope: !915, inlinedAt: !889, atomGroup: 13, atomRank: 2)
!915 = distinct !DILexicalBlock(scope: !916, file: !95, line: 432, column: 13)
!916 = distinct !DILexicalBlock(scope: !898, file: !95, line: 430, column: 12)
!917 = !DILocation(line: 432, column: 15, scope: !915, inlinedAt: !889, atomGroup: 13, atomRank: 1)
!918 = !DILocation(line: 433, column: 19, scope: !919, inlinedAt: !889, atomGroup: 14, atomRank: 1)
!919 = distinct !DILexicalBlock(scope: !915, file: !95, line: 432, column: 21)
!920 = !DILocation(line: 434, column: 19, scope: !919, inlinedAt: !889)
!921 = !DILocation(line: 434, column: 24, scope: !919, inlinedAt: !889, atomGroup: 15, atomRank: 1)
!922 = !DILocation(line: 435, column: 9, scope: !919, inlinedAt: !889)
!923 = !DILocation(line: 438, column: 16, scope: !924, inlinedAt: !889)
!924 = distinct !DILexicalBlock(scope: !915, file: !95, line: 435, column: 16)
!925 = !DILocation(line: 438, column: 21, scope: !924, inlinedAt: !889, atomGroup: 18, atomRank: 1)
!926 = !DILocation(line: 439, column: 16, scope: !924, inlinedAt: !889)
!927 = !DILocation(line: 439, column: 21, scope: !924, inlinedAt: !889, atomGroup: 19, atomRank: 1)
!928 = !DILocation(line: 84, column: 38, scope: !397)
!929 = !DILocation(line: 84, column: 38, scope: !397, atomGroup: 150, atomRank: 2)
!930 = !DILocation(line: 84, column: 25, scope: !397, atomGroup: 11, atomRank: 1)
!931 = !DILocation(line: 84, column: 5, scope: !94, atomGroup: 12, atomRank: 1)
!932 = distinct !{!932, !933, !934}
!933 = !DILocation(line: 84, column: 5, scope: !94)
!934 = !DILocation(line: 264, column: 5, scope: !94)
!935 = !DILocation(line: 265, column: 1, scope: !94)
!936 = !DILocation(line: 265, column: 1, scope: !94, atomGroup: 152, atomRank: 1)
!937 = !DISubprogram(name: "memset", scope: !95, file: !95, line: 16, type: !938, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!938 = !DISubroutineType(types: !939)
!939 = !{!940, !940, !6, !3}
!940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!941 = !DISubprogram(name: "EftMath_WrapAngle", scope: !95, file: !95, line: 19, type: !942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!942 = !DISubroutineType(types: !943)
!943 = !{!19, !19}
!944 = !DISubprogram(name: "Mathf_Asin", scope: !95, file: !95, line: 18, type: !942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!945 = !DISubprogram(name: "Port_atan2f", scope: !95, file: !95, line: 17, type: !946, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!946 = !DISubroutineType(types: !947)
!947 = !{!20, !19, !19}
!948 = !DISubprogram(name: "Vec3_Add", scope: !95, file: !95, line: 25, type: !949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!949 = !DISubroutineType(types: !950)
!950 = !{null, !951, !951, !951}
!951 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!952 = !DISubprogram(name: "Vec3_Scale", scope: !95, file: !95, line: 27, type: !953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = !DISubroutineType(types: !954)
!954 = !{null, !951, !951, !19}
!955 = !DISubprogram(name: "Vec4_Clamp", scope: !95, file: !95, line: 44, type: !956, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!956 = !DISubroutineType(types: !957)
!957 = !{null, !951, !951, !19, !19}
!958 = !DISubprogram(name: "Vu0Cur_Push", scope: !95, file: !95, line: 31, type: !959, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!959 = !DISubroutineType(types: !960)
!960 = !{null}
!961 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !95, file: !95, line: 30, type: !959, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!962 = !DISubprogram(name: "Vu0Cur_ScaleDiagUniform", scope: !95, file: !95, line: 37, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = !DISubroutineType(types: !964)
!964 = !{null, !19}
!965 = distinct !DISubprogram(name: "EftQuad_BuildCorners", scope: !95, file: !95, line: 270, type: !966, scopeLine: 270, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !968, keyInstructions: true)
!966 = !DISubroutineType(types: !967)
!967 = !{null, !881, !98, !11, !19, !19}
!968 = !{!969, !970, !971, !972, !973, !974, !975, !976, !977}
!969 = !DILocalVariable(name: "q", arg: 1, scope: !965, file: !95, line: 270, type: !881)
!970 = !DILocalVariable(name: "w", arg: 2, scope: !965, file: !95, line: 270, type: !98)
!971 = !DILocalVariable(name: "pos", arg: 3, scope: !965, file: !95, line: 270, type: !11)
!972 = !DILocalVariable(name: "pitch", arg: 4, scope: !965, file: !95, line: 270, type: !19)
!973 = !DILocalVariable(name: "yaw", arg: 5, scope: !965, file: !95, line: 270, type: !19)
!974 = !DILocalVariable(name: "p", scope: !965, file: !95, line: 271, type: !11)
!975 = !DILocalVariable(name: "def", scope: !965, file: !95, line: 272, type: !103)
!976 = !DILocalVariable(name: "h", scope: !965, file: !95, line: 273, type: !19)
!977 = !DILocalVariable(name: "i", scope: !965, file: !95, line: 274, type: !6)
!978 = distinct !DIAssignID()
!979 = !DILocation(line: 0, scope: !965)
!980 = !DILocation(line: 271, column: 5, scope: !965)
!981 = !DILocation(line: 272, column: 42, scope: !965, atomGroup: 1, atomRank: 2)
!982 = !DILocation(line: 276, column: 5, scope: !965)
!983 = !DILocation(line: 277, column: 23, scope: !965)
!984 = !DILocation(line: 277, column: 27, scope: !965)
!985 = !DILocation(line: 277, column: 5, scope: !965)
!986 = !DILocation(line: 278, column: 27, scope: !965)
!987 = !DILocation(line: 278, column: 5, scope: !965)
!988 = !DILocation(line: 279, column: 27, scope: !965)
!989 = !DILocation(line: 279, column: 5, scope: !965)
!990 = !DILocation(line: 280, column: 32, scope: !965)
!991 = !DILocation(line: 280, column: 5, scope: !965)
!992 = !DILocation(line: 281, column: 5, scope: !965)
!993 = !DILocation(line: 282, column: 5, scope: !965)
!994 = !DILocation(line: 283, column: 5, scope: !965)
!995 = !DILocation(line: 284, column: 5, scope: !965)
!996 = !DILocation(line: 285, column: 16, scope: !997)
!997 = distinct !DILexicalBlock(scope: !965, file: !95, line: 285, column: 9)
!998 = !DILocation(line: 285, column: 22, scope: !997)
!999 = !DILocation(line: 285, column: 22, scope: !997, atomGroup: 2, atomRank: 2)
!1000 = !DILocation(line: 0, scope: !997)
!1001 = !DILocation(line: 285, column: 9, scope: !997, atomGroup: 2, atomRank: 1)
!1002 = !DILocation(line: 290, column: 18, scope: !965)
!1003 = !DILocation(line: 290, column: 29, scope: !965)
!1004 = !DILocation(line: 290, column: 5, scope: !965)
!1005 = !DILocation(line: 291, column: 15, scope: !965)
!1006 = !DILocation(line: 291, column: 5, scope: !965)
!1007 = !DILocation(line: 292, column: 15, scope: !965)
!1008 = !DILocation(line: 292, column: 5, scope: !965)
!1009 = !DILocation(line: 293, column: 15, scope: !965)
!1010 = !DILocation(line: 293, column: 5, scope: !965)
!1011 = !DILocation(line: 295, column: 9, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1013, file: !95, line: 294, column: 29)
!1013 = distinct !DILexicalBlock(scope: !965, file: !95, line: 294, column: 5)
!1014 = !DILocation(line: 295, column: 25, scope: !1012)
!1015 = !DILocation(line: 297, column: 1, scope: !965)
!1016 = !DILocation(line: 297, column: 1, scope: !965, atomGroup: 10, atomRank: 1)
!1017 = !DISubprogram(name: "Vu0Cur_Pop", scope: !95, file: !95, line: 32, type: !959, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1018 = !DILocation(line: 0, scope: !877)
!1019 = !DILocation(line: 416, column: 9, scope: !877, atomGroup: 1, atomRank: 2)
!1020 = !DILocation(line: 417, column: 11, scope: !892, atomGroup: 2, atomRank: 2)
!1021 = !DILocation(line: 417, column: 11, scope: !892, atomGroup: 2, atomRank: 1)
!1022 = !DILocation(line: 420, column: 15, scope: !877)
!1023 = !DILocation(line: 420, column: 15, scope: !877, atomGroup: 4, atomRank: 2)
!1024 = !DILocation(line: 421, column: 14, scope: !898, atomGroup: 5, atomRank: 2)
!1025 = !DILocation(line: 0, scope: !898)
!1026 = !DILocation(line: 421, column: 14, scope: !898, atomGroup: 5, atomRank: 1)
!1027 = !DILocation(line: 422, column: 13, scope: !902, atomGroup: 6, atomRank: 2)
!1028 = !DILocation(line: 423, column: 15, scope: !904, atomGroup: 7, atomRank: 2)
!1029 = !DILocation(line: 423, column: 15, scope: !904, atomGroup: 7, atomRank: 1)
!1030 = !DILocation(line: 424, column: 19, scope: !907, atomGroup: 8, atomRank: 1)
!1031 = !DILocation(line: 425, column: 19, scope: !907, atomGroup: 9, atomRank: 1)
!1032 = !DILocation(line: 426, column: 9, scope: !907)
!1033 = !DILocation(line: 427, column: 19, scope: !911, atomGroup: 10, atomRank: 1)
!1034 = !DILocation(line: 428, column: 16, scope: !911)
!1035 = !DILocation(line: 428, column: 21, scope: !911, atomGroup: 11, atomRank: 1)
!1036 = !DILocation(line: 432, column: 15, scope: !915, atomGroup: 13, atomRank: 2)
!1037 = !DILocation(line: 432, column: 15, scope: !915, atomGroup: 13, atomRank: 1)
!1038 = !DILocation(line: 433, column: 19, scope: !919, atomGroup: 14, atomRank: 1)
!1039 = !DILocation(line: 434, column: 19, scope: !919)
!1040 = !DILocation(line: 434, column: 24, scope: !919, atomGroup: 15, atomRank: 1)
!1041 = !DILocation(line: 435, column: 9, scope: !919)
!1042 = !DILocation(line: 438, column: 16, scope: !924)
!1043 = !DILocation(line: 438, column: 21, scope: !924, atomGroup: 18, atomRank: 1)
!1044 = !DILocation(line: 439, column: 16, scope: !924)
!1045 = !DILocation(line: 439, column: 21, scope: !924, atomGroup: 19, atomRank: 1)
!1046 = !DILocation(line: 442, column: 1, scope: !877, atomGroup: 20, atomRank: 1)
!1047 = !DISubprogram(name: "Vu0Cur_RotateZ", scope: !95, file: !95, line: 34, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1048 = !DISubprogram(name: "Vu0Cur_RotateX", scope: !95, file: !95, line: 35, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1049 = !DISubprogram(name: "Vu0Cur_RotateY", scope: !95, file: !95, line: 36, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1050 = !DISubprogram(name: "Vu0Cur_Translate", scope: !95, file: !95, line: 33, type: !1051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{null, !951}
!1053 = !DISubprogram(name: "Vec4_Set", scope: !95, file: !95, line: 20, type: !1054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{null, !951, !19, !19, !19, !19}
!1056 = !DISubprogram(name: "Vu0Cur_MulVec4", scope: !95, file: !95, line: 38, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{null, !951, !951}
!1059 = distinct !DISubprogram(name: "EftQuad_DrawAllFacing", scope: !95, file: !95, line: 301, type: !1060, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1062, keyInstructions: true)
!1060 = !DISubroutineType(types: !1061)
!1061 = !{null, !98, !6}
!1062 = !{!1063, !1064, !1065, !1066, !1067, !1068, !1069, !1072, !1073, !1074}
!1063 = !DILocalVariable(name: "w", arg: 1, scope: !1059, file: !95, line: 301, type: !98)
!1064 = !DILocalVariable(name: "layer", arg: 2, scope: !1059, file: !95, line: 301, type: !6)
!1065 = !DILocalVariable(name: "c", scope: !1059, file: !95, line: 302, type: !338)
!1066 = !DILocalVariable(name: "d", scope: !1059, file: !95, line: 303, type: !11)
!1067 = !DILocalVariable(name: "uv0", scope: !1059, file: !95, line: 304, type: !11)
!1068 = !DILocalVariable(name: "uv1", scope: !1059, file: !95, line: 305, type: !11)
!1069 = !DILocalVariable(name: "tbl", scope: !1059, file: !95, line: 306, type: !1070)
!1070 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !1071)
!1071 = !{!27, !27}
!1072 = !DILocalVariable(name: "q", scope: !1059, file: !95, line: 307, type: !322)
!1073 = !DILocalVariable(name: "i", scope: !1059, file: !95, line: 308, type: !6)
!1074 = !DILocalVariable(name: "j", scope: !1059, file: !95, line: 309, type: !6)
!1075 = distinct !DIAssignID()
!1076 = !DILocation(line: 0, scope: !1059)
!1077 = distinct !DIAssignID()
!1078 = distinct !DIAssignID()
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 302, column: 5, scope: !1059)
!1081 = !DILocation(line: 303, column: 5, scope: !1059)
!1082 = !DILocation(line: 304, column: 5, scope: !1059)
!1083 = !DILocation(line: 305, column: 5, scope: !1059)
!1084 = !DILocation(line: 311, column: 14, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !1059, file: !95, line: 311, column: 9)
!1086 = !DILocation(line: 311, column: 19, scope: !1085)
!1087 = !DILocation(line: 311, column: 25, scope: !1085)
!1088 = !DILocation(line: 311, column: 25, scope: !1085, atomGroup: 2, atomRank: 2)
!1089 = !DILocation(line: 0, scope: !1085)
!1090 = !DILocation(line: 311, column: 9, scope: !1085, atomGroup: 2, atomRank: 1)
!1091 = !DILocation(line: 312, column: 9, scope: !1092, atomGroup: 174, atomRank: 1)
!1092 = distinct !DILexicalBlock(scope: !1085, file: !95, line: 311, column: 34)
!1093 = !DILocation(line: 313, column: 20, scope: !1094)
!1094 = distinct !DILexicalBlock(scope: !1095, file: !95, line: 313, column: 17)
!1095 = distinct !DILexicalBlock(scope: !1096, file: !95, line: 312, column: 48)
!1096 = distinct !DILexicalBlock(scope: !1092, file: !95, line: 312, column: 9)
!1097 = !DILocation(line: 313, column: 26, scope: !1094)
!1098 = !DILocation(line: 313, column: 26, scope: !1094, atomGroup: 6, atomRank: 2)
!1099 = !DILocation(line: 313, column: 26, scope: !1094, atomGroup: 6, atomRank: 1)
!1100 = !DILocation(line: 314, column: 35, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !1094, file: !95, line: 313, column: 37)
!1102 = !DILocation(line: 314, column: 41, scope: !1101)
!1103 = !DILocation(line: 314, column: 53, scope: !1101)
!1104 = !DILocation(line: 314, column: 56, scope: !1101)
!1105 = !DILocation(line: 314, column: 65, scope: !1101)
!1106 = !DILocation(line: 314, column: 77, scope: !1101)
!1107 = !DILocation(line: 314, column: 17, scope: !1101)
!1108 = !DILocation(line: 315, column: 32, scope: !1101)
!1109 = !DILocation(line: 315, column: 41, scope: !1101)
!1110 = !DILocation(line: 315, column: 53, scope: !1101)
!1111 = !DILocation(line: 315, column: 56, scope: !1101)
!1112 = !DILocation(line: 315, column: 65, scope: !1101)
!1113 = !DILocation(line: 315, column: 77, scope: !1101)
!1114 = !DILocation(line: 315, column: 17, scope: !1101)
!1115 = !DILocation(line: 316, column: 39, scope: !1101)
!1116 = !DILocation(line: 316, column: 36, scope: !1101)
!1117 = !DILocation(line: 316, column: 60, scope: !1101)
!1118 = !DILocation(line: 316, column: 77, scope: !1101)
!1119 = !DILocation(line: 316, column: 74, scope: !1101)
!1120 = !DILocation(line: 316, column: 89, scope: !1101)
!1121 = !DILocation(line: 316, column: 105, scope: !1101)
!1122 = !DILocation(line: 316, column: 114, scope: !1101)
!1123 = !DILocation(line: 316, column: 111, scope: !1101)
!1124 = !DILocation(line: 316, column: 17, scope: !1101)
!1125 = !DILocation(line: 317, column: 13, scope: !1101)
!1126 = !DILocation(line: 312, column: 42, scope: !1096)
!1127 = !DILocation(line: 312, column: 42, scope: !1096, atomGroup: 7, atomRank: 2)
!1128 = !DILocation(line: 312, column: 29, scope: !1096, atomGroup: 4, atomRank: 1)
!1129 = !DILocation(line: 312, column: 9, scope: !1092, atomGroup: 5, atomRank: 1)
!1130 = distinct !{!1130, !1131, !1132}
!1131 = !DILocation(line: 312, column: 9, scope: !1092)
!1132 = !DILocation(line: 318, column: 9, scope: !1092)
!1133 = !DILocation(line: 320, column: 9, scope: !1134, atomGroup: 172, atomRank: 1)
!1134 = distinct !DILexicalBlock(scope: !1085, file: !95, line: 319, column: 12)
!1135 = !DILocation(line: 321, column: 20, scope: !1136)
!1136 = distinct !DILexicalBlock(scope: !1137, file: !95, line: 321, column: 17)
!1137 = distinct !DILexicalBlock(scope: !1138, file: !95, line: 320, column: 48)
!1138 = distinct !DILexicalBlock(scope: !1134, file: !95, line: 320, column: 9)
!1139 = !DILocation(line: 321, column: 26, scope: !1136)
!1140 = !DILocation(line: 321, column: 26, scope: !1136, atomGroup: 12, atomRank: 2)
!1141 = !DILocation(line: 321, column: 26, scope: !1136, atomGroup: 12, atomRank: 1)
!1142 = !DILocation(line: 325, column: 50, scope: !1143)
!1143 = distinct !DILexicalBlock(scope: !1144, file: !95, line: 324, column: 45)
!1144 = distinct !DILexicalBlock(scope: !1145, file: !95, line: 324, column: 21)
!1145 = distinct !DILexicalBlock(scope: !1146, file: !95, line: 322, column: 41)
!1146 = distinct !DILexicalBlock(scope: !1147, file: !95, line: 322, column: 17)
!1147 = distinct !DILexicalBlock(scope: !1136, file: !95, line: 321, column: 37)
!1148 = !DILocation(line: 322, column: 17, scope: !1147, atomGroup: 170, atomRank: 1)
!1149 = !DILocation(line: 323, column: 35, scope: !1145)
!1150 = !DILocation(line: 323, column: 34, scope: !1145)
!1151 = !DILocation(line: 323, column: 50, scope: !1145)
!1152 = !DILocation(line: 323, column: 49, scope: !1145)
!1153 = !DILocation(line: 323, column: 21, scope: !1145)
!1154 = !DILocation(line: 325, column: 25, scope: !1143)
!1155 = !DILocation(line: 327, column: 42, scope: !1145)
!1156 = !DILocation(line: 327, column: 36, scope: !1145)
!1157 = !DILocation(line: 327, column: 59, scope: !1145)
!1158 = !DILocation(line: 327, column: 88, scope: !1145)
!1159 = !DILocation(line: 327, column: 82, scope: !1145)
!1160 = !DILocation(line: 327, column: 105, scope: !1145)
!1161 = !DILocation(line: 327, column: 21, scope: !1145)
!1162 = !DILocation(line: 328, column: 42, scope: !1145)
!1163 = !DILocation(line: 328, column: 36, scope: !1145)
!1164 = !DILocation(line: 328, column: 59, scope: !1145)
!1165 = !DILocation(line: 328, column: 88, scope: !1145)
!1166 = !DILocation(line: 328, column: 82, scope: !1145)
!1167 = !DILocation(line: 328, column: 105, scope: !1145)
!1168 = !DILocation(line: 328, column: 21, scope: !1145)
!1169 = !DILocation(line: 329, column: 73, scope: !1145)
!1170 = !DILocation(line: 329, column: 70, scope: !1145)
!1171 = !DILocation(line: 329, column: 85, scope: !1145)
!1172 = !DILocation(line: 329, column: 101, scope: !1145)
!1173 = !DILocation(line: 329, column: 110, scope: !1145)
!1174 = !DILocation(line: 329, column: 107, scope: !1145)
!1175 = !DILocation(line: 329, column: 21, scope: !1145)
!1176 = !DILocation(line: 322, column: 37, scope: !1146, atomGroup: 21, atomRank: 2)
!1177 = !DILocation(line: 322, column: 31, scope: !1146, atomGroup: 14, atomRank: 1)
!1178 = !DILocation(line: 322, column: 17, scope: !1147, atomGroup: 15, atomRank: 1)
!1179 = distinct !{!1179, !1180, !1181}
!1180 = !DILocation(line: 322, column: 17, scope: !1147)
!1181 = !DILocation(line: 330, column: 17, scope: !1147)
!1182 = !DILocation(line: 320, column: 42, scope: !1138)
!1183 = !DILocation(line: 320, column: 42, scope: !1138, atomGroup: 23, atomRank: 2)
!1184 = !DILocation(line: 320, column: 29, scope: !1138, atomGroup: 10, atomRank: 1)
!1185 = !DILocation(line: 320, column: 9, scope: !1134, atomGroup: 11, atomRank: 1)
!1186 = distinct !{!1186, !1187, !1188}
!1187 = !DILocation(line: 320, column: 9, scope: !1134)
!1188 = !DILocation(line: 332, column: 9, scope: !1134)
!1189 = !DILocation(line: 334, column: 1, scope: !1059)
!1190 = !DILocation(line: 334, column: 1, scope: !1059, atomGroup: 25, atomRank: 1)
!1191 = distinct !DISubprogram(name: "EftQuad_DrawFacing", scope: !95, file: !95, line: 704, type: !1192, scopeLine: 705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1195, keyInstructions: true)
!1192 = !DISubroutineType(types: !1193)
!1193 = !{null, !951, !11, !11, !11, !6, !6, !6, !6, !1194}
!1194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 64)
!1195 = !{!1196, !1197, !1198, !1199, !1200, !1201, !1202, !1203, !1204, !1205, !1206, !1207}
!1196 = !DILocalVariable(name: "corner", arg: 1, scope: !1191, file: !95, line: 704, type: !951)
!1197 = !DILocalVariable(name: "uv0", arg: 2, scope: !1191, file: !95, line: 704, type: !11)
!1198 = !DILocalVariable(name: "uv1", arg: 3, scope: !1191, file: !95, line: 704, type: !11)
!1199 = !DILocalVariable(name: "color", arg: 4, scope: !1191, file: !95, line: 704, type: !11)
!1200 = !DILocalVariable(name: "layer", arg: 5, scope: !1191, file: !95, line: 704, type: !6)
!1201 = !DILocalVariable(name: "texIdx", arg: 6, scope: !1191, file: !95, line: 704, type: !6)
!1202 = !DILocalVariable(name: "arg6", arg: 7, scope: !1191, file: !95, line: 704, type: !6)
!1203 = !DILocalVariable(name: "flip", arg: 8, scope: !1191, file: !95, line: 705, type: !6)
!1204 = !DILocalVariable(name: "tex", arg: 9, scope: !1191, file: !95, line: 705, type: !1194)
!1205 = !DILocalVariable(name: "c", scope: !1191, file: !95, line: 706, type: !338)
!1206 = !DILocalVariable(name: "st", scope: !1191, file: !95, line: 707, type: !338)
!1207 = !DILocalVariable(name: "v", scope: !1191, file: !95, line: 708, type: !1208)
!1208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1209, size: 3456, elements: !1216)
!1209 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYClipVtx", file: !12, line: 372, baseType: !1210)
!1210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYClipVtx", file: !12, line: 370, size: 384, elements: !1211)
!1211 = !{!1212}
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1210, file: !12, line: 371, baseType: !1213, size: 384)
!1213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 384, elements: !1214)
!1214 = !{!1215}
!1215 = !DISubrange(count: 48)
!1216 = !{!1217}
!1217 = !DISubrange(count: 9)
!1218 = distinct !DIAssignID()
!1219 = !DILocation(line: 0, scope: !1191)
!1220 = distinct !DIAssignID()
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 706, column: 5, scope: !1191)
!1223 = !DILocation(line: 707, column: 5, scope: !1191)
!1224 = !DILocation(line: 708, column: 5, scope: !1191)
!1225 = !DILocation(line: 710, column: 26, scope: !1191)
!1226 = !DILocation(line: 710, column: 33, scope: !1191)
!1227 = !DILocation(line: 710, column: 5, scope: !1191)
!1228 = !DILocation(line: 711, column: 15, scope: !1191)
!1229 = !DILocation(line: 711, column: 26, scope: !1191)
!1230 = !DILocation(line: 711, column: 33, scope: !1191)
!1231 = !DILocation(line: 711, column: 5, scope: !1191)
!1232 = !DILocation(line: 712, column: 15, scope: !1191)
!1233 = !DILocation(line: 712, column: 26, scope: !1191)
!1234 = !DILocation(line: 712, column: 33, scope: !1191)
!1235 = !DILocation(line: 712, column: 5, scope: !1191)
!1236 = !DILocation(line: 713, column: 15, scope: !1191)
!1237 = !DILocation(line: 713, column: 26, scope: !1191)
!1238 = !DILocation(line: 713, column: 33, scope: !1191)
!1239 = !DILocation(line: 713, column: 5, scope: !1191)
!1240 = !DILocation(line: 714, column: 5, scope: !1191)
!1241 = !DILocation(line: 715, column: 16, scope: !1191)
!1242 = !DILocation(line: 715, column: 23, scope: !1191)
!1243 = !DILocation(line: 715, column: 5, scope: !1191)
!1244 = !DILocation(line: 716, column: 16, scope: !1191)
!1245 = !DILocation(line: 716, column: 23, scope: !1191)
!1246 = !DILocation(line: 716, column: 5, scope: !1191)
!1247 = !DILocation(line: 717, column: 16, scope: !1191)
!1248 = !DILocation(line: 717, column: 23, scope: !1191)
!1249 = !DILocation(line: 717, column: 5, scope: !1191)
!1250 = !DILocation(line: 718, column: 5, scope: !1191)
!1251 = !DILocation(line: 719, column: 18, scope: !1191)
!1252 = !DILocation(line: 719, column: 5, scope: !1191)
!1253 = !DILocation(line: 720, column: 18, scope: !1191)
!1254 = !DILocation(line: 720, column: 5, scope: !1191)
!1255 = !DILocation(line: 721, column: 53, scope: !1191)
!1256 = !DILocation(line: 721, column: 68, scope: !1191)
!1257 = !DILocation(line: 721, column: 5, scope: !1191)
!1258 = !DILocation(line: 722, column: 5, scope: !1191)
!1259 = !DILocation(line: 723, column: 5, scope: !1191)
!1260 = !DILocation(line: 724, column: 5, scope: !1191)
!1261 = !DILocation(line: 725, column: 68, scope: !1191)
!1262 = !DILocation(line: 725, column: 5, scope: !1191)
!1263 = !DILocation(line: 726, column: 1, scope: !1191)
!1264 = !DILocation(line: 726, column: 1, scope: !1191, atomGroup: 1, atomRank: 1)
!1265 = !DISubprogram(name: "Vec3_Sub", scope: !95, file: !95, line: 26, type: !949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1266 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !95, file: !95, line: 45, type: !1267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1267 = !DISubroutineType(types: !1268)
!1268 = !{null, !951, !951, !951, !19}
!1269 = distinct !DISubprogram(name: "EftQuad_DrawAllSprite", scope: !95, file: !95, line: 337, type: !1060, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1270, keyInstructions: true)
!1270 = !{!1271, !1272, !1273, !1274, !1275, !1276, !1277, !1278, !1279, !1280}
!1271 = !DILocalVariable(name: "w", arg: 1, scope: !1269, file: !95, line: 337, type: !98)
!1272 = !DILocalVariable(name: "layer", arg: 2, scope: !1269, file: !95, line: 337, type: !6)
!1273 = !DILocalVariable(name: "c", scope: !1269, file: !95, line: 338, type: !338)
!1274 = !DILocalVariable(name: "d", scope: !1269, file: !95, line: 339, type: !11)
!1275 = !DILocalVariable(name: "uv0", scope: !1269, file: !95, line: 340, type: !11)
!1276 = !DILocalVariable(name: "uv1", scope: !1269, file: !95, line: 341, type: !11)
!1277 = !DILocalVariable(name: "tbl", scope: !1269, file: !95, line: 342, type: !1070)
!1278 = !DILocalVariable(name: "q", scope: !1269, file: !95, line: 343, type: !322)
!1279 = !DILocalVariable(name: "i", scope: !1269, file: !95, line: 344, type: !6)
!1280 = !DILocalVariable(name: "j", scope: !1269, file: !95, line: 345, type: !6)
!1281 = distinct !DIAssignID()
!1282 = !DILocation(line: 0, scope: !1269)
!1283 = distinct !DIAssignID()
!1284 = distinct !DIAssignID()
!1285 = distinct !DIAssignID()
!1286 = !DILocation(line: 338, column: 5, scope: !1269)
!1287 = !DILocation(line: 339, column: 5, scope: !1269)
!1288 = !DILocation(line: 340, column: 5, scope: !1269)
!1289 = !DILocation(line: 341, column: 5, scope: !1269)
!1290 = !DILocation(line: 347, column: 14, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1269, file: !95, line: 347, column: 9)
!1292 = !DILocation(line: 347, column: 19, scope: !1291)
!1293 = !DILocation(line: 347, column: 25, scope: !1291)
!1294 = !DILocation(line: 347, column: 25, scope: !1291, atomGroup: 2, atomRank: 2)
!1295 = !DILocation(line: 0, scope: !1291)
!1296 = !DILocation(line: 347, column: 9, scope: !1291, atomGroup: 2, atomRank: 1)
!1297 = !DILocation(line: 348, column: 9, scope: !1298, atomGroup: 191, atomRank: 1)
!1298 = distinct !DILexicalBlock(scope: !1291, file: !95, line: 347, column: 34)
!1299 = !DILocation(line: 349, column: 20, scope: !1300)
!1300 = distinct !DILexicalBlock(scope: !1301, file: !95, line: 349, column: 17)
!1301 = distinct !DILexicalBlock(scope: !1302, file: !95, line: 348, column: 48)
!1302 = distinct !DILexicalBlock(scope: !1298, file: !95, line: 348, column: 9)
!1303 = !DILocation(line: 349, column: 26, scope: !1300)
!1304 = !DILocation(line: 349, column: 26, scope: !1300, atomGroup: 6, atomRank: 2)
!1305 = !DILocation(line: 349, column: 26, scope: !1300, atomGroup: 6, atomRank: 1)
!1306 = !DILocation(line: 350, column: 35, scope: !1307)
!1307 = distinct !DILexicalBlock(scope: !1300, file: !95, line: 349, column: 37)
!1308 = !DILocation(line: 350, column: 41, scope: !1307)
!1309 = !DILocation(line: 350, column: 53, scope: !1307)
!1310 = !DILocation(line: 350, column: 56, scope: !1307)
!1311 = !DILocation(line: 350, column: 65, scope: !1307)
!1312 = !DILocation(line: 350, column: 77, scope: !1307)
!1313 = !DILocation(line: 350, column: 17, scope: !1307)
!1314 = !DILocation(line: 351, column: 32, scope: !1307)
!1315 = !DILocation(line: 351, column: 41, scope: !1307)
!1316 = !DILocation(line: 351, column: 53, scope: !1307)
!1317 = !DILocation(line: 351, column: 56, scope: !1307)
!1318 = !DILocation(line: 351, column: 65, scope: !1307)
!1319 = !DILocation(line: 351, column: 77, scope: !1307)
!1320 = !DILocation(line: 351, column: 17, scope: !1307)
!1321 = !DILocation(line: 352, column: 39, scope: !1307)
!1322 = !DILocation(line: 352, column: 36, scope: !1307)
!1323 = !DILocation(line: 352, column: 60, scope: !1307)
!1324 = !DILocation(line: 352, column: 77, scope: !1307)
!1325 = !DILocation(line: 352, column: 74, scope: !1307)
!1326 = !DILocation(line: 352, column: 86, scope: !1307)
!1327 = !DILocation(line: 352, column: 102, scope: !1307)
!1328 = !DILocation(line: 352, column: 111, scope: !1307)
!1329 = !DILocation(line: 352, column: 108, scope: !1307)
!1330 = !DILocation(line: 352, column: 17, scope: !1307)
!1331 = !DILocation(line: 353, column: 13, scope: !1307)
!1332 = !DILocation(line: 348, column: 42, scope: !1302)
!1333 = !DILocation(line: 348, column: 42, scope: !1302, atomGroup: 7, atomRank: 2)
!1334 = !DILocation(line: 348, column: 29, scope: !1302, atomGroup: 4, atomRank: 1)
!1335 = !DILocation(line: 348, column: 9, scope: !1298, atomGroup: 5, atomRank: 1)
!1336 = distinct !{!1336, !1337, !1338}
!1337 = !DILocation(line: 348, column: 9, scope: !1298)
!1338 = !DILocation(line: 354, column: 9, scope: !1298)
!1339 = !DILocation(line: 356, column: 9, scope: !1340, atomGroup: 189, atomRank: 1)
!1340 = distinct !DILexicalBlock(scope: !1291, file: !95, line: 355, column: 12)
!1341 = !DILocation(line: 357, column: 20, scope: !1342)
!1342 = distinct !DILexicalBlock(scope: !1343, file: !95, line: 357, column: 17)
!1343 = distinct !DILexicalBlock(scope: !1344, file: !95, line: 356, column: 48)
!1344 = distinct !DILexicalBlock(scope: !1340, file: !95, line: 356, column: 9)
!1345 = !DILocation(line: 357, column: 26, scope: !1342)
!1346 = !DILocation(line: 357, column: 26, scope: !1342, atomGroup: 12, atomRank: 2)
!1347 = !DILocation(line: 357, column: 26, scope: !1342, atomGroup: 12, atomRank: 1)
!1348 = !DILocation(line: 361, column: 50, scope: !1349)
!1349 = distinct !DILexicalBlock(scope: !1350, file: !95, line: 360, column: 45)
!1350 = distinct !DILexicalBlock(scope: !1351, file: !95, line: 360, column: 21)
!1351 = distinct !DILexicalBlock(scope: !1352, file: !95, line: 358, column: 41)
!1352 = distinct !DILexicalBlock(scope: !1353, file: !95, line: 358, column: 17)
!1353 = distinct !DILexicalBlock(scope: !1342, file: !95, line: 357, column: 37)
!1354 = !DILocation(line: 358, column: 17, scope: !1353, atomGroup: 187, atomRank: 1)
!1355 = !DILocation(line: 359, column: 35, scope: !1351)
!1356 = !DILocation(line: 359, column: 34, scope: !1351)
!1357 = !DILocation(line: 359, column: 50, scope: !1351)
!1358 = !DILocation(line: 359, column: 49, scope: !1351)
!1359 = !DILocation(line: 359, column: 21, scope: !1351)
!1360 = !DILocation(line: 361, column: 25, scope: !1349)
!1361 = !DILocation(line: 363, column: 42, scope: !1351)
!1362 = !DILocation(line: 363, column: 36, scope: !1351)
!1363 = !DILocation(line: 363, column: 59, scope: !1351)
!1364 = !DILocation(line: 363, column: 88, scope: !1351)
!1365 = !DILocation(line: 363, column: 82, scope: !1351)
!1366 = !DILocation(line: 363, column: 105, scope: !1351)
!1367 = !DILocation(line: 363, column: 21, scope: !1351)
!1368 = !DILocation(line: 364, column: 42, scope: !1351)
!1369 = !DILocation(line: 364, column: 36, scope: !1351)
!1370 = !DILocation(line: 364, column: 59, scope: !1351)
!1371 = !DILocation(line: 364, column: 88, scope: !1351)
!1372 = !DILocation(line: 364, column: 82, scope: !1351)
!1373 = !DILocation(line: 364, column: 105, scope: !1351)
!1374 = !DILocation(line: 364, column: 21, scope: !1351)
!1375 = !DILocation(line: 365, column: 73, scope: !1351)
!1376 = !DILocation(line: 365, column: 70, scope: !1351)
!1377 = !DILocation(line: 365, column: 82, scope: !1351)
!1378 = !DILocation(line: 365, column: 98, scope: !1351)
!1379 = !DILocation(line: 365, column: 107, scope: !1351)
!1380 = !DILocation(line: 365, column: 104, scope: !1351)
!1381 = !DILocation(line: 365, column: 21, scope: !1351)
!1382 = !DILocation(line: 358, column: 37, scope: !1352, atomGroup: 21, atomRank: 2)
!1383 = !DILocation(line: 358, column: 31, scope: !1352, atomGroup: 14, atomRank: 1)
!1384 = !DILocation(line: 358, column: 17, scope: !1353, atomGroup: 15, atomRank: 1)
!1385 = distinct !{!1385, !1386, !1387}
!1386 = !DILocation(line: 358, column: 17, scope: !1353)
!1387 = !DILocation(line: 366, column: 17, scope: !1353)
!1388 = !DILocation(line: 356, column: 42, scope: !1344)
!1389 = !DILocation(line: 356, column: 42, scope: !1344, atomGroup: 23, atomRank: 2)
!1390 = !DILocation(line: 356, column: 29, scope: !1344, atomGroup: 10, atomRank: 1)
!1391 = !DILocation(line: 356, column: 9, scope: !1340, atomGroup: 11, atomRank: 1)
!1392 = distinct !{!1392, !1393, !1394}
!1393 = !DILocation(line: 356, column: 9, scope: !1340)
!1394 = !DILocation(line: 368, column: 9, scope: !1340)
!1395 = !DILocation(line: 370, column: 1, scope: !1269)
!1396 = !DILocation(line: 370, column: 1, scope: !1269, atomGroup: 25, atomRank: 1)
!1397 = distinct !DISubprogram(name: "EftQuad_DrawSprite", scope: !95, file: !95, line: 606, type: !1398, scopeLine: 607, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1400, keyInstructions: true)
!1398 = !DISubroutineType(types: !1399)
!1399 = !{null, !951, !11, !11, !11, !6, !6, !6, !1194}
!1400 = !{!1401, !1402, !1403, !1404, !1405, !1406, !1407, !1408, !1409, !1410, !1411, !1420, !1428, !1429, !1436, !1437, !1438, !1439}
!1401 = !DILocalVariable(name: "corner", arg: 1, scope: !1397, file: !95, line: 606, type: !951)
!1402 = !DILocalVariable(name: "uv0", arg: 2, scope: !1397, file: !95, line: 606, type: !11)
!1403 = !DILocalVariable(name: "uv1", arg: 3, scope: !1397, file: !95, line: 606, type: !11)
!1404 = !DILocalVariable(name: "color", arg: 4, scope: !1397, file: !95, line: 606, type: !11)
!1405 = !DILocalVariable(name: "layer", arg: 5, scope: !1397, file: !95, line: 606, type: !6)
!1406 = !DILocalVariable(name: "texIdx", arg: 6, scope: !1397, file: !95, line: 606, type: !6)
!1407 = !DILocalVariable(name: "flip", arg: 7, scope: !1397, file: !95, line: 606, type: !6)
!1408 = !DILocalVariable(name: "tex", arg: 8, scope: !1397, file: !95, line: 607, type: !1194)
!1409 = !DILocalVariable(name: "st", scope: !1397, file: !95, line: 608, type: !338)
!1410 = !DILocalVariable(name: "stq", scope: !1397, file: !95, line: 609, type: !338)
!1411 = !DILocalVariable(name: "scr", scope: !1397, file: !95, line: 610, type: !1412)
!1412 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1413, size: 512, elements: !26)
!1413 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYScr", file: !12, line: 380, baseType: !1414)
!1414 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYScr", file: !12, line: 375, size: 128, elements: !1415)
!1415 = !{!1416, !1417, !1418, !1419}
!1416 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1414, file: !12, line: 376, baseType: !6, size: 32)
!1417 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1414, file: !12, line: 377, baseType: !6, size: 32, offset: 32)
!1418 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1414, file: !12, line: 378, baseType: !6, size: 32, offset: 64)
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1414, file: !12, line: 379, baseType: !6, size: 32, offset: 96)
!1420 = !DILocalVariable(name: "col", scope: !1397, file: !95, line: 611, type: !1421)
!1421 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYCol", file: !12, line: 388, baseType: !1422)
!1422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYCol", file: !12, line: 383, size: 128, elements: !1423)
!1423 = !{!1424, !1425, !1426, !1427}
!1424 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !1422, file: !12, line: 384, baseType: !6, size: 32)
!1425 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !1422, file: !12, line: 385, baseType: !6, size: 32, offset: 32)
!1426 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1422, file: !12, line: 386, baseType: !6, size: 32, offset: 64)
!1427 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !1422, file: !12, line: 387, baseType: !6, size: 32, offset: 96)
!1428 = !DILocalVariable(name: "p", scope: !1397, file: !95, line: 612, type: !28)
!1429 = !DILocalVariable(name: "e", scope: !1397, file: !95, line: 613, type: !1430)
!1430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1431, size: 32)
!1431 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !73, line: 30, baseType: !1432)
!1432 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !73, line: 27, size: 64, elements: !1433)
!1433 = !{!1434, !1435}
!1434 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1432, file: !73, line: 28, baseType: !71, size: 32)
!1435 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1432, file: !73, line: 29, baseType: !71, size: 32, offset: 32)
!1436 = !DILocalVariable(name: "z", scope: !1397, file: !95, line: 614, type: !6)
!1437 = !DILocalVariable(name: "ctx", scope: !1397, file: !95, line: 615, type: !6)
!1438 = !DILocalVariable(name: "abe", scope: !1397, file: !95, line: 616, type: !6)
!1439 = !DILocalVariable(name: "l", scope: !1397, file: !95, line: 617, type: !6)
!1440 = distinct !DIAssignID()
!1441 = !DILocation(line: 0, scope: !1397)
!1442 = distinct !DIAssignID()
!1443 = distinct !DIAssignID()
!1444 = distinct !DIAssignID()
!1445 = !DILocation(line: 608, column: 5, scope: !1397)
!1446 = !DILocation(line: 609, column: 5, scope: !1397)
!1447 = !DILocation(line: 610, column: 5, scope: !1397)
!1448 = !DILocation(line: 611, column: 5, scope: !1397)
!1449 = !DILocation(line: 619, column: 26, scope: !1397)
!1450 = !DILocation(line: 619, column: 33, scope: !1397)
!1451 = !DILocation(line: 619, column: 5, scope: !1397)
!1452 = !DILocation(line: 620, column: 15, scope: !1397)
!1453 = !DILocation(line: 620, column: 26, scope: !1397)
!1454 = !DILocation(line: 620, column: 33, scope: !1397)
!1455 = !DILocation(line: 620, column: 5, scope: !1397)
!1456 = !DILocation(line: 621, column: 15, scope: !1397)
!1457 = !DILocation(line: 621, column: 26, scope: !1397)
!1458 = !DILocation(line: 621, column: 33, scope: !1397)
!1459 = !DILocation(line: 621, column: 5, scope: !1397)
!1460 = !DILocation(line: 622, column: 15, scope: !1397)
!1461 = !DILocation(line: 622, column: 26, scope: !1397)
!1462 = !DILocation(line: 622, column: 33, scope: !1397)
!1463 = !DILocation(line: 622, column: 5, scope: !1397)
!1464 = !DILocation(line: 623, column: 9, scope: !1465)
!1465 = distinct !DILexicalBlock(scope: !1397, file: !95, line: 623, column: 9)
!1466 = !DILocation(line: 623, column: 9, scope: !1465, atomGroup: 2, atomRank: 2)
!1467 = !DILocation(line: 623, column: 9, scope: !1465, atomGroup: 2, atomRank: 1)
!1468 = !DILocation(line: 624, column: 45, scope: !1469, atomGroup: 3, atomRank: 2)
!1469 = distinct !DILexicalBlock(scope: !1465, file: !95, line: 623, column: 59)
!1470 = !DILocation(line: 625, column: 44, scope: !1469, atomGroup: 4, atomRank: 2)
!1471 = !DILocation(line: 625, column: 16, scope: !1469, atomGroup: 4, atomRank: 1)
!1472 = !DILocation(line: 626, column: 15, scope: !1473, atomGroup: 5, atomRank: 2)
!1473 = distinct !DILexicalBlock(scope: !1469, file: !95, line: 626, column: 13)
!1474 = !DILocation(line: 626, column: 15, scope: !1473, atomGroup: 5, atomRank: 1)
!1475 = !DILocation(line: 627, column: 25, scope: !1476, atomGroup: 6, atomRank: 3)
!1476 = distinct !DILexicalBlock(scope: !1473, file: !95, line: 626, column: 21)
!1477 = !DILocation(line: 628, column: 57, scope: !1476, atomGroup: 7, atomRank: 2)
!1478 = !DILocation(line: 628, column: 16, scope: !1476)
!1479 = !DILocation(line: 628, column: 21, scope: !1476, atomGroup: 7, atomRank: 1)
!1480 = !DILocation(line: 629, column: 23, scope: !1476, atomGroup: 8, atomRank: 1)
!1481 = !DILocation(line: 630, column: 16, scope: !1476)
!1482 = !DILocation(line: 630, column: 21, scope: !1476, atomGroup: 9, atomRank: 1)
!1483 = !DILocation(line: 631, column: 16, scope: !1476)
!1484 = !DILocation(line: 631, column: 21, scope: !1476, atomGroup: 10, atomRank: 1)
!1485 = !DILocation(line: 632, column: 16, scope: !1476)
!1486 = !DILocation(line: 632, column: 23, scope: !1476, atomGroup: 11, atomRank: 1)
!1487 = !DILocation(line: 633, column: 40, scope: !1476, atomGroup: 12, atomRank: 2)
!1488 = !DILocation(line: 633, column: 16, scope: !1476)
!1489 = !DILocation(line: 633, column: 21, scope: !1476, atomGroup: 12, atomRank: 1)
!1490 = !DILocation(line: 634, column: 16, scope: !1476)
!1491 = !DILocation(line: 634, column: 21, scope: !1476, atomGroup: 13, atomRank: 1)
!1492 = !DILocation(line: 635, column: 25, scope: !1476)
!1493 = !DILocation(line: 635, column: 29, scope: !1476)
!1494 = !DILocation(line: 635, column: 36, scope: !1476)
!1495 = !DILocation(line: 635, column: 27, scope: !1476)
!1496 = !DILocation(line: 635, column: 40, scope: !1476)
!1497 = !DILocation(line: 635, column: 47, scope: !1476)
!1498 = !DILocation(line: 635, column: 38, scope: !1476)
!1499 = !DILocation(line: 635, column: 51, scope: !1476)
!1500 = !DILocation(line: 635, column: 58, scope: !1476)
!1501 = !DILocation(line: 635, column: 49, scope: !1476)
!1502 = !DILocation(line: 635, column: 61, scope: !1476, atomGroup: 14, atomRank: 2)
!1503 = !DILocation(line: 636, column: 17, scope: !1504, atomGroup: 15, atomRank: 2)
!1504 = distinct !DILexicalBlock(scope: !1476, file: !95, line: 636, column: 17)
!1505 = !DILocation(line: 636, column: 17, scope: !1504, atomGroup: 15, atomRank: 1)
!1506 = !DILocation(line: 637, column: 59, scope: !1507, atomGroup: 19, atomRank: 1)
!1507 = distinct !DILexicalBlock(scope: !1504, file: !95, line: 636, column: 23)
!1508 = distinct !DIAssignID()
!1509 = !DILocation(line: 637, column: 48, scope: !1507, atomGroup: 18, atomRank: 1)
!1510 = distinct !DIAssignID()
!1511 = !DILocation(line: 637, column: 37, scope: !1507, atomGroup: 17, atomRank: 1)
!1512 = distinct !DIAssignID()
!1513 = !DILocation(line: 637, column: 26, scope: !1507, atomGroup: 16, atomRank: 1)
!1514 = distinct !DIAssignID()
!1515 = !DILocation(line: 638, column: 13, scope: !1507)
!1516 = !DILocation(line: 639, column: 13, scope: !1476)
!1517 = !DILocation(line: 640, column: 35, scope: !1476, atomGroup: 20, atomRank: 3)
!1518 = !DILocation(line: 640, column: 31, scope: !1476, atomGroup: 20, atomRank: 2)
!1519 = !DILocation(line: 640, column: 16, scope: !1476)
!1520 = !DILocation(line: 640, column: 29, scope: !1476, atomGroup: 20, atomRank: 1)
!1521 = !DILocation(line: 641, column: 35, scope: !1476)
!1522 = !DILocation(line: 641, column: 35, scope: !1476, atomGroup: 21, atomRank: 3)
!1523 = !DILocation(line: 641, column: 31, scope: !1476, atomGroup: 21, atomRank: 2)
!1524 = !DILocation(line: 641, column: 27, scope: !1476)
!1525 = !DILocation(line: 641, column: 29, scope: !1476, atomGroup: 21, atomRank: 1)
!1526 = !DILocation(line: 642, column: 35, scope: !1476)
!1527 = !DILocation(line: 642, column: 35, scope: !1476, atomGroup: 22, atomRank: 3)
!1528 = !DILocation(line: 642, column: 31, scope: !1476, atomGroup: 22, atomRank: 2)
!1529 = !DILocation(line: 642, column: 27, scope: !1476)
!1530 = !DILocation(line: 642, column: 29, scope: !1476, atomGroup: 22, atomRank: 1)
!1531 = !DILocation(line: 643, column: 35, scope: !1476)
!1532 = !DILocation(line: 643, column: 35, scope: !1476, atomGroup: 23, atomRank: 3)
!1533 = !DILocation(line: 643, column: 31, scope: !1476, atomGroup: 23, atomRank: 2)
!1534 = !DILocation(line: 643, column: 27, scope: !1476)
!1535 = !DILocation(line: 643, column: 29, scope: !1476, atomGroup: 23, atomRank: 1)
!1536 = !DILocation(line: 644, column: 38, scope: !1476)
!1537 = !DILocation(line: 644, column: 38, scope: !1476, atomGroup: 24, atomRank: 2)
!1538 = !DILocation(line: 644, column: 27, scope: !1476)
!1539 = !DILocation(line: 644, column: 29, scope: !1476, atomGroup: 24, atomRank: 1)
!1540 = !DILocation(line: 645, column: 13, scope: !1476)
!1541 = !DILocation(line: 645, column: 29, scope: !1476, atomGroup: 25, atomRank: 1)
!1542 = !DILocation(line: 646, column: 27, scope: !1476)
!1543 = !DILocation(line: 646, column: 29, scope: !1476, atomGroup: 26, atomRank: 1)
!1544 = !DILocation(line: 647, column: 27, scope: !1476)
!1545 = !DILocation(line: 647, column: 29, scope: !1476, atomGroup: 27, atomRank: 1)
!1546 = !DILocation(line: 648, column: 27, scope: !1476)
!1547 = !DILocation(line: 648, column: 29, scope: !1476, atomGroup: 28, atomRank: 1)
!1548 = !DILocation(line: 649, column: 31, scope: !1476)
!1549 = !DILocation(line: 649, column: 38, scope: !1476)
!1550 = !DILocation(line: 649, column: 38, scope: !1476, atomGroup: 29, atomRank: 2)
!1551 = !DILocation(line: 649, column: 27, scope: !1476)
!1552 = !DILocation(line: 649, column: 29, scope: !1476, atomGroup: 29, atomRank: 1)
!1553 = !DILocation(line: 650, column: 13, scope: !1476)
!1554 = !DILocation(line: 650, column: 29, scope: !1476, atomGroup: 30, atomRank: 1)
!1555 = !DILocation(line: 651, column: 27, scope: !1476)
!1556 = !DILocation(line: 651, column: 29, scope: !1476, atomGroup: 31, atomRank: 1)
!1557 = !DILocation(line: 652, column: 27, scope: !1476)
!1558 = !DILocation(line: 652, column: 29, scope: !1476, atomGroup: 32, atomRank: 1)
!1559 = !DILocation(line: 653, column: 27, scope: !1476)
!1560 = !DILocation(line: 653, column: 29, scope: !1476, atomGroup: 33, atomRank: 1)
!1561 = !DILocation(line: 654, column: 31, scope: !1476)
!1562 = !DILocation(line: 654, column: 38, scope: !1476)
!1563 = !DILocation(line: 654, column: 38, scope: !1476, atomGroup: 34, atomRank: 2)
!1564 = !DILocation(line: 654, column: 27, scope: !1476)
!1565 = !DILocation(line: 654, column: 29, scope: !1476, atomGroup: 34, atomRank: 1)
!1566 = !DILocation(line: 655, column: 13, scope: !1476)
!1567 = !DILocation(line: 655, column: 29, scope: !1476, atomGroup: 35, atomRank: 1)
!1568 = !DILocation(line: 656, column: 27, scope: !1476)
!1569 = !DILocation(line: 656, column: 29, scope: !1476, atomGroup: 36, atomRank: 1)
!1570 = !DILocation(line: 657, column: 27, scope: !1476)
!1571 = !DILocation(line: 657, column: 29, scope: !1476, atomGroup: 37, atomRank: 1)
!1572 = !DILocation(line: 658, column: 27, scope: !1476)
!1573 = !DILocation(line: 658, column: 29, scope: !1476, atomGroup: 38, atomRank: 1)
!1574 = !DILocation(line: 659, column: 31, scope: !1476)
!1575 = !DILocation(line: 659, column: 38, scope: !1476)
!1576 = !DILocation(line: 659, column: 38, scope: !1476, atomGroup: 39, atomRank: 2)
!1577 = !DILocation(line: 659, column: 27, scope: !1476)
!1578 = !DILocation(line: 659, column: 29, scope: !1476, atomGroup: 39, atomRank: 1)
!1579 = !DILocation(line: 660, column: 35, scope: !1476, atomGroup: 40, atomRank: 2)
!1580 = !DILocation(line: 660, column: 21, scope: !1476)
!1581 = !DILocation(line: 660, column: 26, scope: !1476, atomGroup: 40, atomRank: 1)
!1582 = !DILocation(line: 661, column: 35, scope: !1476)
!1583 = !DILocation(line: 661, column: 35, scope: !1476, atomGroup: 41, atomRank: 2)
!1584 = !DILocation(line: 661, column: 24, scope: !1476)
!1585 = !DILocation(line: 661, column: 26, scope: !1476, atomGroup: 41, atomRank: 1)
!1586 = !DILocation(line: 662, column: 35, scope: !1476, atomGroup: 42, atomRank: 2)
!1587 = !DILocation(line: 662, column: 21, scope: !1476)
!1588 = !DILocation(line: 662, column: 26, scope: !1476, atomGroup: 42, atomRank: 1)
!1589 = !DILocation(line: 663, column: 35, scope: !1476)
!1590 = !DILocation(line: 663, column: 35, scope: !1476, atomGroup: 43, atomRank: 2)
!1591 = !DILocation(line: 663, column: 24, scope: !1476)
!1592 = !DILocation(line: 663, column: 26, scope: !1476, atomGroup: 43, atomRank: 1)
!1593 = !DILocation(line: 664, column: 35, scope: !1476, atomGroup: 44, atomRank: 2)
!1594 = !DILocation(line: 664, column: 21, scope: !1476)
!1595 = !DILocation(line: 664, column: 26, scope: !1476, atomGroup: 44, atomRank: 1)
!1596 = !DILocation(line: 665, column: 35, scope: !1476)
!1597 = !DILocation(line: 665, column: 35, scope: !1476, atomGroup: 45, atomRank: 2)
!1598 = !DILocation(line: 665, column: 24, scope: !1476)
!1599 = !DILocation(line: 665, column: 26, scope: !1476, atomGroup: 45, atomRank: 1)
!1600 = !DILocation(line: 666, column: 35, scope: !1476, atomGroup: 46, atomRank: 2)
!1601 = !DILocation(line: 666, column: 21, scope: !1476)
!1602 = !DILocation(line: 666, column: 26, scope: !1476, atomGroup: 46, atomRank: 1)
!1603 = !DILocation(line: 667, column: 35, scope: !1476)
!1604 = !DILocation(line: 667, column: 35, scope: !1476, atomGroup: 47, atomRank: 2)
!1605 = !DILocation(line: 667, column: 24, scope: !1476)
!1606 = !DILocation(line: 667, column: 26, scope: !1476, atomGroup: 47, atomRank: 1)
!1607 = !DILocation(line: 668, column: 36, scope: !1476)
!1608 = !DILocation(line: 668, column: 21, scope: !1476)
!1609 = !DILocation(line: 668, column: 27, scope: !1476)
!1610 = !DILocation(line: 668, column: 27, scope: !1476, atomGroup: 48, atomRank: 2)
!1611 = !DILocation(line: 668, column: 27, scope: !1476, atomGroup: 48, atomRank: 1)
!1612 = !DILocation(line: 669, column: 36, scope: !1476)
!1613 = !DILocation(line: 669, column: 27, scope: !1476)
!1614 = !DILocation(line: 669, column: 27, scope: !1476, atomGroup: 49, atomRank: 2)
!1615 = !DILocation(line: 669, column: 27, scope: !1476, atomGroup: 49, atomRank: 1)
!1616 = !DILocation(line: 670, column: 36, scope: !1476)
!1617 = !DILocation(line: 670, column: 27, scope: !1476)
!1618 = !DILocation(line: 670, column: 27, scope: !1476, atomGroup: 50, atomRank: 2)
!1619 = !DILocation(line: 671, column: 27, scope: !1476, atomGroup: 51, atomRank: 2)
!1620 = !DILocation(line: 671, column: 27, scope: !1476, atomGroup: 51, atomRank: 1)
!1621 = !DILocation(line: 672, column: 36, scope: !1476)
!1622 = !DILocation(line: 672, column: 21, scope: !1476)
!1623 = !DILocation(line: 672, column: 27, scope: !1476)
!1624 = !DILocation(line: 672, column: 27, scope: !1476, atomGroup: 52, atomRank: 2)
!1625 = !DILocation(line: 672, column: 27, scope: !1476, atomGroup: 52, atomRank: 1)
!1626 = !DILocation(line: 673, column: 36, scope: !1476)
!1627 = !DILocation(line: 673, column: 27, scope: !1476)
!1628 = !DILocation(line: 673, column: 27, scope: !1476, atomGroup: 53, atomRank: 2)
!1629 = !DILocation(line: 673, column: 27, scope: !1476, atomGroup: 53, atomRank: 1)
!1630 = !DILocation(line: 674, column: 36, scope: !1476)
!1631 = !DILocation(line: 674, column: 27, scope: !1476)
!1632 = !DILocation(line: 674, column: 27, scope: !1476, atomGroup: 54, atomRank: 2)
!1633 = !DILocation(line: 675, column: 27, scope: !1476, atomGroup: 55, atomRank: 2)
!1634 = !DILocation(line: 675, column: 27, scope: !1476, atomGroup: 55, atomRank: 1)
!1635 = !DILocation(line: 676, column: 36, scope: !1476)
!1636 = !DILocation(line: 676, column: 21, scope: !1476)
!1637 = !DILocation(line: 676, column: 27, scope: !1476)
!1638 = !DILocation(line: 676, column: 27, scope: !1476, atomGroup: 56, atomRank: 2)
!1639 = !DILocation(line: 676, column: 27, scope: !1476, atomGroup: 56, atomRank: 1)
!1640 = !DILocation(line: 677, column: 36, scope: !1476)
!1641 = !DILocation(line: 677, column: 27, scope: !1476)
!1642 = !DILocation(line: 677, column: 27, scope: !1476, atomGroup: 57, atomRank: 2)
!1643 = !DILocation(line: 677, column: 27, scope: !1476, atomGroup: 57, atomRank: 1)
!1644 = !DILocation(line: 678, column: 36, scope: !1476)
!1645 = !DILocation(line: 678, column: 27, scope: !1476)
!1646 = !DILocation(line: 678, column: 27, scope: !1476, atomGroup: 58, atomRank: 2)
!1647 = !DILocation(line: 679, column: 27, scope: !1476, atomGroup: 59, atomRank: 2)
!1648 = !DILocation(line: 679, column: 27, scope: !1476, atomGroup: 59, atomRank: 1)
!1649 = !DILocation(line: 680, column: 36, scope: !1476)
!1650 = !DILocation(line: 680, column: 21, scope: !1476)
!1651 = !DILocation(line: 680, column: 27, scope: !1476)
!1652 = !DILocation(line: 680, column: 27, scope: !1476, atomGroup: 60, atomRank: 2)
!1653 = !DILocation(line: 680, column: 27, scope: !1476, atomGroup: 60, atomRank: 1)
!1654 = !DILocation(line: 681, column: 36, scope: !1476)
!1655 = !DILocation(line: 681, column: 27, scope: !1476)
!1656 = !DILocation(line: 681, column: 27, scope: !1476, atomGroup: 61, atomRank: 2)
!1657 = !DILocation(line: 681, column: 27, scope: !1476, atomGroup: 61, atomRank: 1)
!1658 = !DILocation(line: 682, column: 36, scope: !1476)
!1659 = !DILocation(line: 682, column: 27, scope: !1476)
!1660 = !DILocation(line: 682, column: 27, scope: !1476, atomGroup: 62, atomRank: 2)
!1661 = !DILocation(line: 683, column: 27, scope: !1476, atomGroup: 63, atomRank: 2)
!1662 = !DILocation(line: 683, column: 27, scope: !1476, atomGroup: 63, atomRank: 1)
!1663 = !DILocation(line: 684, column: 23, scope: !1476)
!1664 = !DILocation(line: 684, column: 38, scope: !1476, atomGroup: 64, atomRank: 2)
!1665 = !DILocation(line: 684, column: 16, scope: !1476)
!1666 = !DILocation(line: 684, column: 21, scope: !1476, atomGroup: 64, atomRank: 1)
!1667 = !DILocation(line: 686, column: 19, scope: !1668, atomGroup: 66, atomRank: 1)
!1668 = distinct !DILexicalBlock(scope: !1476, file: !95, line: 686, column: 17)
!1669 = !DILocation(line: 689, column: 19, scope: !1670, atomGroup: 68, atomRank: 2)
!1670 = distinct !DILexicalBlock(scope: !1476, file: !95, line: 689, column: 17)
!1671 = !DILocation(line: 689, column: 19, scope: !1670, atomGroup: 68, atomRank: 1)
!1672 = !DILocation(line: 690, column: 22, scope: !1673)
!1673 = distinct !DILexicalBlock(scope: !1670, file: !95, line: 689, column: 24)
!1674 = !DILocation(line: 691, column: 13, scope: !1673)
!1675 = !DILocation(line: 691, column: 26, scope: !1676, atomGroup: 70, atomRank: 2)
!1676 = distinct !DILexicalBlock(scope: !1670, file: !95, line: 691, column: 24)
!1677 = !DILocation(line: 0, scope: !1676)
!1678 = !DILocation(line: 691, column: 26, scope: !1676, atomGroup: 70, atomRank: 1)
!1679 = !DILocation(line: 692, column: 22, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1676, file: !95, line: 691, column: 37)
!1681 = !DILocation(line: 693, column: 13, scope: !1680)
!1682 = !DILocation(line: 694, column: 22, scope: !1683)
!1683 = distinct !DILexicalBlock(scope: !1676, file: !95, line: 693, column: 20)
!1684 = !DILocation(line: 0, scope: !1670)
!1685 = !DILocation(line: 696, column: 16, scope: !1476)
!1686 = !DILocation(line: 696, column: 22, scope: !1476)
!1687 = !DILocation(line: 696, column: 27, scope: !1476, atomGroup: 73, atomRank: 1)
!1688 = !DILocation(line: 697, column: 21, scope: !1476, atomGroup: 74, atomRank: 1)
!1689 = !DILocation(line: 698, column: 9, scope: !1476)
!1690 = !DILocation(line: 700, column: 1, scope: !1397)
!1691 = !DILocation(line: 700, column: 1, scope: !1397, atomGroup: 75, atomRank: 1)
!1692 = distinct !DISubprogram(name: "EftQuad_Emit", scope: !95, file: !95, line: 374, type: !1693, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1695, keyInstructions: true)
!1693 = !DISubroutineType(types: !1694)
!1694 = !{!6, !98}
!1695 = !{!1696, !1697, !1698}
!1696 = !DILocalVariable(name: "w", arg: 1, scope: !1692, file: !95, line: 374, type: !98)
!1697 = !DILocalVariable(name: "i", scope: !1692, file: !95, line: 375, type: !8)
!1698 = !DILocalVariable(name: "q", scope: !1692, file: !95, line: 376, type: !322)
!1699 = !DILocation(line: 0, scope: !1692)
!1700 = !DILocation(line: 378, column: 9, scope: !1701)
!1701 = distinct !DILexicalBlock(scope: !1692, file: !95, line: 378, column: 9)
!1702 = !DILocation(line: 378, column: 22, scope: !1701)
!1703 = !DILocation(line: 378, column: 27, scope: !1701, atomGroup: 1, atomRank: 2)
!1704 = !DILocation(line: 378, column: 27, scope: !1701, atomGroup: 1, atomRank: 1)
!1705 = !DILocation(line: 379, column: 27, scope: !1706, atomGroup: 2, atomRank: 1)
!1706 = distinct !DILexicalBlock(scope: !1701, file: !95, line: 378, column: 35)
!1707 = !DILocation(line: 381, column: 9, scope: !1692)
!1708 = !DILocation(line: 381, column: 22, scope: !1692, atomGroup: 3, atomRank: 3)
!1709 = !DILocation(line: 380, column: 5, scope: !1706)
!1710 = !DILocation(line: 381, column: 9, scope: !1692, atomGroup: 3, atomRank: 2)
!1711 = !DILocation(line: 382, column: 5, scope: !1692)
!1712 = !DILocation(line: 383, column: 14, scope: !1713, atomGroup: 4, atomRank: 2)
!1713 = distinct !DILexicalBlock(scope: !1692, file: !95, line: 382, column: 8)
!1714 = !DILocation(line: 384, column: 10, scope: !1713, atomGroup: 5, atomRank: 2)
!1715 = !DILocation(line: 385, column: 15, scope: !1716, atomGroup: 6, atomRank: 2)
!1716 = distinct !DILexicalBlock(scope: !1713, file: !95, line: 385, column: 13)
!1717 = !DILocation(line: 385, column: 15, scope: !1716, atomGroup: 6, atomRank: 1)
!1718 = !DILocation(line: 388, column: 16, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1713, file: !95, line: 388, column: 13)
!1720 = !DILocation(line: 388, column: 22, scope: !1719, atomGroup: 8, atomRank: 2)
!1721 = !DILocation(line: 388, column: 27, scope: !1719, atomGroup: 8, atomRank: 1)
!1722 = !DILocation(line: 388, column: 47, scope: !1719)
!1723 = !DILocation(line: 388, column: 30, scope: !1719)
!1724 = !DILocation(line: 388, column: 30, scope: !1719, atomGroup: 9, atomRank: 2)
!1725 = !DILocation(line: 388, column: 27, scope: !1719, atomGroup: 9, atomRank: 1)
!1726 = !DILocation(line: 394, column: 19, scope: !1692)
!1727 = !DILocation(line: 389, column: 22, scope: !1728)
!1728 = distinct !DILexicalBlock(scope: !1719, file: !95, line: 388, column: 54)
!1729 = !DILocation(line: 389, column: 22, scope: !1728, atomGroup: 10, atomRank: 2)
!1730 = !DILocation(line: 389, column: 22, scope: !1728, atomGroup: 10, atomRank: 1)
!1731 = !DILocation(line: 390, column: 36, scope: !1728)
!1732 = !DILocation(line: 390, column: 46, scope: !1728)
!1733 = !DILocalVariable(name: "head", arg: 1, scope: !1734, file: !95, line: 399, type: !880)
!1734 = distinct !DISubprogram(name: "EftQuad_ListAppend", scope: !95, file: !95, line: 399, type: !878, scopeLine: 399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1735, keyInstructions: true)
!1735 = !{!1733, !1736, !1737}
!1736 = !DILocalVariable(name: "tail", arg: 2, scope: !1734, file: !95, line: 399, type: !880)
!1737 = !DILocalVariable(name: "q", arg: 3, scope: !1734, file: !95, line: 399, type: !881)
!1738 = !DILocation(line: 0, scope: !1734, inlinedAt: !1739)
!1739 = distinct !DILocation(line: 390, column: 13, scope: !1728)
!1740 = !DILocation(line: 400, column: 9, scope: !1741, inlinedAt: !1739)
!1741 = distinct !DILexicalBlock(scope: !1734, file: !95, line: 400, column: 9)
!1742 = !DILocation(line: 400, column: 15, scope: !1741, inlinedAt: !1739, atomGroup: 1, atomRank: 2)
!1743 = !DILocation(line: 400, column: 15, scope: !1741, inlinedAt: !1739, atomGroup: 1, atomRank: 1)
!1744 = !DILocation(line: 401, column: 15, scope: !1745, inlinedAt: !1739, atomGroup: 2, atomRank: 1)
!1745 = distinct !DILexicalBlock(scope: !1741, file: !95, line: 400, column: 21)
!1746 = !DILocation(line: 403, column: 5, scope: !1745, inlinedAt: !1739)
!1747 = !DILocation(line: 404, column: 19, scope: !1748, inlinedAt: !1739, atomGroup: 4, atomRank: 2)
!1748 = distinct !DILexicalBlock(scope: !1741, file: !95, line: 403, column: 12)
!1749 = !DILocation(line: 404, column: 12, scope: !1748, inlinedAt: !1739)
!1750 = !DILocation(line: 404, column: 17, scope: !1748, inlinedAt: !1739, atomGroup: 4, atomRank: 1)
!1751 = !DILocation(line: 405, column: 18, scope: !1748, inlinedAt: !1739)
!1752 = !DILocation(line: 405, column: 23, scope: !1748, inlinedAt: !1739, atomGroup: 5, atomRank: 1)
!1753 = !DILocation(line: 0, scope: !1741, inlinedAt: !1739)
!1754 = !DILocation(line: 391, column: 33, scope: !1728, atomGroup: 11, atomRank: 2)
!1755 = !DILocation(line: 391, column: 13, scope: !1728)
!1756 = !DILocation(line: 391, column: 26, scope: !1728)
!1757 = !DILocation(line: 391, column: 31, scope: !1728, atomGroup: 11, atomRank: 1)
!1758 = !DILocation(line: 392, column: 13, scope: !1728, atomGroup: 12, atomRank: 1)
!1759 = !DILocation(line: 394, column: 14, scope: !1692)
!1760 = !DILocation(line: 394, column: 32, scope: !1692)
!1761 = !DILocation(line: 394, column: 16, scope: !1692, atomGroup: 13, atomRank: 1)
!1762 = !DILocation(line: 394, column: 5, scope: !1713, atomGroup: 14, atomRank: 1)
!1763 = distinct !{!1763, !1711, !1764}
!1764 = !DILocation(line: 394, column: 36, scope: !1692)
!1765 = !DILocation(line: 396, column: 1, scope: !1692, atomGroup: 16, atomRank: 1)
!1766 = !DISubprogram(name: "EftQuad_InitQuad", scope: !95, file: !95, line: 53, type: !1767, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1767 = !DISubroutineType(types: !1768)
!1768 = !{!6, !881, !98}
!1769 = !DILocation(line: 0, scope: !1734)
!1770 = !DILocation(line: 400, column: 9, scope: !1741)
!1771 = !DILocation(line: 400, column: 15, scope: !1741, atomGroup: 1, atomRank: 2)
!1772 = !DILocation(line: 400, column: 15, scope: !1741, atomGroup: 1, atomRank: 1)
!1773 = !DILocation(line: 401, column: 17, scope: !1745, atomGroup: 2, atomRank: 2)
!1774 = !DILocation(line: 401, column: 15, scope: !1745, atomGroup: 2, atomRank: 1)
!1775 = !DILocation(line: 403, column: 5, scope: !1745)
!1776 = !DILocation(line: 404, column: 19, scope: !1748, atomGroup: 4, atomRank: 2)
!1777 = !DILocation(line: 404, column: 12, scope: !1748)
!1778 = !DILocation(line: 404, column: 17, scope: !1748, atomGroup: 4, atomRank: 1)
!1779 = !DILocation(line: 405, column: 25, scope: !1748, atomGroup: 5, atomRank: 2)
!1780 = !DILocation(line: 405, column: 18, scope: !1748)
!1781 = !DILocation(line: 405, column: 23, scope: !1748, atomGroup: 5, atomRank: 1)
!1782 = !DILocation(line: 0, scope: !1741)
!1783 = !DILocation(line: 408, column: 1, scope: !1734, atomGroup: 7, atomRank: 1)
!1784 = distinct !DISubprogram(name: "EftQuad_CalcKeyDeltas", scope: !95, file: !95, line: 447, type: !1785, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1798, keyInstructions: true)
!1785 = !DISubroutineType(types: !1786)
!1786 = !{null, !1787}
!1787 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1788, size: 64)
!1788 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftYTask", file: !12, line: 86, baseType: !1789)
!1789 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftYTask", file: !12, line: 82, size: 480, elements: !1790)
!1790 = !{!1791, !1795, !1797}
!1791 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1789, file: !12, line: 83, baseType: !1792, size: 416)
!1792 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 416, elements: !1793)
!1793 = !{!1794}
!1794 = !DISubrange(count: 52)
!1795 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !1789, file: !12, line: 84, baseType: !1796, size: 32, offset: 416)
!1796 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1797 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !1789, file: !12, line: 85, baseType: !1796, size: 32, offset: 448)
!1798 = !{!1799, !1800, !1802, !1803, !1804}
!1799 = !DILocalVariable(name: "task", arg: 1, scope: !1784, file: !95, line: 447, type: !1787)
!1800 = !DILocalVariable(name: "w", scope: !1784, file: !95, line: 448, type: !1801)
!1801 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!1802 = !DILocalVariable(name: "def", scope: !1784, file: !95, line: 449, type: !103)
!1803 = !DILocalVariable(name: "def2", scope: !1784, file: !95, line: 450, type: !173)
!1804 = !DILocalVariable(name: "k", scope: !1784, file: !95, line: 451, type: !8)
!1805 = !DILocation(line: 0, scope: !1784)
!1806 = !DILocation(line: 448, column: 44, scope: !1784)
!1807 = !DILocation(line: 448, column: 44, scope: !1784, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 449, column: 42, scope: !1784, atomGroup: 2, atomRank: 2)
!1809 = !DILocation(line: 450, column: 44, scope: !1784)
!1810 = !DILocation(line: 450, column: 44, scope: !1784, atomGroup: 3, atomRank: 2)
!1811 = !DILocation(line: 453, column: 12, scope: !1812)
!1812 = distinct !DILexicalBlock(scope: !1784, file: !95, line: 453, column: 9)
!1813 = !DILocation(line: 453, column: 16, scope: !1812, atomGroup: 5, atomRank: 2)
!1814 = !DILocation(line: 453, column: 16, scope: !1812, atomGroup: 5, atomRank: 1)
!1815 = !DILocation(line: 458, column: 12, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1784, file: !95, line: 458, column: 9)
!1817 = !DILocation(line: 455, column: 27, scope: !1818)
!1818 = distinct !DILexicalBlock(scope: !1812, file: !95, line: 453, column: 27)
!1819 = !DILocation(line: 455, column: 32, scope: !1818, atomGroup: 7, atomRank: 2)
!1820 = !DILocation(line: 455, column: 12, scope: !1818)
!1821 = !DILocation(line: 455, column: 20, scope: !1818, atomGroup: 7, atomRank: 1)
!1822 = !DILocation(line: 456, column: 42, scope: !1818)
!1823 = !DILocation(line: 456, column: 35, scope: !1818, atomGroup: 8, atomRank: 2)
!1824 = !DILocation(line: 456, column: 12, scope: !1818)
!1825 = !DILocation(line: 456, column: 22, scope: !1818, atomGroup: 8, atomRank: 1)
!1826 = !DILocation(line: 457, column: 5, scope: !1818)
!1827 = !DILocation(line: 458, column: 22, scope: !1816, atomGroup: 9, atomRank: 2)
!1828 = !DILocation(line: 458, column: 32, scope: !1816, atomGroup: 9, atomRank: 1)
!1829 = !DILocation(line: 458, column: 40, scope: !1816)
!1830 = !DILocation(line: 458, column: 46, scope: !1816)
!1831 = !DILocation(line: 458, column: 46, scope: !1816, atomGroup: 10, atomRank: 2)
!1832 = !DILocation(line: 458, column: 32, scope: !1816, atomGroup: 10, atomRank: 1)
!1833 = !DILocation(line: 459, column: 18, scope: !1834, atomGroup: 11, atomRank: 2)
!1834 = distinct !DILexicalBlock(scope: !1816, file: !95, line: 458, column: 57)
!1835 = !DILocation(line: 459, column: 18, scope: !1834, atomGroup: 11, atomRank: 1)
!1836 = !DILocation(line: 462, column: 21, scope: !1837, atomGroup: 201, atomRank: 1)
!1837 = distinct !DILexicalBlock(scope: !1784, file: !95, line: 462, column: 9)
!1838 = !DILocation(line: 462, column: 16, scope: !1837)
!1839 = !DILocation(line: 462, column: 9, scope: !1837)
!1840 = !DILocation(line: 462, column: 21, scope: !1837, atomGroup: 13, atomRank: 2)
!1841 = !DILocation(line: 462, column: 21, scope: !1837, atomGroup: 13, atomRank: 1)
!1842 = !DILocation(line: 463, column: 27, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1837, file: !95, line: 462, column: 29)
!1844 = !DILocation(line: 463, column: 44, scope: !1843)
!1845 = !DILocation(line: 463, column: 42, scope: !1843, atomGroup: 14, atomRank: 2)
!1846 = !DILocation(line: 463, column: 12, scope: !1843)
!1847 = !DILocation(line: 463, column: 25, scope: !1843, atomGroup: 14, atomRank: 1)
!1848 = !DILocation(line: 464, column: 27, scope: !1843)
!1849 = !DILocation(line: 464, column: 44, scope: !1843)
!1850 = !DILocation(line: 464, column: 42, scope: !1843, atomGroup: 15, atomRank: 2)
!1851 = !DILocation(line: 464, column: 9, scope: !1843)
!1852 = !DILocation(line: 464, column: 25, scope: !1843, atomGroup: 15, atomRank: 1)
!1853 = !DILocation(line: 465, column: 27, scope: !1843)
!1854 = !DILocation(line: 465, column: 44, scope: !1843)
!1855 = !DILocation(line: 465, column: 42, scope: !1843, atomGroup: 16, atomRank: 2)
!1856 = !DILocation(line: 465, column: 9, scope: !1843)
!1857 = !DILocation(line: 465, column: 25, scope: !1843, atomGroup: 16, atomRank: 1)
!1858 = !DILocation(line: 466, column: 32, scope: !1843)
!1859 = !DILocation(line: 466, column: 27, scope: !1843)
!1860 = !DILocation(line: 466, column: 44, scope: !1843)
!1861 = !DILocation(line: 466, column: 42, scope: !1843, atomGroup: 17, atomRank: 2)
!1862 = !DILocation(line: 466, column: 18, scope: !1843)
!1863 = !DILocation(line: 466, column: 25, scope: !1843, atomGroup: 17, atomRank: 1)
!1864 = !DILocation(line: 467, column: 27, scope: !1843)
!1865 = !DILocation(line: 467, column: 44, scope: !1843)
!1866 = !DILocation(line: 467, column: 42, scope: !1843, atomGroup: 18, atomRank: 2)
!1867 = !DILocation(line: 467, column: 9, scope: !1843)
!1868 = !DILocation(line: 467, column: 25, scope: !1843, atomGroup: 18, atomRank: 1)
!1869 = !DILocation(line: 468, column: 27, scope: !1843)
!1870 = !DILocation(line: 468, column: 44, scope: !1843)
!1871 = !DILocation(line: 468, column: 42, scope: !1843, atomGroup: 19, atomRank: 2)
!1872 = !DILocation(line: 468, column: 9, scope: !1843)
!1873 = !DILocation(line: 468, column: 25, scope: !1843, atomGroup: 19, atomRank: 1)
!1874 = !DILocation(line: 469, column: 32, scope: !1843)
!1875 = !DILocation(line: 469, column: 27, scope: !1843)
!1876 = !DILocation(line: 469, column: 44, scope: !1843)
!1877 = !DILocation(line: 469, column: 42, scope: !1843, atomGroup: 20, atomRank: 2)
!1878 = !DILocation(line: 469, column: 18, scope: !1843)
!1879 = !DILocation(line: 469, column: 25, scope: !1843, atomGroup: 20, atomRank: 1)
!1880 = !DILocation(line: 470, column: 27, scope: !1843)
!1881 = !DILocation(line: 470, column: 44, scope: !1843)
!1882 = !DILocation(line: 470, column: 42, scope: !1843, atomGroup: 21, atomRank: 2)
!1883 = !DILocation(line: 470, column: 9, scope: !1843)
!1884 = !DILocation(line: 470, column: 25, scope: !1843, atomGroup: 21, atomRank: 1)
!1885 = !DILocation(line: 471, column: 27, scope: !1843)
!1886 = !DILocation(line: 471, column: 44, scope: !1843)
!1887 = !DILocation(line: 471, column: 42, scope: !1843, atomGroup: 22, atomRank: 2)
!1888 = !DILocation(line: 471, column: 9, scope: !1843)
!1889 = !DILocation(line: 471, column: 25, scope: !1843, atomGroup: 22, atomRank: 1)
!1890 = !DILocation(line: 472, column: 32, scope: !1843)
!1891 = !DILocation(line: 472, column: 27, scope: !1843)
!1892 = !DILocation(line: 472, column: 44, scope: !1843)
!1893 = !DILocation(line: 472, column: 42, scope: !1843, atomGroup: 23, atomRank: 2)
!1894 = !DILocation(line: 472, column: 18, scope: !1843)
!1895 = !DILocation(line: 472, column: 25, scope: !1843, atomGroup: 23, atomRank: 1)
!1896 = !DILocation(line: 473, column: 27, scope: !1843)
!1897 = !DILocation(line: 473, column: 44, scope: !1843)
!1898 = !DILocation(line: 473, column: 42, scope: !1843, atomGroup: 24, atomRank: 2)
!1899 = !DILocation(line: 473, column: 9, scope: !1843)
!1900 = !DILocation(line: 473, column: 25, scope: !1843, atomGroup: 24, atomRank: 1)
!1901 = !DILocation(line: 474, column: 27, scope: !1843)
!1902 = !DILocation(line: 474, column: 44, scope: !1843)
!1903 = !DILocation(line: 474, column: 42, scope: !1843, atomGroup: 25, atomRank: 2)
!1904 = !DILocation(line: 474, column: 9, scope: !1843)
!1905 = !DILocation(line: 474, column: 25, scope: !1843, atomGroup: 25, atomRank: 1)
!1906 = !DILocation(line: 475, column: 27, scope: !1843)
!1907 = !DILocation(line: 475, column: 22, scope: !1843)
!1908 = !DILocation(line: 475, column: 34, scope: !1843)
!1909 = !DILocation(line: 475, column: 32, scope: !1843, atomGroup: 26, atomRank: 2)
!1910 = !DILocation(line: 475, column: 18, scope: !1843)
!1911 = !DILocation(line: 475, column: 20, scope: !1843, atomGroup: 26, atomRank: 1)
!1912 = !DILocation(line: 476, column: 27, scope: !1843)
!1913 = !DILocation(line: 476, column: 22, scope: !1843)
!1914 = !DILocation(line: 476, column: 34, scope: !1843)
!1915 = !DILocation(line: 476, column: 32, scope: !1843, atomGroup: 27, atomRank: 2)
!1916 = !DILocation(line: 476, column: 18, scope: !1843)
!1917 = !DILocation(line: 476, column: 20, scope: !1843, atomGroup: 27, atomRank: 1)
!1918 = !DILocation(line: 477, column: 27, scope: !1843)
!1919 = !DILocation(line: 477, column: 22, scope: !1843)
!1920 = !DILocation(line: 477, column: 34, scope: !1843)
!1921 = !DILocation(line: 477, column: 32, scope: !1843, atomGroup: 28, atomRank: 2)
!1922 = !DILocation(line: 477, column: 18, scope: !1843)
!1923 = !DILocation(line: 477, column: 20, scope: !1843, atomGroup: 28, atomRank: 1)
!1924 = !DILocation(line: 478, column: 27, scope: !1843)
!1925 = !DILocation(line: 478, column: 22, scope: !1843)
!1926 = !DILocation(line: 478, column: 34, scope: !1843)
!1927 = !DILocation(line: 478, column: 32, scope: !1843, atomGroup: 29, atomRank: 2)
!1928 = !DILocation(line: 478, column: 18, scope: !1843)
!1929 = !DILocation(line: 478, column: 20, scope: !1843, atomGroup: 29, atomRank: 1)
!1930 = !DILocation(line: 479, column: 27, scope: !1843)
!1931 = !DILocation(line: 479, column: 22, scope: !1843)
!1932 = !DILocation(line: 479, column: 34, scope: !1843)
!1933 = !DILocation(line: 479, column: 32, scope: !1843, atomGroup: 30, atomRank: 2)
!1934 = !DILocation(line: 479, column: 18, scope: !1843)
!1935 = !DILocation(line: 479, column: 20, scope: !1843, atomGroup: 30, atomRank: 1)
!1936 = !DILocation(line: 480, column: 27, scope: !1843)
!1937 = !DILocation(line: 480, column: 22, scope: !1843)
!1938 = !DILocation(line: 480, column: 34, scope: !1843)
!1939 = !DILocation(line: 480, column: 32, scope: !1843, atomGroup: 31, atomRank: 2)
!1940 = !DILocation(line: 480, column: 18, scope: !1843)
!1941 = !DILocation(line: 480, column: 20, scope: !1843, atomGroup: 31, atomRank: 1)
!1942 = !DILocation(line: 481, column: 27, scope: !1843)
!1943 = !DILocation(line: 481, column: 22, scope: !1843)
!1944 = !DILocation(line: 481, column: 34, scope: !1843)
!1945 = !DILocation(line: 481, column: 32, scope: !1843, atomGroup: 32, atomRank: 2)
!1946 = !DILocation(line: 481, column: 18, scope: !1843)
!1947 = !DILocation(line: 481, column: 20, scope: !1843, atomGroup: 32, atomRank: 1)
!1948 = !DILocation(line: 482, column: 27, scope: !1843)
!1949 = !DILocation(line: 482, column: 22, scope: !1843)
!1950 = !DILocation(line: 482, column: 34, scope: !1843)
!1951 = !DILocation(line: 482, column: 32, scope: !1843, atomGroup: 33, atomRank: 2)
!1952 = !DILocation(line: 482, column: 18, scope: !1843)
!1953 = !DILocation(line: 482, column: 20, scope: !1843, atomGroup: 33, atomRank: 1)
!1954 = !DILocation(line: 483, column: 27, scope: !1843)
!1955 = !DILocation(line: 483, column: 22, scope: !1843)
!1956 = !DILocation(line: 483, column: 34, scope: !1843)
!1957 = !DILocation(line: 483, column: 32, scope: !1843, atomGroup: 34, atomRank: 2)
!1958 = !DILocation(line: 483, column: 18, scope: !1843)
!1959 = !DILocation(line: 483, column: 20, scope: !1843, atomGroup: 34, atomRank: 1)
!1960 = !DILocation(line: 484, column: 27, scope: !1843)
!1961 = !DILocation(line: 484, column: 22, scope: !1843)
!1962 = !DILocation(line: 484, column: 34, scope: !1843)
!1963 = !DILocation(line: 484, column: 32, scope: !1843, atomGroup: 35, atomRank: 2)
!1964 = !DILocation(line: 484, column: 18, scope: !1843)
!1965 = !DILocation(line: 484, column: 20, scope: !1843, atomGroup: 35, atomRank: 1)
!1966 = !DILocation(line: 485, column: 27, scope: !1843)
!1967 = !DILocation(line: 485, column: 22, scope: !1843)
!1968 = !DILocation(line: 485, column: 34, scope: !1843)
!1969 = !DILocation(line: 485, column: 32, scope: !1843, atomGroup: 36, atomRank: 2)
!1970 = !DILocation(line: 485, column: 18, scope: !1843)
!1971 = !DILocation(line: 485, column: 20, scope: !1843, atomGroup: 36, atomRank: 1)
!1972 = !DILocation(line: 486, column: 34, scope: !1843)
!1973 = !DILocation(line: 486, column: 29, scope: !1843)
!1974 = !DILocation(line: 486, column: 48, scope: !1843)
!1975 = !DILocation(line: 486, column: 46, scope: !1843, atomGroup: 37, atomRank: 3)
!1976 = !DILocation(line: 486, column: 29, scope: !1843, atomGroup: 37, atomRank: 2)
!1977 = !DILocation(line: 486, column: 18, scope: !1843)
!1978 = !DILocation(line: 486, column: 27, scope: !1843, atomGroup: 37, atomRank: 1)
!1979 = !DILocation(line: 487, column: 31, scope: !1843)
!1980 = !DILocation(line: 487, column: 26, scope: !1843)
!1981 = !DILocation(line: 487, column: 42, scope: !1843)
!1982 = !DILocation(line: 487, column: 40, scope: !1843, atomGroup: 38, atomRank: 3)
!1983 = !DILocation(line: 487, column: 26, scope: !1843, atomGroup: 38, atomRank: 2)
!1984 = !DILocation(line: 487, column: 18, scope: !1843)
!1985 = !DILocation(line: 487, column: 24, scope: !1843, atomGroup: 38, atomRank: 1)
!1986 = !DILocation(line: 488, column: 32, scope: !1843)
!1987 = !DILocation(line: 488, column: 27, scope: !1843)
!1988 = !DILocation(line: 488, column: 44, scope: !1843)
!1989 = !DILocation(line: 488, column: 42, scope: !1843, atomGroup: 39, atomRank: 2)
!1990 = !DILocation(line: 488, column: 18, scope: !1843)
!1991 = !DILocation(line: 488, column: 25, scope: !1843, atomGroup: 39, atomRank: 1)
!1992 = !DILocation(line: 489, column: 27, scope: !1843)
!1993 = !DILocation(line: 489, column: 44, scope: !1843)
!1994 = !DILocation(line: 489, column: 42, scope: !1843, atomGroup: 40, atomRank: 2)
!1995 = !DILocation(line: 489, column: 9, scope: !1843)
!1996 = !DILocation(line: 489, column: 25, scope: !1843, atomGroup: 40, atomRank: 1)
!1997 = !DILocation(line: 490, column: 27, scope: !1843)
!1998 = !DILocation(line: 490, column: 44, scope: !1843)
!1999 = !DILocation(line: 490, column: 42, scope: !1843, atomGroup: 41, atomRank: 2)
!2000 = !DILocation(line: 490, column: 9, scope: !1843)
!2001 = !DILocation(line: 490, column: 25, scope: !1843, atomGroup: 41, atomRank: 1)
!2002 = !DILocation(line: 491, column: 32, scope: !1843)
!2003 = !DILocation(line: 491, column: 27, scope: !1843)
!2004 = !DILocation(line: 491, column: 44, scope: !1843)
!2005 = !DILocation(line: 491, column: 42, scope: !1843, atomGroup: 42, atomRank: 2)
!2006 = !DILocation(line: 491, column: 18, scope: !1843)
!2007 = !DILocation(line: 491, column: 25, scope: !1843, atomGroup: 42, atomRank: 1)
!2008 = !DILocation(line: 492, column: 27, scope: !1843)
!2009 = !DILocation(line: 492, column: 44, scope: !1843)
!2010 = !DILocation(line: 492, column: 42, scope: !1843, atomGroup: 43, atomRank: 2)
!2011 = !DILocation(line: 492, column: 9, scope: !1843)
!2012 = !DILocation(line: 492, column: 25, scope: !1843, atomGroup: 43, atomRank: 1)
!2013 = !DILocation(line: 493, column: 27, scope: !1843)
!2014 = !DILocation(line: 493, column: 44, scope: !1843)
!2015 = !DILocation(line: 493, column: 42, scope: !1843, atomGroup: 44, atomRank: 2)
!2016 = !DILocation(line: 493, column: 9, scope: !1843)
!2017 = !DILocation(line: 493, column: 25, scope: !1843, atomGroup: 44, atomRank: 1)
!2018 = !DILocation(line: 494, column: 32, scope: !1843)
!2019 = !DILocation(line: 494, column: 27, scope: !1843)
!2020 = !DILocation(line: 494, column: 44, scope: !1843)
!2021 = !DILocation(line: 494, column: 42, scope: !1843, atomGroup: 45, atomRank: 2)
!2022 = !DILocation(line: 494, column: 18, scope: !1843)
!2023 = !DILocation(line: 494, column: 25, scope: !1843, atomGroup: 45, atomRank: 1)
!2024 = !DILocation(line: 495, column: 27, scope: !1843)
!2025 = !DILocation(line: 495, column: 44, scope: !1843)
!2026 = !DILocation(line: 495, column: 42, scope: !1843, atomGroup: 46, atomRank: 2)
!2027 = !DILocation(line: 495, column: 9, scope: !1843)
!2028 = !DILocation(line: 495, column: 25, scope: !1843, atomGroup: 46, atomRank: 1)
!2029 = !DILocation(line: 496, column: 27, scope: !1843)
!2030 = !DILocation(line: 496, column: 44, scope: !1843)
!2031 = !DILocation(line: 496, column: 42, scope: !1843, atomGroup: 47, atomRank: 2)
!2032 = !DILocation(line: 496, column: 9, scope: !1843)
!2033 = !DILocation(line: 496, column: 25, scope: !1843, atomGroup: 47, atomRank: 1)
!2034 = !DILocation(line: 497, column: 32, scope: !1843)
!2035 = !DILocation(line: 497, column: 27, scope: !1843)
!2036 = !DILocation(line: 497, column: 44, scope: !1843)
!2037 = !DILocation(line: 497, column: 42, scope: !1843, atomGroup: 48, atomRank: 2)
!2038 = !DILocation(line: 497, column: 18, scope: !1843)
!2039 = !DILocation(line: 497, column: 25, scope: !1843, atomGroup: 48, atomRank: 1)
!2040 = !DILocation(line: 498, column: 27, scope: !1843)
!2041 = !DILocation(line: 498, column: 44, scope: !1843)
!2042 = !DILocation(line: 498, column: 42, scope: !1843, atomGroup: 49, atomRank: 2)
!2043 = !DILocation(line: 498, column: 9, scope: !1843)
!2044 = !DILocation(line: 498, column: 25, scope: !1843, atomGroup: 49, atomRank: 1)
!2045 = !DILocation(line: 499, column: 27, scope: !1843)
!2046 = !DILocation(line: 499, column: 44, scope: !1843)
!2047 = !DILocation(line: 499, column: 42, scope: !1843, atomGroup: 50, atomRank: 2)
!2048 = !DILocation(line: 499, column: 9, scope: !1843)
!2049 = !DILocation(line: 499, column: 25, scope: !1843, atomGroup: 50, atomRank: 1)
!2050 = !DILocation(line: 500, column: 32, scope: !1843)
!2051 = !DILocation(line: 500, column: 27, scope: !1843)
!2052 = !DILocation(line: 500, column: 44, scope: !1843)
!2053 = !DILocation(line: 500, column: 42, scope: !1843, atomGroup: 51, atomRank: 2)
!2054 = !DILocation(line: 500, column: 18, scope: !1843)
!2055 = !DILocation(line: 500, column: 25, scope: !1843, atomGroup: 51, atomRank: 1)
!2056 = !DILocation(line: 501, column: 27, scope: !1843)
!2057 = !DILocation(line: 501, column: 44, scope: !1843)
!2058 = !DILocation(line: 501, column: 42, scope: !1843, atomGroup: 52, atomRank: 2)
!2059 = !DILocation(line: 501, column: 9, scope: !1843)
!2060 = !DILocation(line: 501, column: 25, scope: !1843, atomGroup: 52, atomRank: 1)
!2061 = !DILocation(line: 502, column: 27, scope: !1843)
!2062 = !DILocation(line: 502, column: 44, scope: !1843)
!2063 = !DILocation(line: 502, column: 42, scope: !1843, atomGroup: 53, atomRank: 2)
!2064 = !DILocation(line: 502, column: 9, scope: !1843)
!2065 = !DILocation(line: 502, column: 25, scope: !1843, atomGroup: 53, atomRank: 1)
!2066 = !DILocation(line: 503, column: 32, scope: !1843)
!2067 = !DILocation(line: 503, column: 27, scope: !1843)
!2068 = !DILocation(line: 503, column: 44, scope: !1843)
!2069 = !DILocation(line: 503, column: 42, scope: !1843, atomGroup: 54, atomRank: 2)
!2070 = !DILocation(line: 503, column: 18, scope: !1843)
!2071 = !DILocation(line: 503, column: 25, scope: !1843, atomGroup: 54, atomRank: 1)
!2072 = !DILocation(line: 504, column: 27, scope: !1843)
!2073 = !DILocation(line: 504, column: 44, scope: !1843)
!2074 = !DILocation(line: 504, column: 42, scope: !1843, atomGroup: 55, atomRank: 2)
!2075 = !DILocation(line: 504, column: 9, scope: !1843)
!2076 = !DILocation(line: 504, column: 25, scope: !1843, atomGroup: 55, atomRank: 1)
!2077 = !DILocation(line: 505, column: 27, scope: !1843)
!2078 = !DILocation(line: 505, column: 22, scope: !1843)
!2079 = !DILocation(line: 505, column: 34, scope: !1843)
!2080 = !DILocation(line: 505, column: 32, scope: !1843, atomGroup: 56, atomRank: 2)
!2081 = !DILocation(line: 505, column: 18, scope: !1843)
!2082 = !DILocation(line: 505, column: 20, scope: !1843, atomGroup: 56, atomRank: 1)
!2083 = !DILocation(line: 506, column: 55, scope: !1843)
!2084 = !DILocation(line: 506, column: 18, scope: !1843)
!2085 = !DILocation(line: 506, column: 60, scope: !1843)
!2086 = !DILocation(line: 506, column: 59, scope: !1843)
!2087 = !DILocation(line: 506, column: 74, scope: !1843)
!2088 = !DILocation(line: 506, column: 73, scope: !1843)
!2089 = !DILocation(line: 506, column: 9, scope: !1843)
!2090 = !DILocation(line: 507, column: 55, scope: !1843)
!2091 = !DILocation(line: 507, column: 18, scope: !1843)
!2092 = !DILocation(line: 507, column: 66, scope: !1843)
!2093 = !DILocation(line: 507, column: 60, scope: !1843)
!2094 = !DILocation(line: 507, column: 59, scope: !1843)
!2095 = !DILocation(line: 507, column: 74, scope: !1843)
!2096 = !DILocation(line: 507, column: 73, scope: !1843)
!2097 = !DILocation(line: 507, column: 9, scope: !1843)
!2098 = !DILocation(line: 508, column: 55, scope: !1843)
!2099 = !DILocation(line: 508, column: 18, scope: !1843)
!2100 = !DILocation(line: 508, column: 66, scope: !1843)
!2101 = !DILocation(line: 508, column: 60, scope: !1843)
!2102 = !DILocation(line: 508, column: 59, scope: !1843)
!2103 = !DILocation(line: 508, column: 74, scope: !1843)
!2104 = !DILocation(line: 508, column: 73, scope: !1843)
!2105 = !DILocation(line: 508, column: 9, scope: !1843)
!2106 = !DILocation(line: 509, column: 55, scope: !1843)
!2107 = !DILocation(line: 509, column: 18, scope: !1843)
!2108 = !DILocation(line: 509, column: 66, scope: !1843)
!2109 = !DILocation(line: 509, column: 60, scope: !1843)
!2110 = !DILocation(line: 509, column: 59, scope: !1843)
!2111 = !DILocation(line: 509, column: 74, scope: !1843)
!2112 = !DILocation(line: 509, column: 73, scope: !1843)
!2113 = !DILocation(line: 509, column: 9, scope: !1843)
!2114 = !DILocation(line: 510, column: 29, scope: !1843)
!2115 = !DILocation(line: 510, column: 23, scope: !1843)
!2116 = !DILocation(line: 510, column: 37, scope: !1843)
!2117 = !DILocation(line: 510, column: 35, scope: !1843, atomGroup: 57, atomRank: 2)
!2118 = !DILocation(line: 510, column: 18, scope: !1843)
!2119 = !DILocation(line: 510, column: 21, scope: !1843, atomGroup: 57, atomRank: 1)
!2120 = !DILocation(line: 511, column: 29, scope: !1843)
!2121 = !DILocation(line: 511, column: 23, scope: !1843)
!2122 = !DILocation(line: 511, column: 37, scope: !1843)
!2123 = !DILocation(line: 511, column: 35, scope: !1843, atomGroup: 58, atomRank: 2)
!2124 = !DILocation(line: 511, column: 18, scope: !1843)
!2125 = !DILocation(line: 511, column: 21, scope: !1843, atomGroup: 58, atomRank: 1)
!2126 = !DILocation(line: 512, column: 30, scope: !1843)
!2127 = !DILocation(line: 512, column: 24, scope: !1843)
!2128 = !DILocation(line: 512, column: 43, scope: !1843)
!2129 = !DILocation(line: 512, column: 41, scope: !1843, atomGroup: 59, atomRank: 2)
!2130 = !DILocation(line: 512, column: 18, scope: !1843)
!2131 = !DILocation(line: 512, column: 22, scope: !1843, atomGroup: 59, atomRank: 1)
!2132 = !DILocation(line: 513, column: 30, scope: !1843)
!2133 = !DILocation(line: 513, column: 24, scope: !1843)
!2134 = !DILocation(line: 513, column: 43, scope: !1843)
!2135 = !DILocation(line: 513, column: 41, scope: !1843, atomGroup: 60, atomRank: 2)
!2136 = !DILocation(line: 513, column: 18, scope: !1843)
!2137 = !DILocation(line: 513, column: 22, scope: !1843, atomGroup: 60, atomRank: 1)
!2138 = !DILocation(line: 514, column: 30, scope: !1843)
!2139 = !DILocation(line: 514, column: 24, scope: !1843)
!2140 = !DILocation(line: 514, column: 43, scope: !1843)
!2141 = !DILocation(line: 514, column: 41, scope: !1843, atomGroup: 61, atomRank: 2)
!2142 = !DILocation(line: 514, column: 18, scope: !1843)
!2143 = !DILocation(line: 514, column: 22, scope: !1843, atomGroup: 61, atomRank: 1)
!2144 = !DILocation(line: 515, column: 24, scope: !1843)
!2145 = !DILocation(line: 515, column: 43, scope: !1843)
!2146 = !DILocation(line: 515, column: 41, scope: !1843, atomGroup: 62, atomRank: 2)
!2147 = !DILocation(line: 515, column: 18, scope: !1843)
!2148 = !DILocation(line: 515, column: 22, scope: !1843, atomGroup: 62, atomRank: 1)
!2149 = !DILocation(line: 516, column: 24, scope: !1843)
!2150 = !DILocation(line: 516, column: 43, scope: !1843)
!2151 = !DILocation(line: 516, column: 41, scope: !1843, atomGroup: 63, atomRank: 2)
!2152 = !DILocation(line: 516, column: 18, scope: !1843)
!2153 = !DILocation(line: 516, column: 22, scope: !1843, atomGroup: 63, atomRank: 1)
!2154 = !DILocation(line: 517, column: 24, scope: !1843)
!2155 = !DILocation(line: 517, column: 43, scope: !1843)
!2156 = !DILocation(line: 517, column: 41, scope: !1843, atomGroup: 64, atomRank: 2)
!2157 = !DILocation(line: 517, column: 18, scope: !1843)
!2158 = !DILocation(line: 517, column: 22, scope: !1843, atomGroup: 64, atomRank: 1)
!2159 = !DILocation(line: 518, column: 29, scope: !1843)
!2160 = !DILocation(line: 518, column: 23, scope: !1843)
!2161 = !DILocation(line: 518, column: 36, scope: !1843)
!2162 = !DILocation(line: 518, column: 34, scope: !1843, atomGroup: 65, atomRank: 2)
!2163 = !DILocation(line: 518, column: 18, scope: !1843)
!2164 = !DILocation(line: 518, column: 21, scope: !1843, atomGroup: 65, atomRank: 1)
!2165 = !DILocation(line: 519, column: 5, scope: !1843)
!2166 = !DILocation(line: 520, column: 1, scope: !1784, atomGroup: 66, atomRank: 1)
!2167 = !DISubprogram(name: "Vec4_Sub", scope: !95, file: !95, line: 22, type: !949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2168 = distinct !DISubprogram(name: "EftQuad_Animate", scope: !95, file: !95, line: 524, type: !1785, scopeLine: 524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2169, keyInstructions: true)
!2169 = !{!2170, !2171, !2172, !2173, !2174, !2175, !2176}
!2170 = !DILocalVariable(name: "task", arg: 1, scope: !2168, file: !95, line: 524, type: !1787)
!2171 = !DILocalVariable(name: "tmp", scope: !2168, file: !95, line: 525, type: !11)
!2172 = !DILocalVariable(name: "k", scope: !2168, file: !95, line: 526, type: !6)
!2173 = !DILocalVariable(name: "w", scope: !2168, file: !95, line: 527, type: !1801)
!2174 = !DILocalVariable(name: "def", scope: !2168, file: !95, line: 528, type: !103)
!2175 = !DILocalVariable(name: "def2", scope: !2168, file: !95, line: 529, type: !173)
!2176 = !DILocalVariable(name: "t", scope: !2168, file: !95, line: 530, type: !19)
!2177 = distinct !DIAssignID()
!2178 = !DILocation(line: 0, scope: !2168)
!2179 = !DILocation(line: 525, column: 5, scope: !2168)
!2180 = !DILocation(line: 527, column: 44, scope: !2168)
!2181 = !DILocation(line: 527, column: 44, scope: !2168, atomGroup: 1, atomRank: 2)
!2182 = !DILocation(line: 528, column: 42, scope: !2168, atomGroup: 2, atomRank: 2)
!2183 = !DILocation(line: 533, column: 15, scope: !2168)
!2184 = !DILocation(line: 533, column: 15, scope: !2168, atomGroup: 4, atomRank: 2)
!2185 = !DILocation(line: 534, column: 5, scope: !2168)
!2186 = !DILocation(line: 535, column: 14, scope: !2187)
!2187 = distinct !DILexicalBlock(scope: !2168, file: !95, line: 535, column: 9)
!2188 = !DILocation(line: 535, column: 20, scope: !2187)
!2189 = !DILocation(line: 535, column: 20, scope: !2187, atomGroup: 5, atomRank: 2)
!2190 = !DILocation(line: 0, scope: !2187)
!2191 = !DILocation(line: 535, column: 9, scope: !2187, atomGroup: 5, atomRank: 1)
!2192 = !DILocation(line: 536, column: 20, scope: !2193, atomGroup: 6, atomRank: 2)
!2193 = distinct !DILexicalBlock(scope: !2187, file: !95, line: 535, column: 31)
!2194 = !DILocation(line: 537, column: 5, scope: !2193)
!2195 = !DILocation(line: 539, column: 21, scope: !2196)
!2196 = distinct !DILexicalBlock(scope: !2187, file: !95, line: 537, column: 12)
!2197 = !DILocation(line: 539, column: 43, scope: !2196)
!2198 = !DILocation(line: 539, column: 51, scope: !2196)
!2199 = !DILocation(line: 539, column: 37, scope: !2196, atomGroup: 8, atomRank: 2)
!2200 = !DILocation(line: 541, column: 21, scope: !2168)
!2201 = !DILocation(line: 541, column: 41, scope: !2168)
!2202 = !DILocation(line: 541, column: 38, scope: !2168)
!2203 = !DILocation(line: 541, column: 54, scope: !2168)
!2204 = !DILocation(line: 541, column: 36, scope: !2168, atomGroup: 9, atomRank: 2)
!2205 = !DILocation(line: 541, column: 8, scope: !2168)
!2206 = !DILocation(line: 541, column: 19, scope: !2168, atomGroup: 9, atomRank: 1)
!2207 = !DILocation(line: 542, column: 21, scope: !2168)
!2208 = !DILocation(line: 542, column: 38, scope: !2168)
!2209 = !DILocation(line: 542, column: 54, scope: !2168)
!2210 = !DILocation(line: 542, column: 36, scope: !2168, atomGroup: 10, atomRank: 2)
!2211 = !DILocation(line: 542, column: 5, scope: !2168)
!2212 = !DILocation(line: 542, column: 19, scope: !2168, atomGroup: 10, atomRank: 1)
!2213 = !DILocation(line: 543, column: 21, scope: !2168)
!2214 = !DILocation(line: 543, column: 38, scope: !2168)
!2215 = !DILocation(line: 543, column: 54, scope: !2168)
!2216 = !DILocation(line: 543, column: 36, scope: !2168, atomGroup: 11, atomRank: 2)
!2217 = !DILocation(line: 543, column: 5, scope: !2168)
!2218 = !DILocation(line: 543, column: 19, scope: !2168, atomGroup: 11, atomRank: 1)
!2219 = !DILocation(line: 544, column: 26, scope: !2168)
!2220 = !DILocation(line: 544, column: 21, scope: !2168)
!2221 = !DILocation(line: 544, column: 47, scope: !2168)
!2222 = !DILocation(line: 544, column: 38, scope: !2168)
!2223 = !DILocation(line: 544, column: 54, scope: !2168)
!2224 = !DILocation(line: 544, column: 36, scope: !2168, atomGroup: 12, atomRank: 2)
!2225 = !DILocation(line: 544, column: 12, scope: !2168)
!2226 = !DILocation(line: 544, column: 19, scope: !2168, atomGroup: 12, atomRank: 1)
!2227 = !DILocation(line: 545, column: 21, scope: !2168)
!2228 = !DILocation(line: 545, column: 38, scope: !2168)
!2229 = !DILocation(line: 545, column: 54, scope: !2168)
!2230 = !DILocation(line: 545, column: 36, scope: !2168, atomGroup: 13, atomRank: 2)
!2231 = !DILocation(line: 545, column: 5, scope: !2168)
!2232 = !DILocation(line: 545, column: 19, scope: !2168, atomGroup: 13, atomRank: 1)
!2233 = !DILocation(line: 546, column: 21, scope: !2168)
!2234 = !DILocation(line: 546, column: 38, scope: !2168)
!2235 = !DILocation(line: 546, column: 54, scope: !2168)
!2236 = !DILocation(line: 546, column: 36, scope: !2168, atomGroup: 14, atomRank: 2)
!2237 = !DILocation(line: 546, column: 5, scope: !2168)
!2238 = !DILocation(line: 546, column: 19, scope: !2168, atomGroup: 14, atomRank: 1)
!2239 = !DILocation(line: 547, column: 26, scope: !2168)
!2240 = !DILocation(line: 547, column: 21, scope: !2168)
!2241 = !DILocation(line: 547, column: 47, scope: !2168)
!2242 = !DILocation(line: 547, column: 38, scope: !2168)
!2243 = !DILocation(line: 547, column: 54, scope: !2168)
!2244 = !DILocation(line: 547, column: 36, scope: !2168, atomGroup: 15, atomRank: 2)
!2245 = !DILocation(line: 547, column: 12, scope: !2168)
!2246 = !DILocation(line: 547, column: 19, scope: !2168, atomGroup: 15, atomRank: 1)
!2247 = !DILocation(line: 548, column: 21, scope: !2168)
!2248 = !DILocation(line: 548, column: 38, scope: !2168)
!2249 = !DILocation(line: 548, column: 54, scope: !2168)
!2250 = !DILocation(line: 548, column: 36, scope: !2168, atomGroup: 16, atomRank: 2)
!2251 = !DILocation(line: 548, column: 5, scope: !2168)
!2252 = !DILocation(line: 548, column: 19, scope: !2168, atomGroup: 16, atomRank: 1)
!2253 = !DILocation(line: 549, column: 21, scope: !2168)
!2254 = !DILocation(line: 549, column: 38, scope: !2168)
!2255 = !DILocation(line: 549, column: 54, scope: !2168)
!2256 = !DILocation(line: 549, column: 36, scope: !2168, atomGroup: 17, atomRank: 2)
!2257 = !DILocation(line: 549, column: 5, scope: !2168)
!2258 = !DILocation(line: 549, column: 19, scope: !2168, atomGroup: 17, atomRank: 1)
!2259 = !DILocation(line: 550, column: 26, scope: !2168)
!2260 = !DILocation(line: 550, column: 21, scope: !2168)
!2261 = !DILocation(line: 550, column: 47, scope: !2168)
!2262 = !DILocation(line: 550, column: 38, scope: !2168)
!2263 = !DILocation(line: 550, column: 54, scope: !2168)
!2264 = !DILocation(line: 550, column: 36, scope: !2168, atomGroup: 18, atomRank: 2)
!2265 = !DILocation(line: 550, column: 12, scope: !2168)
!2266 = !DILocation(line: 550, column: 19, scope: !2168, atomGroup: 18, atomRank: 1)
!2267 = !DILocation(line: 551, column: 21, scope: !2168)
!2268 = !DILocation(line: 551, column: 36, scope: !2168, atomGroup: 19, atomRank: 2)
!2269 = !DILocation(line: 551, column: 5, scope: !2168)
!2270 = !DILocation(line: 551, column: 19, scope: !2168, atomGroup: 19, atomRank: 1)
!2271 = !DILocation(line: 552, column: 21, scope: !2168)
!2272 = !DILocation(line: 552, column: 36, scope: !2168, atomGroup: 20, atomRank: 2)
!2273 = !DILocation(line: 552, column: 5, scope: !2168)
!2274 = !DILocation(line: 552, column: 19, scope: !2168, atomGroup: 20, atomRank: 1)
!2275 = !DILocation(line: 553, column: 21, scope: !2168)
!2276 = !DILocation(line: 553, column: 16, scope: !2168)
!2277 = !DILocation(line: 553, column: 37, scope: !2168)
!2278 = !DILocation(line: 553, column: 39, scope: !2168)
!2279 = !DILocation(line: 553, column: 26, scope: !2168, atomGroup: 21, atomRank: 2)
!2280 = !DILocation(line: 553, column: 12, scope: !2168)
!2281 = !DILocation(line: 553, column: 14, scope: !2168, atomGroup: 21, atomRank: 1)
!2282 = !DILocation(line: 554, column: 21, scope: !2168)
!2283 = !DILocation(line: 554, column: 16, scope: !2168)
!2284 = !DILocation(line: 554, column: 37, scope: !2168)
!2285 = !DILocation(line: 554, column: 39, scope: !2168)
!2286 = !DILocation(line: 554, column: 26, scope: !2168, atomGroup: 22, atomRank: 2)
!2287 = !DILocation(line: 554, column: 12, scope: !2168)
!2288 = !DILocation(line: 554, column: 14, scope: !2168, atomGroup: 22, atomRank: 1)
!2289 = !DILocation(line: 555, column: 21, scope: !2168)
!2290 = !DILocation(line: 555, column: 16, scope: !2168)
!2291 = !DILocation(line: 555, column: 37, scope: !2168)
!2292 = !DILocation(line: 555, column: 39, scope: !2168)
!2293 = !DILocation(line: 555, column: 26, scope: !2168, atomGroup: 23, atomRank: 2)
!2294 = !DILocation(line: 555, column: 12, scope: !2168)
!2295 = !DILocation(line: 555, column: 14, scope: !2168, atomGroup: 23, atomRank: 1)
!2296 = !DILocation(line: 556, column: 21, scope: !2168)
!2297 = !DILocation(line: 556, column: 16, scope: !2168)
!2298 = !DILocation(line: 556, column: 37, scope: !2168)
!2299 = !DILocation(line: 556, column: 39, scope: !2168)
!2300 = !DILocation(line: 556, column: 26, scope: !2168, atomGroup: 24, atomRank: 2)
!2301 = !DILocation(line: 556, column: 12, scope: !2168)
!2302 = !DILocation(line: 556, column: 14, scope: !2168, atomGroup: 24, atomRank: 1)
!2303 = !DILocation(line: 557, column: 21, scope: !2168)
!2304 = !DILocation(line: 557, column: 16, scope: !2168)
!2305 = !DILocation(line: 557, column: 37, scope: !2168)
!2306 = !DILocation(line: 557, column: 39, scope: !2168)
!2307 = !DILocation(line: 557, column: 26, scope: !2168, atomGroup: 25, atomRank: 2)
!2308 = !DILocation(line: 557, column: 12, scope: !2168)
!2309 = !DILocation(line: 557, column: 14, scope: !2168, atomGroup: 25, atomRank: 1)
!2310 = !DILocation(line: 558, column: 21, scope: !2168)
!2311 = !DILocation(line: 558, column: 16, scope: !2168)
!2312 = !DILocation(line: 558, column: 37, scope: !2168)
!2313 = !DILocation(line: 558, column: 39, scope: !2168)
!2314 = !DILocation(line: 558, column: 26, scope: !2168, atomGroup: 26, atomRank: 2)
!2315 = !DILocation(line: 558, column: 12, scope: !2168)
!2316 = !DILocation(line: 558, column: 14, scope: !2168, atomGroup: 26, atomRank: 1)
!2317 = !DILocation(line: 559, column: 26, scope: !2168)
!2318 = !DILocation(line: 559, column: 21, scope: !2168)
!2319 = !DILocation(line: 559, column: 47, scope: !2168)
!2320 = !DILocation(line: 559, column: 38, scope: !2168)
!2321 = !DILocation(line: 559, column: 54, scope: !2168)
!2322 = !DILocation(line: 559, column: 36, scope: !2168, atomGroup: 27, atomRank: 2)
!2323 = !DILocation(line: 559, column: 12, scope: !2168)
!2324 = !DILocation(line: 559, column: 19, scope: !2168, atomGroup: 27, atomRank: 1)
!2325 = !DILocation(line: 560, column: 21, scope: !2168)
!2326 = !DILocation(line: 560, column: 38, scope: !2168)
!2327 = !DILocation(line: 560, column: 54, scope: !2168)
!2328 = !DILocation(line: 560, column: 36, scope: !2168, atomGroup: 28, atomRank: 2)
!2329 = !DILocation(line: 560, column: 5, scope: !2168)
!2330 = !DILocation(line: 560, column: 19, scope: !2168, atomGroup: 28, atomRank: 1)
!2331 = !DILocation(line: 561, column: 21, scope: !2168)
!2332 = !DILocation(line: 561, column: 38, scope: !2168)
!2333 = !DILocation(line: 561, column: 54, scope: !2168)
!2334 = !DILocation(line: 561, column: 36, scope: !2168, atomGroup: 29, atomRank: 2)
!2335 = !DILocation(line: 561, column: 5, scope: !2168)
!2336 = !DILocation(line: 561, column: 19, scope: !2168, atomGroup: 29, atomRank: 1)
!2337 = !DILocation(line: 562, column: 26, scope: !2168)
!2338 = !DILocation(line: 562, column: 21, scope: !2168)
!2339 = !DILocation(line: 562, column: 47, scope: !2168)
!2340 = !DILocation(line: 562, column: 38, scope: !2168)
!2341 = !DILocation(line: 562, column: 54, scope: !2168)
!2342 = !DILocation(line: 562, column: 36, scope: !2168, atomGroup: 30, atomRank: 2)
!2343 = !DILocation(line: 562, column: 12, scope: !2168)
!2344 = !DILocation(line: 562, column: 19, scope: !2168, atomGroup: 30, atomRank: 1)
!2345 = !DILocation(line: 563, column: 21, scope: !2168)
!2346 = !DILocation(line: 563, column: 38, scope: !2168)
!2347 = !DILocation(line: 563, column: 54, scope: !2168)
!2348 = !DILocation(line: 563, column: 36, scope: !2168, atomGroup: 31, atomRank: 2)
!2349 = !DILocation(line: 563, column: 5, scope: !2168)
!2350 = !DILocation(line: 563, column: 19, scope: !2168, atomGroup: 31, atomRank: 1)
!2351 = !DILocation(line: 564, column: 21, scope: !2168)
!2352 = !DILocation(line: 564, column: 38, scope: !2168)
!2353 = !DILocation(line: 564, column: 54, scope: !2168)
!2354 = !DILocation(line: 564, column: 36, scope: !2168, atomGroup: 32, atomRank: 2)
!2355 = !DILocation(line: 564, column: 5, scope: !2168)
!2356 = !DILocation(line: 564, column: 19, scope: !2168, atomGroup: 32, atomRank: 1)
!2357 = !DILocation(line: 565, column: 26, scope: !2168)
!2358 = !DILocation(line: 565, column: 21, scope: !2168)
!2359 = !DILocation(line: 565, column: 47, scope: !2168)
!2360 = !DILocation(line: 565, column: 38, scope: !2168)
!2361 = !DILocation(line: 565, column: 54, scope: !2168)
!2362 = !DILocation(line: 565, column: 36, scope: !2168, atomGroup: 33, atomRank: 2)
!2363 = !DILocation(line: 565, column: 12, scope: !2168)
!2364 = !DILocation(line: 565, column: 19, scope: !2168, atomGroup: 33, atomRank: 1)
!2365 = !DILocation(line: 566, column: 21, scope: !2168)
!2366 = !DILocation(line: 566, column: 38, scope: !2168)
!2367 = !DILocation(line: 566, column: 54, scope: !2168)
!2368 = !DILocation(line: 566, column: 36, scope: !2168, atomGroup: 34, atomRank: 2)
!2369 = !DILocation(line: 566, column: 5, scope: !2168)
!2370 = !DILocation(line: 566, column: 19, scope: !2168, atomGroup: 34, atomRank: 1)
!2371 = !DILocation(line: 567, column: 21, scope: !2168)
!2372 = !DILocation(line: 567, column: 38, scope: !2168)
!2373 = !DILocation(line: 567, column: 54, scope: !2168)
!2374 = !DILocation(line: 567, column: 36, scope: !2168, atomGroup: 35, atomRank: 2)
!2375 = !DILocation(line: 567, column: 5, scope: !2168)
!2376 = !DILocation(line: 567, column: 19, scope: !2168, atomGroup: 35, atomRank: 1)
!2377 = !DILocation(line: 568, column: 26, scope: !2168)
!2378 = !DILocation(line: 568, column: 21, scope: !2168)
!2379 = !DILocation(line: 568, column: 47, scope: !2168)
!2380 = !DILocation(line: 568, column: 38, scope: !2168)
!2381 = !DILocation(line: 568, column: 54, scope: !2168)
!2382 = !DILocation(line: 568, column: 36, scope: !2168, atomGroup: 36, atomRank: 2)
!2383 = !DILocation(line: 568, column: 12, scope: !2168)
!2384 = !DILocation(line: 568, column: 19, scope: !2168, atomGroup: 36, atomRank: 1)
!2385 = !DILocation(line: 569, column: 21, scope: !2168)
!2386 = !DILocation(line: 569, column: 38, scope: !2168)
!2387 = !DILocation(line: 569, column: 54, scope: !2168)
!2388 = !DILocation(line: 569, column: 36, scope: !2168, atomGroup: 37, atomRank: 2)
!2389 = !DILocation(line: 569, column: 5, scope: !2168)
!2390 = !DILocation(line: 569, column: 19, scope: !2168, atomGroup: 37, atomRank: 1)
!2391 = !DILocation(line: 570, column: 21, scope: !2168)
!2392 = !DILocation(line: 570, column: 38, scope: !2168)
!2393 = !DILocation(line: 570, column: 54, scope: !2168)
!2394 = !DILocation(line: 570, column: 36, scope: !2168, atomGroup: 38, atomRank: 2)
!2395 = !DILocation(line: 570, column: 5, scope: !2168)
!2396 = !DILocation(line: 570, column: 19, scope: !2168, atomGroup: 38, atomRank: 1)
!2397 = !DILocation(line: 571, column: 26, scope: !2168)
!2398 = !DILocation(line: 571, column: 21, scope: !2168)
!2399 = !DILocation(line: 571, column: 47, scope: !2168)
!2400 = !DILocation(line: 571, column: 38, scope: !2168)
!2401 = !DILocation(line: 571, column: 54, scope: !2168)
!2402 = !DILocation(line: 571, column: 36, scope: !2168, atomGroup: 39, atomRank: 2)
!2403 = !DILocation(line: 571, column: 12, scope: !2168)
!2404 = !DILocation(line: 571, column: 19, scope: !2168, atomGroup: 39, atomRank: 1)
!2405 = !DILocation(line: 572, column: 21, scope: !2168)
!2406 = !DILocation(line: 572, column: 38, scope: !2168)
!2407 = !DILocation(line: 572, column: 54, scope: !2168)
!2408 = !DILocation(line: 572, column: 36, scope: !2168, atomGroup: 40, atomRank: 2)
!2409 = !DILocation(line: 572, column: 5, scope: !2168)
!2410 = !DILocation(line: 572, column: 19, scope: !2168, atomGroup: 40, atomRank: 1)
!2411 = !DILocation(line: 573, column: 21, scope: !2168)
!2412 = !DILocation(line: 573, column: 38, scope: !2168)
!2413 = !DILocation(line: 573, column: 54, scope: !2168)
!2414 = !DILocation(line: 573, column: 36, scope: !2168, atomGroup: 41, atomRank: 2)
!2415 = !DILocation(line: 573, column: 5, scope: !2168)
!2416 = !DILocation(line: 573, column: 19, scope: !2168, atomGroup: 41, atomRank: 1)
!2417 = !DILocation(line: 574, column: 26, scope: !2168)
!2418 = !DILocation(line: 574, column: 21, scope: !2168)
!2419 = !DILocation(line: 574, column: 47, scope: !2168)
!2420 = !DILocation(line: 574, column: 38, scope: !2168)
!2421 = !DILocation(line: 574, column: 54, scope: !2168)
!2422 = !DILocation(line: 574, column: 36, scope: !2168, atomGroup: 42, atomRank: 2)
!2423 = !DILocation(line: 574, column: 12, scope: !2168)
!2424 = !DILocation(line: 574, column: 19, scope: !2168, atomGroup: 42, atomRank: 1)
!2425 = !DILocation(line: 575, column: 21, scope: !2168)
!2426 = !DILocation(line: 575, column: 38, scope: !2168)
!2427 = !DILocation(line: 575, column: 54, scope: !2168)
!2428 = !DILocation(line: 575, column: 36, scope: !2168, atomGroup: 43, atomRank: 2)
!2429 = !DILocation(line: 575, column: 5, scope: !2168)
!2430 = !DILocation(line: 575, column: 19, scope: !2168, atomGroup: 43, atomRank: 1)
!2431 = !DILocation(line: 576, column: 21, scope: !2168)
!2432 = !DILocation(line: 576, column: 16, scope: !2168)
!2433 = !DILocation(line: 576, column: 37, scope: !2168)
!2434 = !DILocation(line: 576, column: 39, scope: !2168)
!2435 = !DILocation(line: 576, column: 26, scope: !2168, atomGroup: 44, atomRank: 2)
!2436 = !DILocation(line: 576, column: 12, scope: !2168)
!2437 = !DILocation(line: 576, column: 14, scope: !2168, atomGroup: 44, atomRank: 1)
!2438 = !DILocation(line: 577, column: 21, scope: !2168)
!2439 = !DILocation(line: 577, column: 16, scope: !2168)
!2440 = !DILocation(line: 577, column: 37, scope: !2168)
!2441 = !DILocation(line: 577, column: 39, scope: !2168)
!2442 = !DILocation(line: 577, column: 26, scope: !2168, atomGroup: 45, atomRank: 2)
!2443 = !DILocation(line: 577, column: 12, scope: !2168)
!2444 = !DILocation(line: 577, column: 14, scope: !2168, atomGroup: 45, atomRank: 1)
!2445 = !DILocation(line: 578, column: 21, scope: !2168)
!2446 = !DILocation(line: 578, column: 16, scope: !2168)
!2447 = !DILocation(line: 578, column: 37, scope: !2168)
!2448 = !DILocation(line: 578, column: 39, scope: !2168)
!2449 = !DILocation(line: 578, column: 26, scope: !2168, atomGroup: 46, atomRank: 2)
!2450 = !DILocation(line: 578, column: 12, scope: !2168)
!2451 = !DILocation(line: 578, column: 14, scope: !2168, atomGroup: 46, atomRank: 1)
!2452 = !DILocation(line: 579, column: 21, scope: !2168)
!2453 = !DILocation(line: 579, column: 16, scope: !2168)
!2454 = !DILocation(line: 579, column: 37, scope: !2168)
!2455 = !DILocation(line: 579, column: 39, scope: !2168)
!2456 = !DILocation(line: 579, column: 26, scope: !2168, atomGroup: 47, atomRank: 2)
!2457 = !DILocation(line: 579, column: 12, scope: !2168)
!2458 = !DILocation(line: 579, column: 14, scope: !2168, atomGroup: 47, atomRank: 1)
!2459 = !DILocation(line: 580, column: 21, scope: !2168)
!2460 = !DILocation(line: 580, column: 16, scope: !2168)
!2461 = !DILocation(line: 580, column: 37, scope: !2168)
!2462 = !DILocation(line: 580, column: 39, scope: !2168)
!2463 = !DILocation(line: 580, column: 26, scope: !2168, atomGroup: 48, atomRank: 2)
!2464 = !DILocation(line: 580, column: 12, scope: !2168)
!2465 = !DILocation(line: 580, column: 14, scope: !2168, atomGroup: 48, atomRank: 1)
!2466 = !DILocation(line: 581, column: 25, scope: !2168)
!2467 = !DILocation(line: 581, column: 20, scope: !2168)
!2468 = !DILocation(line: 581, column: 45, scope: !2168)
!2469 = !DILocation(line: 581, column: 51, scope: !2168)
!2470 = !DILocation(line: 581, column: 34, scope: !2168, atomGroup: 49, atomRank: 2)
!2471 = !DILocation(line: 581, column: 12, scope: !2168)
!2472 = !DILocation(line: 581, column: 18, scope: !2168, atomGroup: 49, atomRank: 1)
!2473 = !DILocation(line: 582, column: 28, scope: !2168)
!2474 = !DILocation(line: 582, column: 23, scope: !2168)
!2475 = !DILocation(line: 582, column: 51, scope: !2168)
!2476 = !DILocation(line: 582, column: 60, scope: !2168)
!2477 = !DILocation(line: 582, column: 40, scope: !2168, atomGroup: 50, atomRank: 2)
!2478 = !DILocation(line: 582, column: 12, scope: !2168)
!2479 = !DILocation(line: 582, column: 21, scope: !2168, atomGroup: 50, atomRank: 1)
!2480 = !DILocation(line: 583, column: 21, scope: !2168)
!2481 = !DILocation(line: 583, column: 16, scope: !2168)
!2482 = !DILocation(line: 583, column: 37, scope: !2168)
!2483 = !DILocation(line: 583, column: 39, scope: !2168)
!2484 = !DILocation(line: 583, column: 26, scope: !2168, atomGroup: 51, atomRank: 2)
!2485 = !DILocation(line: 583, column: 12, scope: !2168)
!2486 = !DILocation(line: 583, column: 14, scope: !2168, atomGroup: 51, atomRank: 1)
!2487 = !DILocation(line: 584, column: 23, scope: !2168)
!2488 = !DILocation(line: 584, column: 17, scope: !2168)
!2489 = !DILocation(line: 584, column: 40, scope: !2168)
!2490 = !DILocation(line: 584, column: 43, scope: !2168)
!2491 = !DILocation(line: 584, column: 29, scope: !2168, atomGroup: 52, atomRank: 2)
!2492 = !DILocation(line: 584, column: 12, scope: !2168)
!2493 = !DILocation(line: 584, column: 15, scope: !2168, atomGroup: 52, atomRank: 1)
!2494 = !DILocation(line: 585, column: 23, scope: !2168)
!2495 = !DILocation(line: 585, column: 17, scope: !2168)
!2496 = !DILocation(line: 585, column: 40, scope: !2168)
!2497 = !DILocation(line: 585, column: 43, scope: !2168)
!2498 = !DILocation(line: 585, column: 29, scope: !2168, atomGroup: 53, atomRank: 2)
!2499 = !DILocation(line: 585, column: 12, scope: !2168)
!2500 = !DILocation(line: 585, column: 15, scope: !2168, atomGroup: 53, atomRank: 1)
!2501 = !DILocation(line: 586, column: 24, scope: !2168)
!2502 = !DILocation(line: 586, column: 18, scope: !2168)
!2503 = !DILocation(line: 586, column: 46, scope: !2168)
!2504 = !DILocation(line: 586, column: 50, scope: !2168)
!2505 = !DILocation(line: 586, column: 35, scope: !2168, atomGroup: 54, atomRank: 2)
!2506 = !DILocation(line: 586, column: 12, scope: !2168)
!2507 = !DILocation(line: 586, column: 16, scope: !2168, atomGroup: 54, atomRank: 1)
!2508 = !DILocation(line: 587, column: 24, scope: !2168)
!2509 = !DILocation(line: 587, column: 18, scope: !2168)
!2510 = !DILocation(line: 587, column: 46, scope: !2168)
!2511 = !DILocation(line: 587, column: 50, scope: !2168)
!2512 = !DILocation(line: 587, column: 35, scope: !2168, atomGroup: 55, atomRank: 2)
!2513 = !DILocation(line: 587, column: 12, scope: !2168)
!2514 = !DILocation(line: 587, column: 16, scope: !2168, atomGroup: 55, atomRank: 1)
!2515 = !DILocation(line: 588, column: 24, scope: !2168)
!2516 = !DILocation(line: 588, column: 18, scope: !2168)
!2517 = !DILocation(line: 588, column: 46, scope: !2168)
!2518 = !DILocation(line: 588, column: 50, scope: !2168)
!2519 = !DILocation(line: 588, column: 35, scope: !2168, atomGroup: 56, atomRank: 2)
!2520 = !DILocation(line: 588, column: 12, scope: !2168)
!2521 = !DILocation(line: 588, column: 16, scope: !2168, atomGroup: 56, atomRank: 1)
!2522 = !DILocation(line: 589, column: 18, scope: !2168)
!2523 = !DILocation(line: 589, column: 46, scope: !2168)
!2524 = !DILocation(line: 589, column: 50, scope: !2168)
!2525 = !DILocation(line: 589, column: 35, scope: !2168, atomGroup: 57, atomRank: 2)
!2526 = !DILocation(line: 589, column: 12, scope: !2168)
!2527 = !DILocation(line: 589, column: 16, scope: !2168, atomGroup: 57, atomRank: 1)
!2528 = !DILocation(line: 590, column: 18, scope: !2168)
!2529 = !DILocation(line: 590, column: 46, scope: !2168)
!2530 = !DILocation(line: 590, column: 50, scope: !2168)
!2531 = !DILocation(line: 590, column: 35, scope: !2168, atomGroup: 58, atomRank: 2)
!2532 = !DILocation(line: 590, column: 12, scope: !2168)
!2533 = !DILocation(line: 590, column: 16, scope: !2168, atomGroup: 58, atomRank: 1)
!2534 = !DILocation(line: 591, column: 18, scope: !2168)
!2535 = !DILocation(line: 591, column: 46, scope: !2168)
!2536 = !DILocation(line: 591, column: 50, scope: !2168)
!2537 = !DILocation(line: 591, column: 35, scope: !2168, atomGroup: 59, atomRank: 2)
!2538 = !DILocation(line: 591, column: 12, scope: !2168)
!2539 = !DILocation(line: 591, column: 16, scope: !2168, atomGroup: 59, atomRank: 1)
!2540 = !DILocation(line: 592, column: 23, scope: !2168)
!2541 = !DILocation(line: 592, column: 17, scope: !2168)
!2542 = !DILocation(line: 592, column: 39, scope: !2168)
!2543 = !DILocation(line: 592, column: 42, scope: !2168)
!2544 = !DILocation(line: 592, column: 28, scope: !2168, atomGroup: 60, atomRank: 2)
!2545 = !DILocation(line: 592, column: 12, scope: !2168)
!2546 = !DILocation(line: 592, column: 15, scope: !2168, atomGroup: 60, atomRank: 1)
!2547 = !DILocation(line: 593, column: 59, scope: !2168)
!2548 = !DILocation(line: 593, column: 22, scope: !2168)
!2549 = !DILocation(line: 593, column: 5, scope: !2168)
!2550 = !DILocation(line: 594, column: 49, scope: !2168)
!2551 = !DILocation(line: 594, column: 14, scope: !2168)
!2552 = !DILocation(line: 594, column: 54, scope: !2168)
!2553 = !DILocation(line: 594, column: 53, scope: !2168)
!2554 = !DILocation(line: 594, column: 5, scope: !2168)
!2555 = !DILocation(line: 595, column: 59, scope: !2168)
!2556 = !DILocation(line: 595, column: 22, scope: !2168)
!2557 = !DILocation(line: 595, column: 5, scope: !2168)
!2558 = !DILocation(line: 596, column: 49, scope: !2168)
!2559 = !DILocation(line: 596, column: 14, scope: !2168)
!2560 = !DILocation(line: 596, column: 60, scope: !2168)
!2561 = !DILocation(line: 596, column: 54, scope: !2168)
!2562 = !DILocation(line: 596, column: 53, scope: !2168)
!2563 = !DILocation(line: 596, column: 5, scope: !2168)
!2564 = !DILocation(line: 597, column: 59, scope: !2168)
!2565 = !DILocation(line: 597, column: 22, scope: !2168)
!2566 = !DILocation(line: 597, column: 5, scope: !2168)
!2567 = !DILocation(line: 598, column: 49, scope: !2168)
!2568 = !DILocation(line: 598, column: 14, scope: !2168)
!2569 = !DILocation(line: 598, column: 60, scope: !2168)
!2570 = !DILocation(line: 598, column: 54, scope: !2168)
!2571 = !DILocation(line: 598, column: 53, scope: !2168)
!2572 = !DILocation(line: 598, column: 5, scope: !2168)
!2573 = !DILocation(line: 599, column: 59, scope: !2168)
!2574 = !DILocation(line: 599, column: 22, scope: !2168)
!2575 = !DILocation(line: 599, column: 5, scope: !2168)
!2576 = !DILocation(line: 600, column: 49, scope: !2168)
!2577 = !DILocation(line: 600, column: 14, scope: !2168)
!2578 = !DILocation(line: 600, column: 60, scope: !2168)
!2579 = !DILocation(line: 600, column: 54, scope: !2168)
!2580 = !DILocation(line: 600, column: 53, scope: !2168)
!2581 = !DILocation(line: 600, column: 5, scope: !2168)
!2582 = !DILocation(line: 601, column: 1, scope: !2168)
!2583 = !DILocation(line: 601, column: 1, scope: !2168, atomGroup: 61, atomRank: 1)
!2584 = !DISubprogram(name: "Vec4_Scale", scope: !95, file: !95, line: 24, type: !953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2585 = !DISubprogram(name: "Vec4_Add", scope: !95, file: !95, line: 23, type: !949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2586 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !95, file: !95, line: 40, type: !2587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2587 = !DISubroutineType(types: !2588)
!2588 = !{!6, !2589, !951, !951, !951, !6}
!2589 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1413, size: 64)
!2590 = !DISubprogram(name: "Vec4_ToInt", scope: !95, file: !95, line: 43, type: !2591, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2591 = !DISubroutineType(types: !2592)
!2592 = !{null, !2593, !951}
!2593 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1421, size: 64)
!2594 = !DISubprogram(name: "Vec4_Copy", scope: !95, file: !95, line: 21, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2595 = !DISubprogram(name: "ClipVtx_Set", scope: !95, file: !95, line: 41, type: !2596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2596 = !DISubroutineType(types: !2597)
!2597 = !{null, !2598, !951, !951, !951}
!2598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1209, size: 64)
!2599 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !95, file: !95, line: 48, type: !2600, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2600 = !DISubroutineType(types: !2601)
!2601 = !{null, !2598, !6, !6, !6, !6, !6, !38, !19}
!2602 = distinct !DISubprogram(name: "EftQuad_SetSheet", scope: !95, file: !95, line: 729, type: !2603, scopeLine: 729, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2605, keyInstructions: true)
!2603 = !DISubroutineType(types: !2604)
!2604 = !{null, !98, !8, !8}
!2605 = !{!2606, !2607, !2608, !2609, !2610, !2611, !2612}
!2606 = !DILocalVariable(name: "w", arg: 1, scope: !2602, file: !95, line: 729, type: !98)
!2607 = !DILocalVariable(name: "cols", arg: 2, scope: !2602, file: !95, line: 729, type: !8)
!2608 = !DILocalVariable(name: "rows", arg: 3, scope: !2602, file: !95, line: 729, type: !8)
!2609 = !DILocalVariable(name: "d", scope: !2602, file: !95, line: 730, type: !142)
!2610 = !DILocalVariable(name: "i", scope: !2602, file: !95, line: 731, type: !6)
!2611 = !DILocalVariable(name: "j", scope: !2602, file: !95, line: 732, type: !6)
!2612 = !DILocalVariable(name: "n", scope: !2602, file: !95, line: 733, type: !6)
!2613 = !DILocation(line: 0, scope: !2602)
!2614 = !DILocation(line: 735, column: 14, scope: !2615, atomGroup: 1, atomRank: 2)
!2615 = distinct !DILexicalBlock(scope: !2602, file: !95, line: 735, column: 9)
!2616 = !DILocation(line: 735, column: 14, scope: !2615, atomGroup: 1, atomRank: 1)
!2617 = !DILocation(line: 737, column: 21, scope: !2618, atomGroup: 3, atomRank: 1)
!2618 = distinct !DILexicalBlock(scope: !2615, file: !95, line: 737, column: 16)
!2619 = !DILocation(line: 745, column: 28, scope: !2602)
!2620 = !DILocation(line: 0, scope: !2615)
!2621 = !DILocation(line: 740, column: 14, scope: !2622, atomGroup: 5, atomRank: 2)
!2622 = distinct !DILexicalBlock(scope: !2602, file: !95, line: 740, column: 9)
!2623 = !DILocation(line: 740, column: 14, scope: !2622, atomGroup: 5, atomRank: 1)
!2624 = !DILocation(line: 742, column: 21, scope: !2625, atomGroup: 7, atomRank: 1)
!2625 = distinct !DILexicalBlock(scope: !2622, file: !95, line: 742, column: 16)
!2626 = !DILocation(line: 746, column: 28, scope: !2602)
!2627 = !DILocation(line: 0, scope: !2622)
!2628 = !DILocation(line: 745, column: 26, scope: !2602, atomGroup: 9, atomRank: 2)
!2629 = !DILocation(line: 746, column: 26, scope: !2602, atomGroup: 10, atomRank: 2)
!2630 = !DILocation(line: 747, column: 22, scope: !2602, atomGroup: 11, atomRank: 3)
!2631 = !DILocation(line: 747, column: 17, scope: !2602, atomGroup: 11, atomRank: 2)
!2632 = !DILocation(line: 747, column: 8, scope: !2602)
!2633 = !DILocation(line: 747, column: 15, scope: !2602, atomGroup: 11, atomRank: 1)
!2634 = !DILocation(line: 749, column: 5, scope: !2602, atomGroup: 205, atomRank: 1)
!2635 = !DILocation(line: 750, column: 9, scope: !2636, atomGroup: 203, atomRank: 1)
!2636 = distinct !DILexicalBlock(scope: !2637, file: !95, line: 749, column: 32)
!2637 = distinct !DILexicalBlock(scope: !2602, file: !95, line: 749, column: 5)
!2638 = !DILocation(line: 750, column: 9, scope: !2636)
!2639 = !DILocation(line: 751, column: 34, scope: !2640)
!2640 = distinct !DILexicalBlock(scope: !2641, file: !95, line: 750, column: 36)
!2641 = distinct !DILexicalBlock(scope: !2636, file: !95, line: 750, column: 9)
!2642 = !DILocation(line: 751, column: 32, scope: !2640, atomGroup: 19, atomRank: 2)
!2643 = !DILocation(line: 751, column: 13, scope: !2640)
!2644 = !DILocation(line: 751, column: 25, scope: !2640, atomGroup: 19, atomRank: 1)
!2645 = !DILocation(line: 752, column: 13, scope: !2640)
!2646 = !DILocation(line: 752, column: 25, scope: !2640, atomGroup: 20, atomRank: 1)
!2647 = !DILocation(line: 753, column: 36, scope: !2640, atomGroup: 21, atomRank: 2)
!2648 = !DILocation(line: 753, column: 13, scope: !2640)
!2649 = !DILocation(line: 753, column: 25, scope: !2640, atomGroup: 21, atomRank: 1)
!2650 = !DILocation(line: 754, column: 13, scope: !2640)
!2651 = !DILocation(line: 754, column: 25, scope: !2640, atomGroup: 22, atomRank: 1)
!2652 = !DILocation(line: 750, column: 32, scope: !2641, atomGroup: 24, atomRank: 2)
!2653 = !DILocation(line: 751, column: 32, scope: !2640, atomGroup: 219, atomRank: 2)
!2654 = !DILocation(line: 751, column: 25, scope: !2640, atomGroup: 219, atomRank: 1)
!2655 = !DILocation(line: 752, column: 25, scope: !2640, atomGroup: 220, atomRank: 1)
!2656 = !DILocation(line: 753, column: 36, scope: !2640, atomGroup: 221, atomRank: 2)
!2657 = !DILocation(line: 753, column: 25, scope: !2640, atomGroup: 221, atomRank: 1)
!2658 = !DILocation(line: 754, column: 25, scope: !2640, atomGroup: 222, atomRank: 1)
!2659 = !DILocation(line: 755, column: 14, scope: !2640, atomGroup: 223, atomRank: 2)
!2660 = !DILocation(line: 750, column: 32, scope: !2641, atomGroup: 224, atomRank: 2)
!2661 = !DILocation(line: 750, column: 9, scope: !2636, atomGroup: 226, atomRank: 1)
!2662 = distinct !{!2662, !2638, !2663}
!2663 = !DILocation(line: 756, column: 9, scope: !2636)
!2664 = !DILocation(line: 750, column: 9, scope: !2636, atomGroup: 18, atomRank: 1)
!2665 = !DILocation(line: 751, column: 32, scope: !2640, atomGroup: 211, atomRank: 2)
!2666 = !DILocation(line: 751, column: 25, scope: !2640, atomGroup: 211, atomRank: 1)
!2667 = !DILocation(line: 752, column: 25, scope: !2640, atomGroup: 212, atomRank: 1)
!2668 = !DILocation(line: 753, column: 36, scope: !2640, atomGroup: 213, atomRank: 2)
!2669 = !DILocation(line: 753, column: 25, scope: !2640, atomGroup: 213, atomRank: 1)
!2670 = !DILocation(line: 754, column: 25, scope: !2640, atomGroup: 214, atomRank: 1)
!2671 = !DILocation(line: 755, column: 14, scope: !2640, atomGroup: 215, atomRank: 2)
!2672 = !DILocation(line: 749, column: 28, scope: !2637, atomGroup: 26, atomRank: 2)
!2673 = !DILocation(line: 755, column: 14, scope: !2640, atomGroup: 23, atomRank: 2)
!2674 = !DILocation(line: 749, column: 19, scope: !2637, atomGroup: 14, atomRank: 1)
!2675 = !DILocation(line: 749, column: 5, scope: !2602, atomGroup: 15, atomRank: 1)
!2676 = distinct !{!2676, !2677, !2678}
!2677 = !DILocation(line: 749, column: 5, scope: !2602)
!2678 = !DILocation(line: 757, column: 5, scope: !2602)
!2679 = !DILocation(line: 758, column: 1, scope: !2602, atomGroup: 28, atomRank: 1)
!2680 = distinct !DISubprogram(name: "EftQuad_SetTex", scope: !95, file: !95, line: 761, type: !2681, scopeLine: 761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2683, keyInstructions: true)
!2681 = !DISubroutineType(types: !2682)
!2682 = !{null, !98, !1194, !6, !6}
!2683 = !{!2684, !2685, !2686, !2687}
!2684 = !DILocalVariable(name: "w", arg: 1, scope: !2680, file: !95, line: 761, type: !98)
!2685 = !DILocalVariable(name: "tex", arg: 2, scope: !2680, file: !95, line: 761, type: !1194)
!2686 = !DILocalVariable(name: "a", arg: 3, scope: !2680, file: !95, line: 761, type: !6)
!2687 = !DILocalVariable(name: "b", arg: 4, scope: !2680, file: !95, line: 761, type: !6)
!2688 = !DILocation(line: 0, scope: !2680)
!2689 = !DILocation(line: 762, column: 15, scope: !2680, atomGroup: 1, atomRank: 2)
!2690 = !DILocation(line: 762, column: 8, scope: !2680)
!2691 = !DILocation(line: 762, column: 13, scope: !2680, atomGroup: 1, atomRank: 1)
!2692 = !DILocation(line: 763, column: 14, scope: !2680, atomGroup: 2, atomRank: 2)
!2693 = !DILocation(line: 763, column: 8, scope: !2680)
!2694 = !DILocation(line: 763, column: 12, scope: !2680, atomGroup: 2, atomRank: 1)
!2695 = !DILocation(line: 764, column: 15, scope: !2680, atomGroup: 3, atomRank: 2)
!2696 = !DILocation(line: 764, column: 8, scope: !2680)
!2697 = !DILocation(line: 764, column: 13, scope: !2680, atomGroup: 3, atomRank: 1)
!2698 = !DILocation(line: 765, column: 8, scope: !2680)
!2699 = !DILocation(line: 765, column: 15, scope: !2680)
!2700 = !DILocation(line: 765, column: 15, scope: !2680, atomGroup: 4, atomRank: 1)
!2701 = !DILocation(line: 766, column: 8, scope: !2680)
!2702 = !DILocation(line: 766, column: 15, scope: !2680)
!2703 = !DILocation(line: 766, column: 15, scope: !2680, atomGroup: 5, atomRank: 1)
!2704 = !DILocation(line: 767, column: 1, scope: !2680, atomGroup: 6, atomRank: 1)
!2705 = distinct !DISubprogram(name: "EftQuad_LoadTex", scope: !95, file: !95, line: 770, type: !2706, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2708, keyInstructions: true)
!2706 = !DISubroutineType(types: !2707)
!2707 = !{null, !98, !1194}
!2708 = !{!2709, !2710, !2711}
!2709 = !DILocalVariable(name: "w", arg: 1, scope: !2705, file: !95, line: 770, type: !98)
!2710 = !DILocalVariable(name: "tex", arg: 2, scope: !2705, file: !95, line: 770, type: !1194)
!2711 = !DILocalVariable(name: "t", scope: !2712, file: !95, line: 772, type: !38)
!2712 = distinct !DILexicalBlock(scope: !2713, file: !95, line: 771, column: 54)
!2713 = distinct !DILexicalBlock(scope: !2705, file: !95, line: 771, column: 9)
!2714 = !DILocation(line: 0, scope: !2705)
!2715 = !DILocation(line: 771, column: 13, scope: !2713, atomGroup: 1, atomRank: 2)
!2716 = !DILocation(line: 771, column: 18, scope: !2713, atomGroup: 1, atomRank: 1)
!2717 = !DILocation(line: 771, column: 28, scope: !2713)
!2718 = !DILocation(line: 771, column: 46, scope: !2713)
!2719 = !DILocation(line: 771, column: 43, scope: !2713)
!2720 = !DILocation(line: 771, column: 40, scope: !2713)
!2721 = !DILocation(line: 771, column: 35, scope: !2713)
!2722 = !DILocation(line: 771, column: 35, scope: !2713, atomGroup: 2, atomRank: 2)
!2723 = !DILocation(line: 771, column: 18, scope: !2713, atomGroup: 2, atomRank: 1)
!2724 = !DILocation(line: 772, column: 38, scope: !2712)
!2725 = !DILocation(line: 772, column: 17, scope: !2712, atomGroup: 3, atomRank: 2)
!2726 = !DILocation(line: 0, scope: !2712)
!2727 = !DILocation(line: 774, column: 39, scope: !2712)
!2728 = !DILocation(line: 774, column: 19, scope: !2712)
!2729 = !DILocation(line: 774, column: 45, scope: !2712)
!2730 = !DILocation(line: 774, column: 11, scope: !2712, atomGroup: 4, atomRank: 2)
!2731 = !DILocation(line: 775, column: 19, scope: !2712)
!2732 = !DILocation(line: 775, column: 9, scope: !2712)
!2733 = !DILocation(line: 775, column: 30, scope: !2712, atomGroup: 5, atomRank: 1)
!2734 = !DILocation(line: 776, column: 32, scope: !2712)
!2735 = !DILocation(line: 776, column: 29, scope: !2712)
!2736 = !DILocation(line: 776, column: 26, scope: !2712)
!2737 = !DILocation(line: 776, column: 21, scope: !2712)
!2738 = !DILocation(line: 776, column: 21, scope: !2712, atomGroup: 6, atomRank: 2)
!2739 = !DILocation(line: 776, column: 21, scope: !2712, atomGroup: 6, atomRank: 1)
!2740 = !DILocation(line: 777, column: 5, scope: !2712)
!2741 = !DILocation(line: 778, column: 1, scope: !2705, atomGroup: 7, atomRank: 1)
!2742 = !DISubprogram(name: "EftVram_AddImage", scope: !95, file: !95, line: 50, type: !2743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2743 = !DISubroutineType(types: !2744)
!2744 = !{!38, !2745, !6, !6}
!2745 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 64)
!2746 = !DISubprogram(name: "EftVram_AddClut", scope: !95, file: !95, line: 51, type: !2747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2747 = !DISubroutineType(types: !2748)
!2748 = !{!38, !2745}
!2749 = distinct !DISubprogram(name: "EftQuad_SetLastKey", scope: !95, file: !95, line: 781, type: !96, scopeLine: 781, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2750, keyInstructions: true)
!2750 = !{!2751, !2752, !2753}
!2751 = !DILocalVariable(name: "w", arg: 1, scope: !2749, file: !95, line: 781, type: !98)
!2752 = !DILocalVariable(name: "def", scope: !2749, file: !95, line: 782, type: !103)
!2753 = !DILocalVariable(name: "def2", scope: !2749, file: !95, line: 783, type: !173)
!2754 = !DILocation(line: 0, scope: !2749)
!2755 = !DILocation(line: 782, column: 42, scope: !2749, atomGroup: 1, atomRank: 2)
!2756 = !DILocation(line: 783, column: 44, scope: !2749)
!2757 = !DILocation(line: 783, column: 44, scope: !2749, atomGroup: 2, atomRank: 2)
!2758 = !DILocation(line: 785, column: 18, scope: !2749)
!2759 = !DILocation(line: 785, column: 28, scope: !2749, atomGroup: 3, atomRank: 2)
!2760 = !DILocation(line: 785, column: 8, scope: !2749)
!2761 = !DILocation(line: 785, column: 16, scope: !2749, atomGroup: 3, atomRank: 1)
!2762 = !DILocation(line: 786, column: 28, scope: !2749)
!2763 = !DILocation(line: 786, column: 28, scope: !2749, atomGroup: 4, atomRank: 2)
!2764 = !DILocation(line: 786, column: 14, scope: !2749)
!2765 = !DILocation(line: 786, column: 16, scope: !2749, atomGroup: 4, atomRank: 1)
!2766 = !DILocation(line: 787, column: 28, scope: !2749)
!2767 = !DILocation(line: 787, column: 28, scope: !2749, atomGroup: 5, atomRank: 2)
!2768 = !DILocation(line: 787, column: 14, scope: !2749)
!2769 = !DILocation(line: 787, column: 16, scope: !2749, atomGroup: 5, atomRank: 1)
!2770 = !DILocation(line: 788, column: 18, scope: !2749)
!2771 = !DILocation(line: 788, column: 28, scope: !2749, atomGroup: 6, atomRank: 2)
!2772 = !DILocation(line: 788, column: 12, scope: !2749)
!2773 = !DILocation(line: 788, column: 16, scope: !2749, atomGroup: 6, atomRank: 1)
!2774 = !DILocation(line: 789, column: 28, scope: !2749)
!2775 = !DILocation(line: 789, column: 28, scope: !2749, atomGroup: 7, atomRank: 2)
!2776 = !DILocation(line: 789, column: 14, scope: !2749)
!2777 = !DILocation(line: 789, column: 16, scope: !2749, atomGroup: 7, atomRank: 1)
!2778 = !DILocation(line: 790, column: 28, scope: !2749)
!2779 = !DILocation(line: 790, column: 28, scope: !2749, atomGroup: 8, atomRank: 2)
!2780 = !DILocation(line: 790, column: 14, scope: !2749)
!2781 = !DILocation(line: 790, column: 16, scope: !2749, atomGroup: 8, atomRank: 1)
!2782 = !DILocation(line: 791, column: 18, scope: !2749)
!2783 = !DILocation(line: 791, column: 28, scope: !2749, atomGroup: 9, atomRank: 2)
!2784 = !DILocation(line: 791, column: 12, scope: !2749)
!2785 = !DILocation(line: 791, column: 16, scope: !2749, atomGroup: 9, atomRank: 1)
!2786 = !DILocation(line: 792, column: 28, scope: !2749)
!2787 = !DILocation(line: 792, column: 28, scope: !2749, atomGroup: 10, atomRank: 2)
!2788 = !DILocation(line: 792, column: 14, scope: !2749)
!2789 = !DILocation(line: 792, column: 16, scope: !2749, atomGroup: 10, atomRank: 1)
!2790 = !DILocation(line: 793, column: 28, scope: !2749)
!2791 = !DILocation(line: 793, column: 28, scope: !2749, atomGroup: 11, atomRank: 2)
!2792 = !DILocation(line: 793, column: 14, scope: !2749)
!2793 = !DILocation(line: 793, column: 16, scope: !2749, atomGroup: 11, atomRank: 1)
!2794 = !DILocation(line: 794, column: 18, scope: !2749)
!2795 = !DILocation(line: 794, column: 28, scope: !2749, atomGroup: 12, atomRank: 2)
!2796 = !DILocation(line: 794, column: 12, scope: !2749)
!2797 = !DILocation(line: 794, column: 16, scope: !2749, atomGroup: 12, atomRank: 1)
!2798 = !DILocation(line: 795, column: 28, scope: !2749)
!2799 = !DILocation(line: 795, column: 28, scope: !2749, atomGroup: 13, atomRank: 2)
!2800 = !DILocation(line: 795, column: 14, scope: !2749)
!2801 = !DILocation(line: 795, column: 16, scope: !2749, atomGroup: 13, atomRank: 1)
!2802 = !DILocation(line: 796, column: 28, scope: !2749)
!2803 = !DILocation(line: 796, column: 28, scope: !2749, atomGroup: 14, atomRank: 2)
!2804 = !DILocation(line: 796, column: 14, scope: !2749)
!2805 = !DILocation(line: 796, column: 16, scope: !2749, atomGroup: 14, atomRank: 1)
!2806 = !DILocation(line: 797, column: 16, scope: !2749)
!2807 = !DILocation(line: 797, column: 16, scope: !2749, atomGroup: 15, atomRank: 2)
!2808 = !DILocation(line: 797, column: 12, scope: !2749)
!2809 = !DILocation(line: 797, column: 14, scope: !2749, atomGroup: 15, atomRank: 1)
!2810 = !DILocation(line: 798, column: 16, scope: !2749)
!2811 = !DILocation(line: 798, column: 16, scope: !2749, atomGroup: 16, atomRank: 2)
!2812 = !DILocation(line: 798, column: 12, scope: !2749)
!2813 = !DILocation(line: 798, column: 14, scope: !2749, atomGroup: 16, atomRank: 1)
!2814 = !DILocation(line: 799, column: 16, scope: !2749)
!2815 = !DILocation(line: 799, column: 16, scope: !2749, atomGroup: 17, atomRank: 2)
!2816 = !DILocation(line: 799, column: 12, scope: !2749)
!2817 = !DILocation(line: 799, column: 14, scope: !2749, atomGroup: 17, atomRank: 1)
!2818 = !DILocation(line: 800, column: 16, scope: !2749)
!2819 = !DILocation(line: 800, column: 16, scope: !2749, atomGroup: 18, atomRank: 2)
!2820 = !DILocation(line: 800, column: 12, scope: !2749)
!2821 = !DILocation(line: 800, column: 14, scope: !2749, atomGroup: 18, atomRank: 1)
!2822 = !DILocation(line: 801, column: 16, scope: !2749)
!2823 = !DILocation(line: 801, column: 16, scope: !2749, atomGroup: 19, atomRank: 2)
!2824 = !DILocation(line: 801, column: 12, scope: !2749)
!2825 = !DILocation(line: 801, column: 14, scope: !2749, atomGroup: 19, atomRank: 1)
!2826 = !DILocation(line: 802, column: 16, scope: !2749)
!2827 = !DILocation(line: 802, column: 16, scope: !2749, atomGroup: 20, atomRank: 2)
!2828 = !DILocation(line: 802, column: 12, scope: !2749)
!2829 = !DILocation(line: 802, column: 14, scope: !2749, atomGroup: 20, atomRank: 1)
!2830 = !DILocation(line: 803, column: 18, scope: !2749)
!2831 = !DILocation(line: 803, column: 28, scope: !2749, atomGroup: 21, atomRank: 2)
!2832 = !DILocation(line: 803, column: 12, scope: !2749)
!2833 = !DILocation(line: 803, column: 16, scope: !2749, atomGroup: 21, atomRank: 1)
!2834 = !DILocation(line: 804, column: 28, scope: !2749)
!2835 = !DILocation(line: 804, column: 28, scope: !2749, atomGroup: 22, atomRank: 2)
!2836 = !DILocation(line: 804, column: 14, scope: !2749)
!2837 = !DILocation(line: 804, column: 16, scope: !2749, atomGroup: 22, atomRank: 1)
!2838 = !DILocation(line: 805, column: 28, scope: !2749)
!2839 = !DILocation(line: 805, column: 28, scope: !2749, atomGroup: 23, atomRank: 2)
!2840 = !DILocation(line: 805, column: 14, scope: !2749)
!2841 = !DILocation(line: 805, column: 16, scope: !2749, atomGroup: 23, atomRank: 1)
!2842 = !DILocation(line: 806, column: 18, scope: !2749)
!2843 = !DILocation(line: 806, column: 28, scope: !2749, atomGroup: 24, atomRank: 2)
!2844 = !DILocation(line: 806, column: 12, scope: !2749)
!2845 = !DILocation(line: 806, column: 16, scope: !2749, atomGroup: 24, atomRank: 1)
!2846 = !DILocation(line: 807, column: 28, scope: !2749)
!2847 = !DILocation(line: 807, column: 28, scope: !2749, atomGroup: 25, atomRank: 2)
!2848 = !DILocation(line: 807, column: 14, scope: !2749)
!2849 = !DILocation(line: 807, column: 16, scope: !2749, atomGroup: 25, atomRank: 1)
!2850 = !DILocation(line: 808, column: 28, scope: !2749)
!2851 = !DILocation(line: 808, column: 28, scope: !2749, atomGroup: 26, atomRank: 2)
!2852 = !DILocation(line: 808, column: 14, scope: !2749)
!2853 = !DILocation(line: 808, column: 16, scope: !2749, atomGroup: 26, atomRank: 1)
!2854 = !DILocation(line: 809, column: 18, scope: !2749)
!2855 = !DILocation(line: 809, column: 28, scope: !2749, atomGroup: 27, atomRank: 2)
!2856 = !DILocation(line: 809, column: 12, scope: !2749)
!2857 = !DILocation(line: 809, column: 16, scope: !2749, atomGroup: 27, atomRank: 1)
!2858 = !DILocation(line: 810, column: 28, scope: !2749)
!2859 = !DILocation(line: 810, column: 28, scope: !2749, atomGroup: 28, atomRank: 2)
!2860 = !DILocation(line: 810, column: 14, scope: !2749)
!2861 = !DILocation(line: 810, column: 16, scope: !2749, atomGroup: 28, atomRank: 1)
!2862 = !DILocation(line: 811, column: 28, scope: !2749)
!2863 = !DILocation(line: 811, column: 28, scope: !2749, atomGroup: 29, atomRank: 2)
!2864 = !DILocation(line: 811, column: 14, scope: !2749)
!2865 = !DILocation(line: 811, column: 16, scope: !2749, atomGroup: 29, atomRank: 1)
!2866 = !DILocation(line: 812, column: 18, scope: !2749)
!2867 = !DILocation(line: 812, column: 28, scope: !2749, atomGroup: 30, atomRank: 2)
!2868 = !DILocation(line: 812, column: 12, scope: !2749)
!2869 = !DILocation(line: 812, column: 16, scope: !2749, atomGroup: 30, atomRank: 1)
!2870 = !DILocation(line: 813, column: 28, scope: !2749)
!2871 = !DILocation(line: 813, column: 28, scope: !2749, atomGroup: 31, atomRank: 2)
!2872 = !DILocation(line: 813, column: 14, scope: !2749)
!2873 = !DILocation(line: 813, column: 16, scope: !2749, atomGroup: 31, atomRank: 1)
!2874 = !DILocation(line: 814, column: 28, scope: !2749)
!2875 = !DILocation(line: 814, column: 28, scope: !2749, atomGroup: 32, atomRank: 2)
!2876 = !DILocation(line: 814, column: 14, scope: !2749)
!2877 = !DILocation(line: 814, column: 16, scope: !2749, atomGroup: 32, atomRank: 1)
!2878 = !DILocation(line: 815, column: 18, scope: !2749)
!2879 = !DILocation(line: 815, column: 28, scope: !2749, atomGroup: 33, atomRank: 2)
!2880 = !DILocation(line: 815, column: 12, scope: !2749)
!2881 = !DILocation(line: 815, column: 16, scope: !2749, atomGroup: 33, atomRank: 1)
!2882 = !DILocation(line: 816, column: 28, scope: !2749)
!2883 = !DILocation(line: 816, column: 28, scope: !2749, atomGroup: 34, atomRank: 2)
!2884 = !DILocation(line: 816, column: 14, scope: !2749)
!2885 = !DILocation(line: 816, column: 16, scope: !2749, atomGroup: 34, atomRank: 1)
!2886 = !DILocation(line: 817, column: 28, scope: !2749)
!2887 = !DILocation(line: 817, column: 28, scope: !2749, atomGroup: 35, atomRank: 2)
!2888 = !DILocation(line: 817, column: 14, scope: !2749)
!2889 = !DILocation(line: 817, column: 16, scope: !2749, atomGroup: 35, atomRank: 1)
!2890 = !DILocation(line: 818, column: 18, scope: !2749)
!2891 = !DILocation(line: 818, column: 28, scope: !2749, atomGroup: 36, atomRank: 2)
!2892 = !DILocation(line: 818, column: 12, scope: !2749)
!2893 = !DILocation(line: 818, column: 16, scope: !2749, atomGroup: 36, atomRank: 1)
!2894 = !DILocation(line: 819, column: 28, scope: !2749)
!2895 = !DILocation(line: 819, column: 28, scope: !2749, atomGroup: 37, atomRank: 2)
!2896 = !DILocation(line: 819, column: 14, scope: !2749)
!2897 = !DILocation(line: 819, column: 16, scope: !2749, atomGroup: 37, atomRank: 1)
!2898 = !DILocation(line: 820, column: 16, scope: !2749)
!2899 = !DILocation(line: 820, column: 16, scope: !2749, atomGroup: 38, atomRank: 2)
!2900 = !DILocation(line: 820, column: 12, scope: !2749)
!2901 = !DILocation(line: 820, column: 14, scope: !2749, atomGroup: 38, atomRank: 1)
!2902 = !DILocation(line: 821, column: 16, scope: !2749)
!2903 = !DILocation(line: 821, column: 16, scope: !2749, atomGroup: 39, atomRank: 2)
!2904 = !DILocation(line: 821, column: 12, scope: !2749)
!2905 = !DILocation(line: 821, column: 14, scope: !2749, atomGroup: 39, atomRank: 1)
!2906 = !DILocation(line: 822, column: 16, scope: !2749)
!2907 = !DILocation(line: 822, column: 16, scope: !2749, atomGroup: 40, atomRank: 2)
!2908 = !DILocation(line: 822, column: 12, scope: !2749)
!2909 = !DILocation(line: 822, column: 14, scope: !2749, atomGroup: 40, atomRank: 1)
!2910 = !DILocation(line: 823, column: 16, scope: !2749)
!2911 = !DILocation(line: 823, column: 16, scope: !2749, atomGroup: 41, atomRank: 2)
!2912 = !DILocation(line: 823, column: 12, scope: !2749)
!2913 = !DILocation(line: 823, column: 14, scope: !2749, atomGroup: 41, atomRank: 1)
!2914 = !DILocation(line: 824, column: 16, scope: !2749)
!2915 = !DILocation(line: 824, column: 16, scope: !2749, atomGroup: 42, atomRank: 2)
!2916 = !DILocation(line: 824, column: 12, scope: !2749)
!2917 = !DILocation(line: 824, column: 14, scope: !2749, atomGroup: 42, atomRank: 1)
!2918 = !DILocation(line: 825, column: 16, scope: !2749)
!2919 = !DILocation(line: 825, column: 16, scope: !2749, atomGroup: 43, atomRank: 2)
!2920 = !DILocation(line: 825, column: 12, scope: !2749)
!2921 = !DILocation(line: 825, column: 14, scope: !2749, atomGroup: 43, atomRank: 1)
!2922 = !DILocation(line: 826, column: 50, scope: !2749)
!2923 = !DILocation(line: 826, column: 55, scope: !2749)
!2924 = !DILocation(line: 826, column: 54, scope: !2749)
!2925 = !DILocation(line: 826, column: 5, scope: !2749)
!2926 = !DILocation(line: 827, column: 50, scope: !2749)
!2927 = !DILocation(line: 827, column: 55, scope: !2749)
!2928 = !DILocation(line: 827, column: 54, scope: !2749)
!2929 = !DILocation(line: 827, column: 5, scope: !2749)
!2930 = !DILocation(line: 828, column: 50, scope: !2749)
!2931 = !DILocation(line: 828, column: 55, scope: !2749)
!2932 = !DILocation(line: 828, column: 54, scope: !2749)
!2933 = !DILocation(line: 828, column: 5, scope: !2749)
!2934 = !DILocation(line: 829, column: 50, scope: !2749)
!2935 = !DILocation(line: 829, column: 55, scope: !2749)
!2936 = !DILocation(line: 829, column: 54, scope: !2749)
!2937 = !DILocation(line: 829, column: 5, scope: !2749)
!2938 = !DILocation(line: 830, column: 17, scope: !2749)
!2939 = !DILocation(line: 830, column: 17, scope: !2749, atomGroup: 44, atomRank: 2)
!2940 = !DILocation(line: 830, column: 12, scope: !2749)
!2941 = !DILocation(line: 830, column: 15, scope: !2749, atomGroup: 44, atomRank: 1)
!2942 = !DILocation(line: 831, column: 17, scope: !2749)
!2943 = !DILocation(line: 831, column: 17, scope: !2749, atomGroup: 45, atomRank: 2)
!2944 = !DILocation(line: 831, column: 12, scope: !2749)
!2945 = !DILocation(line: 831, column: 15, scope: !2749, atomGroup: 45, atomRank: 1)
!2946 = !DILocation(line: 832, column: 18, scope: !2749)
!2947 = !DILocation(line: 832, column: 30, scope: !2749, atomGroup: 46, atomRank: 2)
!2948 = !DILocation(line: 832, column: 12, scope: !2749)
!2949 = !DILocation(line: 832, column: 16, scope: !2749, atomGroup: 46, atomRank: 1)
!2950 = !DILocation(line: 833, column: 18, scope: !2749)
!2951 = !DILocation(line: 833, column: 30, scope: !2749, atomGroup: 47, atomRank: 2)
!2952 = !DILocation(line: 833, column: 12, scope: !2749)
!2953 = !DILocation(line: 833, column: 16, scope: !2749, atomGroup: 47, atomRank: 1)
!2954 = !DILocation(line: 834, column: 18, scope: !2749)
!2955 = !DILocation(line: 834, column: 30, scope: !2749, atomGroup: 48, atomRank: 2)
!2956 = !DILocation(line: 834, column: 12, scope: !2749)
!2957 = !DILocation(line: 834, column: 16, scope: !2749, atomGroup: 48, atomRank: 1)
!2958 = !DILocation(line: 835, column: 30, scope: !2749)
!2959 = !DILocation(line: 835, column: 30, scope: !2749, atomGroup: 49, atomRank: 2)
!2960 = !DILocation(line: 835, column: 12, scope: !2749)
!2961 = !DILocation(line: 835, column: 16, scope: !2749, atomGroup: 49, atomRank: 1)
!2962 = !DILocation(line: 836, column: 30, scope: !2749)
!2963 = !DILocation(line: 836, column: 30, scope: !2749, atomGroup: 50, atomRank: 2)
!2964 = !DILocation(line: 836, column: 12, scope: !2749)
!2965 = !DILocation(line: 836, column: 16, scope: !2749, atomGroup: 50, atomRank: 1)
!2966 = !DILocation(line: 837, column: 30, scope: !2749)
!2967 = !DILocation(line: 837, column: 30, scope: !2749, atomGroup: 51, atomRank: 2)
!2968 = !DILocation(line: 837, column: 12, scope: !2749)
!2969 = !DILocation(line: 837, column: 16, scope: !2749, atomGroup: 51, atomRank: 1)
!2970 = !DILocation(line: 838, column: 17, scope: !2749)
!2971 = !DILocation(line: 838, column: 17, scope: !2749, atomGroup: 52, atomRank: 2)
!2972 = !DILocation(line: 838, column: 12, scope: !2749)
!2973 = !DILocation(line: 838, column: 15, scope: !2749, atomGroup: 52, atomRank: 1)
!2974 = !DILocation(line: 839, column: 1, scope: !2749, atomGroup: 53, atomRank: 1)
!2975 = distinct !DISubprogram(name: "EftQuad_CreateEx", scope: !95, file: !95, line: 842, type: !2976, scopeLine: 843, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2980, keyInstructions: true)
!2976 = !DISubroutineType(types: !2977)
!2977 = !{!1787, !2978, !2979, !1194, !11, !11, !19, !19}
!2978 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!2979 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 64)
!2980 = !{!2981, !2982, !2983, !2984, !2985, !2986, !2987, !2988}
!2981 = !DILocalVariable(name: "def", arg: 1, scope: !2975, file: !95, line: 842, type: !2978)
!2982 = !DILocalVariable(name: "def2", arg: 2, scope: !2975, file: !95, line: 842, type: !2979)
!2983 = !DILocalVariable(name: "tex", arg: 3, scope: !2975, file: !95, line: 842, type: !1194)
!2984 = !DILocalVariable(name: "pos", arg: 4, scope: !2975, file: !95, line: 842, type: !11)
!2985 = !DILocalVariable(name: "dir", arg: 5, scope: !2975, file: !95, line: 842, type: !11)
!2986 = !DILocalVariable(name: "size", arg: 6, scope: !2975, file: !95, line: 842, type: !19)
!2987 = !DILocalVariable(name: "life", arg: 7, scope: !2975, file: !95, line: 843, type: !19)
!2988 = !DILocalVariable(name: "arg", scope: !2975, file: !95, line: 844, type: !2989)
!2989 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftQuadArg", file: !12, line: 367, baseType: !2990)
!2990 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftQuadArg", file: !12, line: 356, size: 512, elements: !2991)
!2991 = !{!2992, !2993, !2994, !2995, !2996, !2997, !2998, !2999, !3000, !3001}
!2992 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !2990, file: !12, line: 357, baseType: !103, size: 32)
!2993 = !DIDerivedType(tag: DW_TAG_member, name: "def2", scope: !2990, file: !12, line: 358, baseType: !173, size: 32, offset: 32)
!2994 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !2990, file: !12, line: 359, baseType: !189, size: 32, offset: 64)
!2995 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !2990, file: !12, line: 360, baseType: !6, size: 32, offset: 96)
!2996 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2990, file: !12, line: 361, baseType: !11, size: 128, align: 128, offset: 128)
!2997 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2990, file: !12, line: 362, baseType: !11, size: 128, align: 128, offset: 256)
!2998 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !2990, file: !12, line: 363, baseType: !19, size: 32, offset: 384)
!2999 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !2990, file: !12, line: 364, baseType: !19, size: 32, offset: 416)
!3000 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !2990, file: !12, line: 365, baseType: !6, size: 32, offset: 448)
!3001 = !DIDerivedType(tag: DW_TAG_member, name: "pad3C", scope: !2990, file: !12, line: 366, baseType: !6, size: 32, offset: 480)
!3002 = distinct !DIAssignID()
!3003 = !DILocation(line: 0, scope: !2975)
!3004 = !DILocation(line: 844, column: 5, scope: !2975)
!3005 = !DILocation(line: 846, column: 5, scope: !2975)
!3006 = !DILocation(line: 847, column: 9, scope: !3007)
!3007 = distinct !DILexicalBlock(scope: !2975, file: !95, line: 847, column: 9)
!3008 = !DILocation(line: 847, column: 21, scope: !3007, atomGroup: 1, atomRank: 2)
!3009 = !DILocation(line: 847, column: 21, scope: !3007, atomGroup: 1, atomRank: 1)
!3010 = !DILocation(line: 856, column: 15, scope: !2975, atomGroup: 7, atomRank: 2)
!3011 = !DILocation(line: 856, column: 9, scope: !2975)
!3012 = !DILocation(line: 856, column: 13, scope: !2975, atomGroup: 7, atomRank: 1)
!3013 = distinct !DIAssignID()
!3014 = !DILocation(line: 857, column: 15, scope: !2975, atomGroup: 8, atomRank: 2)
!3015 = !DILocation(line: 857, column: 13, scope: !2975, atomGroup: 8, atomRank: 1)
!3016 = distinct !DIAssignID()
!3017 = !DILocation(line: 858, column: 16, scope: !2975, atomGroup: 9, atomRank: 2)
!3018 = !DILocation(line: 858, column: 9, scope: !2975)
!3019 = !DILocation(line: 858, column: 14, scope: !2975, atomGroup: 9, atomRank: 1)
!3020 = distinct !DIAssignID()
!3021 = !DILocation(line: 859, column: 9, scope: !2975)
!3022 = !DILocation(line: 859, column: 15, scope: !2975, atomGroup: 10, atomRank: 1)
!3023 = distinct !DIAssignID()
!3024 = !DILocation(line: 860, column: 9, scope: !2975)
!3025 = !DILocation(line: 860, column: 15, scope: !2975, atomGroup: 11, atomRank: 1)
!3026 = distinct !DIAssignID()
!3027 = !DILocation(line: 861, column: 9, scope: !2975)
!3028 = !DILocation(line: 861, column: 14, scope: !2975, atomGroup: 12, atomRank: 1)
!3029 = distinct !DIAssignID()
!3030 = !DILocation(line: 862, column: 9, scope: !2975)
!3031 = !DILocation(line: 862, column: 14, scope: !2975, atomGroup: 13, atomRank: 1)
!3032 = distinct !DIAssignID()
!3033 = !DILocation(line: 863, column: 45, scope: !2975)
!3034 = !DILocation(line: 863, column: 32, scope: !2975)
!3035 = !DILocation(line: 863, column: 12, scope: !2975, atomGroup: 14, atomRank: 2)
!3036 = !DILocation(line: 863, column: 5, scope: !2975, atomGroup: 14, atomRank: 1)
!3037 = !DILocation(line: 864, column: 1, scope: !2975)
!3038 = !DILocation(line: 864, column: 1, scope: !2975, atomGroup: 15, atomRank: 1)
!3039 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !95, file: !95, line: 52, type: !3040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3040 = !DISubroutineType(types: !3041)
!3041 = !{!1787, !940, !940, !940}
!3042 = distinct !DISubprogram(name: "EftQuad_Create", scope: !95, file: !95, line: 867, type: !3043, scopeLine: 867, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3046, keyInstructions: true)
!3043 = !DISubroutineType(types: !3044)
!3044 = !{!1787, !3045}
!3045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2989, size: 64)
!3046 = !{!3047}
!3047 = !DILocalVariable(name: "arg", arg: 1, scope: !3042, file: !95, line: 867, type: !3045)
!3048 = !DILocation(line: 0, scope: !3042)
!3049 = !DILocation(line: 868, column: 9, scope: !3050)
!3050 = distinct !DILexicalBlock(scope: !3042, file: !95, line: 868, column: 9)
!3051 = !DILocation(line: 868, column: 21, scope: !3050, atomGroup: 1, atomRank: 2)
!3052 = !DILocation(line: 868, column: 21, scope: !3050, atomGroup: 1, atomRank: 1)
!3053 = !DILocation(line: 874, column: 45, scope: !3042)
!3054 = !DILocation(line: 874, column: 32, scope: !3042)
!3055 = !DILocation(line: 874, column: 12, scope: !3042, atomGroup: 5, atomRank: 2)
!3056 = !DILocation(line: 874, column: 5, scope: !3042, atomGroup: 5, atomRank: 1)
!3057 = !DILocation(line: 875, column: 1, scope: !3042, atomGroup: 6, atomRank: 1)
!3058 = distinct !DISubprogram(name: "EftQuad_StopAlias", scope: !95, file: !95, line: 878, type: !1785, scopeLine: 878, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3059, keyInstructions: true)
!3059 = !{!3060}
!3060 = !DILocalVariable(name: "task", arg: 1, scope: !3058, file: !95, line: 878, type: !1787)
!3061 = !DILocation(line: 0, scope: !3058)
!3062 = !DILocalVariable(name: "task", arg: 1, scope: !3063, file: !95, line: 883, type: !1787)
!3063 = distinct !DISubprogram(name: "EftQuad_Stop", scope: !95, file: !95, line: 883, type: !1785, scopeLine: 883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3064, keyInstructions: true)
!3064 = !{!3062, !3065, !3066}
!3065 = !DILocalVariable(name: "w", scope: !3063, file: !95, line: 884, type: !1801)
!3066 = !DILocalVariable(name: "now", scope: !3063, file: !95, line: 885, type: !6)
!3067 = !DILocation(line: 0, scope: !3063, inlinedAt: !3068)
!3068 = distinct !DILocation(line: 879, column: 5, scope: !3058)
!3069 = !DILocation(line: 887, column: 9, scope: !3070, inlinedAt: !3068)
!3070 = distinct !DILexicalBlock(scope: !3063, file: !95, line: 887, column: 9)
!3071 = !DILocation(line: 887, column: 21, scope: !3070, inlinedAt: !3068, atomGroup: 2, atomRank: 2)
!3072 = !DILocation(line: 887, column: 21, scope: !3070, inlinedAt: !3068, atomGroup: 2, atomRank: 1)
!3073 = !DILocation(line: 893, column: 15, scope: !3063, inlinedAt: !3068)
!3074 = !DILocation(line: 893, column: 15, scope: !3063, inlinedAt: !3068, atomGroup: 6, atomRank: 2)
!3075 = !DILocation(line: 894, column: 11, scope: !3076, inlinedAt: !3068, atomGroup: 7, atomRank: 2)
!3076 = distinct !DILexicalBlock(scope: !3063, file: !95, line: 894, column: 9)
!3077 = !DILocation(line: 894, column: 11, scope: !3076, inlinedAt: !3068, atomGroup: 7, atomRank: 1)
!3078 = !DILocation(line: 897, column: 14, scope: !3079, inlinedAt: !3068)
!3079 = distinct !DILexicalBlock(scope: !3063, file: !95, line: 897, column: 9)
!3080 = !DILocation(line: 897, column: 20, scope: !3079, inlinedAt: !3068)
!3081 = !DILocation(line: 897, column: 20, scope: !3079, inlinedAt: !3068, atomGroup: 9, atomRank: 2)
!3082 = !DILocation(line: 897, column: 9, scope: !3079, inlinedAt: !3068, atomGroup: 9, atomRank: 1)
!3083 = !DILocation(line: 900, column: 12, scope: !3084, inlinedAt: !3068)
!3084 = distinct !DILexicalBlock(scope: !3063, file: !95, line: 900, column: 9)
!3085 = !DILocation(line: 900, column: 22, scope: !3084, inlinedAt: !3068, atomGroup: 11, atomRank: 2)
!3086 = !DILocation(line: 900, column: 22, scope: !3084, inlinedAt: !3068, atomGroup: 11, atomRank: 1)
!3087 = !DILocation(line: 901, column: 18, scope: !3088, inlinedAt: !3068, atomGroup: 12, atomRank: 2)
!3088 = distinct !DILexicalBlock(scope: !3084, file: !95, line: 900, column: 32)
!3089 = !DILocation(line: 901, column: 18, scope: !3088, inlinedAt: !3068, atomGroup: 12, atomRank: 1)
!3090 = !DILocation(line: 904, column: 12, scope: !3091, inlinedAt: !3068)
!3091 = distinct !DILexicalBlock(scope: !3063, file: !95, line: 904, column: 9)
!3092 = !DILocation(line: 904, column: 17, scope: !3091, inlinedAt: !3068, atomGroup: 14, atomRank: 2)
!3093 = !DILocation(line: 904, column: 17, scope: !3091, inlinedAt: !3068, atomGroup: 14, atomRank: 1)
!3094 = !DILocation(line: 904, column: 17, scope: !3091, inlinedAt: !3068, atomGroup: 207, atomRank: 2)
!3095 = !DILocation(line: 904, column: 17, scope: !3091, inlinedAt: !3068, atomGroup: 207, atomRank: 1)
!3096 = !DILocation(line: 905, column: 18, scope: !3097, inlinedAt: !3068, atomGroup: 15, atomRank: 2)
!3097 = distinct !DILexicalBlock(scope: !3091, file: !95, line: 904, column: 27)
!3098 = !DILocation(line: 908, column: 9, scope: !3099, inlinedAt: !3068, atomGroup: 206, atomRank: 1)
!3099 = distinct !DILexicalBlock(scope: !3063, file: !95, line: 908, column: 9)
!3100 = !DILocation(line: 909, column: 18, scope: !3101, inlinedAt: !3068, atomGroup: 18, atomRank: 2)
!3101 = distinct !DILexicalBlock(scope: !3099, file: !95, line: 908, column: 14)
!3102 = !DILocation(line: 910, column: 5, scope: !3101, inlinedAt: !3068)
!3103 = !DILocation(line: 911, column: 1, scope: !3063, inlinedAt: !3068, atomGroup: 19, atomRank: 1)
!3104 = !DILocation(line: 880, column: 1, scope: !3058, atomGroup: 1, atomRank: 1)
!3105 = !DILocation(line: 0, scope: !3063)
!3106 = !DILocation(line: 887, column: 9, scope: !3070)
!3107 = !DILocation(line: 887, column: 21, scope: !3070, atomGroup: 2, atomRank: 2)
!3108 = !DILocation(line: 887, column: 21, scope: !3070, atomGroup: 2, atomRank: 1)
!3109 = !DILocation(line: 893, column: 15, scope: !3063)
!3110 = !DILocation(line: 893, column: 15, scope: !3063, atomGroup: 6, atomRank: 2)
!3111 = !DILocation(line: 894, column: 11, scope: !3076, atomGroup: 7, atomRank: 2)
!3112 = !DILocation(line: 894, column: 11, scope: !3076, atomGroup: 7, atomRank: 1)
!3113 = !DILocation(line: 897, column: 14, scope: !3079)
!3114 = !DILocation(line: 897, column: 20, scope: !3079)
!3115 = !DILocation(line: 897, column: 20, scope: !3079, atomGroup: 9, atomRank: 2)
!3116 = !DILocation(line: 897, column: 9, scope: !3079, atomGroup: 9, atomRank: 1)
!3117 = !DILocation(line: 900, column: 12, scope: !3084)
!3118 = !DILocation(line: 900, column: 22, scope: !3084, atomGroup: 11, atomRank: 2)
!3119 = !DILocation(line: 900, column: 22, scope: !3084, atomGroup: 11, atomRank: 1)
!3120 = !DILocation(line: 901, column: 18, scope: !3088, atomGroup: 12, atomRank: 2)
!3121 = !DILocation(line: 901, column: 18, scope: !3088, atomGroup: 12, atomRank: 1)
!3122 = !DILocation(line: 904, column: 12, scope: !3091)
!3123 = !DILocation(line: 904, column: 17, scope: !3091, atomGroup: 14, atomRank: 2)
!3124 = !DILocation(line: 904, column: 17, scope: !3091, atomGroup: 14, atomRank: 1)
!3125 = !DILocation(line: 904, column: 17, scope: !3091, atomGroup: 207, atomRank: 2)
!3126 = !DILocation(line: 904, column: 17, scope: !3091, atomGroup: 207, atomRank: 1)
!3127 = !DILocation(line: 905, column: 18, scope: !3097, atomGroup: 15, atomRank: 2)
!3128 = !DILocation(line: 908, column: 9, scope: !3099, atomGroup: 206, atomRank: 1)
!3129 = !DILocation(line: 909, column: 18, scope: !3101, atomGroup: 18, atomRank: 2)
!3130 = !DILocation(line: 910, column: 5, scope: !3101)
!3131 = !DILocation(line: 911, column: 1, scope: !3063, atomGroup: 19, atomRank: 1)
!3132 = distinct !DISubprogram(name: "EftQuad_SetFade", scope: !95, file: !95, line: 914, type: !3133, scopeLine: 914, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3135, keyInstructions: true)
!3133 = !DISubroutineType(types: !3134)
!3134 = !{null, !1787, !6}
!3135 = !{!3136, !3137, !3138, !3139}
!3136 = !DILocalVariable(name: "task", arg: 1, scope: !3132, file: !95, line: 914, type: !1787)
!3137 = !DILocalVariable(name: "frames", arg: 2, scope: !3132, file: !95, line: 914, type: !6)
!3138 = !DILocalVariable(name: "w", scope: !3132, file: !95, line: 915, type: !1801)
!3139 = !DILocalVariable(name: "f", scope: !3140, file: !95, line: 928, type: !19)
!3140 = distinct !DILexicalBlock(scope: !3141, file: !95, line: 927, column: 28)
!3141 = distinct !DILexicalBlock(scope: !3132, file: !95, line: 927, column: 9)
!3142 = !DILocation(line: 0, scope: !3132)
!3143 = !DILocation(line: 917, column: 9, scope: !3144)
!3144 = distinct !DILexicalBlock(scope: !3132, file: !95, line: 917, column: 9)
!3145 = !DILocation(line: 917, column: 21, scope: !3144, atomGroup: 1, atomRank: 2)
!3146 = !DILocation(line: 917, column: 21, scope: !3144, atomGroup: 1, atomRank: 1)
!3147 = !DILocation(line: 923, column: 15, scope: !3132)
!3148 = !DILocation(line: 923, column: 15, scope: !3132, atomGroup: 5, atomRank: 2)
!3149 = !DILocation(line: 924, column: 11, scope: !3150, atomGroup: 6, atomRank: 2)
!3150 = distinct !DILexicalBlock(scope: !3132, file: !95, line: 924, column: 9)
!3151 = !DILocation(line: 924, column: 11, scope: !3150, atomGroup: 6, atomRank: 1)
!3152 = !DILocation(line: 927, column: 12, scope: !3141)
!3153 = !DILocation(line: 927, column: 18, scope: !3141)
!3154 = !DILocation(line: 927, column: 18, scope: !3141, atomGroup: 8, atomRank: 2)
!3155 = !DILocation(line: 927, column: 18, scope: !3141, atomGroup: 8, atomRank: 1)
!3156 = !DILocation(line: 928, column: 17, scope: !3140, atomGroup: 9, atomRank: 2)
!3157 = !DILocation(line: 0, scope: !3140)
!3158 = !DILocation(line: 930, column: 12, scope: !3140)
!3159 = !DILocation(line: 930, column: 17, scope: !3140, atomGroup: 10, atomRank: 1)
!3160 = !DILocation(line: 931, column: 12, scope: !3140)
!3161 = !DILocation(line: 931, column: 21, scope: !3140, atomGroup: 11, atomRank: 1)
!3162 = !DILocation(line: 932, column: 5, scope: !3140)
!3163 = !DILocation(line: 933, column: 1, scope: !3132, atomGroup: 12, atomRank: 1)
!3164 = distinct !DISubprogram(name: "EftQuad_SetPosDir", scope: !95, file: !95, line: 936, type: !3165, scopeLine: 936, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3167, keyInstructions: true)
!3165 = !DISubroutineType(types: !3166)
!3166 = !{null, !1787, !11, !11}
!3167 = !{!3168, !3169, !3170, !3171}
!3168 = !DILocalVariable(name: "task", arg: 1, scope: !3164, file: !95, line: 936, type: !1787)
!3169 = !DILocalVariable(name: "pos", arg: 2, scope: !3164, file: !95, line: 936, type: !11)
!3170 = !DILocalVariable(name: "dir", arg: 3, scope: !3164, file: !95, line: 936, type: !11)
!3171 = !DILocalVariable(name: "w", scope: !3164, file: !95, line: 937, type: !1801)
!3172 = !DILocation(line: 0, scope: !3164)
!3173 = !DILocation(line: 939, column: 9, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3164, file: !95, line: 939, column: 9)
!3175 = !DILocation(line: 939, column: 21, scope: !3174, atomGroup: 1, atomRank: 2)
!3176 = !DILocation(line: 939, column: 21, scope: !3174, atomGroup: 1, atomRank: 1)
!3177 = !DILocation(line: 945, column: 15, scope: !3164)
!3178 = !DILocation(line: 945, column: 15, scope: !3164, atomGroup: 5, atomRank: 2)
!3179 = !DILocation(line: 946, column: 11, scope: !3180, atomGroup: 6, atomRank: 2)
!3180 = distinct !DILexicalBlock(scope: !3164, file: !95, line: 946, column: 9)
!3181 = !DILocation(line: 946, column: 11, scope: !3180, atomGroup: 6, atomRank: 1)
!3182 = !DILocation(line: 949, column: 12, scope: !3183)
!3183 = distinct !DILexicalBlock(scope: !3164, file: !95, line: 949, column: 9)
!3184 = !DILocation(line: 949, column: 18, scope: !3183)
!3185 = !DILocation(line: 949, column: 18, scope: !3183, atomGroup: 8, atomRank: 2)
!3186 = !DILocation(line: 949, column: 18, scope: !3183, atomGroup: 8, atomRank: 1)
!3187 = !DILocation(line: 950, column: 23, scope: !3188)
!3188 = distinct !DILexicalBlock(scope: !3183, file: !95, line: 949, column: 28)
!3189 = !DILocation(line: 950, column: 19, scope: !3188)
!3190 = !DILocation(line: 950, column: 9, scope: !3188)
!3191 = !DILocation(line: 951, column: 23, scope: !3188)
!3192 = !DILocation(line: 951, column: 19, scope: !3188)
!3193 = !DILocation(line: 951, column: 9, scope: !3188)
!3194 = !DILocation(line: 952, column: 9, scope: !3188)
!3195 = !DILocation(line: 953, column: 5, scope: !3188)
!3196 = !DILocation(line: 954, column: 1, scope: !3164, atomGroup: 9, atomRank: 1)
!3197 = !DISubprogram(name: "Vec3_Copy", scope: !95, file: !95, line: 42, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3198 = !DISubprogram(name: "Vec3_Normalize", scope: !95, file: !95, line: 29, type: !1057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3199 = distinct !DISubprogram(name: "EftQuad_Kill", scope: !95, file: !95, line: 957, type: !1785, scopeLine: 957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3200, keyInstructions: true)
!3200 = !{!3201, !3202}
!3201 = !DILocalVariable(name: "task", arg: 1, scope: !3199, file: !95, line: 957, type: !1787)
!3202 = !DILocalVariable(name: "w", scope: !3199, file: !95, line: 958, type: !1801)
!3203 = !DILocation(line: 0, scope: !3199)
!3204 = !DILocation(line: 960, column: 9, scope: !3205)
!3205 = distinct !DILexicalBlock(scope: !3199, file: !95, line: 960, column: 9)
!3206 = !DILocation(line: 960, column: 21, scope: !3205, atomGroup: 1, atomRank: 2)
!3207 = !DILocation(line: 960, column: 21, scope: !3205, atomGroup: 1, atomRank: 1)
!3208 = !DILocation(line: 966, column: 15, scope: !3199)
!3209 = !DILocation(line: 966, column: 15, scope: !3199, atomGroup: 5, atomRank: 2)
!3210 = !DILocation(line: 967, column: 11, scope: !3211, atomGroup: 6, atomRank: 2)
!3211 = distinct !DILexicalBlock(scope: !3199, file: !95, line: 967, column: 9)
!3212 = !DILocation(line: 967, column: 11, scope: !3211, atomGroup: 6, atomRank: 1)
!3213 = !DILocation(line: 970, column: 12, scope: !3214)
!3214 = distinct !DILexicalBlock(scope: !3199, file: !95, line: 970, column: 9)
!3215 = !DILocation(line: 970, column: 18, scope: !3214)
!3216 = !DILocation(line: 970, column: 18, scope: !3214, atomGroup: 8, atomRank: 2)
!3217 = !DILocation(line: 970, column: 18, scope: !3214, atomGroup: 8, atomRank: 1)
!3218 = !DILocation(line: 971, column: 18, scope: !3219, atomGroup: 9, atomRank: 2)
!3219 = distinct !DILexicalBlock(scope: !3214, file: !95, line: 970, column: 28)
!3220 = !DILocation(line: 971, column: 18, scope: !3219, atomGroup: 9, atomRank: 1)
!3221 = !DILocation(line: 972, column: 5, scope: !3219)
!3222 = !DILocation(line: 973, column: 1, scope: !3199, atomGroup: 10, atomRank: 1)
!3223 = distinct !DISubprogram(name: "EftQuad_SetPos", scope: !95, file: !95, line: 976, type: !3224, scopeLine: 976, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3226, keyInstructions: true)
!3224 = !DISubroutineType(types: !3225)
!3225 = !{null, !1787, !11}
!3226 = !{!3227, !3228, !3229}
!3227 = !DILocalVariable(name: "task", arg: 1, scope: !3223, file: !95, line: 976, type: !1787)
!3228 = !DILocalVariable(name: "pos", arg: 2, scope: !3223, file: !95, line: 976, type: !11)
!3229 = !DILocalVariable(name: "w", scope: !3223, file: !95, line: 977, type: !1801)
!3230 = !DILocation(line: 0, scope: !3223)
!3231 = !DILocation(line: 979, column: 9, scope: !3232)
!3232 = distinct !DILexicalBlock(scope: !3223, file: !95, line: 979, column: 9)
!3233 = !DILocation(line: 979, column: 21, scope: !3232, atomGroup: 1, atomRank: 2)
!3234 = !DILocation(line: 979, column: 21, scope: !3232, atomGroup: 1, atomRank: 1)
!3235 = !DILocation(line: 985, column: 15, scope: !3223)
!3236 = !DILocation(line: 985, column: 15, scope: !3223, atomGroup: 5, atomRank: 2)
!3237 = !DILocation(line: 986, column: 11, scope: !3238, atomGroup: 6, atomRank: 2)
!3238 = distinct !DILexicalBlock(scope: !3223, file: !95, line: 986, column: 9)
!3239 = !DILocation(line: 986, column: 11, scope: !3238, atomGroup: 6, atomRank: 1)
!3240 = !DILocation(line: 989, column: 12, scope: !3241)
!3241 = distinct !DILexicalBlock(scope: !3223, file: !95, line: 989, column: 9)
!3242 = !DILocation(line: 989, column: 18, scope: !3241)
!3243 = !DILocation(line: 989, column: 18, scope: !3241, atomGroup: 8, atomRank: 2)
!3244 = !DILocation(line: 989, column: 18, scope: !3241, atomGroup: 8, atomRank: 1)
!3245 = !DILocation(line: 990, column: 23, scope: !3246)
!3246 = distinct !DILexicalBlock(scope: !3241, file: !95, line: 989, column: 28)
!3247 = !DILocation(line: 990, column: 19, scope: !3246)
!3248 = !DILocation(line: 990, column: 9, scope: !3246)
!3249 = !DILocation(line: 991, column: 5, scope: !3246)
!3250 = !DILocation(line: 992, column: 1, scope: !3223, atomGroup: 9, atomRank: 1)
!3251 = distinct !DISubprogram(name: "EftQuad_Warp", scope: !95, file: !95, line: 995, type: !3224, scopeLine: 995, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3252, keyInstructions: true)
!3252 = !{!3253, !3254, !3255, !3256, !3257, !3258}
!3253 = !DILocalVariable(name: "task", arg: 1, scope: !3251, file: !95, line: 995, type: !1787)
!3254 = !DILocalVariable(name: "pos", arg: 2, scope: !3251, file: !95, line: 995, type: !11)
!3255 = !DILocalVariable(name: "w", scope: !3251, file: !95, line: 996, type: !1801)
!3256 = !DILocalVariable(name: "q", scope: !3251, file: !95, line: 997, type: !322)
!3257 = !DILocalVariable(name: "pitch", scope: !3251, file: !95, line: 998, type: !19)
!3258 = !DILocalVariable(name: "yaw", scope: !3251, file: !95, line: 999, type: !19)
!3259 = !DILocation(line: 0, scope: !3251)
!3260 = !DILocation(line: 1001, column: 9, scope: !3261)
!3261 = distinct !DILexicalBlock(scope: !3251, file: !95, line: 1001, column: 9)
!3262 = !DILocation(line: 1001, column: 21, scope: !3261, atomGroup: 1, atomRank: 2)
!3263 = !DILocation(line: 1001, column: 21, scope: !3261, atomGroup: 1, atomRank: 1)
!3264 = !DILocation(line: 1007, column: 15, scope: !3251)
!3265 = !DILocation(line: 1007, column: 15, scope: !3251, atomGroup: 5, atomRank: 2)
!3266 = !DILocation(line: 1008, column: 11, scope: !3267, atomGroup: 6, atomRank: 2)
!3267 = distinct !DILexicalBlock(scope: !3251, file: !95, line: 1008, column: 9)
!3268 = !DILocation(line: 1008, column: 11, scope: !3267, atomGroup: 6, atomRank: 1)
!3269 = !DILocation(line: 1011, column: 12, scope: !3270)
!3270 = distinct !DILexicalBlock(scope: !3251, file: !95, line: 1011, column: 9)
!3271 = !DILocation(line: 1011, column: 18, scope: !3270)
!3272 = !DILocation(line: 1011, column: 18, scope: !3270, atomGroup: 8, atomRank: 2)
!3273 = !DILocation(line: 1011, column: 18, scope: !3270, atomGroup: 8, atomRank: 1)
!3274 = !DILocation(line: 1012, column: 50, scope: !3275)
!3275 = distinct !DILexicalBlock(scope: !3270, file: !95, line: 1011, column: 28)
!3276 = !DILocation(line: 1012, column: 54, scope: !3275)
!3277 = !DILocation(line: 1012, column: 46, scope: !3275)
!3278 = !DILocation(line: 1012, column: 35, scope: !3275)
!3279 = !DILocation(line: 1012, column: 17, scope: !3275, atomGroup: 9, atomRank: 2)
!3280 = !DILocation(line: 1013, column: 52, scope: !3275)
!3281 = !DILocation(line: 1013, column: 62, scope: !3275)
!3282 = !DILocation(line: 1013, column: 33, scope: !3275)
!3283 = !DILocation(line: 1013, column: 15, scope: !3275, atomGroup: 10, atomRank: 2)
!3284 = !DILocation(line: 1014, column: 23, scope: !3275)
!3285 = !DILocation(line: 1014, column: 19, scope: !3275)
!3286 = !DILocation(line: 1014, column: 9, scope: !3275)
!3287 = !DILocation(line: 1015, column: 9, scope: !3275)
!3288 = !DILocation(line: 1016, column: 21, scope: !3275)
!3289 = !DILocation(line: 1016, scope: !3275, atomGroup: 208, atomRank: 2)
!3290 = !DILocation(line: 1016, column: 29, scope: !3291, atomGroup: 209, atomRank: 1)
!3291 = distinct !DILexicalBlock(scope: !3275, file: !95, line: 1016, column: 9)
!3292 = !DILocation(line: 1016, column: 9, scope: !3275, atomGroup: 210, atomRank: 1)
!3293 = !DILocation(line: 1017, column: 13, scope: !3294)
!3294 = distinct !DILexicalBlock(scope: !3291, file: !95, line: 1016, column: 48)
!3295 = !DILocation(line: 1018, column: 40, scope: !3294)
!3296 = !DILocation(line: 1018, column: 13, scope: !3294)
!3297 = !DILocation(line: 1019, column: 20, scope: !3298)
!3298 = distinct !DILexicalBlock(scope: !3294, file: !95, line: 1019, column: 17)
!3299 = !DILocation(line: 1019, column: 26, scope: !3298)
!3300 = !DILocation(line: 1019, column: 26, scope: !3298, atomGroup: 14, atomRank: 2)
!3301 = !DILocation(line: 0, scope: !3298)
!3302 = !DILocation(line: 1019, column: 26, scope: !3298, atomGroup: 14, atomRank: 1)
!3303 = !DILocation(line: 1020, column: 47, scope: !3304)
!3304 = distinct !DILexicalBlock(scope: !3298, file: !95, line: 1019, column: 36)
!3305 = !DILocation(line: 1020, column: 17, scope: !3304)
!3306 = !DILocation(line: 1021, column: 13, scope: !3304)
!3307 = !DILocation(line: 1022, column: 17, scope: !3308)
!3308 = distinct !DILexicalBlock(scope: !3298, file: !95, line: 1021, column: 20)
!3309 = !DILocation(line: 1016, column: 42, scope: !3291)
!3310 = !DILocation(line: 1016, scope: !3275, atomGroup: 11, atomRank: 2)
!3311 = !DILocation(line: 1016, column: 29, scope: !3291, atomGroup: 12, atomRank: 1)
!3312 = !DILocation(line: 1016, column: 9, scope: !3275, atomGroup: 13, atomRank: 1)
!3313 = distinct !{!3313, !3314, !3315}
!3314 = !DILocation(line: 1016, column: 9, scope: !3275)
!3315 = !DILocation(line: 1024, column: 9, scope: !3275)
!3316 = !DILocation(line: 1025, column: 9, scope: !3275)
!3317 = !DILocation(line: 1026, column: 5, scope: !3275)
!3318 = !DILocation(line: 1027, column: 1, scope: !3251, atomGroup: 17, atomRank: 1)
!3319 = distinct !DISubprogram(name: "EftQuad_SetDir", scope: !95, file: !95, line: 1030, type: !3224, scopeLine: 1030, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3320, keyInstructions: true)
!3320 = !{!3321, !3322, !3323}
!3321 = !DILocalVariable(name: "task", arg: 1, scope: !3319, file: !95, line: 1030, type: !1787)
!3322 = !DILocalVariable(name: "dir", arg: 2, scope: !3319, file: !95, line: 1030, type: !11)
!3323 = !DILocalVariable(name: "w", scope: !3319, file: !95, line: 1031, type: !1801)
!3324 = !DILocation(line: 0, scope: !3319)
!3325 = !DILocation(line: 1033, column: 9, scope: !3326)
!3326 = distinct !DILexicalBlock(scope: !3319, file: !95, line: 1033, column: 9)
!3327 = !DILocation(line: 1033, column: 21, scope: !3326, atomGroup: 1, atomRank: 2)
!3328 = !DILocation(line: 1033, column: 21, scope: !3326, atomGroup: 1, atomRank: 1)
!3329 = !DILocation(line: 1039, column: 15, scope: !3319)
!3330 = !DILocation(line: 1039, column: 15, scope: !3319, atomGroup: 5, atomRank: 2)
!3331 = !DILocation(line: 1040, column: 11, scope: !3332, atomGroup: 6, atomRank: 2)
!3332 = distinct !DILexicalBlock(scope: !3319, file: !95, line: 1040, column: 9)
!3333 = !DILocation(line: 1040, column: 11, scope: !3332, atomGroup: 6, atomRank: 1)
!3334 = !DILocation(line: 1043, column: 12, scope: !3335)
!3335 = distinct !DILexicalBlock(scope: !3319, file: !95, line: 1043, column: 9)
!3336 = !DILocation(line: 1043, column: 18, scope: !3335)
!3337 = !DILocation(line: 1043, column: 18, scope: !3335, atomGroup: 8, atomRank: 2)
!3338 = !DILocation(line: 1043, column: 18, scope: !3335, atomGroup: 8, atomRank: 1)
!3339 = !DILocation(line: 1044, column: 23, scope: !3340)
!3340 = distinct !DILexicalBlock(scope: !3335, file: !95, line: 1043, column: 28)
!3341 = !DILocation(line: 1044, column: 19, scope: !3340)
!3342 = !DILocation(line: 1044, column: 9, scope: !3340)
!3343 = !DILocation(line: 1045, column: 9, scope: !3340)
!3344 = !DILocation(line: 1046, column: 5, scope: !3340)
!3345 = !DILocation(line: 1047, column: 1, scope: !3319, atomGroup: 9, atomRank: 1)
!3346 = distinct !DISubprogram(name: "EftQuad_SetSize", scope: !95, file: !95, line: 1050, type: !3347, scopeLine: 1050, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3349, keyInstructions: true)
!3347 = !DISubroutineType(types: !3348)
!3348 = !{null, !1787, !19}
!3349 = !{!3350, !3351, !3352}
!3350 = !DILocalVariable(name: "task", arg: 1, scope: !3346, file: !95, line: 1050, type: !1787)
!3351 = !DILocalVariable(name: "size", arg: 2, scope: !3346, file: !95, line: 1050, type: !19)
!3352 = !DILocalVariable(name: "w", scope: !3346, file: !95, line: 1051, type: !1801)
!3353 = !DILocation(line: 0, scope: !3346)
!3354 = !DILocation(line: 1053, column: 9, scope: !3355)
!3355 = distinct !DILexicalBlock(scope: !3346, file: !95, line: 1053, column: 9)
!3356 = !DILocation(line: 1053, column: 21, scope: !3355, atomGroup: 1, atomRank: 2)
!3357 = !DILocation(line: 1053, column: 21, scope: !3355, atomGroup: 1, atomRank: 1)
!3358 = !DILocation(line: 1059, column: 15, scope: !3346)
!3359 = !DILocation(line: 1059, column: 15, scope: !3346, atomGroup: 5, atomRank: 2)
!3360 = !DILocation(line: 1060, column: 11, scope: !3361, atomGroup: 6, atomRank: 2)
!3361 = distinct !DILexicalBlock(scope: !3346, file: !95, line: 1060, column: 9)
!3362 = !DILocation(line: 1060, column: 11, scope: !3361, atomGroup: 6, atomRank: 1)
!3363 = !DILocation(line: 1063, column: 12, scope: !3364)
!3364 = distinct !DILexicalBlock(scope: !3346, file: !95, line: 1063, column: 9)
!3365 = !DILocation(line: 1063, column: 18, scope: !3364)
!3366 = !DILocation(line: 1063, column: 18, scope: !3364, atomGroup: 8, atomRank: 2)
!3367 = !DILocation(line: 1063, column: 18, scope: !3364, atomGroup: 8, atomRank: 1)
!3368 = !DILocation(line: 1064, column: 12, scope: !3369)
!3369 = distinct !DILexicalBlock(scope: !3364, file: !95, line: 1063, column: 28)
!3370 = !DILocation(line: 1064, column: 17, scope: !3369, atomGroup: 9, atomRank: 1)
!3371 = !DILocation(line: 1065, column: 5, scope: !3369)
!3372 = !DILocation(line: 1066, column: 1, scope: !3346, atomGroup: 10, atomRank: 1)
!3373 = distinct !DISubprogram(name: "EftQuad_SetLife", scope: !95, file: !95, line: 1069, type: !3347, scopeLine: 1069, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3374, keyInstructions: true)
!3374 = !{!3375, !3376, !3377}
!3375 = !DILocalVariable(name: "task", arg: 1, scope: !3373, file: !95, line: 1069, type: !1787)
!3376 = !DILocalVariable(name: "seconds", arg: 2, scope: !3373, file: !95, line: 1069, type: !19)
!3377 = !DILocalVariable(name: "w", scope: !3373, file: !95, line: 1070, type: !1801)
!3378 = !DILocation(line: 0, scope: !3373)
!3379 = !DILocation(line: 1072, column: 9, scope: !3380)
!3380 = distinct !DILexicalBlock(scope: !3373, file: !95, line: 1072, column: 9)
!3381 = !DILocation(line: 1072, column: 21, scope: !3380, atomGroup: 1, atomRank: 2)
!3382 = !DILocation(line: 1072, column: 21, scope: !3380, atomGroup: 1, atomRank: 1)
!3383 = !DILocation(line: 1078, column: 15, scope: !3373)
!3384 = !DILocation(line: 1078, column: 15, scope: !3373, atomGroup: 5, atomRank: 2)
!3385 = !DILocation(line: 1079, column: 11, scope: !3386, atomGroup: 6, atomRank: 2)
!3386 = distinct !DILexicalBlock(scope: !3373, file: !95, line: 1079, column: 9)
!3387 = !DILocation(line: 1079, column: 11, scope: !3386, atomGroup: 6, atomRank: 1)
!3388 = !DILocation(line: 1082, column: 12, scope: !3389)
!3389 = distinct !DILexicalBlock(scope: !3373, file: !95, line: 1082, column: 9)
!3390 = !DILocation(line: 1082, column: 18, scope: !3389)
!3391 = !DILocation(line: 1082, column: 18, scope: !3389, atomGroup: 8, atomRank: 2)
!3392 = !DILocation(line: 1082, column: 18, scope: !3389, atomGroup: 8, atomRank: 1)
!3393 = !DILocation(line: 1083, column: 27, scope: !3394, atomGroup: 9, atomRank: 2)
!3394 = distinct !DILexicalBlock(scope: !3389, file: !95, line: 1082, column: 28)
!3395 = !DILocation(line: 1083, column: 12, scope: !3394)
!3396 = !DILocation(line: 1083, column: 17, scope: !3394, atomGroup: 9, atomRank: 1)
!3397 = !DILocation(line: 1084, column: 5, scope: !3394)
!3398 = !DILocation(line: 1085, column: 1, scope: !3373, atomGroup: 10, atomRank: 1)
!3399 = distinct !DISubprogram(name: "EftQuad_SetTexTable", scope: !95, file: !95, line: 1088, type: !3400, scopeLine: 1088, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3402, keyInstructions: true)
!3400 = !DISubroutineType(types: !3401)
!3401 = !{null, !1787, !1194}
!3402 = !{!3403, !3404, !3405}
!3403 = !DILocalVariable(name: "task", arg: 1, scope: !3399, file: !95, line: 1088, type: !1787)
!3404 = !DILocalVariable(name: "tex", arg: 2, scope: !3399, file: !95, line: 1088, type: !1194)
!3405 = !DILocalVariable(name: "w", scope: !3399, file: !95, line: 1089, type: !1801)
!3406 = !DILocation(line: 0, scope: !3399)
!3407 = !DILocation(line: 1091, column: 9, scope: !3408)
!3408 = distinct !DILexicalBlock(scope: !3399, file: !95, line: 1091, column: 9)
!3409 = !DILocation(line: 1091, column: 21, scope: !3408, atomGroup: 1, atomRank: 2)
!3410 = !DILocation(line: 1091, column: 21, scope: !3408, atomGroup: 1, atomRank: 1)
!3411 = !DILocation(line: 1100, column: 15, scope: !3399)
!3412 = !DILocation(line: 1100, column: 15, scope: !3399, atomGroup: 7, atomRank: 2)
!3413 = !DILocation(line: 1101, column: 11, scope: !3414, atomGroup: 8, atomRank: 2)
!3414 = distinct !DILexicalBlock(scope: !3399, file: !95, line: 1101, column: 9)
!3415 = !DILocation(line: 1101, column: 11, scope: !3414, atomGroup: 8, atomRank: 1)
!3416 = !DILocation(line: 1104, column: 12, scope: !3417)
!3417 = distinct !DILexicalBlock(scope: !3399, file: !95, line: 1104, column: 9)
!3418 = !DILocation(line: 1104, column: 18, scope: !3417)
!3419 = !DILocation(line: 1104, column: 18, scope: !3417, atomGroup: 10, atomRank: 2)
!3420 = !DILocation(line: 1104, column: 18, scope: !3417, atomGroup: 10, atomRank: 1)
!3421 = !DILocation(line: 1105, column: 18, scope: !3422, atomGroup: 11, atomRank: 2)
!3422 = distinct !DILexicalBlock(scope: !3417, file: !95, line: 1104, column: 28)
!3423 = !DILocation(line: 1105, column: 12, scope: !3422)
!3424 = !DILocation(line: 1105, column: 16, scope: !3422, atomGroup: 11, atomRank: 1)
!3425 = !DILocation(line: 1106, column: 5, scope: !3422)
!3426 = !DILocation(line: 1107, column: 1, scope: !3399, atomGroup: 12, atomRank: 1)
!3427 = distinct !DISubprogram(name: "EftQuad_SetTexPair", scope: !95, file: !95, line: 1110, type: !3428, scopeLine: 1110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3430, keyInstructions: true)
!3428 = !DISubroutineType(types: !3429)
!3429 = !{null, !1787, !1194, !6, !6}
!3430 = !{!3431, !3432, !3433, !3434, !3435}
!3431 = !DILocalVariable(name: "task", arg: 1, scope: !3427, file: !95, line: 1110, type: !1787)
!3432 = !DILocalVariable(name: "tex", arg: 2, scope: !3427, file: !95, line: 1110, type: !1194)
!3433 = !DILocalVariable(name: "a", arg: 3, scope: !3427, file: !95, line: 1110, type: !6)
!3434 = !DILocalVariable(name: "b", arg: 4, scope: !3427, file: !95, line: 1110, type: !6)
!3435 = !DILocalVariable(name: "w", scope: !3427, file: !95, line: 1111, type: !1801)
!3436 = !DILocation(line: 0, scope: !3427)
!3437 = !DILocation(line: 1113, column: 9, scope: !3438)
!3438 = distinct !DILexicalBlock(scope: !3427, file: !95, line: 1113, column: 9)
!3439 = !DILocation(line: 1113, column: 21, scope: !3438, atomGroup: 1, atomRank: 2)
!3440 = !DILocation(line: 1113, column: 21, scope: !3438, atomGroup: 1, atomRank: 1)
!3441 = !DILocation(line: 1122, column: 15, scope: !3427)
!3442 = !DILocation(line: 1122, column: 15, scope: !3427, atomGroup: 7, atomRank: 2)
!3443 = !DILocation(line: 1123, column: 11, scope: !3444, atomGroup: 8, atomRank: 2)
!3444 = distinct !DILexicalBlock(scope: !3427, file: !95, line: 1123, column: 9)
!3445 = !DILocation(line: 1123, column: 11, scope: !3444, atomGroup: 8, atomRank: 1)
!3446 = !DILocation(line: 1126, column: 14, scope: !3447)
!3447 = distinct !DILexicalBlock(scope: !3427, file: !95, line: 1126, column: 9)
!3448 = !DILocation(line: 1126, column: 20, scope: !3447)
!3449 = !DILocation(line: 1126, column: 20, scope: !3447, atomGroup: 10, atomRank: 2)
!3450 = !DILocation(line: 1126, column: 9, scope: !3447, atomGroup: 10, atomRank: 1)
!3451 = !DILocation(line: 1129, column: 20, scope: !3427)
!3452 = !DILocation(line: 0, scope: !2680, inlinedAt: !3453)
!3453 = distinct !DILocation(line: 1129, column: 5, scope: !3427)
!3454 = !DILocation(line: 762, column: 15, scope: !2680, inlinedAt: !3453, atomGroup: 1, atomRank: 2)
!3455 = !DILocation(line: 762, column: 8, scope: !2680, inlinedAt: !3453)
!3456 = !DILocation(line: 762, column: 13, scope: !2680, inlinedAt: !3453, atomGroup: 1, atomRank: 1)
!3457 = !DILocation(line: 763, column: 14, scope: !2680, inlinedAt: !3453, atomGroup: 2, atomRank: 2)
!3458 = !DILocation(line: 763, column: 8, scope: !2680, inlinedAt: !3453)
!3459 = !DILocation(line: 763, column: 12, scope: !2680, inlinedAt: !3453, atomGroup: 2, atomRank: 1)
!3460 = !DILocation(line: 764, column: 15, scope: !2680, inlinedAt: !3453, atomGroup: 3, atomRank: 2)
!3461 = !DILocation(line: 764, column: 8, scope: !2680, inlinedAt: !3453)
!3462 = !DILocation(line: 764, column: 13, scope: !2680, inlinedAt: !3453, atomGroup: 3, atomRank: 1)
!3463 = !DILocation(line: 765, column: 8, scope: !2680, inlinedAt: !3453)
!3464 = !DILocation(line: 765, column: 15, scope: !2680, inlinedAt: !3453)
!3465 = !DILocation(line: 765, column: 15, scope: !2680, inlinedAt: !3453, atomGroup: 4, atomRank: 1)
!3466 = !DILocation(line: 766, column: 8, scope: !2680, inlinedAt: !3453)
!3467 = !DILocation(line: 766, column: 15, scope: !2680, inlinedAt: !3453)
!3468 = !DILocation(line: 766, column: 15, scope: !2680, inlinedAt: !3453, atomGroup: 5, atomRank: 1)
!3469 = !DILocation(line: 1130, column: 1, scope: !3427)
!3470 = !DILocation(line: 1130, column: 1, scope: !3427, atomGroup: 12, atomRank: 1)
!3471 = distinct !DISubprogram(name: "EftQuad_SetDelay", scope: !95, file: !95, line: 1133, type: !3133, scopeLine: 1133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3472, keyInstructions: true)
!3472 = !{!3473, !3474, !3475}
!3473 = !DILocalVariable(name: "task", arg: 1, scope: !3471, file: !95, line: 1133, type: !1787)
!3474 = !DILocalVariable(name: "frames", arg: 2, scope: !3471, file: !95, line: 1133, type: !6)
!3475 = !DILocalVariable(name: "w", scope: !3471, file: !95, line: 1134, type: !1801)
!3476 = !DILocation(line: 0, scope: !3471)
!3477 = !DILocation(line: 1136, column: 9, scope: !3478)
!3478 = distinct !DILexicalBlock(scope: !3471, file: !95, line: 1136, column: 9)
!3479 = !DILocation(line: 1136, column: 21, scope: !3478, atomGroup: 1, atomRank: 2)
!3480 = !DILocation(line: 1136, column: 21, scope: !3478, atomGroup: 1, atomRank: 1)
!3481 = !DILocation(line: 1142, column: 15, scope: !3471)
!3482 = !DILocation(line: 1142, column: 15, scope: !3471, atomGroup: 5, atomRank: 2)
!3483 = !DILocation(line: 1143, column: 11, scope: !3484, atomGroup: 6, atomRank: 2)
!3484 = distinct !DILexicalBlock(scope: !3471, file: !95, line: 1143, column: 9)
!3485 = !DILocation(line: 1143, column: 11, scope: !3484, atomGroup: 6, atomRank: 1)
!3486 = !DILocation(line: 1146, column: 12, scope: !3487)
!3487 = distinct !DILexicalBlock(scope: !3471, file: !95, line: 1146, column: 9)
!3488 = !DILocation(line: 1146, column: 18, scope: !3487)
!3489 = !DILocation(line: 1146, column: 18, scope: !3487, atomGroup: 8, atomRank: 2)
!3490 = !DILocation(line: 1146, column: 18, scope: !3487, atomGroup: 8, atomRank: 1)
!3491 = !DILocation(line: 1147, column: 20, scope: !3492, atomGroup: 9, atomRank: 2)
!3492 = distinct !DILexicalBlock(scope: !3487, file: !95, line: 1146, column: 28)
!3493 = !DILocation(line: 1147, column: 12, scope: !3492)
!3494 = !DILocation(line: 1147, column: 18, scope: !3492, atomGroup: 9, atomRank: 1)
!3495 = !DILocation(line: 1148, column: 5, scope: !3492)
!3496 = !DILocation(line: 1149, column: 1, scope: !3471, atomGroup: 10, atomRank: 1)
!3497 = distinct !DISubprogram(name: "EftQuad_SetStopDelay", scope: !95, file: !95, line: 1152, type: !3133, scopeLine: 1152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3498, keyInstructions: true)
!3498 = !{!3499, !3500, !3501}
!3499 = !DILocalVariable(name: "task", arg: 1, scope: !3497, file: !95, line: 1152, type: !1787)
!3500 = !DILocalVariable(name: "frames", arg: 2, scope: !3497, file: !95, line: 1152, type: !6)
!3501 = !DILocalVariable(name: "w", scope: !3497, file: !95, line: 1153, type: !1801)
!3502 = !DILocation(line: 0, scope: !3497)
!3503 = !DILocation(line: 1155, column: 9, scope: !3504)
!3504 = distinct !DILexicalBlock(scope: !3497, file: !95, line: 1155, column: 9)
!3505 = !DILocation(line: 1155, column: 21, scope: !3504, atomGroup: 1, atomRank: 2)
!3506 = !DILocation(line: 1155, column: 21, scope: !3504, atomGroup: 1, atomRank: 1)
!3507 = !DILocation(line: 1161, column: 15, scope: !3497)
!3508 = !DILocation(line: 1161, column: 15, scope: !3497, atomGroup: 5, atomRank: 2)
!3509 = !DILocation(line: 1162, column: 11, scope: !3510, atomGroup: 6, atomRank: 2)
!3510 = distinct !DILexicalBlock(scope: !3497, file: !95, line: 1162, column: 9)
!3511 = !DILocation(line: 1162, column: 11, scope: !3510, atomGroup: 6, atomRank: 1)
!3512 = !DILocation(line: 1165, column: 12, scope: !3513)
!3513 = distinct !DILexicalBlock(scope: !3497, file: !95, line: 1165, column: 9)
!3514 = !DILocation(line: 1165, column: 18, scope: !3513)
!3515 = !DILocation(line: 1165, column: 18, scope: !3513, atomGroup: 8, atomRank: 2)
!3516 = !DILocation(line: 1165, column: 18, scope: !3513, atomGroup: 8, atomRank: 1)
!3517 = !DILocation(line: 1166, column: 24, scope: !3518, atomGroup: 9, atomRank: 2)
!3518 = distinct !DILexicalBlock(scope: !3513, file: !95, line: 1165, column: 28)
!3519 = !DILocation(line: 1166, column: 12, scope: !3518)
!3520 = !DILocation(line: 1166, column: 22, scope: !3518, atomGroup: 9, atomRank: 1)
!3521 = !DILocation(line: 1167, column: 5, scope: !3518)
!3522 = !DILocation(line: 1168, column: 1, scope: !3497, atomGroup: 10, atomRank: 1)
!3523 = distinct !DISubprogram(name: "EftQuad_SetViewOnly", scope: !95, file: !95, line: 1171, type: !3524, scopeLine: 1171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3526, keyInstructions: true)
!3524 = !DISubroutineType(types: !3525)
!3525 = !{!6, !1787}
!3526 = !{!3527, !3528}
!3527 = !DILocalVariable(name: "task", arg: 1, scope: !3523, file: !95, line: 1171, type: !1787)
!3528 = !DILocalVariable(name: "w", scope: !3523, file: !95, line: 1172, type: !1801)
!3529 = !DILocation(line: 0, scope: !3523)
!3530 = !DILocation(line: 1174, column: 9, scope: !3531)
!3531 = distinct !DILexicalBlock(scope: !3523, file: !95, line: 1174, column: 9)
!3532 = !DILocation(line: 1174, column: 21, scope: !3531, atomGroup: 1, atomRank: 2)
!3533 = !DILocation(line: 1174, column: 21, scope: !3531, atomGroup: 1, atomRank: 1)
!3534 = !DILocation(line: 1180, column: 15, scope: !3523)
!3535 = !DILocation(line: 1180, column: 15, scope: !3523, atomGroup: 5, atomRank: 2)
!3536 = !DILocation(line: 1181, column: 11, scope: !3537, atomGroup: 6, atomRank: 2)
!3537 = distinct !DILexicalBlock(scope: !3523, file: !95, line: 1181, column: 9)
!3538 = !DILocation(line: 1181, column: 11, scope: !3537, atomGroup: 6, atomRank: 1)
!3539 = !DILocation(line: 1184, column: 14, scope: !3540)
!3540 = distinct !DILexicalBlock(scope: !3523, file: !95, line: 1184, column: 9)
!3541 = !DILocation(line: 1184, column: 20, scope: !3540)
!3542 = !DILocation(line: 1184, column: 20, scope: !3540, atomGroup: 8, atomRank: 2)
!3543 = !DILocation(line: 1184, column: 9, scope: !3540, atomGroup: 8, atomRank: 1)
!3544 = !DILocation(line: 1187, column: 14, scope: !3523, atomGroup: 10, atomRank: 2)
!3545 = !DILocation(line: 1187, column: 14, scope: !3523, atomGroup: 10, atomRank: 1)
!3546 = !DILocation(line: 1188, column: 5, scope: !3523, atomGroup: 11, atomRank: 1)
!3547 = !DILocation(line: 1189, column: 1, scope: !3523, atomGroup: 12, atomRank: 1)
!3548 = distinct !DISubprogram(name: "EftQuad_IsAlive", scope: !95, file: !95, line: 1192, type: !3524, scopeLine: 1192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3549, keyInstructions: true)
!3549 = !{!3550, !3551}
!3550 = !DILocalVariable(name: "task", arg: 1, scope: !3548, file: !95, line: 1192, type: !1787)
!3551 = !DILocalVariable(name: "w", scope: !3548, file: !95, line: 1193, type: !1801)
!3552 = !DILocation(line: 0, scope: !3548)
!3553 = !DILocation(line: 1195, column: 9, scope: !3554)
!3554 = distinct !DILexicalBlock(scope: !3548, file: !95, line: 1195, column: 9)
!3555 = !DILocation(line: 1195, column: 21, scope: !3554, atomGroup: 1, atomRank: 2)
!3556 = !DILocation(line: 1195, column: 21, scope: !3554, atomGroup: 1, atomRank: 1)
!3557 = !DILocation(line: 1201, column: 15, scope: !3548)
!3558 = !DILocation(line: 1201, column: 15, scope: !3548, atomGroup: 5, atomRank: 2)
!3559 = !DILocation(line: 1202, column: 11, scope: !3560, atomGroup: 6, atomRank: 2)
!3560 = distinct !DILexicalBlock(scope: !3548, file: !95, line: 1202, column: 9)
!3561 = !DILocation(line: 1202, column: 11, scope: !3560, atomGroup: 6, atomRank: 1)
!3562 = !DILocation(line: 1205, column: 12, scope: !3563)
!3563 = distinct !DILexicalBlock(scope: !3548, file: !95, line: 1205, column: 9)
!3564 = !DILocation(line: 1205, column: 18, scope: !3563)
!3565 = !DILocation(line: 1209, column: 1, scope: !3548, atomGroup: 11, atomRank: 1)
!3566 = distinct !DISubprogram(name: "EftQuad_SetOwnOrigin", scope: !95, file: !95, line: 1212, type: !3133, scopeLine: 1212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3567, keyInstructions: true)
!3567 = !{!3568, !3569, !3570}
!3568 = !DILocalVariable(name: "task", arg: 1, scope: !3566, file: !95, line: 1212, type: !1787)
!3569 = !DILocalVariable(name: "on", arg: 2, scope: !3566, file: !95, line: 1212, type: !6)
!3570 = !DILocalVariable(name: "w", scope: !3566, file: !95, line: 1213, type: !1801)
!3571 = !DILocation(line: 0, scope: !3566)
!3572 = !DILocation(line: 1215, column: 9, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3566, file: !95, line: 1215, column: 9)
!3574 = !DILocation(line: 1215, column: 21, scope: !3573, atomGroup: 1, atomRank: 2)
!3575 = !DILocation(line: 1215, column: 21, scope: !3573, atomGroup: 1, atomRank: 1)
!3576 = !DILocation(line: 1221, column: 15, scope: !3566)
!3577 = !DILocation(line: 1221, column: 15, scope: !3566, atomGroup: 5, atomRank: 2)
!3578 = !DILocation(line: 1222, column: 11, scope: !3579, atomGroup: 6, atomRank: 2)
!3579 = distinct !DILexicalBlock(scope: !3566, file: !95, line: 1222, column: 9)
!3580 = !DILocation(line: 1222, column: 11, scope: !3579, atomGroup: 6, atomRank: 1)
!3581 = !DILocation(line: 1225, column: 12, scope: !3582)
!3582 = distinct !DILexicalBlock(scope: !3566, file: !95, line: 1225, column: 9)
!3583 = !DILocation(line: 1225, column: 18, scope: !3582)
!3584 = !DILocation(line: 1225, column: 18, scope: !3582, atomGroup: 8, atomRank: 2)
!3585 = !DILocation(line: 1225, column: 18, scope: !3582, atomGroup: 8, atomRank: 1)
!3586 = !DILocation(line: 1226, column: 13, scope: !3587, atomGroup: 9, atomRank: 2)
!3587 = distinct !DILexicalBlock(scope: !3588, file: !95, line: 1226, column: 13)
!3588 = distinct !DILexicalBlock(scope: !3582, file: !95, line: 1225, column: 28)
!3589 = !DILocation(line: 1226, column: 13, scope: !3587, atomGroup: 9, atomRank: 1)
!3590 = !DILocation(line: 0, scope: !3587)
!3591 = !DILocation(line: 1232, column: 1, scope: !3566, atomGroup: 12, atomRank: 1)
!3592 = distinct !DISubprogram(name: "EftQuad_SetCut", scope: !95, file: !95, line: 1235, type: !3133, scopeLine: 1235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3593, keyInstructions: true)
!3593 = !{!3594, !3595, !3596}
!3594 = !DILocalVariable(name: "task", arg: 1, scope: !3592, file: !95, line: 1235, type: !1787)
!3595 = !DILocalVariable(name: "cut", arg: 2, scope: !3592, file: !95, line: 1235, type: !6)
!3596 = !DILocalVariable(name: "w", scope: !3592, file: !95, line: 1236, type: !1801)
!3597 = !DILocation(line: 0, scope: !3592)
!3598 = !DILocation(line: 1238, column: 9, scope: !3599)
!3599 = distinct !DILexicalBlock(scope: !3592, file: !95, line: 1238, column: 9)
!3600 = !DILocation(line: 1238, column: 21, scope: !3599, atomGroup: 1, atomRank: 2)
!3601 = !DILocation(line: 1238, column: 21, scope: !3599, atomGroup: 1, atomRank: 1)
!3602 = !DILocation(line: 1244, column: 15, scope: !3592)
!3603 = !DILocation(line: 1244, column: 15, scope: !3592, atomGroup: 5, atomRank: 2)
!3604 = !DILocation(line: 1245, column: 11, scope: !3605, atomGroup: 6, atomRank: 2)
!3605 = distinct !DILexicalBlock(scope: !3592, file: !95, line: 1245, column: 9)
!3606 = !DILocation(line: 1245, column: 11, scope: !3605, atomGroup: 6, atomRank: 1)
!3607 = !DILocation(line: 1248, column: 12, scope: !3608)
!3608 = distinct !DILexicalBlock(scope: !3592, file: !95, line: 1248, column: 9)
!3609 = !DILocation(line: 1248, column: 18, scope: !3608)
!3610 = !DILocation(line: 1248, column: 18, scope: !3608, atomGroup: 8, atomRank: 2)
!3611 = !DILocation(line: 1248, column: 18, scope: !3608, atomGroup: 8, atomRank: 1)
!3612 = !DILocation(line: 1249, column: 18, scope: !3613, atomGroup: 9, atomRank: 2)
!3613 = distinct !DILexicalBlock(scope: !3608, file: !95, line: 1248, column: 28)
!3614 = !DILocation(line: 1249, column: 12, scope: !3613)
!3615 = !DILocation(line: 1249, column: 16, scope: !3613, atomGroup: 9, atomRank: 1)
!3616 = !DILocation(line: 1250, column: 5, scope: !3613)
!3617 = !DILocation(line: 1251, column: 1, scope: !3592, atomGroup: 10, atomRank: 1)
